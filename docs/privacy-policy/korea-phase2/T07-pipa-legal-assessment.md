# T07 PIPA現行法・AdMob適用評価

> 現行管理方針（2026-11-29）：専門家レビューは直近タスクに設定せず、開発者が[確認済み・判断保留・実装準備可能](T07-compliance-requirements.md)で管理する。本文の専門家前提の記述は確認論点・過去判断として保持し、現在の着手順序は[T07台帳](T07-open-decisions.md)を優先する。法的条件未確定のまま公開可とはしない。

基準・確認日：2026-11-29（JST）。非公開。**開発判断のための調査資料であり、正式な法律意見書ではない。** 日本語の条文説明は調査者の要約。韓国語原文を優先する。

関連：[Google回答評価](T05-KR-google-response-assessment.md)／[実装方針](T07-implementation-options.md)／[未決事項](T07-open-decisions.md)。既存の[T07](T07-consent-notice.md)・[T05証拠](T05-KR-admob-evidence.md)を維持し、本日再確認した範囲だけを更新情報として扱う。

## 1. 現行版・一次資料台帳

全URLの確認日は2026-11-29。法令は国家法令情報センターの韓国語表示。検索結果には9月版施行令や将来施行版も混在するため、検索日・クロール日を施行日と扱わない。

| ID | 一次資料・参照条項 | 版・施行日／公表日 | 確認範囲 |
|---|---|---|---|
| L00 | [PIPA現行入口](https://law.go.kr/법령/개인정보보호법) | 法律21445号、公布2026-03-10、表示施行2026-09-11 | 版表示。全条文監査ではない |
| L01 | [PIPA15〜24条等](https://www.law.go.kr/LSW/lsLinkCommonInfo.do?chrClsCd=010202&lsJoLnkSeq=1006183947) | 同上 | 15・16・17・18・19・21・22・22条の2の関連本文 |
| L02 | [26条1〜3項](https://law.go.kr/LSW/lsLinkCommonInfo.do?chrClsCd=010202&lsJoLnkSeq=1025127467)、[4項](https://law.go.kr/LSW/lsLinkCommonInfo.do?chrClsCd=010202&lsJoLnkSeq=1029331841)、[6項](https://law.go.kr/LSW/lsLinkCommonInfo.do?ancYnChk=&chrClsCd=010202&lsJoLnkSeq=1029335559) | 同上 | 委託文書・公開・監督・再委託 |
| L03 | [28条の8〜11](https://www.law.go.kr/LSW/lsLinkCommonInfo.do?chrClsCd=010202&lsJoLnkSeq=1029334869) | 同上 | 移転根拠・告知・保護・停止・再移転 |
| L04 | [30条](https://www.law.go.kr/lsLinkCommonInfo.do?lsJoLnkSeq=1006185717) | 同上 | 処理方針の項目・公開・作成指針の位置付け |
| D00 | [施行令現行入口](https://law.go.kr/법령/개인정보보호법시행령) | 大統領令36804号、公布・施行2026-11-10、他法改正 | 現行版表示。36671号（9月11日施行）を最新として使わない |
| D01 | [施行令17条](https://law.go.kr/lsLinkCommonInfo.do?chrClsCd=010202&lspttninfSeq=143411) | D00と同版 | 自由意思・具体性・明瞭性・明示的意思表示、方法・重要事項 |
| D02 | [施行令29条の10](https://www.law.go.kr/LSW/lsLinkCommonInfo.do?chrClsCd=010202&lspttninfSeq=182203) | D00と同版 | 安全性、苦情・紛争、事前協議・契約反映 |
| D03 | [施行令31条](https://www.law.go.kr/LSW/lsLinkCommonInfo.do?lsJoLnkSeq=1033215161) | D00と同版 | 移転根拠・告知事項、海外直接収集の処理国、継続掲載 |
| P01 | [PIPC「海外事業者のPIPA適用案内」公表本文](https://pipc.go.kr/np/cop/bbs/selectBoardArticle.do?bbsId=BS074&mCode=C020010000&nttId=10056) | 2024-04-04 | 本文の韓国向け提供・影響等の適用基準、提供と委託の区別。添付ガイド全文の最新版監査は未実施 |
| P02 | [PIPC直接収集と国外移転の公式解説](https://pipc.go.kr/np/cop/bbs/selectBoardArticle.do?bbsId=BS292&mCode=C050010000&nttId=10972) | 登録2025-02-04、本文発行表示2月5日 | 海外事業者の直接収集と後続移転の区別。個別SDKへの回答ではない |
| P03 | [2026 개인정보 처리방침 작성지침（公式配布）](https://www.privacy.go.kr/front/bbs/bbsView.do?bbsNo=BBSMSTR_000000000049&bbscttNo=20885)／[PIPC改訂公表](https://pipc.go.kr/np/cop/bbs/selectBoardArticle.do?bbsId=BS074&mCode=&nttId=12021) | 2026年4月版、登録2026-04-24 | 公式添付PDFの関連章を取得し確認。印刷頁24〜25、37〜38、42〜48、62〜64、88（PDF頁は各+2）。全185頁の全論点監査ではない |

P03の取得PDFのSHA-256：`56363ea6c1a72a685b4103ef4636a8cc3b5eafa0f9d7e5a2a413f8d24b564f0e`。ダウンロードURLはトークン付きのため恒久参照は配布ページを使う。PIPCガイド・解説は条文そのものやWorldCalendarへの適法承認ではない。2026年4月版でも、その後の現行法令と照合して利用する。旧法・非公式英訳・2027年施行表示の条文を本件現行法の代用にはしていない。

## 2. 条文から確認できることと本件での条件

| 論点 | 現行規範の要旨 | 本件への評価・未確定事項 |
|---|---|---|
| 収集利用 | 15条1項に同意、契約履行に必要な処理、明らかに権利に優越する正当利益等。16条は必要最小限。22条3項は非同意処理の項目・根拠の区分開示と立証責任（L01） | 無料運営・NPAという事情だけで契約必要性や正当利益は成立しない。広告・測定・不正防止等ごとに必要性・権利影響を評価する |
| 第三者提供 | 17条の同意／列挙根拠。契約履行の15条1項4号は17条1項2号に含まれない。関連する追加提供も無条件ではない（L01） | 収集利用の根拠をそのままGoogleへの提供に転用不可。独自目的・受領者・項目・期間が不明なまま提供同意の完成としない |
| 委託 | 26条の文書化・受託者等公開、監督、再委託時の委託者同意等（L02） | 通常AdMobが開発者の指示だけで処理する証拠なし。契約上のcontrollerという名称だけでPIPAの第三者提供と確定もしない |
| 国外移転 | 28条の8は国外提供（照会含む）・委託・保管を対象（L03） | 端末→海外サーバーという物理経路だけで直接収集／提供／委託の分類は決まらない。Googleの後続提供・再移転も別に評価する |
| 同意 | 22条の区分、28条の8の別個同意、令17条の自由意思・具体性等（L01・L03・D01） | 規約承諾、OS権限、広告ID設定、NPA指定を同意の代用にしない。韓国向け専用事項を満たさないUMPの完了だけで充足としない |
| 方針・権利 | 30条、令31条に処理目的・項目・期間、提供／委託、権利窓口、拒否、移転根拠等（L04・D03） | Google一般ポリシーへのリンクだけでは本アプリの開示充足を認定できない。広告拒否・撤回と過去データ削除の効果を分ける |
| 保護措置 | 28条の8第4・5項、令29条の10の事前協議・契約反映等（L03・D02） | SCCと一般的な技術措置は材料の一つ。本件の義務を満たす契約・運用は未確認 |
| 破棄・年齢 | 21条は不要時の遅滞ない破棄等。22条の2は14歳未満の同意必要処理で代理人同意・確認（L01） | 16歳以上方針だけで対象外利用の問題が消えない。16〜17歳の利用契約能力とPIPA同意は別評価。保持期間を架空値で埋めない |

### 28条の8の根拠を混同しない

第1項の候補は、(1)国外移転の別個同意、(2)法律・韓国当事国の条約等の特則、(3)本人との契約締結・履行に必要な委託／保管で法定事項を方針公開又は所定通知、(4)PIPCが告示する認証と所定措置、(5)PIPCによる実質同等保護水準の認定。**SCCそれ自体はこの独立した根拠として列挙されていない。** 本件に使える特則・認証・認定は確認できていない。「そのような制度が全く存在しない」という判断ではない。[原文](https://www.law.go.kr/LSW/lsLinkCommonInfo.do?chrClsCd=010202&lsJoLnkSeq=1029334869)

(3)は第三者提供を含まず、広告収益の必要性だけでカレンダー利用契約に必要な委託・保管と判断できない。(1)でも項目、国・時期・方法、受領者名・法人連絡先、目的・保持期間、拒否方法・手続・効果を事前に特定する必要がある。変更時の通知・同意、他規定遵守と保護措置も残る。受領者による第三国移転は28条の11で準用される。同意画面追加だけで情報不足を解消できない。

PIPCは海外事業者の本人からの直接収集を移転と区別するが、PIPAの適用や後続移転の義務は残す（P02）。本件はSDK埋込みを開発者が選択し広告表示する構成であり、その解説だけでGoogleの直接収集と確定できない（当てはめ上の留保）。

P03の印刷頁45〜48は直接収集でも処理国をすべて記載し、移転では国・受領者・目的・期間等を具体化する方針を示す。印刷頁38の受領者の条件付き類型化は、本人がメニュー等で実受領者を確認できる場合の案内であり、「Googleと世界中の広告会社」とだけ記載すれば足りるという許可ではない。印刷頁62〜64の第三者行動情報収集・拒否案内は「該当時・推奨」とされ、これを同意不要の根拠や一律の法定義務に置き換えない。[2026年ガイド](https://www.privacy.go.kr/front/bbs/bbsView.do?bbsNo=BBSMSTR_000000000049&bbscttNo=20885)

## 3. Androidの読取証拠と運用前提

参照リポジトリ：`/Volumes/ExtSSD/Projects/WorldCalendar`、ブランチ`feat-for-korean`、HEAD `fec93742bbd2fc55f58dbb86eafb7fbaebf0e78b`。開始時作業ツリーはクリーン。本作業は読取のみ、新規ビルド・通信測定・Console確認なし。配布済み版の状態は別途未確認。

11月23日の証拠S01〜S06の主要7ファイルはSHA-256が当時と一致した。現在は当該NPA・停止設定が参照HEADに含まれるため、当時の「未コミット変更」を現在に適用しない。以下のパスはAndroidルートからの相対。`P`は`app/src/main/java/xyz/takuborn/worldcalendar`。

| ID | ファイル・位置 | 本日確認した事実／限界 |
|---|---|---|
| S01 | `gradle/libs.versions.toml:33,96`、`app/build.gradle.kts:222` | GMA25.4.0を指定。最終AAB解決依存は未確認 |
| S02 | `P/WorldCalendarApplication.kt:45–47` | `onCreate()`で`MobileAds.initialize(this)`。同意・地域判定なしで実行 |
| S03 | `P/core/ads/AdRequestFactory.kt:7–9` | `AdMobAdapter`へのextrasに`putString("npa", "1")`を付加。初期化全体や他社独自処理の制御ではない |
| S04 | `P/core/ads/AdMobBanner.kt:80,88`、`AdMobNativeAd.kt:84` | バナー初回・サイズ更新・ネイティブの3箇所が共通要求を使用。SDK自動更新・実信号は未測定 |
| S05 | `app/src/main/AndroidManifest.xml:21–23`、`app/build.gradle.kts:169–172` | Analytics全体停止true、関連広告ID・パーソナライズfalse。Analytics依存自体は残る。AdMobの測定・送信停止とは別 |
| S06 | `P`内のSDK呼出し検索・依存宣言 | UMP・同意ゲート・独自のFirebaseイベントAPI呼出しは確認範囲で未検出。他社広告アダプタの直接依存も未検出。サーバー側購入者の不存在は意味しない |
| S07 | 既存`app/build/intermediates/merged_manifest/release/processReleaseMainManifest/AndroidManifest.xml:17–20,173` | AD_ID、AD_SERVICESのAD_ID／ATTRIBUTION／TOPICS権限、MobileAdsInitProviderが存在。生成物の鮮度・配布版一致・実使用は未確認 |
| S08 | `app/src/main/AndroidManifest.xml:12–14`、`res/xml/backup_rules.xml`、`data_extraction_rules.xml` | バックアップ許可、利用者DBと設定のcloud-backup／端末転送対象あり。予定を「一切端末外に出ない」と記載不可 |
| S09 | `P/core/di/DatabaseModule.kt:39,54`、`core/data/external/provider/CalendarProviderGatewayImpl.kt` | RoomのローカルDB、端末Calendar Provider参照を確認。連携先・OS同期は別評価。広告要求コードに予定本文を明示追加する処理は見当たらない |

ログイン不要は今回の運用前提。広告コード・DBにアプリ認証を要求する箇所は確認していないが、全画面の認証監査ではない。端末のGoogleアカウント識別子まで存在しないという結論にはならない。

## 4. AdMobデータフローと法的分類

```text
アプリ起動 → ApplicationでGMA初期化（現状ゲートなし）
           → バナー／ネイティブ要求（extrasにnpa=1）→ Google
           → 広告表示・操作・測定 → Google／配信・測定先（本件の全先は未確定）
Google → 第三者RTB購入者（AdMob bidding一般仕様。本件適用・全参加者は未確定）
Google／受領者 → 保存・アクセス・再移転（全法人・国・期間は未確定）
```

| 段階・論点 | 公式資料との照合 | 法的評価の限界 |
|---|---|---|
| 初期化 | [Google初期化ガイド](https://developers.google.com/admob/android/quick-start)は初期化時プリロードの可能性を説明 | 実初期化時の送信項目・受領先は未測定。同意ルートなら表示直前では遅い可能性があり、初期化前制御を設計する。欧州向け説明を韓国法義務の直接根拠とはしない |
| NPA指定 | [公式移行ガイドのLegacy例](https://developers.google.com/admob/android/next-gen/migration/migrate-ad-requests)はAdMobAdapter extrasでNPAを指定 | 2026-11-26更新例は`putInt("npa", 1)`、本件は文字列。型差の25.4.0での受理を未検証。直ちに無効と判定せず、最終ビルドの要求信号を確認する |
| 要求・表示・操作 | [GMA開示](https://developers.google.com/admob/android/privacy/play-data-disclosure)はIP（概略位置推定に利用可能）、起動・タップ・動画閲覧、性能・クラッシュ等診断、AAID・App Set ID・場合により端末サインイン関連IDを挙げる | 最新25.5.0の一般仕様。25.4.0・NPA・OS状態別の実処理表ではない。目的は広告・分析・不正防止。Firebase停止から広告分析停止を推論しない |
| 広告ID・IP | [NPA説明](https://support.google.com/admob/answer/7676680?hl=en)では広告選択に過去行動を使わず、頻度管理・集計に識別子利用が残る | 広告ID削除はIP・診断等の全送信停止ではない。IPの匿名性、生IPの保存期間も未確定 |
| 契約の役割 | [Service Information](https://business.safety.google/adsservices/)では通常AdMobはcontroller対象候補、Secure Signals等はprocessor機能。[C-C規約](https://business.safety.google/adscontrollerterms/)は合意・組込みと独立目的等を規定 | Googleと開発者それぞれの役割を処理単位で評価。受諾済み本文・版は未取得。PIPA上の提供／委託／直接収集は未確定 |
| 第三者 | [RTB公式説明](https://support.google.com/admob/answer/10833943?hl=en)ではNPAでも入札要求を送信。一部識別子は除去するがuser-agent・切り詰めIP等は残す | 韓国は同ページの欧州・米州等専用制御の対象と確認されていない。その他地域の一般仕様と本アカウント実設定を区別。入札者なし・匿名化済みと扱わない |
| 処理国・期間 | [Google一般方針](https://policies.google.com/privacy?hl=en)・[保持方針](https://policies.google.com/technologies/retention?hl=en)と回答R05〜06 | 本件の全処理国、受領者・連絡先、データ別期間は未確定。「米国のみ」「2か月」「26か月」等を流用しない |

韓国公開時は、少なくとも処理実態に沿った韓国語告知・方針・権利窓口を整備する。15・17条の根拠と、28条の8が適用される各経路の根拠を確定し、同意ルートを採るなら必要な区分と初期化前取得、拒否・撤回を実装する。現資料から「同意不要」とも「全処理で必ず同意」とも断定できない。

## 5. 更新後の評価結果・判断履歴

2026-11-29追加指示により、**韓国でもNPA広告を継続することが確定方針**。広告停止は検討対象から除外する。前回は事実不足を理由にCを暫定推奨したが、今回の製品方針確定により撤回した。法令解釈や不足証拠の評価を変更したわけではない。旧全文は[旧版ZIPと履歴](T07-compliance-requirements.md)で保持する。

現在は、告知・公表に加えて、同意が必要な収集利用・第三者提供・国外移転を処理別に確定し、必要な同意を初期化前に取得できる構成を準備する。非同意根拠が成立する処理はその根拠・項目を区分開示する。同意そのものの要否・役割・国・期間等はなお判断保留。法的条件未達ならNPA継続方針を維持したまま韓国公開を保留する。

個別利用者の拒否・撤回に応じた必要処理の抑止は権利対応であり、市場全体の広告停止案とは区別する。具体的要件は[要件一覧](T07-compliance-requirements.md)、[同意仕様](T07-consent-notice.md)、[Androidタスク](T07-implementation-options.md)、[公開条件](T07-open-decisions.md)に統一する。問い合わせ、OSバックアップ・Calendar Provider・任意ICS、過去Analytics、T09・T10・T11の条件も残る。
