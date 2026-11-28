# macOS PC Setup Package

ITエンジニア向けの macOS セットアップを [Homebrew Bundle](https://docs.brew.sh/Brew-Bundle-and-Brewfile) で管理します。各プロファイルの `Brewfile` は編集・レビュー可能です。

## Quick start

まず [公式手順](https://brew.sh/) で Homebrew を導入してください。スクリプトは Homebrew 自体を勝手にインストールしません。

```bash
git clone https://github.com/codetea-ping999/pc-setup-package-mac.git
cd pc-setup-package-mac

./install.sh --dry-run base dev
./install.sh base dev
./install.sh all
```

## Profiles

| Profile | 用途 | 主なツール |
| --- | --- | --- |
| `base` (default) | 普段使い | Git, gh, jq, ripgrep, fd, VS Code, iTerm2 |
| `dev` | アプリ開発 | Python 3.12, Node.js, Go, uv, Docker Desktop, DBeaver, Postman |
| `cloud` | クラウド・DevOps | AWS CLI, Azure CLI, Google Cloud CLI, Terraform, kubectl, Helm |
| `security` | 防御・管理 | Nmap, GnuPG, Wireshark, KeePassXC |
| `ai` | ローカル推論 | Ollama |

引数を省略すると `base` のみ、`all` は全部です。プロファイル間の重複パッケージは Homebrew Bundle によって再確認されます。

## Maintenance and safety

- `Brewfiles/<profile>.Brewfile` に `brew` / `cask` を追記してカタログを拡張できます。
- Terraform は Homebrew core ではなく、HashiCorp の公式 `hashicorp/tap/terraform` から導入します。
- `--dry-run` は実行コマンドを表示し、何もインストールしません。
- 実行時は `brew bundle install --no-upgrade` を使い、既存ツールの一括アップグレードを避けます。再実行可能です。
- 既存アプリの削除や `brew bundle cleanup`、`sudo` の自動実行、未知の URL のシェル実行は行いません。
- Docker Desktop の企業利用ライセンスや Apple Silicon/Intel の対応、アプリの初期ログインは別途確認してください。
- macOS や Homebrew のバージョンによって利用できないパッケージがあります。エラー時は該当の `Brewfile` を確認してください。

GitHub Actions はシェル構文と `--dry-run` を検証します。実アプリの導入は実行しません。
