# KR-R04 韓国語法務文書・問い合わせ対応の結果

作成日 2026-12-05 JST。候補作成と開発者レビューのための資料。3候補は承認待ち・非公開、施行日未定。Web・Androidの開始時HEADはそれぞれ `d02b5c5aa80ffc03de0843b4d9e162258117892c`、`36ea878d2ceb3e0a4310a30ff3e299250dcc9969`。双方とも指定HEADと一致し、開始時の作業ツリーはクリーン。Webの適用対象となるAGENTS.mdは見つからず、AndroidのAGENTS.mdを確認。ソースは両対象ブランチの作業ツリーでレビューする。HEADは開始時と同じ。

## 進捗と完了条件

| ID | 実施・変更先 | 根拠・検証 | 判定と残条件 |
|---|---|---|---|
| 00 | Phase 2現行計画・Android管理資料へ調査完了、NPA Int追補、SDK保持を反映 | KR-R03の `validation.json`、`npa-int-validation.json`、停止ログ | 反映完了。A01は対象外、個別PARTIAL・KR-R02-09保留 |
| 01 | [処理台帳との対応](KR-R04-document-assessment.md)を作成 | DP-01〜12・20〜30、日英公開文書、韓国語草案、T05・T07 | 照合完了。受領者・実payloadなどは未確定 |
| 02 | [韓国語処理方針](drafts/privacy-policy/ko/index.md)の15章を維持して改訂 | GMAの版差、独立初回通信と明示ロード、Analytics停止・SDK保持・過去分、端末／外部処理 | 公開候補作成済み。実移転の必須情報・根拠・校正・承認待ち |
| 03 | [韓国語利用規約](drafts/terms-of-use/ko/index.md)の12条を維持して改訂 | KR-R01・02、日英規約、T06・T07。無料・利用開始の独立操作・責任と消費者保護を確認 | 公開候補作成済み。KR-R05暦データ条件と最終機能、未成年契約・変更告知を確認後に承認 |
| 04 | [韓国語の案内](drafts/ko/contact/index.html)と[方式B運用案](KR-R04-contact-operations.md)を改訂・作成 | 既存方式B、Gmail宛先一致の痕跡、現行法・Google Groups公式資料 | 運用案作成済み。実受信・管理・非公開性、保持、韓国語対応、同意なしでの権利導線は承認待ち |
| 05 | [年齢条件](KR-R04-open-decisions.md)を整理 | T06、PIPA22条の2、民法4〜5条、Play公式 | 設計整理済み。満16〜18歳の契約・年齢関連広告設定は保留 |
| 06 | 以下の版・ハッシュ・承認表と更新ルールを追加 | KR-R02のTermsPolicy、StartupReviewPolicy、LegalDocument、StartupDocumentSetと既存日英承認情報 | 版管理整備済み。制定・施行日、正式版登録と再確認の適用は承認後 |
| 07 | Androidの将来登録用オフライン読み取り経路と同期スクリプトを整備 | Androidの実装・同梱fixture、Web候補の本文・リンク・SHA-256 | 正式ko文書未登録のまま基盤整備。実公開URL照合はKR-R08以降 |
| 08 | Jekyll・Python・NodeとAndroid対象テスト／ビルドを実行 | 下記検証とAndroid統合結果 | 対象範囲を検証。承認後の実URL・本番運用は残る |
| 09 | [判断保留と公開条件](KR-R04-open-decisions.md)を追補 | C/B台帳、P3-01〜12、KR-R03、現行一次資料 | 整理完了。法的判断・正式公開・本番有効化は保留 |

## 版と改訂管理

日英の既存規約版・方針ハッシュ・受諾履歴を維持。本文SHA-256は法務2文書ではAndroid同期スクリプトの正規化UTF-8本文（リンク先を含む）、問い合わせでは独立HTML候補ファイル全体のUTF-8バイト列。URLは承認後の予定経路。

| 種類・言語 | 候補版 | 制定日／施行日 | 作成・最終改訂 | 予定Web URL | SHA-256 |
|---|---|---|---|---|---|---|
| 規約・ko | kr-r04-terms-2026-12-05-rc1 | 未定／未定 | 2026-12-05 | /terms-of-use/ko/ | `3fb820fe3f2850479172fc52d1e4d883140b7b4d0f8b37583e1e9b2129baa569` |
| 処理方針・ko | kr-r04-privacy-2026-12-05-rc1 | 未定／未定 | 2026-12-05 | /privacy-policy/ko/ | `85fcf9009c585e539f6d6980287799561d864891ce04118b55188cd14e6eeb21` |
| 方式B説明・ko | kr-r04-inquiry-2026-12-05-rc1 | 未定／未定 | 2026-12-05 | /ko/contact/ | `5a23fb9c3b0a22324459b6b29a5726cc9ccee926fa5dc73c22c6ffa7caa20442` |

問い合わせHTMLの本文（main要素内のUTF-8バイト列）のSHA-256は `43d0f51737499e12fcb3379fcc21f3446e4c32e1ac97755d1208ba2ae8befa8c`。3件とも承認状態は候補。改訂理由はKR-R03・NPA Int・Analytics保持の反映、二確認・問い合わせと権利運用の整合。正式化時に候補表記を外し、制定・施行・告知日、版、本文とリンク、承認者・対象配布、理由、互換性と再確認判断を記録する。規約の版は年月日と改訂番号、方針は本文ハッシュで識別。誤字・翻訳改善は文意とリンクの変更有無をレビューし、本文ハッシュが変わっても互換とする版を明示できる。処理目的・項目・主体・移転・権利、広告・利用開始要件等を変える場合は告知、必要な再確認・別の同意、旧版との互換性を判定し直す。アプリ版更新だけで受諾履歴を書き換えない。

旧ko規約は従来の表示経路用の資産。候補と互換の正式版として扱わない。将来の二確認では、正文の登録と同じ版の許容集合への追加の双方を承認する。旧受諾は従来の日本運用で保持し、方針確認を遡及生成しない。

## Web検証

- productionを開始HEADと変更後でビルドし、ファイルパスとSHA-256が **101対101、差分0**。54 HTML、1,727内部リンク／画像、50 sitemap URL、エラー0。韓国語文書・問い合わせ・ヘルプ・公開ナビ・hreflangへの追加なし。Nodeは26成功、プレビュー専用2件はproductionではスキップ。コンテンツポリシー統合試験成功。
- `BUNDLE_PATH=vendor/bundle bundle exec ruby scripts/preview_korean_legal.rb` でローカルプレビューを生成。候補3ページと既存韓国語ヘルプを含む **69 HTML、2,127内部リンク／画像、62 sitemap URL、エラー0** を確認。3候補にはページタイトルと予定経路のcanonical、noindex、韓国語候補間ナビ・日英レビュー用リンクがあり、sitemap／hreflangから除外。承認後の公開時には日英韓間で相互hreflangを構成し、canonicalとsitemapとの一致を再検証する。
- プレビュー専用構成のproductionビルドは意図どおり拒否。問い合わせに送信フォーム・mailto・作成用JSがなく操作要素は無効。候補のMarkdown／プレビューHTMLの本文・リンク・ハッシュをAndroid同期スクリプトで照合。実公開URLとの照合はKR-R08に残す。ローカルRuby 4.0.9／Jekyll 4.4.1で実行。CIのRuby 3.3.11は今回未実行。

## KR-R05以降への引継ぎ

- KR-R01 製品方針決定・法的判断保留。KR-R02-01〜08 技術基盤受入。KR-R02-09 本番有効化保留。KR-R03 調査完了・確認漏れを引継ぎ。
- KR-R05 暦変換・KASI出典、韓国祝日ICS、節気データの利用条件を確認して規約5条と照合。
- KR-R06 韓国語UIとヘルプ12ページを下表で最終校正、画面と照合。二確認は承認された配布形態で実際に有効な場合に限り案内する。
- KR-R07 全体回帰と通信追試。起動前後、GMS代理通信、SDK経路、広告更新、Worker／Widget／通知、復元、実ICSを切り分ける。
- KR-R08 承認後に韓国語Webを公開し、相互hreflang、sitemap、正文と実公開URLの本文・リンク・SHA-256を照合。
- KR-R09 Play Data safety・対象年齢・掲載・AdMob広告ソース／更新／年齢条件・契約／既存Analyticsを読取照合。
- KR-R10 最終AAB、承認、マージ・提出の別工程。今回の作成・試験でKR-R02-09やKR-R10を完了扱いにしない。

| ヘルプ | KR-R06で照合する箇所 |
|---|---|
| index | 公開時の韓国語法務・問い合わせ案内への導線、英語代替を切り替える条件 |
| 01-getting-started | 現行の規約のみの画面、承認後の二確認、オフライン文書閲覧・問い合わせ、無料・広告・16歳以上 |
| 02-calendars | KASI出典・対応範囲・時間基準、KR-R05と規約5条 |
| 03-view-calendar | 公式情報との差、休日キャッシュ・表示 |
| 04-events | 端末／外部保存先、権限、削除・同期の影響 |
| 05-recurrence-notifications | 通知権限・節電・正確なアラーム、規約の注記 |
| 06-search-categories | ローカル検索／カテゴリの対象、同期保証の範囲 |
| 07-calendar-sync | Provider経由、外部アカウント、権限撤回・連携解除と外部削除 |
| 08-subscriptions | 読取専用、URL・秘密トークン、提供者ログ、更新・解除 |
| 09-appearance-widgets | 表示と更新制約、共有端末・ロック時の予定 |
| 10-backup-migration | OS設定・除外対象、データ削除・復元と受諾記録の関係 |
| 11-troubleshooting | FAQに広告、Analytics停止・SDK保持、バックアップと外部連携の切り分け、韓国語窓口・権利を案内 |

変更一覧は本ディレクトリの候補3点、README、KR-R04資料4点、Phase 2の現行計画、`_plugins/site_policy.rb`、`scripts/preview_korean_legal.rb`、`tests/korean-drafts.test.cjs`。Android一覧・結果は同リポジトリの `docs/release-plans/korea/KR-R04-document-integration-results.md`。開発者確認の順序は[判断保留台帳](KR-R04-open-decisions.md)と[運用手順](KR-R04-contact-operations.md)に記載。

PR #11・#113の本文更新は、自動承認審査が外部PRへの内部検証情報の掲載を理由に拒否。本文が未変更であることを再取得して確認し、代替としてレビュー用の更新原稿をローカルに作成した。
