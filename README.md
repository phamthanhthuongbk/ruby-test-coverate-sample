# Ruby on Rails Test Coverage Sample

Ruby on Railsを使用したテストカバレッジのサンプルプロジェクトです。Docker、RSpec、SimpleCov、GitHub Actions CIを含みます。

## 機能

- **Ruby on Rails 7.1**: 最新のRailsフレームワーク
- **Docker & Docker Compose**: コンテナ化された開発環境
- **PostgreSQL**: データベース
- **RSpec**: テストフレームワーク
- **SimpleCov**: コードカバレッジツール
- **GitHub Actions**: 継続的インテグレーション (CI)

## 必要な環境

- Docker
- Docker Compose

## セットアップ

### 1. リポジトリをクローン

```bash
git clone <repository-url>
cd ruby-test-coverate-sample
```

### 2. Dockerコンテナをビルド・起動

```bash
docker-compose build
docker-compose up -d
```

### 3. データベースのセットアップ

```bash
docker-compose exec web rails db:create
docker-compose exec web rails db:migrate
```

## テストの実行

### ローカルでテストを実行

```bash
docker-compose exec web bundle exec rspec
```

### カバレッジレポートの確認

テストを実行すると、`coverage/` ディレクトリにHTMLレポートが生成されます。

```bash
# ブラウザでレポートを開く
open coverage/index.html
```

カバレッジレポートには以下の情報が含まれます：
- 総カバレッジ率
- ファイルごとのカバレッジ
- カバーされていない行のハイライト

## GitHub Actions CI

このプロジェクトには、GitHub Actionsを使用したCI/CDパイプラインが設定されています。

### ワークフローの内容

- コードのチェックアウト
- Ruby環境のセットアップ
- 依存関係のインストール
- データベースのセットアップ
- RSpecテストの実行
- SimpleCovカバレッジレポートの生成
- テスト結果とカバレッジレポートのアーティファクトとしてアップロード
- カバレッジ閾値のチェック（80%以上）

### ワークフローのトリガー

- `main` または `develop` ブランチへのプッシュ
- `main` または `develop` ブランチへのプルリクエスト

## プロジェクト構造

```
.
├── .github/
│   └── workflows/
│       └── ci.yml              # GitHub Actions ワークフロー
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb
│   │   └── articles_controller.rb
│   └── models/
│       └── article.rb
├── config/
│   ├── application.rb
│   ├── boot.rb
│   ├── database.yml
│   ├── environment.rb
│   ├── environments/
│   │   ├── development.rb
│   │   └── test.rb
│   └── routes.rb
├── db/
│   ├── migrate/
│   │   └── 20240101000000_create_articles.rb
│   └── schema.rb
├── spec/
│   ├── controllers/
│   │   └── articles_controller_spec.rb
│   ├── factories/
│   │   └── articles.rb
│   ├── models/
│   │   └── article_spec.rb
│   ├── support/
│   │   ├── database_cleaner.rb
│   │   └── shoulda_matchers.rb
│   ├── rails_helper.rb
│   └── spec_helper.rb
├── docker-compose.yml
├── Dockerfile
├── Gemfile
├── Gemfile.lock
└── README.md
```

## 使用している主要なGem

- **rails** (~> 7.1.0): Webアプリケーションフレームワーク
- **pg** (~> 1.5): PostgreSQLアダプター
- **rspec-rails** (~> 6.0): RSpecテストフレームワーク
- **simplecov**: コードカバレッジ分析
- **factory_bot_rails**: テストデータ生成
- **faker**: ダミーデータ生成
- **shoulda-matchers** (~> 5.0): RSpecマッチャー
- **database_cleaner-active_record**: テスト間のデータベースクリーンアップ

## API エンドポイント

### Articles

- `GET /articles` - 全ての記事を取得
- `GET /articles/:id` - 特定の記事を取得
- `POST /articles` - 新しい記事を作成
- `PUT /articles/:id` - 記事を更新
- `DELETE /articles/:id` - 記事を削除

### リクエスト例

```bash
# 記事の作成
curl -X POST http://localhost:3000/articles \
  -H "Content-Type: application/json" \
  -d '{
    "article": {
      "title": "Sample Article Title",
      "body": "This is the article body with enough content",
      "author": "John Doe"
    }
  }'

# 全記事の取得
curl http://localhost:3000/articles
```

## 開発

### Railsコンソールの起動

```bash
docker-compose exec web rails console
```

### ログの確認

```bash
docker-compose logs -f web
```

### コンテナの停止

```bash
docker-compose down
```

### コンテナとボリュームの削除

```bash
docker-compose down -v
```

## SimpleCov 設定

SimpleCovは以下のように設定されています：

- **最小カバレッジ**: 80%
- **除外ディレクトリ**: `/bin/`, `/db/`, `/spec/`, `/config/`
- **グループ化**: Controllers, Models, Services, Helpers
- **出力形式**: HTML および JSON

カバレッジが80%未満の場合、CIは失敗します。

## ライセンス

MIT License
