# try_ruby_box

Rails 上で Ruby::Box を使い、String#upcase の挙動を BOX ごとに切り替えるデモアプリです。

## 何をデモするか

- BOX A では String#upcase を上書き
- BOX B では通常の String#upcase を利用
- 同じ式でも、どの BOX で評価するかで表示結果が変わることを確認

## 動作環境

- Ruby 4.0.2

## セットアップ

依存 gem をインストール

```
bundle install
```

## 起動方法

このデモは RUBY_BOX=1 を付けて起動してください。`ruby: warning: Ruby::Box is experimental, and the behavior may change in the future!`の警告がでます。

```
RUBY_BOX=1 bin/rails server
```

## デモの見方

起動後、以下の URL を開いてください。

- http://localhost:3000/boxes/a
- http://localhost:3000/boxes/b

またはルートにアクセスすると /boxes/b にリダイレクトされます。

- http://localhost:3000/

期待される挙動:

- /boxes/a は上書き済み upcase の結果を表示
  - ![BOX A の表示](app/assets/images/demo_a.png)
- /boxes/b は通常の RUBYKAIGI を表示
  - ![BOX B の表示](app/assets/images/demo_b.png)

## 実装ポイント

- BOX 定義: config/initializers/ruby_box_demo.rb
- ルーティング: config/routes.rb
- コントローラ: app/controllers/boxes_controller.rb
- ビュー: app/views/boxes/show.html.erb
- ヘルパー: app/helpers/application_helper.rb

ERB をそのまま評価するとメイン BOX で実行されます。
ビュー内の式はヘルパー経由で選択中の BOX で評価しています。
