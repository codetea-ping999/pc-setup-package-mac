# macOS PC Setup Package

Review command-line tools and desktop apps together in a Brewfile for each profile.

プロファイル別の Brewfile で CLI ツールとデスクトップアプリをまとめて確認できます。

![macOS setup diagram / 説明図 — Homebrew Bundle · Brewfile · Formulae · Casks](docs/setup.svg)

## Preview / 導入前の確認

Use Git and Bash. Review the [script](install.sh) and [catalog](Brewfiles/). The last two commands preview `base` + `dev` and list the `fullstack` preset without installing packages.

[スクリプト](install.sh)と[一覧](Brewfiles/)を確認してください。末尾の2行は基本・開発ツールの導入予定と `fullstack` の内容を表示するだけです。

```bash
git clone https://github.com/codetea-ping999/pc-setup-package-mac.git
cd pc-setup-package-mac
./install.sh --dry-run base dev
./install.sh --preset fullstack --list
```

## Install / 実際のインストール

Bash can preview the files without Homebrew. Install [Homebrew](https://brew.sh/) separately before applying. Each profile runs `brew bundle install --no-upgrade`. Check cask compatibility with your Mac and review Docker Desktop licensing. Model downloads and app sign-in are separate.

プレビューは Bash だけで可能です。導入前に Homebrew を別途用意してください。プロファイルごとに `--no-upgrade` で処理します。

**Apply the first preview only / 最初に確認した基本・開発ツールを導入**

```bash
./install.sh base dev
```

## Selection / 選び方

The default is `base`. Choose individual profiles or one preset. `all` selects all six profiles. Review the HashiCorp tap entry for Terraform in the cloud profile. A preview reads local files and cannot confirm package availability.

省略時は `base` のみです。個別指定とプリセットは併用できません。`all` は全6種類です。プレビューでは配布状況まで確認できません。

## Profiles

| Profile | 用途 | Examples / 主なツール |
| --- | --- | --- |
| `base` (default) | 普段使い | Git, gh, jq, ripgrep, fd, VS Code, iTerm2 |
| `dev` | アプリ開発 | Python 3.12, Node.js, Go, uv, Docker Desktop, DBeaver, Postman |
| `cloud` | クラウド・DevOps | AWS CLI, Azure CLI, Google Cloud CLI, Terraform, kubectl, Helm |
| `security` | 防御・管理 | Nmap, GnuPG, Wireshark, KeePassXC |
| `ai` | ローカル推論 | Ollama |
| `shell` | モダンな CLI | Starship, bat, zoxide, chezmoi, mise, tmux |

引数を省略すると `base` のみ、`all` は全部です。プロファイル間の重複パッケージは Homebrew Bundle によって再確認されます。

### Presets

| Preset | Profiles / 含まれるプロファイル | 想定用途 |
| --- | --- | --- |
| `minimal` | base | 新しい Mac の基礎環境 |
| `fullstack` | base + dev + cloud + shell | Web/バックエンド・インフラ開発 |
| `ai-lab` | base + dev + ai + security + shell | ローカル AI・検証用ツール |

`--preset` と個別プロファイルは同時指定できません。`--list` は一覧表示のみを行います。`shell` はプロンプトや dotfiles を自動変更しません。

## Maintenance and safety

- `Brewfiles/<profile>.Brewfile` に `brew` / `cask` を追記してカタログを拡張できます。
- Terraform は Homebrew core ではなく、HashiCorp の公式 `hashicorp/tap/terraform` から導入します。
- `--dry-run` は実行コマンドを表示し、何もインストールしません。
- 実行時は `brew bundle install --no-upgrade` を使い、既存ツールの一括アップグレードを避けます。再実行可能です。
- 既存アプリの削除や `brew bundle cleanup`、`sudo` の自動実行、未知の URL のシェル実行は行いません。
- Docker Desktop の企業利用ライセンスや Apple Silicon/Intel の対応、アプリの初期ログインは別途確認してください。
- macOS や Homebrew のバージョンによって利用できないパッケージがあります。エラー時は該当の `Brewfile` を確認してください。

GitHub Actions はシェル構文と `--dry-run` を検証します。実アプリの導入は実行しません。

## 参考にしたプロジェクト

- [thoughtbot/laptop](https://github.com/thoughtbot/laptop) — 事前に内容を確認するセットアップ手順と CLI ツール選定
- [geerlingguy/mac-dev-playbook](https://github.com/geerlingguy/mac-dev-playbook) — 再実行できる環境構築と CI 検証
- [chezmoi](https://www.chezmoi.io/) — dotfiles を別管理する方針

設計思想を参考にした独立実装です。上記のコードや設定ファイルのコピーはしていません。
