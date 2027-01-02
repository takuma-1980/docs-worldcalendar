# KR-R04 データ処理・記載照合

2026-12-05 JST。対象は韓国向け公開候補。法的分類と受領者等の確定状況は[判断保留台帳](KR-R04-open-decisions.md)を参照。

## 根拠と確認レベル

Androidのレビュー基点は `36ea878d2ceb3e0a4310a30ff3e299250dcc9969`。KR-R01決定、KR-R02設計・実装結果、KR-R03通信計画・結果・データ処理台帳、`validation.json`、`npa-int-validation.json`、`analytics/runtime-summary.json`、公式資料G01〜G12を参照した。実測はNPAをStringで指定していた時点の履歴。Int指定後の確認範囲は実AdRequest内の整数保持とデモ広告等の機能試験。[Android KR-R03資料](https://github.com/takuma-1980/WorldCalendar/tree/36ea878d2ceb3e0a4310a30ff3e299250dcc9969/docs/release-plans/korea)

| 確認レベル | 今回の扱い |
|---|---|
| OBSERVED_PAYLOAD | 暗号化アプリ通信の項目別payloadは確認なし |
| OBSERVED_METADATA | AVD全体のDNS・SNI等。UIDの通信量と個別hostのSDK帰属は別 |
| RUNTIME_LOG | COLD-NET-02の未受諾180秒、UID受信2,930,713／送信22,431 bytes。Analytics停止ログと対象操作中のイベント・アップロード候補ログの非観測、デモ広告の表示等は別の観測 |
| STATIC_VERIFIED | 共通factory、Manifest、依存、Provider、バックアップ規則、Web経路等のコード・生成物 |
| OFFICIAL_DOCUMENTED | 対象版が合う一般仕様。G03の25.5.0開示を25.4.0の公式仕様に格上げしない |
| POSSIBLE | 版差のあるSDK公開項目、初期化・識別子取得等の候補 |
| UNKNOWN | wire NPA、サーバー処理、自動更新への継承、payload内訳、実受領法人・処理／保管国、項目別期間 |

## 経路別対応

「日英P」は公開済みの[日本語](../../../privacy-policy/ja/index.md)・[英語](../../../privacy-policy/en/index.md)の方針、「日英T」は[日本語](../../../terms-of-use/ja/index.md)・[英語](../../../terms-of-use/en/index.md)の規約。「韓P」「韓T」は今回の韓国語候補。端末の権限設定、OSやサービス上で直接行う操作、開発者宛の権利請求をそれぞれ記載した。

| 経路・台帳 | 情報・主体・目的・開始条件 | 外部サービス・分類・国外移転 | 期間・権利 | 日英・韓国語記載と不足対応 |
|---|---|---|---|---|
| 予定・通知・設定 | アプリ。予定・通知・表示・規約記録等。保存・通知・Widget表示。操作／設定で発生 | 端末内。自社サーバーへの送信・開発者の直接閲覧なし。外部連携とOSバックアップは下記 | アプリの削除操作、データ初期化・アプリ削除。バックアップや外部サービスの残存は別 | 日英P1・6／T5。韓P1・2・10／T6・7。全データが端末限定との読みを防ぐ |
| バックアップ・復元 DP-26 | Android。予定DB、一部設定・受諾記録。OSの選択・設定・移行で処理。取得済み外部予定や端末固有の通知スケジュールは除外 | 利用者のOS・アカウントのサービス。処理／保存国は個別設定次第。本試験は実移行未測定 | OSサービスの条件と削除手順。アプリ削除後も残り得る | 日英P5・6／T5。韓P9・10／T6。復元で受諾や確認状態の新規生成をしない |
| 外部カレンダー DP-24 | Android Calendar Provider、端末側アカウント同期、選択したサービス。権限・連携設定・保存先選択で、予定等を参照・変更 | Google Calendar等。サービスはそのアカウントで処理。配布者による委託等を一律に推認せず、移転・保存国はサービス次第 | 外部コピーはサービスで削除。解除や権限撤回のみでは残る | 日英P3・6〜8／T5。韓P2・6・7・10／T6・7。端末書込とアカウント側同期を区別 |
| ICS DP-24 | アプリ・フィード提供者。設定したURL・認められたリダイレクト先に接続。IP、URL・クエリ、更新確認ヘッダ等。読取・更新 | フィード提供者が接続情報を直接受信し得る。国と役割は選択URLに依存 | 購読解除で更新停止。提供者ログの保持・削除は別 | 日英P4・6〜8／T5。韓P2・6・8・10／T7。秘密URLと外部ログを明示 |
| AdMob DP-01〜10・12・20〜21・27〜30 | GMA Legacy 25.4.0候補。SDK起動・初期化・要求・表示・更新。IP／概略位置、AAID、App Set ID、アプリ・端末・OS、広告操作、診断、条件付きアカウント識別子はPOSSIBLE。広告配信・計測・頻度・不正防止 | SDKからGoogleへの技術経路と法的な直接収集／提供／委託の判定を分ける。国外処理・移転の可能性を開示。受領者等未確定 | 項目別保有期間UNKNOWN。広告ID設定、開発者担当分の請求、Google管理分の案内 | 日英P2・6〜8／T5。韓P3〜6・10・12／T7。明示ロードと初期化、NPA指定とwire、25.4.0と開示対象25.5.0を区別 |
| Firebase Analytics DP-22 | Analytics 23.0.0、BoM 34.10.0。SDK保持、Manifestで利用状況の新規収集、広告ID収集、既定の広告パーソナライズ信号を停止。対象プロセス・操作の停止を検証 | 新規Analyticsイベント送信のpayload証拠なし。AdMob計測や他のFirebase処理は別。過去の契約・旧配布版の扱いを引継ぎ | 過去のGA4記録はイベント・ユーザーデータ2か月と期間リセット設定の過去確認。集計・Google独自保持や現在設定は未確定 | 日英P9に収集停止履歴。韓P11・12にSDK保持、対象設定、旧版・過去データ、権利対応を記載 |
| Firebase初期化 DP-11・23・29 | FirebaseInitProvider、Firebase common／Installations・measurement等。起動時に構成要素を初期化し得る。FID生成・実送信・SDK別帰属UNKNOWN | 起動時の通信候補。UIDによる集計は確認、Googleの受領法人・国・保存・処理分類は未確定 | 保持UNKNOWN。開発者保有分とGoogle管理分を個別調査 | 日英P2の広告処理と今回のFirebase通信所見を別扱い。韓P3・11に確認前通信とSDK保持を反映 |
| Web閲覧 DP-25 | ブラウザからホスティングへ接続。IP、ページ要求等。閲覧操作で開始。日本語ホームにGoogleタグ、法務・ヘルプにはタグなし（STATIC_VERIFIED） | ホスト・ブラウザ。外部リンク先は閲覧先の処理。具体的なログ・受領者・国・法的分類は未確認 | ホスト等の保存条件を確認。端末の閲覧データはブラウザ側 | 日英P8／日英問い合わせ・ヘルプ。韓P14に閲覧経路の説明を追加 |
| 問い合わせ・権利対応 | 開発者、日本。発信元、本文、必要な添付・記録。利用者の送信で回答・不具合調査・権利・意思表示確認 | 個人用Google Groups/Gmail。配信・保管、開発者の日本での確認。直接処理／委託・保存国・根拠の判定待ち | 日英の期間を転用せず、韓国向け期間案と削除・権利手順を分離。Google保持分は範囲を確認 | 日英P6〜8／T10。韓P5・6・10・12・14／T12／問い合わせ候補。受信・運用の稼働判定は保留 |

## 今回照合した一次資料

確認日2026-12-05 JST。既存の[T05 Google回答評価](../korea-phase2/T05-KR-google-response-assessment.md)、[T07法令評価](../korea-phase2/T07-pipa-legal-assessment.md)と併用。Google回答は記録された要旨を参照し、契約原本・受諾版は今回独立照合していない。

| 資料 | 対象箇所・限界 |
|---|---|
| [GMA Legacy Google Playデータ開示](https://developers.google.com/admob/android/privacy/play-data-disclosure?hl=en)・[リリースノート](https://developers.google.com/admob/android/rel-notes) | How to use、Data collected and shared automatically、Data handling、25.4.0／25.5.0の各行。開示対象は25.5.0のみ。25.4.0の全項目を確定する資料は得ていない |
| [AdMob NPA](https://support.google.com/admob/answer/7676680)・[広告リクエスト移行資料](https://developers.google.com/admob/android/next-gen/migration/migrate-ad-requests) | NPAの識別子・頻度等の一般説明、Legacyの整数extras例（KR-R03 G08）。本番自動更新・Google側での扱いを示す証拠は別 |
| [Firebase Analytics Android](https://firebase.google.com/docs/analytics/android/configure-data-collection)・[FirebaseInitProvider](https://firebase.google.com/docs/reference/android/com/google/firebase/provider/FirebaseInitProvider) | 停止・広告ID・パーソナライズ信号と起動時初期化。Android一般資料。実解決版・動作はKR-R03の証跡を優先 |
| [PIPA](https://law.go.kr/법령/개인정보보호법)・[施行令](https://law.go.kr/법령/개인정보보호법시행령) | 15〜22条の2、26条、28条の8〜11、29〜31条の2、34〜38条。施行令36804号、2026-11-10施行。告知31条、権利41〜45条、事故39〜40条 |
| [韓国民法](https://www.law.go.kr/LSW/lsInfoR.do?ancYnChk=0&chrClsCd=010202&efYd=20260317&lsiSeq=284415)・[Play対象年齢](https://support.google.com/googleplay/android-developer/answer/9867159) | 民法4・5条とPlay対象年齢の区分。Playの選択と契約・広告の要件を区別 |
| [Google Groups権限](https://support.google.com/groups/answer/2464975)・[グループ設定](https://support.google.com/groups/answer/2464926)・[Googleプライバシー窓口](https://support.google.com/policies/contact/general_privacy_form?hl=ko) | 会話閲覧・投稿・履歴・返信設定、Google自身への照会手段。個別グループの設定は下記運用手順で確認 |

権利告知、第三者提供・委託の記載、開示する移転情報の範囲は、実際の処理と適用根拠に応じて判断する。PIPA30条・施行令31条、既存T07および下記台帳を使って、責任者、安全管理、保持・破棄、代理人、変更・施行、手続の要否を確認する。[判断保留台帳](KR-R04-open-decisions.md)
