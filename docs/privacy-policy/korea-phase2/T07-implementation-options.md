# T07 Android実装設計・優先順位付きタスク（暫定）

## 2026-12-04 現行実装設計の入口

Androidの開始HEADは `749c4b58e8c2856afd3b946e493a8ae80aea4cab`。P0/P1共通制御・noBackup記録、P2テストUI・本番notice=nullは実装履歴あり。準備中設定行は現行で表示される。下記の「新設案」「未実装」「次回P0のみ」は2026-11-29の工程履歴であり、現在の依頼ではない。

現行の[KR-R01/R02計画](KR-R01-R02-current-plan.md)と、Android `docs/release-plans/korea/KR-R02-design.md` を参照する。KR-R02-01〜09の対象実在ファイル・依存・試験・受入を設計済み（レビュー待ち）、今回の改修実装は未着手。既存legacyJapan／koreaPending動作を維持し、共通japanKoreaNpaは必要根拠・告知・Google条件確認前に有効化しない。

P0継続使用、P1保持・原則未使用、P2本番非表示。初回は二確認、既存規約記録互換を推奨。広告設定の準備中行と通常／外部入力／復元による到達を閉じる設計。help12ページは現行計画の確認表に従い、実装後に更新する。今回はAndroidコード・help本文・公開設定を変更しない。

## 以下は2026-11-29以前の調査・設計履歴（根拠・リスクを保持）

更新：2026-11-29 JST。非公開・未実装。Androidは参照のみ。[管理3区分と根拠](T07-compliance-requirements.md)／[同意仕様](T07-consent-notice.md)／[判断保留・公開判定](T07-open-decisions.md)。専門家レビューは直近の実行タスクに設定しない。

## 1. 設計範囲と製品方針

韓国でもAdMob NPAを継続する。無料・ログイン不要・16歳以上・Analytics新規収集なし・予定原則端末内・韓国語法務文書提供を維持する。必要な区分が拒否・撤回された利用者の広告処理を止める設計は、韓国市場全体の広告停止案ではない。設計上の安全側の初期値は法的な同意義務の確定ではない。

法的要件未確定でも、広告経路集約・NPA検証・状態機械・保存・テスト基盤は準備できる。本番の必要同意一覧や非同意根拠を仮定して画面を作らない。P0/P1の実装完了だけで韓国公開を許可しない。

## 2. Android参照結果・証拠

参照：`/Volumes/ExtSSD/Projects/WorldCalendar`、`feat-for-korean`、HEAD `fec93742bbd2fc55f58dbb86eafb7fbaebf0e78b`、開始時クリーン。GMA `play-services-ads:25.4.0`、ソース版1.0.8／31。新規ビルド・実機通信・Console読取は未実施。以下`P`は`app/src/main/java/xyz/takuborn/worldcalendar`。対象パスはAndroidルート相対。

| 証拠 | 現在の挙動 | 設計への影響 |
|---|---|---|
| `P/WorldCalendarApplication.kt:45–47` | `onCreate()`で無条件`MobileAds.initialize(this)` | 規約画面前、Receiver／Widget等によるプロセス起動でも実行され得る。ApplicationからSDK呼出しを分離 |
| `P/core/ads/AdRequestFactory.kt:7–9` | `AdMobAdapter` extrasに`putString("npa", "1")` | factoryは要求生成のみ。初期化・SDK自動更新・同意許可は制御していない |
| `P/core/ads/AdMobBanner.kt:80,88` | `AndroidView.factory`の初回ロード、サイズ変更時`update`の再ロード | 両経路を同じ許可状態へ。現状はdisposeでdestroyのみ |
| `P/core/ads/AdMobNativeAd.kt:56–94` | `DisposableEffect(context, adUnitId)`内でload、disposedなら到着広告destroy | 許可世代変更をeffectキーとcallback条件へ。現状のdisposedだけでは撤回を扱えない |
| `P/MainActivity.kt:59–95`、`feature/terms/TermsConsent*` | 規約Loading／Accepted等で本体へ分岐。受諾直後に通知権限要求 | 起動案内へ広告状態を追加しても規約受諾を広告許可へ変換しない |
| `P/core/data/local/datastore/TermsConsentRepository.kt` | 規約版・日時・言語・アプリ版をbackup対象に保存。`TermsPolicy.CURRENT_VERSION=2026-10-18-v1` | 広告記録を別ファイル・別判定にする |
| `P/core/di/DataStoreModule.kt`、`DataStoreQualifiers.kt` | BackupPrefs・DevicePrefs等のHilt構成がある | 既存MVVM／Flow／Hiltに合わせて追加し、無関係なRoom・HTTP層を増やさない |
| `app/src/main/AndroidManifest.xml:21–23,95–106` | Analytics全体停止true、AdMob app ID、AndroidX Startup ProviderでWorkManagerInitializerのみ除去 | Startup Provider全削除はしない。Analytics停止は他SDKの通信停止と別 |
| `res/xml/backup_rules.xml`、`data_extraction_rules.xml` | user_data_databaseとbackup_user_preferencesをcloud／transferへinclude | 広告記録を混入させない。独自バックアップ経路もP1-04で確認 |
| `res/values-ko/strings.xml:257,261–262` | 規約／方針はko予定URL、helpは`/helps/en/` | ko法務URLは公開未承認。韓国語ヘルプ切替も公開依存 |
| `src/androidTest/.../core/ads/AdRequestFactoryTest.kt` | extrasの文字列値`1`を検査 | 実信号・自動更新・初期化時のNPA保証ではない |

`MobileAds.initialize`はmain内1箇所、`loadAd`はバナー2・ネイティブ1箇所、全3箇所がfactory使用と検索で確認。SDK内部・サーバー広告ソースは検索の対象外。

### 2.1 既存統合Manifest（最終版の証明ではない）

- debug：`app/build/intermediates/merged_manifests/debug/processDebugManifest/AndroidManifest.xml`に`MobileAdsInitProvider`（`initOrder=100`）、`FirebaseInitProvider`（100）、`androidx.startup.InitializationProvider`。
- release：`app/build/intermediates/merged_manifests/release/processReleaseManifest/AndroidManifest.xml`にAdMobとAndroidX。**Firebase Providerはこのファイルに見当たらない一方、releaseのmerger reportには追加記録がある**。同じ1.0.8／31表記でも生成時点・工程の一致は未確認。
- merger report：`app/build/outputs/logs/manifest-merger-release-report.txt`。AdMob Providerは`play-services-ads-api:25.4.0`、Firebase Providerは`firebase-common:22.0.1`由来。

| 証拠ファイル | SHA-256（今回読取時） |
|---|---|
| source `AndroidManifest.xml` | `3555a8defb35d8df821eb46de86486b3d8eaeeeca062dd05ab109a380bbd9f35` |
| `WorldCalendarApplication.kt` | `eee7ed4f4e63adc06ec648211ce30cc3eee75379c2da64d35800a3a427a51840` |
| `AdRequestFactory.kt` | `47644630dfc80cedb1c76e461531b4dd6ce56e642e4b4ee26b805a1bdfb3d3d7` |
| debug統合Manifest | `1a7f3effd4da9119b50387751d585c90bb47505f94511cec40b7c09ef74ccce9` |
| release統合Manifest | `031a14256794e7598d6653556b3fde6611e08a58d9c64243f256c71213966f20` |
| release merger report | `4ae0f442ecc468467af0a357c414700c09f1c631a742c3fdd5e384ea5f98f2ba` |

これらを配布中版の状態と扱わない。実装前に同一ビルドから統合Manifest・report・最終AABを取得し、依存・SHA・Providerを照合する。

## 3. 初期化と初期化前通信

[Google初期化ガイド](https://developers.google.com/admob/android/quick-start)は初期化時にSDK／mediationが広告を先行取得し得ると説明する。[MobileAds API](https://developers.google.com/admob/android/reference/com/google/android/gms/ads/MobileAds)は明示initializeがなくても最初の広告要求で初期化されると説明する。したがって初期化の移動と全要求の遮断を同時に設計する。これらは技術仕様であり韓国の同意要否の結論ではない（2026-11-29確認）。

Providerは通常Application.onCreateより前に動く。AdMob Providerのローカル設定確認・SDK準備、Firebaseの自動初期化、Startup initializerなどが先に動き得るが、Providerの存在だけで特定の送信を認定しない。実際の送信項目・起点は未測定。Analytics deactivatedだけでGMA・Firebase関連全経路の無通信を保証しない。

設計案：Applicationはローカルの広告制御オブジェクトのみ準備する。状態読取・要件評価→許可確定→必要request configuration→SDK初期化完了→ロードの順序を共通Coordinatorに集約。初期化はプロセス内一回、失敗・タイムアウトはReadyと混同せず、再試行は現行許可を再評価する。Widget／Worker／Receiverは広告開始を要求しない。AdView／AdLoader／NativeAdView等も許可前に生成しない。

### 同意が必要になった場合の先行処理抑止

1. P0-03で、未ロード状態を含むProvider→Application→UIの通信と解決依存を記録する。
2. P1-02で、初期化と全要求をゲートへ接続し、同意区分未確定・読取中・拒否等ではSDKへ進まない。
3. Provider自動処理が対象の先行送信を生じる場合、25.4.0で保証される遅延手段の有無を確認する。`MobileAdsInitProvider`の`tools:node="remove"`等は**隔離した検証ビルドでのみ候補評価**し、公式サポート・app ID検証・初期化・表示・依存の回帰を確認するまで本番採用しない。Firebase Provider／Startup全体を無差別に除去しない。
4. 旧`DELAY_APP_MEASUREMENT_INIT`を万能な同意ゲートにしない。[Google SDKチームの2025-04-09回答](https://groups.google.com/g/google-admob-ads-sdk/c/RfakfgkephI)は旧18.1.0のapp measurement機能について説明している。25.4.0の全通信抑止保証ではない。最適化フラグも同意ゲートではない。
5. 同意前の対象処理を抑止できる証拠が得られなければ技術未達として記録し、法的条件・公開判定を進めない。手段が確定する前に「初期化前は無通信」と本文に書かない。

初期化時プリロードにrequestごとのNPA extrasが適用されるかも未確認。`npa=1`を後続要求へ付けただけで初期化中を含む全配信がNPAと断定せず、P0-02・03で調べる。

## 4. 共通許可状態・広告ライフサイクル

既存Compose・ViewModel＋StateFlow・Hiltに合わせる。`P/core/ads/`に`AdEligibility`（純粋判定）、`AdsCoordinator`（初期化／要求／資源管理）、SDK境界`AdsSdkGateway`を新設する案。ConsentRepositoryは`P/core/data/local/datastore/`、UIは`P/feature/privacy/`へ。クラス名は提案だが責務・境界は実装時も維持する。

| モデル | 主要項目・関係 |
|---|---|
| `ConsentRecord` | purposeId、5状態、noticeVersion／本文hash、requirementsVersion、時刻、言語、appVersion、操作元。規約recordとは独立 |
| `ConsentRequirements` | 状態Unresolved／Resolved、処理ID、必要区分集合、非同意根拠の確認参照、説明版・互換条件・地域等の適用条件。未確定を空集合へ変換しない |
| `AdEligibility` | Blocked(reason)／Eligible(generation, requirementsVersion)。規約有効・適用条件確定・要件Resolved・必要区分すべて有効・記録正常・Google条件充足をAND評価 |
| `AdsRuntimeState` | NotStarted／Initializing／Ready／Failed／BlockedAfterStart。法的同意状態とSDK起動状態は別 |
| `AdSession` | generationとplacementを保持。古い世代のcallback・再試行・表示を破棄 |

非同意根拠の処理を許可する場合も、根拠と開示の充足を記録したResolved要件が必要。UMPを将来使用する場合は別のGoogle要件入力にし、`canRequestAds=true`を韓国要件へ代入しない。UMP導入自体も先行通信評価を要する。[UMP公式説明](https://developers.google.com/admob/android/privacy)

### 全ロード・更新の許可判定

| 経路 | 許可中 | 許可が失われた時 |
|---|---|---|
| バナー初回 | Eligible＋Readyのsession取得後、main threadでAdView生成・factory要求 | 生成しない。Compose上の非表示だけでなく資源を持たない |
| バナーサイズ変更 | サイズ差と同時に現行世代・許可を再確認してload | loadを呼ばず、viewを親から外しpause／destroy・参照破棄 |
| SDK自動更新 | 許可sessionに紐付いたviewの存続期間のみ。実NPA継承は測定 | view破棄で更新を抑止。factory関数を再度通るとは仮定しない |
| ネイティブ | effectを許可世代・adUnitIdに紐付け、取得時にも現行世代を照合 | 取得中callback到着ならloadedAd.destroy。既存ad／viewを破棄、失敗callbackもUIを復活させない |
| 回転・復帰・retry・オンライン復帰 | sessionを取り直してから処理 | 昔のEligibleをrememberしたまま再利用しない。古いロード完了・キューを無効化 |

Coordinatorの許可更新とSDK呼出し発行を一つの直列化境界で順序付ける。ロード直前のboolean読取だけではcheck→call競合が残る。UI側の条件分岐に加え、Gateway発行時もgenerationを検査する。初期化完了callback後にも許可を再評価する。撤回時は即時メモリ遮断・generation更新→全session無効化・ビュー破棄→拒否状態の永続化（第5節）とし、保存完了を待って広告を止める順序にしない。

SDKに全停止APIがあるとは仮定しない。キャンセル不能なin-flight送信・起動済SDKの残通信を即時停止できる保証はない。撤回以前に開始した送信と以後の新規処理を通信記録で分け、残処理の法的許容・停止方法が未解消ならC04未達。プロセス強制終了を撤回手段の既定にしない。

### NPA

`AdRequestFactory`を唯一の要求生成箇所とし、同意状態にかかわらず許可される広告はNPAだけとする。[公式移行例](https://developers.google.com/admob/android/next-gen/migration/migrate-ad-requests)ではLegacyも`putInt("npa", 1)`、現行はstring。型差だけで現行無効と断定せず、25.4.0の仕様／実要求と照合して採用型を決める。既存テストのstring期待値を書き換えるだけでは検証不足。初回・サイズ変更・ネイティブ・SDK更新・初期化時をテスト広告／検査情報・通信で確認し、SDK版と観測可能範囲を記録する。暗号化等で信号が確認できなければ未確認と残す。Consoleの更新率・広告ソース・NPA設定は今回変更しない。

## 5. 記録・復元・障害時

5状態と遷移の正本は[同意仕様第7〜8節](T07-consent-notice.md)。`AdConsentRepository`＋独立DataStoreの候補ファイルは`ad_privacy_preferences.preferences_pb`。`context.noBackupFilesDir`配下に配置し、既存BackupPrefsに混在させない。Hilt singletonで単一writer、全区分の選択確定は一トランザクション。アプリ独自export／importが汎用ファイル走査をしていないか確認し、広告記録を明示的に除外する。

復元：新規インストールは未選択、旧版／復元ファイルのGrantedは再同意が必要へ移す。端末固有の同意復元を意図的に行わない。規約の既存backupは維持し、独立評価する。noBackupファイル除外とcloud／device transfer／独自復元の実測で確認する。

保存障害：同意付与は保存成功後のみ許可。撤回はまずメモリ遮断し、旧Grantedより優先する端末専用の撤回pendingマーカーを原子的に記録→DataStoreを更新→マーカー解消する方式を候補とする。pending・読取失敗・破損は起動時にBlocked。マーカーを含め一切書込できない時のクラッシュ後復活は、この方式だけでは保証できない。実装時に永続的な起動許可の扱いも評価し、再起動試験で旧同意復活を防げなければ未達とする。「保存失敗でも撤回完了」と表示しない。

現行選択と最小変更記録は分離し、端末時刻の信頼限界・削除／改変可能性を明記。保持期限・立証十分性はB06のまま。P1ではテスト記録だけを扱い、法的期間未確定の実データ無期限履歴を作らない。ログ・クラッシュ情報に予定本文・AAID・同意本文の個人情報を出さない。

## 6. 優先順位付き実装タスク

以下は**今回未実装**。P0＝法的判断と無関係な技術修正・調査、P1＝必要同意に備える基盤、P2＝要件確定後の本番画面・文言、保留＝法的／外部情報待ち。旧A番号はリンク元資料の受入追跡用に維持し、従来のP0/P1定義を本表へ置き換える。`P`・`res`は第2節の接頭辞に従う。

| ID（旧対応） | 対象ファイル（新規は案） | 修正・調査内容 | 依存関係 | テスト内容 | 完了条件 |
|---|---|---|---|---|---|
| P0-01（A01） | `P/WorldCalendarApplication.kt`、新`P/core/ads/AdsCoordinator.kt`・`AdsSdkGateway.kt` | 現在の初期化を単一境界へ抽出、重複・暗黙開始経路を列挙。法的要件を仮設定しない | 参照HEAD再確認 | fake SDKで重複起動・失敗・Widget起動、既存起動回帰 | 初期化呼出しが共通境界に集約。抽出だけでは同意前停止完成と称さない |
| P0-02（A03） | `P/core/ads/AdRequestFactory.kt`、`src/androidTest/.../AdRequestFactoryTest.kt` | 25.4.0のNPA型・信号を検証し、根拠が得られた必要差分のみ修正 | P0-03の版特定。型確定前の機械置換不可 | テスト広告の初回・更新・native、AAID有／無、初期化プリロード | 型判断の根拠と観測結果を保存。信号未確認は残課題として区別 |
| P0-03（A01・08） | `app/src/main/AndroidManifest.xml`、`app/build.gradle.kts`、`gradle/libs.versions.toml`、既存統合Manifest／report／最終AAB | 同一ビルドの依存・Provider・Analytics停止・初期化前通信を取得。今回は設計のみ、次回調査で成果物作成 | テスト端末・ビルド環境。Console変更不要 | 未選択相当でcold／Receiver／Widget／復帰、無initialize／無loadの隔離比較 | SHA・variant・時刻・依存・通信帰属を保存、古いrelease/debugの不一致解消。未観測＝無通信保証にしない |
| P0-04（A02） | `P/core/ads/AdMobBanner.kt`・`AdMobNativeAd.kt`、新Gateway | 3ロードの共通発行境界化、dispose／更新時資源管理。既存動作互換で抽出 | P0-01 | factory／サイズ変更／native、回転・再Compose、破棄後callback | 直接loadの迂回経路なし、既存画面回帰なし。許可ポリシー切替はP1 |
| P1-01（A05） | 新`P/core/ads/AdEligibility.kt`・`ConsentRequirements.kt`、新`P/core/data/local/datastore/AdConsentRepository.kt` | 5状態・Unresolved・区分別record・互換版判定・純粋判定関数 | P0境界、同意仕様。法的区分未確定で実装可 | 全5状態、一部許可、空だがUnresolved、古い版、エラー | 要件未確定や規約受諾だけでは許可されず、Resolved fixtureだけ通る |
| P1-02（A01） | Application・Coordinator・Gateway、Manifest（必要な検証差分のみ） | Eligible後一度だけinitialize、完了再検査。Provider抑止案は第3節の検証後 | P0-01・03、P1-01 | init中撤回・同時開始・timeout・背景起動、初期化前通信 | 対象処理の先行実行が抑止された証拠。不可能なら未達を明示し本番有効化しない |
| P1-03（A02・06） | Banner・Native・Coordinator | 全ロード・更新を共通世代へ、撤回即遮断・破棄・古いcallback無効化 | P0-04、P1-01・02 | load中撤回、init完了後撤回、サイズ変更・SDK自動更新・復帰・遅延callback | 拒否等で生成／新規発行／再表示なし。残通信の限界を保存しC04へ |
| P1-04（A05・06） | AdConsentRepository、`P/core/di/DataStoreModule.kt`・`DataStoreQualifiers.kt`、`res/xml/backup_rules.xml`・`data_extraction_rules.xml`、独自backupの特定箇所 | noBackup保存・撤回pending・復元無効化、export除外。規約記録維持 | P1-01、独自backup経路調査。保持期間は保留 | 読書失敗・容量不足・途中kill・破損・restore／reinstall／transfer、他設定回帰 | 旧Granted復活を防止できること、移行・除外証拠。保証不能は未完。P1はテスト記録のみ |
| P1-05（A04・09） | 新`P/feature/privacy/AdPrivacyViewModel.kt`・画面fixture、MainActivity、`P/navigation/WorldCalendarNavigation.kt`、`feature/settings/SettingsMenuScreen.kt` | 初回／設定の状態・拒否／撤回のルートとUI契約をテスト用に準備。未承認本文を本番導入しない | P1-01・03・04 | 規約からの分離、戻る／閉じる／deep link／回転・通知順序 | 韓国用本番UI無効、fixtureで遷移検証。文書承認後の挿入点が明確 |
| P2-01（A04） | 新AdPrivacyScreen・ViewModel、`res/values-ko/strings.xml`（必要な他言語も整合） | 確定した必要区分だけの韓国語説明・選択・拒否・再同意 | B01〜05、C01〜03・05、P1全件、本文校正 | 区分組合せ、未選択・拒否・再同意、小画面・大文字・TalkBack・オフライン全文 | 未確定情報なし、版とhash一致、抱合せなし、拒否で本体利用 |
| P2-02（A07） | `feature/terms/TermsConsentScreen.kt`・ViewModel、TermsConsentRepository内TermsPolicy、`res/raw/terms_of_use_ko.txt`、MainActivity | 韓国語確定規約・重要事項・版・年齢条件を一致。広告と別受諾 | B05、P3-08、韓国語規約本文確定 | 旧版受諾・拒否・復元・本文閲覧・既存ローカルデータと権利窓口 | Web／同梱／受諾記録一致、規約受諾から広告自動許可なし |
| P2-03（A06・09） | SettingsMenuScreen・Navigation・新Privacy画面、`res/values-ko/strings.xml`、Web `helps/ko/`該当章 | 変更・撤回・権利・韓国語法務／helpリンク。実装後にヘルプ更新 | B06・07、P2-01・02、公開URLの別承認 | 全画面から文書アクセス、撤回再起動、リンク・母語話者・実機 | 実在機能・承認済み本文と導線一致。公開作業は別依頼 |
| 保留-H01 | ConsentRequirements本番定義、韓国語広告本文・法務草案 | B01〜04の根拠・主体・受領国・期間・Google条件を確定 | 既存契約／回答原本・公式資料。新規照会は前提にしない | データ×目的×主体×根拠×区分×説明項目のレビュー | 開発者が根拠付き記録。情報不足又は法的判断未了ならResolvedへしない |
| 保留-H02 | 年齢UI・規約・保持設定・権利手順 | B05〜07の契約・代理人・証跡期限・問い合わせ等を確定 | 各P3台帳の証拠 | 対象外／年齢不明、削除・撤回・代理請求の手順検証 | 法的確認事項を残したまま本番値を推測しない。未確定は公開判定保留 |

P0-03はコード修正でなく先行技術調査を含む。P0抽出時は既存日本配布挙動を基準に回帰を確認し、その既存動作を「韓国で合法」と表現しない。P1の韓国要件Unresolvedは開発／検証構成で遮断し、本番の地域適用や既存配布地域の切替は別に確定する。言語・SIM・Play国だけの自動判定を導入せず、新規GPS等の収集も行わない。

## 7. 機能・画面と韓国語依存

### 機能一覧

| # | 機能名 | 説明 | 優先度 | 画面 |
|---|---|---|---|---|
| 1 | 初期化・要求許可 | 初期化／全ロード／更新を同じ許可へ | P0・P1 | UI外＋広告配置 |
| 2 | 区分別意思管理 | 5状態・記録・説明版・復元制御 | P1 | UI外 |
| 3 | 初回案内と選択 | 規約と広告説明・拒否を分離 | P1基盤／P2本文 | 初回・広告選択 |
| 4 | 変更・撤回と文書閲覧 | 設定から区分選択・権利案内 | P1基盤／P2本文 | 設定・広告選択 |

### 画面一覧

| # | 画面名 | 機能 | 主要コンポーネント |
|---|---|---|---|
| 1 | 初回／規約 | 年齢方針・重要事項・規約全文 | TermsConsentScreen、版、方針リンク。年齢確認方式は保留 |
| 2 | 広告説明・選択 | 必要区分のみ提示、拒否・後で・保存 | AdPrivacyScreen案、区分カード、全文リンク。未選択で閉じる＝許可なし |
| 3 | プライバシー・広告設定 | 現在状態、変更・撤回、権利手順 | SettingsMenuScreenから遷移、ViewModelのStateFlow |
| 4 | 文書・ヘルプ閲覧 | 韓国語全文／オフライン文書 | 確定同梱文書・承認後URL。外部ブラウザ通信は広告処理とは別 |

データモデルは第4節が正本。UI→ViewModel→Repository／Eligibility→Coordinator→Gatewayの依存とし、暦変換・祝日・予定DBを同意管理へ依存させない。

| 韓国語対象 | 現在の依存資料・実装 | 確定後の更新条件 |
|---|---|---|
| 初回画面 | `TermsConsentScreen`・`values-ko/strings.xml`、[規約草案](../korea-phase3/drafts/terms-of-use/ko/index.md) | 無料・ログイン不要・16歳以上を一致。16〜18歳の契約論点はB05。通知と広告選択を規約から分離 |
| 広告選択／設定 | [同意仕様第3節](T07-consent-notice.md)、[方針草案](../korea-phase3/drafts/privacy-policy/ko/index.md) | B01〜06の確定情報を共有。仮の収集／提供／移転3チェックを本番導入しない |
| 方針／規約リンク | 現在ko予定URL・非公開草案。`res/raw/terms_of_use_ko.txt`はWebと版未同期 | 本文・notice・hash・日付・URLを対応表で固定してからP2。未公開URLを同意取得に使わない |
| ヘルプ | `helps/ko/01-getting-started.md`、`09-appearance-widgets.md`、`10-backup-migration.md`、`11-troubleshooting.md`、`index.md` | 実装後に初回順序、正確な設定名、拒否でも基本機能、復元規約≠広告同意、撤回≠Google全削除を追記。英語遷移表示を実URLと一致 |
| 問い合わせ・権利 | [Phase 3台帳P3-06・07](../korea-phase3/open-items.md)、送信不可のko問い合わせ草案 | 広告拒否者も権利受付へ。B方式の情報・手順確定後に有効化を別作業で行う |

`_config.yml`の`docs`・`helps/ko`除外、韓国語法務草案の`published: false`、送信不可問い合わせを維持する。今回は草案本文・help本文・日本向け公開文書を変更しない。専門家レビュー予定なしは韓国語校正・法的条件充足の完了を意味しない。

## 8. 実装前確認と次のCodex依頼範囲

次回の実装前に、参照HEAD／作業ツリー、GMA解決版、既存テストの実行方法、最終AABとManifestの対応、テスト端末／テスト広告と通信観測方法を確認する。独自backupの対象・地域適用・既存日本版への影響も確認する。Google契約原本の有無・未解決Bの状態は確認するが、P0着手のために法的結論や専門家予約を要求しない。

次にCodexへ依頼する範囲は**P0-01〜04のみ**。対象はWorldCalendarの`feat-for-korean`から作業用`codex/`ブランチを作り、初期化・ロードの境界抽出、NPA値型／実信号調査、同一ビルドのProvider・Analytics停止・通信証拠取得まで。テストにはfake Gateway・既存のAdRequestFactoryTest・バナー更新とnativeのライフサイクル回帰を含む。変更前後の差分と限界を報告し、mainへマージしない。

P1は別依頼でUnresolved／fixtureによる基盤だけを実装する。P2と保留-H01・02は今回の次回依頼から除外する。広告停止方針への変更、Console・AdMob・Firebase設定変更、Googleへの新規照会、韓国語法務草案公開、同意本文の本番確定・韓国公開判定は含めない。P0完了後にもSDK先行処理・NPA信号等が未確認なら、その点を明示してP1依頼条件を更新する。
