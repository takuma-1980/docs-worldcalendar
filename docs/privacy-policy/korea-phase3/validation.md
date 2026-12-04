# Phase 3 検証結果

2026-11-23 JST。`fix-privacy-policy`。公開・mainへのマージ・デプロイは未実施。

| 検証 | 結果 |
|---|---|
| production Jekyllビルド | 成功。`BUNDLE_PATH=vendor/bundle JEKYLL_ENV=production bundle exec jekyll build --trace` |
| 公開出力・リンク | `python3 scripts/check_site.py _site`：54ページ、1,727内部リンク／画像、0エラー |
| 既存文書保持・SEO | `python3 scripts/check_contracts.py _site`：54 HTML、50 sitemap URL、0エラー |
| 既存コンテンツポリシー統合試験 | `BUNDLE_PATH=vendor/bundle bundle exec ruby scripts/check_content_policy.rb`：成功。news順序、個別経路、草案除外、古い出力削除、不正メタデータ拒否 |
| JS・問い合わせ・言語・新規公開防止テスト | `node --test tests/*.test.cjs`：21件成功（既存18＋新規3） |
| 韓国語文書の非公開 | `tests/korean-drafts.test.cjs`：docsと3つのko経路が出力されない、本文・予定URL・ko hreflangがHTML/XML等に漏れないことを検証 |
| 草案問い合わせの無効化 | 同テスト：全操作要素disabled、チェックなし、script／form／mailto／インラインイベント／送信先data属性なし。メール本文とチェックの文案・説明版が一致 |
| 草案相互リンク | 同テスト：3草案の相対リンクと再利用CSSがすべて実在 |
| 日英公開ページ不変 | HEADを`git archive`した一時ソースと現在ツリーを同環境でproductionビルド。生成物101ファイルのパスとSHA-256を比較し、差分0。サイトマップ・ナビ・hreflang・JS/CSSも含む |
| git差分・空白 | `git diff --check`成功。追加ファイルにも`git diff --no-index --check /dev/null <file>`で空白エラーがないことを確認 |
| 法令・意味・韓国語 | [根拠と照合](review-and-sources.md)に記録。専門家の適合審査・母語話者の最終校正は未実施 |

## 実行環境と限界

ローカルRubyは4.0.9、Jekyll4.4.1。リポジトリ`.ruby-version`／CIは3.3.11。単純な`bundle check`ではvendorのgemが探索されず失敗したが、既存の `BUNDLE_PATH=vendor/bundle` で依存が充足し全チェックを実行できた。gem追加・ロックファイル変更は不要だった。コンテンツポリシー試験ではRuby4と同梱Bundler2.5.22の定数再定義警告が出たが終了コード0。Ruby3.3.11のGitHub Actionsそのものは未実行で、同一環境での成功とは主張しない。

比較元：`/private/tmp/worldcalendar-phase3-baseline-source`（HEADの追跡ファイル）。比較出力：`/private/tmp/worldcalendar-phase3-baseline-site` と `_site`。初回の空ディレクトリ未作成による展開失敗後、ディレクトリを作成して展開・ビルド・比較を完了した。生成物はgit管理対象外。

静的草案に送信処理を接続していないため、韓国語方式Bの実メール作成・送信は試験していない。既存日英方式Bの挙動は既存テストで検証。Android実機／AAB通信、Google契約・Console、公開中ページの最新本文は再検証していない。これらは[公開ゲート](open-items.md)へ引き継ぐ。

## 再実行

リポジトリルートで上表のコマンドを実行する。新規テストは実際のproductionビルド後に実行すること。別出力を検証する場合は `KOREAN_DRAFT_SITE=/absolute/output node --test tests/korean-drafts.test.cjs` を使用できる。草案の公開移動時にはこのガードを削除するだけで承認に代えず、open-items全件の完了条件・必要な同意実装・正式承認を確認する。

## T06：16歳以上方針反映後の再検証（2026-11-23）

- production Jekyllビルド：`BUNDLE_PATH=vendor/bundle JEKYLL_ENV=production bundle exec jekyll build --trace`、成功。
- `node --test tests/*.test.cjs`：21件成功、失敗0。韓国語草案の公開出力除外、問い合わせのdisabled維持・送信処理なし、相互リンクを含む。
- `python3 scripts/check_site.py _site`：54ページ、1,727内部リンク／画像、0エラー。
- `python3 scripts/check_contracts.py _site`：54 HTML、50 sitemap URL、0エラー。
- 作業開始時と再ビルド後の`_site`全ファイルのパス・SHA-256比較：差分0。日英公開ページ・ナビ・サイトマップも不変。
- 作業開始時のソースハッシュと比較し、変更はPhase 2・3の内部文書／韓国語草案に限定。日英公開文書、設定、JS/CSS、Androidコードは変更していない。
- `git diff --check`と、未追跡を含む変更文書の行末空白検査：成功。今回新規テストの追加・既存テスト変更なし。
- 内部文案照合：韓国語3草案に満16歳以上、未成年契約と個人情報同意の区別を反映。14歳未満の情報処理義務は残ると明示し、方式Bのチェック・メール本文同意文を維持。対象年齢が未確定という旧記述を対象ファイルから除去。

比較用ハッシュ記録：`/private/tmp/worldcalendar-t06-before.json`と`/private/tmp/worldcalendar-t06-site-before.json`。今回の検証は文書・非公開性・既存サイトの回帰確認。Android実機・広告要求、Google Play／AdMobの現管理画面、法適合性の専門家確認は未実施。保護者同意機能・年齢確認画面も未実装。既存`korea-phase3.zip`は今回更新しておらず、最新の原本は本ディレクトリ内のファイルとする。

## 2026-11-29 NPA継続方針改修の検証

`fix-privacy-policy`。正式な法律意見書ではなく、公開・実装判断用の参考資料。今回の変更は非公開のMarkdownのみ。既存Android・設定・日本語公開文書・韓国語ヘルプを変更しない。

| 検証 | 今回の結果 |
|---|---|
| productionビルド | `BUNDLE_PATH=vendor/bundle JEKYLL_ENV=production bundle exec jekyll build --trace` 成功 |
| 既存韓国草案テスト | `node --test tests/korean-drafts.test.cjs` 3件成功。草案出力なし、問い合わせ送信不可、草案相互リンクを確認 |
| 内部リンク | `python3 scripts/check_site.py _site` 54ページ・1,727リンク／画像、エラー0 |
| 保持・SEO | `python3 scripts/check_contracts.py _site` 54 HTML・50 sitemap URL、エラー0 |
| 公開生成物の比較 | 作業前ハッシュと再ビルド後の全101ファイルのパス・SHA-256が一致。日英本文・サイトマップ・ナビ等を含む |
| ソース変更範囲 | 日本語公開方針・規約、`helps/ko`本文と公開設定は作業前ハッシュと一致。Android作業ツリーはクリーン |
| 文書 | 変更Markdownの相対リンク実在・行末空白・表構造を検証。新規テストコード追加なし |
| 原本・旧判断 | 旧4資料ZIPのSHA-256一致を確認。旧推奨撤回の理由を記録し、過去の試験・証拠本文は保持 |
| 法務・実機等 | 韓国専門家の確認・母語話者校了・新規Androidビルド／通信試験は未実施。Console現値はブラウザ参照接続の失効で未取得。設定変更なし |

全体の未解決事項・順序は[T07公開チェックリスト](../korea-phase2/T07-open-decisions.md)、草案に不足する法定情報は[改修レビュー](review-and-sources.md)。草案の日付は施行日ではなく、同意・撤回機能を実装済みとする記録ではない。旧ZIPは履歴であり、最新の成果物はリポジトリ内の原本。

### 今回の変更・追加ファイル一覧

- [docs/privacy-policy/korea-phase2/README.md](../korea-phase2/README.md)
- [docs/privacy-policy/korea-phase2/T05-KR-admob-decision.md](../korea-phase2/T05-KR-admob-decision.md)
- [docs/privacy-policy/korea-phase2/T05-KR-admob-evidence.md](../korea-phase2/T05-KR-admob-evidence.md)
- [docs/privacy-policy/korea-phase2/T05-KR-admob-google-questions.md](../korea-phase2/T05-KR-admob-google-questions.md)
- [docs/privacy-policy/korea-phase2/T05-KR-google-response-assessment.md](../korea-phase2/T05-KR-google-response-assessment.md)
- [docs/privacy-policy/korea-phase2/T05-KR-research.md](../korea-phase2/T05-KR-research.md)
- [docs/privacy-policy/korea-phase2/T06-children.md](../korea-phase2/T06-children.md)
- [docs/privacy-policy/korea-phase2/T07-compliance-requirements.md](../korea-phase2/T07-compliance-requirements.md)
- [docs/privacy-policy/korea-phase2/T07-consent-notice.md](../korea-phase2/T07-consent-notice.md)
- [docs/privacy-policy/korea-phase2/T07-implementation-options.md](../korea-phase2/T07-implementation-options.md)
- [docs/privacy-policy/korea-phase2/T07-open-decisions.md](../korea-phase2/T07-open-decisions.md)
- [docs/privacy-policy/korea-phase2/T07-pipa-legal-assessment.md](../korea-phase2/T07-pipa-legal-assessment.md)
- [docs/privacy-policy/korea-phase2/T07-play-console-tasks.md](../korea-phase2/T07-play-console-tasks.md)
- [docs/privacy-policy/korea-phase2/evidence-and-sources.md](../korea-phase2/evidence-and-sources.md)
- [docs/privacy-policy/korea-phase2/release-matrix.md](../korea-phase2/release-matrix.md)
- [docs/privacy-policy/korea-phase3/README.md](README.md)
- [docs/privacy-policy/korea-phase3/drafts/privacy-policy/ko/index.md](drafts/privacy-policy/ko/index.md)
- [docs/privacy-policy/korea-phase3/drafts/terms-of-use/ko/index.md](drafts/terms-of-use/ko/index.md)
- [docs/privacy-policy/korea-phase3/open-items.md](open-items.md)
- [docs/privacy-policy/korea-phase3/review-and-sources.md](review-and-sources.md)
- [docs/privacy-policy/korea-phase3/validation.md](validation.md)
- [docs/privacy-policy/korea-phase4/README.md](../korea-phase4/README.md)
- [docs/privacy-policy/korea-phase4/T11-fix-plan.md](../korea-phase4/T11-fix-plan.md)
- [docs/privacy-policy/korea-phase4/T11-implementation-report.md](../korea-phase4/T11-implementation-report.md)
- [docs/privacy-policy/korea-phase4/T11-investigation.md](../korea-phase4/T11-investigation.md)
- [docs/privacy-policy/korea-phase4/T11-test-plan.md](../korea-phase4/T11-test-plan.md)

開始時から変更されていた`docs/.DS_Store`と、前段で作成済みの旧版ZIPは今回編集しない。新規の要件一覧・Playタスク以外は既存資料の更新を優先した。

## 2026-11-29 T07暫定管理・Android実装設計の検証

### 今回の範囲と判断履歴

`docs-worldcalendar`の`fix-privacy-policy`、開始HEAD `b268d30170de19d4aa19c25c5a66397869e77101`。このコミットに今回変更前の文書・専門家前提の工程が残る。既存ZIP・Google回答要旨／原本未確認の記録・法令調査・過去検証本文を削除していない。新規資料は増やさず、Android設計を既存の実装方針書に統合した。

変更理由：専門家レビューの直近予定がないため、開発者がA確認済み／B判断保留／C実装準備可能で管理する。直近実行をP0→P1にし、法的確認事項・公開前受入条件は保持する。文書上の設計準備と、基盤実装の受入、韓国公開の法的条件充足を分離した。法的条件は未充足／公開判定保留。

Android参照：`/Volumes/ExtSSD/Projects/WorldCalendar`、`feat-for-korean`、HEAD `fec93742bbd2fc55f58dbb86eafb7fbaebf0e78b`。開始・終了時クリーン。ソース読取と既存生成物読取のみ。Provider・既存debug/release生成物とreportの不一致、主要証拠SHAは[設計第2節](../korea-phase2/T07-implementation-options.md)へ記録した。不一致は解消したと扱わずP0-03へ残す。

### 変更ファイル一覧（8件、非公開Markdownのみ）

| ファイル | 今回の変更 |
|---|---|
| [Phase 2 README](../korea-phase2/README.md) | 現行管理方針への入口注記 |
| [T07対応要件](../korea-phase2/T07-compliance-requirements.md) | A/B/C一覧、保留の根拠・不足理由・影響、確認資料と版の限界 |
| [T07同意仕様](../korea-phase2/T07-consent-notice.md) | 5状態、区分未確定時の遮断、画面順序・版・保存・拒否／撤回／復元 |
| [T07実装設計](../korea-phase2/T07-implementation-options.md) | Androidの具体配置・Provider・全要求とSDK更新・共通許可・タスク・韓国語依存・次回依頼 |
| [T07判断保留](../korea-phase2/T07-open-decisions.md) | 開発者管理、実施順序、二つの完了判定と技術受入、公開リスク |
| [T07法的評価](../korea-phase2/T07-pipa-legal-assessment.md) | 過去の専門家前提と現行タスクを区別する入口注記。根拠本文保持 |
| [Phase 3未決台帳](open-items.md) | 管理者・保留ID・P0/P1/P2依存を接続。法的論点・公開条件保持 |
| [Phase 3検証](validation.md) | 本記録を追記。過去結果は保持 |

### 検証結果

| 検証 | 今回の結果 |
|---|---|
| productionビルド | `BUNDLE_PATH=vendor/bundle JEKYLL_ENV=production bundle exec jekyll build --trace`、成功 |
| 既存テスト全体 | `node --test tests/*.test.cjs`：27件中26成功・0失敗・1スキップ。スキップはローカル韓国語プレビュー用。production除外試験は成功 |
| 公開リンク | `python3 scripts/check_site.py _site`：54ページ・1,727内部リンク／画像、0エラー |
| 保持・SEO | `python3 scripts/check_contracts.py _site`：54 HTML・50 sitemap URL、0エラー |
| コンテンツポリシー | `BUNDLE_PATH=vendor/bundle bundle exec ruby scripts/check_content_policy.rb`：成功。news順序、detail route、草案除外、stale output除去、metadata拒否を確認 |
| 公開生成物 | 作業前とproductionビルド後の全101ファイルのパス・SHA-256が一致。日英本文・ナビ・sitemap等不変 |
| 内部資料 | 変更Markdownの相対リンク実在・表の列数・`git diff --check`を確認。管理3区分と規範の分類を別軸とし、旧A番号は新P番号の対応に残した |
| 公開対象外 | `_config.yml`の`docs`・`helps/ko`除外、草案`published: false`、ko問い合わせ送信不可を維持。既存テストで出力・リンク漏れなし |
| 変更制約 | git差分は上記8件のみ。Androidコード・AdMob／Firebase／Play設定・韓国語草案本文・help本文・日本向け公開文書は未変更。公開・提出・mainマージなし |

実行環境は既存記録と同じローカルRuby4.0.9／Bundler2.5.22。コンテンツポリシー試験の定数再定義警告は既存環境由来で終了コード0。CIのRuby3.3.11では今回未実行。新規テストコードは追加していない。

公開生成物の作業前ハッシュ記録は`/private/tmp/t07-preparation-site-before.json`。主要Android証拠ハッシュは設計書内に保持。作業用の文書書換え一時スクリプトは削除した。

### 未解決事項・検証の限界

B01〜07／C01〜13・P3台帳の法的確認は未了。必要同意区分、開発者とGoogleの責任分担、提供／移転分類、国・受領法人・保持期間、16〜18歳契約、証跡の証明十分性・期限、権利受付等は確定していない。SDK初期化前／撤回後の実通信、NPAの実信号、初期化時プリロード、復元の実挙動、同一ビルドの最終AABは未検証。Google現設定・実契約版、母語話者校了・専門家確認も未実施。文書検証の成功でこれらを充足扱いしない。

次のAndroid依頼は[設計第8節](../korea-phase2/T07-implementation-options.md)のP0-01〜04。韓国NPA継続方針は維持し、必要な条件が未確定のまま韓国公開可とは判定しない。

## KR-R01方式A反映・KR-R02再設計の検証（2026-12-04 JST）

開始HEAD: Web `b268d30170de19d4aa19c25c5a66397869e77101`、Android `749c4b58e8c2856afd3b946e493a8ae80aea4cab`。Web開始時の8ファイルの未コミット変更を保持し、ローカル版を比較基準にした。過去の記録は削除していない。

| 今回実施した検証 | 結果・限界 |
|---|---|
| productionビルド | `/private/tmp/kr-r01-r02/web`（改修版）と `web-baseline`（開始ローカル版）で `BUNDLE_PATH=/Volumes/ExtSSD/app/docs-worldcalendar/vendor/bundle JEKYLL_ENV=production bundle exec jekyll build --trace` 成功 |
| 出力比較 | 両production出力101ファイルの相対パスとSHA-256一致。日英公開ページ、sitemap、ナビ、CSS/JSに変更なし |
| 既存JS・草案・help試験 | `node --test tests/*.test.cjs`: 27件中26成功、失敗0、skip1（ko preview。今回はproduction出力のみで、help本文改修なし） |
| サイトリンク | `python3 scripts/check_site.py _site`: 54ページ・1,727内部リンク／画像、0エラー |
| 既存公開・SEO保持 | `python3 scripts/check_contracts.py _site`: 54 HTML・50 sitemap URL、0エラー |
| Markdownリンク | 今回変更したAndroid／Web文書の相対リンク全件実在、0エラー |
| 非公開維持 | docs・韓国語法務草案・helpはproduction出力なし、koリンク／hreflangの漏出なし、問い合わせ草案はdisabled・送信不可を既存試験で確認 |
| Android実装不変 | 今回は文書のみ。P0〜P2コード・テスト、ビルド設定・同梱規約は変更なし。Android Unit/Compose/build・通信を今回再実行したとはしない |
| 法的意味・未確定情報 | 製品A決定／設計完了／追加実装未着手／法的条件保留／公開承認未実施を分離。LLC・米国のみを断定せず、GAPの既存回答と原本未確認を区別 |

公式Google資料の今回の確認範囲と取得不能URLは [現行計画](../korea-phase2/KR-R01-R02-current-plan.md) に記録。法令全件の再監査・法的適合認定・母語話者校正・実契約原本／Console確認は実施していない。Ruby4.0系の既存vendor依存を使ったローカル検証でありCI環境の再実行ではない。ビルドは作業用コピー内だけで行い、本番公開・設定変更・mainマージは行っていない。
