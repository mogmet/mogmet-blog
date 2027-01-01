# mogmet-blog

もぐめっとのnote月報「もぐげっぽろぐ」を、Claude CodeとCodexいずれからでも同じ方針で執筆・編集できるリポジトリです。写真から体験を振り返り、感情が動く仕掛けと行動・KPIのつながりを考えます。

## 使い方

初期セットアップに依存パッケージやAPIキーは不要です。

```bash
cd /Users/mogmet/dev/mogmet-blog
./scripts/new-month.sh 2027-01
```

作成された `work/2027-01/input.md` に写真ごとのメモを書き、`work/2027-01/photos/` に元写真を入れます。本人のサムネ用画像がある場合は `author/` に、前月サムネなど画風の参考は `references/` に入れます。

リポジトリ直下で、好きな方のエージェントを起動します。

```bash
claude
# または
codex
```

あとは自然な言葉で依頼できます。

- 「2027年1月の月報を書いて。写真とinput.mdをもとに、これまでのnoteの雰囲気で。」
- 「1月の原稿をもっと口語っぽくして、見出しとタイトルに熱量を出して。」
- 「今月の出来事写真で、16:9の文字なしサムネを企画・生成して。」
- 「サムネの右側だけを修正して。他はそのままで。」
- 「記事公開用のFacebook/X投稿文を作って。Xは投稿できる長さに。」
- 「この月報を公開用として確定してpublishedに移して。」

## 構成

```text
AGENTS.md                   Claude Code / Codex の共通ルール
CLAUDE.md                   AGENTS.mdを読み込む入口
docs/
  editorial-guide.md         発信軸、記事構成、口語、KPI、SNS文の具体的な方針
  image-guide.md             サムネ・記事写真・画像編集の方針
  references.md              過去記事と好みの出典
templates/
  monthly-input.md           1か月分の最小入力テンプレート
  cover-brief.md             画像生成用の素材対応・構図・プロンプト
scripts/new-month.sh          月次作業フォルダの初期化
work/YYYY-MM/                非公開の作業領域（Git管理外）
  input.md
  photos/                    月内の実際の出来事
  author/                    もぐめっとの本人参照画像
  references/                参考画像
  article.md                 記事原稿（作成後）
  cover-brief.md             サムネ仕様・プロンプト（作成後）
  cover.png                  生成結果（生成できた場合）
  review.md                  要確認事項・公開前チェック（作成後）
  social.md                  拡散用投稿文（必要に応じて）
published/YYYY-MM/           公開してよいと確認した完成物のみ
```

`work/` は本人写真や家族の写真、未公開案件情報を扱うので初期設定ではGit管理外です。バックアップの要否は別途決めてください。`published/` に配置するだけで外部へ投稿・pushするわけではありません。

## 画像生成について

このリポジトリは画像生成の**方針と再現可能な指示書**を提供します。Claude CodeやCodexの画像生成能力・MCP・API等は各実行環境に依存するため、特定の生成サービスは自動設定しません。対応する画像生成ツールが使用可能なら実画像を作り、使用できなければ素材一覧と生成プロンプトを保存します。成功していない画像生成を完了扱いにしません。

## ルールの更新

共通方針は `AGENTS.md` のみで管理し、細部は `docs/` を更新します。Claude Codeでは `CLAUDE.md` の `@AGENTS.md` で同じ原典を読みます。設定ファイルの重複管理は不要です。

過去記事の参照先は `docs/references.md`。古い記事の役職・目標・数値などは再利用する前に最新情報を確認してください。
