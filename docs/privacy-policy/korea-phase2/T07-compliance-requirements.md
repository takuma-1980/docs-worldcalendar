# T07 韓国PIPA・Google規約対応要件一覧

## 2026-12-04 現行要件（KR-R01）

方式A（広告個別同意なし）は製品方針として決定済み。日韓AdMob NPA、無料・ログイン不要・16歳以上、Analytics新規収集なし、新規位置・追跡なしを維持する。利用開始は規約同意と方針確認の二操作。広告同意・撤回UIは本番無効、P0〜P2を保持する。権利対応を無効にしない。

法的根拠、責任・直接収集／提供／委託、移転同意要否・実受領者・国・期間、16〜18歳契約、国内代理人はB01〜07の判断保留。法的条件未充足・公開承認未実施。現行の受入差分・C台帳状態は[KR-R01/R02計画](KR-R01-R02-current-plan.md)を優先する。下のF03・R07等の起動時無条件初期化は2026-11-29時点で、P0後の現行コードではない。

## 以下は2026-11-29以前の調査・設計履歴（根拠・リスクを保持）

更新・確認日：2026-11-29 JST。非公開。実装・公開判断のための参考資料であり、正式な法律意見書ではない。

## 1. 確定方針と成果物の入口

**韓国でもAdMob NPAのみを配信する。広告停止の代替案は採用しない。** 無料・ログイン不要、対象満16歳以上、Firebase Analyticsで利用状況を新規収集しない。予定は原則端末内管理だが、OSバックアップ・外部カレンダー・ICS・問い合わせは別経路である。

これは製品方針の決定であり、同意免除・法適合・公開承認の決定ではない。必要同意の拒否・撤回時に当該利用者の対象処理を行わないことは、権利対応として必要になり得る個別動作であり、韓国市場全体の広告停止案ではない。法的条件を満たすまでは韓国公開を保留する。

| 成果物 | 正本 |
|---|---|
| ①暫定管理3区分・対応要件・根拠 | 本書 |
| ②同意の要否・フロー | [T07-consent-notice.md](T07-consent-notice.md) |
| ③④韓国語草案 | [処理方針](../korea-phase3/drafts/privacy-policy/ko/index.md)／[利用規約](../korea-phase3/drafts/terms-of-use/ko/index.md) |
| ⑤Androidタスク・ヘルプ修正案 | [T07-implementation-options.md](T07-implementation-options.md) |
| ⑥Play Console設定・申告 | [T07-play-console-tasks.md](T07-play-console-tasks.md) |
| ⑦判断保留台帳・公開チェックリスト | [T07-open-decisions.md](T07-open-decisions.md) |
| 草案の未記入事項・変更対照 | [Phase 3レビュー](../korea-phase3/review-and-sources.md)／[未決台帳](../korea-phase3/open-items.md) |

## 2. 一次根拠台帳

確認日は全件2026-11-29。韓国語原文優先。法令は現行表示を照合し、旧版・将来施行版を代用しない。Google公開ページの独立した施行日が表示・確定しないものは「確認時掲載、実契約版は未確認」とする。

| ID | 法令・文書、URL、該当箇所 | 施行日・版／適用理由 |
|---|---|---|
| K1 | [PIPA15〜24条](https://www.law.go.kr/LSW/lsLinkCommonInfo.do?chrClsCd=010202&lsJoLnkSeq=1006183947) | 法律21445号、2026-09-11施行表示。15・16・17・21・22・22条の2。収集利用、提供、最小化、破棄、同意区分、児童 |
| K2 | [PIPA28条の8〜11](https://www.law.go.kr/LSW/lsLinkCommonInfo.do?chrClsCd=010202&lsJoLnkSeq=1029334869) | 同版。移転の別個同意と例外、保護、再移転 |
| K3 | [26条](https://law.go.kr/LSW/lsLinkCommonInfo.do?chrClsCd=010202&lsJoLnkSeq=1025127467)／[30条](https://www.law.go.kr/lsLinkCommonInfo.do?lsJoLnkSeq=1006185717) | 同版。委託と方針公開。26条監督等は[法的評価L02](T07-pipa-legal-assessment.md)も参照 |
| K4 | [施行令17条](https://law.go.kr/lsLinkCommonInfo.do?chrClsCd=010202&lspttninfSeq=143411)／[29条の10](https://www.law.go.kr/LSW/lsLinkCommonInfo.do?chrClsCd=010202&lspttninfSeq=182203)／[31条](https://www.law.go.kr/LSW/lsLinkCommonInfo.do?lsJoLnkSeq=1033215161) | 大統領令36804号、2026-11-10施行表示。同意条件・移転保護・処理国等の開示 |
| K5 | [国内代理人31条の2](https://www.law.go.kr/lsLinkCommonInfo.do?chrClsCd=010202&lsJoLnkSeq=1029335609)／[令32条の3](https://law.go.kr/lsLinkCommonInfo.do?lspttninfSeq=182211) | K1／K4と同版。外国開発者の規模・指定条件を評価 |
| K6 | [約款法3条](https://law.go.kr/lsLinkCommonInfo.do?chrClsCd=010202&lsJoLnkSeq=1025032545)／[現行原文](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260021) | 法律20239号、2024-08-07施行表示。3・6〜7・9〜10・12・14条：韓国語提示、重要事項説明、不当条項。無料アプリへの個別適用は留保 |
| K7 | [民法4条](https://www.law.go.kr/LSW/lsLinkCommonInfo.do?chrClsCd=010202&lsJoLnkSeq=1029560047)／[5条](https://www.law.go.kr/LSW/lsLinkCommonInfo.do?chrClsCd=010202&lsJoLnkSeq=1032404339) | 法律21454号、2026-03-17施行。成年19歳。未成年契約には代理人同意と例外・取消しの問題がある |
| P1 | [PIPC海外事業者案内の公表本文](https://pipc.go.kr/np/cop/bbs/selectBoardArticle.do?bbsId=BS074&mCode=C020010000&nttId=10056)／[直接収集解説](https://pipc.go.kr/np/cop/bbs/selectBoardArticle.do?bbsId=BS292&mCode=C050010000&nttId=10972) | 2024-04-04／登録2025-02-04。国外事業者適用・直接収集と後続移転。個別SDKへの承認ではない |
| P2 | [2026年4月PIPC処理方針ガイド](https://www.privacy.go.kr/front/bbs/bbsView.do?bbsNo=BBSMSTR_000000000049&bbscttNo=20885) | 2026-04-24公表。本チャット前段で公式PDF関連章確認済み。本追補の再取得はタイムアウトしたため、前段の頁・ハッシュ記録を[法的評価P03](T07-pipa-legal-assessment.md)から引き継ぐ |
| G1 | [AdMobポリシー](https://support.google.com/admob/answer/6128543?hl=en)／[Publisher Policies](https://support.google.com/admob/answer/10502938) | 確認時掲載。プライバシー開示、PII・識別子、無効トラフィック等。AdMobを利用するため |
| G2 | [Service Information](https://business.safety.google/adsservices/)／[C-C規約](https://business.safety.google/adscontrollerterms/) | 確認時掲載、契約成立版未確定。通常AdMobと限定processor機能を区別。DPTの表を通常AdMob全体の収集一覧にしない |
| G3 | [NPA](https://support.google.com/admob/answer/7676680?hl=en)／[RTB](https://support.google.com/admob/answer/10833943?hl=en) | 確認時掲載。NPAでも識別子等の処理・第三者送信が残り得る |
| G4 | [初期化](https://developers.google.com/admob/android/quick-start)／[要求移行例](https://developers.google.com/admob/android/next-gen/migration/migrate-ad-requests)／[SDKデータ開示](https://developers.google.com/admob/android/privacy/play-data-disclosure) | 前2件は2026-11-26更新表示。開示対象25.5.0、実装25.4.0との版差あり |
| G5 | [Play User Data](https://support.google.com/googleplay/android-developer/answer/10144311?hl=en)／[データセーフティ](https://support.google.com/googleplay/android-developer/answer/10787469?hl=en) | 確認時掲載。SDK含む申告、条件付き目立つアプリ内開示・同意、公開方針URL |
| G6 | [対象年齢](https://support.google.com/googleplay/android-developer/answer/9867159?hl=en)／[UMP欧州向け](https://developers.google.com/admob/android/privacy/gdpr) | 確認時掲載。年齢設定と実際の対象・広告を整合。欧州用UMPを韓国法同意の代わりにしない |

Google回答の原本未取得・回答要旨・SCCの限界は[T05-KR回答評価](T05-KR-google-response-assessment.md)。本書のGoogle資料確認は契約受諾・アカウント設定の確認ではない。

## 3. 個別要件の規範上の分類（管理3区分とは別軸）

以下の既存R表は規範の種類を残す補助表であり、T07の進捗管理は第5節のA/B/Cに統一する。条件付き義務を本件への適用確認済みと扱わない。規範上の分類は「法的に必須」「Googleの規約上必要」「推奨」「不要」「判断保留」。条件付きの義務にはその発生条件を記す。「判断保留」は任意という意味ではなく、結論未了を示す。

| ID | 要件・適用条件 | 判断区分／根拠 | 確定・現在の状況 | 必要作業・保留事項 |
|---|---|---|---|---|
| R01 | 処理目的・項目・期間・提供／委託・権利・責任窓口等の処理方針公表 | 法的に必須（PIPA適用処理）／K3・K4 | 韓国語非公開草案あり | 国・受領者・期間・根拠等を確定し公表可能な本文へ。公開は別承認 |
| R02 | 処理方針全体を一括して同意させるチェック | 不要（公表義務それ自体は一括同意義務ではない）／K1・K3 | 一括同意を広告許可に用いない | 個々の同意必要処理をR03〜05で判断。確認表示と意思表示を区別 |
| R03 | 広告データ収集利用の根拠 | 法的に必須／K1 | NPAでも無収集ではない | 15条の同意又は他根拠を処理別に確定。非同意根拠の成立は判断保留 |
| R04 | 第三者提供の根拠・必要時の区分同意 | 法的に必須（提供該当時）／K1 | 通常AdMobの独自目的が問題となる | 直接収集／提供／委託分類は判断保留。収集の契約必要性だけで提供を正当化しない |
| R05 | 国外移転根拠・告知・必要時の別個同意 | 法的に必須（移転該当時）／K2・K4 | SCC・世界各地との一般回答のみ | 項目、国・時期・方法、受領者名・連絡先、目的・期間、拒否方法・効果を特定。28条の8第1項3号は必要委託・保管のみ |
| R06 | 委託文書・監督・再委託・移転保護 | 法的に必須（該当時）／K2〜K4 | 実契約全文・対象が不足 | Google C-C呼称をPIPA分類へ直結させず契約・運用を確認 |
| R07 | 同意前開始防止・自由意思・区分・変更時再取得 | 法的に必須（同意依拠時）／K1・K2・K4 | 起動時initialize、専用広告同意なし | 初期化前ゲート、目的別選択、拒否・撤回・競合制御。G4も初期化時プリロード可能性を説明 |
| R08 | ログイン／広告IDによる新たな同意証跡サーバー | 不要（現機能のために新設する根拠・必要性なし）／最小化K1、製品方針 | アプリのアカウントなし | 最小限の端末内証跡案。証拠能力・保存期間・代理人確認は判断保留。サーバー不要＝証跡不要ではない |
| R09 | 同意記録の版・目的・結果・時刻管理 | 推奨（適法処理の説明・立証のため。必要性はB06で法的確認を保留）／K1・K4 | 規約記録のみあり | 広告記録を分離。一律の法定年数は未確定。21条と必要性で期限を決定 |
| R10 | 権利、撤回、破棄、問合せ窓口 | 法的に必須（該当処理）／K1・K3、既存T05 | 韓国語運用未完成 | 今後の処理停止と既送信分の削除請求を分離。Groups/Gmail保有・権利処理も確定 |
| R11 | 16〜17歳・18歳の利用契約、実際の14歳未満対応 | 判断保留（代理人対応の適用範囲）／K7・K1 | 対象16歳以上は確定、成年19歳とは異なる | 無料だけで契約例外を認定しない。PIPA14歳と民法成年を混同せずB05で保留管理 |
| R12 | 韓国国内代理人 | 判断保留（条件成立なら法的に必須）／K5 | 売上・韓国情報主体数・当局指定不明 | 前年売上1兆ウォン以上、直前3か月の日平均韓国情報主体100万人以上、PIPC指定等を確認。個人開発だけで除外不可 |
| R13 | Firebase Analytics新規収集の同意UI | 不要（対象版で全体停止を実証する限り）／K1、製品方針 | Manifest全体停止true、依存残存 | 最終AABの停止と旧版・過去データを分ける。AdMob広告測定は残る |
| R14 | 韓国語規約の提示・重要条項説明、不当免責排除 | 法的に必須（約款として適用される範囲）／K6 | 草案・同梱文面・版の同期未了 | 明示同意UI維持は推奨する製品仕様。全無料アプリに同一クリックが法定必須とは断定しない |
| R15 | Google利用に伴うデータ開示、NPA固定、ポリシー遵守 | Googleの規約上必要／G1〜G4 | NPA共通factoryあり、実信号未測定 | SDK版、値型、全ロード・更新、実広告ソースを確認。予定本文・秘密URL等を広告へ渡さない |
| R16 | Playデータセーフティ・公開方針URL・広告あり申告等 | Googleの規約上必要／G5・G6 | 年齢変更済みとの既存報告のみ。現画面未確認 | [設定一覧](T07-play-console-tasks.md)で全世界・配布版と照合。勝手に再提出しない |
| R17 | Playの目立つアプリ内開示・同意 | Googleの規約上必要（通常期待外の機微データ取扱い等、同ポリシー適用時）／G5 | NPAだけで免除とはいえない | 実収集と利用者の期待を評価。プライバシー方針リンクのみで満たすとしない |
| R18 | 韓国対応のためだけのUMP一律導入 | 不要（韓国専用義務の証拠なし）／G6 | UMP未検出 | 他配信地域のGoogle条件があれば別途適用。独自韓国同意ゲートの法的十分性はB03、技術面はP0/P1で確認 |

## 4. 方針変更の履歴と制約

前回調査は事実不足からC（韓国広告停止）を暫定推奨した。今回、開発者がNPA継続を明示決定したため推奨を撤回し、**継続条件の解消を公開前要件とする**。法令解釈が緩和されたわけではない。旧4資料の全文は[旧版ZIP](../korea-phase2-T05-KR-T07-assessment-2026-11-29.zip)に保存済み（SHA-256 `674fcaff595a6f2a5918947a73c7b438ab56443354b38e6da83e60a3e8ed6d58`）。これは旧判断の証跡であり、現行方針の配布用ZIPではない。既存Phase 2〜4の試験結果・証拠の日時は履歴として保持する。

## 5. 暫定管理方針（今回の正本）

2026-11-29、専門家レビューの直近予定がないため、専門家による確定を待つ一列の工程から、**開発者が根拠・不明点・影響を管理し技術準備を進める方式**へ変更する。担当・確認日・判断履歴は開発者が維持する。専門家への依頼・予約・回答待ちは直近の実行タスクに置かない。将来必要になる法的確認論点は削除しない。

「暫定確定」は製品方針・管理方法・技術設計の採用を指す。判断保留を「法的対応不要」「適法性確認済み」に変換せず、開発者のリスク受容だけで法的条件の充足と扱わない。

### A. 確認済み（事実と一般要件）

| ID | 確認できた内容 | 証拠・限界 |
|---|---|---|
| F01 | 無料Android・ログイン不要・16歳以上・日本公開済み／韓国公開予定・韓国NPA継続・Analytics新規収集なし・予定原則端末内・韓国語法務文書提供 | 開発者の確定方針。実際の最終配布版の保証ではない |
| F02 | NPAにも識別子の頻度管理・集計報告等の処理が残る | G3再閲覧。韓国での同意要否はB03 |
| F03 | Applicationの無条件初期化と3つの明示的ロードが存在 | [実装設計第2節](T07-implementation-options.md)。統合ManifestのProviderと生成物の不一致も記録。実通信未測定 |
| F04 | 韓国語処理方針・規約の非公開草案、権利説明、文書リンクが存在 | R01・R10・R14、Phase 3草案。整備済みの範囲は草案・説明構成であり、必要情報の充足・韓国語校了・公開済みの意味ではない |
| F05 | 規約受諾の端末保存、Analytics全体停止のソース設定がある | R09・R13。広告同意記録やSDK全通信停止とは別 |

### B. 判断保留

| ID | 判断対象 | 既存根拠 | 不明な理由 | 潜在的な影響 |
|---|---|---|---|---|
| B01 | 開発者・Google・広告購入者の責任／直接収集・委託 | K1・K3、G2、Google回答評価、R03・06 | 実契約版・目的別処理と取得主体の対応が不足 | 適用根拠・契約保護措置・告知主体が変わる |
| B02 | 第三者提供の分類・根拠 | K1の17条、G2・G3、R04 | SDK直送・C-Cという語だけでは分類不可。RTB等の受領者が不明 | 提供の区分同意、提供先表・権利対応が不足するおそれ |
| B03 | 収集利用・国外移転の個別同意要否／別の根拠 | K1・K2・K4、R03・05・07 | 15条の成立条件・28条の8の適用と例外を本件で立証できていない | 同意前処理・説明不足となるおそれ。画面を確定できない |
| B04 | 移転先・国・受領法人連絡先・保有期間・再移転 | K2・K4、G2〜4、R05・06、P3-03・04 | Google回答は一般URL・世界各地等に留まり、項目別具体情報がない | 別個同意を追加しても法定情報不足は解消しない |
| B05 | 16〜18歳の契約・代理人、対象外利用／年齢不明 | K7・K1、R11、P3-05 | 無料契約の例外・契約能力とPIPA年齢要件の個別評価が未了 | 年齢UI・契約成立・取消し・代理人確認の追加対応が必要な可能性 |
| B06 | 同意証跡の証拠十分性・保存期限・削除 | K1・K4、R08・09、P3-07 | 端末記録は改変・消去可能。一律法定年数を確認できていない | 過剰保存又は立証不足。保存方式の本番条件未了 |
| B07 | 問い合わせ・権利・国内代理人等の残条件 | R10・12・17、P3-06〜12 | Groups/Gmail経路・規模・責任者・実収集・運用の証拠不足 | 公開文書・権利受付・代理人・Play開示が未充足となるおそれ |

各Bは[判断保留台帳C01〜13](T07-open-decisions.md)と[Phase 3台帳](../korea-phase3/open-items.md)に接続する。B01→C01、B02→C01・03、B03→C02・03、B04→C02、B05→C05、B06→C06、B07→C07〜13。根拠不足のまま「不要」に変更しない。再評価は契約・Google具体情報・実機結果・法令変更・公開判定の時点で行い、解消根拠と判断者を記録する。

### C. 実装準備可能

| ID | 法的結論を待たず準備する範囲 | 実装タスク |
|---|---|---|
| D01 | 初期化経路集約・Provider／初期化前通信の調査 | P0-01・03、P1-02（A01） |
| D02 | NPA factory検証、全ロード・更新の共通許可状態とライフサイクル設計 | P0-02・04、P1-02・03（A02・03・06） |
| D03 | 目的別状態機械・版管理・最小端末記録・復元時無効化 | P1-01・04（A05） |
| D04 | 規約と広告を分離した画面構成、韓国語導線・拒否撤回設計 | P1-05、P2-01〜03（A04・07・09） |
| D05 | Analytics停止の成果物検証と実装受入シナリオ | P0-03、全タスクのテスト（A08） |

調査・設計は準備可能だが、P2の本番画面・文言はB解消後に実装する。技術準備完了と法的条件充足は[別の完了判定](T07-open-decisions.md)とする。

### 今回再確認した一次資料と解釈の限界

2026-11-29再閲覧：[GMA初期化](https://developers.google.com/admob/android/quick-start)、[MobileAds API](https://developers.google.com/admob/android/reference/com/google/android/gms/ads/MobileAds)、[NPA](https://support.google.com/admob/answer/7676680?hl=en)、[要求移行例](https://developers.google.com/admob/android/next-gen/migration/migrate-ad-requests)、[バナー更新](https://developers.google.com/admob/android/banner)、[UMP](https://developers.google.com/admob/android/privacy)、[PIPA28条の8](https://www.law.go.kr/LSW/lsLinkCommonInfo.do?chrClsCd=010202&lsJoLnkSeq=1029334869)（21445号、2026-09-11施行表示）。初期化／ロード制御の設計根拠とし、本アプリに必要な同意区分の確定には使わない。全法令・全契約の再監査は実施していない。
