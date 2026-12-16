import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wafa/domain/demo_connections.dart';
import 'package:wafa/domain/demo_models.dart';
import 'package:wafa/main.dart';
import 'package:wafa/ui/wafa_ui.dart';

import '../test/demo_test_helpers.dart';

// DOC-WAFA-0030: working comparison renders only; never changes app state on disk.
final _screen = GlobalKey();
Finder _key(String value) => find.byKey(ValueKey(value));
DateTime _morning() => DateTime(2026, 10, 13, 10);

Future<void> _mount(
  WidgetTester tester, {
  DemoAgreementRepository? repository,
  DemoConnectionsRepository? connections,
  Widget? child,
}) async {
  tester.view.physicalSize = const Size(1290, 2796);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    RepaintBoundary(
      key: _screen,
      child:
          child ??
          WafaApp(
            repository: repository,
            connections: connections ?? signedInConnections(),
            clock: _morning,
          ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      180,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _enter(WidgetTester tester, String key, String value) async {
  await tester.ensureVisible(_key(key));
  await tester.enterText(_key(key), value);
  await tester.pumpAndSettle();
}

// Q15: the engine's box font wins for unnamed families. Change only the
// rendered root span, leaving the app, nested spans and icon fonts intact.
bool _captureAllowed = false;
final _filled = <RenderParagraph>{};

Future<void> _fillFamilies(WidgetTester tester) async {
  for (var round = 0; round < 3; round++) {
    var changed = false;
    for (final paragraph in tester.allRenderObjects.whereType<RenderParagraph>()) {
      final span = paragraph.text;
      if (span is! TextSpan || span.style?.fontFamily != null) continue;
      paragraph.text = TextSpan(
        style: span.style?.copyWith(fontFamily: 'Roboto') ??
            const TextStyle(fontFamily: 'Roboto'),
        text: span.text,
        children: span.children,
        recognizer: span.recognizer,
        mouseCursor: span.mouseCursor,
        onEnter: span.onEnter,
        onExit: span.onExit,
        semanticsLabel: span.semanticsLabel,
        semanticsIdentifier: span.semanticsIdentifier,
        locale: span.locale,
        spellOut: span.spellOut,
      );
      _filled.add(paragraph);
      changed = true;
    }
    if (!changed) break;
    await tester.pumpAndSettle();
  }
}

List<String> _missingFamilies(WidgetTester tester) {
  final labels = <String>[];
  for (final object in tester.allRenderObjects) {
    final InlineSpan? span;
    if (object is RenderParagraph) {
      span = object.text;
    } else if (object is RenderEditable) {
      span = object.text;
    } else {
      continue;
    }
    if (span?.style?.fontFamily == null) {
      labels.add('${object.runtimeType}: ${span?.toPlainText()}');
    }
  }
  return labels;
}

Future<void> _scroll(WidgetTester tester, {bool bottom = false}) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pumpAndSettle();
  await _fillFamilies(tester);
  final position = tester
      .state<ScrollableState>(find.byType(Scrollable).first)
      .position;
  position.jumpTo(bottom ? position.maxScrollExtent : position.minScrollExtent);
  await tester.pumpAndSettle();
}

Future<void> _capture(
  WidgetTester tester,
  String feature,
  String filename, {
  bool brandCrop = false,
}) async {
  // Reopen the gate only after a successful save, even across test cases.
  expect(_captureAllowed, isTrue, reason: 'Q15 stopped before $filename');
  _captureAllowed = false;
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pumpAndSettle();
  // Let route animations and temporary demo messages finish before recording.
  await tester.pump(const Duration(seconds: 6));
  await tester.pumpAndSettle();
  await _fillFamilies(tester);
  final missing = _missingFamilies(tester);
  final exception = tester.takeException();
  debugPrint('Q15 $filename filled=${_filled.length} missing=$missing '
      'exception=$exception');
  expect(missing, isEmpty, reason: filename);
  expect(exception, isNull, reason: filename);
  _filled.clear();
  final boundary =
      _screen.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final brandCenter = brandCrop
      ? boundary.globalToLocal(tester.getRect(find.byType(BrandMark)).center)
      : null;
  await tester.runAsync(() async {
    final full = await boundary.toImage(pixelRatio: 3);
    expect(full.width, 1290);
    expect(full.height, 2796);
    ui.Image output = full;
    if (brandCrop) {
      final cropTop = (brandCenter!.dy * 3 - 60)
          .clamp(0.0, full.height - 120.0)
          .roundToDouble();
      debugPrint('Q10 $filename crop x=60 y=$cropTop width=1170 height=120');
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      canvas.drawImageRect(
        full,
        Rect.fromLTWH(60, cropTop, 1170, 120),
        const Rect.fromLTWH(0, 0, 1170, 120),
        Paint(),
      );
      final picture = recorder.endRecording();
      output = await picture.toImage(1170, 120);
      picture.dispose();
    }
    final bytes = (await output.toByteData(format: ui.ImageByteFormat.png))!;
    final directory = Directory('../APP/APPROVED/$feature/BUILT');
    await directory.create(recursive: true);
    await File(
      '${directory.path}/$filename',
    ).writeAsBytes(bytes.buffer.asUint8List());
    if (brandCrop) output.dispose();
    full.dispose();
  });
  expect(tester.takeException(), isNull, reason: filename);
  _captureAllowed = true;
}

void _inviteAmina(DemoConnectionsRepository connections) {
  connections.signIn(DemoLoginMethod.google, demoOmar.id);
  connections.registerAgreement('incoming-draft');
  connections.createInvite(
    'incoming-draft',
    ParticipantRole.party,
    intendedPersonId: demoAmina.id,
  );
  connections.signIn(DemoLoginMethod.apple, demoAmina.id);
}

Future<void> _person(WidgetTester tester, DemoPerson person) async {
  await _tap(tester, _key('draft-add-person'));
  await _tap(tester, _key('participant-method-wafaId'));
  await _enter(tester, 'participant-wafa-id', person.wafaId);
  await _tap(tester, _key('participant-find-id'));
  await _tap(tester, _key('draft-select-person'));
}

Future<void> _family(WidgetTester tester) async {
  await _tap(tester, find.text('Agreements').last);
  await _tap(tester, find.text("Mum's care costs"));
}

void main() {
  setUpAll(() async {
    final root =
        Platform.environment['FLUTTER_ROOT'] ??
        '/opt/homebrew/Caskroom/flutter/3.44.2/flutter';
    final directory = '$root/bin/cache/artifacts/material_fonts';
    final regular = File('$directory/Roboto-Regular.ttf');
    if (await regular.exists()) {
      final loader = FontLoader('Roboto');
      for (final weight in ['Regular', 'Medium', 'Bold']) {
        final file = File('$directory/Roboto-$weight.ttf');
        if (await file.exists()) {
          loader.addFont(
            Future.value(ByteData.sublistView(await file.readAsBytes())),
          );
        }
      }
      await loader.load();
    }
    final icons = File('$directory/MaterialIcons-Regular.otf');
    if (await icons.exists()) {
      final loader = FontLoader('MaterialIcons');
      loader.addFont(
        Future.value(ByteData.sublistView(await icons.readAsBytes())),
      );
      await loader.load();
    }
  });

  testWidgets('Q15 FilledButton control', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: wafaTheme,
        home: Scaffold(
          body: Row(
            children: [
              FilledButton(onPressed: () {}, child: const Text('iiii')),
              FilledButton(onPressed: () {}, child: const Text('MMMM')),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    double width(String label) => tester.getSize(find.text(label)).width;
    final beforeI = width('iiii');
    final beforeM = width('MMMM');
    await _fillFamilies(tester);
    final afterI = width('iiii');
    final afterM = width('MMMM');
    debugPrint('Q15 control before iiii=$beforeI MMMM=$beforeM '
        'after iiii=$afterI MMMM=$afterM');
    expect(beforeI, beforeM);
    expect(afterI, isNot(afterM));
    expect(tester.takeException(), isNull);
    _filled.clear();
    _captureAllowed = true;
  });

  testWidgets('dashboard attention, sections and Home brand crop', (
    tester,
  ) async {
    final repository = DemoAgreementRepository(
      clock: () => DateTime(2026, 10, 21),
    );
    final connections = signedInConnections();
    _inviteAmina(connections);
    await _mount(tester, repository: repository, connections: connections);
    expect(find.text('4 things'), findsOneWidget);
    await _capture(tester, 'DASHBOARD', 'w01_home__needs_you.png');
    await _capture(
      tester,
      'BRAND',
      'w30_in_app_mark__home_top.png',
      brandCrop: true,
    );
    await _tap(tester, find.byKey(const ValueKey(AgreementStatus.overdue)));
    await _scroll(tester);
    await _capture(tester, 'DASHBOARD', 'w06_section__list.png');
    await _tap(tester, find.byTooltip('Back'));
    await _tap(tester, find.byKey(const ValueKey(AgreementStatus.draft)));
    await _capture(tester, 'DASHBOARD', 'w07_section__empty.png');
  });

  testWidgets('calm Home', (tester) async {
    final repository = DemoAgreementRepository();
    final connections = signedInConnections();
    connections.registerAgreement('demo-rental-001');
    connections.registerAgreement('demo-loan-001');
    await _mount(
      tester,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: wafaTheme,
        home: WafaHome(
          repository: repository,
          connections: connections,
          onSignedOut: () {},
          clock: _morning,
        ),
      ),
    );
    expect(find.text('Nothing needs you today'), findsOneWidget);
    await _capture(tester, 'DASHBOARD', 'w02_home__nothing_needs_you.png');
  });

  testWidgets('new member Home with invitation', (tester) async {
    final repository = DemoAgreementRepository(seedSamples: false);
    final connections = signedInConnections();
    _inviteAmina(connections);
    await _mount(tester, repository: repository, connections: connections);
    expect(find.text('Welcome, Amina'), findsOneWidget);
    await _capture(tester, 'DASHBOARD', 'w03_home__new_member.png');
  });

  testWidgets('create type, equal, set, error and review', (tester) async {
    await _mount(
      tester,
      repository: DemoAgreementRepository(
        clock: () => DateTime(2026, 10, 13),
        seedSamples: false,
      ),
    );
    await _tap(tester, _key('create-agreement'));
    await _scroll(tester);
    await _capture(tester, 'AGREEMENTS', 'w08_create__type.png');
    await _scroll(tester, bottom: true);
    await _capture(tester, 'AGREEMENTS', 'w09_create__type_scrolled.png');
    await _tap(tester, _key('kind-familyAgreement'));
    await _tap(tester, _key('create-next'));
    await _person(tester, demoOmar);
    await _person(tester, demoSara);
    await _enter(tester, 'draft-title', 'Mum’s care costs');
    await _enter(tester, 'amount', '300');
    await _scroll(tester);
    await _capture(tester, 'AGREEMENTS', 'w10_create__details_equal.png');
    await _tap(tester, find.text('Set each amount'));
    await _enter(tester, 'draft-share-${demoAmina.id}', '100');
    await _enter(tester, 'draft-share-${demoSara.id}', '200');
    await _scroll(tester);
    await _capture(tester, 'AGREEMENTS', 'w11_create__details_set.png');
    await _tap(tester, _key('draft-role-${demoAmina.id}'));
    await _tap(tester, _key('draft-role-${demoSara.id}'));
    await _tap(tester, _key('draft-role-${demoSara.id}'));
    await _tap(tester, _key('create-next'));
    expect(find.text('Someone needs to owe a share.'), findsOneWidget);
    await _scroll(tester);
    await _capture(tester, 'AGREEMENTS', 'w12_create__details_error.png');
    await _tap(tester, _key('draft-role-${demoAmina.id}'));
    await _tap(tester, _key('draft-role-${demoAmina.id}'));
    await _tap(tester, _key('draft-role-${demoSara.id}'));
    await _tap(tester, find.text('Split equally'));
    await _enter(tester, 'amount', '300');
    await _tap(tester, _key('create-next'));
    expect(find.text('Save draft'), findsOneWidget);
    await _scroll(tester);
    await _capture(tester, 'AGREEMENTS', 'w13_create__review.png');
  });

  testWidgets('custom warning', (tester) async {
    await _mount(
      tester,
      repository: DemoAgreementRepository(
        clock: () => DateTime(2026, 10, 13),
        seedSamples: false,
      ),
    );
    await _tap(tester, _key('create-agreement'));
    await _tap(tester, _key('kind-customAgreement'));
    await _tap(tester, _key('create-next'));
    await _person(tester, demoOmar);
    await _enter(tester, 'amount', '300');
    await _scroll(tester, bottom: true);
    await _capture(tester, 'AGREEMENTS', 'w16_create__custom_warning.png');
  });

  testWidgets('verification levels and payer chooser', (tester) async {
    await _mount(tester);
    await _tap(tester, find.text('Profile').last);
    await _capture(tester, 'VERIFICATION', 'w17_profile.png');
    await _tap(tester, find.text('Verification'));
    await _capture(tester, 'VERIFICATION', 'w18_verification__email_only.png');
    await _tap(tester, find.widgetWithText(OutlinedButton, 'Add'));
    await _scroll(tester);
    await _capture(tester, 'VERIFICATION', 'w19_verification__basic.png');
    await _tap(tester, find.widgetWithText(OutlinedButton, 'Verify'));
    await _scroll(tester);
    await _capture(tester, 'VERIFICATION', 'w20_verification__verified.png');
    await _tap(tester, find.text('Demo: start again as email only'));
    await _tap(tester, find.byTooltip('Back'));
    await _family(tester);
    await _tap(tester, _key('record-payment'));
    expect(find.text('Who paid?'), findsOneWidget);
    await _capture(tester, 'VERIFICATION', 'w31_verification__who_paid.png');
  });

  testWidgets('own shared and private records, other person, many people', (
    tester,
  ) async {
    await _mount(tester);
    await _tap(tester, find.text('Profile').last);
    await _tap(tester, find.text('Your track record'));
    await _capture(tester, 'TRACK_RECORD', 'w21_track_record__mine_shared.png');
    await _tap(tester, find.text('Stop sharing my record'));
    await _capture(
      tester,
      'TRACK_RECORD',
      'w22_track_record__mine_private.png',
    );
    await _family(tester);
    await _scroll(tester);
    await _capture(tester, 'AGREEMENTS', 'w14_agreement__many_people.png');
    await _tap(tester, find.text('Record ›'));
    await _capture(
      tester,
      'TRACK_RECORD',
      'w23_track_record__other_person.png',
    );
  });

  testWidgets('signed, add and empty evidence', (tester) async {
    await _mount(tester);
    await _tap(tester, find.text('Agreements').last);
    await _tap(tester, find.text('Garden design'));
    await _scroll(tester);
    await _capture(tester, 'EVIDENCE', 'w24_evidence__list_signed.png');
    await _tap(tester, _key('add-evidence'));
    await _tap(tester, find.text('Receipt'));
    await _scroll(tester);
    await _capture(tester, 'EVIDENCE', 'w25_evidence__add.png');
    await _tap(tester, find.byTooltip('Back'));
    await _tap(tester, find.byTooltip('Back'));
    await _tap(tester, find.text('Family support'));
    await _scroll(tester);
    await _capture(tester, 'EVIDENCE', 'w26_evidence__empty.png');
  });

  testWidgets('draft evidence can be removed', (tester) async {
    final repository = DemoAgreementRepository(
      clock: () => DateTime(2026, 11, 10),
    );
    final draft = repository.createDraft(
      kind: ContractKind.sale,
      counterparty: 'Bilal Ahmed',
      title: 'Laptop sale',
      amountPence: 30000,
      dueDate: DateTime(2026, 12, 15),
    );
    await _mount(tester, repository: repository);
    await _tap(tester, find.text('Agreements').last);
    await _tap(tester, find.text(draft.title));
    await _tap(tester, _key('add-evidence'));
    await _tap(tester, find.text('Photo'));
    await _tap(tester, _key('choose-evidence-file'));
    await _tap(tester, find.byTooltip('Back'));
    await _scroll(tester);
    expect(find.byTooltip('Remove evidence'), findsOneWidget);
    await _capture(tester, 'EVIDENCE', 'w27_evidence__draft_removable.png');
  });
}
