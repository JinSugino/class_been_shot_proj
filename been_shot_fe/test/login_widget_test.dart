import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';
import 'package:been_shot_fe/screens/login.dart'; // ※ご自身のプロジェクト名に変更してください
import 'package:been_shot_fe/services/dio.dart';

void main() {
  late Dio dio;
  late DioAdapter dioAdapter;

  setUp(() {
    // シングルトンのDioインスタンスを取得し、モック用アダプターを差し込む
    dio = DioClient().unauthDio;
    dioAdapter = DioAdapter(dio: dio);
  });

  testWidgets('ログイン成功時：SnackBarに「ログインしました」が表示されること', (WidgetTester tester) async {
    // 1. POST /api/auth/token/ に対するモック応答を設定（200 OK）
    const route = 'http://localhost:8000/api/auth/token/';
    dioAdapter.onPost(
      route,
      (server) => server.reply(200, {'access': 'fake_token', 'refresh': 'fake_refresh'}),
      data: Matchers.any,
    );

    // 2. ログイン画面を描画
    await tester.pumpWidget(
      const MaterialApp(
        home: LoginPage(),
      ),
    );

    // 3. メールアドレスとパスワードを入力欄に入力
    await tester.enterText(find.byType(TextFormField).at(0), 'test@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');

    // 4. 「ログイン」ボタンをタップ
    await tester.tap(find.widgetWithText(ElevatedButton, 'ログイン'));
    
    // 画面の再描画（アニメーションや非同期処理の開始）
    await tester.pump();

    // 5. 通信中のローディング（CircularProgressIndicator）が出ているか検証
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // 非同期処理がすべて完了するまで待機
    await tester.pumpAndSettle();

    // 6. 「ログインしました」SnackBarが表示されているか検証
    expect(find.text('ログインしました'), findsOneWidget);
  });

  testWidgets('認証失敗時（401）：SnackBarに「ログインに失敗しました」が表示されること', (WidgetTester tester) async {
    // 1. POST /api/auth/token/ に対するモック応答を設定（401 Unauthorized）
    const route = 'http://localhost:8000/api/auth/token/';
    dioAdapter.onPost(
      route,
      (server) => server.reply(401, {'detail': 'No active account found with the given credentials'}),
      data: Matchers.any,
    );

    // 2. 画面描画と入力
    await tester.pumpWidget(
      const MaterialApp(
        home: LoginPage(),
      ),
    );

    await tester.enterText(find.byType(TextFormField).at(0), 'wrong@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'wrongpass');

    // 3. ボタンタップ
    await tester.tap(find.widgetWithText(ElevatedButton, 'ログイン'));
    await tester.pumpAndSettle();

    // 4. エラーの SnackBar と TextFormField の errorText を検証
    expect(find.text('ログインに失敗しました'), findsOneWidget);
expect(find.text('No active account found with the given credentials'), findsNWidgets(2));
  });
}