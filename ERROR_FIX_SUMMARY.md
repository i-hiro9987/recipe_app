# ✅ Rails Server エラー解消レポート

## 発生していたエラー

### 1. Logger依存関係エラー
```
uninitialized constant ActiveSupport::LoggerThreadSafeLevel::Logger (NameError)
```

**原因**: Ruby 2.7.8とRails 6.0.6で、logger gemの新しいバージョンとの非互換性

**解決方法**:
1. `Gemfile`にloggerバージョンを固定
2. `config/boot.rb`でloggerを事前にrequire

### 2. Webpacker設定ファイル不在エラー
```
Webpacker configuration file not found
```

**原因**: プロジェクト作成時にWebpackerが完全にセットアップされていなかった

**解決方法**:
```bash
bin/rails webpacker:install
```

### 3. Yarn整合性チェックエラー
```
Your Yarn packages are out of date!
Couldn't find a script named "check".
```

**原因**: 
- Yarn 4の新しいPnP (Plug'n'Play)モードとWebpacker 4の互換性問題
- `check_yarn_integrity: true`がdevelopment環境で有効になっていた

**解決方法**:
1. `.yarnrc.yml`でnode_modulesモードに切り替え
2. `config/webpacker.yml`の`check_yarn_integrity`をfalseに設定

---

## 実施した修正

### 修正1: Gemfileにlogger追加

**ファイル**: `Gemfile`

```ruby
# Fix logger compatibility issue with Ruby 2.7
gem 'logger', '~> 1.4.2'
```

その後:
```bash
bundle update logger
```

### 修正2: config/boot.rbでloggerを事前読み込み

**ファイル**: `config/boot.rb`

```ruby
ENV['BUNDLE_GEMFILE'] ||= File.expand_path('../Gemfile', __dir__)

require 'bundler/setup' # Set up gems listed in the Gemfile.
require 'logger' # Require logger before bootsnap to fix compatibility issue
require 'bootsnap/setup' # Speed up boot time by caching expensive operations.
```

### 修正3: Webpackerインストール

```bash
bin/rails webpacker:install
```

### 修正4: Yarnをnode_modulesモードに設定

**ファイル**: `.yarnrc.yml` (新規作成)

```yaml
nodeLinker: node-modules
```

その後:
```bash
yarn install
```

### 修正5: Webpacker設定でYarnチェック無効化

**ファイル**: `config/webpacker.yml`

56行目を変更:
```yaml
# 変更前
check_yarn_integrity: true

# 変更後
check_yarn_integrity: false
```

または一括変更:
```bash
sed -i '' '56s/check_yarn_integrity: true/check_yarn_integrity: false/' config/webpacker.yml
```

---

## 確認結果

### サーバー起動成功

```bash
bin/rails server
```

**出力**:
```
=> Booting Puma
=> Rails 6.0.6.1 application starting in development 
=> Run `rails server --help` for more startup options
Puma starting in single mode...
* Version 4.3.12 (ruby 2.7.8-p225), codename: Mysterious Traveller
* Min threads: 5, max threads: 5
* Environment: development
* Listening on tcp://127.0.0.1:3000
* Listening on tcp://[::1]:3000
Use Ctrl-C to stop
```

### ブラウザアクセス成功

http://localhost:3000 にアクセスして、Railsのウェルカムページが表示されることを確認

```
Yay! You're on Rails!
Rails version: 6.0.6.1
```

---

## 今後の注意点

### 警告メッセージについて

以下の警告は無視して問題ありません（機能には影響しません）:

```
warning: already initialized constant Net::ProtocRetryError
warning: already initialized constant Net::BufferedIO::BUFSIZE
warning: already initialized constant Net::NetPrivate::Socket
```

これはRuby 2.7の標準ライブラリとnet-protocol gemの定数重複によるもので、動作に支障はありません。

### サーバー起動コマンド

```bash
# 通常の起動
bin/rails server

# または短縮形
bin/rails s

# ポート指定
bin/rails s -p 4000

# バックグラウンド起動
bin/rails s -d

# 停止（バックグラウンドの場合）
cat tmp/pids/server.pid | xargs kill
```

---

## 環境情報まとめ

- **Ruby**: 2.7.8
- **Rails**: 6.0.6.1
- **Bundler**: 2.1.4
- **Node.js**: v24.16.0
- **Yarn**: 4.16.0
- **Webpacker**: 4.3.0

---

## Phase 2以降へ

これで環境準備が完全に完了しました！

次のステップ:
```bash
# Task 2-1: Category scaffold生成
rails generate scaffold Category name:string description:text
```

頑張ってください！ 🎉
