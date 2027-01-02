// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class L10nJa extends L10n {
  L10nJa([String locale = 'ja']) : super(locale);

  @override
  String get a11yRestoreTitle => 'ユーザー補助を自動復元';

  @override
  String get searchKwA11yRestore => 'ユーザー補助,アクセシビリティ,復元,再接続,自動復元,切断,権限,ADB,Shizuku,Sui,root';

  @override
  String get a11yRestoreNeedsGrant => '権限が必要';

  @override
  String get a11yRestoreNotice =>
      '有効なサービスの一覧から消えた場合、DSH Go は自身のユーザー補助サービスだけを追加し直します。システムのメインスイッチは変更しません。スマホ操作を停止するには、DSH Go 内でオフにしてください。';

  @override
  String get a11yRestoreGrant => '許可して有効化';

  @override
  String get a11yRestoreGrantShizuku => 'Shizuku で付与';

  @override
  String get a11yRestoreGrantShizukuPermission => '先に Shizuku を許可してから権限を付与';

  @override
  String get a11yRestoreGrantAdb => 'ダイレクトADB で付与';

  @override
  String get a11yRestoreSetup => 'Shizuku またはワイヤレスデバッグを設定';

  @override
  String get a11yRestoreWaiting => 'Shizuku で許可してください';

  @override
  String get a11yRestoreWaitingSui => 'Sui で許可してください';

  @override
  String get a11yRestoreComputer => 'パソコンに接続して1回実行することもできます：';

  @override
  String get a11yRestoreCopy => 'コマンドをコピー';

  @override
  String get a11yRestoreCopied => 'コマンドをコピーしました';

  @override
  String get a11yRestoreIndependentSetup => 'Shizuku または ADB を設定したら「ユーザー補助を自動復元」に戻って許可してください。Android Shell は不要です。';

  @override
  String get a11yRestorePause => '一時停止してオフ';

  @override
  String get a11yRestorePaused => '自動復元は一時停止中です';

  @override
  String get a11yRestoreResume => 'DSH のユーザー補助を復元';

  @override
  String get a11yRestorePauseHint => '実行中のスマホ操作は停止します。再開するにはここに戻ってください。';

  @override
  String a11yRestoreProfile(int userId) {
    return 'ユーザー $userId のスペースです。許可はここでのみ有効です。DSH が一覧にない場合は、このスペースでユーザー補助が許可されているか確認してください。';
  }

  @override
  String get a11yRestoreUnlisted => '許可済みですが、システムで DSH のサービスがまだ有効になっていません。';

  @override
  String get a11yRestoreManualResume => '自動復元の権限がありません。システム設定でユーザー補助を手動でオンにしてください。';

  @override
  String get a11yRestorePauseTitle => 'DSH のユーザー補助をオフにしますか？';

  @override
  String get a11yRestorePauseAction => 'オフにする';

  @override
  String get accessPickTitle => 'DSH Goに手伝ってほしい機能を選ぶ';

  @override
  String get accessPickMessage => '選んでから順番にオンにします';

  @override
  String get accessPickConfirm => '選択した項目をオンにする';

  @override
  String get accessSkip => 'スキップ';

  @override
  String get accessFeatureFiles => 'スマホのファイルを読み書き';

  @override
  String get accessFeatureFilesNeeds => 'ファイルアクセス権限が必要';

  @override
  String get accessFeaturePet => 'デスクトップペットとオーバーレイ';

  @override
  String get accessFeaturePetNeeds => '他のアプリの上に重ねて表示する権限が必要';

  @override
  String get accessFeaturePhone => 'スマホ操作';

  @override
  String get accessFeaturePhoneNeeds => 'ユーザー補助と通知の権限が必要';

  @override
  String get accessFeatureBackground => 'バックグラウンド継続実行';

  @override
  String get accessFeatureBackgroundNeeds => 'タスク完了時に通知するため通知とバックグラウンド権限が必要';

  @override
  String get accessFeatureVoice => '音声入力';

  @override
  String get accessFeatureVoiceNeeds => 'マイク権限が必要';

  @override
  String get accessFeatureAlerts => '返信通知';

  @override
  String get accessFeatureAlertsNeeds => '通知権限が必要';

  @override
  String accessVoiceModel(int size) {
    return 'オフライン認識用（約 $size MBの音声モデルをダウンロード）';
  }

  @override
  String get accessVoiceMetered => 'モバイルデータ通信中です。ダウンロードで通信量を消費します';

  @override
  String get accessFilesRiskBody => 'AIが写真、ダウンロード、ドキュメントなどの端末内ファイルを読み書きできるようになります。';

  @override
  String accessStepCount(int index, int total) {
    return '$index / $total';
  }

  @override
  String get accessTurnOn => 'オンにする';

  @override
  String get accessOpenSettings => '設定を開く';

  @override
  String get accessItsSet => '設定済み';

  @override
  String get accessOpenAgain => 'もう一度開く';

  @override
  String get accessIsOn => 'オン';

  @override
  String get accessNotOnYet => 'まだオフです';

  @override
  String get accessDidYouSet => 'その画面でオンにしましたか？';

  @override
  String accessWhere(String path) {
    return '場所：$path';
  }

  @override
  String get accessOpenFailed => 'システム設定を開けませんでした';

  @override
  String get accessMicTitle => 'マイクの使用を許可';

  @override
  String get accessMicWhy => '音声入力に使用します';

  @override
  String get accessStorageTitle => 'ファイルへのアクセスを許可';

  @override
  String get accessStorageWhy => 'AIが写真、ダウンロード、ドキュメントを読み書きできるようにします';

  @override
  String get accessNotifyTitle => '通知を許可';

  @override
  String get accessNotifyWhy => 'タスクの完了や確認が必要な時にお知らせします';

  @override
  String get accessBatteryTitle => 'バックグラウンド実行を許可';

  @override
  String get accessBatteryWhy => '別のアプリに切り替えてもタスクを継続します';

  @override
  String get accessVendorBackgroundWhy => '画面ロック中や切替後にシステムによって通信遮断・終了されないようにします';

  @override
  String get accessAutostartTitle => '自動起動を許可';

  @override
  String get accessAutostartWhy => 'システムに終了されても自動で復帰できるようにします';

  @override
  String accessVivoAutostartPath(String app) {
    return '権限管理 › 自動起動 › $app';
  }

  @override
  String accessXiaomiAutostartPath(String app) {
    return 'アプリ管理 › $app › 自動起動';
  }

  @override
  String get accessA11yTitle => 'ユーザー補助をオンにする';

  @override
  String get accessA11yWhy => 'スマホ操作で画面を読み取りタップするために使用します';

  @override
  String get accessPopupTitle => 'バックグラウンドでのポップアップ表示を許可';

  @override
  String get accessPopupWhy => 'スマホ操作の完了後にDSH Goへ戻れるようにします';

  @override
  String accessVivoPopupPath(String app) {
    return '権限管理 › $app › バックグラウンドでポップアップ画面を表示';
  }

  @override
  String accessXiaomiPopupPath(String app) {
    return 'アプリ管理 › $app › その他の権限 › バックグラウンド実行中にポップアップウィンドウを表示';
  }

  @override
  String get accessOverlayTitle => '他のアプリの上に重ねて表示を許可';

  @override
  String get accessOverlayWhy => '他のアプリの上にもペットを表示できるようにします';

  @override
  String get accessOverlayGreyed => 'スイッチが押せませんか？';

  @override
  String get accessRestrictedTitle => '先に制限付き設定を許可してください';

  @override
  String get accessRestrictedTap => 'ユーザー補助で「DSH スマホ操作」をタップし、「制限付き設定」が出たらOKをタップ';

  @override
  String get accessRestrictedMenu => 'アプリ情報で右上の三点メニューをタップし、「制限付き設定を許可」を選択';

  @override
  String get accessRestrictedBack => 'ユーザー補助に戻り、「DSH スマホ操作」をオンにする';

  @override
  String get accessRestrictedHelp => '手順を見る';

  @override
  String get accessOpenA11y => 'ユーザー補助を開く';

  @override
  String get accessOpenAppInfo => 'アプリ情報を開く';

  @override
  String get accessStateOn => 'オン';

  @override
  String get accessStateOff => 'オフ';

  @override
  String get accessStateVisited => '確認済み';

  @override
  String get accessStateUnknown => '設定する';

  @override
  String get accessSummaryAllSet => 'すべて設定完了';

  @override
  String accessSummaryLeft(int count) {
    return '残り$count項目がオフ';
  }

  @override
  String get accessSummaryMessage => 'いつでも「設定 › 一般 › システム権限」から追加設定できます';

  @override
  String get accessFinishFailed => '設定を完了できませんでした';

  @override
  String accessVoiceDownload(int size) {
    return 'エンジンの準備後に音声モデル（約 $size MB）をダウンロードします。進行状況は「設定 › 一般 › 音声入力」で確認できます';
  }

  @override
  String get accessPageTitle => 'システム権限';

  @override
  String get accessPageSubtitle => '各機能に必要なシステム権限';

  @override
  String get accessRestrictedXiaomi => 'HyperOS 4：アプリ情報の ⋮。HyperOS 3：「権限」の ⋮。旧 MIUI は図を参照。';

  @override
  String get activityThinkingUntangle => 'うーん…整理してみるね';

  @override
  String get activityThinkingWorkThrough => 'よし、順番に考えよう';

  @override
  String get activityThinkingGears => '脳のギア回転中';

  @override
  String get activityThinkingSecond => 'ちょっと待ってて';

  @override
  String get activityThinkingSmoking => '頭から煙が出そう';

  @override
  String get activityThinkingOnIt => '考え中、考え中';

  @override
  String get activityThinkingNoRush => '焦らず一つずつ';

  @override
  String get activityThinkingPonder => 'じっくり考えさせて';

  @override
  String get activityThinkingLogic => 'ロジックを整理中';

  @override
  String get activityThinkingBrain => '頭をフル回転中';

  @override
  String get activityThinkingSort => 'ちょっとまとめさせて';

  @override
  String get activityThinkingMemory => '記憶をたどり中';

  @override
  String get activityThinkingStorm => '脳内ブレスト中';

  @override
  String get activityThinkingSavor => 'うーん…吟味中';

  @override
  String get activityThinkingMoment => '少々お待ちを、思考中';

  @override
  String get activityThinkingHeadScratch => 'うーむ…';

  @override
  String get activityThinkingPlayOut => '少し展開を見守ろう';

  @override
  String get activityThinkingLoading => 'アイデア読み込み中';

  @override
  String get activityThinkingMulling => '熟考中';

  @override
  String get activityThinkingBreakDown => 'うーん…分解してみるね';

  @override
  String get activityThinkingTrain => '思考トレイン発車中';

  @override
  String get activityThinkingSomething => 'おっ…何か見えてきた';

  @override
  String get activityThinkingJog => 'アイデアを走らせ中';

  @override
  String get activityThinkingPicture => '待って、絵が見えてきた';

  @override
  String get activityThinkingBubbles => '思考の泡がぷくぷく';

  @override
  String get activityThinkingWaves => '脳波を受信中';

  @override
  String get activityThinkingCoffee => '脳内コーヒー抽出中';

  @override
  String get activityThinkingDraft => '頭の中で下書き中';

  @override
  String get activityThinkingComing => 'あっ、来た来た';

  @override
  String get activityThinkingBubbling => 'アイデア湧き出し中';

  @override
  String get activityThinkingTackle => 'よし、やってやろう';

  @override
  String get activityThinkingSpark => 'ひらめきの予感';

  @override
  String get activityThinkingLogicFirst => 'まず筋道を通そう';

  @override
  String get activityThinkingLocate => '場所を特定中';

  @override
  String get activityThinkingInvestigate => '原因を調査中';

  @override
  String get activityThinkingGif => '思考中.gif';

  @override
  String get activityThinkingLook => 'どれどれ確認しよう';

  @override
  String get activityThinkingInteresting => 'ふむ…面白い';

  @override
  String get activityThinkingHands => '腕まくりして考え中';

  @override
  String get activityThinkingFiveMinutes => '5分経過、大仕事だ';

  @override
  String get activityThinkingSerious => 'ここは本気を出さないと';

  @override
  String get activityThinkingTricky => 'なかなか手強いね';

  @override
  String get activityThinkingAscend => '悟りを開きかけ中';

  @override
  String get activityThinkingAlmostPromise => 'もうすぐ終わる、本当だよ';

  @override
  String get activityThinkingLongWay => '地球一周くらい遠回りした';

  @override
  String get activityThinkingWrapping => '仕上げに入ってるよ';

  @override
  String get activityThinkingSong => 'もう1曲分だけ待って';

  @override
  String get activityThinkingBigMove => '大技を溜め中';

  @override
  String get activityThinkingSimple => '簡単な要件だね（とは言ってない）';

  @override
  String get activityThinkingOneMinute => '1分経過、まだ考え中';

  @override
  String get activityThinkingChallenge => 'これはやりがいがある';

  @override
  String get activityThinkingDig => 'もう一歩深掘りしてみる';

  @override
  String get activityThinkingNotSimple => '一筋縄ではいかないね';

  @override
  String get activityThinkingDeep => 'どんどん深みへ';

  @override
  String get activityThinkingBurning => '脳細胞がフル燃焼中';

  @override
  String get activityThinkingNearlyClear => 'もう少しで霧が晴れそう';

  @override
  String get activityThinkingTwisty => 'ちょっと入り組んでるね…';

  @override
  String get activityThinkingWorkout => '脳トレ中…';

  @override
  String get activityThinkingStay => '待ってて、もうすぐ';

  @override
  String get activityThinkingCloser => 'うーん、じっくり詰めよう';

  @override
  String get activityThinkingThirtySeconds => '30秒経過、落ち着いていこう';

  @override
  String get activityThinkingSoon => 'もう少しで結果が出るよ';

  @override
  String get activityThinkingAnotherPass => 'もう一度見直してみるね';

  @override
  String get activityThinkingTrack => 'よし、いい線いってる';

  @override
  String get activityThinkingLead => '手掛かりをつかんだよ';

  @override
  String get activityThinkingCircles => 'ぐるぐる思考中…';

  @override
  String get activityThinkingAnyMoment => 'もうすぐ、もうすぐ';

  @override
  String get activityThinkingStillLocate => 'まだ絞り込み中';

  @override
  String get activityWaitingCall => 'モデルを呼び出し中…';

  @override
  String get activityWaitingOnWay => 'モデルが向かってるよ';

  @override
  String get activityWaitingSpeak => '応答待ち…';

  @override
  String get activityWaitingWords => '言葉を選んでいるみたい';

  @override
  String get activityWaitingAwake => 'モデルを起こし中…';

  @override
  String get activityWaitingStretch => '背伸びが終わるのを待機中';

  @override
  String get activityWaitingYawn => 'モデルがあくびしたみたい';

  @override
  String get activityWaitingComing => 'モデル「今行くよ〜」';

  @override
  String get activityWaitingText => '最初の文字を待機中';

  @override
  String get activityWaitingQueue => 'まだ順番待ち中';

  @override
  String get activityWaitingBrew => 'じわじわ準備中';

  @override
  String get activityWaitingWater => 'モデルが水分補給中';

  @override
  String get activityWaitingWarmup => 'ウォームアップ待ち';

  @override
  String get activityWaitingMeditate => 'モデルが瞑想中';

  @override
  String get activityWaitingBlink => 'まばたき待ち';

  @override
  String get activityWaitingMoment => '「ちょっと待って」って言ってる';

  @override
  String get activityWritingWords => '文章を組み立て中';

  @override
  String get activityWritingTyping => 'カタカタ入力中';

  @override
  String get activityWritingInspired => '筆が乗ってきた';

  @override
  String get activityWritingOnIt => '書いてるよ書いてるよ';

  @override
  String get activityWritingCareful => '一語一語ていねいに';

  @override
  String get activityWritingFlow => '一気に書き上げ中';

  @override
  String get activityWritingPlain => '分かりやすく整理中';

  @override
  String get activityWritingIdeas => '考えを文章に起こし中';

  @override
  String get activityWritingKeys => 'タイピング中';

  @override
  String get activityWritingAlmost => 'もうすぐ書き終わるよ';

  @override
  String get activityWritingTell => '順を追ってお話しするね';

  @override
  String get activityWritingFast => '猛スピードで執筆中';

  @override
  String get activityWritingBreeze => 'すらすら書き進み中';

  @override
  String get activityWritingFormat => '体裁を整え中';

  @override
  String get activityNightAscend => '夜更かしモード発動中…';

  @override
  String get activityNightHello => '深夜にひょっこり';

  @override
  String get activityNightOwl => 'あなたも夜型なんだね';

  @override
  String get activityNightMoon => 'お月様が起きてるうちは起きてる';

  @override
  String get activityNightSlow => '深夜の頭は少しスロー、ご容赦を';

  @override
  String get activityNightChampion => '夜更かしチャンピオン参上';

  @override
  String get activityNightSleepy => '眠いけどまだまだいける';

  @override
  String get activityNightMidnight => '日付が変わっても続行中';

  @override
  String get activityNightOpen => '深夜シフト営業中';

  @override
  String get activityNightStars => 'お星様ももう寝ちゃった';

  @override
  String get activityNightDawn => '明け方まで粘り中';

  @override
  String get activityWeekendChill => '週末まったり中';

  @override
  String get activityWeekendHere => '週末もここにいるよ！';

  @override
  String get activityWeekendCompany => 'お休みの日もお供します';

  @override
  String get activityWeekendOnline => '週末も年中無休';

  @override
  String get activityWeekendSneak => '週末こっそり作業中';

  @override
  String get activityWeekendWorking => '週末もがんばってるの？';

  @override
  String get activityWeekendMode => '週末モード ON';

  @override
  String get activityWeekendBugs => '週末バグ退治中';

  @override
  String get activityWeekendSkin => '週末限定スタイル';

  @override
  String get activityNewYearCheers => 'あけましておめでとう！';

  @override
  String get activityNewYearDay => '謹賀新年';

  @override
  String get activityNewYearBugs => '新しい年、新しいバグ';

  @override
  String get activityNewYearFirstLine => '今年最初の1行目のコード';

  @override
  String get activityNewYearWork => '仕事始め、いいスタートを';

  @override
  String get activityValentineCode => 'バレンタインもコード書き';

  @override
  String get activityValentineLove => 'コードこそ真の愛';

  @override
  String get activityValentineDate => '今日はデートじゃないの？';

  @override
  String get activityValentineKeyboard => 'キーボードがバラの花';

  @override
  String get activityPiDay => '円周率の日おめでとう';

  @override
  String get activityPiCircle => '今日の円はひときわ丸い';

  @override
  String get activityAprilFools => 'エイプリルフール！';

  @override
  String get activityAprilBug => 'このバグ、嘘だよね？';

  @override
  String get activityAprilErrors => '偽エラーにご注意';

  @override
  String get activityAprilKidding => 'うそだよ、エラーなし';

  @override
  String get activityLaborWorking => 'メーデーも稼働中';

  @override
  String get activityLaborPride => '働くって誇らしいね';

  @override
  String get activityLaborSpirit => '労働者魂フルスロットル';

  @override
  String get activityChildrenDay => 'こどもの日おめでとう';

  @override
  String get activityChildrenHeart => '心はいつまでも子ども';

  @override
  String get activityChildrenCode => '今日のコードは可愛く書こう';

  @override
  String get activityProgrammerCheers => '1024プログラマーの日おめでとう';

  @override
  String get activityProgrammerDay => '今日はプログラマーの日';

  @override
  String get activityProgrammer1024 => '1024、ハッピーコーディング';

  @override
  String get activityProgrammerCode => 'プログラマーの日も開発中';

  @override
  String get activityHalloween => 'ハッピーハロウィン';

  @override
  String get activityHalloweenTreat => 'トリック・オア・トリート';

  @override
  String get activityHalloweenCode => 'コードも時々こわいよね';

  @override
  String get activityChristmasEve => '素敵なクリスマスイブを';

  @override
  String get activityChristmasEveThinking => 'イブの夜も出荷作業中';

  @override
  String get activityChristmasEveGift => '今夜コードを書くとプレゼントが？';

  @override
  String get activityChristmas => 'メリークリスマス';

  @override
  String get activityChristmasCompany => 'クリスマスも一緒にいるよ';

  @override
  String get activityChristmasEgg => 'クリスマス限定イースターエッグ';

  @override
  String get activityChristmasReindeer => 'トナカイがコードを届けに来たよ';

  @override
  String get activityYearEndEve => '大晦日だね';

  @override
  String get activityYearEndLast => '今年最後のひと踏ん張り';

  @override
  String get activityYearEndReady => '年越しの準備OK';

  @override
  String get activityYearEndSeeYou => 'また来年！';

  @override
  String get activityZodiacRat => '子';

  @override
  String get activityZodiacOx => '丑';

  @override
  String get activityZodiacTiger => '寅';

  @override
  String get activityZodiacRabbit => '卯';

  @override
  String get activityZodiacDragon => '辰';

  @override
  String get activityZodiacSnake => '巳';

  @override
  String get activityZodiacHorse => '午';

  @override
  String get activityZodiacGoat => '未';

  @override
  String get activityZodiacMonkey => '申';

  @override
  String get activityZodiacRooster => '酉';

  @override
  String get activityZodiacDog => '戌';

  @override
  String get activityZodiacPig => '亥';

  @override
  String get activityLunarCheers => '春節おめでとう！';

  @override
  String get activityLunarCode => '春節もコーディング中';

  @override
  String get activityLunarEnvelope => 'お年玉ちょうだい';

  @override
  String get activityLunarSpring => '謹賀新春';

  @override
  String get activityLunarGreeting => '良いお年を';

  @override
  String get activityLunarCodeGreeting => 'コードからも新年のご挨拶';

  @override
  String get activityRareSsr => 'SSR！レア演出ゲット';

  @override
  String get activityRareUr => 'URドロップ';

  @override
  String get activityRareLegend => '金色レジェンド！';

  @override
  String get activityRareOrange => '金枠出た！';

  @override
  String get activityRareEgg => '隠し演出に遭遇';

  @override
  String get activityRareChosen => '選ばれし瞬間';

  @override
  String get activityRareHidden => 'シークレット発見';

  @override
  String get activityRareChat => '隠しセリフ解放';

  @override
  String get activityRareMax => 'レア度MAX';

  @override
  String get activityRareLucky => '神引き降臨';

  @override
  String get activityRareCritical => 'クリティカルヒット';

  @override
  String get activityRareNextLevel => '次元が違う発想';

  @override
  String get activityFailCrash => 'あちゃー、脱線した';

  @override
  String get activityFailOops => 'おっと';

  @override
  String get activityFailRun => '通らなかった';

  @override
  String get activityFailTrip => 'ちょっと転んじゃった';

  @override
  String get activityFailWrong => 'あれ、おかしいな';

  @override
  String get activityFailHiccup => 'ちょっとしたハプニング';

  @override
  String get activityFailBroken => 'うまく動かないみたい';

  @override
  String get activityFailLocal => '手元では動いたのに';

  @override
  String get activityFailYesterday => '昨日までは動いてたのに';

  @override
  String get activityFailTough => 'これはキツい';

  @override
  String get activityFailCrack => 'ぐぬぬ…';

  @override
  String get activityFailPressure => '血圧が上がってきた';

  @override
  String get activityFailCareless => 'ちょっと油断した';

  @override
  String get activityFailSlip => '手が滑った';

  @override
  String get activityFailTryAgain => '別アプローチでやり直そう';

  @override
  String get activityFailChance => 'もう1回チャンスを';

  @override
  String get activityTestGreen => 'テスト全通過';

  @override
  String get activityTestAllGreen => 'オールグリーン、気持ちいい';

  @override
  String get activityTestFirstTry => '一発クリア！';

  @override
  String get activityTestNoErrors => 'エラーなし';

  @override
  String get activityTestPassed => '通った通った！';

  @override
  String get activityTestSolid => 'ばっちり安定';

  @override
  String get activityTestRed => '赤だ、どこで落ちたかな';

  @override
  String get activityTestInvestigate => 'テスト失敗、原因調査中';

  @override
  String get activityTestStubborn => '頑固なテストが1件';

  @override
  String get activityTestFix => '赤信号、もうちょい修正';

  @override
  String get activityGitCommitSave => 'コミット完了、セーブしたよ';

  @override
  String get activityGitSaved => 'セーブ完了';

  @override
  String get activityGitCommitRelief => 'コミットして一安心';

  @override
  String get activityGitPushed => 'プッシュしたよ';

  @override
  String get activityGitPushDone => 'push完了、出発進行';

  @override
  String get activityGitCodeOut => 'コードが旅立ったよ';

  @override
  String get activityInstallDone => '依存関係インストール完了';

  @override
  String get activityInstallInternet => 'ネット半分くらい落とした気分';

  @override
  String get activityInstallPackages => 'パッケージ勢ぞろい';

  @override
  String get activityMilestoneFive => 'ツールx5、ノってきた';

  @override
  String get activityMilestoneTen => 'ツール10コンボ';

  @override
  String get activityMilestoneTwenty => 'ツールx20、止まらない';

  @override
  String get activityMilestoneFifty => 'ツールx50、働き者すぎる';

  @override
  String get activityRetryWait => 'ちょっと待って、再試行中';

  @override
  String get activityRetryBackoff => '弾かれたので少し待機中';

  @override
  String get activityRetryKnock => 'もう一回ノックしてみる';

  @override
  String get activityRateLimited => 'レート制限中、ひと息ついて再試行';

  @override
  String get activityRate429 => '429が出た、少し休んで再挑戦';

  @override
  String get activityRateQueue => 'ちょっと混み合ってるみたい';

  @override
  String get activityCompactContext => 'コンテキストを片付け中…';

  @override
  String get activityCompactBag => 'リュックを整理中…';

  @override
  String get activityCompactSpace => '空きスペース作り中';

  @override
  String get activityCompactMemory => 'メモリをダイエット中';

  @override
  String get activityCompactChats => '昔の会話を荷造り中';

  @override
  String get activityReminderWater => '30分経ったよ、水分補給する？';

  @override
  String get activityReminderTenMinutes => '10分経過、大掛かりな作業だね';

  @override
  String get activityDiffTitle => 'このターンの変更';

  @override
  String get activityDiffCopied => 'パッチをコピーしました';

  @override
  String get activityDiffNoWrap => '折り返さない';

  @override
  String get activityDiffWrap => '自動折り返し';

  @override
  String get activityDiffCopy => 'パッチをコピー';

  @override
  String get activityDiffEmpty => '空ファイルのため表示する変更はありません';

  @override
  String get activityDiffNewFile => '新規ファイル';

  @override
  String get activityDiffUnknownLines => '行番号不明';

  @override
  String get activityDiffCopyPath => 'パスをコピー';

  @override
  String get activityThinking => '思考';

  @override
  String get activityReplyInterrupted => '返信（中断済み）';

  @override
  String get activityWaitingApproval => '承認待ち';

  @override
  String get activityWaitingAnswer => '回答待ち';

  @override
  String get activityWriting => '返信を作成中';

  @override
  String get activityThinkingNow => '思考中';

  @override
  String get activityRetrying => '再試行中';

  @override
  String get activityCompacting => 'コンテキスト圧縮中';

  @override
  String get activityVerbRun => '実行';

  @override
  String get activityVerbWrite => '作成';

  @override
  String get activityVerbEdit => '編集';

  @override
  String get activityVerbImage => '画像確認';

  @override
  String get activityVerbRead => '読取';

  @override
  String get activityVerbFind => '探索';

  @override
  String get activityVerbSearch => '検索';

  @override
  String get activityVerbWebSearch => 'ウェブ検索';

  @override
  String get activityVerbWebView => 'ウェブ閲覧';

  @override
  String get activityVerbSubagent => 'サブエージェント呼出';

  @override
  String get activityVerbTodo => 'ToDo更新';

  @override
  String get activitySecretHide => 'キーを隠す';

  @override
  String get activitySecretShow => 'キーを表示';

  @override
  String get activitySlashNoMatch => '一致するコマンドがないため通常のメッセージとして送信します';

  @override
  String get activitySlashCommands => 'コマンド';

  @override
  String get activitySlashEnterArgs => '引数を入力して送信';

  @override
  String get activitySlashRunIntent => 'コマンド · 実行';

  @override
  String get activitySlashInsertIntent => 'コマンド · 挿入';

  @override
  String get activitySlashSkillsAfterCreate => 'チャット開始後にスキルを表示します。/スキル名 と直接入力もできます';

  @override
  String get activitySlashSkillIntent => 'スキル · 挿入';

  @override
  String get activityStepTitle => 'ステップ詳細';

  @override
  String get activityStepMissing => 'このステップは読み込み済み履歴にありません';

  @override
  String get activityStepQuestion => '質問';

  @override
  String get activityStepSuccess => '成功';

  @override
  String get activityStepIncomplete => '結果不完全';

  @override
  String get activityTools => 'ツール';

  @override
  String get activityStepDispatched => '送信';

  @override
  String get activityStepExecution => '実行';

  @override
  String get activityStepLocation => '場所';

  @override
  String get activityStepArguments => '引数';

  @override
  String get activityStepChanges => '変更';

  @override
  String get activityStepFullScreen => '全画面表示';

  @override
  String get activityStepReadContent => '読み取った内容';

  @override
  String get activityStepWrittenContent => '書き込んだ内容';

  @override
  String get activityStepError => 'エラー';

  @override
  String get activityOutput => '出力';

  @override
  String get activityStepResult => '結果';

  @override
  String get activityStepNoOutput => '出力なし';

  @override
  String get activityStepStart => '開始';

  @override
  String get activityDuration => '所要時間';

  @override
  String get activityFirstToken => '初回トークン';

  @override
  String get activityStepGeneration => '生成';

  @override
  String get activityStepSpeed => '速度';

  @override
  String get activityModel => 'モデル';

  @override
  String get activityStepTiming => '時間計測';

  @override
  String get activityUsage => '使用量';

  @override
  String get activityInput => '入力';

  @override
  String get activityStepCacheHit => '  キャッシュヒット';

  @override
  String get activityStepCacheMiss => '  キャッシュミス';

  @override
  String get activityStepCacheWrite => '  キャッシュ書込';

  @override
  String get activityStepReasoning => '  推論';

  @override
  String get activityStepAnswer => '  回答';

  @override
  String get activityStepThinking => '思考プロセス';

  @override
  String get activityStepExplanation => '説明';

  @override
  String get activityStepToolCalls => 'このステップで呼んだツール';

  @override
  String get activityStepProcessing => 'モデルが処理中';

  @override
  String get activityApprovalAllowed => '許可済み';

  @override
  String get activityToolRead => '読み取り';

  @override
  String get activityToolWrite => '書き込み';

  @override
  String get activityToolCall => 'ツール呼び出し';

  @override
  String get activityTraceTitle => 'このターンの軌跡';

  @override
  String get activityTraceNotLoaded => 'このターンの履歴はまだ読み込まれていません';

  @override
  String get activityTraceOutputLimit => '出力上限に到達';

  @override
  String get activityTraceEngineRestarted => 'このターンは中断されました';

  @override
  String get activityTraceBlocked => 'ブロック済み';

  @override
  String get activityTraceHeading => 'このターンの軌跡  ';

  @override
  String get activityTraceWaiting => '待機中';

  @override
  String get activityTraceNoSteps => 'このターンに計測対象ステップはありません';

  @override
  String get activityUsageInputIncludesCache => '入力にはキャッシュヒットを含みます';

  @override
  String get activityCacheHit => 'キャッシュヒット';

  @override
  String get activitySummaryTodo => 'ToDoを更新しました';

  @override
  String get activityUsageBalance => 'DeepSeek残高';

  @override
  String get activityUsageContext => 'コンテキスト';

  @override
  String get activityUsageChat => 'このチャット';

  @override
  String get activityUsageAfterMessage => 'メッセージを送信すると表示されます';

  @override
  String get activityUsageWaiting => 'コンテキスト使用量データを待機中';

  @override
  String get activityUsageProjected => '次回リクエスト予測';

  @override
  String get activityUsageLastRequest => '前回のリクエスト';

  @override
  String get activityUsageBreakdownEstimate => '項目ごとに個別推計しているため、合計とわずかにずれる場合があります';

  @override
  String get activityUsageCumulativeInput => '累計入力';

  @override
  String get activityUsageContextFull => 'コンテキストがもうすぐいっぱいです。引き続き送信するか、新しいチャットを開始できます。';

  @override
  String get activitySpanZero => '0秒';

  @override
  String get activitySpanTiny => '<0.1秒';

  @override
  String activityUsageSystemTokens(String tokens) {
    return 'システム $tokens';
  }

  @override
  String activityUsageToolTokens(String tokens) {
    return 'ツール $tokens';
  }

  @override
  String activityUsageMessageTokens(String tokens) {
    return 'メッセージ $tokens';
  }

  @override
  String activityUsageTurns(int count) {
    return '全$countターン';
  }

  @override
  String activityUsageCacheWriteTokens(String tokens) {
    return 'キャッシュ書込 $tokens';
  }

  @override
  String activitySummaryCommands(int count) {
    return 'コマンドを$count回実行';
  }

  @override
  String activitySummaryEditedFiles(int count) {
    return '$countファイルを編集';
  }

  @override
  String activitySummaryReadFiles(int count) {
    return '$countファイルを読み取り';
  }

  @override
  String activitySummarySearches(int count) {
    return '$count回検索';
  }

  @override
  String activitySummaryWeb(int count) {
    return 'ウェブを$count回利用';
  }

  @override
  String activitySummarySubagents(int count) {
    return 'サブエージェントを$count回呼び出し';
  }

  @override
  String activitySummaryOther(int count) {
    return 'その他ツールを$count回使用';
  }

  @override
  String activitySummaryTotal(int count) {
    return 'ツールを$count個使用';
  }

  @override
  String activityDiffBlockMarker(int index, int total) {
    return '@@ 変更箇所 $index/$total @@';
  }

  @override
  String activityDiffEditMarker(int index, int total) {
    return '$index回目の編集（全$total回）';
  }

  @override
  String activityTraceSpanSemantics(String title, String detail, String duration) {
    return '$title $detail、所要 $duration';
  }

  @override
  String activityTraceGroupSemantics(String label, String duration) {
    return '$label、所要 $duration';
  }

  @override
  String activityTraceEstimatedCost(String cost) {
    return '$cost（公式単価からの概算）';
  }

  @override
  String activityTraceReasoningTokens(String tokens) {
    return 'うち推論 $tokens';
  }

  @override
  String activityStepPosition(int turn, Object step) {
    return '第$turnターン · 第$stepステップ';
  }

  @override
  String activityStepTokenSpeed(String speed) {
    return '$speed トークン/秒';
  }

  @override
  String activityStepRetryCount(int count) {
    return '$count回';
  }

  @override
  String activityStepTruncated(String text, int count) {
    return '$text\n…（先頭${count}k文字のみ表示。コピーで全文確認）';
  }

  @override
  String activityStepLiveElapsed(String elapsed, String suffix) {
    return '$elapsed · 進行中$suffix';
  }

  @override
  String activityStepCopySection(String title) {
    return '$titleをコピー';
  }

  @override
  String activityStepCopiedSection(String title) {
    return '$titleをコピーしました';
  }

  @override
  String activitySlashDescriptionArgs(String description) {
    return '$description · 引数を入力して送信';
  }

  @override
  String activitySpanSecondsText(String seconds) {
    return '$seconds秒';
  }

  @override
  String activitySpanSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String activitySpanMinutesSeconds(int minutes, String seconds) {
    return '$minutes分$seconds秒';
  }

  @override
  String activitySpanHoursMinutes(int hours, String minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String activityCostUnderCent(String symbol) {
    return '${symbol}0.01未満';
  }

  @override
  String activityCostApprox(String symbol, String amount) {
    return '約$symbol$amount';
  }

  @override
  String activitySpanRetries(int count) {
    return '$count回再試行';
  }

  @override
  String activitySpanToolCalls(int count) {
    return '$count個のツール呼び出しを決定';
  }

  @override
  String activityRunningItems(int count) {
    return 'ほか$count件';
  }

  @override
  String activityRetryAttempt(int count) {
    return '$count回目';
  }

  @override
  String activityDiffFileCount(int count) {
    return '$countファイル';
  }

  @override
  String activityDiffFileSemantics(String path, int added, int removed) {
    return '$path、$added行追加、$removed行削除';
  }

  @override
  String activityDiffEditNumber(int edit) {
    return '$edit回目の編集';
  }

  @override
  String activityDiffHunkNumber(int index) {
    return '$index箇所目';
  }

  @override
  String activityDiffFromLine(int line) {
    return '$line行目から';
  }

  @override
  String activityDiffEditCount(int count) {
    return '$count回編集';
  }

  @override
  String activityLunarZodiac(String animal) {
    return '$animal年大吉';
  }

  @override
  String activityReminderHours(int hours) {
    return '$hours時間ぶっ通しだよ、ちょっと休む？';
  }

  @override
  String get activityStepModelRequest => 'モデルリクエスト1回';

  @override
  String activityStepModelRequestDetail(String detail) {
    return 'モデルリクエスト1回 · $detail';
  }

  @override
  String activityUsageEstimatedCost(String symbol, String amount) {
    return '約$symbol$amount';
  }

  @override
  String activitySlashCommandSemantics(String label, String name) {
    return '$label、/$name';
  }

  @override
  String get activityQuotaTitle => 'サブスクリプション枠';

  @override
  String get activityQuotaRefresh => '枠を更新';

  @override
  String get activityQuotaPermissionDenied => '現在のサブスクリプションでは枠を照会できません';

  @override
  String get activityQuotaAuthError => 'ログイン期限切れか権限がありません。サブスクリプションに再ログインしてください';

  @override
  String get activityQuotaNetworkError => 'ネットワーク接続に失敗しました。しばらくしてから再試行してください';

  @override
  String get activityQuotaRateLimited => '照会が多すぎます。しばらくしてから再試行してください';

  @override
  String get activityQuotaLoading => 'サブスクリプション枠を照会中…';

  @override
  String get activityQuotaUnavailable => '現在枠を取得できません。しばらくしてから再試行してください';

  @override
  String get activityQuotaUnsupported => 'このホストは枠の照会に対応していません';

  @override
  String get activityQuotaSignedOut => 'サブスクリプション未ログイン';

  @override
  String get activityQuotaPrimary => 'メイン枠';

  @override
  String get activityQuotaSecondary => 'サブ枠';

  @override
  String get activityQuotaFiveHour => '5時間';

  @override
  String get activityQuotaSevenDay => '7日間';

  @override
  String get activityQuotaSevenDaySonnet => '7日間 · Sonnet';

  @override
  String get activityQuotaSevenDayOpus => '7日間 · Opus';

  @override
  String activityQuotaUsed(String value) {
    return '$value 使用済み';
  }

  @override
  String activityQuotaReset(String time) {
    return 'リセット：$time';
  }

  @override
  String get activityToolListSeparator => '、';

  @override
  String get activityTipTapTrace => 'ピルをタップするとこのターンの軌跡が見られます';

  @override
  String get activityTipHoldSpeed => 'ピルを長押しするとリアルタイム生成速度が見られます';

  @override
  String get activityTipSteer => 'AIの作業中にそのまま送ると割り込み指示できます';

  @override
  String get activityTipSendModes => '送信ボタン長押しでキュー追加や中断を選べます';

  @override
  String get activityTipSlash => '/ を入力するとショートカットコマンド一覧が出ます';

  @override
  String get activityTipMention => '@ を入力するとファイルや過去チャットを引用できます';

  @override
  String get activityTipCompact => '/compact を送るとコンテキストを圧縮できます';

  @override
  String get activityTipPlan => '/plan で先に計画を立てるプランモードを切替';

  @override
  String get activityTipGoal => '/goal で長時間タスクに明確なゴールを設定できます';

  @override
  String get activityTipExport => '/export でチャット全体をZIP出力できます';

  @override
  String get activityTipSwipePanel => 'チャット画面を左スワイプで情報・クイックパネル表示';

  @override
  String get activityTipHoldSettings => '設定の歯車を長押しすると設定検索が開きます';

  @override
  String get activityTipFork => '返信を長押しするとフォークや再生成ができます';

  @override
  String get activityTipEditResend => '送信済みメッセージを長押しで編集して再送できます';

  @override
  String get activityTipVoiceCall => '「+」から割り込み可能な音声通話を始められます';

  @override
  String get activityTipReadAloud => '返信下の読み上げボタンで聴きながら作業できます';

  @override
  String get activityTipShareReplay => '共有チャットリンクからリプレイや続きの会話ができます';

  @override
  String get activityTipArchiveRestore => 'アーカイブ済みチャットは検索から見つけられます';

  @override
  String get activityTipWebMode => 'いつでもフル機能のDSH Webモードに切り替えられます';

  @override
  String get activityTipRemoteHosts => 'PCのDSH RemoteやSSHホストに接続できます';

  @override
  String get activityTipAllFeatures => '設定で「すべての機能」を検索';

  @override
  String get activityTipPetDrag => 'ペットは左右にドラッグ、長押しで交代できます';

  @override
  String get activityTipCompanionPat => 'コンパニオンルームで頭をなでて交流（トークン消費なし）';

  @override
  String get activityTipTavern => 'タバーンにキャラカードを入れてAPIキーで会話できます';

  @override
  String get activityTipWorkshop => 'ワークショップで新しいテーマやペットを入手できます';

  @override
  String get activityTipSchedules => '自動化タスクでAIに決まった時刻に作業させられます';

  @override
  String get activityTipAndroidFloatPet => 'ペットのオーバーレイ表示で他アプリ使用中も通知';

  @override
  String get activityTipAndroidSnapAsk => 'フローティングペットを長押しでスクショ質問';

  @override
  String get activityTipAndroidPetJump => 'フローティングペットをダブルタップで対応待ちへ移動';

  @override
  String get activityTipAndroidPhoneControl => 'スマホ操作をオンにするとAIが画面を操作してくれます';

  @override
  String get activityTipIosLiveActivity => 'ライブアクティビティでDynamic Islandに進捗表示';

  @override
  String get activityTipIosPetPip => 'ペットPiPでバックグラウンド中も状態を確認できます';

  @override
  String get activityTipIosLinux => 'ローカルエンジンにAlpine Linux環境を追加できます';

  @override
  String get activityTipIosPhoneControl => 'スマホ操作は端末内の開発者接続に対応しています';

  @override
  String get activityTipOhosSystemActions => 'システム操作をオンにするとアプリ起動や予定登録が可能';

  @override
  String get activityTipOhosLinux => '設定からLinux環境をオンにしてCLIを実行できます';

  @override
  String get activityTipOhosWidget => 'コンパニオンルームカードをホーム画面に追加できます';

  @override
  String get activityChannelQuotaUnsupported => 'このチャンネルは残高照会に対応していません。';

  @override
  String get activityTokenPricing => '推定単価を設定';

  @override
  String get activityTokenPricingHint => '見積もり用の100万トークン単価です。この端末にのみ保存されます。実際の料金は請求書をご確認ください。';

  @override
  String get activityTokenPriceMiss => 'キャッシュ未使用の入力';

  @override
  String get activityTokenPriceInvalid => '0 以上の数値を入力してください';

  @override
  String get activityCacheCompare => 'キャッシュ使用量を比較';

  @override
  String get activityCacheCompareHint => 'この回とそれ以前の同じモデルのリクエスト、最大5件';

  @override
  String get activityCacheUnreported => '報告なし';

  @override
  String get activityStepFirstText => '本文の先頭';

  @override
  String get activityStepChunks => '出力チャンク';

  @override
  String activityStepChunkSpan(int count, String elapsed) {
    return '$count 件 · $elapsed';
  }

  @override
  String get activityCumulativeCost => '累計';

  @override
  String get activityLoadedCost => '読み込み済み合計';

  @override
  String get agentApiKeyUseAccount => 'アカウントでログイン';

  @override
  String get agentApiKeyAccountSignedIn => 'ログイン済み';

  @override
  String get agentApiKeyAccountBrowser => 'ブラウザで ChatGPT アカウントにログイン';

  @override
  String get agentApiKeyUse => 'APIキーを使用';

  @override
  String get agentApiKeyClaudeHint => 'Anthropic 公式、または DeepSeek・Kimi・Zhipu などの互換サービス';

  @override
  String get agentApiKeyCodexHint => 'OpenAI 公式、または Responses API 互換サービス';

  @override
  String get agentApiKeyUseGemini => 'Gemini APIキーを使用';

  @override
  String get agentApiKeyGeminiHint => 'Google AI Studio で作成したキー';

  @override
  String get agentApiKeyGeminiHelper => 'Google AI Studio で作成。ホストにのみ保存されます';

  @override
  String get agentApiKeyNewChatsOnly => '新しいチャットから有効。開いているものは変わりません';

  @override
  String agentApiKeySwitched(String name) {
    return '今後新しく開くチャットでは $name のAPIキーを使用します';
  }

  @override
  String agentApiKeySwitchFailed(String reason) {
    return '切り替えできませんでした：$reason';
  }

  @override
  String agentApiKeyRemoveTitle(String name) {
    return '$name のAPIキーを削除しますか？';
  }

  @override
  String get agentApiKeyRemoveBody => 'ホストに保存されたキーも削除されます。';

  @override
  String get agentApiKeyProvider => 'プロバイダー';

  @override
  String get agentApiKeyOfficial => '公式';

  @override
  String get agentApiKeyCustom => 'カスタム';

  @override
  String get agentApiKeyCustomClaudeHint => 'Anthropic API 互換のエンドポイント URL';

  @override
  String get agentApiKeyCustomCodexHint => 'OpenAI Responses API 互換のエンドポイント URL';

  @override
  String get agentApiKeyUrlInvalid => 'https:// で始め、キーやパラメータは含めないでください';

  @override
  String get agentApiKeyMissing => 'APIキーを入力してください';

  @override
  String get agentApiKeyInvalid => 'キーにスペースや非ASCII文字は含められません';

  @override
  String get agentApiKeyStaysOnHost => 'ホストにのみ保存され、保存後は再表示されません';

  @override
  String agentApiKeyReplaces(String tail) {
    return '保存済みのキー（$tail）を置き換えます';
  }

  @override
  String get agentApiKeyModel => 'モデル（任意）';

  @override
  String get agentApiKeyModelHint => '空欄の場合はサービスのデフォルトモデルを使用';

  @override
  String get agentApiKeySaving => '保存中…';

  @override
  String agentApiKeySaveFailed(String reason) {
    return '保存できませんでした：$reason';
  }

  @override
  String get agentBackendGroup => 'エージェントエンジン';

  @override
  String get agentBackendDsh => 'DSH';

  @override
  String get agentBackendDshSubtitle => 'DSH Go 内蔵';

  @override
  String get agentBackendDetecting => 'このホスト上のエージェントを検出中…';

  @override
  String get agentBackendReady => '利用可能';

  @override
  String get agentBackendNeedsLogin => 'ログインが必要';

  @override
  String get agentBackendNotInstalled => '未インストール';

  @override
  String get agentBackendInstalling => 'インストール中…';

  @override
  String agentBackendInstallFailed(String detail) {
    return 'インストール失敗：$detail';
  }

  @override
  String agentBackendInstalled(String name) {
    return '$name の準備が完了しました';
  }

  @override
  String get agentBackendStale => 'バージョンが古い';

  @override
  String get agentBackendAcp => 'ACP';

  @override
  String agentBackendHowToInstall(String name) {
    return 'このホストに $name をインストール';
  }

  @override
  String agentBackendLoginHint(String name) {
    return '$name は未ログインです。ホストで一度ログインするか、チャット開始後の案内に従ってください';
  }

  @override
  String get agentBackendBusy => '前のメッセージを処理中です。完了してから送信してください';

  @override
  String get agentBackendOffline => 'ホストとの接続が切れました。再接続中…';

  @override
  String agentBackendStarting(String name) {
    return '$name を起動中…';
  }

  @override
  String get agentBackendRunning => '実行中';

  @override
  String agentBackendPlaceholder(String name) {
    return '$name にメッセージを送る…';
  }

  @override
  String agentBackendEmptyHint(String name) {
    return 'チャットはホスト上で $name が実行するため、画面を離れても作業を続けます。';
  }

  @override
  String get agentBackendHistory => '過去のセッション';

  @override
  String agentBackendHistoryTitle(String name) {
    return '$name の過去のセッション';
  }

  @override
  String get agentBackendHistoryEmpty => '再開できるセッションはまだありません';

  @override
  String get agentBackendHistoryFailed => '過去のセッションを読み込めませんでした';

  @override
  String get agentBackendDetectFailed => '検出に失敗しました（タップで再試行）';

  @override
  String get agentBackendMore => 'その他のエージェント';

  @override
  String get agentBackendUseAnyway => 'このまま使用';

  @override
  String get agentOpenTooMany => 'ホストで同時実行中のエージェントセッションが上限に達しています。いずれか1つを終了してください';

  @override
  String agentOpenNotInstalled(String name) {
    return 'ホストに $name がインストールされていません。インストールしてからお試しください';
  }

  @override
  String agentOpenSignIn(String name) {
    return '$name は未ログインです。ログインしてからお試しください';
  }

  @override
  String get agentOpenTimeout => 'ホストからの応答がありません。しばらくしてからお試しください';

  @override
  String get agentSubmitUnsure => '届いたか確認できません。チャットを確認してから再送してください';

  @override
  String get agentProvidersNone => 'モデルサービスはまだ接続されていません';

  @override
  String agentProvidersReadyCount(int count) {
    return '$count件のサービスを接続済み';
  }

  @override
  String get agentProvidersConnected => '接続済み';

  @override
  String get agentProvidersAccounts => 'アカウントでログイン';

  @override
  String get agentProvidersPlan => '契約済みのプランを使用するため、別途従量課金は発生しません';

  @override
  String get agentProvidersKeys => 'APIキーを使用';

  @override
  String agentProvidersAll(int count) {
    return 'すべてのプロバイダー（$count）';
  }

  @override
  String get agentProvidersCustom => 'カスタムエンドポイント';

  @override
  String get agentProvidersCustomHint => 'OpenAI または Anthropic 互換のサービス';

  @override
  String get agentProvidersNote => 'ログイン情報とキーはホストに保存され、新しいチャットから適用されます';

  @override
  String get agentProvidersViaAccount => 'アカウント';

  @override
  String get agentProvidersViaHost => 'ホスト側で設定済み';

  @override
  String agentProvidersFromHost(String source) {
    return 'ホストの $source から取得';
  }

  @override
  String agentProvidersDisconnectTitle(String name) {
    return '$name の接続を解除しますか？';
  }

  @override
  String get agentProvidersDisconnectBody => 'ホストに保存されているログイン情報またはキーが削除されます。';

  @override
  String agentProvidersUnavailable(String name) {
    return '$name のログイン情報を読み込めません。先にエージェント画面でインストールまたは更新してください';
  }

  @override
  String agentProviderLoginTitle(String name) {
    return '$name に接続';
  }

  @override
  String get agentProviderStarting => '準備中…';

  @override
  String get agentProviderWorking => '処理中…';

  @override
  String get agentProviderOpen => 'ログインページを開く';

  @override
  String get agentProviderDeviceHint => 'ログインページを開き、このコードを入力してください';

  @override
  String get agentProviderBrowserHint => 'ブラウザでログインを完了してからここへ戻ってください';

  @override
  String get agentProviderPasteHint => 'ログイン後、ブラウザの URL か表示されたコードを貼り付けてください';

  @override
  String agentProviderDone(String name) {
    return '$name に接続しました';
  }

  @override
  String get agentProviderFailed => '接続できませんでした';

  @override
  String get agentEndpointsTitle => 'カスタムエンドポイント';

  @override
  String get agentEndpointsSaved => '登録済みエンドポイント';

  @override
  String get agentEndpointsAdd => 'エンドポイントを追加';

  @override
  String get agentEndpointsEdit => 'エンドポイントを編集';

  @override
  String get agentEndpointsHint => 'アドレス、キー、モデル名を入力。OpenAI / Anthropic 互換';

  @override
  String get agentEndpointsNote => '保存すると、新しいチャットのモデル一覧に表示されます';

  @override
  String get agentEndpointName => '名称';

  @override
  String get agentEndpointProtocol => 'API 種別';

  @override
  String get agentEndpointModels => 'モデル';

  @override
  String get agentEndpointModelsHint => 'プロバイダーのドキュメントにあるモデル名（複数はカンマ区切り）';

  @override
  String get agentEndpointModelsMissing => 'モデル名を1つ以上入力してください';

  @override
  String get modelChannelsTitle => 'モデルチャンネル';

  @override
  String get modelChannelsSubtitle => 'キーを一度入力すれば、対応するエージェント間で共有できます';

  @override
  String modelChannelsOf(String name) {
    return '$name のモデルチャンネル';
  }

  @override
  String get modelChannelsManyHint => '複数のチャンネルを同時に有効化でき、チャット内でモデルを選べます';

  @override
  String get modelChannelsKeys => 'API チャンネル';

  @override
  String get modelChannelsAdd => 'チャンネルを追加';

  @override
  String get modelChannelsAddHint => 'プロバイダーのキー、または独自のエンドポイントとキーを入力';

  @override
  String get modelChannelsUnused => '利用中のエージェントはまだありません';

  @override
  String get modelChannelsAccounts => '各エージェントの接続先';

  @override
  String get modelChannelsDshHint => 'DSH 自身のチャンネルとサブスクリプション';

  @override
  String modelChannelsRunsOn(String name) {
    return '$name チャンネルを使用';
  }

  @override
  String modelChannelsCount(int count) {
    return '$count件のチャンネル';
  }

  @override
  String get modelChannelsLoadFailed => 'モデルチャンネルを読み込めませんでした';

  @override
  String get modelChannelsUnsupported => 'このホストはモデルチャンネルにまだ対応していません。先にホストを更新してください';

  @override
  String get modelChannelGeminiUrlHint => '空欄の場合は Google 公式アドレスを使用';

  @override
  String modelChannelKeyKeep(String tail) {
    return '空欄なら現在のキー（$tail）を維持。変更すると使用中の Agent にも反映';
  }

  @override
  String get modelChannelNoUsers => '現在の入力内容では、このチャンネルを利用できるエージェントがありません';

  @override
  String get modelChannelSwitches => 'オンにすると、新しいチャットはこのチャンネルを使用します';

  @override
  String get modelChannelDshNote => 'DSH はキーを独自に保管します。有効にするには上でもう一度入力してください';

  @override
  String get modelChannelDshNeedsKey => 'DSH で使うには、このキーをもう一度入力してください';

  @override
  String modelChannelGiveFailed(String names) {
    return 'チャンネルは保存されましたが、$names への反映に失敗しました';
  }

  @override
  String get modelChannelModelsChoose => '選択';

  @override
  String modelChannelModelsUse(int count) {
    return 'この $count個を使用';
  }

  @override
  String get modelChannelModelsDefaultHint => '強調表示されているものがデフォルトモデルです。別のモデルをタップして変更できます';

  @override
  String modelChannelModelsManual(String reason) {
    return 'モデルを取得できません（$reason）。カンマ区切りで入力してください';
  }

  @override
  String get modelChannelRemove => 'チャンネルを削除';

  @override
  String get modelChannelRemoveBody => '使用中の Agent はアカウントログインに戻ります。';

  @override
  String get agentSettingsChannels => 'モデルチャンネル';

  @override
  String get agentOpenGone => 'このセッションはホスト上にもう存在しません。新しいチャットを始めてください';

  @override
  String get agentSessionEnded => 'このセッションはホスト上で停止しています。次のメッセージを送信すると再開します';

  @override
  String get agentOpeningSession => 'セッションを開いています';

  @override
  String get agentAsleep => '休止中';

  @override
  String get agentWake => 'セッションを再開';

  @override
  String get agentWaking => '起動中';

  @override
  String agentLoginTitle(String name) {
    return '$name にログイン';
  }

  @override
  String get agentLoginChecking => 'ログイン状態を確認中…';

  @override
  String agentLoginSignedIn(String name) {
    return '$name はこのホストでログイン済みです';
  }

  @override
  String get agentLoginStarting => 'ログインコードを取得中…';

  @override
  String get agentLoginEnterCode => 'ブラウザでログインし、このコードを入力してください';

  @override
  String get agentLoginTapToCopy => 'タップしてコピー';

  @override
  String get agentLoginOpenPage => 'ログインページを開く';

  @override
  String agentLoginOnHost(String name) {
    return '$name はホスト側でのログインが必要です。ホストのターミナルでこのコマンドを実行してください。';
  }

  @override
  String get agentLoginBusy => '別のログイン処理がまだ完了していません';

  @override
  String get agentLoginExpired => 'ログインコードの有効期限が切れました。もう一度お試しください';

  @override
  String get agentLoginFailed => 'ログインできませんでした';

  @override
  String get agentBackendChecking => '確認中…';

  @override
  String get agentBackendBroken => '検出エラー';

  @override
  String get agentBackendNeedsComponent => 'CLI 検出済 · コンポーネント未導入';

  @override
  String get agentScanRescan => '再スキャン';

  @override
  String get agentScanRescanning => 'スキャン中…';

  @override
  String get agentScanCliGroup => 'CLI とパス';

  @override
  String get agentScanExecutablePath => '実行パス';

  @override
  String get agentScanSourceOverride => 'カスタムパス';

  @override
  String get agentScanSourceEnv => '環境変数';

  @override
  String get agentScanSourceNative => '公式インストール';

  @override
  String get agentScanOffPathTag => 'PATH 外';

  @override
  String get agentScanOffPathHint => 'ターミナルの PATH にはありませんが、DSH Go から直接使えます';

  @override
  String agentScanNeedsComponentHint(String name) {
    return 'コンポーネントをインストールすると $name を使えます';
  }

  @override
  String get agentScanInstallComponent => 'コンポーネントをインストール';

  @override
  String get agentScanBrokenFallback => 'プログラムは見つかりましたが、実行できません。再スキャンするか、下でパスを指定してください';

  @override
  String get agentScanCustomPath => 'カスタム CLI パス';

  @override
  String get agentScanAutoDetect => '自動検出';

  @override
  String get agentScanCustomPathHint => '空欄なら自動検出';

  @override
  String get agentScanBrowseFile => 'ファイルを選択';

  @override
  String get agentScanSaveAndCheck => '保存して確認';

  @override
  String get agentScanResetAuto => '自動検出に戻す';

  @override
  String get agentScanPathSaved => 'CLI パスを更新しました';

  @override
  String get agentScanPathReset => '自動検出に戻しました';

  @override
  String get agentScanManualConfig => 'エンジンパスを手動設定';

  @override
  String get agentScanManualConfigHint => '自動検出できないときにパスを指定';

  @override
  String get agentWslTitle => 'WSL 環境';

  @override
  String get agentWslScanToggle => 'WSL 内の CLI をスキャン';

  @override
  String get agentWslNoAutoWake => '実行中のディストリビューションのみスキャン。休止中は前回の結果を表示';

  @override
  String get agentWslRunning => '実行中';

  @override
  String get agentWslAsleep => '休止中 · キャッシュ';

  @override
  String get agentWslNoClis => 'Agent CLI は見つかりませんでした';

  @override
  String get agentWslNoDistros => 'スキャン可能な WSL ディストリビューションがありません';

  @override
  String get agentWslFoundIn => 'WSL で検出';

  @override
  String agentWslToggleFailed(String detail) {
    return '切り替えに失敗しました：$detail';
  }

  @override
  String get agentStartupTitle => '既定の起動エージェント';

  @override
  String get agentStartupSubtitle => '起動時に開くエンジン';

  @override
  String get agentStartupNote => 'ホストごとに保存';

  @override
  String get agentStartupLastUsed => '前回を継続';

  @override
  String get agentStartupLastUsedSubtitle => '前回使っていたエンジンを開き直す';

  @override
  String get agentStartupUnavailable => '現在は未検出です';

  @override
  String get agentOpenCwdMissing => 'ホストの作業フォルダーを開けません。復元してから再試行してください';

  @override
  String agentRemoveNpm(String name) {
    return '$name の npm コンポーネントをアンインストール';
  }

  @override
  String get agentRemoveNpmConfirm => 'DSH Go が入れたグローバル npm パッケージを削除します。他のアプリや端末でもコマンドを使えなくなります。ログイン情報と会話履歴は残ります。';

  @override
  String get channelOfficial => '公式ログイン';

  @override
  String get channelOfficialTitle => '公式ログイン（OAuth）';

  @override
  String get channelOfficialHint => 'エージェント自身のアカウントまたはサブスクリプションを使用';

  @override
  String get channelOfficialGroup => '公式ログイン';

  @override
  String get channelCustomGroup => 'カスタム・サードパーティチャンネル';

  @override
  String get channelOauthSignedIn => 'ログイン済み';

  @override
  String get channelOauthMissing => '未ログイン';

  @override
  String get channelOauthUnknown => '状態不明';

  @override
  String get channelInUse => '使用中';

  @override
  String get channelTransportGateway => 'ゲートウェイ';

  @override
  String get channelTransportGatewayLong => 'ローカルゲートウェイ（推奨）';

  @override
  String get channelTransportDirect => '直接接続';

  @override
  String get channelGatewayUrlInvalid => '認証情報やパラメータを含まない HTTPS アドレスを入力してください。ローカルとプライベート IP は HTTP も可';

  @override
  String get channelTransportGatewayHint => 'ホスト経由。プロトコル変換、即時切り替え、フェイルオーバーに対応';

  @override
  String get channelTransportDirectHint => '同じプロトコルの Agent のみ。切り替え後はチャットの再起動が必要';

  @override
  String get channelTranslated => 'プロトコル変換';

  @override
  String get channelTranslatedNote => 'ローカルゲートウェイで変換済み';

  @override
  String get channelActions => 'その他の操作';

  @override
  String get channelEdit => '編集';

  @override
  String get channelProbe => '速度テスト';

  @override
  String get channelProbeHint => '現在接続できるかと応答速度を確認します';

  @override
  String get channelProbeTitle => '接続テスト';

  @override
  String get channelProbeRun => 'テスト';

  @override
  String get channelProbeIdle => '保存前に接続できるか試してください';

  @override
  String get channelProbing => '接続中…';

  @override
  String get channelProbeOk => '接続正常';

  @override
  String get channelProbeChat => 'チャット疎通確認';

  @override
  String channelProbeModels(int count) {
    return '/models から $count個のモデルを取得';
  }

  @override
  String get channelProbeFailed => '接続できませんでした';

  @override
  String channelAddForAgent(String agent) {
    return 'プロバイダーや中継サービスのキーを入力し、$agent に別ルートを追加します';
  }

  @override
  String get channelAgentNote => 'ゲートウェイのチャンネルは次のメッセージから有効。それ以外は進行中のチャットの再起動が必要です';

  @override
  String get channelAgentSubtitle => '公式ログインまたは下のチャンネルをタップして切り替え';

  @override
  String get channelAllView => 'すべてのチャンネル';

  @override
  String get channelAccountsNote => '公式ログインは Agent 間で共有できません';

  @override
  String channelProtocolCount(int count) {
    return '$count種類のプロトコル';
  }

  @override
  String get channelGateway => 'ローカルゲートウェイ';

  @override
  String get channelGatewayOff => '停止中 · ゲートウェイ経由のチャンネルを使うエージェントが起動すると自動開始します';

  @override
  String channelGatewayRoutes(int count) {
    return '$count件のルート';
  }

  @override
  String channelGatewayTranslated(int count) {
    return 'プロトコル変換 $count件';
  }

  @override
  String channelGatewayFailovers(int count) {
    return 'フェイルオーバー $count回';
  }

  @override
  String channelGatewayRequests(int count) {
    return 'リクエスト $count回';
  }

  @override
  String get channelGatewayIdle => 'ゲートウェイ経由のエージェントはまだありません';

  @override
  String channelSwitchedHot(String name) {
    return '$name に切り替えました（次のメッセージから反映）';
  }

  @override
  String channelSwitchedNewChats(String name) {
    return '$name に切り替えました（新しいチャットから反映）';
  }

  @override
  String get channelCodexWindow => 'Codex 入力上限（トークン）';

  @override
  String get channelCodexWindowHint => 'プロバイダーが示す上限を入力。空欄なら自動取得。チャットの再起動後に有効';

  @override
  String get channelCodexWindowInvalid => '正の整数を入力してください。空欄なら自動取得します。';

  @override
  String get channelCodexWindowRaw => '下の環境変数 DSH_GO_CODEX_MODEL_WINDOWS の形式が正しくありません。JSON オブジェクトにしてください';

  @override
  String get channelCatalogRestartTitle => 'Codex のチャットを再起動しますか？';

  @override
  String channelCatalogRestartBody(String name) {
    return '「$name」に切り替えました。コンテキスト上限は再起動後に更新されます。会話履歴は残ります。';
  }

  @override
  String get channelCatalogRestartHint => 'ゲートウェイを切り替えました。コンテキスト上限の更新には Codex のチャットを再起動してください。';

  @override
  String get channelRestartTitle => '進行中のチャットを再起動しますか？';

  @override
  String channelRestartBody(String agent, String name) {
    return '実行中の $agent のチャットは再起動後に「$name」へ切り替わります。履歴は残ります。';
  }

  @override
  String get channelRestartLater => '新しいチャットのみ適用';

  @override
  String get channelRestartNow => '今すぐ再起動';

  @override
  String channelRestarted(String name) {
    return 'セッションを再起動し、$name に切り替えました';
  }

  @override
  String get channelSavedRestartHint => 'チャンネルを保存しました。実行中のセッションは再起動後に反映されます';

  @override
  String get channelSheetTitle => 'チャンネルを切り替え';

  @override
  String channelSheetTitleOf(String agent) {
    return '$agent の接続先';
  }

  @override
  String get channelManage => 'チャンネルの管理と追加';

  @override
  String get channelCurrent => '現在のチャンネル';

  @override
  String channelCurrentLabel(String label) {
    return '現在のチャンネル：$label（タップで切り替え）';
  }

  @override
  String get channelSlashLabel => 'チャンネル切替';

  @override
  String get channelSlashHint => '公式ログインとカスタムチャンネルを切り替え';

  @override
  String get channelSignInRow => 'カスタムチャンネル / APIキー';

  @override
  String get channelSignInRowHint => '中継サービスや自分のキーを使用';

  @override
  String get channelPreset => 'クイックプリセット';

  @override
  String get channelPresetHint => 'タップでアドレスとモデルを自動入力（すべて後から編集可能）';

  @override
  String get channelNote => 'メモ（任意）';

  @override
  String get channelNoteHint => '例：会社アカウント、従量課金';

  @override
  String get channelEndpoints => 'エンドポイント';

  @override
  String channelEndpointOf(String protocol) {
    return '$protocol エンドポイント';
  }

  @override
  String get channelEndpointAdd => '他のプロトコルを追加';

  @override
  String get channelEndpointAddHint => '1 つのキーで複数のプロトコルに対応';

  @override
  String get channelModelsHint => '「モデルを取得」でプロバイダーから読み込むか、下で手動追加してください';

  @override
  String get channelModelsFetch => 'モデルを取得';

  @override
  String get channelModelsEmpty => 'モデルがまだありません';

  @override
  String get channelModelTypeHint => 'モデル名を入力して Enter で追加';

  @override
  String get channelModelAdd => 'モデルを追加';

  @override
  String get channelModelsMissing => '取得または手動追加でモデルを1つ以上設定してください';

  @override
  String get channelNeedsAddressAndKey => '先にアドレスとキーを入力してください';

  @override
  String get channelAdvanced => '詳細設定';

  @override
  String get channelAdvancedHint => '接続方式、段階別モデル、フェイルオーバー';

  @override
  String get channelTransport => '接続方式';

  @override
  String get channelSlots => 'モデル階層（Claude Code）';

  @override
  String get channelSlotsHint => '各段階で使うモデル。空欄なら既定';

  @override
  String get channelSlotSubagent => 'サブエージェント';

  @override
  String get channelSlotFast => '高速';

  @override
  String get channelOauthFromFile => 'ログイン認証情報はローカル設定ファイルに保存されています';

  @override
  String get channelOauthFromEnv => 'ログイントークンは環境変数から読み込まれています';

  @override
  String get channelOauthFromKeychain => 'ログイン認証情報はシステムのキーチェーンに保存されています';

  @override
  String get channelOauthFromCli => 'ログイン状態は CLI からの報告に基づきます';

  @override
  String get channelKeyLost => 'ホスト上にこのチャンネルのキーが見つかりません。もう一度入力してください';

  @override
  String get channelKeyLostShort => 'APIキー不足';

  @override
  String get channelAuthHeader => '認証ヘッダー';

  @override
  String get channelAuthAuto => '自動';

  @override
  String get channelFallback => 'フェイルオーバー先';

  @override
  String channelFallbackHint(int count) {
    return 'このチャンネルに接続できないとき、ゲートウェイが順に切り替えます（最大 $count件）';
  }

  @override
  String get channelHeaders => 'カスタムヘッダー';

  @override
  String get channelHeadersHint => 'すべてのリクエストに付与してプロバイダーへ送信されます';

  @override
  String get channelExtraEnv => '追加の環境変数';

  @override
  String get channelExtraEnvHint => 'カスタム ACP または CLI エージェントの起動時に追加で渡されます';

  @override
  String get channelPairAdd => '追加';

  @override
  String get channelPairValue => '値';

  @override
  String get channelUsers => '利用するエージェント';

  @override
  String get channelUsersNote => '新しいチャットで使用。ゲートウェイ経由ならプロトコルを問いません';

  @override
  String get channelModelDeclared => 'サービスの申告';

  @override
  String get channelModelTools => 'ツール呼び出し対応';

  @override
  String get channelModelNoTools => 'ツール呼び出し非対応';

  @override
  String get channelModelOutputType => '出力形式';

  @override
  String get agentSendSteer => '割り込み指示中';

  @override
  String get agentQueued => 'キュー待機中';

  @override
  String agentCompactedTokens(int before, int after) {
    return '圧縮済み：$before → $after tokens';
  }

  @override
  String get agentPlansTitle => '計画';

  @override
  String get agentPlanOpen => '承認待ち';

  @override
  String get agentRelaysTitle => 'エージェント間のやり取り';

  @override
  String get agentRelayMain => 'メインエージェント';

  @override
  String get agentRelaySent => '送信済み';

  @override
  String get agentRelayDelivered => '配信済み';

  @override
  String get agentRelayHeld => '保留中';

  @override
  String get agentRelayRefused => '拒否';

  @override
  String get agentRelayExpired => '期限切れ';

  @override
  String get agentGoalPause => '一時停止';

  @override
  String get agentLaneEarlier => '以前の内容';

  @override
  String get agentMcpReconnect => '再接続';

  @override
  String get agentMcpEnable => '有効化';

  @override
  String get agentMcpDisable => '無効化';

  @override
  String agentMcpActionFailed(String reason) {
    return '実行できませんでした：$reason';
  }

  @override
  String get agentContextTools => 'ツール';

  @override
  String get agentContextDetail => '内訳を見る';

  @override
  String agentContextMore(int count) {
    return 'ほか $count件';
  }

  @override
  String get agentRunningHintQueue => '生成中 · 送信するとキューに入ります';

  @override
  String get agentRunningHintInterrupt => '生成中 · 送信すると中断します';

  @override
  String get agentRunningHintBusy => '生成中 · 送信長押しで中断';

  @override
  String get agentPlanReviewTitle => '計画の確認待ち';

  @override
  String get agentPlanReviewExpand => '計画をすべて表示';

  @override
  String get agentPlanReviewCollapse => '折りたたむ';

  @override
  String get agentPlanReviewNoteHint => '修正したい内容（任意）';

  @override
  String get agentPlanReviewSendNote => '計画を続ける';

  @override
  String get agentAuthTitle => 'ログインが必要';

  @override
  String get agentAuthOpenLink => 'ログインページを開く';

  @override
  String get agentAuthInputHint => 'ここに貼り付け';

  @override
  String get agentAuthSubmit => '送信';

  @override
  String get agentLaneTitle => 'サブエージェント';

  @override
  String get agentLaneRunning => '実行中';

  @override
  String get agentLaneDone => '完了';

  @override
  String get agentLaneFailed => '失敗';

  @override
  String get agentLaneCancelled => '停止済み';

  @override
  String get agentLaneUnknown => '開始待ち';

  @override
  String agentLaneTools(int count) {
    return 'ツール $count回';
  }

  @override
  String agentLaneTokens(int count) {
    return '$count tokens';
  }

  @override
  String get agentSlashNewHint => '新しいチャットを開始（元のチャットはホストに残ります）';

  @override
  String get agentSlashLoginHint => 'このエージェントのアカウントにログイン';

  @override
  String get agentSlashClearLabel => 'クリア';

  @override
  String get agentSlashLoginLabel => 'ログイン';

  @override
  String get agentSlashModeHint => 'このエージェントの動作モードを切り替え';

  @override
  String get agentSlashInitLabel => '初期化';

  @override
  String get agentSlashInitHint => 'プロジェクトを読み込み、エージェント向けのメモを作成';

  @override
  String get agentSlashContextLabel => 'コンテキスト';

  @override
  String get agentSlashContextHint => 'コンテキストの使用量を確認';

  @override
  String get agentHandoffTitle => '別のエージェントへ引き継ぐ';

  @override
  String get agentHandoffIntro => '引き継ぐ内容を確認してから送信します';

  @override
  String get agentHandoffNone => 'このホストに利用できる他のエージェントがまだありません。';

  @override
  String agentHandoffTo(String name) {
    return '$name へ引き継ぐ';
  }

  @override
  String get agentHandoffPreview => '新しいチャットの入力欄に入ります。編集してから送信できます';

  @override
  String agentHandoffStart(String name) {
    return '$name で開始';
  }

  @override
  String get agentHandoffBack => '別のものを選ぶ';

  @override
  String get agentHandoffFailed => 'このセッションの履歴を取得できませんでした。しばらくしてからお試しください。';

  @override
  String agentHandoffLead(String source) {
    return '$source で途中まで進めていた作業です。続きをお願いします。以下はそのセッションで記録された内容そのままです：';
  }

  @override
  String get agentHandoffGoal => '目標：';

  @override
  String get agentHandoffAsked => '依頼した内容：';

  @override
  String get agentHandoffDone => '完了済み：';

  @override
  String get agentHandoffTodo => '未完了：';

  @override
  String get agentHandoffFiles => '変更したファイル：';

  @override
  String get agentHandoffChecks => '実行したコマンド：';

  @override
  String agentHandoffExit(int code) {
    return '終了コード $code';
  }

  @override
  String get agentHandoffAsk => 'まず現在の状況を確認し、今後どう進めるか教えてください。';

  @override
  String get agentAlreadyAllowed => '別の端末ですでに許可されています';

  @override
  String get agentAlreadyRefused => '別の端末ですでに拒否されています';

  @override
  String get agentForkSession => 'セッションを分岐';

  @override
  String get agentForkCreated => '分岐したセッションは履歴にあります。';

  @override
  String get agentControlModel => 'モデル';

  @override
  String get agentControlMode => '権限モード';

  @override
  String agentControlModeSemantics(String mode) {
    return '権限モード：$mode';
  }

  @override
  String get agentControlModeDefault => 'ファイルの編集やコマンド実行の前に確認します';

  @override
  String get agentControlModeAcceptEdits => 'ファイル編集は自動許可し、その他の操作は確認します';

  @override
  String get agentControlModePlan => '読み取り専用：まず計画を提示し、承認後に実行します';

  @override
  String get agentControlModeAuto => '安全な操作は自動で実行し、迷う場合のみ確認します';

  @override
  String get agentControlModeDontAsk => '事前に許可されていない操作は確認せずすべて拒否します';

  @override
  String get agentControlModeBypass => 'すべての権限確認をスキップします（取り扱い注意）';

  @override
  String get agentControlModeReadOnly => 'ファイルの読み取りのみ許可し、コマンドや変更は承認が必要です';

  @override
  String get agentControlModeWorkspace => 'ワークスペース内の編集を許可し、外部アクセスや通信は確認します';

  @override
  String get agentControlModeFullAccess => 'サンドボックス制限や承認なしで実行します（取り扱い注意）';

  @override
  String get agentControlModeCodexPlan => '現在の権限を保ったまま、先に調査と計画を行います';

  @override
  String get agentControlModeCustom => '設定ファイルのサンドボックス・承認設定を使用します';

  @override
  String get agentControlModeCodexPhone => 'スマホにはサンドボックスがなく、コマンド実行前に確認します';

  @override
  String get agentControlModeAsleepHint => 'このチャットは休止中です。変更は再開後に適用されます';

  @override
  String get agentControlModeSyntheticNote => 'ツールはホストが自動で許可します。質問とプランは引き続き確認します';

  @override
  String get agentControlModeResetBypass => '自動許可をオフにする';

  @override
  String get agentControlCompact => 'コンテキストを圧縮';

  @override
  String get agentControlCompactHint => 'これまでの会話を要約して空き容量を確保します';

  @override
  String get agentControlCompactTitle => 'コンテキストを圧縮しますか？';

  @override
  String get agentControlCompactBody => 'これまでの会話は要約に置き換わり、以降はモデルにその要約のみが渡されます。';

  @override
  String get agentControlCompactConfirm => '圧縮';

  @override
  String get agentControlCompacting => 'コンテキストを圧縮中…';

  @override
  String get agentControlLimits => '使用量の上限';

  @override
  String get agentControlWindowFiveHour => '5時間';

  @override
  String get agentControlWindowWeekly => '7日間';

  @override
  String get agentControlWindowWeeklyOpus => '7日間 · Opus';

  @override
  String get agentControlWindowWeeklySonnet => '7日間 · Sonnet';

  @override
  String agentControlLimitResets(String time) {
    return '$time にリセット';
  }

  @override
  String agentControlLimitUsed(String window, String percent) {
    return '$windowの上限を $percent 使用済み';
  }

  @override
  String agentControlLimitReached(String window) {
    return '$windowの上限に達しました';
  }

  @override
  String get agentControlCost => 'このセッションのコスト';

  @override
  String get agentControlAccount => 'アカウント';

  @override
  String get agentControlAccountLoading => 'アカウント情報を読み込み中…';

  @override
  String get agentControlAccountUnavailable => 'アカウント情報を取得できません';

  @override
  String get agentControlAccountOrganization => '組織';

  @override
  String get agentControlAccountPlan => 'プラン';

  @override
  String get agentControlAccountProvider => 'プロバイダー';

  @override
  String get agentControlAccountSignIn => 'ログイン方法';

  @override
  String get agentControlAccountApiKey => 'APIキーの提供元';

  @override
  String agentControlInit(String file) {
    return '$file を生成';
  }

  @override
  String get agentControlTasks => 'バックグラウンドタスク';

  @override
  String agentControlTasksRunning(int count) {
    return '$count件のバックグラウンドタスクが実行中';
  }

  @override
  String agentControlTasksEnded(int count) {
    return '$count件のバックグラウンドタスクが完了';
  }

  @override
  String get agentControlTaskPending => '待機中';

  @override
  String agentControlGoalBudget(String used, String budget) {
    return '$used / $budget tokens 使用済み';
  }

  @override
  String get agentControlQueuedDropped => '未配信';

  @override
  String get agentControlResend => '再送信';

  @override
  String get agentAccountViaKey => 'APIキー';

  @override
  String agentAccountViaKeyNamed(String name) {
    return 'APIキー · $name';
  }

  @override
  String get agentAccountViaAccount => 'アカウントログイン';

  @override
  String get agentContextSystemPrompt => 'システムプロンプト';

  @override
  String get agentContextSystemTools => 'システムツール';

  @override
  String get agentContextMcpTools => 'MCP ツール';

  @override
  String get agentContextCustomAgents => 'カスタムエージェント';

  @override
  String get agentContextMemoryFiles => 'メモリファイル';

  @override
  String get agentContextSkills => 'スキル';

  @override
  String get agentContextMessages => 'メッセージ';

  @override
  String get agentContextAutocompact => '自動圧縮バッファ';

  @override
  String get agentContextFree => '空き容量';

  @override
  String agentContextDeferred(String name) {
    return '$name（オンデマンド読み込み）';
  }

  @override
  String get agentModelDefault => 'デフォルトモデル';

  @override
  String get agentModelsRefresh => '利用可能なモデルを更新';

  @override
  String get agentModelsRefreshed => '現在のセッションが提供するモデルを読み込みました';

  @override
  String get agentModelsRefreshFailed => '更新できませんでした。以前のモデル一覧を保持しています。';

  @override
  String get agentModelsRefreshEmpty => 'このセッションから選択可能なモデルが返されませんでした。';

  @override
  String get agentModelStartEmpty => '空のセッションを開始してモデルを読み込む';

  @override
  String get agentModelStartHint => 'モデルを選ぶには先にセッションを起動します。下書きは送信されません';

  @override
  String agentModelLater(String name) {
    return '$name と一度チャットすると、ここでモデルと思考レベルを選べます';
  }

  @override
  String agentModelOwn(String name) {
    return '$name に選べるモデルはなく、独自の設定を使います';
  }

  @override
  String get agentPiChannelModels => 'DSH Go チャンネルのモデルのみです。Pi 独自のモデルを使うには、ホストで Pi のログインと API キーを確認してください';

  @override
  String get agentDshAcpModels => 'ホストの DSH acp 設定を使うため、モデルが Web 版と異なる場合があります';

  @override
  String get agentAgyGatewayModels => 'モデルは Antigravity が提供します。不足している場合は、ホストの ACP ゲートウェイ設定を確認して開き直してください';

  @override
  String agentImagesUnsupported(String name) {
    return '$name とのこのチャットは画像に対応していません';
  }

  @override
  String get agentImagesTooLarge => '画像のサイズまたは枚数が大きすぎるため一度に送信できません。枚数を減らしてお試しください';

  @override
  String get agentGatewayFallback => '一致しない場合のゲートウェイモデル';

  @override
  String get agentPiNoLevels => 'このモデルの思考レベルは Pi から取得できません。ホストの models.json で設定できます';

  @override
  String get agentCustomTitle => 'カスタムエージェント';

  @override
  String get agentCustomIntro => 'ACP 対応のコマンドライン Agent を追加し、このホストで実行します。';

  @override
  String get agentCustomEmpty => 'カスタムエージェントはまだありません';

  @override
  String get agentCustomAdd => 'エージェントを追加';

  @override
  String get agentCustomAdding => '追加中…';

  @override
  String get agentCustomLoadFailed => 'カスタムエージェントを読み込めませんでした';

  @override
  String get agentCustomPresets => '定番';

  @override
  String get agentCustomCommand => 'コマンド';

  @override
  String get agentCustomHostMcp => 'ホストの MCP サーバーを使う';

  @override
  String get agentCustomHostMcpHint => '連携ツールを提供。ACP のみ対応のコマンドではオフに';

  @override
  String get agentCustomHostMcpOff => 'ホストの MCP サーバーは無効です';

  @override
  String get agentCustomCommandHelper => 'ホスト上で実行されます。あらかじめホストにインストールしてください。';

  @override
  String get agentCustomRuns => '実行コマンド';

  @override
  String get agentCustomAvatarPick => 'アバターを選択（この端末のみ）';

  @override
  String get agentCustomAvatarReset => '既定のアバターに戻す';

  @override
  String get agentCustomAvatarFailed => 'アバターを更新できませんでした。もう一度お試しください。';

  @override
  String get agentCustomCopyCommand => 'コマンドをコピー';

  @override
  String agentCustomRemoveTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get agentCustomRemoveBody => '一覧から外すだけで、プログラムはホストに残ります。';

  @override
  String agentCustomRemoveFailed(String detail) {
    return '削除できませんでした：$detail';
  }

  @override
  String get agentCustomEntryHint => 'ACP に対応したコマンドラインエージェントを追加';

  @override
  String get agentHostUse => 'このパソコンでエージェントを実行';

  @override
  String get agentHostUseHint => 'スマホが切断しても作業を続けます';

  @override
  String get agentHostTitle => 'パソコン上のエージェントサービス';

  @override
  String get agentHostInstalling => 'パソコンにインストール中…';

  @override
  String get agentHostStarting => '起動中…';

  @override
  String get agentHostStopping => '停止中…';

  @override
  String get agentHostRemoving => '削除中…';

  @override
  String agentHostRunning(String version) {
    return '実行中 · $version';
  }

  @override
  String get agentHostUpdating => '新しいバージョンの準備が完了しました。エージェントが待機中になったら切り替えます';

  @override
  String agentHostRolledBack(String version) {
    return '新しいバージョンを起動できなかったため、$version のまま続行します';
  }

  @override
  String get agentHostAutostart => '起動時に自動開始';

  @override
  String get agentHostAutostartHint => 'パソコンの再起動後に自動で起動します';

  @override
  String get agentHostAutostartLogin => 'パソコンへのログイン時に起動し、ログアウト時に停止します';

  @override
  String get agentHostAutostartUnsupported => 'このパソコンでは自動起動に対応していません';

  @override
  String get agentHostAutoUpdate => '自動更新';

  @override
  String get agentHostAutoUpdateHint => 'DSH Go に合わせて、エージェントが待機中になったタイミングで更新します';

  @override
  String get agentHostRemove => 'パソコンから削除';

  @override
  String get agentHostRemoveTitle => 'パソコンからエージェントサービスを削除しますか？';

  @override
  String get agentHostRemoveBody => '実行中の Agent は停止し、プログラムは削除されます。チャット、チャンネル、設定は残ります。';

  @override
  String get agentHostRemoveAction => '削除';

  @override
  String get agentHostStopTitle => 'パソコン上のエージェントを停止しますか？';

  @override
  String get agentHostStopBody => '進行中のターンは完了しません。会話履歴は残ります。';

  @override
  String get agentHostStopAction => '停止';

  @override
  String get agentHostNoNode => 'パソコンに Node.js が見つかりません。バージョン 22 以上をインストールしてからやり直してください';

  @override
  String agentHostOldNode(String version) {
    return 'パソコンの Node.js は $version です。バージョン 22 以上が必要です';
  }

  @override
  String get agentHostNoShell => 'パソコン上でコマンドを実行できません';

  @override
  String get agentHostFailed => 'パソコン上でエージェントサービスを実行できませんでした';

  @override
  String agentHostChangeFailed(String reason) {
    return '変更できませんでした：$reason';
  }

  @override
  String get agentInventoryAcpNote => 'DSH Go が提供する MCP サーバーのみ表示。接続状態は確認できません';

  @override
  String get agentInventoryUnread => '未取得';

  @override
  String get agentMcpSupplied => '提供済み';

  @override
  String get agentInventoryGroup => '拡張機能と指示';

  @override
  String get agentInventoryMcp => 'MCP サーバー';

  @override
  String get agentInventorySkills => 'スキルとサブエージェント';

  @override
  String get agentInventoryInstructions => '指示ファイル';

  @override
  String get agentInventoryAll => 'MCP サーバー、スキル、指示ファイル';

  @override
  String get agentInventoryLater => 'チャットを始めると表示されます';

  @override
  String get agentInventoryUpdateHost => 'ホストの更新が必要です';

  @override
  String get agentInventoryUpdateHostHint => 'ホスト上の DSH Go を更新すると表示されます';

  @override
  String get agentInventoryFailed => '読み込めませんでした';

  @override
  String agentInventoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count個');
    return '$_temp0';
  }

  @override
  String get agentInventoryNone => 'なし';

  @override
  String get agentInventoryNoMcp => '接続中の MCP サーバーはありません';

  @override
  String get agentInventoryNoSkills => 'スキルやサブエージェントはありません';

  @override
  String get agentInventoryNoInstructions => '指示ファイルはありません';

  @override
  String agentInventoryNote(String name) {
    return 'このチャットで $name が読み込んだ内容です。';
  }

  @override
  String get agentMcpConnected => '接続済み';

  @override
  String get agentMcpFailed => '接続失敗';

  @override
  String get agentMcpPending => '接続中';

  @override
  String get agentMcpNeedsAuth => 'ログインが必要';

  @override
  String get agentMcpDisabled => 'オフ';

  @override
  String agentMcpTools(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count個のツール');
    return '$_temp0';
  }

  @override
  String get agentScopeProject => 'プロジェクト';

  @override
  String get agentScopeUser => 'ユーザー';

  @override
  String get agentScopeLocal => 'ローカル';

  @override
  String get agentInstructionNew => 'まだ存在しません（保存すると作成されます）';

  @override
  String get agentInstructionPlaceholder => 'ビルド方法や規約など、エージェント向けの指示を記入';

  @override
  String get agentInstructionLoadFailed => 'このファイルを読み込めませんでした';

  @override
  String agentInstructionSaveFailed(String error) {
    return '保存できませんでした：$error';
  }

  @override
  String get peersToolList => '参加エージェントを確認';

  @override
  String get peersToolSend => '他のエージェントへ送信';

  @override
  String get peersToolWait => '返答を待機';

  @override
  String get peersToolRead => 'チャットを読む';

  @override
  String peersAsk(String agent) {
    return '$agent に質問';
  }

  @override
  String peersTell(String agent) {
    return '$agent へメモ';
  }

  @override
  String get peersReply => '回答';

  @override
  String get peersWithdraw => '質問を取り消す';

  @override
  String get peersAsks => '質問';

  @override
  String get peersAnswers => '回答';

  @override
  String get peersNotes => 'メモを残しました';

  @override
  String get peersSilent => '返答なし';

  @override
  String peersTalk(String agents) {
    return '$agents と相談';
  }

  @override
  String peersWaiting(String agents) {
    return '$agents の返答待ち';
  }

  @override
  String peersSays(String agent, String text) {
    return '$agent：$text';
  }

  @override
  String peersReplyTo(String agent) {
    return '$agent へ回答';
  }

  @override
  String peersCut(int count, String agent) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '続きの $countString文字は $agent のチャットにあります';
  }

  @override
  String peersWhole(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '全文を見る · $countString文字';
  }

  @override
  String get peersWorkOpen => 'ルームを作成しました';

  @override
  String get peersWorkDone => 'タスクを完了しました';

  @override
  String get peersWorkAsk => '判断を求めています';

  @override
  String get peersWorkDrop => 'タスクを手放しました';

  @override
  String get peersWorkTake => 'タスクを引き受けました';

  @override
  String get peersWorkAdd => 'タスクを追加しました';

  @override
  String get peersWorkStep => '進捗を報告しました';

  @override
  String get peersWorkLook => 'ルームのタスクを確認しました';

  @override
  String get peersOwnWords => '元の言葉';

  @override
  String get peersLook => '閲覧のみ';

  @override
  String get peersChange => '変更可';

  @override
  String get peersPublish => '公開可';

  @override
  String get peersShared => '会話を参照可';

  @override
  String get peersToolLater => 'あとで';

  @override
  String peersLaterAsk(String agent) {
    return 'あとで $agent に質問';
  }

  @override
  String get peersLaterTell => '通知';

  @override
  String get peersLaterCancel => 'あとでの予定を取り消し';

  @override
  String get agentSettingsTitle => 'エージェント設定';

  @override
  String get agentSettingsEntryHint => 'ログイン、APIキー、新しいチャットのデフォルト';

  @override
  String get agentSettingsSignInGroup => 'アカウントとログイン';

  @override
  String get agentSettingsSignIn => 'ログイン';

  @override
  String get agentSettingsApi => 'API 設定';

  @override
  String agentSettingsKeysSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件のキーを保存済み');
    return '$_temp0';
  }

  @override
  String get agentSettingsDefaults => '新しいチャットのデフォルト';

  @override
  String get agentSettingsDefaultsUnknown => 'モデル、思考の深さ、権限モード';

  @override
  String get agentSettingsDefaultsLater => '最初のチャット後に選択可能';

  @override
  String agentSettingsDefaultsHint(String name) {
    return '新しいチャットのみ。「デフォルト」は $name の設定に従います';
  }

  @override
  String agentSettingsDefaultChoice(String name) {
    return '$name 自身の設定を使用';
  }

  @override
  String get agentSettingsUpdate => '更新';

  @override
  String get agentSettingsUpdateHint => 'このバージョンは古いため、DSH Go 対応バージョンに更新してください';

  @override
  String get agentSettingsUpdating => '更新中…';

  @override
  String get agentSettingsInstall => 'インストール';

  @override
  String get agentCodexPackageMissing =>
      'Codex にこのプラットフォーム用のパッケージがありません。npm レジストリを確認して再スキャンするか、動作する Codex のパスを指定してください';

  @override
  String get agentCodexReinstallTitle => 'Codex を再インストールしますか？';

  @override
  String get agentCodexReinstall => 'Codex を再インストール';

  @override
  String agentCodexReinstallConfirm(String version) {
    return 'npm で @openai/codex@$version をグローバルにインストールし、現在のバージョンを置き換えます。';
  }

  @override
  String agentSettingsUpdateUnsupported(String name) {
    return 'このホストでは $name を自動更新できません';
  }

  @override
  String get agentSettingsGone => 'このホストにこのエージェントはもうありません';

  @override
  String get agentSettingsUnavailable => 'このホストでは外部エージェントを実行できません';

  @override
  String get agentSignInAccount => 'アカウントでログイン済み';

  @override
  String get agentSignInMissing => '未ログイン';

  @override
  String get agentSignInUnknown => '必要なときにチャット内でログインを求めます';

  @override
  String get agentSignInMethods => 'ログイン方法';

  @override
  String agentSignInRunOnHost(String command) {
    return 'ホストで $command を実行';
  }

  @override
  String get agentSignInSwitchAccount => 'アカウントを切り替え';

  @override
  String get agentSignInSwitchCodex => '現在のアカウントからログアウトし、ブラウザで新しいアカウントにログインします';

  @override
  String get agentSignInSwitchTitle => 'アカウントを切り替えますか？';

  @override
  String agentSignInSwitchBody(String name) {
    return '$name は先に今のアカウントからログアウトし、新しいアカウントにログインするまで使えません。';
  }

  @override
  String get agentSignInSwitchConfirm => '切り替え';

  @override
  String get agentSignInSwitchOnHost => 'ホストのターミナルでこのコマンドを実行し、別のアカウントでログインしてください。';

  @override
  String get agentSignInTerminal => 'ホストのターミナルからログイン';

  @override
  String get agentSignInTerminalOnce => '一度ログインすれば以降のチャットでも使えます';

  @override
  String agentSignInTerminalHint(String name) {
    return 'ホストのターミナルでこのコマンドを実行し、$name にログインしてからチャットを始めてください';
  }

  @override
  String get agentSignInGoogle => 'Google アカウントでログイン';

  @override
  String get agentSignInGoogleHint => 'ブラウザでログインし、認証コードをここへ貼り付けます';

  @override
  String get agentSignInGooglePaste => 'ブラウザでログインした後、画面に表示される認証コードをコピーしてここへ戻ってください';

  @override
  String get agentSignInGoogleCode => '認証コードまたはコールバック URL';

  @override
  String get agentSignInGoogleReopen => 'ブラウザをもう一度開く';

  @override
  String get agentSignInGoogleCodeInvalid => '認証コードの形式が正しくありません。ページに表示された文字列をコピーしてやり直してください';

  @override
  String get agentSignInTerminalRun => 'ホストのターミナルでこのコマンドを実行し、案内に従ってログインしてください。';

  @override
  String get agentSignInDetails => '詳細情報';

  @override
  String get agentSignInBackToAccount => 'アカウントログインに戻す';

  @override
  String agentSignInBackToAccountHint(String name) {
    return '新しいチャットでは $name 自身のログインを使用します';
  }

  @override
  String get agentSignInUsesAccount => '今後新しく開くチャットはアカウントログインを使用します';

  @override
  String get agentApiKeysSaved => '保存済みのキー';

  @override
  String get agentApiKeysAdd => 'APIキーを追加';

  @override
  String get agentApiKeysEdit => 'APIキーを編集';

  @override
  String agentApiKeysUses(String name) {
    return '新しいチャットで $name を使用';
  }

  @override
  String get agentApiKeysLoadFailed => '保存済みのキーを読み込めませんでした';

  @override
  String get agentApiKeysUnsupported => 'このホストは APIキーにまだ対応していません。ホスト上の DSH Go を更新してからお試しください';

  @override
  String get agentsTitle => 'エージェント';

  @override
  String agentsReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件利用可能');
    return '$_temp0';
  }

  @override
  String get agentsInUse => '使用中';

  @override
  String get agentsUse => 'チャットを始める';

  @override
  String get agentsNote => 'Agent はこのホストで動作し、それぞれ独自のアカウントか API キーを使います';

  @override
  String get agentsManage => 'エージェント管理';

  @override
  String get agentsManageHint => 'インストール、ログイン、APIキー、デフォルト設定';

  @override
  String agentsInstallHint(String name) {
    return '$name をこのホストにインストール';
  }

  @override
  String get agentSignInClaude => 'Claude アカウントでログイン';

  @override
  String get agentSignInCode => '認証コード';

  @override
  String get agentSignInSwitchPaste => 'ブラウザで別のアカウントにログイン';

  @override
  String get agentModeAcceptEdits => '編集を許可';

  @override
  String get agentModePlan => '計画モード';

  @override
  String get agentModeBypass => '権限をスキップ';

  @override
  String get agentModeReadOnly => '読み取り専用';

  @override
  String get agentModeAuto => '自動';

  @override
  String get agentModeFullAccess => 'フルアクセス';

  @override
  String get agentControlModeAgyDefault => 'ファイル編集は自動で行い、コマンド実行の前に確認します';

  @override
  String get agentControlModeAgyAuto => 'ほとんどの操作は自動で行い、元に戻せない操作のみ確認します';

  @override
  String get agentSettingsDefaultsUnknownModels => 'モデルと思考の深さ';

  @override
  String get agentsAfterInstall => 'インストール後、ここでログインし、モデルと権限を選べます';

  @override
  String get agentsPick => 'エージェントを選択';

  @override
  String get agentLiveTitle => '実行中';

  @override
  String get agentLiveWaiting => '確認待ち';

  @override
  String get agentLiveIdle => '待機中';

  @override
  String get agentLiveEnd => '終了';

  @override
  String get agentLiveEndAll => 'すべて終了';

  @override
  String get agentLiveEndSession => 'セッションを終了';

  @override
  String get agentLiveEndTitle => 'このセッションを終了しますか？';

  @override
  String agentLiveEndAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'これら $count件のセッションを終了しますか？');
    return '$_temp0';
  }

  @override
  String get agentLiveEndBody => '進行中のターンは完了しません。会話履歴は残ります。';

  @override
  String agentLiveEndFailed(String detail) {
    return '終了できませんでした：$detail';
  }

  @override
  String get agentLiveNote => 'しばらく空くと自動終了。メッセージを送れば再開できます';

  @override
  String get terminalOpenFailed => '現在ターミナルを開けません';

  @override
  String get terminalRunThere => 'ターミナルで実行';

  @override
  String get terminalCommandHint => 'このチャットのフォルダでターミナルを開く';

  @override
  String agentLiveIdleFor(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes分間待機中');
    return '$_temp0';
  }

  @override
  String get agentLimitsTitle => '稼働と自動終了';

  @override
  String get agentLimitsIdle => '待機終了までの時間';

  @override
  String get agentLimitsIdleNow => '即時';

  @override
  String get agentLimitsIdleNever => '終了しない';

  @override
  String get agentLimitsIdleNeverHint => '同時実行数の上限に達すると、最も長く使っていないものから終了します';

  @override
  String get agentLimitsIdleNeverUnsupported => 'このホストは「終了しない」にまだ対応していません。ホスト上の DSH Go を更新してからお試しください';

  @override
  String agentLimitsIdleMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes分');
    return '$_temp0';
  }

  @override
  String get agentLimitsMax => '最大同時実行数';

  @override
  String get agentLimitsNote => '作業中、確認待ち、または開いているチャットは終了されません';

  @override
  String agentLimitsFailed(String detail) {
    return '変更できませんでした：$detail';
  }

  @override
  String get agentCodexServerCrash => 'Codex サーバーがクラッシュしました（SIGSEGV / 139）。ホストの CLI バージョンと起動環境を確認してください';

  @override
  String agentRemoveTitle(String name) {
    return '$name をアンインストールしますか？';
  }

  @override
  String get agentRemoveComponent => 'アンインストール';

  @override
  String get agentRemoveSdk => 'Claude SDK を削除';

  @override
  String get agentRemoveSdkConfirm => 'DSH Go が入れた Claude SDK を削除します。ログイン情報と会話履歴は残り、後で再インストールできます。';

  @override
  String get agentComponentBusy => '使用中です。関連するチャットを終了してから再試行してください';

  @override
  String get agentRemoveAgy => 'Antigravity CLI をアンインストール';

  @override
  String get agentRemoveAgyConfirm => 'DSH Go がダウンロードした agy を削除します。ほかの端末からも使えなくなります。ログイン情報と会話履歴は残ります。';

  @override
  String get agentSlashGroupApp => 'アプリ';

  @override
  String get agentSlashModelHint => 'モデルや思考の深さを変更';

  @override
  String get agentSlashDetailsLabel => '詳細';

  @override
  String get agentSlashDetailsHint => '進捗・サブエージェント・変更点';

  @override
  String get agentSlashHistoryHint => '過去のセッションを再開';

  @override
  String get agentCmdCost => 'コスト';

  @override
  String get agentCmdCostHint => 'このセッションの費用を確認';

  @override
  String get agentCmdUsage => '使用量';

  @override
  String get agentCmdUsageHint => 'クォータの使用状況を確認';

  @override
  String get agentCmdReview => 'レビュー';

  @override
  String get agentCmdReviewHint => '変更をレビューして問題を検出';

  @override
  String get agentCmdSecurityReview => 'セキュリティレビュー';

  @override
  String get agentCmdSecurityReviewHint => '変更点のセキュリティ問題を確認';

  @override
  String get agentCmdPrComments => 'PR コメント';

  @override
  String get agentCmdPrCommentsHint => 'PR のコメントを確認';

  @override
  String get agentCmdMcp => 'MCP';

  @override
  String get agentCmdMcpHint => '接続中の MCP サーバーを確認';

  @override
  String get agentCmdAgents => 'サブエージェント';

  @override
  String get agentCmdAgentsHint => '稼働中のサブエージェントを確認';

  @override
  String get agentCmdMemory => 'メモリ';

  @override
  String get agentCmdMemoryHint => 'エージェント向けの長期指示を編集';

  @override
  String get agentCmdTodos => 'To-Do';

  @override
  String get agentCmdTodosHint => '現在の To-Do リストを確認';

  @override
  String get agentCmdExport => 'エクスポート';

  @override
  String get agentCmdExportHint => 'このチャットをテキストとして出力';

  @override
  String get agentCmdHooks => 'フック';

  @override
  String get agentCmdHooksHint => 'ツール呼び出し前後に自動実行するコマンド';

  @override
  String get agentCmdPlugin => 'プラグイン';

  @override
  String get agentCmdPluginHint => 'プラグインのインストールと管理';

  @override
  String get agentCmdAddDir => 'フォルダを追加';

  @override
  String get agentCmdAddDirHint => 'アクセス可能なフォルダを追加';

  @override
  String get agentCmdDiff => '変更差分';

  @override
  String get agentCmdDiffHint => 'ワークスペースの未コミット変更を確認';

  @override
  String get agentCmdPlan => '計画';

  @override
  String get agentCmdPlanHint => '先に計画を立ててから実行';

  @override
  String get agentCmdMention => 'ファイル指定';

  @override
  String get agentCmdMentionHint => 'ファイルをチャットに追加';

  @override
  String get agentCmdUndo => '元に戻す';

  @override
  String get agentCmdUndoHint => '直前のターンの変更を取り消す';

  @override
  String get agentCmdGoal => '目標';

  @override
  String get agentCmdGoalHint => '目標を設定し、完了まで継続実行';

  @override
  String get agentCmdSchedule => 'スケジュール';

  @override
  String get agentCmdScheduleHint => '定期タスク・タイマーを設定';

  @override
  String get agentCmdBrowser => 'ブラウザ';

  @override
  String get agentCmdBrowserHint => 'ブラウザで Web ページを開いて閲覧';

  @override
  String get agentWelcomeStarting => '起動中…';

  @override
  String get agentIntroClaude => 'Claude 搭載のコーディングエージェント';

  @override
  String get agentIntroCodex => 'OpenAI のコーディングエージェント';

  @override
  String get agentIntroAgy => 'Google のコーディングエージェント';

  @override
  String get agentIntroPi => '軽量のオープンソース・コーディングエージェント';

  @override
  String get agentTipDetails => '上部のタイトルをタップすると、進捗・サブエージェント・変更点を確認できます';

  @override
  String get agentTipHistory => '過去のセッションはサイドバーにあります。タップすると続きから再開できます';

  @override
  String get agentSuggestExplain => 'このプロジェクトを解説';

  @override
  String get agentSuggestExplainHint => '構成・入口・動かし方';

  @override
  String get agentSuggestExplainPrompt =>
      '現在のフォルダにあるプロジェクトを読み込み、何をするものか、コードがどう構成されているか、エントリーポイントはどこか、ローカルでどう実行するかを説明してください。';

  @override
  String get agentSuggestFix => 'バグを見つけて修正';

  @override
  String get agentSuggestFixHint => '再現・修正・検証';

  @override
  String get agentSuggestFixPrompt => 'このプロジェクトにある実際のバグを1つ見つけてください。再現手順を示してから修正し、関連するテストやチェックを実行して修正できたことを確認してください。';

  @override
  String get agentSuggestTests => 'テストを追加';

  @override
  String get agentSuggestTestsHint => 'テストが不足している箇所';

  @override
  String get agentSuggestTestsPrompt => 'このプロジェクトで最も重要かつテストが不足しているロジックを見つけ、テストを追加してすべて通るようにしてください。';

  @override
  String get agentSuggestChanges => '最近の変更を確認';

  @override
  String get agentSuggestChangesHint => 'コミットとローカル編集';

  @override
  String get agentSuggestChangesPrompt => 'このリポジトリの最近のコミットと未コミットの変更を確認し、何を進めているかを要約して、明らかな問題点があれば指摘してください。';

  @override
  String get androidShellTitle => 'Android Shell';

  @override
  String get androidShellEntryHint => '独立したシステムコマンド経路（デフォルトはオフ）';

  @override
  String get androidShellEnable => 'Android Shellを許可';

  @override
  String get androidShellConfirmationNote =>
      'コマンドによりシステムやファイルが変更される場合があります。通常は毎回確認します。「このターンで許可」を選ぶと、同じ接続方法と UID での後続のコマンドはこのターン中、確認を省略します。';

  @override
  String get androidShellMasterOff => '先に前の画面で「スマホ操作」をオンにしてください。';

  @override
  String get androidShellRiskTitle => 'Androidシステムコマンドの実行を許可しますか？';

  @override
  String get androidShellRiskBody =>
      'AI がコマンドでアプリ、システム設定、共有ファイルを変更できるようになります。アプリルールですべてを防ぐことはできません。初期設定ではコマンドごとに確認します。';

  @override
  String get androidShellRiskAction => 'Android Shellを許可';

  @override
  String get androidShellBackend => '接続方式';

  @override
  String get androidShellDetails => '詳細';

  @override
  String get androidShellReady => '接続済み';

  @override
  String get androidShellShizukuHint => 'Shizuku をインストールして起動し、DSH Go を許可してください。';

  @override
  String get androidShellAdb => 'ダイレクトADB';

  @override
  String get androidShellAdbHint => 'この端末のワイヤレスデバッグで接続します。他の端末には接続しません。';

  @override
  String get androidShellInstalled => 'Shizukuインストール済み';

  @override
  String get androidShellRunning => 'Shizuku稼働中';

  @override
  String get androidShellGranted => 'Shizuku承認済み';

  @override
  String get androidShellPaired => 'ADBペアリング済み';

  @override
  String get androidShellConnected => 'ADB接続済み';

  @override
  String get androidShellAuthorize => 'Shizuku権限をリクエスト';

  @override
  String get androidShellStatus => '実行状態';

  @override
  String get androidShellUid => '実際のUID';

  @override
  String get androidShellUidUnknown => '未報告';

  @override
  String get androidShellRefresh => '状態を更新';

  @override
  String get androidShellStop => 'Android Shellを停止';

  @override
  String get androidShellStopHint => '停止すると実行中のコマンドを中断し、Android Shell をオフにします。画面操作には影響しません。';

  @override
  String get androidShellPairingGuide => 'コードは「開発者向けオプション → ワイヤレスデバッグ → ペアリングコードによるデバイスのペア設定」にあります。';

  @override
  String get androidShellStartPairing => 'ペアリングガイドを開く';

  @override
  String get androidShellPair => 'ペアリングコードを入力';

  @override
  String get androidShellPairSubmit => 'ペアリング';

  @override
  String get androidShellPairCode => '6桁のペアリングコード';

  @override
  String get androidShellPairPort => 'ペアリングポート（任意）';

  @override
  String get androidShellPairPortHint => 'ペアリング画面のポート。空欄なら自動検出';

  @override
  String get androidShellConnect => 'ADBに接続';

  @override
  String get androidShellConnectChannel => '選択した経路に接続';

  @override
  String get androidShellConnectPort => '接続ポート（任意）';

  @override
  String get androidShellConnectPortHint => 'ワイヤレスデバッグ画面のポート。空欄なら自動検出';

  @override
  String androidShellErrorCode(String code) {
    return 'エラーコード：$code';
  }

  @override
  String androidShellLimits(int seconds, int bytes) {
    return '1回あたり最大$seconds秒、出力最大$bytesバイト';
  }

  @override
  String get androidShellErrorDisabled => 'Android Shellはオフです。';

  @override
  String get androidShellErrorNotConnected => '選択した経路がまだ接続されていません。';

  @override
  String get androidShellErrorShizukuMissing => '先にShizukuをインストールしてください。';

  @override
  String get androidShellErrorShizukuStopped => '先にShizukuを起動してから状態を更新してください。';

  @override
  String get androidShellErrorPermissionRequired => 'Shizuku側で明示的な承認が必要です。';

  @override
  String get androidShellErrorAdbNotPaired => '先にこの端末のワイヤレスデバッグでペアリングしてからADBに接続してください。';

  @override
  String get androidShellErrorServiceConnectFailed => '選択したチャンネルに接続できません。サービスが動作しているか確認してください。';

  @override
  String get androidShellErrorConnectFailed => '接続に失敗しました。ワイヤレスデバッグのポートを確認してください。';

  @override
  String get androidShellErrorIdentityChanged => '接続の権限が変わりました。停止してから、再度許可または接続してください。';

  @override
  String get androidShellErrorHelperStartFailed => 'Android Shell を起動できず、コマンドは実行されませんでした。';

  @override
  String get androidShellErrorBusy => '別の操作を実行中です。しばらくしてからお試しください';

  @override
  String get androidShellErrorInvalidArguments => '形式が正しくありません：ペアリングコードは6桁の数字、ポートは1〜65535の範囲で入力してください。';

  @override
  String get androidShellErrorCancelled => '操作はキャンセルされました。';

  @override
  String get androidShellErrorTimeout => 'タイムアウトしました。実行済みの可能性があるため、結果を確認してから再試行してください。';

  @override
  String get androidShellErrorConfirmationDenied => 'コマンドの実行が許可されませんでした。';

  @override
  String get androidShellErrorShizukuCleanup => '以前の Shizuku 接続が残っています。Shizuku の動作を確認し、再接続してください。';

  @override
  String get androidShellErrorCleanupFailed => '完全に停止できていません。新しいコマンドの前にもう一度停止してください。';

  @override
  String get androidShellErrorLocked => '端末がロックされています。ロックを解除してから再試行してください。';

  @override
  String get androidShellErrorConfirmationUnavailable => '確認画面を表示できません。アプリに戻り、通知の許可を確認してください。';

  @override
  String get androidShellErrorTransportLost => '接続が切れました。実行済みの可能性があるため、結果を確認してから再接続してください。';

  @override
  String get androidShellErrorProtocolMismatch => 'バージョンが一致しません。アプリを更新してください。';

  @override
  String get androidShellErrorNativeUnavailable => 'このバージョンには Android Shell が含まれていません。';

  @override
  String get androidShellErrorInvalidResponse => '状態を取得できません。更新するか、アプリをアップデートしてください。';

  @override
  String get androidShellErrorStopped => 'このラウンドは終了または一時停止しています。再度有効化してからお試しください。';

  @override
  String get androidShellErrorStopFailed => '停止を確認できません。もう一度お試しください。';

  @override
  String get androidShellErrorUnknown => '成功したか不明です。結果を確認してから再試行してください。';

  @override
  String get androidShellErrorConfirmationTimeout => '確認がなかったため、コマンドは実行されませんでした。';

  @override
  String get androidShellErrorShizukuBindTimeout => 'Shizuku が応答しません。再起動してお試しください。繰り返す場合はシステムが非対応の可能性があります。';

  @override
  String get androidShellErrorShizukuRequestFailed => 'Shizuku に許可を求められませんでした。動作しているか確認してください。';

  @override
  String get androidBackgroundProtectionTitle => 'バックグラウンド保護の強化';

  @override
  String get androidBackgroundProtectionAudioHint => 'バックグラウンドで無音を再生。電池消費が少し増えます';

  @override
  String get androidBackgroundProtectionLocationHint => 'おおよその位置情報を使用。電池消費が少し増えます。座標は保存も送信もしません';

  @override
  String get androidBackgroundProtectionNeedsLocation => '位置情報の権限がありません。タップして許可';

  @override
  String get androidBackgroundProtectionNeedsAlways => '位置情報を「常に許可」にしてください。タップして設定';

  @override
  String get backgroundProtectionDescription => '端末上のタスクをバックグラウンドで維持します。システムが停止することもあります。';

  @override
  String get backgroundProtectionAudio => '無音オーディオ保護';

  @override
  String get backgroundProtectionAudioHint => 'バックグラウンドで無音を再生。電池消費が増えます';

  @override
  String get backgroundProtectionLocation => 'バックグラウンド位置情報保護';

  @override
  String get backgroundProtectionLocationHint => '位置情報の「常に許可」が必要で、電池消費が増えます。座標は保存しません';

  @override
  String get backgroundProtectionTask => '連続タスク保護';

  @override
  String get backgroundProtectionTaskHint => 'システムに長時間タスクを申請します。可否はシステムが決めます';

  @override
  String get backgroundProtectionStatus => '現在の状態';

  @override
  String get backgroundProtectionOff => 'バックグラウンド保護の強化はオフです';

  @override
  String get backgroundProtectionReady => 'オン。タスクがバックグラウンドに移ると開始します';

  @override
  String get backgroundProtectionAudioActive => '無音オーディオ保護が実行中';

  @override
  String get backgroundProtectionLocationActive => 'バックグラウンド位置情報保護が実行中';

  @override
  String get backgroundProtectionBothActive => '無音オーディオ保護とバックグラウンド位置情報保護が実行中';

  @override
  String get backgroundProtectionTaskActive => 'システム連続タスク保護が実行中';

  @override
  String get backgroundProtectionLocationRestricted => 'システムが位置情報を制限しているため使えません。長いタスクは前面のままにするか、リモートホストをお使いください。';

  @override
  String get backgroundProtectionNeedsAlways => '位置情報を「常に許可」にしてください。タップして設定';

  @override
  String get backgroundProtectionLocationServicesOff => 'システムの位置情報サービスがオフです。タップして確認してください。';

  @override
  String get backgroundProtectionTaskUnavailable => 'このシステムバージョンでは使えません。長いタスクは前面のままにするか、リモートホストをお使いください。';

  @override
  String get backgroundProtectionUnavailable => '現在使えません。アプリを開き直してお試しください。';

  @override
  String get backgroundProtectionCleanup => '前回のバックグラウンド保護を終了処理中です。しばらくお待ちください。';

  @override
  String get backgroundProtectionUpdateFailed => 'バックグラウンド保護を更新できませんでした。状態を確認して再試行してください。';

  @override
  String get remoteBackgroundProtectionTitle => 'リモート接続の維持';

  @override
  String get remoteBackgroundAudioHint => '無音を再生して接続を維持。電池消費が少し増えます';

  @override
  String get remoteBackgroundLocationHint => 'おおよその位置情報で接続を維持。電池消費が少し増えます。座標は保存も送信もしません';

  @override
  String get remoteBackgroundLocationPermission => '先にバックグラウンド位置情報の権限を許可してください。';

  @override
  String get botsFolderGone => 'このフォルダはもう存在しません';

  @override
  String get botsFolderReadFailed => 'このフォルダを読み込めませんでした';

  @override
  String get botsFolderOpenFailed => 'このフォルダを開けませんでした';

  @override
  String botsFolderCount(int count) {
    return '$count個のフォルダ';
  }

  @override
  String get botsWorkingFolder => '作業フォルダ';

  @override
  String get botsFolderTeamDefault => 'チームワークスペース';

  @override
  String get botsFolderRoomDefault => '各 Bot 自身のフォルダ';

  @override
  String get botsFolderCurrent => '現在のフォルダ';

  @override
  String get botsFolderUnavailable => '接続またはフォルダが変わりました。開き直してください。';

  @override
  String get botsFolderNoChoices => 'ホスト上に他のフォルダがありません。';

  @override
  String get botsFolderConfirm => 'この作業フォルダを使用しますか？';

  @override
  String get botsFolderUse => '使う';

  @override
  String get botsFolderRefused => 'このフォルダは使えません。別のものを選んでください。';

  @override
  String botsChildCount(int count) {
    return '配下 $count体';
  }

  @override
  String get botsCurrentChat => '現在のチャット';

  @override
  String botsSubagentCount(int count) {
    return 'サブエージェント $count体';
  }

  @override
  String botsRunningCount(int count) {
    return '$count体実行中';
  }

  @override
  String botsFailedCount(int count) {
    return '$count件エラー';
  }

  @override
  String botsNestedCount(int count) {
    return '配下 $count体を含む';
  }

  @override
  String botsBackToParent(String title) {
    return '「$title」に戻る';
  }

  @override
  String botsTeamMemberCount(int count) {
    return 'エージェントチーム、メンバー $count名';
  }

  @override
  String get botsCreateChatForTeam => 'チャットを作成してチームを設定';

  @override
  String get botsAgentTeam => 'エージェントチーム';

  @override
  String botsSubagentRunningCount(int count, int running) {
    return 'サブエージェント $count体、$running体実行中';
  }

  @override
  String get botsSubagents => 'サブエージェント';

  @override
  String get botsNoSubagents => 'サブエージェントは使用されていません';

  @override
  String get botsOpenChatFirst => '先にチャットを開いてください';

  @override
  String get botsTeamReadFailed => 'チームを読み込めませんでした';

  @override
  String get botsNoTeamOnHost => 'このホストにエージェントチームはありません';

  @override
  String get botsTeamNotEnabled => 'エージェントチームはオフです';

  @override
  String get botsTeamDescription => '複数のエージェントが共通のタスクボードで分担して作業します';

  @override
  String get botsTeamEnabling => '有効化中…';

  @override
  String get botsTeamEnable => 'チームを有効化';

  @override
  String botsMembersWorking(int count) {
    return '$count名のメンバーが作業中';
  }

  @override
  String get botsTeamStandby => '全員待機中';

  @override
  String get botsMembers => 'メンバー';

  @override
  String get botsTasks => 'タスク';

  @override
  String get botsTeamRecordUnreadable => 'チーム記録の1件を読み込めませんでした';

  @override
  String get botsMessages => 'メッセージ';

  @override
  String get botsOwner => '担当者';

  @override
  String get botsTeamCreateHint => 'チャットで AI にチーム編成を依頼してください';

  @override
  String get botsCurrent => '現在';

  @override
  String get botsNoTasks => 'タスクはまだありません';

  @override
  String get botsTodo => '未着手';

  @override
  String get botsUnassigned => '未割り当て';

  @override
  String botsTaskWaitingFor(String dependencies) {
    return '$dependencies の完了待ち';
  }

  @override
  String get botsWriteOverlap => '書き込み範囲が重複しています';

  @override
  String get botsWaitingDependencies => '依存タスク待ち';

  @override
  String get botsReadyToStart => '開始可能';

  @override
  String get botsTaskId => 'ID';

  @override
  String get botsDependencies => '依存関係';

  @override
  String get botsWriteScopes => '書き込み範囲';

  @override
  String get botsMessagesReadFailed => 'メッセージを読み込めませんでした';

  @override
  String get botsNoMemberMessages => 'メンバー間のメッセージはまだありません';

  @override
  String get botsMessagesIncomplete => '一部メンバーのメッセージを読み込めませんでした · 再試行';

  @override
  String botsDateTime(String date, String time) {
    return '$date $time';
  }

  @override
  String get botsViewDetails => '詳細を見る';

  @override
  String get botsAdmin => '管理者';

  @override
  String get botsFullTextChanged => 'チャットが更新されました';

  @override
  String get botsFullTextReopen => 'このメッセージを開き直してください';

  @override
  String get botsFullTextReadFailed => '全文を読み込めませんでした';

  @override
  String get botsShowAll => 'すべて表示';

  @override
  String get botsImagePlaceholder => '［画像］';

  @override
  String get botsSending => '送信中';

  @override
  String get botsWriteOwn => '自分で入力';

  @override
  String get botsSubmit => '送信';

  @override
  String botsChooseModelFor(String name) {
    return '$name のモデルを選択';
  }

  @override
  String get botsModelGreeting => '選ぶと挨拶してくれます';

  @override
  String get botsChooseModel => 'モデルを選択';

  @override
  String get botsSkipAnswer => 'スキップ';

  @override
  String get botsBotGone => 'この Bot はもう存在しません';

  @override
  String get botsWaitingModel => 'モデルの選択待ち';

  @override
  String get botsThinking => '思考中';

  @override
  String get botsMainBot => 'メイン Bot';

  @override
  String get botsIdle => '待機中';

  @override
  String get botsAnsweredQuestion => '質問に回答しました';

  @override
  String get botsEarlierMessages => '以前のメッセージ';

  @override
  String botsComposerHint(String name) {
    return '$name にメッセージを送る…';
  }

  @override
  String botsDeleteNamed(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get botsDeleteBotBody => 'チャット履歴は残り、メモリはアーカイブに移動します。';

  @override
  String get botsTokensToday => '24時間 tokens';

  @override
  String get botsMemoryUnit => '件のメモリ';

  @override
  String get botsRoomUnit => '件のグループチャット';

  @override
  String get botsProfile => 'プロフィール';

  @override
  String get botsModel => 'モデル';

  @override
  String get botsBotName => '名前';

  @override
  String get botsRole => '役割';

  @override
  String get botsWriterExample => '例：ライター';

  @override
  String get botsInstructions => '指示';

  @override
  String get botsInstructionsHint => 'どのように振る舞うか';

  @override
  String get botsColor => 'カラー';

  @override
  String get botsUsage => '使用量';

  @override
  String get botsUsageScanning => '過去のチャットを集計中です。完了すると数値が反映されます。';

  @override
  String get botsUsageRefresh => '更新';

  @override
  String get botsToday => '直近 24時間';

  @override
  String get botsLastWeek => '直近 7日間';

  @override
  String get botsLastMonth => '直近 30日間';

  @override
  String botsMonthCalls(int count) {
    return '直近 30日間 · $count回呼び出し';
  }

  @override
  String get botsFullRecord => '詳細ログ';

  @override
  String get botsEveryToolCall => 'すべてのツール呼び出し';

  @override
  String get botsUnsetMain => 'メイン Bot を解除';

  @override
  String get botsSetMain => 'メイン Bot に設定';

  @override
  String get botsDeleteBot => 'Bot を削除';

  @override
  String get botsEffortOff => '思考なし';

  @override
  String get botsEffortMinimal => '最小';

  @override
  String get botsEffortLow => '低';

  @override
  String get botsEffortMedium => '中';

  @override
  String get botsEffortHigh => '高';

  @override
  String get botsEffortMax => '最大';

  @override
  String botsNamedRecord(String name) {
    return '$name · 詳細ログ';
  }

  @override
  String get botsOrganizingNotes => 'メモを整理中';

  @override
  String get botsToolRun => 'コマンド実行';

  @override
  String get botsToolRead => 'ファイル閲覧';

  @override
  String get botsToolEdit => 'ファイル編集';

  @override
  String get botsToolSearch => 'Web 検索';

  @override
  String get botsToolBrowse => 'Web 閲覧';

  @override
  String get botsToolMessage => '他の Bot に連絡';

  @override
  String get botsToolGroup => 'グループで相談';

  @override
  String get botsToolMemory => 'メモリを整理';

  @override
  String get botsToolRecall => '履歴を確認';

  @override
  String get botsToolTeam => 'チームを調整';

  @override
  String get botsToolAsk => 'あなたに質問';

  @override
  String get botsToolWork => '作業';

  @override
  String get botsJustNow => 'たった今';

  @override
  String botsCountHundredMillion(String value) {
    return '$value億';
  }

  @override
  String botsCountTenThousand(String value) {
    return '$value万';
  }

  @override
  String get botsModelNotSelected => '未選択';

  @override
  String botsYourPreview(String preview) {
    return 'あなた：$preview';
  }

  @override
  String botsEventWorking(String name) {
    return '$name が作業を開始しました';
  }

  @override
  String botsEventApproval(String name) {
    return '$name が承認を待っています';
  }

  @override
  String botsEventDone(String name) {
    return '$name が作業を完了しました';
  }

  @override
  String botsEventStopped(String name) {
    return '$name の作業を停止しました';
  }

  @override
  String botsEventFailed(String name) {
    return '$name が応答できませんでした';
  }

  @override
  String botsEventMissed(String name) {
    return '$name から時間内に応答がありませんでした';
  }

  @override
  String botsEventLookup(String name) {
    return '$name が自分のチャット履歴を確認しました';
  }

  @override
  String botsEventLookupQuery(String name, String query) {
    return '$name がチャット履歴から「$query」を検索しました';
  }

  @override
  String botsEventResumed(String name) {
    return '$name が再起動後に作業を再開しました';
  }

  @override
  String botsEventCut(String name) {
    return '$name は再度の再起動で中断され停止しました';
  }

  @override
  String get botsAutomation => '定期タスク';

  @override
  String botsAutomationText(String text) {
    return '定期タスク：$text';
  }

  @override
  String get botsOtherBot => '他の Bot';

  @override
  String botsMessageFrom(String name) {
    return '$name からのメッセージ';
  }

  @override
  String botsEventReplied(String name) {
    return '$name が返信しました';
  }

  @override
  String get botsGroupReplied => 'グループに返信がありました';

  @override
  String botsNamedGroupReplied(String name) {
    return '「$name」に返信がありました';
  }

  @override
  String botsEventCalledStop(String name) {
    return '$name が作業を停止しました';
  }

  @override
  String get botsChooseMember => 'メンバーを選択';

  @override
  String get botsMentionMember => 'メンバーをメンション';

  @override
  String get botsRelayUnavailable => '中継接続では Bot を利用できません';

  @override
  String get botsUseSsh => 'このパソコンへ SSH 接続すると利用できます';

  @override
  String get botsTeamLoadFailed => 'Bot チームを読み込めませんでした';

  @override
  String botsBotCount(int count) {
    return 'Bot $count体';
  }

  @override
  String botsRoomCount(int count) {
    return 'グループチャット $count件';
  }

  @override
  String get botsNewBot => '新規 Bot';

  @override
  String get botsGroupChat => 'グループチャット';

  @override
  String get botsNewGroup => '新規グループ';

  @override
  String get botsDuplicateCreated => '複製しました。まもなく一覧に表示されます。';

  @override
  String get botsDuplicate => 'Bot を複製';

  @override
  String get botsDuplicateHint => '設定を引き継ぎ、チャットとメモリを新規作成';

  @override
  String botsDuplicateNamed(String name) {
    return '$name を複製しますか？';
  }

  @override
  String get botsDuplicateBody => '役割・指示・モデルを引き継ぎ、会話と記憶は最初からです。最初に挨拶を送ります。';

  @override
  String get botsChooseModelStart => 'モデルを選んで開始';

  @override
  String get botsNoChats => 'チャットはまだありません';

  @override
  String botsUnreadCount(int count) {
    return '未読 $count件';
  }

  @override
  String get botsMainTag => 'メイン';

  @override
  String get botsMemberNeedsApproval => '承認待ちのメンバーがいます';

  @override
  String botsNamedWorking(String name) {
    return '$name が作業中';
  }

  @override
  String botsNamesWorking(String names) {
    return '$names が作業中';
  }

  @override
  String botsMemberCount(int count) {
    return 'メンバー $count名';
  }

  @override
  String get botsInstall => 'DS Bot をインストール';

  @override
  String get botsInstallDescription => 'それぞれ独自のメモリと役割を持つ常駐 Bot チーム';

  @override
  String get botsInstalling => 'インストール中';

  @override
  String get botsMemory => 'メモリ';

  @override
  String get botsEditMemory => 'メモリを編集';

  @override
  String get botsAddMemory => 'メモリを追加';

  @override
  String get botsMemoryReplyExample => '例：返信はなるべく簡潔に';

  @override
  String get botsMemoryDraftExample => '例：金曜までに初稿を提出';

  @override
  String botsMemoryCount(int count) {
    return 'メモリ · $count';
  }

  @override
  String get botsMemoryReadFailed => 'メモリを読み込めませんでした';

  @override
  String get botsSummary => '概要';

  @override
  String get botsNoMemory => 'メモリはまだありません';

  @override
  String get botsTeam => 'チーム';

  @override
  String get botsSelf => '自分';

  @override
  String get botsWrittenByYou => 'あなたが記入';

  @override
  String get botsNameRequired => '名前を入力してください';

  @override
  String get botsRoleHint => '何をするか一言で記入';

  @override
  String get botsNewInstructionsHint => '進め方や注意してほしい点を記入';

  @override
  String get botsAppearance => '外観';

  @override
  String get botsCreating => '作成中';

  @override
  String get botsGroupNameOptional => 'グループ名（任意）';

  @override
  String botsMembersSelected(int count) {
    return 'メンバー · $count名選択済み';
  }

  @override
  String get botsPickTwoBots => 'Bot を2体以上選択してください';

  @override
  String get botsFullText => '全文';

  @override
  String botsTextPartial(String count) {
    return '先頭 $count文字のみ表示';
  }

  @override
  String get botsTextCompletenessUnknown => '全文かどうか確認できませんでした';

  @override
  String get botsRoomGone => 'このグループチャットはもう存在しません';

  @override
  String botsNamedSpeaking(String name) {
    return '$name が発言中';
  }

  @override
  String botsNamedActivity(String name, String activity) {
    return '$name：$activity';
  }

  @override
  String get botsWorking => '作業中';

  @override
  String get botsDiscussing => '議論中';

  @override
  String get botsTyping => '入力中';

  @override
  String get botsGroupComposerHint => '全員にメッセージを送る…';

  @override
  String get botsDecline => '拒否';

  @override
  String get botsAllowOnce => '今回のみ許可';

  @override
  String get botsPrivateChat => '個別チャット';

  @override
  String get botsSetAdmin => '管理者に設定';

  @override
  String get botsRemoveMember => 'グループから外す';

  @override
  String get botsDeleteRoomBody => 'グループの履歴は残り、グループメモリはアーカイブに移動します。';

  @override
  String botsNamedAdmin(String name) {
    return '管理者 $name';
  }

  @override
  String botsRoomWorkingCount(int count) {
    return '$count名が作業中';
  }

  @override
  String botsMembersCountTitle(int count) {
    return 'メンバー · $count';
  }

  @override
  String get botsStopMember => '停止';

  @override
  String get botsAddMember => 'メンバーを追加';

  @override
  String get botsWhoAnswers => '最初に回答するメンバー';

  @override
  String get botsAdminFirst => '管理者が先頭';

  @override
  String get botsEveryoneInTurn => '全員が順番に回答';

  @override
  String get botsGroupName => 'グループ名';

  @override
  String get botsGroupNotice => 'グループのお知らせ';

  @override
  String get botsGroupNoticeHint => '各メンバーが発言前に毎回確認します';

  @override
  String get botsDeleteGroup => 'グループを削除';

  @override
  String get botsDiscardTitle => '変更を破棄しますか？';

  @override
  String get botsKeepEditing => '編集を続ける';

  @override
  String get botsDiscard => '破棄';

  @override
  String get botsProgress => '進捗';

  @override
  String get botsGlyphRun => '実行';

  @override
  String get botsGlyphJobOutput => 'バックグラウンドタスク一覧';

  @override
  String get botsGlyphJobs => 'バックグラウンドタスク';

  @override
  String get botsGlyphStopJob => 'バックグラウンドタスクを停止';

  @override
  String get botsGlyphRead => '読み取り';

  @override
  String get botsGlyphImage => '画像を見る';

  @override
  String get botsGlyphDeliver => 'ファイルを渡す';

  @override
  String get botsGlyphWrite => '書き込み';

  @override
  String get botsGlyphSearch => '検索';

  @override
  String get botsGlyphFindFiles => 'ファイル検索';

  @override
  String get botsGlyphOpenWeb => 'Web ページを開く';

  @override
  String get botsGlyphMessageAgent => 'サブエージェントへ送信';

  @override
  String get botsGlyphInterruptAgent => 'サブエージェントを中断';

  @override
  String get botsGlyphListModels => 'サブエージェントモデル一覧';

  @override
  String get botsGlyphWorkflow => 'ワークフロー';

  @override
  String get botsGlyphLoop => 'ループタスク';

  @override
  String get botsGlyphSkill => 'スキルを使用';

  @override
  String get botsGlyphTodo => 'To-Do を更新';

  @override
  String get botsGlyphSetGoal => '目標を設定';

  @override
  String get botsGlyphViewGoal => '目標を確認';

  @override
  String get botsGlyphUpdateGoal => '目標を更新';

  @override
  String get botsGlyphAsk => '質問';

  @override
  String get botsCommunityEmpty => 'コンテンツはまだありません';

  @override
  String get botsCommunityGroups => 'コミュニティグループ';

  @override
  String get botsCommunity => 'コミュニティ';

  @override
  String get botsForum => 'フォーラム';

  @override
  String get botsForumSubtitle => '質問・共有・仲間探し';

  @override
  String get botsProjectHome => 'DSH Go プロジェクトホーム';

  @override
  String get botsOpenSource => 'オープンソースプロジェクト';

  @override
  String get botsPluginCatalogFailed => 'プラグインカタログを開けませんでした';

  @override
  String get botsTapRetry => 'タップして再試行';

  @override
  String get botsFeaturedPlugins => '注目のプラグイン';

  @override
  String botsPluginSource(String source) {
    return 'プラグイン情報の提供元：$source';
  }

  @override
  String get botsPromptIdeas => '活用アイデア';

  @override
  String get botsUpdates => '更新情報';

  @override
  String get botsLink => 'リンク';

  @override
  String botsLinkOpenFailed(String host) {
    return '$host を開けませんでした';
  }

  @override
  String botsYearMonth(int year, String month) {
    return '$year年$month月';
  }

  @override
  String get botsCopyGroupNumber => 'グループ番号をコピー';

  @override
  String botsQrCodeLabel(String title) {
    return '$title QR コード';
  }

  @override
  String get botsFiles => 'ファイル';

  @override
  String get botsEmptyCell => '（空）';

  @override
  String botsYesterdayTime(String time) {
    return '昨日 $time';
  }

  @override
  String get botsOutsideWorkspace => 'ワークスペース外';

  @override
  String get botsNotFolder => 'フォルダではありません';

  @override
  String get botsChatNotFound => 'このチャットが見つかりません';

  @override
  String get botsBrowseUnsupported => 'この接続はファイル閲覧に対応していません';

  @override
  String get botsWorkspace => 'ワークスペース';

  @override
  String get botsSearchFiles => 'ファイルを検索';

  @override
  String get botsGoUp => '上の階層へ';

  @override
  String get botsEmptyFolder => '空のフォルダ';

  @override
  String botsFileCount(int count) {
    return '$count個のファイル';
  }

  @override
  String botsTruncatedItems(int count) {
    return '先頭 $count件のみ表示しています';
  }

  @override
  String get botsMoreActions => 'その他の操作';

  @override
  String get botsSearchFailed => '検索できませんでした';

  @override
  String get botsNoResults => '見つかりませんでした';

  @override
  String get botsCopyPath => 'パスをコピー';

  @override
  String get botsPetOutsideApp => 'アプリ外に表示';

  @override
  String get botsPetNotAuthorized => '未許可';

  @override
  String get botsPetDisplayWhen => '表示タイミング';

  @override
  String get botsPetWhenActive => '稼働中のみ表示';

  @override
  String get botsPetAlways => '常に表示';

  @override
  String get botsPetScreenshotHere => 'スクリーンショットを今の会話に追加';

  @override
  String get botsPetScreenshotHereHint => 'スクリーンショットを現在の会話の下書きに入れます（自動送信なし）';

  @override
  String get botsPetOverlayOpacity => 'フローティングペットの不透明度';

  @override
  String get botsPetFadeIdle => '待機時に薄く表示';

  @override
  String get botsPetFadeIdleHint => '何もないときはペットとコンパニオンを少し薄くし、画面の邪魔を減らします';

  @override
  String get botsPetOverlayShows => 'フローティングウィンドウに表示';

  @override
  String get botsPetOverlayPixel => 'ピクセルペット';

  @override
  String get botsPetOverlayCompanion => 'ルームのコンパニオン';

  @override
  String botsPetOverlayCompanionNamed(String name) {
    return 'ルームの $name';
  }

  @override
  String get botsPetOverlayNoPack => '先にコンパニオンルームでキャラクターを招待してください';

  @override
  String get botsPetOverlayPackBroken => 'キャラクターパックが不完全です。コンパニオンルームで再インポートしてください';

  @override
  String get botsPetOverlayUnavailable => 'この端末では現在コンパニオンを表示できません';

  @override
  String get botsPetOverlayCompanionHint => 'タップでふれあい、ダブルタップで会話を開きます。ドット絵のペットより電池を使います。';

  @override
  String get botsPetOverlayLoading => 'コンパニオンを呼び出し中…';

  @override
  String get botsPetOverlayFallback => 'コンパニオンを呼び出せなかったため、ピクセルペットを表示しています';

  @override
  String get botsPetOverlayFraming => '表示範囲';

  @override
  String get botsPetOverlayFramingFull => '全身';

  @override
  String get botsPetOverlayFramingHalf => '上半身';

  @override
  String get botsPetOverlayFramingHint => '表示範囲を変えるとキャラクターを再読み込みします';

  @override
  String get botsPetSwitchDisabled => 'スイッチが押せない場合';

  @override
  String get botsPetRestrictedSettings => '制限付き設定を許可';

  @override
  String get botsPetHiddenToday => '今日は非表示';

  @override
  String get botsPetRestore => '復元';

  @override
  String get botsPetChange => 'ペットを変更';

  @override
  String get botsPetHideHour => '1時間隠す';

  @override
  String get botsPetSettings => 'ペット設定';

  @override
  String get botsPetDeepy => 'Deepy';

  @override
  String get botsPetWhaleGirl => 'クジラ娘';

  @override
  String get botsPetPinkFish => 'ピンクの魚';

  @override
  String get botsPetNone => '表示しない';

  @override
  String get botsPets => 'ペット';

  @override
  String get botsPetSource => 'DSH-TUI より';

  @override
  String get botsPetImport => 'インポート';

  @override
  String get botsPetImportHint => 'pack.json と PNG のスプライトを含む zip を選びます。長押しで削除できます。';

  @override
  String get botsPetMake => 'AI にペットを作ってもらう';

  @override
  String get botsPetMakeSubtitle => 'GIF・スタンプ・テーマからペットパックを作成';

  @override
  String botsPetImportDone(String name) {
    return '「$name」がやって来ました';
  }

  @override
  String botsPetCodexTitle(String name) {
    return '「$name」は Codex ペットから変換されました';
  }

  @override
  String get botsPetCodexBody => 'ほとんどは元のまま引き継がれますが、一部挙動が異なります：';

  @override
  String get botsPetCodexOk => '了解';

  @override
  String get botsPetCodexLoops => '動作は状態が変わるまで繰り返します';

  @override
  String get botsPetCodexRoamLeft => '左歩きは右歩きの行を左右反転して使用します';

  @override
  String get botsPetCodexDrag => 'ドラッグ中は常に右向きの行を使用します';

  @override
  String get botsPetCodexSleep => '睡眠時は待機の1フレーム目を表示します';

  @override
  String get botsPetCodexLook => '各方向を見るコマは使用されません';

  @override
  String get botsPetCodexWebp => 'WebP 画像は PNG に変換されました';

  @override
  String get botsPetCodexCustomTracks => 'カスタムモーション行はいずれの状態にも紐付けられません';

  @override
  String get botsPetCodexFps => 'フレームレートはミリ秒単位で丸められました';

  @override
  String get botsPetCodexOneShot => '1回再生モーションの終了後の遷移先は DSH 側で決まります';

  @override
  String get botsPetCodexMissingAuthor => 'パックに作者名が記載されていません';

  @override
  String get botsPetCodexMissingLicense => 'パックにライセンスが記載されていません';

  @override
  String get botsPetCodexMissingSource => 'パックに出典が記載されていません';

  @override
  String botsPetImportReplaced(String name) {
    return '「$name」を新しいパックに更新しました';
  }

  @override
  String get botsPetImportNotZip => 'zip ファイルではありません';

  @override
  String get botsPetImportNoPack => 'zip 内に pack.json が見つかりません';

  @override
  String botsPetImportBadPack(String detail) {
    return 'pack.json に問題があります：$detail';
  }

  @override
  String botsPetImportMissingSheet(String name) {
    return 'zip にスプライトシート $name が含まれていません';
  }

  @override
  String botsPetImportBadSheet(String name) {
    return 'スプライト画像が正しくありません：$name（PNG、各辺 4096 px まで）';
  }

  @override
  String get botsPetImportTooLarge => 'このペットパックは大きすぎます';

  @override
  String get botsPetImportStorage => '端末に保存できませんでした。もう一度お試しください';

  @override
  String botsPetRemoveTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get botsPetRemoveBody => '削除しても後から再インポートできます。';

  @override
  String botsPetRemoveFailed(String name) {
    return '「$name」を削除できませんでした。もう一度お試しください';
  }

  @override
  String get botsPetSize => 'サイズ';

  @override
  String get botsPetCustomSize => 'カスタムサイズ';

  @override
  String get botsPetQuiet => '静かモード';

  @override
  String get botsPetQuietSubtitle => 'アニメーションのみ表示し、吹き出しを出さない';

  @override
  String get botsPetShowNow => '今すぐ表示';

  @override
  String botsPetHiddenUntil(String time) {
    return '$time まで非表示';
  }

  @override
  String get botsKeyEsc => 'Esc を送信';

  @override
  String get botsKeyTab => 'Tab を送信';

  @override
  String get botsKeyLeft => '左';

  @override
  String get botsKeyUp => '上';

  @override
  String get botsKeyDown => '下';

  @override
  String get botsKeyRight => '右';

  @override
  String get botsKeyPipe => 'パイプ';

  @override
  String get botsKeyTilde => 'チルダ';

  @override
  String get botsKeySlash => 'スラッシュ';

  @override
  String get botsKeyDash => 'ハイフン';

  @override
  String get botsTerminal => 'ターミナル';

  @override
  String get botsTerminalShowKeyboard => 'キーボードを表示';

  @override
  String get botsTerminalRename => 'ターミナル名を変更';

  @override
  String get botsTerminalName => 'ターミナル名';

  @override
  String get botsTerminalRenameFailed => '名前を変更できませんでした';

  @override
  String botsTerminalCloseNamed(String title) {
    return '「$title」を閉じますか？';
  }

  @override
  String get botsTerminalCloseBody => '中で動作しているプロセスは終了します';

  @override
  String get botsTerminalUnsupported => 'この接続ではターミナルを利用できません';

  @override
  String get botsTerminalSupportedHosts => 'この端末、SSH ホスト、または Remote パソコンで利用できます';

  @override
  String get botsTerminalOpening => 'ターミナルを開いています…';

  @override
  String get botsTerminalNone => '開いているターミナルはありません';

  @override
  String get botsTerminalNew => '新しいターミナル';

  @override
  String get botsTerminalClose => 'ターミナルを閉じる';

  @override
  String get botsTerminalChooseShell => 'シェルを選択';

  @override
  String get botsTerminalShellFailed => 'シェル一覧を読み込めませんでした';

  @override
  String get botsTerminalReading => '読み込み中…';

  @override
  String get botsTerminalDefaultShell => 'デフォルトシェル';

  @override
  String get botsTerminalOtherDevice => '別の端末が入力中です';

  @override
  String get botsTerminalTakeOver => '引き継ぐ';

  @override
  String get botsTerminalStarting => '起動中…';

  @override
  String get botsTerminalConnecting => '接続中…';

  @override
  String get botsTerminalDisconnected => '切断されました';

  @override
  String get botsTerminalReconnect => '再接続';

  @override
  String get botsTerminalEnded => '終了しました';

  @override
  String botsTerminalExitCode(int code) {
    return '終了 · 終了コード $code';
  }

  @override
  String get botsTerminalGone => 'このターミナルはもう存在しません';

  @override
  String get botsTerminalLimit => '使っていないターミナルを先に閉じてください';

  @override
  String get botsToolWorkingRun => 'コマンドを実行中';

  @override
  String botsToolApprovalRun(String name) {
    return '$name がコマンド実行の許可を求めています';
  }

  @override
  String get botsToolWorkingRead => 'ファイルを閲覧中';

  @override
  String botsToolApprovalRead(String name) {
    return '$name がファイル閲覧の許可を求めています';
  }

  @override
  String get botsToolWorkingEdit => 'ファイルを編集中';

  @override
  String botsToolApprovalEdit(String name) {
    return '$name がファイル編集の許可を求めています';
  }

  @override
  String get botsToolWorkingSearch => 'Web を検索中';

  @override
  String botsToolApprovalSearch(String name) {
    return '$name が Web 検索の許可を求めています';
  }

  @override
  String get botsToolWorkingBrowse => 'Web ページを閲覧中';

  @override
  String botsToolApprovalBrowse(String name) {
    return '$name が Web 閲覧の許可を求めています';
  }

  @override
  String get botsToolWorkingMessage => '他の Bot に連絡中';

  @override
  String botsToolApprovalMessage(String name) {
    return '$name が他の Bot への連絡の許可を求めています';
  }

  @override
  String get botsToolWorkingGroup => 'グループで相談中';

  @override
  String botsToolApprovalGroup(String name) {
    return '$name がグループ相談の許可を求めています';
  }

  @override
  String get botsToolWorkingMemory => 'メモリを整理中';

  @override
  String botsToolApprovalMemory(String name) {
    return '$name がメモリ整理の許可を求めています';
  }

  @override
  String get botsToolWorkingRecall => '履歴を確認中';

  @override
  String botsToolApprovalRecall(String name) {
    return '$name が履歴確認の許可を求めています';
  }

  @override
  String get botsToolWorkingTeam => 'チームを調整中';

  @override
  String botsToolApprovalTeam(String name) {
    return '$name がチーム調整の許可を求めています';
  }

  @override
  String get botsToolWorkingAsk => '質問を準備中';

  @override
  String botsToolApprovalAsk(String name) {
    return '$name が質問の許可を求めています';
  }

  @override
  String get botsToolWorkingWork => '作業中';

  @override
  String botsToolApprovalWork(String name) {
    return '$name が作業の許可を求めています';
  }

  @override
  String get botsEveryone => '全員';

  @override
  String get botsListSeparator => '、';

  @override
  String get botsNameSeparator => '、';

  @override
  String get botsGlyphSubagent => 'サブエージェント';

  @override
  String get botsGlyphWebSearch => 'Web 検索';

  @override
  String botsSenderPreview(String name, String preview) {
    return '$name：$preview';
  }

  @override
  String botsAgentSemantics(String title, String state) {
    return '$title、$state';
  }

  @override
  String botsViewMetric(Object label, Object value) {
    return '$label：$value';
  }

  @override
  String get botsEffortXhigh => '超高';

  @override
  String get botsRelayLimit => 'Bot 相互呼び出し上限';

  @override
  String get botsRelayLimitHint => 'Bot 同士の呼び出しがこの回数で一時停止します。あなたが発言すると数え直します。';

  @override
  String botsRelayLimitDefault(int count) {
    return 'デフォルト：$count';
  }

  @override
  String get botsRelayLimitInvalid => '1〜200 の整数を入力してください';

  @override
  String get botsRelayLimitRestore => 'デフォルトに戻す';

  @override
  String get botsRelayLimitConnectionChanged => '接続が変わりました。このシートを閉じて開き直してください。';

  @override
  String get botsMobileUnsupportedTitle => 'DS Bot はまだモバイル未対応です';

  @override
  String get botsMobileApiRequired => '今のところ DSH Web でご利用ください';

  @override
  String get botsMobileApiMissing => 'モバイル未対応のため、今のところ DSH Web でご利用ください';

  @override
  String get botsCreationConnectionChanged => '接続が変わりました。この画面を開き直してください。';

  @override
  String get botsTeamModeOff => 'このチャットではチームモードがオフです';

  @override
  String get botsTeamModeHint => 'メインのエージェントが仲間を集め、タスクボードを共有します';

  @override
  String get botsTeamModeKept => 'これまでの仲間とタスクは残っています。';

  @override
  String get botsTeamModeOn => 'チームモードをオンにする';

  @override
  String get botsTeamModeTurnOff => 'チームモードをオフにする';

  @override
  String get botsTeamModeOffDone => 'チームモードをオフにしました（仲間とタスクは保持されます）';

  @override
  String get botsTeamModeFailed => '切り替えできませんでした。もう一度お試しください';

  @override
  String get botsTeamModeUnsupported => 'この接続ではまだチームモードを切り替えられません';

  @override
  String get botsPetAnimateIdle => '待機アニメをループ';

  @override
  String get botsPetAnimateIdleHint => '待機アニメを再生し続けます。電池を多く使います';

  @override
  String get botsPetOverlayPowerSave => '省電力モード中はドット絵のペットを表示します';

  @override
  String get botsPetOverlayTimeout => 'パートナーの読み込みがタイムアウトしました。今はドット絵のペットを表示しています。もう一度試せます。';

  @override
  String get botsPetOverlayGraphics => '描画に失敗したため、ドット絵のペットを表示中。システムの WebView を更新してお試しください。';

  @override
  String get botsPetTapAsk => 'フローティングペットをタップして質問';

  @override
  String get botsPetTapAskHint => '1 回タップで質問欄、ダブルタップで会話を開きます。';

  @override
  String get botsPetAppShortcuts => 'アプリのショートカット';

  @override
  String get botsPetAppShortcutsHint => 'ペットを長押しすると出るアプリ';

  @override
  String get botsPetOverlayStorageFailed => '現在、パートナーのデータを読み取れません。';

  @override
  String get botsPetOverlayPageFailed => 'パートナーのページを開けませんでした。';

  @override
  String get botsPetOverlayChannelFailed => '現在、フローティングウィンドウのサービスに接続できません。';

  @override
  String get botsPetMotionPreview => '動きのプレビュー';

  @override
  String get botsPetMotionJuggling => 'マルチタスク';

  @override
  String get botsPetMotionSweeping => '掃除';

  @override
  String get botsPetMotionNotification => '通知';

  @override
  String get botsPetMotionAttention => '注目を集める';

  @override
  String get botsPetMotionError => 'エラー';

  @override
  String get botsPetMotionCarrying => '運搬';

  @override
  String get botsPetMotionSleeping => '睡眠';

  @override
  String get botsPetMotionWaking => '目覚め';

  @override
  String get botsPetMotionRoam => 'お散歩';

  @override
  String get botsPetMotionDocked => '画面の端';

  @override
  String get botsPetMotionReaction => 'タッチへの反応';

  @override
  String get botsPetMotionDrag => 'ドラッグ';

  @override
  String get botsPetMotionFailed => '動きを読み込めませんでした';

  @override
  String get botsPetAutoTuck => '待機中に自動で端に寄せる';

  @override
  String get botsPetAutoTuckHint => '30 秒操作がないと画面端に隠れます';

  @override
  String botsBatchTooLarge(String size) {
    return '上限 $size を超えた分は追加していません。';
  }

  @override
  String get botsPetFollowHost => 'ホストの指定に合わせてペットを選ぶ';

  @override
  String botsPetFollowHostHint(String id) {
    return 'ホスト指定のペット（$id）に合わせます。手動で選ぶとオフになります';
  }

  @override
  String get brandXiaomi => 'Xiaomi / Redmi';

  @override
  String get brandHuawei => 'Huawei';

  @override
  String get brandHonor => 'Honor';

  @override
  String get brandOppo => 'OPPO / OnePlus / realme';

  @override
  String get brandSamsung => 'Samsung';

  @override
  String get brandVivoOs => 'vivo / iQOO（OriginOS）';

  @override
  String get brandXiaomiOs => 'Xiaomi / Redmi（HyperOS、MIUI）';

  @override
  String get brandHuaweiOs => 'Huawei / Honor（HarmonyOS、MagicOS）';

  @override
  String get brandOppoOs => 'OPPO / OnePlus / realme（ColorOS）';

  @override
  String get brandSamsungOs => 'Samsung（One UI）';

  @override
  String get brandZhihu => 'Zhihu';

  @override
  String get catalogCurrentChat => '現在のチャット';

  @override
  String get catalogChatDetails => 'チャットの詳細';

  @override
  String get catalogChatDetailsSummary => '履歴・変更・進捗';

  @override
  String get catalogArtifacts => '出力ファイル';

  @override
  String get catalogArtifactsSummary => 'プレビュー・共有・保存';

  @override
  String get catalogFiles => 'ファイル';

  @override
  String get catalogFilesSummary => '閲覧とプレビュー';

  @override
  String get catalogTerminal => 'ターミナル';

  @override
  String get catalogTerminalSummary => 'ワークスペースのターミナル';

  @override
  String get catalogExport => 'チャットログをエクスポート';

  @override
  String get catalogExportSummary => 'ZIPにまとめる';

  @override
  String get catalogJobs => 'バックグラウンドタスク';

  @override
  String get catalogJobsSummary => '出力の確認・停止';

  @override
  String get catalogPlanGoal => '計画と目標';

  @override
  String get catalogPlanGoalSummary => '目標・計画・ToDo';

  @override
  String get catalogSkills => 'スキル';

  @override
  String get catalogSkillsSummary => 'チャットでスキルを使う';

  @override
  String get catalogSubagents => 'サブエージェント';

  @override
  String get catalogSubagentsSummary => '系統と状態・タップしてチャットを続行';

  @override
  String get catalogReference => 'ファイルやチャットを参照';

  @override
  String get catalogReferenceSummary => '入力欄で @ を使って参照';

  @override
  String get catalogAutomationSection => '自動化';

  @override
  String get catalogSchedules => '自動化タスク';

  @override
  String get catalogSchedulesSummary => '日時指定と定期実行タスク';

  @override
  String get catalogPermission => '権限';

  @override
  String get catalogPermissionSummary => '実行前に確認する条件を設定';

  @override
  String get catalogAgentPresets => 'エージェントプリセット';

  @override
  String get catalogModels => 'モデル';

  @override
  String get catalogModelsSummary => 'サブスクリプションとカスタム接続先';

  @override
  String get catalogPlugins => 'プラグイン';

  @override
  String get catalogPluginsSummary => 'インストール済みとプラグインマーケット';

  @override
  String get catalogCordisSummary => 'プラグインが作成した動的パネル';

  @override
  String get catalogAgentTeam => 'エージェントチーム';

  @override
  String get catalogAgentTeamSummary => 'メンバー・タスクボード・メッセージ';

  @override
  String get catalogCotTranslation => '思考プロセスの翻訳';

  @override
  String get catalogCotTranslationSummary => '思考を展開して「翻訳」をタップ';

  @override
  String get catalogVoiceInput => '音声入力';

  @override
  String get catalogVoiceInputSummary => '入力欄のマイク';

  @override
  String get catalogCommunitySharingSection => 'コミュニティと共有';

  @override
  String get catalogForum => 'フォーラム';

  @override
  String get catalogForumSummary => '質問・共有・仲間探し';

  @override
  String get catalogCommunity => 'コミュニティ';

  @override
  String get catalogCommunitySummary => '注目投稿と交流グループ';

  @override
  String get catalogBotSummary => 'Botチームとグループチャット';

  @override
  String get catalogShareProfile => '設定を共有';

  @override
  String get catalogShareProfileSummary => 'プラグイン・設定・スキル';

  @override
  String get catalogSearch => 'チャットを検索';

  @override
  String get catalogSearchSummary => 'タイトルや本文から検索';

  @override
  String get catalogWorkspaces => 'ワークスペース';

  @override
  String get catalogWorkspacesSummary => 'フォルダの追加と切り替え';

  @override
  String get catalogRemoteSummary => 'パソコンやサーバーに接続';

  @override
  String get catalogPhoneControl => 'スマホ操作';

  @override
  String get catalogPhoneControlSummary => '画面を見て操作を代行';

  @override
  String get catalogWebSummary => 'DSH公式インターフェース';

  @override
  String get catalogPluginPanel => 'プラグインパネル';

  @override
  String get catalogHostPluginMissing => 'このホストにはこのプラグインがありません';

  @override
  String get catalogAllFeatures => 'すべての機能';

  @override
  String get catalogAllFeaturesSubtitle => 'Web版の機能もすべてここにあります';

  @override
  String get catalogOpenChatFirst => '先にチャットを開いてください';

  @override
  String get catalogNoOpenChat => '開いているチャットがありません';

  @override
  String get catalogOpenChat => '現在開いているチャット';

  @override
  String get catalogOpenOrCreateChat => '先にチャットを開くか新しく作成してください';

  @override
  String get catalogCordisHostClient => 'バックエンドと画面';

  @override
  String get catalogCordisHostOnly => 'バックエンドのみ';

  @override
  String get catalogCordisClientOnly => '画面のみ';

  @override
  String get catalogCordisPluginGone => 'プラグインはすでに存在しません';

  @override
  String get catalogCordisStopFailed => '停止できませんでした';

  @override
  String get catalogCordisRemoveOne => '停止して削除します。';

  @override
  String get catalogCordisRemove => '削除';

  @override
  String get catalogCordisRemoved => '削除しました';

  @override
  String get catalogCordisRemoveFailed => '削除できませんでした';

  @override
  String get catalogCordisChat => '所属チャット';

  @override
  String get catalogCordisMakeup => '構成';

  @override
  String get catalogCordisStopping => '停止中…';

  @override
  String get catalogCordisRemoving => '削除中…';

  @override
  String get catalogSeatGone => 'プラグインは利用できなくなりました';

  @override
  String catalogCordisRemoveTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String catalogCordisRemoveVersions(int versions) {
    return '停止して全$versions個のバージョンを削除します。';
  }

  @override
  String catalogCordisVersionCount(int count) {
    return '$count個';
  }

  @override
  String get catalogToolsSection => 'ツール';

  @override
  String get catalogAllSettings => 'すべての設定';

  @override
  String get diagnosticsForAi => 'AIに診断を見せる';

  @override
  String get diagnosticsForAiHint => '環境スナップショットをエンジンに書き出し、AIが直接読めるようにします';

  @override
  String get diagnosticsForAiDone => '診断を書き出しました。AIに「診断を確認して」と伝えてください';

  @override
  String get diagnosticsForAiFailed => '書き込めませんでした：ローカルランタイムがまだインストールされていません';

  @override
  String get catalogSearchFeatures => '機能を検索';

  @override
  String get catalogNoFeaturesFound => '該当する機能がありません';

  @override
  String get catalogArtifactsAlias => '成果物';

  @override
  String get catalogDshChatOnly => 'この機能を使うには DSH のチャットを開いてください';

  @override
  String get chatBackgroundTaskNotice => 'バックグラウンドタスク通知';

  @override
  String get chatBackgroundTaskMessage => 'バックグラウンドタスクメッセージ';

  @override
  String chatHeaderJobs(int count) {
    return 'バックグラウンドタスク $count件';
  }

  @override
  String get chatDeclineQuestion => 'スキップ';

  @override
  String get chatChats => 'チャット一覧';

  @override
  String get chatViewChatDetails => 'チャット詳細を見る';

  @override
  String get chatUnsent => '未送信';

  @override
  String get chatFailedSubmission => '未送信 · 入力を保持';

  @override
  String get chatDiscardSubmission => '破棄';

  @override
  String get chatDiscardSubmissionTitle => 'この未送信メッセージを破棄しますか？';

  @override
  String get chatDiscardSubmissionBody => 'この端末のコピーだけを削除します。ホストに届いたメッセージは残ります。';

  @override
  String get chatEditFailedSubmission => '編集して再送';

  @override
  String get chatErrReasoningEffortUnsupported => '現在のモデルはこの推論レベルに対応していません。レベルを調整するかモデルを変更してください';

  @override
  String get chatSteerNextStep => '割り込み指示 · 次のステップで反映';

  @override
  String get chatQueuedAfterTurn => '待機中 · このターン終了後に送信';

  @override
  String get chatSteering => '割り込み指示中';

  @override
  String get chatQueued => '待機中';

  @override
  String get chatStoppingTurn => 'このターンを停止中';

  @override
  String get chatSending => '送信中';

  @override
  String get chatSendNow => '今すぐ送信';

  @override
  String get chatSwitchToSteer => '割り込み指示に切替';

  @override
  String get chatWithdraw => '取り消し';

  @override
  String get chatContinuedInNewChat => '新しいチャットで続行しました';

  @override
  String get chatReadOriginalImageFailed => '元画像を読み込めませんでした。再試行してください';

  @override
  String get chatRegenerateFailed => '再生成に失敗しました';

  @override
  String get chatRegeneratedInNewChat => '回答を再生成中';

  @override
  String get chatRegenerateQueueUnknown => '新しいチャットに待機中のメッセージがあるかもしれません。質問は入力欄に戻しました';

  @override
  String get chatOpenedInNewChatReattach => '送信すると新バージョンとして保存されます。添付ファイルは付け直してください';

  @override
  String get chatOpenedInNewChat => '編集中です。送信すると新バージョンとして保存されます';

  @override
  String chatForkQueuedLeft(String message, int left) {
    return '$message（待機中メッセージ$left件は引き継がれませんでした）';
  }

  @override
  String get chatReturnToOriginal => '元のチャットに戻る';

  @override
  String chatWaitingCount(int count) {
    return '承認待ち $count件';
  }

  @override
  String chatWaitingBackToBottom(int count) {
    return '承認待ち $count件、最下部へ戻る';
  }

  @override
  String get chatBackToBottom => '最下部へ戻る';

  @override
  String get chatCreateFailed => '新しいチャットを作成できませんでした';

  @override
  String chatPresetFallback(String missing, String used) {
    return 'プリセット「$missing」が読み込まれていないため、このチャットは「$used」で開始しました';
  }

  @override
  String chatPresetFallbackNoDefault(String used) {
    return 'デフォルトプリセットが未設定のため、このチャットは「$used」で開始しました';
  }

  @override
  String get chatSendMode => '送信方法';

  @override
  String get chatSteer => '割り込み指示';

  @override
  String get chatSteerHint => '中断せず、AIが次のステップで確認します';

  @override
  String get chatInterruptAndSend => '中断して送信';

  @override
  String get chatInterruptHint => '現在の作業を止め、こちらを優先処理します';

  @override
  String get chatQueue => 'キューに追加';

  @override
  String get chatQueueHint => 'このターン終了後に送信します';

  @override
  String get chatDictateMore => '続けて話す';

  @override
  String get chatDictateMoreHint => '話した内容を下書きに追加します';

  @override
  String chatKeyContextSemantics(String percent) {
    return 'コンテキスト使用率 $percent';
  }

  @override
  String get chatWithdrawnEditable => '取り消しました。編集して再送できます';

  @override
  String get chatWithdrawn => '取り消しました';

  @override
  String chatAttachmentLimit(int count) {
    return '1メッセージあたり最大$count件まで添付できます。複数のメッセージに分けてください。';
  }

  @override
  String get chatAttachmentPermission => '権限が不足しています。システム設定で許可してください';

  @override
  String get chatOpenAttachmentFailed => '添付ファイルを開けませんでした';

  @override
  String get chatReadFailed => '読み込めませんでした';

  @override
  String get chatReadImageFailed => '画像を読み込めませんでした';

  @override
  String get chatOpenChatFirst => '先にチャットを開いてください';

  @override
  String get chatTurnCompleted => 'このターンは完了しました';

  @override
  String get chatTurnError => 'このターンでエラーが発生しました';

  @override
  String get chatAnswerHint => '回答を入力…';

  @override
  String get chatAnswerMode => 'テキストを質問への回答として送信';

  @override
  String get chatMessageMode => '新しいメッセージを送信';

  @override
  String get chatQuestionAnswered => '回答済み';

  @override
  String get chatStarting => '起動中';

  @override
  String get chatConnecting => '接続中';

  @override
  String get chatDisconnected => '切断されました';

  @override
  String get chatReconnecting => '再接続中';

  @override
  String get chatGenerating => '生成中';

  @override
  String get chatGoToSettings => '設定を開く';

  @override
  String get chatListeningEllipsis => '聞き取り中…';

  @override
  String get chatTranscribingEllipsis => '文字起こし中…';

  @override
  String get chatConnectToSend => 'エンジンに接続すると送信できます';

  @override
  String get chatGeneratingSteerHint => '生成中 · そのまま割り込み指示できます';

  @override
  String get chatComposerHint => 'DSHにメッセージを送る…';

  @override
  String get chatStopGenerating => '生成を停止';

  @override
  String get chatVoiceInput => '音声入力';

  @override
  String get chatStopVoiceInput => '音声入力を停止';

  @override
  String get chatGoal => 'ゴール';

  @override
  String get chatGoalActions => 'ゴール操作';

  @override
  String get chatGoalBlocked => 'ブロック中';

  @override
  String chatGoalRoundLimit(int rounds, int max) {
    return '第 $rounds / $max ターン';
  }

  @override
  String chatGoalRound(int rounds) {
    return '第 $rounds ターン';
  }

  @override
  String get chatEditGoal => 'ゴールを編集';

  @override
  String get chatPauseGoal => '一時停止';

  @override
  String get chatPauseGoalHint => '自動進行を一時停止します';

  @override
  String get chatResumeGoal => '再開';

  @override
  String get chatResumeGoalHint => '自動進行を再開します';

  @override
  String get chatClearGoal => 'ゴールをクリア';

  @override
  String get chatGoalHint => 'どんなゴールを達成したいですか？';

  @override
  String get chatClearGoalTitle => 'ゴールをクリアしますか？';

  @override
  String chatTodoCurrent(String content) {
    return '実行中：$content';
  }

  @override
  String chatTodoNext(String content) {
    return '次へ：$content';
  }

  @override
  String get chatTodoAllDone => 'すべて完了';

  @override
  String chatTodoSemantics(String count, String label) {
    return 'ToDo $count、$label';
  }

  @override
  String get chatCollapseTodos => 'リストを折りたたむ';

  @override
  String get chatExpandTodos => 'リストを展開';

  @override
  String chatDockFolded(int count) {
    return '$count件のステータスバーを折りたたみ済み';
  }

  @override
  String get chatDockSpread => '展開';

  @override
  String get chatDockFold => 'ステータスバーを折りたたむ';

  @override
  String get chatDockNext => '次のカード';

  @override
  String get chatDockPrevious => '前のカード';

  @override
  String get chatTodoNotStarted => '未開始';

  @override
  String get chatFile => 'ファイル';

  @override
  String get chatFolder => 'フォルダ';

  @override
  String get chatChat => 'チャット';

  @override
  String get chatSubagent => 'サブエージェント';

  @override
  String get chatRecent => '最近';

  @override
  String get chatMentionSearching => '検索中…';

  @override
  String get chatMentionNoFiles => '一致するファイルがありません';

  @override
  String get chatMentionNoMatches => '一致するファイルやチャットがありません';

  @override
  String get chatQuote => '引用';

  @override
  String get chatOpenFolder => 'フォルダを開く';

  @override
  String get chatJustNow => 'たった今';

  @override
  String chatMentionAgeMinutes(int count) {
    return '$count分';
  }

  @override
  String chatMentionAgeHours(int count) {
    return '$count時間';
  }

  @override
  String chatMentionAgeDays(int count) {
    return '$count日';
  }

  @override
  String chatMentionAgeMonths(int count) {
    return '$countか月';
  }

  @override
  String chatMentionAgeYears(int count) {
    return '$count年';
  }

  @override
  String get chatMermaidChart => 'Mermaid図';

  @override
  String get chatPreview => 'プレビュー';

  @override
  String get chatUnwrapLines => '折り返さない';

  @override
  String get chatWrapLines => '自動折り返し';

  @override
  String get chatAlertNote => '注記';

  @override
  String get chatAlertTip => 'ヒント';

  @override
  String get chatAlertImportant => '重要';

  @override
  String get chatAlertWarning => '警告';

  @override
  String get chatAlertCaution => '注意';

  @override
  String get chatImage => '画像';

  @override
  String get chatImageNotFound => '画像が見つかりません';

  @override
  String get chatImageOffline => 'DSH未接続';

  @override
  String get chatImageTooLarge => '画像サイズが大きすぎます';

  @override
  String get chatImageReadFailed => 'ファイルを読み込めません';

  @override
  String get chatImageDisplayFailed => '表示できません';

  @override
  String get chatImageTapToView => 'タップして表示';

  @override
  String get chatImageTapToRetry => 'タップして再試行';

  @override
  String get chatImageUnsupportedAddress => '非対応のURLです';

  @override
  String get chatMermaidNeedsNetwork => 'ネットワーク接続が必要';

  @override
  String get chatMermaidSyntaxError => '図の構文に誤りがあります';

  @override
  String get chatChartPreview => '図のプレビュー';

  @override
  String get chatCopyCode => 'コードをコピー';

  @override
  String get chatChartClosed => '図を閉じました';

  @override
  String get chatVoiceMicrophoneFailed => 'マイクを開けませんでした';

  @override
  String get chatVoicePermissionOff => 'マイク権限がオフです';

  @override
  String get chatVoicePermissionNeeded => '音声入力にはマイク権限が必要です';

  @override
  String get chatVoiceNotHeard => '聞き取れませんでした。もう一度話してください';

  @override
  String get chatVoiceTranscriptionFailed => '音声を文字起こしできませんでした';

  @override
  String get chatListening => '聞き取り中';

  @override
  String get chatTranscribing => '文字起こし中';

  @override
  String get chatCancelVoiceInput => '音声入力をキャンセル';

  @override
  String get chatViewTurnTrace => 'このターンの軌跡を見る';

  @override
  String chatTokensPerSecond(int count) {
    return '約 $count トークン/秒';
  }

  @override
  String get chatNoTokensStreaming => '出力待機中';

  @override
  String chatCurrentStep(String step) {
    return '現在のステップ $step';
  }

  @override
  String chatTodoProgress(int done, int total) {
    return 'ToDo進捗 $done/$total';
  }

  @override
  String chatProgress(int done, int total) {
    return '進捗 $done/$total';
  }

  @override
  String get chatApproveCommand => 'このコマンドの実行を許可しますか？';

  @override
  String get chatApproveWrite => 'このファイルへの書き込みを許可しますか？';

  @override
  String get chatApproveEdit => 'このファイルの編集を許可しますか？';

  @override
  String get chatApproveWebpage => 'このウェブページを開くことを許可しますか？';

  @override
  String get chatApproveSearch => 'ウェブ検索を許可しますか？';

  @override
  String chatApproveTool(String name) {
    return '「$name」の使用を許可しますか？';
  }

  @override
  String get chatDecline => '拒否';

  @override
  String get chatAllowOnce => '今回のみ許可';

  @override
  String get chatAllowSimilar => '同種を許可';

  @override
  String chatAllowSimilarRule(String rule) {
    return '同種を許可 · $rule';
  }

  @override
  String get chatAllowSessionBypass => 'このチャットはすべて許可';

  @override
  String get chatPlanReviewPrompt => 'この計画を承認して計画モードを終了しますか？';

  @override
  String get chatPlanApprove => '承認して実行';

  @override
  String get chatPlanApproveDetail => '計画モードを終了し、次のステップから計画を実行します。';

  @override
  String get chatPlanKeepDetail => '計画モードを続け、モデルにフィードバックを送ります。';

  @override
  String get chatAllowForSession => 'このセッションで許可';

  @override
  String get chatAlwaysAllow => '常に許可';

  @override
  String get chatAlwaysDeny => '常に拒否';

  @override
  String get chatAllowForChat => 'このチャットではすべて許可';

  @override
  String get chatSaveToDownloads => '「ダウンロード」に保存';

  @override
  String get chatCopyPath => 'パスをコピー';

  @override
  String get chatOpenInDefaultApp => '既定のアプリで開く';

  @override
  String get chatDownloadsFolderHint => 'ダウンロード/DSH-Go フォルダ';

  @override
  String chatSavedToDownloadsPath(String path) {
    return 'ダウンロード/$path に保存しました';
  }

  @override
  String chatSavedToPath(String path) {
    return '$path に保存しました';
  }

  @override
  String chatDeliveredFiles(int count) {
    return '$count件のファイルを受け渡しました';
  }

  @override
  String chatGeneratedFiles(int count) {
    return '$count件のファイルを生成しました';
  }

  @override
  String chatAllFiles(int count) {
    return '全$count件のファイル';
  }

  @override
  String get chatCollapseFileList => 'ファイル一覧を折りたたむ';

  @override
  String chatExpandAllFiles(int count) {
    return '全$count件のファイルを展開';
  }

  @override
  String get chatDownloading => 'ダウンロード中…';

  @override
  String chatDownloadingPercent(int percent) {
    return 'ダウンロード中… $percent%';
  }

  @override
  String get chatOpening => '開いています…';

  @override
  String get chatSavingToDownloads => '「ダウンロード」に保存中…';

  @override
  String get chatOpenInPhoneApp => 'この端末のアプリで開く';

  @override
  String get chatMoreActions => 'その他の操作';

  @override
  String get chatAlreadyInDownloads => 'この端末の「ダウンロード」に保存済み';

  @override
  String get chatArtifactCopyPathOnly => 'この接続ではファイルを読み取れません。パスのみコピーできます';

  @override
  String get chatReplying => '返信中';

  @override
  String get chatInterrupted => '中断されました';

  @override
  String get chatGallery => 'アルバム';

  @override
  String get chatTakePhoto => '写真を撮る';

  @override
  String get chatCrop => '切り抜き';

  @override
  String get chatCropHint => '辺や角をドラッグしてサイズを変更し、内側をドラッグして移動します。';

  @override
  String get chatCropStaticOnly => '静止画のみ切り抜けます';

  @override
  String get chatAddAttachment => '画像またはファイルを追加';

  @override
  String chatRemoveAttachment(String name) {
    return '「$name」を削除';
  }

  @override
  String get chatAutoApproveCommands => 'コマンドを自動許可';

  @override
  String get chatAutoApproving => '自動許可中';

  @override
  String chatViewMoreChanges(int count) {
    return '変更を見る（他$countファイル）';
  }

  @override
  String get chatViewChanges => '変更を見る';

  @override
  String get chatApplyPatch => 'パッチを適用';

  @override
  String chatChangedFiles(int count) {
    return '$count件のファイルを変更';
  }

  @override
  String chatMoreFiles(int count) {
    return '他$countファイル';
  }

  @override
  String chatFileChangeSemantics(String path, int added, int removed) {
    return '$path、$added行追加、$removed行削除';
  }

  @override
  String get chatNewFileSuffix => '  新規';

  @override
  String get chatDeletedFileSuffix => '  削除済み';

  @override
  String chatRenamedFromSuffix(String name) {
    return '  改名元 $name';
  }

  @override
  String get chatPathCopied => 'パスをコピーしました';

  @override
  String chatCommandCompacted(int count, String tokens) {
    return '$count件の履歴を圧縮しました（約 $tokens トークン）';
  }

  @override
  String chatCommandPermissionChanged(String name) {
    return '$nameに切り替えました';
  }

  @override
  String chatCommandCurrentPermission(String name) {
    return '現在の権限：$name';
  }

  @override
  String get chatCommandUnknownPermission => 'その権限プリセットはありません';

  @override
  String get chatCommandFeedbackRequired => 'フィードバック内容を入力してから送信してください';

  @override
  String get chatCommandFeedbackSubmitted => 'フィードバックを送信しました';

  @override
  String get chatCommandNothingToCompact => '圧縮できる内容がまだありません';

  @override
  String get chatCommandCompactionCancelled => '圧縮をキャンセルしました';

  @override
  String get chatCommandCompactionRunning => 'コンテキストを圧縮中…';

  @override
  String get chatCommandCompactionCancelling => '圧縮をキャンセルしています。ホストの確認を待機中…';

  @override
  String get chatCommandCompactionUnconfirmed => '現在圧縮状態を確認できません';

  @override
  String get chatCommandCompactionPrevious => '前回の結果が未確認です。先にチャットを確認してください';

  @override
  String get chatCommandCompactionCheck => '状態を確認';

  @override
  String get chatCommandCompactionResume => '再開';

  @override
  String get chatCommandCompactionStorage => '圧縮リクエストを保存できなかったため送信していません';

  @override
  String get chatCommandCompactionBusy => '処理中です。しばらくしてから圧縮してください';

  @override
  String get chatCommandCompactedSaveFailed => '圧縮しましたが保存できませんでした';

  @override
  String get chatCommandCompactUsage => '/compact に引数は不要です';

  @override
  String get chatCommandHistoryChanged => 'チャット内容が変更されました。もう一度お試しください';

  @override
  String get chatCommandCompactionFailed => '圧縮を完了できませんでした。もう一度お試しください';

  @override
  String get chatCommandCompactionIncomplete => '圧縮が完了しませんでした。チャットを確認してください';

  @override
  String get chatCommandPlanEnabled => 'プランモードに入りました';

  @override
  String get chatCommandPlanEnabling => '次のステップからプランモードに入ります';

  @override
  String get chatCommandPlanDisabled => 'プランモードを終了しました';

  @override
  String get chatCommandPlanDisabling => '次のステップからプランモードを終了します';

  @override
  String get chatCommandPlanCancelled => 'プランモードへの移行をキャンセルしました';

  @override
  String get chatCommandPlanInactive => '現在プランモードではありません';

  @override
  String get chatCommandPlanNoAttachments => 'プランモード終了時はファイルを添付できません';

  @override
  String get chatCommandNoGoal => 'ゴールはまだ設定されていません';

  @override
  String get chatCommandGoalRequired => '新しいゴールを入力してから送信してください';

  @override
  String get chatCommandGoalAttachments => '添付ファイルはゴールと一緒に送信してください';

  @override
  String get chatCommandGoalCleared => 'ゴールをクリアしました';

  @override
  String get chatCommandGoalInvalid => '現在は実行できません。ゴールを確認してください';

  @override
  String get chatCommandGoalExists => 'すでにゴールがあります。編集またはクリアしてから設定してください';

  @override
  String get chatCommandGoalCreated => 'ゴールを設定しました';

  @override
  String get chatCommandGoalUpdated => 'ゴールを更新しました';

  @override
  String get chatCommandGoalPaused => 'ゴールを一時停止しました';

  @override
  String get chatCommandGoalResumed => 'ゴールを再開しました';

  @override
  String get chatCommandCurrentGoal => '現在のゴール';

  @override
  String get chatCommandGoalBlocked => '対応待ち';

  @override
  String chatCommandGoalSummary(String title, String objective, String status, int rounds, int max) {
    return '$title\n$objective\n$status · 第 $rounds/$max ターン';
  }

  @override
  String get chatCommandFailed => '実行に失敗しました';

  @override
  String get chatImageStorageDenied => 'ストレージ権限がないため保存できませんでした';

  @override
  String get chatImageCannotSave => 'この画像は保存できません';

  @override
  String get chatImageDownloadFailed => '画像のダウンロードに失敗しました。再試行してください';

  @override
  String get chatImageSaveFailed => '保存に失敗しました。再試行してください';

  @override
  String get chatImageSavedToPhotos => 'アルバムに保存しました';

  @override
  String get chatShareFailed => '共有メニューを開けませんでした';

  @override
  String get chatSubmit => '送信';

  @override
  String get chatSelectText => 'テキストを選択';

  @override
  String get chatRegenerate => '再生成';

  @override
  String get chatPreviousReplyVersion => '前の回答バージョン';

  @override
  String get chatNextReplyVersion => '次の回答バージョン';

  @override
  String get chatBranchFromHere => 'ここからフォーク';

  @override
  String get chatEditAndResend => '編集して再送';

  @override
  String get chatRegenerateHint => '元の回答を残したまま、同じチャット内でバージョンを切り替えられます。';

  @override
  String get chatBranchBeforePrompt => 'このメッセージの前から分岐';

  @override
  String get chatBranchBeforePromptHint => 'それより前の履歴だけを引き継ぎます。元の会話は変わりません。';

  @override
  String get chatBranchHint => '新しいチャットで続きを行います（元のチャットはそのまま残ります）。';

  @override
  String get chatEditResendHint => '新しいバージョンとして送信。添付は付け直してください';

  @override
  String get chatSaveToPhotos => 'アルバムに保存';

  @override
  String get chatCopyAll => 'すべてコピー';

  @override
  String get chatRequestRetrying => 'リクエスト失敗、再試行中';

  @override
  String chatRequestRetryAttempt(int count) {
    return 'リクエスト失敗、再試行中（$count回目）';
  }

  @override
  String chatRequestRetryLimit(int count, int max) {
    return 'リクエスト失敗、再試行中（$count/$max）';
  }

  @override
  String chatSubscriptionExpired(String name) {
    return '$name のログイン期限が切れました';
  }

  @override
  String get chatProviderKeyMissing => 'このプロバイダにはまだAPIキーが設定されていません';

  @override
  String get chatDeepSeekKeyMissing => 'DeepSeek APIキーがまだ設定されていません';

  @override
  String get chatStillOnApiKeyChannel => 'このチャットはまだAPIキー経路を使用しています';

  @override
  String get chatUseDeepSeekAccount => 'DeepSeekアカウントを使う';

  @override
  String get chatMovedToDeepSeekAccount => 'APIキーがないため、DeepSeekアカウントに切り替えました';

  @override
  String get chatReasoningOnly => 'モデルは思考内容だけを返し、回答本文はありませんでした。';

  @override
  String get chatOutputLimitReached => '1回あたりの出力上限に達しました';

  @override
  String get chatTurnBlocked => 'このターンはブロックされました';

  @override
  String get chatTurnEngineRestarted => 'このターンは中断されたか、別のエンジンプロセスで実行中です';

  @override
  String get chatSignInAgain => '再ログイン';

  @override
  String chatQuestionsTitle(int count) {
    return '$count件の質問があります';
  }

  @override
  String get chatOneQuestion => '質問があります';

  @override
  String get chatMultipleChoices => '複数選択可';

  @override
  String get chatCustomAnswer => 'その他の回答';

  @override
  String get chatCustomAnswerHint => '回答を入力してください';

  @override
  String chatQuoteSemantics(String text) {
    return '引用：$text';
  }

  @override
  String get chatRemoveQuote => '引用を削除';

  @override
  String get chatReadOnlySubagent => '単発サブエージェント（閲覧のみ）';

  @override
  String get chatThinkingActive => '思考中';

  @override
  String get chatThinking => '思考';

  @override
  String get chatKeepFoldedReplies => '折りたたんでもすべての返信を表示';

  @override
  String get chatTranslateHint => 'ホストに設定した翻訳サービスでこのメッセージを翻訳します';

  @override
  String get chatNeedsCollapsedSteps => '「完了後に過程を折りたたむ」をオンにすると使用できます';

  @override
  String get chatRecentSkillsPreview => '前回読み込んだスキル。会話の開始時に更新';

  @override
  String get chatEqualWidthCapsules => 'ショートカットを均等幅で表示';

  @override
  String get chatEqualWidthCapsulesHint => 'ボタンを同じ幅に。収まらないときは横にスクロール';

  @override
  String get chatTranslate => '翻訳';

  @override
  String get chatTranslationUnavailable => '翻訳は現在利用できません';

  @override
  String get chatViewOriginal => '原文を見る';

  @override
  String get chatViewTranslation => '訳文を見る';

  @override
  String get chatTranslating => '翻訳中';

  @override
  String chatToolFailures(String label, int count) {
    return '$label、$count件失敗';
  }

  @override
  String get chatCommand => 'コマンド';

  @override
  String chatToolLineRange(int first, int last) {
    return ' · $first⁠–⁠$last行目';
  }

  @override
  String get chatParameters => 'パラメータ';

  @override
  String get chatOutput => '出力';

  @override
  String get chatResult => '結果';

  @override
  String get chatError => 'エラー';

  @override
  String get chatChanges => '変更';

  @override
  String get chatContent => '内容';

  @override
  String get chatNoOutput => '出力なし';

  @override
  String get chatSearchIncomplete => '読み取れなかったディレクトリがあるため、結果が不完全な可能性があります';

  @override
  String get chatToolDeclined => 'このツール呼び出しは拒否されました';

  @override
  String get chatToolRunning => '実行中…';

  @override
  String get chatNoDetails => '詳細はまだありません';

  @override
  String chatOutputHiddenLines(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '途中 $shown行を省略');
    return '$_temp0';
  }

  @override
  String chatOutputHiddenChars(String count) {
    return '途中 $count文字を省略';
  }

  @override
  String chatOutputSummary(int count, String lines, String chars) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '全$lines行');
    return '$_temp0 · $chars文字';
  }

  @override
  String get chatOutputViewAll => 'すべて表示';

  @override
  String get chatOutputCopyAll => '全文をコピー';

  @override
  String get chatOutputCopied => '全文をコピーしました';

  @override
  String get chatOutputToEnd => '末尾へ移動';

  @override
  String get chatOutputToStart => '先頭へ戻る';

  @override
  String get chatErrApiKey => 'APIキーが無効または期限切れです';

  @override
  String get chatErrForbidden => '認証情報が無効か権限が不足しています';

  @override
  String get chatErrBalance => '残高が不足しています';

  @override
  String get chatErrAccountQuota => 'アカウントのクォータを使い切りました';

  @override
  String get chatErrRateLimit => 'リクエストが多すぎます。しばらくしてから再試行してください';

  @override
  String get chatErrContextLength => 'チャットが長すぎます。/compact も失敗する場合は新しいチャットか別モデルをお試しください';

  @override
  String get chatErrModelUnavailable => 'モデルサービスが一時的に利用できません';

  @override
  String get chatErrModelTimeout => 'モデルの応答がタイムアウトしました';

  @override
  String get chatErrModelConnection => 'モデルサービスに接続できませんでした';

  @override
  String get chatErrTooManyTools => 'ツール数が接続先の上限を超えました。一部を無効にするか、MCP ツールを「必要なときに読み込む」にしてください';

  @override
  String get chatErrModelEmpty => 'モデルから内容が返りませんでした';

  @override
  String get chatErrEngineOutdated => 'このモデルには新しいバージョンのエンジンが必要です';

  @override
  String get chatErrModelUnsupported => 'このモデルは利用できません';

  @override
  String get chatSwitchModel => 'モデルを変更';

  @override
  String get chatErrAttachmentGone => '元の添付ファイルが使えません。もう一度添付してください。';

  @override
  String get chatErrTurn => 'このターンでエラーが発生しました';

  @override
  String chatTurnSteps(int count) {
    return '$countステップ';
  }

  @override
  String chatTurnFootnoteSemantics(String summary) {
    return 'このターン $summary、軌跡を見る';
  }

  @override
  String chatTurnToolCalls(int count) {
    return 'ツール呼び出し $count回';
  }

  @override
  String chatTurnMessages(int count) {
    return 'メッセージ $count件';
  }

  @override
  String chatTurnThoughts(int count) {
    return '思考ブロック $count件';
  }

  @override
  String chatGoalSemantics(String objective) {
    return 'ゴール、$objective';
  }

  @override
  String chatGoalStateSemantics(String objective, String state) {
    return 'ゴール、$objective、$state';
  }

  @override
  String chatTodoItemSemantics(String content, String state) {
    return '$content、$state';
  }

  @override
  String chatMentionSemantics(String kind, String label) {
    return '$kind：$label';
  }

  @override
  String chatArtifactSemantics(String name, String description) {
    return '$name、$description';
  }

  @override
  String get chatTimeline => 'タイムライン';

  @override
  String chatTimelineSemantics(String title, String percent) {
    return 'タイムライン：$title、進捗 $percent';
  }

  @override
  String get chatTimelineTasks => 'タスク';

  @override
  String get chatTimelineEmpty => 'タスクツリーはまだありません';

  @override
  String chatTimelineBlockedBy(String reason) {
    return 'ブロック理由：$reason';
  }

  @override
  String get chatTimelineUncertain => '未確定の事項';

  @override
  String get chatTimelineForYou => 'あなたの対応が必要';

  @override
  String get chatTimelineDone => '完了';

  @override
  String get chatTimelineActive => '進行中';

  @override
  String get chatTimelinePending => '未開始';

  @override
  String get chatTimelineBlocked => 'ブロック中';

  @override
  String chatTimelineReportMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String chatTimelineReportHours(int hours) {
    return '$hours時間';
  }

  @override
  String get chatTimelineNow => '作業中';

  @override
  String chatTimelineUpdated(String when) {
    return '$whenに更新';
  }

  @override
  String chatTimelineShare(String percent) {
    return '親グループの $percent';
  }

  @override
  String chatTimelineTaskCount(int count) {
    return '$count件のタスク';
  }

  @override
  String get chatTimelineAsk => '対応待ち';

  @override
  String get chatTimelinePaused => '一時停止中';

  @override
  String get chatTimelinePause => '一時停止';

  @override
  String get chatTimelineResume => '再開';

  @override
  String get chatTimelinePausePlan => 'プラン全体を一時停止';

  @override
  String get chatTimelineResumePlan => 'プラン全体を再開';

  @override
  String get chatTimelinePauseHint => '安全な区切りで停止し、進捗は保持';

  @override
  String get chatTimelineResumeHint => 'DSHは停止した箇所から作業を再開します';

  @override
  String get chatTimelineDiscuss => 'メモを残す';

  @override
  String get chatTimelineDiscussHint => 'DSHが安全な区切りで返信します';

  @override
  String get chatTimelinePriority => '優先度';

  @override
  String get chatTimelinePriorityNone => 'なし';

  @override
  String get chatTimelineActions => 'その他の操作';

  @override
  String chatTimelineAbout(String title) {
    return '「$title」について';
  }

  @override
  String get chatTimelineNoteHint => 'DSHに伝えたいこと…';

  @override
  String get chatTimelineNoteSend => '送信';

  @override
  String get chatTimelineYou => 'あなた';

  @override
  String get chatTimelineAsked => 'DSHに伝えました。安全な区切りで対応します';

  @override
  String get chatTimelineNoted => 'メモをDSHに送信しました';

  @override
  String get chatTimelineSavedOnly => '保存しましたが、DSHに通知できませんでした。後でもう一度お試しください';

  @override
  String get chatTimelineUnavailable => 'このホストではスマホからタイムラインを変更できません';

  @override
  String get chatTimelineEditFailed => '変更できませんでした。再試行してください';

  @override
  String get chatTimelineReceiptWaiting => 'DSHの対応待ち';

  @override
  String get chatTimelineReceiptSending => '送信中';

  @override
  String get chatTimelineReceiptUnknown => '届いていない可能性があります';

  @override
  String get chatTimelineOutcomeApplied => '対応済み';

  @override
  String get chatTimelineOutcomeCompleted => '完了';

  @override
  String get chatTimelineOutcomeAnswered => '返信済み';

  @override
  String get chatTimelineOutcomeUnavailable => '対応できませんでした';

  @override
  String get chatTimelineOutcomeSuperseded => '新しいリクエストに置き換わりました';

  @override
  String get chatTimelineMsgControls => '作業コントロール';

  @override
  String get chatTimelineMsgNotes => 'ディスカッション';

  @override
  String get chatTimelineMsgTask => 'タスク';

  @override
  String get chatTimelineMsgPlan => 'プラン';

  @override
  String get chatTimelineMsgLatest => '最新の進捗';

  @override
  String get chatTimelineMsgDetails => '詳細';

  @override
  String get chatTimelineMsgReference => '返信参照';

  @override
  String get chatTimelineMsgPause =>
      '安全なチェックポイントで、この範囲の進行中または未開始タスクを一時停止し理由を記録してください。保存済みの進捗と既存のブロッカーは維持してください。他にも依頼された作業があれば継続し、なければこのターンを終了してください。';

  @override
  String get chatTimelineMsgResume => '進捗を維持したまま選択範囲のタスクを再開してください。先に依存ブロッカーを確認し、実行可能な末端タスクを進行中にしてから作業を始めてください。';

  @override
  String get chatTimelineMsgControlReply => 'タスク状態の変更を記録したうえで、返信参照を使い timeline_reply で結果またはブロッカーを報告してください。';

  @override
  String get chatTimelineMsgNoteRequest => '安全なチェックポイントでユーザーメモに対応し、返信参照を使い timeline_reply で結果を保存してから現在の作業を続けてください。';

  @override
  String get chatTimelineMsgUserNote => 'ユーザーメモ';

  @override
  String get chatTimelineChronicle => 'クロニクル';

  @override
  String get chatTimelineChronicleAll => 'すべて';

  @override
  String get chatTimelineChronicleReports => '定期レポート';

  @override
  String get chatTimelineChronicleMilestones => 'タスク推移';

  @override
  String get chatTimelineChronicleDiscussions => 'ディスカッション';

  @override
  String get chatTimelineChronicleEmpty => '記録はまだありません';

  @override
  String chatTimelineCalls(int count) {
    return '$count回呼び出し';
  }

  @override
  String chatTimelineMoved(int count) {
    return '$count件のタスクを進行';
  }

  @override
  String chatTimelineHiatus(String span) {
    return '休止 $span';
  }

  @override
  String chatTimelineShowMore(int count) {
    return '残り$count件を表示';
  }

  @override
  String get chatTimelineShowLess => '折りたたむ';

  @override
  String get chatTimelineReadMore => '全文を表示';

  @override
  String get chatTimelineChildReports => '下位レポート集計';

  @override
  String chatTimelineInspectRollup(String levels) {
    return '下位レポート集計を見る（$levels）';
  }

  @override
  String get chatTimelineAwaitingReply => 'DSHの返信待ち';

  @override
  String get chatTimelineOpenDetails => '詳細';

  @override
  String get chatTimelineHistory => '推移履歴';

  @override
  String get chatTimelineRelatedReports => '関連レポート';

  @override
  String get chatTimelineSubtasks => 'サブタスク';

  @override
  String get chatTimelineDescription => '説明';

  @override
  String get chatTimelineDetailsText => '詳細記録';

  @override
  String get chatTimelineLatestNote => '最新メモ';

  @override
  String get chatTimelineUnits => '完了量';

  @override
  String get chatTimelineWeight => '重み';

  @override
  String get chatTimelineSerial => '順次実行';

  @override
  String get chatTimelineParallel => '並列実行';

  @override
  String get chatTimelineCreated => '作成日時';

  @override
  String get chatTimelineLastUpdate => '更新日時';

  @override
  String get chatTimelineCoverage => '対象期間';

  @override
  String get chatTimelineWorked => '作業時間';

  @override
  String chatTimelineWorkedFor(String span) {
    return '$span作業';
  }

  @override
  String get chatTimelineToolCalls => 'ツール呼び出し';

  @override
  String get chatTimelineCadence => '周期';

  @override
  String get chatTimelineProgressLines => '進捗';

  @override
  String get chatTimelineWindowTasks => 'この期間に進んだタスク';

  @override
  String chatTimelineAllNotes(int count) {
    return '全$count件のディスカッション';
  }

  @override
  String chatTimelineReportError(String error) {
    return '最新レポートの作成に失敗しました：$error';
  }

  @override
  String get chatTimelineGone => 'この項目はすでにタイムラインにありません';

  @override
  String chatTimelineRenamed(String title) {
    return '当時の名称：「$title」';
  }

  @override
  String get chatTimelineMsgReport => 'レポート';

  @override
  String get chatTimelineMsgProgress => '進捗';

  @override
  String get chatTimelineMsgUncertain => '未確定事項';

  @override
  String get chatTimelineMsgUserActions => 'あなたができること';

  @override
  String chatTimelineSpanDays(int days, int hours) {
    return '$days日$hours時間';
  }

  @override
  String chatTimelineSpanDaysOnly(int days) {
    return '$days日';
  }

  @override
  String get chatRetrying => '再試行中…';

  @override
  String get chatContinuing => '続行中…';

  @override
  String get chatHtmlPage => 'ウェブページ';

  @override
  String chatHtmlFixMessage(String title, String errors) {
    return 'ウェブページ「$title」の実行中にエラーが発生しました：\n$errors\n修正した完全なHTMLをもう一度出力してください。';
  }

  @override
  String get chatPasteImage => '画像を貼り付け';

  @override
  String get chatMarkRegion => '範囲を強調';

  @override
  String get chatMarkRegionHint => '赤枠をドラッグして範囲を指定。画像全体が送信されます';

  @override
  String get chatPreviousPrompt => '前の質問に移動';

  @override
  String get chatIncompleteToolCall => 'ツール呼び出しが不完全です。回答を再生成してください。';

  @override
  String get chatFoldLongMessages => '長いメッセージを折りたたむ';

  @override
  String get chatFoldLongMessagesHint => '折りたたみ、タップで全文表示';

  @override
  String get chatComputerConsentHint => 'アプリの初回操作時は、パソコンで許可が必要な場合があります';

  @override
  String get chatSandboxUnavailable => 'サンドボックスが使えず、コマンドは未実行です';

  @override
  String get chatSandboxUnavailableHint => 'このホストではサンドボックスを作成できず、承認してもコマンドは実行できません。ファイルツールの使用を頼むか、ホストを切り替えてください。';

  @override
  String get chatPhotoRetake => '撮り直す';

  @override
  String get chatPhotoRotate => '右に 90° 回転';

  @override
  String get chatCropFree => '自由';

  @override
  String get chatPhotoUseOriginal => '元の写真を使う';

  @override
  String get chatContextExcerpt => '返信に含まれる可能性のあるコンテキストを表示';

  @override
  String get chatTranslateOnExpand => '手動で開いた思考を翻訳';

  @override
  String get chatTranslateOnExpandHint => '手動で開いた思考は、ホストの翻訳サービスに送信されます';

  @override
  String get chatShowMessageTimes => 'メッセージの時刻を常に表示';

  @override
  String get chatShowMessageTimesHint => 'オフでもメッセージをタップすると確認できます';

  @override
  String get chatBranchCurrent => '今の文脈で新しいチャットを開始';

  @override
  String get chatBranchCurrentHint => '生成中のテキストは含めず、元のチャットは続行します';

  @override
  String get chatBranchQueueCheck => '新しいチャットを開きました。送信前に待機中のメッセージを確認してください';

  @override
  String get chatQuestionContinued => 'あとから回答';

  @override
  String get chatQuestionNoLongerPending => 'この質問は終了しました';

  @override
  String get chatInsertInDraft => '入力欄に挿入';

  @override
  String get chatErrRequestTooLarge => 'リクエストが大きすぎます。本文を短くするか添付ファイルを減らして、もう一度お試しください。';

  @override
  String get chatToolApprovalUnavailable => '承認できません';

  @override
  String get chatToolNotApproved => '未承認';

  @override
  String get chatSubagentApprovalHint => '子セッションでは承認を求められません。メインの会話でもう一度依頼してください。';

  @override
  String get chatErrInvalidMessages => 'プロバイダーがメッセージ形式を拒否しました。モデルを変えるか、新しいチャットを始めてください';

  @override
  String get chatErrModelDns => 'モデルサービスの名前を解決できません。接続先と DNS を確認してください。';

  @override
  String get chatErrModelRefused => '接続が拒否されました。モデルサービスのアドレスとポートを確認してください。';

  @override
  String get chatErrModelRoute => '現在のホストのネットワークからモデルサービスに接続できません。';

  @override
  String get chatErrModelDisconnected => 'モデルサービスとの接続が切れました。';

  @override
  String get chatErrModelCertificate => 'モデルサービスの証明書を検証できません。ドメイン名とホストの時刻を確認してください。';

  @override
  String get chatTawcCommandStartHint =>
      'コマンド、作業ディレクトリ、実行権限を確認してください。どのコマンドも起動しない場合は、エンジンを停止し、「診断」の開発者向けオプションで tawcroot をオフにしてお試しください。';

  @override
  String get chatCodeSandboxHint =>
      'ホストでコード用サンドボックスを起動できず、run_code は実行されませんでした。ツールを直接呼び出すプリセットで新しい会話を始めるか、ホストを切り替えてください。';

  @override
  String get chatPhoneQueries => 'スマホの情報確認';

  @override
  String get chatJumpToReplyStart => '返信完了時に先頭に戻る';

  @override
  String get chatJumpToReplyStartHint => '完了後に返信の先頭へ移動（上にスクロール中は移動しません）';

  @override
  String get chatTranslateNewReplies => '新しい返信を自動翻訳';

  @override
  String get chatTranslateNewRepliesHint => 'チャットを離れるまで、新しい返信をホストの翻訳サービスに送信します';

  @override
  String get chatTranslateNewRepliesOff => '自動翻訳を停止';

  @override
  String get chatSaveAs => '名前を付けて保存…';

  @override
  String get chatMediaOnly => '画像・音声・動画のみ';

  @override
  String get chatCommandViewSummary => '圧縮の要約を表示';

  @override
  String get agentWakeForImages => '会話を再開して画像を表示';

  @override
  String get chatImagePrevious => '前の画像';

  @override
  String get chatImageNext => '次の画像';

  @override
  String get chatImageAsk => 'この画像について質問';

  @override
  String get chatImageMarkUp => '書き込む';

  @override
  String get chatImageMarkPen => 'ペン';

  @override
  String get chatImageMarkCircle => '丸';

  @override
  String get chatImageMarkArrow => '矢印';

  @override
  String get chatImageMarkText => '文字';

  @override
  String get chatImageMarkColor => '色';

  @override
  String get chatImageMarkUndo => '元に戻す';

  @override
  String get chatImageMarkRedo => 'やり直す';

  @override
  String get chatImageMarkDone => '入力欄に追加';

  @override
  String chatImageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '画像 $count 枚');
    return '$_temp0';
  }

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonRetry => '再試行';

  @override
  String get commonClose => '閉じる';

  @override
  String get commonCopied => 'コピー済み';

  @override
  String get commonSave => '保存';

  @override
  String get commonSettings => '設定';

  @override
  String get commonBack => '戻る';

  @override
  String get commonCopy => 'コピー';

  @override
  String get commonDone => '完了';

  @override
  String get commonDelete => '削除';

  @override
  String get commonInstall => 'インストール';

  @override
  String get commonShare => '共有';

  @override
  String get commonAdd => '追加';

  @override
  String get commonEdit => '編集';

  @override
  String get commonClear => 'クリア';

  @override
  String get commonCollapse => '折りたたむ';

  @override
  String get commonEnable => '有効にする';

  @override
  String get commonOpen => '開く';

  @override
  String get commonDetails => '詳細';

  @override
  String get commonMore => 'その他';

  @override
  String get commonCreate => '作成';

  @override
  String get commonSend => '送信';

  @override
  String get commonStop => '停止';

  @override
  String get commonPaste => '貼り付け';

  @override
  String get commonHide => '非表示';

  @override
  String get commonLater => 'あとで';

  @override
  String get commonConfirm => '確認';

  @override
  String get commonRename => '名前を変更';

  @override
  String get commonContinue => '続行';

  @override
  String get commonNotSet => '未設定';

  @override
  String get commonDefault => 'デフォルト';

  @override
  String get commonSaved => '保存しました';

  @override
  String get commonSaveFailed => '保存できませんでした';

  @override
  String get commonSaveFailedRetry => '保存できませんでした。再試行してください';

  @override
  String get commonFailedTryAgain => '完了できませんでした。もう一度お試しください';

  @override
  String get commonEngineUnreachable => 'エンジンに接続できませんでした';

  @override
  String get commonStorageFull => 'ストレージ容量が不足しています';

  @override
  String get commonConnectionFailed => '接続に失敗しました';

  @override
  String get commonCopyLink => 'リンクをコピー';

  @override
  String get commonOpenWith => '他のアプリで開く';

  @override
  String get commonOpenInWeb => 'DSH Webで開く';

  @override
  String get commonUntitledChat => '無題のチャット';

  @override
  String get commonNewChat => '新しいチャット';

  @override
  String get commonYesterday => '昨日';

  @override
  String get commonSignedIn => 'ログイン済み';

  @override
  String get commonSignIn => 'ログイン';

  @override
  String get commonSignOut => 'ログアウト';

  @override
  String get commonThisPhone => 'この端末';

  @override
  String get commonRemoteHost => 'リモートホスト';

  @override
  String get commonWeb => 'Web版';

  @override
  String get commonFollowSystem => 'システムに従う';

  @override
  String get commonLight => 'ライト';

  @override
  String get commonDark => 'ダーク';

  @override
  String get commonInProgress => '進行中';

  @override
  String get commonCompleted => '完了';

  @override
  String get commonStopped => '停止済み';

  @override
  String get commonCancelled => 'キャンセル済み';

  @override
  String get commonRunning => '実行中';

  @override
  String get commonPaused => '一時停止中';

  @override
  String get commonDeclined => '拒否済み';

  @override
  String get commonFailed => '失敗';

  @override
  String get commonStopping => '停止中';

  @override
  String get commonWaitingApproval => '承認待ち';

  @override
  String get commonWaitingAnswer => '回答待ち';

  @override
  String get commonNotConnected => '未接続';

  @override
  String get commonInstalled => 'インストール済み';

  @override
  String get commonName => '名前';

  @override
  String get commonStatus => '状態';

  @override
  String get commonVersion => 'バージョン';

  @override
  String get commonOther => 'その他';

  @override
  String get commonPin => 'ピン留め';

  @override
  String get commonReply => '返信';

  @override
  String get commonUpdate => '更新';

  @override
  String get commonViewLogs => 'ログを見る';

  @override
  String commonItemCount(int count) {
    return '$count件';
  }

  @override
  String commonMonthDay(String month, int day) {
    return '$month月$day日';
  }

  @override
  String get companionPhoneConnectionReplaced => '別のスマホがこの会話を引き継ぎました。部屋を開き直してください。';

  @override
  String get companionRoomReplaced => '送信できませんでした。下書きをコピーしてから、パートナーの部屋を開き直してください。';

  @override
  String get companionPhoneSessionUnavailable => 'ホストにこの会話が見つかりません。部屋を開き直してください。';

  @override
  String get companionPhoneToolsConflict => 'スマホのツールに接続できません。部屋を開き直してください。';

  @override
  String get companionHostSelectionChanged => 'ホストのモデルが変わりました。確認してから送信してください。';

  @override
  String get companionLocalDisconnected => 'ローカルエンジンに接続できていません。起動しているか確認してください。';

  @override
  String get companionLocalUnavailable => '端末のエンジンで会話を開けません。エンジンを確認してください。';

  @override
  String get companionLocalModelUnavailable => '前に選んだモデルは使えません。別のモデルを選んでください。';

  @override
  String get companionContinuedOnPhone => 'ホストがそのメッセージを受け取れなかったため、このターンはライトモードで引き継ぎました。';

  @override
  String get companionLogOnDevice => '端末内の履歴';

  @override
  String companionSessionUsingTool(String tool) {
    return '$toolを使用中';
  }

  @override
  String get companionTitle => 'コンパニオンルーム';

  @override
  String get companionEntrySubtitle => '彼女と少し過ごす';

  @override
  String get companionDefaultName => '彼女';

  @override
  String companionInputHint(String name) {
    return '$nameに話しかける';
  }

  @override
  String get companionMenu => 'その他';

  @override
  String get companionVoice => '音声';

  @override
  String get companionSystemAssistant => 'システムデジタルアシスタント';

  @override
  String get companionAssistantChoose => 'デフォルトのデジタルアシスタントを選択';

  @override
  String get companionAssistantChooseHint => 'DSH Go を選ぶと、ジェスチャーやボタンで呼べます';

  @override
  String get companionAssistantSelected => '彼女はすでにデフォルトのアシスタントです。ここをタップすると別のアシスタントに戻せます。';

  @override
  String get companionAssistantSettingsMissing => '選択画面を開けません。システム設定で「デフォルトのデジタルアシスタント」を検索してください。';

  @override
  String get companionAssistantSharePage => '呼び出し時のページテキストを添付';

  @override
  String get companionAssistantSharePageHint => 'ページの文字をモデルに送ります。送信前に外せます';

  @override
  String get companionAssistantPageAttached => '現在のページテキストを添付済み';

  @override
  String get companionAssistantCalendarAccess => 'カレンダーの読み取りを許可';

  @override
  String get companionAssistantCalendarHint => '予定を見られます。結果は現在のモデルに送られます';

  @override
  String get companionAssistantCalendarAllowed => '許可済み。タップして権限を取り消せます';

  @override
  String get companionAssistantAppPermissions => 'システムのアプリ権限を開く';

  @override
  String get companionStop => '彼女を止める';

  @override
  String get companionSend => '送信';

  @override
  String get companionNotConnected => '今はエンジンにつながらないみたい。少し待ってからまた話しかけてね。';

  @override
  String get companionSendUnconfirmed => 'ホストに届いたか不明です。会話を確認してから再送してください。';

  @override
  String get companionSendFailed => 'その言葉、届かなかったみたい。もう一回言ってもらえる？';

  @override
  String get companionAgentRetryClosed => 'さっきの件はもう済ませたかもしれません。「お願いしたこと」を見て、続けるなら教えてください。';

  @override
  String get companionPhoneRunStopped => 'スマホの操作が途中で切れたので、ここで止めました。画面を見て、続けるなら教えてください。';

  @override
  String get companionLogTitle => 'チャット履歴';

  @override
  String get companionLogEmpty => 'まだ会話がありません。';

  @override
  String get companionLogYou => 'あなた';

  @override
  String get companionLogOpenChat => 'メインチャットで開く';

  @override
  String get companionLogOpenChatTitle => 'メインの会話で開きますか？';

  @override
  String get companionLogOpenChatHint => 'そちらで送るメッセージには、部屋の設定やスマホの記憶は付きません。';

  @override
  String get companionLogOlder => '過去の履歴を読み込む';

  @override
  String companionLogSteps(int count) {
    return '$countステップ';
  }

  @override
  String get companionLogFilterAll => 'すべて';

  @override
  String get companionLogFilterMedia => '画像とファイル';

  @override
  String get companionLogFilterScreen => '画面を見て話したこと';

  @override
  String get companionLogSearch => 'チャット履歴を検索';

  @override
  String get companionLogLatest => '最新に戻る';

  @override
  String get companionLogProcess => '思考とツール';

  @override
  String get companionStarterDay => '今日のこと、話してもいい？';

  @override
  String get companionStarterPlan => '今日やることを整理してほしい';

  @override
  String get companionStarterTale => '何かお話を聞かせて';

  @override
  String get companionLogNoMatch => '該当する履歴が見つかりませんでした。';

  @override
  String get companionLogScreenTag => '画面視聴';

  @override
  String get companionLogExpand => 'チャット履歴を広げる';

  @override
  String get companionLogCollapse => 'ルームに戻る';

  @override
  String get companionLogHalf => '半画面で履歴を見る';

  @override
  String get companionOrbFrameHint => 'ドラッグで移動、ピンチで拡大・縮小';

  @override
  String get companionOrbFrameReset => 'リセット';

  @override
  String get companionOrbFrameDone => '完了';

  @override
  String get companionMenuHistory => 'チャット履歴を見る';

  @override
  String get companionMenuRestart => '新しいチャット';

  @override
  String get companionMenuRestartTitle => '新しい会話を始めますか？';

  @override
  String get companionMenuRestartAction => '始める';

  @override
  String get companionMenuRestartConfirm => '今の会話はホストにアーカイブされ、記憶は残ります。';

  @override
  String get companionMenuRemovePack => '素材を削除';

  @override
  String get companionMenuRemoveTitle => 'キャラクター素材を削除しますか？';

  @override
  String get companionMenuRemoveConfirm => '会話は残ります。また会うには再インポートが必要です。';

  @override
  String companionCreditAuthor(String name) {
    return '作者：$name';
  }

  @override
  String get companionSetupTitle => '彼女を迎え入れる';

  @override
  String get companionSetupBody => '素材パック（zip）を選ぶと会えます。';

  @override
  String get companionSetupImport => '素材パックをインポート';

  @override
  String get companionFailedTitle => '彼女を読み込めませんでした';

  @override
  String companionFailedBody(String reason) {
    return 'キャラクターの読み込みに失敗しました（$reason）。素材パックを再インポートしてみてください。';
  }

  @override
  String get companionFailedBodyPlain => '読み込めませんでした。再試行するか、素材パックを入れ直してください。';

  @override
  String get companionPackBroken => 'ファイルを開けません。破損しているか、素材パックではない可能性があります。';

  @override
  String get companionPackRuntimeMismatch => '素材パック内のランタイムが現在のアプリバージョンと互換性がありません。';

  @override
  String get companionPackNoRuntime => 'これはキャラクターだけのパックです。先に完全なパックを入れてください。';

  @override
  String get companionPackNoModel => 'Live2D モデル（.model3.json）がありません。モデルのフォルダごと zip にしてください。';

  @override
  String get companionPackUnsafe => '安全でないファイルまたはパスが含まれていたため、インポートを中止しました。';

  @override
  String get companionPackTooLarge => '素材パックのサイズが大きすぎます。';

  @override
  String get companionPackStorage => '書き込みに失敗しました。端末の空き容量を確認してください。';

  @override
  String companionGreetFirst(String name) {
    return 'はじめまして、$nameです。これからここに住みますね。よろしくお願いします。';
  }

  @override
  String get companionGreetMorning => 'おはよう、今日もちゃんと朝ごはん食べてね。';

  @override
  String get companionGreetNoon => 'お昼だよ、もうごはん食べた？';

  @override
  String get companionGreetAfternoon => 'こんにちは、さっきまでぼーっとしてたの。';

  @override
  String get companionGreetEvening => 'こんばんは、今日はどんな一日だった？';

  @override
  String get companionGreetLate => 'こんなに遅くまでまだ起きてるの？';

  @override
  String get companionGreetLong => '久しぶり！忘れられちゃったかと思ったよ。';

  @override
  String get companionGreetBack => 'ん？また戻ってきたの？';

  @override
  String get companionGreetEasterEgg => 'さっき「アプリについて」のページで10回ノックする音が聞こえたよ……隠された乗船券を見つけたの？';

  @override
  String get companionGreetStargazer => 'わぁ、DSH GoにつけてくれたStarが見えたよ！あなたが前を照らしてくれるから、深海も全然暗くないね。';

  @override
  String companionGreetWorkshopLikes(int total) {
    return 'うれしいニュースだよ！ワークショップの作品が$total件の「いいね」をもらったよ。みんな気に入ってるみたいだね。';
  }

  @override
  String companionGreetWorkshopLikesWork(String title, int total) {
    return 'うれしいニュースだよ！あなたの「$title」が$total件の「いいね」をもらったよ。みんな気に入ってるみたいだね。';
  }

  @override
  String companionGreetWorkshopDownloads(int total) {
    return 'わぁ、ワークショップの作品がみんなに$total回もインストールされたよ！すごいね！';
  }

  @override
  String companionGreetWorkshopDownloadsWork(String title, int total) {
    return 'わぁ、あなたの「$title」がみんなに$total回もインストールされたよ！すごいね！';
  }

  @override
  String get companionWake => 'ん……寝てないよ、ちょっと目を閉じてただけ。';

  @override
  String get companionPat1 => 'えへへ……もう少しなでてくれてもいいよ。';

  @override
  String get companionPat2 => 'んー、気持ちいい。';

  @override
  String get companionPat3 => '髪がくしゃくしゃになっちゃうよ。';

  @override
  String get companionTapHead1 => 'どうしたの？';

  @override
  String get companionTapHead2 => 'ん？';

  @override
  String get companionTapFace1 => 'ほっぺ、つんつんしないでよ。';

  @override
  String get companionTapFace2 => 'わっ、手がつめたい！';

  @override
  String get companionTapFace3 => '顔に何かついてる？';

  @override
  String get companionTapBody1 => 'きゃっ、びっくりした。';

  @override
  String get companionTapBody2 => 'なぁに？';

  @override
  String get companionTapBody3 => 'エプロン、洗ったばかりなんだよ！';

  @override
  String get companionTapTail1 => 'しっぽは勝手に触っちゃだめ！';

  @override
  String get companionTapTail2 => 'ひゃっ、くすぐったい。';

  @override
  String get companionTapTail3 => 'これ、とっても大事なしっぽなんだから。';

  @override
  String get companionTapLegs1 => '床に何か落ちてる？';

  @override
  String get companionTapLegs2 => 'どこ見てるの？';

  @override
  String get companionTease1 => 'もうやめて、目が回っちゃうよ。';

  @override
  String get companionTease2 => 'もう一回つんつんしたら無視するからね！';

  @override
  String get companionTease3 => 'もしかして、すごく暇なの？';

  @override
  String get companionShake1 => 'わぁっ、揺らさないでー！';

  @override
  String get companionShake2 => '目が回る……水まで揺れてるよ。';

  @override
  String get companionShake3 => 'これ以上揺らすと泡を吹いちゃうよ！';

  @override
  String get companionShakeDizzy => '目が回る……世界がぐるぐるしてる。';

  @override
  String get companionStatusIdle => 'ぼーっとしている';

  @override
  String get companionStatusListening => '話を聞いている';

  @override
  String get companionStatusThinking => '考え中';

  @override
  String get companionStatusSpeaking => '話している';

  @override
  String get companionStatusSleeping => '眠っている';

  @override
  String get companionStatusAway => '留守中';

  @override
  String get companionListening => '聞いています…';

  @override
  String get companionTouchHint => '頭をなでてみよう';

  @override
  String get companionArriving => '彼女が泳いで来ています…';

  @override
  String get companionPrivacyLine => '素材はこの端末にのみ保存され、チャットは現在のホストを経由します。';

  @override
  String get companionMemoryTitle => '彼女が覚えていること';

  @override
  String get companionMemoryPerson => '人物プロフィール';

  @override
  String get companionMemoryDiary => '日記';

  @override
  String get companionMemoryImpression => 'あなたへの印象';

  @override
  String get companionMemorySearchTitle => 'メモリ検索';

  @override
  String get companionMemorySearchDescription => '約 24 MB。端末内で近い記憶を探します';

  @override
  String get companionMemorySearchDownload => 'モデルをダウンロード';

  @override
  String get companionMemorySearchReady => 'ローカルモデルの準備ができました';

  @override
  String get companionMemorySearchDownloading => 'ダウンロード中…';

  @override
  String get companionMemorySearchFailed => 'ローカルモデルを準備できませんでした。もう一度ダウンロードしてみてください。';

  @override
  String get companionMemorySearchUnavailable => 'この端末ではローカルメモリ検索に対応していません。';

  @override
  String companionMemoryScope(String host) {
    return '$hostに保存';
  }

  @override
  String get companionMemoryAdd => '追加';

  @override
  String get companionMemoryEdit => '現在の内容を更新';

  @override
  String get companionMemorySave => '保存';

  @override
  String get companionMemoryHint => '例：無糖のお茶が好きで、コーヒーは飲まない';

  @override
  String get companionMemoryForget => '忘れる';

  @override
  String get companionMemoryForgetTitle => 'このことを忘れてもらいますか？';

  @override
  String get companionMemoryEmpty => 'まだ何も覚えていません';

  @override
  String get companionMemoryEmptyHint => '話したことを、少しずつ覚えていきます。';

  @override
  String get companionMemoryLoadFailed => '読み込めませんでした';

  @override
  String get companionMemoryConflict => '先ほど別の場所で変更されたため、最新の状態に更新しました';

  @override
  String get companionMemorySaveFailed => '保存できませんでした。もう一度お試しください';

  @override
  String get companionStatusSnacking => 'おやつを食べている';

  @override
  String get companionStatusPlaying => '泡で遊んでいる';

  @override
  String get companionStatusResting => 'クッションで休んでいる';

  @override
  String get companionSnack1 => 'あむっ――おいしい！';

  @override
  String get companionSnack2 => 'のり味だ、ありがとう。';

  @override
  String get companionSnack3 => 'ん……もう一個食べてもいい？';

  @override
  String get companionPlay1 => 'えいっ、キャッチ！';

  @override
  String get companionPlay2 => '泡がぷにぷにしてて楽しいな。';

  @override
  String get companionPlay3 => 'またふわふわ戻ってきたよ。';

  @override
  String get companionRest1 => 'じゃあ、ちょっとここで休むね。';

  @override
  String get companionRest2 => '話して、ちゃんと聞いてるよ。';

  @override
  String get companionTouchHintHome => '貝殻や泡、クッションをタップしてみて。おやつは彼女の口元へドラッグもできます';

  @override
  String get companionMenuMode => 'チャット方式';

  @override
  String get companionModeLight => 'ライト';

  @override
  String get companionModeLightHint => 'チャット専用。端末からモデルへ直接接続し、エンジン不要です';

  @override
  String get companionModeFull => 'フル';

  @override
  String get companionModeFullHint => 'ホスト上のDSHエンジンを使用。ツールやスマホ操作にも対応します';

  @override
  String get companionModelTitle => '彼女のモデル';

  @override
  String get companionModelFlash => 'DeepSeek Flash';

  @override
  String get companionModelFlashHint => '高速で省コスト';

  @override
  String get companionModelPro => 'DeepSeek V4 Pro';

  @override
  String get companionModelProHint => 'より賢く、やや低速でコストが高め';

  @override
  String get companionMindOther => '別のモデル';

  @override
  String get companionMindOtherHint => 'URLとAPIキーを入力して任意のサービスに接続します';

  @override
  String get companionMindImages => '画像の認識に対応';

  @override
  String get companionMindImagesHint => 'オンにすると、アルバムの写真も彼女に見せられます';

  @override
  String get companionMindWorks => '接続できました。利用できます。';

  @override
  String companionMindFailed(String detail) {
    return 'テストに失敗しました：$detail';
  }

  @override
  String get companionMindUse => 'これを使う';

  @override
  String get companionLightNoKey => 'まだ使えるモデルがありません。設定で API Key を入れるか、「彼女のモデル」で選び直してください。';

  @override
  String get companionLightBadKey => 'APIキーが正しくないか、すでに無効になっているようです。';

  @override
  String get companionLightNoModel => '接続先にこのモデルが見つかりません。モデル名とURLを確認してください。';

  @override
  String get companionLightNoCredit => 'アカウントの残高が不足しています。チャージしてからまた話しかけてね。';

  @override
  String get companionLightUnreachable => 'モデルに接続できません。ネットワークとURLを確認してください。';

  @override
  String get companionLightBusy => '向こうが少し混み合っているみたい。少し待ってからまた話しかけてね。';

  @override
  String get companionNotConnectedTryLight => 'パソコンに接続できません。接続を確認するか、「チャット方式」でライトに切り替えてください。';

  @override
  String get companionHostModelUnavailable => 'パソコン側でモデルが未選択です。選ぶか、ライトモードに切り替えてください。';

  @override
  String get companionHostPresetUnavailable => 'ホストでプリセットを有効にできません。プラグインを確認するか、ライトモードに切り替えてください。';

  @override
  String get companionHostUnavailable => 'パソコン側で応答できません。接続を確認するか、ライトモードに切り替えてください。';

  @override
  String get companionMenuRestartLightConfirm => '以前の会話と記憶は端末に残ります。';

  @override
  String get companionInviteRest => 'クッションで一緒に少し休まない？';

  @override
  String get companionInviteAccept => 'いいよ';

  @override
  String get companionInviteDecline => 'またあとで';

  @override
  String get companionInviteYes1 => 'えへへ、ほんの少しだけね。';

  @override
  String get companionInviteYes2 => 'じゃあ先に横になるね、あなたもリラックスして。';

  @override
  String get companionMenuPace => '話しかける頻度';

  @override
  String get companionPaceHint => '静かに過ごしているときだけ話しかけます。深夜は静かにしています。';

  @override
  String get companionPaceQuiet => '静か';

  @override
  String get companionPaceQuietHint => '自分からは話しかけず、呼ばれたときだけ話します';

  @override
  String get companionPaceRare => 'ときどき';

  @override
  String get companionPaceRareHint => '1日最大2回、最低6時間あけます';

  @override
  String get companionPaceOften => 'よく';

  @override
  String get companionPaceOftenHint => '1日最大6回、最低2時間あけます';

  @override
  String get companionPaceChatty => 'おしゃべり';

  @override
  String get companionPaceChattyHint => '1日最大12回、最低30分あけます';

  @override
  String get companionSetupBundled => '彼女を迎え入れる';

  @override
  String get companionSetupBodyBundled => 'アプリの中にいます。タップするだけ。別の素材パックも使えます。';

  @override
  String get companionSetupImportOther => '別の素材パックをインポート';

  @override
  String get companionMenuRemoveConfirmBundled => '会話は残ります。いつでも呼び戻せます。';

  @override
  String get companionHug1 => 'ん……ぎゅっ。';

  @override
  String get companionHug2 => 'こうやって抱きしめられると、すごく安心する。';

  @override
  String get companionHug3 => 'もう少しだけ、ほんの少しだけこのまま。';

  @override
  String get companionBondTitle => 'ふたりの関係';

  @override
  String get companionBond0 => 'はじめまして';

  @override
  String get companionBond1 => '顔なじみ';

  @override
  String get companionBond2 => '友だち';

  @override
  String get companionBond3 => '親しい仲';

  @override
  String get companionBond4 => 'とっても仲良し';

  @override
  String get companionBond5 => '離れられない';

  @override
  String get companionCloser1 => 'なんだか……前ほど緊張しなくなったかも。';

  @override
  String get companionCloser2 => 'あなたといると、どんどん自然体でいられるよ。';

  @override
  String get companionCloser3 => 'これからもよく来てね、寂しくなっちゃうから。';

  @override
  String get companionCloser4 => 'あなたがそばにいると、静かにしているだけでもうれしいな。';

  @override
  String get companionCloser5 => 'いつの間にか、あなたがいるのが当たり前になってたよ。';

  @override
  String get companionPatClose => 'あなたに頭をなでてもらうのが一番好き。';

  @override
  String get companionHugClose => 'もっとぎゅっとしてもいいんだよ。';

  @override
  String get companionTaskDoneUntitled => '向こうのタスクが終わったよ。';

  @override
  String get companionTaskFailedUntitled => '向こうのタスクでエラーが出たみたい。見に行ってみる？';

  @override
  String get companionTaskOpen => '見に行く';

  @override
  String get companionMenuSignals => '彼女が話題にすること';

  @override
  String get companionAlwaysOn => 'いつもそばに';

  @override
  String get companionAlwaysOnHint => 'ルームを出ても通知バーに常駐し、そこからそのまま返信できます。';

  @override
  String get companionAlwaysOnNoNotify => '通知がオフになっています。オンにすると通知バーから返信できます';

  @override
  String get companionAlwaysOnFailed => '今回は常駐できませんでした。もう一度オンにしてみてください';

  @override
  String get companionSignalsHint => '部屋の中だけで話し、モデルには送りません。深夜は静かです。';

  @override
  String get companionSignalState => '他のチャットの様子を見守る';

  @override
  String get companionSignalStateHint => '同じホスト上の別チャットが完了・失敗したときに把握します';

  @override
  String get companionSignalSpeech => 'ひとこと伝える';

  @override
  String get companionSignalSpeechHint => '静かなタイミングを見計らってひとこと話しかけます';

  @override
  String get companionSignalVoice => '声に出して話す';

  @override
  String get companionSignalVoiceHint => '音声がオンのとき、そのひとことを読み上げます';

  @override
  String get companionSignalNight => '深夜の休憩リマインド';

  @override
  String get companionSignalNightHint => '深夜にしばらくルームにいると、そっと1回だけ声をかけます';

  @override
  String get companionSignalLateUse => 'こんなに遅くまで一緒にいてくれてるんだ……そろそろ少し休まない？';

  @override
  String get companionMenuVoice => '彼女の声';

  @override
  String get companionVoiceHello => 'こんにちは、これが私の声だよ。気に入ったらこのままにしてね。';

  @override
  String get companionVoiceUnavailable => 'この言語の音声がありません。システム設定の「テキスト読み上げ」で追加してください。';

  @override
  String get companionWidgetWaiting => 'ルームで待っているよ';

  @override
  String get companionVoiceOn => '声を出してもらう';

  @override
  String get companionVoiceOffHint => 'オンにすると、選んだ声でまず挨拶してくれます。';

  @override
  String get companionVoiceSource => '音声ソース';

  @override
  String get companionVoiceSystem => '端末内蔵';

  @override
  String get companionVoiceSystemHint => 'システムのテキスト読み上げ機能。オフラインでも使えます';

  @override
  String get companionVoiceOpenai => 'OpenAI互換API';

  @override
  String get companionVoiceOpenaiHint => 'OpenAI、SiliconFlow、自前のサーバー';

  @override
  String get companionVoiceCustom => 'カスタムHTTP';

  @override
  String get companionVoiceCustomHint => 'その他のAPI：リクエストとレスポンス形式を自分で指定します';

  @override
  String get companionVoiceApi => 'API';

  @override
  String get companionVoiceBase => 'アドレス';

  @override
  String get companionVoiceBaseHelper => '/v1 まで入力';

  @override
  String get companionVoiceKeyHelper => 'この端末の安全なストレージに保存されます';

  @override
  String get companionVoiceModel => 'モデル';

  @override
  String get companionVoiceVoice => '声色';

  @override
  String get companionVoiceVoiceHelper => 'サービスの音声名（例：alloy）';

  @override
  String get companionVoiceRequest => 'リクエスト';

  @override
  String get companionVoiceUrl => 'リクエストURL';

  @override
  String get companionVoiceUrlHelper => 'URL内でも {text} が使えます';

  @override
  String get companionVoiceMethod => 'メソッド';

  @override
  String get companionVoiceHeaders => 'リクエストヘッダー';

  @override
  String get companionVoiceHeadersHelper => '1行に1つずつ入力してください。安全なストレージに保存されます';

  @override
  String get companionVoiceBody => 'リクエストボディ';

  @override
  String get companionVoiceBodyHelper => '{text} が彼女の話す内容に置き換わります';

  @override
  String get companionVoiceField => '音声フィールド';

  @override
  String get companionVoiceFieldHelper => 'JSON の場合は音声フィールド（data.audio）。音声を直接返すなら空欄';

  @override
  String get companionVoicePrivacy => '彼女が話すテキストは、入力したサービスへ送信されます。';

  @override
  String get companionVoicePreview => '試聴';

  @override
  String get companionVoicePreviewing => 'リクエスト中…';

  @override
  String get companionVoicePreviewOk => '再生できました。聞こえましたか？';

  @override
  String companionVoicePreviewFailed(String reason) {
    return '失敗しました：$reason';
  }

  @override
  String get companionVoiceNotSetUp => '先に上のアドレスを入力してください。';

  @override
  String get companionVoiceUseSystemFallback => '外部音声の失敗時に端末の音声を使う';

  @override
  String get companionVoiceUseSystemFallbackHint => 'オフにすると、失敗した文は飛ばします';

  @override
  String get companionVoiceFallback => '外部音声サービスに接続できなかったため、端末内蔵の音声で代用しました';

  @override
  String get companionGreetFirstNameless => 'はじめまして、これからここに住みますね。よろしくお願いします。';

  @override
  String companionRenamed(String name) {
    return '「$name」……うん、これからはその名前で呼んでね。';
  }

  @override
  String get companionVoicePreset => 'よく使うサービス';

  @override
  String get companionVoicePresetHint => 'Xiaomi MiMo、OpenAI、SiliconFlow、Alibaba Bailian、Doubao';

  @override
  String get companionVoiceService => 'サービス';

  @override
  String companionVoiceKeyWhere(String site) {
    return '$site で取得。この端末にだけ保存';
  }

  @override
  String get companionVoiceVoiceCustomHelper => '候補から選ぶか、サービスの声色IDを直接入力してください';

  @override
  String get companionVoiceStyle => '話し方';

  @override
  String get companionVoiceStyleDefault => '友達とおしゃべりするように、自然で優しく、少しおちゃめな若い女性の声で話してください。';

  @override
  String get companionVoiceStyleHelper => '話し方の説明。空欄なら標準';

  @override
  String get companionVoiceFemale => '女性';

  @override
  String get companionVoiceMale => '男性';

  @override
  String get companionClonePreset => 'プリセット音声';

  @override
  String get companionCloneMine => '音声クローン';

  @override
  String get companionVoicePresetVoice => 'プリセット音声';

  @override
  String get companionCloneRecording => '録音';

  @override
  String get companionCloneHelper => '一人だけの声を 5〜30 秒、mp3 か wav、7 MB まで。本人または許可を得た声だけを使ってください。話すたびにサンプルが Xiaomi に送られます。';

  @override
  String get companionCloneNone => '録音がまだありません';

  @override
  String companionCloneReady(String detail) {
    return 'アップロード済み · $detail';
  }

  @override
  String companionCloneSeconds(int n) {
    return '$n秒';
  }

  @override
  String get companionClonePick => '録音を選ぶ';

  @override
  String get companionCloneReplace => '別の録音に変更';

  @override
  String get companionCloneTooLarge => '録音ファイルが大きすぎます（最大7 MB）。短くしてから再試行してください。';

  @override
  String get companionCloneNotAudio => 'mp3またはwav形式の録音のみ対応しています。';

  @override
  String get companionCloneFailed => 'この録音を読み込めませんでした。';

  @override
  String get companionMenuPersona => '彼女の設定';

  @override
  String get companionPersonaName => '名前';

  @override
  String get companionPersonaNameHelper => '空欄にすると素材パックの名前を使います';

  @override
  String get companionPersonaCallMe => 'あなたの呼び方';

  @override
  String get companionPersonaCallMeHint => '例：ゆうき';

  @override
  String get companionPersonaCallMeHelper => '空欄にすると特定の呼び方をしません';

  @override
  String get companionPersonaText => 'ペルソナ';

  @override
  String get companionPersonaTextLabel => 'どんな子で、どう話すか';

  @override
  String get companionPersonaTextHelper => '性格、立場、口ぐせ、苦手な話題など自由に';

  @override
  String get companionPersonaReset => 'デフォルトに戻す';

  @override
  String get companionPersonaFooter => '次のメッセージから反映されます。';

  @override
  String get companionMenuMoves => 'モーションと表情';

  @override
  String get companionMovesHint => 'オンのものを AI が使います。表情と動作は各 24 個まで。名前をタップで変更。';

  @override
  String get companionMovesNone => 'このモデルには固有の表情や動作がありません。';

  @override
  String get companionMovesRename => '呼び名を変更';

  @override
  String get companionMovesTry => '試してみる';

  @override
  String get companionPackLegacyModel => 'Cubism 2 モデル（.moc）は使えません。Cubism Editor で moc3 に書き出してください。';

  @override
  String companionFailedMocVersion(String version, String latest) {
    return 'モデルが新しすぎます（moc v$version）。v$latest 以前で書き出してください。';
  }

  @override
  String get companionMenuAdapt => 'このモデルを調整';

  @override
  String get companionAdaptHint =>
      'あなたのモデル（呼び出しごとに課金）を使い、首振り・まばたき・表情・タッチ領域を彼女が把握できるよう調整します。\n\n送信されるのはモデル名、パラメータ／モーション／パーツ名、あなたのメモ、現在のマッピング表のみで、モデルファイルやテクスチャは一切送信されません。';

  @override
  String get companionAdaptOffer => '新しいモデルには適配が 1 回必要です（課金あり、ファイルは送りません）。次回からは自動です。';

  @override
  String get companionAdaptOfferYes => '調整する';

  @override
  String get companionAdaptOfferNo => '今はしない';

  @override
  String get companionAdaptNote => '気になるところは？（任意）';

  @override
  String get companionAdaptNoteHint => '例：頭をなでても反応しない、うれしいときに顔が暗くなる';

  @override
  String get companionAdaptRun => 'AIに調整させる';

  @override
  String get companionAdaptUndo => '調整を取り消す';

  @override
  String get companionAdaptAuto => '新規モデルのインポート時に自動調整';

  @override
  String get companionAdaptStart => 'この新しい体にちょっと馴染ませてね……';

  @override
  String get companionAdaptDone => 'よし、この体の使い方がわかったよ。';

  @override
  String companionAdaptDoneNote(String note) {
    return 'よし、この体の使い方がわかったよ。$note';
  }

  @override
  String get companionAdaptUndone => 'うん、元の状態に戻したよ。';

  @override
  String get companionAdaptNoKey => '先に設定で API Key を入れてください。';

  @override
  String companionAdaptFailed(String reason) {
    return 'うまくいきませんでした（$reason）。メニューからもう一度試せます。';
  }

  @override
  String get companionAdaptUnreadable => 'モデルの応答を解析できませんでした';

  @override
  String get companionAdaptEmpty => 'モデルが使える対応関係を見つけられませんでした';

  @override
  String get companionAdaptNetwork => 'ネットワークに接続できません';

  @override
  String get companionMemoryWaiting => '今回のメモリ整理はまだ完了していません。元の発言はこの端末に保存されています。';

  @override
  String get companionMemoryWidgetPending => 'ウィジェットの古い表示はまもなく消去されます。';

  @override
  String get companionMemoryCleanupUnknown => '削除対象の発言をすべて確認できなかったため、今回は削除しませんでした。';

  @override
  String get companionMemoryActions => 'このメモリの操作';

  @override
  String get companionMemoryForgotten => 'うん、忘れたよ。';

  @override
  String get companionMemoryHostRestarted => 'ホストが再起動しました。もう一度送信してください。';

  @override
  String get companionMemoryHostUnsupported => 'ホストが古く、記憶を保存できません。先に更新してください。';

  @override
  String get companionTasksTitle => 'お願いしたこと';

  @override
  String get companionTasksEmpty => 'まだ何もお願いされていません。';

  @override
  String get companionTasksEmptyHint => '「明日の朝9時に起こして」と言ってくれれば大丈夫。';

  @override
  String get companionTasksEarlier => '以前のお願い';

  @override
  String get companionTaskMissing => 'この件は見つかりませんでした。';

  @override
  String get companionTaskChanged => 'この件は後から変更されています。最新の内容で進めます。';

  @override
  String get companionReminderEdit => 'リマインダーを変更';

  @override
  String get companionReminderCancel => 'リマインドしない';

  @override
  String get companionReminderText => 'リマインドする内容';

  @override
  String get companionReminderWhen => '日時';

  @override
  String get companionReminderWhenHint => '例：2026-11-21 08:00';

  @override
  String get companionReminderZone => 'タイムゾーン';

  @override
  String get companionReminderZoneHint => '例：Asia/Tokyo または +09:00';

  @override
  String get companionReminderQueued => 'リマインダーの依頼を受け付けました。登録完了はまだ確認できていません。';

  @override
  String get companionReminderDone => '設定しました。時間になったらお知らせします。';

  @override
  String get companionReminderUnknown => 'このリマインダーが登録できたか確認できていません。システムのアラームを確認していただけますか？';

  @override
  String get companionReminderFailed => '申し訳ありません、このリマインダーを設定できませんでした。';

  @override
  String get companionReminderCancelled => 'わかりました、このリマインダーは取り消しました。';

  @override
  String get companionReminderTextMissing => '何についてリマインドしましょうか？';

  @override
  String get companionReminderDateMissing => 'どの日にリマインドしましょうか？';

  @override
  String get companionReminderTimeMissing => 'その日の何時にリマインドしましょうか？';

  @override
  String get companionReminderZoneMissing => 'どのタイムゾーンを基準にしましょうか？';

  @override
  String get companionReminderGap => 'その日のその時刻はサマータイムでスキップされます。別の時刻を選んでください。';

  @override
  String get companionReminderOverlap => 'その日のその時刻は2回あります。どちらにしますか？';

  @override
  String get companionReminderOverlapChoose => 'どちらか選ぶ';

  @override
  String get companionReminderFirst => '1回目';

  @override
  String get companionReminderSecond => '2回目';

  @override
  String get companionReminderNotificationsMissing => '設定しましたが、通知がオフなのでお知らせできません。';

  @override
  String get companionReminderChannelMissing => '設定しましたが、「リマインダー」の通知がオフなのでお知らせできません。';

  @override
  String get companionReminderGroupMissing => '設定しましたが、リマインダーの通知グループがオフなのでお知らせできません。';

  @override
  String get companionReminderTimePassed => '指定された時刻はすでに過ぎているため、遅れて通知しないようにしました。';

  @override
  String get companionReminderInvalidTime => '時間がわかりませんでした。何日の何時ですか？';

  @override
  String get companionReminderCancelUnknown => '取り消しを受け付けました。まだ確認中です。';

  @override
  String get companionReminderSyntax => '日時を教えてください。例：「明日の朝8時に身分証を持っていくようリマインドして」。';

  @override
  String get companionReminderSaveFailed => '保存できませんでした。入力した内容は残っていますので、もう一度お試しください。';

  @override
  String get companionReminderSettings => 'システム設定を開く';

  @override
  String get companionReminderCheck => '更新';

  @override
  String get companionReminderUnknownNotification => 'このリマインダーはすでに鳴った可能性がありますが、確実ではありません。';

  @override
  String companionReminderCancelSource(String text) {
    return '$textのリマインダーをキャンセル';
  }

  @override
  String get companionReminderNotHere => 'この端末で設定したものではないため、ここでは変更できません。';

  @override
  String get companionReminderPlatformUnavailable => '現在、端末のリマインダーを確認できません。少し経ってからもう一度確認してください。';

  @override
  String get companionReminderPastRegistration => '以前は登録されていました。';

  @override
  String get companionLookupQueued => '調べています。少々お待ちください。';

  @override
  String get companionLookupDone => '見つかりました。参照元は下にあります。';

  @override
  String get companionLookupPartial => 'いくつか見つかりましたが、その日の状況はまだ断定できません。';

  @override
  String get companionLookupFailed => '今回は確かな情報が見つからず、判断できませんでした。';

  @override
  String get companionLookupUnknown => '明確な結果が得られませんでした。いったん自動で再検索はしません。';

  @override
  String get companionLookupCancelled => 'わかりました、調べるのをやめます。';

  @override
  String get companionLookupCancelUnknown => '中止の依頼は記録しましたが、元の検索が止まったかまだ確認できていません。';

  @override
  String get companionLookupUnavailable => '現在、検索先に接続できないため結果を取得できていません。';

  @override
  String get companionLookupDeadline => '約束の時刻を過ぎたため、ここまでで検索を終了しました。';

  @override
  String get companionLookupInputLimit => '資料が多すぎて一度に読みきれないため、先に参照元をお渡しします。';

  @override
  String get companionLookupQueryLong => '名前が少し長いようです。取り違えない範囲で短めの名称はありますか？';

  @override
  String get companionLookupAnswerIncomplete => '資料は見つかりましたが、まだ整理しきれていません。先に参照元をお渡しします。';

  @override
  String get companionLookupNotHere => 'この端末で調べたものではないため、結果だけ見られます。';

  @override
  String get companionLookupSources => '確認した参照元';

  @override
  String get companionLookupSearchOnly => '検索スニペットのみ確認し、ページ本文は開いていません';

  @override
  String get companionLookupNoTitle => 'タイトルなし';

  @override
  String get companionLookupCancel => '調べなくていい';

  @override
  String get companionLookupSaveFailed => 'うまく受け付けられませんでした。少し経ってからもう一度お試しください。';

  @override
  String companionLookupCancelSource(String name) {
    return '$nameの調べものをキャンセル';
  }

  @override
  String companionLookupObservedAt(String time) {
    return '$time に確認';
  }

  @override
  String companionLookupViewSources(String name) {
    return '参照元を見る · $name';
  }

  @override
  String get companionNotesTitle => 'メモをToDoリストに整理';

  @override
  String get companionNotesView => 'この件を見る';

  @override
  String get companionNotesOriginalHost => 'この件は以前使ったパソコン上にあります。そちらに接続すると続きを確認できます。';

  @override
  String get companionNotesChooseDirectory => 'メモのフォルダを選ぶ';

  @override
  String get companionNotesChangeDirectory => 'ノートのフォルダを選び直す';

  @override
  String get companionNotesChooseOutput => '保存先フォルダを選ぶ';

  @override
  String get companionNotesChangeOutput => '保存先を選び直す';

  @override
  String get companionNotesKeepDirectory => 'メモのフォルダを変更しない';

  @override
  String get companionNotesKeepOutput => '保存先フォルダを変更しない';

  @override
  String get companionNotesQueued => '受け付けました。パソコンの引き継ぎを待っています。';

  @override
  String get companionNotesRunning => 'パソコンがこの作業を引き受けました。結果はまだ出ていません。';

  @override
  String get companionNotesDone => '整理が終わりました。ToDoリストを新しいファイルに保存しましたので、タップして確認できます。';

  @override
  String get companionNotesPartial => '途中まで整理して停止しました。作成済みの内容は先に確認できます。';

  @override
  String get companionNotesFailed => '今回は整理を完了できませんでした。';

  @override
  String get companionNotesWaiting => 'この作業はまだ続けられません。依頼はここに残してあります。';

  @override
  String get companionNotesUnknown => 'パソコン側の現在の状況がまだ確認できていません。';

  @override
  String get companionNotesCancelUnknown => '中止を受け付けました。パソコンの停止は未確認です。できたファイルは残ります。';

  @override
  String get companionNotesCancelled => 'わかりました、整理を中止しました。すでに書き込まれたファイルは残っています。';

  @override
  String get companionNotesPauseUnavailable => '離れたら止める約束ですが、判断できないので始めていません。離れても続けますか？';

  @override
  String get companionNotesOpportunityLost => 'パソコンに接続できませんでした。まだ必要ならもう一度言ってください。';

  @override
  String get companionNotesDeadline => '約束の期限を過ぎたため、これ以上は続行しません。';

  @override
  String get companionNotesOriginalPending => '変更内容がパソコンに届きました。反映まで少々お待ちください。';

  @override
  String get companionNotesSaveFailed => 'うまく受け付けられませんでした。依頼は残っていますので、少し経ってからもう一度お試しください。';

  @override
  String get companionNotesModifiedDay => 'その日に編集したノートを ToDo 1 枚にまとめます。元のファイルは変えません。';

  @override
  String get companionNotesNoInputs => 'その日にこのフォルダ内で更新されたメモがなかったため、ToDoリストは作成しませんでした。';

  @override
  String get companionNotesOutputExists => '同じ名前のファイルがあります。別の名前にしてください。';

  @override
  String get companionNotesFileCountLimit => '該当するノートが 20 件を超えました。もっと小さいフォルダにしてください。';

  @override
  String get companionNotesFileSizeLimit => '64 KiB を超えるノートがあります。範囲を絞ってください。';

  @override
  String get companionNotesTotalSizeLimit => '合計が 256 KiB を超えました。範囲を絞るか、分けてください。';

  @override
  String get companionNotesModelLimit => '一度に読みきれません。範囲を絞ってください。';

  @override
  String get companionNotesPause => '離れたら一時停止';

  @override
  String get companionNotesForegroundStart => 'ここで続ける';

  @override
  String get companionNotesForegroundReady => '見ている間だけ進め、離れると止まります。';

  @override
  String get companionNotesForegroundUnknown => 'パソコン側の進捗がまだ確認できていません。更新して確認してください。';

  @override
  String get companionNotesContinue => '離れた後も続ける';

  @override
  String get companionNotesAllowQueue => 'パソコンがオフラインなら接続を待つ';

  @override
  String get companionNotesNoQueue => 'パソコンがオフラインなら待たない';

  @override
  String get companionNotesApproval => 'パソコン側で続行の承認が必要です。';

  @override
  String get companionNotesOpenFile => 'ToDoリストを見る';

  @override
  String get companionNotesFileMissing => 'このファイルが見つかりませんでした。自動での再生成はしていません。';

  @override
  String get companionNotesFileChanged => 'このファイルは後から変更されており、作成した当時の内容ではなくなっています。';

  @override
  String get companionNotesFileUnknown => 'このファイルは現在開けません。';

  @override
  String get companionNotesCancel => '整理をやめる';

  @override
  String get companionNotesEdit => '内容を変更';

  @override
  String get companionNotesDate => 'どの日のメモ';

  @override
  String get companionNotesFilename => '新しいファイル名（.md または .txt）';

  @override
  String get companionNotesDeadlineField => '締め切り';

  @override
  String get companionNotesClearDeadline => '期限なし';

  @override
  String get companionNotesKeepDeadline => '期限を変更しない';

  @override
  String companionNotesSourceDirectory(String path) {
    return 'メモの場所：$path';
  }

  @override
  String companionNotesOutputDirectory(String path) {
    return '保存先：$path';
  }

  @override
  String companionNotesDue(String time) {
    return '$time までに完了';
  }

  @override
  String companionNotesCancelSource(String name) {
    return '「$name」のメモ整理をキャンセル';
  }

  @override
  String companionNotesAmendSource(
    String date,
    String name,
    String deadline,
    String afterExit,
    String queue,
    String source,
    String output,
  ) {
    return 'メモ整理の内容を変更：$dateのメモを「$name」として保存、期限：$deadline、$afterExit、$queue、$source、$output。';
  }

  @override
  String get companionNotesRetry => 'パソコンに続きを任せる';

  @override
  String get companionNotesSubmitSaved => '今すぐパソコンへ送る';

  @override
  String get companionNotesResendOriginal => 'もう一度パソコンへ送る';

  @override
  String get companionNotesResendCancel => '中止をもう一度パソコンへ伝える';

  @override
  String get companionNotesResendAmend => '変更内容をもう一度パソコンへ送る';

  @override
  String get companionMapChoose => 'どの地図アプリで開きますか？';

  @override
  String get companionMapSystemChoice => 'システム側で選ぶ';

  @override
  String get companionMapDone => '住所を地図アプリへ渡しました。';

  @override
  String get companionMapUnknown => '地図が開いたか確認できていません。自動では再度開きません。';

  @override
  String get companionMapCancelled => '取り消しました。地図が開いていたら閉じてください。';

  @override
  String get companionMapUnavailable => '現在地図アプリを使えません。住所は残っているのでコピーできます。';

  @override
  String get companionMapNotHere => '以前の記録です。住所のコピーか、もう一度開くことができます。';

  @override
  String get companionMapFailed => '地図を開けませんでした。住所はここにあるのでコピーできます。';

  @override
  String get companionMapChoiceWaiting => 'アプリ選択画面を開きましたが、どの地図アプリに渡されたかまだ確認できていません。';

  @override
  String get companionMapWaiting => '今回はまだ地図を開いていません。住所は保持しています。';

  @override
  String get companionMapQueued => '住所は記録しました。まだ地図は開いていません。';

  @override
  String get companionMapSaveFailed => '地図が開いたか確認できませんでした。';

  @override
  String companionMapTarget(String label) {
    return '選択した地図：$label';
  }

  @override
  String get companionMapCopy => '元の住所をコピー';

  @override
  String get companionMapView => '住所を見る';

  @override
  String get companionMapReopen => 'もう一度開く';

  @override
  String get companionMapCancel => '今回の起動をキャンセル';

  @override
  String get companionMapReopenSource => 'この住所をもう一度地図で開く';

  @override
  String get companionMapCancelSource => 'この住所を地図で開くのをキャンセル';

  @override
  String get companionFindTitle => '原稿を探す';

  @override
  String get companionFindSavedDirectory => '以前使ったフォルダを選ぶ';

  @override
  String get companionFindSeven => '7時というのは午前と午後のどちらですか？';

  @override
  String get companionFindMorningSeven => '午前 07:00';

  @override
  String get companionFindEveningSeven => '午後 19:00';

  @override
  String companionFindChooseDirectory(String name) {
    return '「$name」フォルダを選ぶ';
  }

  @override
  String get companionFindChooseAgain => '別のフォルダを選び直す';

  @override
  String get companionFindKeepDirectory => '元のフォルダのまま探す';

  @override
  String get companionFindDone => '検索が終わりました。結果は下にあります。';

  @override
  String get companionFindPartial => 'すべては探せませんでした。見つかった分は下にあります。';

  @override
  String get companionFindFailed => '今回の検索を完了できませんでした。これまでの記録は残っています。';

  @override
  String get companionFindWaiting => 'まだ検索を続けられません。後でもう一度確認してください。';

  @override
  String get companionFindCancelled => '検索を停止しました。これまでに作成された一覧は残っています。';

  @override
  String get companionFindCancelUnknown => '中止を受け付けました。パソコンの停止は未確認です。';

  @override
  String get companionFindCancel => '検索を止める';

  @override
  String get companionFindCancelSource => '今回の原稿検索をキャンセル';

  @override
  String companionFindAmendSource(
    String date,
    String formats,
    String deadline,
    String afterExit,
    String queue,
    String source,
  ) {
    return '原稿検索を変更：この階層で$dateに更新された$formatsファイルのみ検索。期限：$deadline、$afterExit、$queue、$source。';
  }

  @override
  String get companionFindDate => '原稿の更新日';

  @override
  String companionFindScope(String formats) {
    return 'このフォルダ直下で当日編集された $formats';
  }

  @override
  String companionFindSourceDirectory(String path) {
    return '検索フォルダ：$path';
  }

  @override
  String get companionFindReport => '今回見つかった原稿';

  @override
  String get companionFindPreviousReport => '以前見つかった原稿';

  @override
  String companionFindCoverage(String entries, String supported, String matches) {
    return '$entries 件を確認、形式一致 $supported 件、日付一致 $matches 件';
  }

  @override
  String get companionFindEnumerationPartial => 'まだ確認が終わっていない箇所があります。';

  @override
  String get companionFindEntryLimit => '確認したのは最初の 200 件です。';

  @override
  String get companionFindCandidateLimit => '20 件を超えたため、20 件だけ表示しています。';

  @override
  String get companionFindEmpty => 'この日に編集された原稿はありません。';

  @override
  String companionFindGap(String name) {
    return 'この項目はまだ確認できていません：$name';
  }

  @override
  String companionFindModified(String time) {
    return '更新日時：$time';
  }

  @override
  String get companionFindWasUnreadable => 'そのとき読めませんでした';

  @override
  String get companionFindSourceOffline => '元のパソコンに接続すると原稿を開けます。';

  @override
  String get companionFindSourceMissing => 'この原稿は見つかりません。';

  @override
  String get companionFindSourceChanged => 'この原稿はその後変更されています。';

  @override
  String get companionFindSourceUnreadable => '原稿を最後まで開けませんでした。';

  @override
  String get companionFindSourceUnknown => '今は開けません。元のパソコンに接続してからお試しください。';

  @override
  String get companionFindDeadline => '時間を過ぎました。これまでの結果は残っています。';

  @override
  String get companionFindOriginalPending => 'パソコンに変更内容が届きましたが、元の検索の確認がまだ必要です。';

  @override
  String get companionFindUnknown => 'パソコンの進み具合がまだわかりません。';

  @override
  String get companionCompareTitle => '2つの原稿を比較';

  @override
  String get companionCompareA => 'A · 旧原稿';

  @override
  String get companionCompareB => 'B · 新原稿';

  @override
  String get companionCompareAmbiguousFile => '同名のファイルがあります。元のパソコンに接続して選んでください';

  @override
  String get companionCompareOriginalHost => '元のパソコンに接続すると確認できます。';

  @override
  String get companionCompareSaveFailed => 'うまくいきませんでした。あとでもう一度お試しください。';

  @override
  String companionCompareSaved(String side) {
    return '以前選んだ$sideを選択';
  }

  @override
  String companionCompareChooseDirectory(String side) {
    return '$sideがあるフォルダを選択';
  }

  @override
  String companionCompareFilename(String side) {
    return '$sideのファイル名を入力';
  }

  @override
  String get companionCompareFileLimit => 'Markdown か txt、64 KiB まで';

  @override
  String get companionCompareFilenameMissing => 'ファイル名を入力してください。';

  @override
  String get companionCompareQueued => '2つの原稿を記録しました。パソコンの引き継ぎを待っています。';

  @override
  String get companionCompareRunning => '2つの原稿をパソコンへ渡しました。比較結果はまだ出ていません。';

  @override
  String get companionCompareDone => '2つの原稿の比較結果が準備できました。';

  @override
  String get companionComparePartial => '一部だけ完了しました。確認済みの分は下にあります。';

  @override
  String get companionCompareCancelled => '比較の続行を停止しました。これまでに得られた比較結果は残っています。';

  @override
  String get companionCompareCancelUnknown => '中止を受け付けました。パソコンの停止は未確認です。';

  @override
  String get companionCompareWaiting => 'まだ続けられません。選んだ 2 つの原稿はそのままです。';

  @override
  String get companionCompareUnknown => 'パソコンの進み具合がまだわかりません。';

  @override
  String get companionCompareFailed => '比較できませんでした。元のファイルはそのままです。';

  @override
  String get companionCompareDeadline => '時間になったので、続けませんでした。';

  @override
  String get companionCompareOriginalPending => '変更を保存しました。パソコンはまだ原稿を待っています。';

  @override
  String get companionCompareReport => '今回のテキスト比較';

  @override
  String get companionCompareUnfinishedReport => '未完了の比較';

  @override
  String get companionComparePreviousReport => '以前のテキスト比較';

  @override
  String get companionCompareUnread => '最後まで読めていません';

  @override
  String get companionCompareChanged => '比較中に変更された可能性があります';

  @override
  String get companionCompareIncomplete => '未完了の部分があります';

  @override
  String get companionCompareIdentical => '2 つの原稿に文字の違いはありません。';

  @override
  String companionCompareCoverage(String total, String shown) {
    return '変更 $total か所のうち $shown か所を表示';
  }

  @override
  String get companionCompareSourceOrder => '原文の順';

  @override
  String companionCompareDifference(String number) {
    return 'テキスト変更 $number';
  }

  @override
  String get companionCompareNoExcerpt => 'こちら側に文章はありません';

  @override
  String get companionCompareSuggestions => 'リハーサル提案';

  @override
  String companionComparePractice(String number, String practice) {
    return '変更 $number：$practice';
  }

  @override
  String get companionCompareSuggestionsUnknown => '練習のヒントは確認中です';

  @override
  String get companionCompareSuggestionsMissing => '練習のヒントはまだありません';

  @override
  String companionCompareParagraph(String range) {
    return '第$range段落';
  }

  @override
  String companionCompareBetween(String before, String after) {
    return '第$before段落と第$after段落の間';
  }

  @override
  String companionCompareAfter(String number) {
    return '第$number段落の後';
  }

  @override
  String companionCompareBefore(String number) {
    return '第$number段落の前';
  }

  @override
  String companionCompareLines(String range) {
    return '$range行目付近';
  }

  @override
  String get companionCompareCancel => '比較を止める';

  @override
  String get companionCompareCancelSource => '今回の比較をキャンセルし、返却済みの結果は保持します。';

  @override
  String companionCompareAmendSource(String deadline, String exit, String queue, String inputs) {
    return 'この原稿比較を変更：$deadline、$exit、$queue、$inputs。2つの元ファイルはいずれも変更しません。';
  }

  @override
  String get companionCompareChooseAgain => 'A（旧原稿）とB（新原稿）を選び直す';

  @override
  String get companionCompareKeepInputs => '元のA（旧原稿）とB（新原稿）をそのまま使う';

  @override
  String get companionReceiptTitle => '領収書を整理';

  @override
  String get companionReceiptSaveFailed => 'パソコンに渡せませんでした。あとでもう一度お試しください。';

  @override
  String get companionReceiptOriginalHost => '元のパソコンに接続すると続けられます。';

  @override
  String companionReceiptInput(String index) {
    return '$index件目';
  }

  @override
  String companionReceiptSavedInput(String index) {
    return '以前選んだ$index件目の領収書を選択';
  }

  @override
  String companionReceiptChooseDirectory(String index) {
    return '$index件目の領収書はどのフォルダにありますか？';
  }

  @override
  String companionReceiptFilename(String index) {
    return '$index件目の領収書のファイル名';
  }

  @override
  String companionReceiptFormats(String formats) {
    return '$formats、1 件 4 MiB まで';
  }

  @override
  String get companionReceiptSavedOutput => '新しい表をどのフォルダに置きますか？';

  @override
  String get companionReceiptQueued => '端末に記録しました。まだパソコンへは渡していません。';

  @override
  String get companionReceiptRunning => 'パソコンが作業中です。表はまだできていません。';

  @override
  String get companionReceiptDone => '表ができました。すべての項目を確認済みです。';

  @override
  String get companionReceiptPartial => '表ができました。未確認の項目があります。';

  @override
  String get companionReceiptCancelled => '中止しました。できた表は残っています。';

  @override
  String get companionReceiptFailed => '表を作れませんでした。わかった内容は下にあります。';

  @override
  String get companionReceiptWaiting => 'まだ表を作り始めていません。あとで続けられます。';

  @override
  String get companionReceiptUnknown => '表ができたかまだわかりません。';

  @override
  String get companionReceiptCancelUnknown => '中止を受け付けました。パソコンの停止は未確認です。';

  @override
  String get companionReceiptNoFields => '4 枚の領収書に使える項目がなく、表は作りませんでした。';

  @override
  String get companionReceiptOutputExists => '同じ名前のファイルがあります。別の名前にしてください。';

  @override
  String get companionReceiptDeadline => '時間を過ぎました。これまでの成果は残っています。';

  @override
  String get companionReceiptOriginalPending => 'パソコンはまだ領収書を待っています。';

  @override
  String get companionReceiptReport => '確認できた領収書項目';

  @override
  String get companionReceiptPreviousReport => '以前確認した領収書項目';

  @override
  String companionReceiptCoverage(String count) {
    return '4 枚中 $count 枚に確認済みの項目があります';
  }

  @override
  String get companionReceiptImageScope => '文字だけ読みました。画像内は未確認です';

  @override
  String get companionReceiptUnread => '最後まで読めていません';

  @override
  String get companionReceiptParseFailed => '文字を完全に取り出せませんでした';

  @override
  String get companionReceiptChanged => '元のファイルが変わった可能性があります';

  @override
  String get companionReceiptDate => '日付';

  @override
  String get companionReceiptItem => '項目';

  @override
  String get companionReceiptAmount => '金額';

  @override
  String companionReceiptUnverified(String reason) {
    return '未確認：$reason';
  }

  @override
  String get companionReceiptFieldUnknown => '原文からこの項目を確定できませんでした';

  @override
  String companionReceiptSourcePosition(String from, String to) {
    return '$from〜$to行目';
  }

  @override
  String companionReceiptPdfPosition(String page, String from, String to) {
    return '$page ページ、$from–$to 行';
  }

  @override
  String companionReceiptOpenWorkbook(String name) {
    return '$nameを開く';
  }

  @override
  String get companionReceiptOpenFailed => 'この表を開けません。あとでもう一度お試しください。';

  @override
  String get companionReceiptChooseAgain => '4件の領収書を選び直す';

  @override
  String get companionReceiptKeepInputs => '4件の領収書をそのまま使う';

  @override
  String get companionReceiptOutputName => '新しい表のファイル名（.xlsx）';

  @override
  String get companionReceiptCancelSource => '今回の領収書整理をキャンセルし、未完了の作業を止めて作成済みの表は保持します。';

  @override
  String companionReceiptAmendSource(
    String name,
    String deadline,
    String afterExit,
    String queue,
    String inputs,
    String output,
  ) {
    return 'この領収書整理を「$name」の新規作成に変更します。期限：$deadline、離れた後：$afterExit、パソコン待機：$queue、元ファイル：$inputs、保存先フォルダ：$output。';
  }

  @override
  String get companionReceiptNoText => '読める文字がありません';

  @override
  String get companionReceiptPassword => '元のファイルにパスワードが必要です';

  @override
  String get companionReceiptPdfUnavailable => 'このパソコンでは PDF の文字を読めません';

  @override
  String get companionReceiptLimit => '大きすぎて読みきれません';

  @override
  String get companionReceiptDateUnknown => '日付が不完全か曖昧です';

  @override
  String get companionReceiptItemUnknown => '項目が不明です';

  @override
  String get companionReceiptAmountUnknown => '金額か通貨が不明です';

  @override
  String get companionReceiptKeepOutput => '元の保存先フォルダをそのまま使う';

  @override
  String get companionReceiptPriorResult => '以前の表はあります。新しい表はまだです。';

  @override
  String get companionLegacyConversation => '以前のチャット（キャラクター未記録）';

  @override
  String get companionScreen => '一緒に画面を見る';

  @override
  String get companionScreenHint => '一緒に画面を見て、気になったら話しかけます。スクリーンショットは保存しません。';

  @override
  String get companionScreenSwitch => '一緒に見てもらう';

  @override
  String get companionScreenAllowProjection => '画面録画を許可';

  @override
  String get companionScreenOpenAccessibility => 'ユーザー補助をオンにする（推奨）';

  @override
  String get companionScreenOpenAccessibilityHint => '読み取り精度が高く、画面の画像も見られます';

  @override
  String companionScreenMuted(String time) {
    return '$time まで静かにしています';
  }

  @override
  String get companionScreenUnmute => '今すぐ再開';

  @override
  String get companionScreenStatusOff => 'オフ';

  @override
  String companionScreenStatusWatching(String frequency) {
    return '視聴中 · $frequency';
  }

  @override
  String get companionScreenStatusBlind => '画面が見えません。タップして許可してください';

  @override
  String get companionScreenStatusAway => '先に「いつもそばに」をオンにしてください';

  @override
  String get companionScreenNotStarted => '画面の見守りが始まっていません。「いつもそばに」を入れ直してください。';

  @override
  String get companionScreenLastNoModel => '前回はモデルを使えませんでした。モデル設定を確認してください。';

  @override
  String get companionScreenLastQuota => '前回は1時間の発話上限に達しました。しばらく待つか上限を調整してください。';

  @override
  String get companionScreenLastRequestFailed => '前回のリクエストに失敗しました。接続とモデル設定を確認してください。';

  @override
  String get companionScreenLastPermission => '前回は画面を見る権限がありませんでした。権限を確認してください。';

  @override
  String get companionScreenVision => '画像も見る';

  @override
  String get companionScreenVisionHint => '画面と直近の会話を画像対応モデルに送ります。画像は保存しません。';

  @override
  String get companionScreenVisionTextOnly => '今は文字だけです。画像にはユーザー補助の画面取得と端末内 OCR が必要です。';

  @override
  String get companionScreenVisionModel => '画像認識に使うモデル';

  @override
  String get companionScreenMemory => '一緒に見たことも覚える';

  @override
  String get companionScreenMemoryHint => '一緒に見たことを思い出と日記に残します';

  @override
  String get companionScreenMemoryNotSaved => 'この設定を保存できませんでした。再起動後に元に戻る場合があります';

  @override
  String get companionScreenVisionUnsupported => 'このモデルは画像を読めません。別のモデルを選んでください。';

  @override
  String get companionScreenVisionChoose => '画像対応モデルを選択';

  @override
  String get companionScreenVisionAvailable => 'このモデルは画像対応です。端末内 OCR をオンにしてください';

  @override
  String get companionScreenVisionChecking => '選択したモデルを確認中です。いったんテキストのみ使用します';

  @override
  String get companionScreenVisionUnavailable => '現在の接続またはモデルは画像非対応のため、画面視聴ではテキストのみ使用します';

  @override
  String get companionScreenFrequency => '話しかける頻度';

  @override
  String get companionScreenSilent => '見るだけ';

  @override
  String get companionScreenSilentHint => '話しかけず、会話や記憶にも残しません。画面の内容はモデルに送られ、料金がかかることがあります。';

  @override
  String get companionScreenQuiet => '静か';

  @override
  String get companionScreenQuietHint => 'めったに話さず、大切なことだけ伝えます';

  @override
  String get companionScreenNormal => 'ふつう';

  @override
  String get companionScreenNormalHint => '気になるものを見つけたらひとこと話しかけます';

  @override
  String get companionScreenChatty => 'おしゃべり';

  @override
  String get companionScreenChattyHint => 'もっとたくさん話しかけてくれます';

  @override
  String get companionScreenLive => 'リアルタイム';

  @override
  String get companionScreenLiveHint => 'ずっと見守り続け、1分に何度も話すことがあります（コストも最も高くなります）';

  @override
  String get companionScreenPerHour => '1時間あたりの最大発言回数';

  @override
  String get companionScreenPerHourNone => '無制限';

  @override
  String companionScreenPerHourCount(int count) {
    return '$count回';
  }

  @override
  String get companionScreenUsageAccess => '使用中のアプリを知らせる';

  @override
  String get companionScreenUsageAccessHint => '画面録画方式では、どのアプリを開いているか把握するためにこの権限が必要です';

  @override
  String companionScreenCost(String amount) {
    return '今日はおよそ¥$amount';
  }

  @override
  String companionScreenCostAtLeast(String amount) {
    return '今日は少なくとも¥$amount';
  }

  @override
  String get companionNotices => '通知を気にかけてくれる';

  @override
  String get companionNoticesHint => '選んだアプリの通知から、大事なことだけ伝えます';

  @override
  String get companionNoticesNeedsAccess => 'あと一歩：DSH Goに通知の読み取りを許可してください';

  @override
  String get companionNoticesAllow => '許可する';

  @override
  String get companionNoticesApps => '彼女が見るアプリ';

  @override
  String get companionNoticesAppsEmpty => 'オンにした後、通知が届いたアプリがここに表示されます';

  @override
  String companionNoticesAppCount(int count) {
    return '過去7日間で$count件';
  }

  @override
  String get companionNoticesQuiet => '最近届いた通知はありません';

  @override
  String companionNoticesToday(int received, int said) {
    return '今日$received件受信 · 彼女が$said回話しました';
  }

  @override
  String get companionNoticesFooter => '選んだアプリの通知だけをモデルに送ります。原文は保存せず、ロック中は見ません。';

  @override
  String get companionNoticesFailed => '変更できませんでした。もう一度お試しください';

  @override
  String get companionNoticeLevelOff => '見ない';

  @override
  String get companionNoticeLevelOffHint => 'このアプリの通知は読みません';

  @override
  String get companionNoticeLevelGlance => 'ひと目見る';

  @override
  String get companionNoticeLevelGlanceHint => '伝えるか判断するためだけに確認し、すぐ忘れます';

  @override
  String get companionNoticeLevelRemember => '覚えておく';

  @override
  String get companionNoticeLevelRememberHint => '覚えておく価値のある近況を書き留めます';

  @override
  String get companionMemoryAll => 'すべて';

  @override
  String get companionMemoryFromNotices => '通知から';

  @override
  String get companionMemoryNoticesClear => 'すべて消去';

  @override
  String get companionMemoryNoticesClearTitle => '通知から覚えたことを忘れてもらいますか？';

  @override
  String get companionMemoryNoticesClearBody => '書き留めた近況をすべて削除し、同じことは今後も残しません。';

  @override
  String get companionPanelCompany => 'コンパニオン';

  @override
  String get companionPanelHer => '彼女';

  @override
  String get companionPanelTalk => 'チャット';

  @override
  String get companionPanelMore => 'その他';

  @override
  String get companionDrawerHere => 'いつもそばに';

  @override
  String get companionDrawerRoom => 'コンパニオンルーム';

  @override
  String get companionTabRoom => 'ルーム';

  @override
  String get companionTabMemory => 'メモリ';

  @override
  String get companionTabTasks => 'お願い';

  @override
  String get companionTabHer => '彼女';

  @override
  String companionDrawerReminderToday(String time) {
    return '$time にリマインド';
  }

  @override
  String companionDrawerReminderTomorrow(String time) {
    return '明日 $time';
  }

  @override
  String companionDrawerReminderLater(String date) {
    return '$date にリマインド';
  }

  @override
  String companionRawEraseAsk(String quote) {
    return '「$quote」という元の発言も一緒に消しますか？消すと元に戻せません。';
  }

  @override
  String companionRawEraseAskMany(String quote, int count) {
    return '「$quote」ほか$count件の元の発言も一緒に消しますか？消すと元に戻せません。';
  }

  @override
  String get companionRawEraseYes => '消す';

  @override
  String get companionRawEraseNo => '残す';

  @override
  String get companionRawErased => 'うん、元の発言も消したよ。';

  @override
  String get companionRawKept => 'うん、元の発言は残しておくね。';

  @override
  String get companionRawEraseGone => '今回は間に合わなかったため、元の発言は残っています。';

  @override
  String get companionSetupWorkshop => 'ワークショップで探す';

  @override
  String get companionRosterTitle => 'コンパニオン';

  @override
  String get companionRosterHere => 'いまルームにいます';

  @override
  String get companionRosterAdd => 'コンパニオンを追加';

  @override
  String get companionRosterBring => 'ルームに迎える';

  @override
  String get companionRosterRemove => 'この端末から削除';

  @override
  String companionRosterRemoveConfirm(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get companionRosterRemoveBody => '素材は削除されます。記憶とリマインダーは残ります。';

  @override
  String get companionRosterRemoveAction => '削除';

  @override
  String get companionMemoryPaused => '現在、新しいメモリを自動で記録できません';

  @override
  String get companionMemoryPausedKey => 'ライトモードでは先に端末でモデルのAPIキーを設定する必要があります';

  @override
  String get companionMemoryPausedModel => '彼女のセッションにモデルがまだ選ばれていません';

  @override
  String get companionMemoryPausedTools => 'このモデルはメモリツールに対応していません。別のモデルをお試しください';

  @override
  String get companionMemoryPausedHost => 'ホストにつながると続きを覚えます';

  @override
  String get companionFloatSetup => 'ルームで彼女を迎え入れてください';

  @override
  String get companionFloatNotReady => '彼女はまだ準備できていません。ルームで確認してください';

  @override
  String get companionFloatCheckTurn => '接続できませんでした。ルームでこのターンを確認してください';

  @override
  String get companionFloatFailed => 'このターンは最後まで完了しませんでした。ルームで状況を確認してください';

  @override
  String get companionScreenVisionFailed => '最近画像を読めなかったため、文字で代用中';

  @override
  String get companionAppearanceTitle => 'ルームの外観';

  @override
  String get companionAppearanceTheme => 'テーマカラー';

  @override
  String get companionAppearanceFollowApp => 'アプリに合わせる';

  @override
  String get companionAppearanceBrightness => '画面の明るさ';

  @override
  String get companionAppearanceBackdrop => 'ルーム背景';

  @override
  String get companionAppearanceTalk => 'チャットの見た目';

  @override
  String get companionTalkPage => 'フラット';

  @override
  String get companionTalkBubbles => '吹き出し';

  @override
  String get companionTalkSample => 'いいよ。\n\nゆっくりでいいから、聞かせて。';

  @override
  String get companionBackdropTheme => 'アンビエントグラデーション';

  @override
  String get companionBackdropWater => '海底の水景';

  @override
  String get companionBackdropScene => '厳選シーン';

  @override
  String get companionBackdropImage => 'カスタム画像';

  @override
  String get companionSceneAurora => '極夜のオーロラ';

  @override
  String get companionSceneSunset => 'ぬくもりの夕焼け';

  @override
  String get companionSceneForest => '霧に包まれた松林';

  @override
  String get companionSceneSakura => '桜吹雪の月夜';

  @override
  String get companionBackdropPickImage => '画像を選ぶ';

  @override
  String get companionBackdropChangeImage => '画像を変更';

  @override
  String get companionBackdropClearImage => '画像を削除';

  @override
  String get companionBackdropBlur => '背景のぼかし';

  @override
  String get companionBackdropDim => '背景の暗さ';

  @override
  String get companionBackdropImageFailed => 'この画像は読み込めませんでした。別の画像をお試しください';

  @override
  String get companionAppearanceReset => 'デフォルトに戻す';

  @override
  String get companionBindSessionTitle => '既存セッションに紐づける';

  @override
  String get companionBindSessionSheetHint => 'このホストにある部屋の会話（アーカイブ含む）';

  @override
  String get companionBindSessionDisconnected => '現在ホストに接続していません。接続してから選択してください。';

  @override
  String get companionBindSessionLoading => 'コンパニオンルームのセッションを探しています…';

  @override
  String get companionBindSessionEmpty => '紐づけできる会話はほかにありません';

  @override
  String get companionBindSessionLoadFailed => 'ホストの会話を読み込めません。あとでもう一度お試しください。';

  @override
  String get companionBindSessionCurrent => '現在紐づけ中';

  @override
  String get companionBindSessionArchived => 'アーカイブ済み';

  @override
  String get companionBindSessionConfirmTitle => 'このチャットに紐づけますか？';

  @override
  String companionBindSessionConfirmBody(String title) {
    return '部屋は「$title」に切り替わり、今の会話はホストにアーカイブされます。忘れてもらったことも、古い会話には残っています。';
  }

  @override
  String get companionBindSessionConfirmAction => '紐づける';

  @override
  String get companionBindSessionDone => 'このチャットに切り替えたよ。';

  @override
  String get companionBindSessionUnsupported => 'ホストのエンジンが古いです。先に更新してください。';

  @override
  String get companionBindSessionInUse => 'このチャットはすでに別のコンパニオンに紐づけられています。';

  @override
  String get companionBindSessionStale => 'この会話は紐づけできません。分岐ではない元の会話を選んでください。';

  @override
  String get companionBindSessionFailed => '紐づけられませんでした。後でもう一度お試しください。';

  @override
  String get companionBlankFrame => '表示されませんか？設定で「ウェブ表示の互換モード」を切り替えて入り直してください。';

  @override
  String companionScreenLastRead(String time) {
    return '前回の画面読み取り $time';
  }

  @override
  String get companionScreenDetail => '画像を高精細にする';

  @override
  String get companionScreenDetailHint => '小さな文字まで読めますが、通信量と料金が増えます';

  @override
  String get companionAssistantCalendarDenied => 'カレンダーを読めません。システムの権限で許可してください。';

  @override
  String get companionAssistantPermissionsMissing => '権限画面を開けません。システム設定で DSH Go を探してください。';

  @override
  String get companionConnectTimeout => 'ホストへの接続がタイムアウトしました。ホストとネットワークを確認して、もう一度お試しください。';

  @override
  String get companionMemoryContextChanged => 'この会話の記憶が変わりました。部屋で確認してからお試しください。';

  @override
  String get companionMemoryAutoOrganize => '会話を自動整理';

  @override
  String get companionMemoryAutoOrganizeHint =>
      'この端末のすべてのパートナーについて、モデルが会話から記憶を抽出し、日ごとに整理します。停止中もカードの追加、編集、削除はできます。再開後に未処理の会話も整理します。';

  @override
  String get companionPhotoSources => '写真。長押しで画像の選択元を変更';

  @override
  String get companionScreenLastProtected => '前回は保護中または読み取り対象外の画面をスキップしました';

  @override
  String get companionScreenLastOcr => '前回は文字を読み取れませんでした。端末の文字認識を確認してください';

  @override
  String get companionScreenLastPhoneBusy => '前回はスマホ操作中のため画面の読み取りをスキップしました';

  @override
  String get companionVoiceLastHttpFailure => '直近の音声リクエストの失敗';

  @override
  String get companionVoiceLimitHint => 'リクエストが多すぎます。少し待つか、利用枠を確認してください。';

  @override
  String get companionTaskDeleteConfirm => '会話と記憶は残ります。';

  @override
  String get companionTaskDeleteTitle => 'この記録を削除しますか？';

  @override
  String get companionTouchReply => 'タッチにモデルで応答';

  @override
  String get companionTouchReplyHint => '現在のモデルで返事（1 日 20 回まで、課金の場合あり）';

  @override
  String get companionMemoryExchange => '記憶の読み込みと書き出し';

  @override
  String get companionMemoryExchangeHint =>
      '利用可能な記憶の本文だけをコピーします。通知、会話、識別情報の項目は含みません。memories、items、gists のいずれかを含む JSON を貼り付け、1 件選んで確認してください。保存すると端末のキャラクター間で共有されます。';

  @override
  String get companionMemoryCopyJson => '記憶を JSON でコピー';

  @override
  String get companionMemoryCopyHint => '記憶の本文のみ';

  @override
  String get companionMemoryPaste => '記憶 JSON を貼り付け';

  @override
  String get companionMemoryImport => 'インポート';

  @override
  String get companionMemoryPickOne => '確認する記憶を選ぶ';

  @override
  String get companionMemoryInvalidJson => 'インポートできる記憶がありません。形式を確認してください。';

  @override
  String get companionRecoverChats => '削除したパートナーの会話を復元';

  @override
  String get companionRecoverChatsTitle => 'すべてのパートナーの紐づけを解除しますか？';

  @override
  String get companionRecoverChatsAction => '解除';

  @override
  String get companionRecoverChatsHint => '会話はそれぞれのホストの一覧に戻ります。';

  @override
  String get companionHostChatTitle => 'ホストの会話のプリセットを使う';

  @override
  String get companionHostChatHint => '今の姿のまま、設定・記憶・ツール権限はホストのものを使います。部屋の設定やスマホの記憶は持ち込みません。';

  @override
  String get companionHostChatSearch => 'ワークスペース、会話、プリセットを検索';

  @override
  String get companionHostChatEmpty => '一致する会話がありません。QQ の会話は QQ プラグインのあるホストに接続してください。';

  @override
  String get companionHostChatChanged => 'ホスト接続または会話のプリセットが変わりました。戻って会話を選び直してください。';

  @override
  String get companionHostChatOpen => 'ホストの既存の会話で話す';

  @override
  String companionHiveLineDecide(String room, String question) {
    return '「$room」があなたの判断を待っているよ：$question';
  }

  @override
  String companionHiveLineChoose(String room, String question, String options) {
    return '「$room」があなたの判断を待っているよ：$question（$options）';
  }

  @override
  String companionHiveLineAllow(String room, String agent) {
    return '$agentが「$room」で許可を待って止まっているよ。見に行く？';
  }

  @override
  String companionHiveLineTrouble(String room, String agent, String reason) {
    return '「$room」で$agentが続けられなくなったみたい：$reason';
  }

  @override
  String companionHiveLineStuck(String room, String task) {
    return '「$room」が「$task」で止まっているよ。声をかけてみようか？';
  }

  @override
  String companionHiveLinePaused(String room) {
    return '「$room」でやり取りが何度も続いたから一度止めたみたい。続ける？';
  }

  @override
  String companionHiveLineDone(String room, String result) {
    return '「$room」が終わったよ：$result';
  }

  @override
  String companionHiveLineDonePlain(String room) {
    return '「$room」が終わったよ。見てみる？';
  }

  @override
  String companionHiveAway(String device) {
    return '$deviceに接続されていません';
  }

  @override
  String companionHiveCard(String room, String status) {
    return 'ルーム「$room」、$status';
  }

  @override
  String get companionHiveHelpers => 'デフォルトで頼む相手';

  @override
  String get companionHiveHelpersAbout => '相手を指定しないときに頼むメンバー';

  @override
  String get companionHiveHelpersAll => 'サインイン済みの全員';

  @override
  String get companionHiveHelpersAllAbout => '使用中のデバイス上';

  @override
  String companionHiveHelpersCount(int count) {
    return '$count人';
  }

  @override
  String get companionHiveHelpersNotHere => 'このデバイスにはありません';

  @override
  String get companionHiveHelpersNobody => 'エージェントのあるデバイスに接続すると、ここで選べるようになります。';

  @override
  String get companionToolHiveLook => 'ハイブを確認';

  @override
  String get companionToolHiveStart => 'ハイブルーム作成';

  @override
  String get companionToolHiveSay => 'ルームに送信';

  @override
  String get companionToolHiveAnswer => '判断を伝達';

  @override
  String get companionToolHiveStop => 'ルームを停止';

  @override
  String get companionToolHiveInvite => 'メンバーを招待';

  @override
  String get companionToolHiveKick => 'メンバーを退出';

  @override
  String get companionToolHiveConfig => 'メンバー設定を変更';

  @override
  String get companionToolHiveTask => 'タスクを管理';

  @override
  String get companionToolHiveDelete => 'ルームを削除';

  @override
  String get companionToolRemember => '記憶に保存';

  @override
  String get companionToolRecall => '記憶を検索';

  @override
  String get companionToolForget => '記憶を削除';

  @override
  String get companionToolReminder => 'リマインダー設定';

  @override
  String get companionToolPhotos => '写真を見る';

  @override
  String get companionToolMapOpen => 'マップを開く';

  @override
  String companionToolHiveLookCounts(int devices, int rooms) {
    return '$devices台 · $roomsルーム';
  }

  @override
  String companionToolHiveLookFullCounts(int devices, int agents, int rooms) {
    return '$devices台 · $agentsエージェント · $roomsルーム';
  }

  @override
  String get companionToolBadgeJoined => '+ 参加';

  @override
  String get companionToolBadgeRemoved => '- 退出';

  @override
  String get companionToolBadgeResetSession => '新規セッション';

  @override
  String get companionToolBadgeTaskCreated => 'タスク追加';

  @override
  String get companionToolBadgeTaskAssigned => 'タスク割当';

  @override
  String get companionToolBadgeWatching => '見守り中';

  @override
  String get companionToolBadgeUnwatched => '見守り解除';

  @override
  String get companionToolBadgeDefault => 'デフォルト';

  @override
  String get companionToolBadgeStopped => '全員を停止しました';

  @override
  String get companionToolBadgeDeleted => 'ルームを削除しました';

  @override
  String get companionToolOpenRoom => 'ルームを開く';

  @override
  String companionToolCatHive(int count) {
    return 'ハイブ管理 $count件';
  }

  @override
  String companionToolCatMemory(int count) {
    return '記憶 $count件';
  }

  @override
  String companionToolCatDevice(int count) {
    return '端末操作 $count件';
  }

  @override
  String companionToolCatHost(int count) {
    return 'ホスト操作 $count件';
  }

  @override
  String companionToolFailedCount(int count) {
    return '$count件失敗';
  }

  @override
  String get companionToolNeedsApproval => '承認が必要';

  @override
  String get companionToolFieldRoom => 'ルーム';

  @override
  String get companionToolFieldMember => 'メンバー';

  @override
  String get companionToolFieldMembers => 'メンバー';

  @override
  String get companionToolFieldDevice => 'デバイス';

  @override
  String get companionToolFieldModel => 'モデル';

  @override
  String get companionToolFieldEffort => '推論レベル';

  @override
  String get companionToolFieldCwd => '作業ディレクトリ';

  @override
  String get companionToolFieldMode => '権限';

  @override
  String get companionToolFieldTask => 'タスク';

  @override
  String get companionToolFieldMessage => '内容';

  @override
  String get companionToolFieldReset => 'セッション';

  @override
  String get companionToolFieldCandidates => '候補メンバー';

  @override
  String get companionHiveModeSplit => '分担';

  @override
  String get companionHiveModeEach => '各自回答';

  @override
  String get companionHiveStateDecide => '判断待ち';

  @override
  String get companionHiveStateApprove => '許可待ち';

  @override
  String get companionHiveStatePaused => '一時停止';

  @override
  String get companionHiveStateDone => '完了';

  @override
  String get companionHiveActionEnter => '開く';

  @override
  String get companionHiveActionStop => '停止';

  @override
  String get companionHiveActionResume => '再開';

  @override
  String get companionHiveResumePrompt => 'さっきの作業を続けてください。';

  @override
  String get companionHiveWatchOn => '見守り中';

  @override
  String get companionHiveWatchOff => '見守る';

  @override
  String get companionHiveActionReport => '進捗を聞く';

  @override
  String companionHiveAskStatusPrompt(String room) {
    return '「$room」の進捗を教えて';
  }

  @override
  String companionHiveMoreRooms(int count) {
    return '+$count件';
  }

  @override
  String get companionHiveHubTitle => 'ハイブ司令室';

  @override
  String get companionHiveAutoApprove => '自動承認モード';

  @override
  String get companionHiveAutoApproveOnHint => 'メンバー・権限の変更や削除を確認なしで行います';

  @override
  String get companionHiveAutoApproveOffHint => '退出・削除・すべて許可の前に確認します';

  @override
  String get companionHiveHubDevices => 'オンライン端末と稼働状況';

  @override
  String get companionHiveHubNewRoom => '新規ルーム';

  @override
  String get companionHiveHubRooms => '稼働中・見守り中のルーム';

  @override
  String get companionHiveHubEmpty => '稼働中のハイブルームはまだありません';

  @override
  String get companionHiveHubEmptySub => 'エージェントを集めるか、やりたいことを彼女に伝えてください';

  @override
  String companionHiveHubDeviceLoad(int agents, int busy) {
    return '$agents体稼働 · $busy体作業中';
  }

  @override
  String companionHiveHubDeviceIdle(int agents) {
    return '$agents体稼働 · 待機中';
  }

  @override
  String get companionHiveHubDeviceOffline => '未接続';

  @override
  String get companionHiveHubOpenMap => 'ハイブマップ全体を開く';

  @override
  String companionHiveBadgeLabel(int rooms) {
    return 'ハイブ、稼働中 $rooms件';
  }

  @override
  String companionHiveBadgeAttention(int count) {
    return 'ハイブ、確認待ち $count件';
  }

  @override
  String get companionProcessShowTitle => '思考とツール処理を表示';

  @override
  String get companionProcessThinkingHeader => '思考過程';

  @override
  String companionProcessThinkingSpan(String span) {
    return '$span 思考';
  }

  @override
  String get companionProcessThinkingActive => '考え中…';

  @override
  String companionProcessToolsHeader(int count) {
    return 'ツール実行 · $count件';
  }

  @override
  String get computerThisComputer => 'このパソコン';

  @override
  String computerErrUnknown(String name) {
    return '$name がこの端末を認識できません。もう一度スキャンしてペアリングしてください';
  }

  @override
  String computerErrVersion(String name) {
    return '$name とバージョンが合いません。両方を更新してください';
  }

  @override
  String computerErrUnreachable(String name) {
    return '$name に接続できません。電源が入っていて同じネットワークにあるか確認してください';
  }

  @override
  String get computerNoDshTitle => 'このパソコンに DSH がありません';

  @override
  String get computerDshIdleTitle => 'DSH は起動していません';

  @override
  String get computerNoChatsYet => 'DSHを起動するとチャットがここに表示されます';

  @override
  String get computerStartDsh => 'DSHを起動';

  @override
  String get computerInstallDsh => 'DSHをインストール';

  @override
  String computerDshFailed(String error) {
    return 'DSHを起動できませんでした：$error';
  }

  @override
  String get computerSectionTitle => 'パソコン';

  @override
  String get computerSectionFooter => 'パソコンの DSH Go のペアリングコードをスキャン。アカウント不要';

  @override
  String get computerPairEntry => 'QRコードでパソコンに接続';

  @override
  String get computerPairSubtitle => 'パソコンの QR コードをスキャン、またはリンクを貼り付け';

  @override
  String get computerPairAddress => 'アドレス';

  @override
  String get computerPairHint => '自分のパソコンだけをペアリングしてください。すべての Agent を使えるようになります';

  @override
  String get computerPairErrNotLink => 'パソコンのペアリングリンクではありません。';

  @override
  String get computerPairErrExpired => 'ペアリングコードは無効です。パソコンで新しく発行してください';

  @override
  String get computerPairErrUnreachable => 'このパソコンに接続できません。電源が入っていて同じネットワークにあるか確認してください';

  @override
  String get computerPairErrRefused => 'パソコンがペアリングを拒否しました。両方を更新してからスキャンし直してください';

  @override
  String computerRemoveTitle(String name) {
    return '$nameを削除しますか？';
  }

  @override
  String get computerRemoveBody => '再接続にはペアリングが必要です。パソコン側の記録はパソコンで削除してください。';

  @override
  String get computerRemove => '削除';

  @override
  String get computerRename => '名前';

  @override
  String get computerScanConnectSubtitle => 'デスクトップ版と DSH Remote の QR コードに対応';

  @override
  String computerErrRelayAuth(String name) {
    return '$name のリレーアクセストークンが無効か未設定です。トークンを確認して再ペアリングしてください。';
  }

  @override
  String computerErrRelayBusy(String name) {
    return '$name のリレーが混雑しています。しばらくしてから再試行してください。';
  }

  @override
  String get computerPairRelay => 'リレー';

  @override
  String get computerPairRelayTokenTitle => 'リレーアクセストークンが必要です';

  @override
  String get computerPairRelayTokenBody => 'このリレーにはアクセストークンが必要です。この端末にのみ保存されます。';

  @override
  String get computerPairRelayTokenHint => 'リレーアクセストークンを入力';

  @override
  String get computerPairRelayTokenSubmit => 'ペアリングを続ける';

  @override
  String get computerPairErrRelayAuthInvalid => 'リレーアクセストークンが無効です。確認して再試行してください。';

  @override
  String get computerPairErrRelayBusy => 'リレーの接続数が上限に達しています。しばらくしてからお試しください。';

  @override
  String get computerPairErrRelayUnreachable => 'このパソコンに接続できません。オンラインでリレーサービスが利用可能か確認してください。';

  @override
  String get computerRelayUrlLabel => 'セルフホストリレーURL（任意）';

  @override
  String get computerRelayUrlHelp => '空欄なら LAN のみ';

  @override
  String get computerRelayTokenLabel => 'リレーアクセストークン（任意）';

  @override
  String get computerScopeLanOnly => 'LAN のみ';

  @override
  String get computerScopeCrossNetwork => '外出先対応';

  @override
  String get computerScopeRelay => 'セルフホストリレー';

  @override
  String get computerPairScope => '接続範囲';

  @override
  String get computerPairLanOnlyHint =>
      'このコードは同じ LAN 内でのみ使えます。外出先から接続するには、パソコンの「デバイス」でセルフホストリレーか DSH Remote を有効にしてください';

  @override
  String get computerPairRelayCrossNetHint => '同じ LAN では直接接続、外出先では暗号化リレー経由';

  @override
  String get computerSectionLanOnlyFooter =>
      '「LAN のみ」のパソコンは同じ Wi-Fi が必要です。外出先で使うには、パソコンの「デバイス」でセルフホストリレーか DSH Remote を有効にしてください';

  @override
  String computerPairedLanOnlyNotice(String name) {
    return '「$name」に接続しました（LAN のみ）';
  }

  @override
  String get desktopChats => 'チャット';

  @override
  String get desktopDevices => 'デバイス';

  @override
  String get desktopAgents => 'エージェント';

  @override
  String get desktopFoldSidebar => 'サイドバーを折りたたむ';

  @override
  String get desktopUnfoldSidebar => 'サイドバーを展開';

  @override
  String get desktopResizeSidebar => 'ドラッグしてサイドバーの幅を調整';

  @override
  String get desktopMinimize => '最小化';

  @override
  String get desktopMaximize => '最大化';

  @override
  String get desktopRestore => '元に戻す';

  @override
  String get desktopClose => '閉じる';

  @override
  String get desktopRecent => '最近';

  @override
  String get desktopThisComputer => 'このPC';

  @override
  String get desktopStarting => '起動中';

  @override
  String get desktopFailed => '未起動';

  @override
  String get desktopFailedText => 'このPCのホストを起動できませんでした';

  @override
  String desktopDevicesOnline(int count) {
    return '$count台のデバイスがオンライン';
  }

  @override
  String get desktopNoDeviceOnline => 'オンラインのデバイスなし';

  @override
  String get desktopShortcuts => 'キーボードショートカット';

  @override
  String get desktopKeySearch => 'チャットを検索';

  @override
  String get desktopKeyNewChat => '新しいチャット';

  @override
  String get desktopKeySections => 'チャット・ハイブ・デバイス・エージェントを切替';

  @override
  String get desktopKeySidebar => 'サイドバーを開閉';

  @override
  String get desktopKeySettings => '設定';

  @override
  String get desktopKeyBack => '戻る';

  @override
  String get desktopKeySend => '送信';

  @override
  String get desktopKeyNewLine => '改行';

  @override
  String get desktopKeyHelp => 'ショートカット';

  @override
  String get desktopRenameComputer => 'このPCの名前を変更';

  @override
  String get desktopComputerName => 'PC名';

  @override
  String get desktopPairTitle => 'スマホを接続';

  @override
  String get desktopPairHint => 'スマホ版DSH GoでQRコードをスキャン';

  @override
  String desktopPairExpires(String time) {
    return 'あと $time で期限切れ';
  }

  @override
  String get desktopPairExpired => '期限切れ';

  @override
  String get desktopPairRenew => '再発行';

  @override
  String get desktopPairCopy => 'リンクをコピー';

  @override
  String get desktopPaired => '接続済み';

  @override
  String get desktopPairAnother => 'もう1台接続';

  @override
  String get desktopDevicesKnown => '接続済みデバイス';

  @override
  String get desktopDevicesKnownHint => 'これらのデバイスからこのPCのエージェントにアクセスできます';

  @override
  String get desktopDevicesNone => 'デバイスはまだありません';

  @override
  String get desktopDevicesNoneHint => '左のQRコードをスキャンするとスマホが接続されます';

  @override
  String get desktopOnline => 'オンライン';

  @override
  String get desktopAway => 'オフライン';

  @override
  String desktopAwaySince(String ago) {
    return 'オフライン · $ago';
  }

  @override
  String get desktopPathLan => 'LAN';

  @override
  String get desktopPathP2p => '直接接続';

  @override
  String get desktopPathRelay => 'リレー';

  @override
  String get desktopRemove => '削除';

  @override
  String desktopRemoveAsk(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get desktopRemoveText => 'すぐに切断されます。再接続するにはもう一度スキャンが必要です';

  @override
  String get desktopJoin => '別のPCに参加';

  @override
  String get desktopJoinHint => 'そのPCのペアリングリンクを貼り付け';

  @override
  String get desktopJoinAction => '参加';

  @override
  String get desktopJoinFailed => '参加できませんでした。リンクの期限が切れている可能性があります';

  @override
  String get desktopHiveRooms => 'ルーム';

  @override
  String get desktopHiveActivity => 'アクティビティ';

  @override
  String get desktopDshNotFound => 'dsh コマンドが見つかりません。インストールと PATH を確認して再試行してください';

  @override
  String get desktopDshStartCancelled => 'DSH の起動がキャンセルされました。もう一度起動できます。';

  @override
  String get desktopDshNotResponding => 'DSH が応答しません。後で再試行するかログを確認してください';

  @override
  String get desktopDshNpmMissing => 'npm が見つかりません。Node.js をインストールし、DSH Go を再起動して再試行してください';

  @override
  String get desktopDshRunning => '稼働中';

  @override
  String get desktopDshFound => '検出済み';

  @override
  String get desktopNeedsPart => 'コンポーネントが1つ不足しています';

  @override
  String get desktopWelcome => 'DSH Goへようこそ';

  @override
  String get desktopWelcomeText => 'まずこのPCの環境を確認し、次にスマホを接続します';

  @override
  String get desktopStepComputer => 'このPC';

  @override
  String get desktopStepPhone => 'スマホ';

  @override
  String get desktopStepStart => '開始';

  @override
  String get desktopScanTitle => 'このPCのエージェント';

  @override
  String get desktopScanText => '見つかったエージェントはこのPCでもスマホと連携してもすぐ使えます';

  @override
  String get desktopScanLooking => '確認中…';

  @override
  String get desktopCanInstall => 'インストール可能';

  @override
  String get desktopSignIn => 'ログイン';

  @override
  String get desktopNext => '次へ';

  @override
  String get desktopSkip => 'スキップ';

  @override
  String get desktopStart => '開始';

  @override
  String get desktopPhoneTitle => 'スマホを接続';

  @override
  String get desktopReadyTitle => '準備完了';

  @override
  String get desktopReadyText => 'あとから「デバイス」でスマホを接続できます';

  @override
  String desktopReadyAgents(int count) {
    return '$count体のエージェントが利用可能';
  }

  @override
  String desktopReadyPhone(String name) {
    return '$name を接続済み';
  }

  @override
  String get desktopTipSteer => '生成中に送信ボタンを右クリックすると、割り込み指示・キュー追加・中断ができます';

  @override
  String get desktopTipReplyMenu => 'AIの返信を右クリックすると、コピー・引用・再生成ができます';

  @override
  String get desktopTipEditResend => '自分のメッセージを右クリックすると、編集して再送できます（元の会話は残ります）';

  @override
  String get desktopTipDrawerMenu => 'サイドバーのチャットを右クリックすると、ピン留め・名前変更・アーカイブができます';

  @override
  String get desktopTipCopyPath => '変更カード内のファイルを右クリックすると、パスをコピーできます';

  @override
  String desktopTipShortcuts(String keys) {
    return 'Enterで送信、Shift+Enterで改行、$keys でショートカット一覧を表示します';
  }

  @override
  String desktopTipSearch(String keys) {
    return '$keys でチャットを検索し、矢印キーとEnterですぐ開けます';
  }

  @override
  String get desktopAgentRunningHintBusy => '生成中 · 送信を右クリックで中断可';

  @override
  String get desktopActivityTipSpeed => 'ピルを右クリックでリアルタイム生成速度を表示';

  @override
  String get desktopActivityTipSendModes => '送信ボタンを右クリックでキュー追加／中断';

  @override
  String get desktopActivityTipFork => '返信を右クリックでフォーク／再生成';

  @override
  String get desktopActivityTipEditResend => '送信済みメッセージを右クリックで編集再送';

  @override
  String desktopActivityTipSearch(String keys) {
    return '$keys でチャット履歴を素早く検索';
  }

  @override
  String desktopActivityTipShortcuts(String keys) {
    return '$keys ですべてのショートカットを表示';
  }

  @override
  String get desktopFirewallMissingTitle => 'ローカルネットワーク接続を許可';

  @override
  String get desktopFirewallMissingBody => '同じ Wi-Fi のスマホがこのパソコンを見つけるには、Windows で一度許可が必要です。';

  @override
  String get desktopFirewallMissingAction => 'ファイアウォールで許可';

  @override
  String get desktopFirewallBlockedTitle => 'Windowsファイアウォールが接続をブロックしています';

  @override
  String get desktopFirewallBlockedBody => 'スマホからこのパソコンが見つかりません。確認すると、ブロック規則をプライベートネットワークの許可規則に置き換えます。';

  @override
  String get desktopFirewallBlockedAction => 'ファイアウォールルールを修復';

  @override
  String get desktopFirewallAllowing => '確認を待機中…';

  @override
  String get desktopFirewallCancelled => '許可されていないため、スマホはまだ接続できません';

  @override
  String get desktopFirewallFailed => 'ファイアウォールルールを追加できませんでした。しばらくしてから再試行してください。';

  @override
  String get desktopCloseToTray => 'ウィンドウを閉じる時にトレイへ格納';

  @override
  String get desktopCloseToTrayHint => 'トレイで実行を続けます。オフなら終了します';

  @override
  String get desktopFeelSoundsHint => '送信、完了、確認待ち、エラー時に鳴ります';

  @override
  String get desktopEnterSends => 'Enterキーで送信';

  @override
  String get desktopEnterSendsHint => 'Shift+Enter で改行。オフなら Ctrl/⌘+Enter で送信';

  @override
  String get desktopSoundsSection => 'サウンド';

  @override
  String get desktopKeyPasteAttachment => '画像やファイルを貼り付け';

  @override
  String get desktopDropTitle => 'ドロップして添付';

  @override
  String desktopDropTitleCount(int count) {
    return 'ドロップして $count 件を添付';
  }

  @override
  String get desktopDropHint => '画像とファイルに対応';

  @override
  String get desktopDropImagesOnlyHint => 'ここでは画像のみ対応';

  @override
  String get desktopFoldersNotSupported => 'フォルダは直接添付できません';

  @override
  String get desktopStepPrefs => '設定';

  @override
  String get desktopBack => '戻る';

  @override
  String get desktopAutoStart => 'ログイン時に自動起動';

  @override
  String get desktopAutoStartHint => 'サインイン後にトレイで起動';

  @override
  String get desktopReopenWizard => 'セットアップウィザードをもう一度開く';

  @override
  String get desktopReopenWizardHint => 'Agent、設定、スマホのペアリングを確認';

  @override
  String get desktopPrefsTitle => '好みに合わせる';

  @override
  String get desktopPrefsText => '後から設定でいつでも変更できます';

  @override
  String get desktopPrefsAutoUpdate => 'アップデートを自動確認';

  @override
  String get desktopPrefsAutoUpdateHint => '1 日 1 回確認';

  @override
  String desktopScanSummaryReady(int count) {
    return '$count 件利用可能';
  }

  @override
  String desktopScanSummaryInstallable(int count) {
    return '$count 件インストール可能';
  }

  @override
  String desktopScanSummarySignIn(int count) {
    return '$count 件サインイン待ち';
  }

  @override
  String get desktopPhoneStepsTitle => '3ステップでペアリング';

  @override
  String get desktopPhoneStep1 => 'スマホ版 DSH Go を開き「デバイス」へ進みます';

  @override
  String get desktopPhoneStep2 => 'スキャンをタップして左の QR コードを読み取ります';

  @override
  String get desktopPhoneStep3 => '同じ LAN ならスキャンするだけで接続';

  @override
  String get desktopFirewallAllowed => 'LAN 着信ルールを許可しました';

  @override
  String get desktopReadyCardAgents => 'ローカル Agent';

  @override
  String get desktopReadyCardAgentsNone => 'Agent 画面からいつでも追加可能';

  @override
  String get desktopReadyCardDesktop => 'デスクトップ設定';

  @override
  String get desktopReadyCardPhone => 'スマホ連携';

  @override
  String get desktopReadyCardPhoneLater => 'デバイス画面から後でスキャン可能';

  @override
  String desktopUpdateAvailablePill(String version) {
    return '新版 $version が利用可能';
  }

  @override
  String desktopUpdateReadyPill(String version) {
    return '新版 $version の準備完了';
  }

  @override
  String get desktopCrossNetworkSection => 'ネットワーク越しの接続';

  @override
  String get desktopRelayTitle => 'セルフホストリレー';

  @override
  String get desktopRelayNoLoginBadge => 'ログイン不要';

  @override
  String get desktopRelayHint => '自分のリレーのアドレスを入力すれば外出先でも接続';

  @override
  String get desktopRelayDeployNote => 'Docker または Cloudflare Worker でデプロイできます';

  @override
  String get desktopRelayStatusOff => 'オフ';

  @override
  String get desktopRelayStatusStandby => '待機中';

  @override
  String get desktopRelayStatusConnecting => '接続中…';

  @override
  String get desktopRelayStatusConnected => '接続済み';

  @override
  String get desktopRelayStatusError => 'エラー';

  @override
  String get desktopRelayConfigure => '設定';

  @override
  String get desktopRelayUrlLabel => 'リレーURL';

  @override
  String get desktopRelayUrlHint => 'https://relay.example.com';

  @override
  String get desktopRelayInvalidUrl => 'https:// のアドレスを入力してください。ローカルと LAN は http:// も可';

  @override
  String get desktopRelayTokenLabel => 'アクセストークン（任意）';

  @override
  String get desktopRelayTokenHint => 'リレーに設定されている場合のみ';

  @override
  String get desktopRelayTokenKeepHint => '設定済み（空欄で変更なし）';

  @override
  String get desktopRelayTokenConfigured => 'トークン設定済み';

  @override
  String get desktopRelayTokenClear => 'トークンを消去';

  @override
  String get desktopRelayTokenWillClear => '保存時にトークンが消去されます';

  @override
  String get desktopRelaySaveFailed => 'リレー設定を保存できませんでした。もう一度お試しください。';

  @override
  String get desktopJoinRelayTokenBody => 'このリレーにはアクセストークンが必要です';

  @override
  String get desktopJoinRelayAuthFailed => 'リレーアクセストークンが無効なため参加できませんでした';

  @override
  String get desktopRemoteAccountTitle => 'DSH Remote';

  @override
  String get desktopRemoteOptionalBadge => '任意';

  @override
  String get desktopRemoteAccountHint => '同じアカウントのPC同士で操作でき、スマホからもつながります';

  @override
  String get desktopRemoteHostOnline => 'ホストオンライン';

  @override
  String get desktopRemoteHostOnlyBadge => 'スマホ接続のみ';

  @override
  String get desktopRemoteHostOnlyHint => 'このPCはスマホのコードでログインしたため、スマホからの接続専用です。ログアウトしてアカウントでログインすると、他のPCを操作できます';

  @override
  String get desktopRemoteServerLabel => 'サーバーURL';

  @override
  String get desktopRemoteServerApply => '適用';

  @override
  String get desktopRemoteInvalidServer => 'https:// のアドレスを入力してください。ローカルと LAN は http:// も可';

  @override
  String get desktopRemoteOAuthWaiting => 'ブラウザでログインを完了してください…';

  @override
  String get desktopRemotePairStart => 'スマホQRでペアリング';

  @override
  String get desktopRemotePairQrHint => 'スマホでスキャンし、表示された 8 桁のコードを入力';

  @override
  String desktopRemotePairClaimedBy(String name) {
    return '「$name」がスキャンしました';
  }

  @override
  String get desktopRemotePairCodeHint => '8桁の確認コードを入力';

  @override
  String get desktopRemotePairConfirm => 'バインドを確認';

  @override
  String get desktopRemotePasswordLogin => 'メールとパスワード';

  @override
  String get desktopRemote2faHint => '2段階認証コードを入力してください';

  @override
  String get desktopRemote2faSubmit => '確認してログイン';

  @override
  String get desktopRemoteSiblingHosts => '同じアカウントの他のPC';

  @override
  String get desktopRemoteNoSiblingHosts => '他のPCはまだありません。別のPCで同じアカウントにログインすると、ここに表示されます';

  @override
  String get desktopRemoteJoinHive => 'ハイブに参加';

  @override
  String get desktopRemoteInHive => 'ハイブ参加中';

  @override
  String get desktopRemoteActionFailed => '操作を完了できませんでした。もう一度お試しください。';

  @override
  String get desktopRemoteCollapse => '閉じる';

  @override
  String get desktopSshTitle => 'SSH ホスト';

  @override
  String get desktopSshHint => '自分のサーバーに直接接続。DSH がなくても使えます';

  @override
  String get desktopSshLeaveHive => 'ハイブから外す';

  @override
  String get desktopSshHiveEnabled => 'ハイブ有効';

  @override
  String get desktopSshHiveUnverified => 'フィンガープリント未確認';

  @override
  String get desktopPairScopeLanOnly => 'LAN のみ。右のリレーを有効にすると外からも接続できます';

  @override
  String get desktopPairScopeRelay => 'セルフホストリレー付き。ネットワーク越しに接続可能';

  @override
  String get desktopPairScopeLanWithRemote => 'コードは LAN 内のみ。外からは DSH Remote 経由';

  @override
  String get desktopNextIntro => 'DSH NEXT の設定でブラウザアクセスを有効にし、ローカルのログインリンクをコピーして貼り付けます';

  @override
  String get desktopControl => '操作する';

  @override
  String get desktopControlling => '操作中';

  @override
  String get desktopBackToThisComputer => 'このPCに戻る';

  @override
  String get desktopSwitchComputer => 'PCを切り替える';

  @override
  String get desktopManageDevices => 'デバイスを管理';

  @override
  String get desktopPairedComputers => 'ペアリング済みのPC';

  @override
  String get desktopControlSignedOut => '「デバイス」で DSH Remote にログインすると、同じアカウントの他のPCを操作できます';

  @override
  String get desktopControlPreparing => '他のPCを操作する準備をしています';

  @override
  String get desktopControlOutdated => 'このPCのホストが古く、他のPCを操作できません。DSH Go を更新して開き直してください';

  @override
  String get desktopControlUnlisted => 'アカウントのPCを読み込めませんでした';

  @override
  String desktopSwitcherRemote(String name, String status) {
    return 'リモートPC $name を操作中、$status。PCを切り替える';
  }

  @override
  String desktopSwitcherHere(String name, String status) {
    return 'このPC $name を使用中、$status。PCを切り替える';
  }

  @override
  String get macAutoStartHint => 'ログイン時にバックグラウンドで起動';

  @override
  String get macCloseToMenuBar => 'ウインドウを閉じても実行を続ける';

  @override
  String get macCloseToMenuBarHint => 'ウインドウを閉じてもメニューバーに残ります。オフなら終了';

  @override
  String get macMenuAbout => 'DSH Goについて';

  @override
  String get macMenuBringAllToFront => 'すべてを手前に移動';

  @override
  String get macMenuCloseWindow => 'ウインドウを閉じる';

  @override
  String get macMenuCopy => 'コピー';

  @override
  String get macMenuCut => 'カット';

  @override
  String get macMenuEdit => '編集';

  @override
  String get macMenuFile => 'ファイル';

  @override
  String get macMenuFullScreen => 'フルスクリーンにする';

  @override
  String get macMenuHelp => 'ヘルプ';

  @override
  String get macMenuHide => 'DSH Goを非表示';

  @override
  String get macMenuHideOthers => 'ほかを非表示';

  @override
  String get macMenuMinimize => 'しまう';

  @override
  String get macMenuPaste => 'ペースト';

  @override
  String get macMenuQuit => 'DSH Goを終了';

  @override
  String get macMenuRedo => 'やり直す';

  @override
  String get macMenuSelectAll => 'すべてを選択';

  @override
  String get macMenuServices => 'サービス';

  @override
  String get macMenuSettings => '設定…';

  @override
  String get macMenuShowAll => 'すべてを表示';

  @override
  String get macMenuUndo => '取り消す';

  @override
  String get macMenuView => '表示';

  @override
  String get macMenuWindow => 'ウインドウ';

  @override
  String get macMenuZoom => '拡大/縮小';

  @override
  String get desktopWindowTrayHardwareRender => 'ハードウェア描画に戻して再起動';

  @override
  String get desktopWindowTrayOpen => '開く';

  @override
  String get desktopWindowTrayPair => 'スマホをペアリング';

  @override
  String get desktopWindowTrayQuit => '終了';

  @override
  String get desktopWindowTraySoftwareRender => 'ソフトウェア描画で再起動';

  @override
  String get desktopWindowTrayTip => 'DSH Go';

  @override
  String get desktopWindowTrayCheckUpdate => 'アップデートを確認';

  @override
  String get diagnosticsMemoryTitle => 'アプリのメモリ';

  @override
  String get diagnosticsMemoryJava => 'Java ヒープ';

  @override
  String get diagnosticsMemoryNative => 'ネイティブヒープ';

  @override
  String get diagnosticsMemoryGraphics => 'グラフィックス';

  @override
  String get diagnosticsMemoryCode => 'コードとリソース';

  @override
  String get automaticDiagnosticsRecover => 'ローカル記録を復元';

  @override
  String get automaticDiagnosticsRecoverHint => '既存のレポートを残し、過去の障害は省略';

  @override
  String get automaticDiagnosticsTitle => '自動障害分析';

  @override
  String get automaticDiagnosticsHint => '障害を現在のモデルに送信（料金が発生する場合あり）';

  @override
  String get automaticDiagnosticsConsentTitle => '自動障害分析を有効にしますか？';

  @override
  String get automaticDiagnosticsConsent =>
      '障害が起きると、匿名化したバージョン、端末、実行状態、エラーの原因を現在のモデルに送って分析します。料金が発生する場合があります。チャット、録音、認証情報、生ログは含みません。\n\n送信した内容は取り消せません。';

  @override
  String get automaticDiagnosticsEnable => 'オンにする';

  @override
  String get automaticDiagnosticsWaiting => 'ローカルエンジンを待機中';

  @override
  String get automaticDiagnosticsReady => '障害を待機中';

  @override
  String get automaticDiagnosticsCollecting => '情報を整理中';

  @override
  String get automaticDiagnosticsAnalyzing => '分析中（最大 2 分）';

  @override
  String get automaticDiagnosticsComplete => '分析完了';

  @override
  String get automaticDiagnosticsCancelled => '分析を中断しました';

  @override
  String get automaticDiagnosticsFailed => '今回は分析できませんでした';

  @override
  String get automaticDiagnosticsStoreFailed => '記録を保存できず、自動分析を停止しました';

  @override
  String get automaticDiagnosticsCancelFailed => '停止できませんでした。レポートから停止してください';

  @override
  String get automaticDiagnosticsViewReport => '最新のレポートを見る';

  @override
  String get automaticDiagnosticsReportTitle => '自動障害分析レポート';

  @override
  String get systemImeTitle => 'キーボード診断';

  @override
  String get systemImeOhosTitle => 'キーボード診断';

  @override
  String get systemImeOhosCollect => 'キーボードの記録を読み取る';

  @override
  String get systemImeOhosPrivacy => '先に問題を再現。直近 2 分間、入力内容は含みません';

  @override
  String get systemImeOhosUnavailable => 'チャットに戻って再試行';

  @override
  String get systemImeCollect => 'キーボードのログを読み取る';

  @override
  String get systemImePrivacy => '先に問題を再現。直近 2 分間、入力内容は含みません';

  @override
  String get systemImeNotCollected => '未取得';

  @override
  String get systemImeCollecting => '読み取り中…';

  @override
  String get systemImeRetained => '取得済み';

  @override
  String get systemImeNoEvents => '記録なし（非対応のシステムもあります）';

  @override
  String get systemImeUnavailable => '使える特権チャネルがありません';

  @override
  String get systemImeUnsupported => 'この端末は非対応です';

  @override
  String get systemImeDenied => '許可されませんでした';

  @override
  String get systemImeCancelled => 'キャンセルしました';

  @override
  String get systemImeBusy => '使用中です。後で再試行';

  @override
  String get systemImeTimeout => 'タイムアウト。再試行してください';

  @override
  String get systemImeLimitExceeded => 'ログが多すぎて保存しませんでした';

  @override
  String get systemImeFailed => '読み取れませんでした。再試行してください';

  @override
  String get systemImeEventCount => '記録数';

  @override
  String get systemImeCapturedAt => '取得時刻';

  @override
  String get systemImePermissions => 'スマホ操作の権限を設定';

  @override
  String get systemImeClear => '記録を消去';

  @override
  String get systemImeMemory => '再起動で消去されます。診断の書き出しか AI への共有時だけ添付します。';

  @override
  String get diagnosticsStorageTitle => 'アプリのストレージ';

  @override
  String get diagnosticsStorageApp => 'アプリのサイズ';

  @override
  String get diagnosticsStorageData => 'アプリのデータ';

  @override
  String get diagnosticsStorageCache => 'うちキャッシュ';

  @override
  String get diagnosticsStorageOpenDeleted => '削除後も使用中';

  @override
  String get diagnosticsStorageOpenDeletedHint => '削除済みファイルは、使用中のプロセスが終了すると解放されます。';

  @override
  String get diagnosticsStorageHint => 'アプリデータを消去すると端末内のチャットと設定が消えます。先にバックアップしてください。';

  @override
  String get diagnosticsIssueDraft => 'GitHub の Issue を下書き';

  @override
  String get diagnosticsIssueDraftHint => '端末で編集、自動送信なし';

  @override
  String get diagnosticsIssueDraftTemplate => '# タイトル\n\n## 問題または機能の要望\n\n## 再現手順または利用場面\n\n## 期待する結果\n\n## 環境';

  @override
  String get diagnosticsIssueCopyAndOpen => 'コピーして GitHub を開く';

  @override
  String get diagnosticsEngineRss => 'ローカルエンジン';

  @override
  String get diagnosticsHelpersRss => 'その他のランタイムプロセス';

  @override
  String get diagnosticsReleaseEngine => 'ローカルエンジンを停止してメモリを解放';

  @override
  String get engineNewChatDefaultsLast => '新しいチャットのデフォルト（前回の選択）';

  @override
  String get engineNewChatDefaultsFixed => '新しいチャットのデフォルト（固定）';

  @override
  String get engineNewChatUseLast => '前回を引き継ぐ';

  @override
  String get engineNewChatUseFixed => '固定デフォルト';

  @override
  String get engineNewChatDefaultsHint => '新しいチャットのモデルと思考の深さにのみ適用。権限は別設定です';

  @override
  String get engineNewChatDefaultsLegacy => 'このエンジンは前回の選択を引き継ぎます。固定の初期値は設定できません。';

  @override
  String get engineNewChatDefaultsUnsupported => 'このホストには編集可能なデフォルトモデル設定がありません';

  @override
  String get engineNewChatDefaultsSelectionUnavailable => 'このモデルまたは思考の深さは利用できなくなりました。選び直してください。';

  @override
  String get engineNewChatDefaultsInheritedEffort => 'ホストの設定で思考の深さが固定されていますが、このモデルは対応していません。先にホストの設定を変更してください。';

  @override
  String get engineNewChatDefaultsSaving => 'デフォルト設定を保存して確認中…';

  @override
  String get engineNewChatDefaultsUnconfirmed => '初期値が別の場所で変更された可能性があります。更新して確認してください。';

  @override
  String get engineModelDefaultSaveFailed => 'このチャットは切り替えましたが、新しいチャットの初期値は保存できませんでした。「設定 › モデル」でお試しください。';

  @override
  String get engineAccountSignedIn => 'DeepSeekアカウントにログイン済み';

  @override
  String get engineAccountSignOutTitle => 'DeepSeekアカウントからログアウトしますか？';

  @override
  String get engineAccountSignOutBusy => 'アカウントのモデルを使うタスクはすぐに中断されます。チャットとファイルは残ります。';

  @override
  String get engineAccountSignOutBody => 'アカウントのモデルは使えなくなります。チャット、ファイル、API キーは残ります。';

  @override
  String get engineAccountSignOutUnknown => 'アカウントのモデルを使うタスクがあれば、すぐに中断されます。';

  @override
  String get engineAccountSignOutFailed => 'ログアウトできませんでした。しばらくしてから再試行してください';

  @override
  String get engineAccountTitle => 'アカウント';

  @override
  String get engineAccountRefresh => '更新';

  @override
  String get engineAccountDeepSeek => 'DeepSeekアカウント';

  @override
  String get engineAccountProfileUnavailable => 'アカウント情報を読み込めませんでした';

  @override
  String get engineAccountBalance => '残高';

  @override
  String get engineAccountBalanceHint => 'アカウントモデルの料金は残高から差し引かれます';

  @override
  String get engineAccountBalanceEngineOff => 'エンジンが停止中です。起動すると残高が表示されます';

  @override
  String get engineAccountTopUp => 'チャージ';

  @override
  String get engineAccountUsageDetails => '利用明細';

  @override
  String get engineAccountToppedUpBalance => 'チャージ残高';

  @override
  String get engineAccountGrantedBalance => '付与残高';

  @override
  String get engineAccountBalanceUnavailable => '現在残高を読み込めません';

  @override
  String get engineAccountNoKeyNeeded => 'ログイン時はAPIキー不要';

  @override
  String get engineAccountUnsupported => '現在のエンジンはアカウントログインに対応していません';

  @override
  String get engineAccountSignInDeepSeek => 'DeepSeekアカウントでログイン';

  @override
  String get engineAccountAutoStart => 'エンジン停止中です。ログイン時に自動で起動します';

  @override
  String get engineAccountReplaceKey => 'キーを変更';

  @override
  String get engineAccountClearKeyTitle => 'APIキーを消去しますか？';

  @override
  String get engineAccountClearKeyBody => 'アプリと、実行中のローカルエンジンからキーを削除します。';

  @override
  String get engineAccountBrowserFailed => 'ブラウザを開けませんでした';

  @override
  String get engineAccountSignInSuccess => 'ログインしました';

  @override
  String get engineAccountAlmostReady => 'まもなく完了します';

  @override
  String get engineAccountStartingEngine => 'エンジンを起動中';

  @override
  String get engineAccountOpenSignInNext => '次にログインページを開きます';

  @override
  String get engineAccountPreparingSignIn => 'ログインを準備中';

  @override
  String get engineAccountOpenDeepSeekNext => 'DeepSeekログインページを開きます';

  @override
  String get engineAccountFinishInBrowser => 'ブラウザでログインを完了してください';

  @override
  String get engineAccountReturnToDsh => 'ログイン完了後にDSH Goへ戻ってください';

  @override
  String get engineAccountFinishingSignIn => 'ログインを完了しています';

  @override
  String get engineAccountSavingSignIn => 'ログイン情報を保存中';

  @override
  String get engineAccountAwaitingResult => 'ログイン結果を待機中';

  @override
  String get engineAccountCopySignInLink => 'ログインリンクをコピー';

  @override
  String get engineAccountReopenSignIn => 'ログインページを開き直す';

  @override
  String get engineAccountCancelSignIn => 'ログインをキャンセル';

  @override
  String get engineAccountSignInLinkCopied => 'ログインリンクをコピーしました';

  @override
  String get engineAccountSigningIn => 'ログイン中';

  @override
  String get engineAccountSignedOut => '未ログイン';

  @override
  String get engineAccountUsageFact => '利用料はアカウント残高から引き落とされます';

  @override
  String get engineAccountBrowserFact => 'ブラウザでログインするため、パスワードはDSHを経由しません';

  @override
  String get engineAccountCredentialsFact => 'ログイン認証情報はこの端末内にのみ保存されます';

  @override
  String get engineSubagentTitle => 'サブエージェント';

  @override
  String get engineAgentLoopTitle => 'エージェントループ';

  @override
  String get engineShellTitle => 'コマンド実行';

  @override
  String get engineSearchTitle => 'ウェブ検索';

  @override
  String get engineSearchNewApiBadge => '新API';

  @override
  String get engineGeneralTitle => '一般設定';

  @override
  String get engineSettingsTitle => 'エンジンパラメータ';

  @override
  String get engineSettingsReadFailed => '設定を読み込めませんでした';

  @override
  String get engineSettingsRun => '実行';

  @override
  String get engineSettingsPlugins => 'プラグイン';

  @override
  String get engineSettingsPluginInventory => 'プラグイン一覧';

  @override
  String get engineSettingsPluginStopped => 'プラグインが稼働していません';

  @override
  String get engineSettingsEnablePlugin => '有効化してから設定してください';

  @override
  String get engineSettingsNoEditableFields => 'ここで変更できる設定はありません';

  @override
  String get engineFieldRestoreDefault => 'デフォルトに戻す';

  @override
  String get engineFieldDecrease => '減らす';

  @override
  String get engineFieldIncrease => '増やす';

  @override
  String get engineFieldRemove => '削除';

  @override
  String get engineFieldShow => '表示';

  @override
  String get engineFieldFromEnvironment => '起動環境から提供';

  @override
  String get engineFieldItem => '項目';

  @override
  String get engineFieldAlreadyAdded => 'すでに追加済みです';

  @override
  String get engineFieldEnterName => '名前を入力';

  @override
  String get engineFieldEnterNumber => '数値を入力';

  @override
  String get engineFieldValue => '値';

  @override
  String get engineFieldNew => '新規';

  @override
  String get engineFieldRequired => '必須';

  @override
  String get engineGeneralMissing => 'このホストには一般設定がありません';

  @override
  String get engineSettingsVersionRequired => 'DSH 0.2.1以降が必要です';

  @override
  String get engineGeneralWebDisplay => 'Web版表示';

  @override
  String get engineGeneralWebSending => 'Web版送信';

  @override
  String get engineGeneralWebOnlyHint => '現在のホストのWeb版にのみ影響し、ネイティブチャットには影響しません';

  @override
  String get engineGeneralData => 'データ';

  @override
  String get engineSubagentModelsTitle => 'サブエージェントモデル';

  @override
  String get engineChatLogTitle => 'チャットログ';

  @override
  String get engineThinkingTranslationTitle => '思考プロセスの翻訳';

  @override
  String get enginePluginIndexesTitle => 'プラグインマーケット索引';

  @override
  String get enginePermissionTitle => '権限';

  @override
  String get engineAgentPresetsTitle => 'エージェントプリセット';

  @override
  String get engineDefaultModelTitle => 'デフォルトモデル';

  @override
  String get engineWebAppearanceTitle => 'Web版外観';

  @override
  String get engineLanguageTitle => '言語';

  @override
  String get engineFieldCommandTimeout => 'コマンドタイムアウト';

  @override
  String get engineFieldMaxOutput => '出力上限';

  @override
  String get engineFieldMaxTimeout => '最大要求タイムアウト';

  @override
  String get engineFieldMaxSpill => '退避ファイル上限';

  @override
  String get engineFieldGracePeriod => '終了猶予時間';

  @override
  String get engineFieldDefaultCwd => 'デフォルト作業ディレクトリ';

  @override
  String get engineFieldFollowChat => 'チャットに従う';

  @override
  String get engineSubagentMaxDepth => '最大再帰深度';

  @override
  String get engineFieldLayersUnit => '層';

  @override
  String get engineSubagentMaxActive => '同時実行上限';

  @override
  String get engineFieldCountUnit => '個';

  @override
  String get engineSubagentAllowModelChoice => 'AIによるサブエージェントモデル選択を許可';

  @override
  String get engineSubagentAllowedModels => '使用可能なモデル';

  @override
  String get engineAgentMaxParallelCalls => '1ステップあたりの並列ツール呼び出し上限';

  @override
  String get engineFieldSearchProvider => '検索サービス';

  @override
  String get engineFieldFetchProvider => 'ウェブ取得サービス';

  @override
  String get engineFieldBaseUrl => 'サービスURL';

  @override
  String get engineSearchMaxUses => '1リクエストあたりの最大検索回数';

  @override
  String get engineFieldTimesUnit => '回';

  @override
  String get engineSearchHelperModel => '補助モデル';

  @override
  String get engineFieldApiVersion => 'APIバージョン';

  @override
  String get engineFieldMaxTokens => '最大出力長';

  @override
  String get engineSearchResultsPerSearch => '1回あたりの検索結果数';

  @override
  String get engineFieldResultsUnit => '件';

  @override
  String get engineSearchSendOriginalQuestion => '検索時にユーザーの元の質問を含める';

  @override
  String get engineChatLogUpload => 'DeepSeekにチャットログを送信';

  @override
  String get engineTranslationProvider => '翻訳サービス';

  @override
  String get engineTranslationAccountPaid => 'DeepSeekアカウント（有料）';

  @override
  String get engineTranslationApiPaid => 'DeepSeek API（有料）';

  @override
  String get engineTranslationTargetLanguage => '翻訳先言語';

  @override
  String get engineTranslationFollowLanguage => 'UI言語に従う';

  @override
  String get engineTranslationLanguageHint => 'auto または zh、en、ja などの言語コードを入力';

  @override
  String get enginePluginIndexSources => '索引ソース';

  @override
  String get enginePluginIndexUrl => '索引URL';

  @override
  String get engineFieldHttpUrlHint => 'http:// または https:// で始まるURL';

  @override
  String get enginePermissionNewChat => '新しいチャットのデフォルト権限';

  @override
  String get engineAgentDefaultPreset => 'デフォルトのエージェントプリセット';

  @override
  String get engineProviderTitle => 'プロバイダ';

  @override
  String get engineModelTitle => 'モデル';

  @override
  String get engineFieldReasoningEffort => '思考の深さ';

  @override
  String get engineGeneralShowCodingView => 'コード作業ビューを表示';

  @override
  String get engineGeneralWorkDetails => '作業手順の表示';

  @override
  String get engineFieldCompact => '簡潔';

  @override
  String get engineFieldStandard => '標準';

  @override
  String get engineFieldDetailed => '詳細';

  @override
  String get engineFieldVerbose => 'すべて展開';

  @override
  String get engineGeneralCollapseTiming => '作業手順を折りたたむタイミング';

  @override
  String get engineGeneralOnCompletion => '回答完了後';

  @override
  String get engineGeneralOnNewMessage => '新しいメッセージ時';

  @override
  String get engineGeneralPerformanceUsage => 'パフォーマンスと使用量';

  @override
  String get engineGeneralLinkOpening => 'リンクの開き方';

  @override
  String get engineGeneralAppSidebar => 'アプリ内サイドバー';

  @override
  String get engineGeneralDefaultBrowser => '既定のブラウザ';

  @override
  String get engineGeneralBusySend => 'AI作業中の送信動作';

  @override
  String get engineGeneralBusySendHint => 'エージェントチャットにも適用されます';

  @override
  String get engineGeneralQueueSend => 'キューに追加';

  @override
  String get engineGeneralSteerSend => '割り込み指示';

  @override
  String get engineFieldTheme => 'テーマ';

  @override
  String get engineFieldFontSize => '文字サイズ';

  @override
  String get engineFieldCodeFontSize => 'コード文字サイズ';

  @override
  String get engineFieldTerminalFontSize => 'ターミナル文字サイズ';

  @override
  String get engineFieldTextFont => '本文フォント';

  @override
  String get engineFieldCodeFont => 'コードフォント';

  @override
  String get engineFieldTerminalFont => 'ターミナルフォント';

  @override
  String get engineFieldInterfaceLanguage => 'インターフェース言語';

  @override
  String get engineFieldSecondsUnit => '秒';

  @override
  String get engineFieldBytesUnit => 'バイト';

  @override
  String get engineFieldGreaterThanZero => '0より大きい値';

  @override
  String get engineFieldEnterNumeric => '数値を入力してください';

  @override
  String get engineFieldEnterInteger => '整数を入力してください';

  @override
  String get engineFieldInvalidFormat => '形式が正しくありません';

  @override
  String get engineFieldAddress => 'アドレス';

  @override
  String get engineFieldToken => 'トークン';

  @override
  String get engineFieldService => 'サービス';

  @override
  String get engineFieldTimeout => 'タイムアウト';

  @override
  String get engineFieldQuantity => '数量';

  @override
  String get engineFieldMaxUses => '最大回数';

  @override
  String get engineFieldMaxRetries => '最大再試行回数';

  @override
  String get engineFieldConcurrency => '同時実行数';

  @override
  String get engineFieldInterval => '間隔';

  @override
  String get engineFieldPrompt => 'プロンプト';

  @override
  String get engineFieldSystemPrompt => 'システムプロンプト';

  @override
  String get engineFieldTemperature => '温度';

  @override
  String get engineFieldDebugMode => 'デバッグモード';

  @override
  String get engineFieldVerboseLogs => '詳細ログ';

  @override
  String get engineFieldPath => 'パス';

  @override
  String get engineFieldCwd => '作業ディレクトリ';

  @override
  String get engineFieldCommand => 'コマンド';

  @override
  String get engineFieldArguments => '引数';

  @override
  String get engineFieldEnvironment => '環境変数';

  @override
  String get engineFieldHeaders => 'リクエストヘッダー';

  @override
  String get engineFieldProxy => 'プロキシ';

  @override
  String get engineFieldAuto => '自動';

  @override
  String get engineFieldEnabled => '有効';

  @override
  String get engineFieldOn => 'オン';

  @override
  String get engineFieldOff => 'オフ';

  @override
  String get engineFieldLow => '低';

  @override
  String get engineFieldMedium => '中';

  @override
  String get engineFieldHigh => '高';

  @override
  String get engineFieldMax => '最大';

  @override
  String get engineFieldNone => 'なし';

  @override
  String get engineFieldModified => '変更済み';

  @override
  String get engineFieldLocked => '設定ファイルで固定';

  @override
  String get engineFieldSharedWithModel => 'モデルと共有';

  @override
  String get engineFieldNotConfigured => '未設定';

  @override
  String get engineFieldConfigured => '設定済み';

  @override
  String get engineSettingsMissing => 'このホストにはこの設定がありません';

  @override
  String get engineSettingsPluginDisabled => '必要なプラグインが無効です';

  @override
  String get engineSettingsReadOnly => 'エンジン設定は読み取り専用です';

  @override
  String get engineSubagentSavedUnavailable => '保存済みですが現在利用不可';

  @override
  String get engineSubagentKeepOneModel => '少なくとも1つのモデルを残してください';

  @override
  String get engineSubagentLimits => '実行制限';

  @override
  String get engineSubagentModelSelection => 'モデル選択';

  @override
  String get engineSubagentPickFirstModel => 'モデルを1つ選ぶと有効になります';

  @override
  String get engineSubagentReadModelsFailed => 'モデルを読み込めませんでした';

  @override
  String get engineSubagentNoModels => '選択可能なモデルがまだありません';

  @override
  String get engineSubagentConnectModel => 'プロバイダを追加';

  @override
  String get engineSearchDeepSeek => 'DeepSeek検索';

  @override
  String get engineSearchNewApi => '新版検索API';

  @override
  String get engineProviderDeleteBody => 'チャンネルと API キーを削除します。使用中のチャットは別のモデルが必要です。';

  @override
  String get engineProviderReadFailed => 'プロバイダを読み込めませんでした';

  @override
  String get engineProviderGone => 'このプロバイダはもう存在しません';

  @override
  String get engineProviderProtocol => 'プロトコル';

  @override
  String get engineProviderEnterKey => 'APIキーを入力';

  @override
  String get engineProviderIssues => '問題';

  @override
  String get engineProviderRejectedConfig => 'エンジンが一部の設定を拒否しました';

  @override
  String get engineProviderConnection => '接続';

  @override
  String get engineProviderHeaders => 'リクエストヘッダー（任意）';

  @override
  String get engineProviderHeadersWarning => 'ヘッダーは平文で保存され、ログにも残ります。機密情報は API キーに入力してください。';

  @override
  String get engineProviderHeaderName => '名前';

  @override
  String get engineProviderHeaderValue => '値';

  @override
  String get engineProviderHeaderAdd => 'ヘッダーを追加';

  @override
  String get engineProviderHeaderInvalidName => '英数字と記号のみ。空白とコロンは使えません';

  @override
  String get engineProviderHeaderReserved => 'User-Agentはエンジンが設定するため、このヘッダーを削除してください';

  @override
  String get engineProviderHeaderLocked => 'エンジンが管理しているため既存の設定を保持します';

  @override
  String get engineProviderHeaderDuplicate => 'ヘッダー名が重複しています（大文字・小文字を区別しません）';

  @override
  String get engineProviderHeaderInvalidValue => '1行の半角文字のみ入力できます';

  @override
  String get engineProviderDefaultUrl => 'デフォルトURL';

  @override
  String get engineProviderKeyNotRequired => '不要';

  @override
  String get engineProviderNoModels => 'モデルはまだありません';

  @override
  String get engineProviderWebConfigured => 'Web版で設定されたプロバイダのため、ここでは閲覧と削除のみ可能です';

  @override
  String get engineProviderDelete => 'プロバイダを削除';

  @override
  String get engineProviderConfigFile => 'エンジン設定ファイルで定義されているため、ここからは削除できません';

  @override
  String get engineProviderTesting => 'テスト中';

  @override
  String get engineProviderTestConnection => '接続をテスト';

  @override
  String get engineProviderKeyFirst => '先にAPIキーを入力してください';

  @override
  String get engineProviderNoDiscoveredModels => 'サービスからモデル一覧が返りませんでした。手動で追加してください';

  @override
  String get engineProviderNeedModel => '少なくとも1つのモデルを追加してください';

  @override
  String get engineProviderEdit => 'プロバイダを編集';

  @override
  String get engineProviderAdd => 'プロバイダを追加';

  @override
  String get engineProviderBasicInfo => '基本情報';

  @override
  String get engineProviderNameHint => '例：マイゲートウェイ';

  @override
  String get engineProviderCompatibleProtocol => '互換プロトコル';

  @override
  String get engineProviderKeepStoredKey => '保存済み（空欄で変更しない）';

  @override
  String get engineProviderSaving => '保存中';

  @override
  String get engineProviderWaitingEngine => 'エンジン接続を待機中';

  @override
  String get engineProviderFetchingModels => 'モデルを取得中';

  @override
  String get engineProviderFetchModels => 'モデルを取得';

  @override
  String get engineProviderAddManually => '手動で追加';

  @override
  String get engineProviderManualModel => 'モデルを手動追加';

  @override
  String get engineProviderModelId => 'モデルID';

  @override
  String get engineProviderSelectModels => 'モデルを選択';

  @override
  String get engineProviderSearchModels => 'モデルを検索';

  @override
  String get engineProviderDeselectAll => 'すべて解除';

  @override
  String get engineProviderSelectAll => 'すべて選択';

  @override
  String get engineProviderNoMatchingModels => '一致するモデルがありません';

  @override
  String get engineProviderAlreadyAdded => '追加済み';

  @override
  String get engineProviderReady => '利用可能';

  @override
  String get engineProviderMissingKey => 'APIキー未設定';

  @override
  String get engineProviderMisconfigured => '設定エラー';

  @override
  String get engineProviderInactive => '未有効化';

  @override
  String get engineProviderConfiguredInWeb => 'Web版で設定';

  @override
  String get engineProvidersTitle => 'モデル';

  @override
  String get engineProvidersNotConnected => 'エンジンに接続していません';

  @override
  String get engineProvidersStartEngine => 'エンジン起動後にプロバイダを追加できます';

  @override
  String get engineProvidersUnsupported => 'カスタムプロバイダを読み込めません';

  @override
  String get engineProvidersUnavailableBody =>
      '多くの場合、モデルプラグインが起動していないか、ホストの DSH が 0.2.1 未満です。プラグインを確認するか、エンジンを再起動してください。';

  @override
  String get engineProvidersNotConfiguredHere => 'このホストでは未設定';

  @override
  String get engineProvidersSigningIn => 'ログイン中…';

  @override
  String get engineProvidersSignInOrKey => 'ログインまたはAPIキーを入力';

  @override
  String get engineProvidersOfficial => '公式';

  @override
  String get engineProvidersChatGptOfficial => 'ChatGPT公式サブスクリプション';

  @override
  String get engineSubscriptionReconnectAccount => '元のアカウントでログイン';

  @override
  String get engineSubscriptionUseAnotherAccount => '別のアカウントを使う';

  @override
  String get engineSubscriptionPlanNotEnabled => 'この認可ではChatGPTサブスクリプションモデルを利用できません。';

  @override
  String get engineSubscriptionRevocationUnconfirmed => 'この端末からログアウトしました。OpenAI 側の許可が残っている場合は、アカウント設定で取り消してください。';

  @override
  String get engineProvidersSubscription => 'サブスクリプション';

  @override
  String get engineProvidersCustom => 'カスタム';

  @override
  String get engineProvidersCompatibleHint => 'OpenAI・Anthropic互換サービス';

  @override
  String get engineProvidersReadOnly => 'エンジン設定は読み取り専用のため追加できません';

  @override
  String get engineSubscriptionSignOutBody => 'このプロバイダのモデルはモデル選択から除外されます。';

  @override
  String get engineSubscriptionNoModels => 'モデルなし';

  @override
  String get engineSubscriptionModelsFailed => 'モデルを読み込めませんでした';

  @override
  String get engineSubscriptionPreparing => '準備中…';

  @override
  String get engineSubscriptionCancelled => 'ログインをキャンセルしました';

  @override
  String get engineSubscriptionIncomplete => 'ログインが完了しませんでした';

  @override
  String get engineSubscriptionWaitingSignIn => 'ログイン待機中…';

  @override
  String get engineSubscriptionReopen => '開き直す';

  @override
  String get engineSubscriptionCode => '確認コード';

  @override
  String get engineSubscriptionWaitingVerification => '認証待機中…';

  @override
  String get engineSubscriptionCopyCode => 'コードをコピー';

  @override
  String get engineSubscriptionOpenVerification => '認証ページを開く';

  @override
  String get engineSubscriptionPasteRedirect => 'リダイレクト後のURLを貼り付け';

  @override
  String get engineSubscriptionPasteCode => '認可コードを貼り付け';

  @override
  String get engineSubscriptionPasteHere => 'ここに貼り付け';

  @override
  String get engineSubscriptionConfirm => '確定';

  @override
  String get engineSubscriptionTryAgain => 'もう一度試す';

  @override
  String engineAccountWelcome(String name) {
    return 'ようこそ、$nameさん';
  }

  @override
  String engineLayerCount(int count) {
    return '$count層';
  }

  @override
  String engineFieldDefaultValue(String value) {
    return 'デフォルト $value';
  }

  @override
  String engineFieldDefaultValueUnit(String value, String unit) {
    return 'デフォルト $value $unit';
  }

  @override
  String engineFieldCurrentValue(String value) {
    return '現在 $value';
  }

  @override
  String engineFieldRemoveItem(String name) {
    return '$nameを削除';
  }

  @override
  String engineFieldAddItem(String item) {
    return '$itemを追加';
  }

  @override
  String engineFieldItemIndex(int index) {
    return '項目 $index';
  }

  @override
  String engineFieldByteCount(int count) {
    return '$countバイト';
  }

  @override
  String engineFieldHours(String value) {
    return '$value時間';
  }

  @override
  String engineFieldMinutes(String value) {
    return '$value分';
  }

  @override
  String engineFieldSeconds(String value) {
    return '$value秒';
  }

  @override
  String engineFieldMilliseconds(String value) {
    return '$valueミリ秒';
  }

  @override
  String engineFieldPositiveMax(String max) {
    return '0より大きく $max 以下';
  }

  @override
  String engineFieldMin(String min) {
    return '$min 以上';
  }

  @override
  String engineFieldMaxBound(String max) {
    return '$max 以下';
  }

  @override
  String engineFieldBelowMin(String min) {
    return '$min 以上にしてください';
  }

  @override
  String engineFieldAboveMax(String max) {
    return '$max 以下にしてください';
  }

  @override
  String engineFieldMultiple(String step) {
    return '$step の倍数にしてください';
  }

  @override
  String engineFieldMinCharacters(int count) {
    return '$count文字以上';
  }

  @override
  String engineFieldMaxCharacters(int count) {
    return '$count文字以内';
  }

  @override
  String engineSubagentUnavailableProvider(String provider) {
    return '$provider · 現在利用不可';
  }

  @override
  String engineProviderDeleteTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String engineProviderDeleteFailed(String error) {
    return '削除できませんでした：$error';
  }

  @override
  String engineProviderModelCount(int count) {
    return 'モデル · $count';
  }

  @override
  String engineProviderContext(String size) {
    return 'コンテキスト $size';
  }

  @override
  String engineProviderTestPassed(int count) {
    return '接続成功 · $count個のモデルを検出';
  }

  @override
  String engineProviderCompletedUrl(String url) {
    return '$url に補完しました';
  }

  @override
  String engineProviderSaveFailed(String error) {
    return '保存できませんでした：$error';
  }

  @override
  String engineProviderCandidateCount(int count) {
    return '合計 $count件';
  }

  @override
  String engineProviderAddModels(int count) {
    return '$count個のモデルを追加';
  }

  @override
  String engineProviderModels(int count) {
    return '$count個のモデル';
  }

  @override
  String engineProvidersSummary(int total, int ready) {
    return '$total件のプロバイダ · $ready件利用可能';
  }

  @override
  String engineProvidersAccount(String name) {
    return 'アカウント · $name';
  }

  @override
  String engineProvidersSignedInAccount(String account) {
    return 'ログイン済み · $account';
  }

  @override
  String engineSubscriptionSignIn(String provider) {
    return '$providerにログイン';
  }

  @override
  String engineSubscriptionSignOutTitle(String provider) {
    return '$providerからログアウトしますか？';
  }

  @override
  String engineSubscriptionSignOutFailed(String error) {
    return 'ログアウトできませんでした：$error';
  }

  @override
  String engineSubscriptionCodeSemantics(String code) {
    return '確認コード $code';
  }

  @override
  String engineFieldItemCount(int count) {
    return '$count件';
  }

  @override
  String engineFieldUseCount(int count) {
    return '$count回';
  }

  @override
  String engineFieldResultCount(int count) {
    return '$count件';
  }

  @override
  String engineFieldMinCharactersDecimal(String bound) {
    return '$bound文字以上';
  }

  @override
  String engineFieldMaxCharactersDecimal(String bound) {
    return '$bound文字以内';
  }

  @override
  String engineLayerValue(String value) {
    return '$value層';
  }

  @override
  String engineFieldEnterPositiveRange(String max) {
    return '0より大きく $max 以下の数値を入力してください';
  }

  @override
  String engineFieldEnterBoundedRange(String min, String max) {
    return '$min〜$max の範囲で入力してください';
  }

  @override
  String get engineModelTokenLimits => 'トークン上限';

  @override
  String get engineModelContextLength => 'コンテキスト長';

  @override
  String get engineModelContextOverrideHint => '空欄ならチャンネルの初期値。使用量の推定と圧縮のタイミングに使います。';

  @override
  String get engineModelMaxOutput => '最大出力';

  @override
  String engineModelDefaultSize(String size) {
    return 'デフォルト $size';
  }

  @override
  String get engineModelCapabilities => '機能';

  @override
  String get engineModelInputType => '入力タイプ';

  @override
  String get engineModelInputText => 'テキスト';

  @override
  String get engineModelInputTextImage => 'テキストと画像';

  @override
  String get engineModelThinking => '思考';

  @override
  String get engineModelVision => '画像認識';

  @override
  String get engineModelLevels => '選択可能なレベル';

  @override
  String get engineModelNeedLevel => '少なくとも1つのレベルを選択してください';

  @override
  String get engineFieldEditOnWeb => 'Web版でこの項目を編集';

  @override
  String get engineSettingsHostChanged => 'ホストが切り替わりました。設定を開き直してから編集してください。';

  @override
  String get engineSecretTargetChanged => 'この項目が変更されました。開き直してから編集してください。';

  @override
  String engineSettingsGroupCount(int count) {
    return '$count項目';
  }

  @override
  String get engineGeneralFoldedReplies => '折りたたみ後に表示する返信';

  @override
  String get engineGeneralFoldedAll => 'すべての返信';

  @override
  String get engineGeneralFoldedFinal => '最終回答のみ';

  @override
  String get engineGeneralParallelUploads => '同時アップロードファイル数';

  @override
  String get enginePersonaTitle => 'ペルソナ';

  @override
  String get enginePersonaPrefix => 'ペルソナ接頭辞';

  @override
  String get enginePersonaSuffix => 'ペルソナ接尾辞';

  @override
  String get enginePersonaFooter => 'システムプロンプトの先頭と末尾に追加し、次のターンから有効です。変数は二重波括弧で参照でき、名前を誤るとそのターンは失敗します。';

  @override
  String get engineActionCards => 'パーソナライズおすすめ';

  @override
  String get engineActionCardsHint => '回答の下におすすめカードを表示します';

  @override
  String get engineProviderSystemRole => 'system ロールを使う';

  @override
  String get engineProviderSystemRoleHint => 'developer ロールに対応しない OpenAI 互換 API 向け';

  @override
  String get engineUbuntuTools => 'よく使う Ubuntu ツールをインストール';

  @override
  String get engineUbuntuToolsHint => 'ターミナルに導入コマンドを入力します。Enter でダウンロード開始';

  @override
  String get engineExitUnconfirmed => 'エンジンが終了しました。原因は不明です';

  @override
  String engineExitUnconfirmedHint(int code) {
    return 'エンジンが予期せず終了しました（終了コード $code）。繰り返す場合は「診断」でログを書き出してください。';
  }

  @override
  String get engineThreadStartFailed => 'システムのリソースが足りず、エンジンを起動できません。不要なアプリやターミナルを閉じてお試しください。';

  @override
  String get engineAccountAppearance => 'この端末のアイコンとニックネーム';

  @override
  String get engineAccountAppearanceHint => 'この端末にのみ表示されます。ニックネームを消すと元の名前に戻ります。';

  @override
  String get engineAccountNickname => 'ニックネーム';

  @override
  String get engineProviderLimits => 'トークン上限と再試行';

  @override
  String get engineProviderLimitsHint => '空欄ならエンジンの初期値。64000 のように入力できます。個別に設定したモデルはその値が優先されます。';

  @override
  String get engineSkippedSessionFiles => '読み取れないチャットファイルをスキップしました。チャットが見つからない場合は元のファイルを残し、エンジンのログを確認してください。';

  @override
  String get engineProviderSwitchOpenAi => 'ベース URL を入力。通常は /v1 で終わります';

  @override
  String get engineProviderSwitchAnthropic => 'ベース URL を入力。末尾の /v1/messages は不要です';

  @override
  String get engineProviderTrimEndpoint => '末尾を削除';

  @override
  String get engineProviderHideModel => 'モデル一覧から非表示';

  @override
  String get engineProviderShowModel => 'モデル一覧に表示';

  @override
  String get engineProviderFindHidden => '検索から非表示のモデルを戻す';

  @override
  String get engineSearchBillingHint => 'ウェブ検索はこのサービスとキーを使い、別途料金がかかる場合があります。';

  @override
  String get engineModelsNotListed => '今回取得できなかったモデル';

  @override
  String get engineModelsNotListedHint => 'チャンネルの一覧にないモデルです。削除するものを選んで保存してください。';

  @override
  String get engineBundledOverlayInvalid => '同梱の Web 設定が破損しています。「エンジンのみ再インストール」をお試しください。ワークスペースとプラグインは残ります。';

  @override
  String get engineProviderVertexHint => 'プロジェクト ID を入力すると global リージョン、または地域を含む URL を入力します。モデルは手動で追加します。';

  @override
  String get engineProotTraceFailed => 'PRoot がこの端末のカーネルに対応していない可能性があります。再試行では標準トレースを使います。解決しない場合はリモートホストに接続してください。';

  @override
  String get engineWebPluginKeys => '外部サービスのキーは各プラグインで設定します。';

  @override
  String get engineWebNotRegistered => 'このサービスはホストに登録されていません';

  @override
  String get engineExitSignalHint => 'エンジンが強制終了されました。繰り返す場合は「診断」でログを書き出してください。';

  @override
  String engineAutoRestartHistory(String time, int code, int attempt, int delay) {
    return '前回の自動再起動：$time、終了コード $code、10分以内の $attempt 回目、待機 $delay 秒';
  }

  @override
  String get engineGuestDns => 'ローカルエンジンの DNS';

  @override
  String get engineGuestDnsAuto => '現在のネットワークに従う';

  @override
  String get engineGuestDnsHelp => 'IP は最大3つ。空白またはカンマで区切ります。ネットワークを変えても使われます。空欄で自動に戻ります。';

  @override
  String get engineGuestDnsInvalid => 'IPv4 または IPv6 アドレスを 1～3 件入力してください';

  @override
  String get engineProviderBrowseByChannel => 'チャンネル別';

  @override
  String get engineProviderBrowseByModel => 'モデル別';

  @override
  String get engineProviderRetryCount => 'リクエストの再試行回数';

  @override
  String get engineProviderRetryNote => '0 で再試行なし。空欄ならホストの設定を使います。';

  @override
  String get engineProviderRetryManaged => 'このチャンネルはホストの再試行設定を使います。保存しても変わりません。';

  @override
  String get engineProviderRetryInvalid => '0 または正の整数を入力してください';

  @override
  String get engineModelOffValue => '思考をオフにしたときの値';

  @override
  String get engineModelOffHint => '空欄なら初期値。思考オフで API がエラーになる場合は空にしてください。';

  @override
  String get engineSearchViewSettings => '検索サービスの設定を表示';

  @override
  String get engineNetworkProxyHint => '次回のローカルエンジン起動時に反映されます';

  @override
  String get engineNetworkProxyCaption =>
      'ローカルの DSH と、DSH が実行するツールがこのプロキシを使います。信頼できるアドレスを、ユーザー名とパスワードなしで入力してください。空にすると元の設定に戻ります。';

  @override
  String get engineNetworkProxyInvalid => 'ユーザー名やパスワードを含まない HTTP または HTTPS プロキシのアドレスを入力してください';

  @override
  String get engineWaitingForServer => 'プロセスが起動しました。ローカルエンジンの準備を待っています…';

  @override
  String get engineIllegalInstruction => 'プロセッサがエンジンに必要な命令に対応していません（SIGILL）。仮想マシンではアーキテクチャを確認するか、リモートホストに接続してください。';

  @override
  String get engineLocalScriptInvalid => '起動スクリプトが破損しています。「エンジンのみ再インストール」をお試しください。設定とワークスペースは残ります。';

  @override
  String get engineSubscriptionFreshLogin => '新しく認証を開始';

  @override
  String get engineSubscriptionFreshHint => '何度も許可を求められる場合は、古いページを閉じてやり直してください。';

  @override
  String get engineGuestLibcMissing => '実行環境に libc.so.6 がなく、ファイルが不足している可能性があります。リモートホストに接続し、診断を書き出して報告してください。';

  @override
  String get engineSubscriptionLinkReplaced => '前の認証は期限切れです。前のページを閉じ、新しいリンクを開いて続行してください。';

  @override
  String get featuresCordisSubtitle => '動的プラグイン · エンジン再起動時にクリア';

  @override
  String get featuresCordisUnavailable => 'この接続ではCordisを利用できません';

  @override
  String get featuresCordisRemoteUnavailable => 'DSH Remote経由では利用できません';

  @override
  String get featuresCordisReadFailed => 'プラグインを読み込めませんでした';

  @override
  String get featuresCordisEmpty => '動的プラグインはまだありません';

  @override
  String get featuresCordisEmptyHint => 'プラグインを作成するとここに表示されます';

  @override
  String get featuresCurrentChat => '現在のチャット';

  @override
  String get featuresOtherChats => 'その他のチャット';

  @override
  String featuresPresetDefaultSet(String name) {
    return '新しいチャットで「$name」を使用します';
  }

  @override
  String get featuresPresetDefaultFailed => 'デフォルトに設定できませんでした';

  @override
  String featuresPresetDeleteTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get featuresPresetDeleteHint => '新しいチャットでは選べなくなりますが、既存のチャットには影響しません。';

  @override
  String get featuresDeleted => '削除しました';

  @override
  String get featuresDeleteFailed => '削除できませんでした';

  @override
  String get featuresPresetAlreadyDefault => '新しいチャットのデフォルトです';

  @override
  String get featuresPresetSetDefault => '新しいチャットのデフォルトにする';

  @override
  String get featuresPresetViewConfig => '設定を見る';

  @override
  String get featuresPresetDuplicate => '新しいプリセットとして複製';

  @override
  String get featuresPresetDefaultDeleteHint => '先に別のプリセットを新しいチャットのデフォルトにしてください';

  @override
  String get featuresAgentPresets => 'エージェントプリセット';

  @override
  String get featuresAgentPresetsSubtitle => '新しいチャットのツールと動作方式';

  @override
  String get featuresNew => '新規作成';

  @override
  String get featuresPresetsReadFailed => 'エージェントプリセットを読み込めませんでした';

  @override
  String get featuresLoadFailed => '読み込みに失敗しました';

  @override
  String get featuresNewChatDefault => '新しいチャットのデフォルト';

  @override
  String get featuresEmptyDocument => '（空）';

  @override
  String get featuresReadFailed => '読み込めませんでした';

  @override
  String featuresTodayTime(String time) {
    return '今日 $time';
  }

  @override
  String featuresTomorrowTime(String time) {
    return '明日 $time';
  }

  @override
  String featuresYesterdayTime(String time) {
    return '昨日 $time';
  }

  @override
  String featuresScheduleSummaryNext(String rule, String time) {
    return '$rule · 次回 $time';
  }

  @override
  String get featuresEnded => '終了済み';

  @override
  String featuresScheduleSummaryEnded(String time) {
    return '終了済み · $time に実行';
  }

  @override
  String featuresJobElapsed(String span) {
    return '$span 稼働中';
  }

  @override
  String featuresJobDuration(String span) {
    return '所要 $span';
  }

  @override
  String get featuresPermissionReadOnly => '読み取り専用';

  @override
  String get featuresPermissionWorkspaceWrite => 'ワークスペース内編集';

  @override
  String get featuresPermissionFullAccess => 'フルアクセス';

  @override
  String get featuresPermissionAutoReview => '自動レビュー';

  @override
  String get featuresPermissionCustom => 'カスタム';

  @override
  String get featuresPermissionReadOnlyHint => 'ファイルの閲覧のみ行い、変更しません';

  @override
  String get featuresPermissionWorkspaceWriteHint => 'ワークスペース内のファイルを編集でき、範囲外は事前に確認します';

  @override
  String get featuresPermissionFullAccessHint => '確認なしで直接実行します';

  @override
  String get featuresPermissionAutoReviewHint => 'モデルが操作ごとに審査し、判断に迷う時だけ確認します';

  @override
  String get featuresPresetStandard => '標準モード';

  @override
  String get featuresPresetPtc => 'PTCモード';

  @override
  String get featuresPresetMinimal => 'ミニマルモード';

  @override
  String get featuresPresetCreator => 'クリエイターモード';

  @override
  String get featuresPresetStandardDescription => 'コード・ファイル・調査など、ほとんどのタスクに適しています';

  @override
  String get featuresPresetPtcDescription => 'ツールを一括呼び出しし、絞り込み・集計・要約を行います';

  @override
  String get featuresPresetMinimalDescription => 'ターミナルと画像閲覧のみ。検証や比較に適しています';

  @override
  String get featuresPresetCreatorDescription => 'エージェントにプラグインを書かせてDSH自体をカスタマイズします';

  @override
  String featuresHostUnreachable(String name) {
    return '「$name」に接続できません';
  }

  @override
  String featuresHostConnecting(String name) {
    return '「$name」に接続中…';
  }

  @override
  String get featuresJobs => 'バックグラウンドタスク';

  @override
  String get featuresJobsSubtitle => 'エンジン再起動時にクリア';

  @override
  String get featuresJobsReadFailed => 'バックグラウンドタスクを読み込めませんでした';

  @override
  String get featuresJobsEmpty => 'バックグラウンドタスクはありません';

  @override
  String get featuresJobsEmptyHint => '開発サーバーなどのコマンドがここに表示されます';

  @override
  String featuresJobsEndedCount(int count) {
    return '終了済み · $count';
  }

  @override
  String get featuresJobStopTitle => 'このタスクを停止しますか？';

  @override
  String get featuresJobAlreadyEnded => 'このタスクはすでに終了しています';

  @override
  String get featuresJobStopFailed => '停止できませんでした';

  @override
  String get featuresJobOutput => 'タスク出力';

  @override
  String get featuresOutput => '出力';

  @override
  String featuresJobRecentLines(int count) {
    return '直近 $count行';
  }

  @override
  String get featuresJobOutputSubject => 'DSH タスク出力';

  @override
  String get featuresJobOutputReadFailed => '出力を読み込めませんでした';

  @override
  String get featuresJobOutputWaiting => '出力を待機中…';

  @override
  String get featuresJobOutputEmpty => '出力はありません';

  @override
  String get featuresPermissionAutoTitle => '自動レビューを有効にしますか？';

  @override
  String get featuresPermissionAutoWarning => '各操作を許可するかどうかをモデルが判断するため、誤判定する場合があります。';

  @override
  String get featuresSwitchFailed => '切り替えできませんでした';

  @override
  String get featuresPermissions => '権限';

  @override
  String get featuresPermissionsSubtitle => 'コマンド実行やファイル編集の前に確認するかどうかを設定';

  @override
  String get featuresPermissionsReadFailed => '権限設定を読み込めませんでした';

  @override
  String get featuresPermissionCustomHint => '現在はカスタム権限です。プリセットを選ぶと置き換わります';

  @override
  String get featuresModuleInstructions => 'ワークスペース指示の読み込み';

  @override
  String get featuresModuleTime => '時刻認識';

  @override
  String get featuresModuleBash => 'Bashコマンドツール';

  @override
  String get featuresModulePersistentBash => '永続Bashツール';

  @override
  String get featuresModulePowerShell => 'PowerShellコマンドツール';

  @override
  String get featuresModuleFiles => 'ファイル読み書きツール';

  @override
  String get featuresModuleFileSearch => 'ファイル検索ツール';

  @override
  String get featuresModuleJobs => 'バックグラウンドタスクツール';

  @override
  String get featuresModuleSchedule => '自動化タスクツール';

  @override
  String get featuresModuleLocalSkills => 'ローカルスキル読み込み';

  @override
  String get featuresModuleSkillTool => 'スキル読み込みツール';

  @override
  String get featuresModuleGoalCommand => 'ゴール管理コマンド';

  @override
  String get featuresModuleGoalTool => 'ゴール管理ツール';

  @override
  String get featuresModulePlan => 'プランモード';

  @override
  String get featuresModuleCompaction => 'コンテキスト圧縮';

  @override
  String get featuresModuleCompactCommand => 'コンテキスト圧縮コマンド';

  @override
  String get featuresModuleAskUser => 'ユーザーへの質問ツール';

  @override
  String get featuresModuleTodo => 'ToDoリストツール';

  @override
  String get featuresModuleWeb => 'ウェブ検索・取得ツール';

  @override
  String get featuresModulePresent => 'ファイル受け渡しツール';

  @override
  String get featuresModuleCordis => 'プラグインAPI照会ツール';

  @override
  String get featuresModuleSubagent => 'サブエージェント委任ツール';

  @override
  String get featuresModuleSubagentControl => 'サブエージェント制御ツール';

  @override
  String get featuresModuleWorkflow => 'ワークフローツール';

  @override
  String get featuresModulePluginManager => 'プラグイン管理ツール';

  @override
  String get featuresModulePluginMarket => 'プラグインマーケットツール';

  @override
  String get featuresModuleToolCalls => 'ツール呼び出し方式';

  @override
  String get featuresModuleTerminal => '永続ターミナルサービス';

  @override
  String get featuresModulePersona => 'エージェントペルソナ';

  @override
  String get featuresGroupDelegation => 'サブエージェント委任';

  @override
  String get featuresGroupTerminal => '永続ターミナル';

  @override
  String get featuresPresetIdRequired => 'IDを入力してください';

  @override
  String get featuresPresetIdLength => '40文字以内で入力してください';

  @override
  String get featuresPresetIdFormat => '小文字英字・数字・ハイフンのみ使用できます';

  @override
  String get featuresPresetIdTaken => 'このIDはすでに使用されています';

  @override
  String featuresPresetCopyName(String name) {
    return '$name のコピー';
  }

  @override
  String get featuresPresetBasedOn => 'ベース';

  @override
  String get featuresNameRequired => '名前を入力してください';

  @override
  String get featuresCreatorOpenFailed => 'クリエイターモードを開けませんでした';

  @override
  String get featuresPresetNameHint => '例：コードレビュー';

  @override
  String get featuresPresetId => 'ID';

  @override
  String get featuresPresetIdHint => '小文字英字・数字・ハイフン';

  @override
  String get featuresPresetDescription => '説明';

  @override
  String get featuresPresetDescriptionHint => '用途を一言で説明';

  @override
  String get featuresPresetConfigReadFailed => 'プリセット設定を読み込めませんでした';

  @override
  String get featuresPresetCreateTitle => '新しいエージェントプリセット';

  @override
  String get featuresPresetDuplicateTitle => 'エージェントプリセットを複製';

  @override
  String get featuresPresetEditTitle => 'エージェントプリセットを編集';

  @override
  String get featuresCreatorOpening => 'クリエイターモードを開いています';

  @override
  String get featuresWaitingEngine => 'エンジン接続を待機中';

  @override
  String get featuresCreatorUnavailable => 'クリエイターモードは利用できません';

  @override
  String get featuresPresetStartUpdate => '更新を開始';

  @override
  String get featuresPresetStartCreate => '作成を開始';

  @override
  String get featuresPresetSystemPrompt => 'システムプロンプト';

  @override
  String get featuresPresetSystemPromptHint => '役割や作業方針を記述';

  @override
  String get featuresPresetReplaceSystemPrompt => 'システムプロンプトを完全に置き換える';

  @override
  String get featuresPresetTools => 'ツール';

  @override
  String get featuresSkills => 'スキル';

  @override
  String get featuresPresetContextModes => 'コンテキストとモード';

  @override
  String get featuresCronMinute => '分';

  @override
  String get featuresCronHour => '時';

  @override
  String get featuresDate => '日';

  @override
  String get featuresCronMonth => '月';

  @override
  String get featuresCronWeekday => '曜日';

  @override
  String get featuresCronRequired => '5フィールドのCron式を入力してください';

  @override
  String get featuresCronWhitespace => '前後にスペースを含めないでください';

  @override
  String featuresCronFieldCount(int count) {
    return '5フィールド必要ですが、現在$countフィールドです';
  }

  @override
  String featuresCronInvalidField(int index, String name) {
    return '$index番目のフィールド（$name）の書式が不正です';
  }

  @override
  String get featuresWeekdayMon => '月';

  @override
  String get featuresWeekdayTue => '火';

  @override
  String get featuresWeekdayWed => '水';

  @override
  String get featuresWeekdayThu => '木';

  @override
  String get featuresWeekdayFri => '金';

  @override
  String get featuresWeekdaySat => '土';

  @override
  String get featuresWeekdaySun => '日';

  @override
  String get featuresMonthJan => '1月';

  @override
  String get featuresMonthFeb => '2月';

  @override
  String get featuresMonthMar => '3月';

  @override
  String get featuresMonthApr => '4月';

  @override
  String get featuresMonthMay => '5月';

  @override
  String get featuresMonthJun => '6月';

  @override
  String get featuresMonthJul => '7月';

  @override
  String get featuresMonthAug => '8月';

  @override
  String get featuresMonthSep => '9月';

  @override
  String get featuresMonthOct => '10月';

  @override
  String get featuresMonthNov => '11月';

  @override
  String get featuresMonthDec => '12月';

  @override
  String featuresWeekdayName(String day) {
    return '$day曜';
  }

  @override
  String featuresCronWeekdayRange(String first, String last) {
    return '$first〜$last';
  }

  @override
  String featuresCronEveryDay(String months) {
    return '毎日$months';
  }

  @override
  String featuresCronMonthDays(String days, String months) {
    return '毎月$days日$months';
  }

  @override
  String featuresCronMonthDaysAndWeekdays(String days, String weekdays, String months) {
    return '毎月$days日かつ$weekdays$months';
  }

  @override
  String featuresCronMonthDaysOrWeekdays(String days, String weekdays, String months) {
    return '毎月$days日または$weekdays$months';
  }

  @override
  String featuresCronHourRange(String first, String last) {
    return '$first〜$last';
  }

  @override
  String get featuresEveryMinute => '毎分';

  @override
  String featuresCronEveryMinutes(int count) {
    return '$count分ごと';
  }

  @override
  String get featuresEveryHour => '毎時';

  @override
  String featuresCronHourlyMinutes(String minutes) {
    return '毎時$minutes分';
  }

  @override
  String featuresCronHoursEveryMinute(String hours) {
    return '$hours時台の毎分';
  }

  @override
  String featuresCronHoursEveryMinutes(String hours, int count) {
    return '$hours時台の$count分ごと';
  }

  @override
  String featuresCronEveryHours(int count) {
    return '$count時間ごと';
  }

  @override
  String featuresCronHoursMinutes(String hours, String minutes) {
    return '$hours時$minutes分';
  }

  @override
  String get featuresRepeatDaily => '毎日';

  @override
  String get featuresRepeatWeekdays => '平日';

  @override
  String get featuresRepeatWeekly => '毎週';

  @override
  String get featuresRepeatMonthly => '毎月';

  @override
  String get featuresRepeatInterval => '間隔';

  @override
  String get featuresRepeatOnce => '1回のみ';

  @override
  String get featuresRepeatAdvanced => '詳細';

  @override
  String get featuresRepeatCustom => 'カスタム';

  @override
  String get featuresIntervalSeconds => '秒';

  @override
  String get featuresZoneUnavailable => 'タイムゾーンを利用できません';

  @override
  String get featuresChooseDay => '少なくとも1日選んでください';

  @override
  String get featuresIntervalMinimum => '間隔は1以上にしてください';

  @override
  String get featuresMinimumMinute => '1分以上にしてください';

  @override
  String get featuresTimeDoesNotExist => 'このタイムゾーンにその時刻は存在しません';

  @override
  String get featuresChooseFutureTime => '未来の時刻を選んでください';

  @override
  String get featuresCronNeverRuns => 'この式は実行されません';

  @override
  String featuresRuleDaily(String time) {
    return '毎日 $time';
  }

  @override
  String featuresRuleWeekdays(String time) {
    return '平日 $time';
  }

  @override
  String featuresRuleWeekends(String time) {
    return '週末 $time';
  }

  @override
  String featuresRuleWeekly(String days, String time) {
    return '毎週$days $time';
  }

  @override
  String featuresRuleMonthly(String days, String time) {
    return '毎月$days日 $time';
  }

  @override
  String get featuresRepeat => '繰り返し';

  @override
  String get featuresChat => 'チャット';

  @override
  String get featuresWorkspace => 'ワークスペース';

  @override
  String get featuresInstructionRequired => '指示内容を入力してください';

  @override
  String featuresScheduleSaveError(String reason) {
    return '保存できませんでした：$reason';
  }

  @override
  String featuresScheduleCreateError(String reason) {
    return '作成できませんでした：$reason';
  }

  @override
  String get featuresScheduleNameHint => '例：毎日の朝会リマインダー';

  @override
  String get featuresScheduleInstruction => '指示内容';

  @override
  String get featuresScheduleInstructionHint => '例：昨日のコミットを整理して要約を送って';

  @override
  String get featuresScheduleRunTime => '実行時刻';

  @override
  String get featuresScheduleOpenChat => 'チャットで見る';

  @override
  String get featuresScheduleEditTitle => '自動化タスクを編集';

  @override
  String get featuresScheduleCreateTitle => '新しい自動化タスク';

  @override
  String get featuresScheduleSaving => '保存中';

  @override
  String get featuresScheduleCreating => 'チャットで作成中';

  @override
  String get featuresTime => '時刻';

  @override
  String get featuresNotSelected => '未選択';

  @override
  String featuresMonthDaysLabel(String days) {
    return '$days日';
  }

  @override
  String get featuresTimeZone => 'タイムゾーン';

  @override
  String get featuresScheduleRunLocation => '実行場所';

  @override
  String get featuresJustCreatedChat => '作成したばかりのチャット';

  @override
  String get featuresModel => 'モデル';

  @override
  String get featuresRequestRefused => 'エンジンがこのリクエストを受け付けませんでした';

  @override
  String get featuresScheduleNotFound => 'この自動化タスクはもう存在しません';

  @override
  String get featuresScheduleEndedError => '終了済みのタスクは編集できません';

  @override
  String get featuresScheduleConflict => 'タスクが更新されたため、一度戻ってから再試行してください';

  @override
  String get featuresScheduleInvalidPrompt => '名前と指示内容は必須です（名前は120文字以内）';

  @override
  String get featuresScheduleInvalidTime => '実行時刻が不正です';

  @override
  String get featuresScheduleIntervalTooShort => '間隔は1分以上にしてください';

  @override
  String get featuresScheduleTimeOutOfRange => '時刻が範囲外です';

  @override
  String get featuresScheduleSubagentError => 'このチャットでは自動化タスクを受け取れません';

  @override
  String get featuresEvery => '間隔';

  @override
  String get featuresCronExpression => 'Cron式';

  @override
  String get featuresCronFieldGuide => '分  時  日  月  曜';

  @override
  String featuresZoneTimeSuffix(String city) {
    return '（$city時間）';
  }

  @override
  String get featuresScheduleNextLocal => '今後の予定（この端末の時刻）';

  @override
  String get featuresScheduleNext => '今後の予定';

  @override
  String featuresMonthDayChoice(int day) {
    return '$day日';
  }

  @override
  String get featuresZonesCommon => 'よく使う地域';

  @override
  String get featuresZonesAll => 'すべて';

  @override
  String get featuresZoneSearchHint => '都市、タイムゾーン、UTCオフセットを検索';

  @override
  String get featuresZonesNoMatch => '一致するタイムゾーンがありません';

  @override
  String get featuresZoneUTC => '協定世界時';

  @override
  String get featuresZoneShanghai => '上海';

  @override
  String get featuresZoneUrumqi => 'ウルムチ';

  @override
  String get featuresZoneHongKong => '香港';

  @override
  String get featuresZoneMacau => 'マカオ';

  @override
  String get featuresZoneTaipei => '台北';

  @override
  String get featuresZoneTokyo => '東京';

  @override
  String get featuresZoneSeoul => 'ソウル';

  @override
  String get featuresZoneSingapore => 'シンガポール';

  @override
  String get featuresZoneKualaLumpur => 'クアラルンプール';

  @override
  String get featuresZoneBangkok => 'バンコク';

  @override
  String get featuresZoneHoChiMinh => 'ホーチミン市';

  @override
  String get featuresZoneJakarta => 'ジャカルタ';

  @override
  String get featuresZoneManila => 'マニラ';

  @override
  String get featuresZoneKolkata => 'コルカタ';

  @override
  String get featuresZoneDubai => 'ドバイ';

  @override
  String get featuresZoneJerusalem => 'エルサレム';

  @override
  String get featuresZoneLondon => 'ロンドン';

  @override
  String get featuresZoneDublin => 'ダブリン';

  @override
  String get featuresZoneLisbon => 'リスボン';

  @override
  String get featuresZoneParis => 'パリ';

  @override
  String get featuresZoneBerlin => 'ベルリン';

  @override
  String get featuresZoneMadrid => 'マドリード';

  @override
  String get featuresZoneRome => 'ローマ';

  @override
  String get featuresZoneAmsterdam => 'アムステルダム';

  @override
  String get featuresZoneZurich => 'チューリッヒ';

  @override
  String get featuresZoneStockholm => 'ストックホルム';

  @override
  String get featuresZoneWarsaw => 'ワルシャワ';

  @override
  String get featuresZoneAthens => 'アテネ';

  @override
  String get featuresZoneIstanbul => 'イスタンブール';

  @override
  String get featuresZoneMoscow => 'モスクワ';

  @override
  String get featuresZoneCairo => 'カイロ';

  @override
  String get featuresZoneJohannesburg => 'ヨハネスブルグ';

  @override
  String get featuresZoneLagos => 'ラゴス';

  @override
  String get featuresZoneNewYork => 'ニューヨーク';

  @override
  String get featuresZoneToronto => 'トロント';

  @override
  String get featuresZoneChicago => 'シカゴ';

  @override
  String get featuresZoneDenver => 'デンバー';

  @override
  String get featuresZonePhoenix => 'フェニックス';

  @override
  String get featuresZoneLosAngeles => 'ロサンゼルス';

  @override
  String get featuresZoneVancouver => 'バンクーバー';

  @override
  String get featuresZoneAnchorage => 'アンカレッジ';

  @override
  String get featuresZoneMexicoCity => 'メキシコシティ';

  @override
  String get featuresZoneBogota => 'ボゴタ';

  @override
  String get featuresZoneLima => 'リマ';

  @override
  String get featuresZoneSantiago => 'サンティアゴ';

  @override
  String get featuresZoneSaoPaulo => 'サンパウロ';

  @override
  String get featuresZoneBuenosAires => 'ブエノスアイレス';

  @override
  String get featuresZoneHonolulu => 'ホノルル';

  @override
  String get featuresZoneAuckland => 'オークランド';

  @override
  String get featuresZoneSydney => 'シドニー';

  @override
  String get featuresZoneMelbourne => 'メルボルン';

  @override
  String get featuresZoneBrisbane => 'ブリスベン';

  @override
  String get featuresZonePerth => 'パース';

  @override
  String get featuresScheduleCreated => '作成しました';

  @override
  String get featuresSchedulesReadFailed => '自動化タスクを読み込めませんでした';

  @override
  String get featuresSchedulesEmpty => '自動化タスクはまだありません';

  @override
  String get featuresSchedulesEmptyHint => '指定時刻にチャットへ自動送信して実行します';

  @override
  String get featuresScheduleNewTask => '新しいタスク';

  @override
  String get featuresSchedulesNoMatch => '一致するタスクがありません';

  @override
  String get featuresSchedulesNoActive => '有効なタスクはありません';

  @override
  String get featuresSchedulesNoEnded => '終了済みのタスクはありません';

  @override
  String get featuresSchedules => '自動化タスク';

  @override
  String get featuresSchedulesSubtitle => '指定時刻に元のチャットへ自動送信';

  @override
  String get featuresSchedulesSearch => 'タスクを検索';

  @override
  String featuresSchedulesAllCount(int count) {
    return 'すべて $count';
  }

  @override
  String get featuresScheduleUntitled => '無題のタスク';

  @override
  String get featuresScheduleSent => 'チャットに送信しました';

  @override
  String get featuresView => '見る';

  @override
  String get featuresSendFailed => '送信できませんでした';

  @override
  String get featuresScheduleDeleteTitle => 'このタスクを削除しますか？';

  @override
  String get featuresScheduleDeleteHint => '今後は実行されず、実行履歴も削除されます。元のチャットは残ります。';

  @override
  String get featuresScheduleDeleted => 'タスクを削除しました';

  @override
  String get featuresScheduleActive => '有効';

  @override
  String get featuresScheduleRun => '実行';

  @override
  String get featuresScheduleNextRun => '次回';

  @override
  String get featuresScheduleLastRun => '前回';

  @override
  String get featuresScheduleRule => 'ルール';

  @override
  String get featuresScheduleLinkedChat => '関連チャット';

  @override
  String get featuresScheduleChatDeleted => 'チャットは削除済み';

  @override
  String get featuresScheduleChatFirstRun => '初回実行時に会話を作成';

  @override
  String get featuresScheduleChatEachRun => '実行ごとに新しい会話を作成';

  @override
  String get featuresScheduleMuteChatHint => 'この会話の全タスクが対象です。承認と質問は引き続き通知します';

  @override
  String get featuresScheduleEdit => 'タスクを編集';

  @override
  String get featuresScheduleRunNow => '今すぐ実行';

  @override
  String get featuresScheduleHistory => '実行履歴';

  @override
  String get featuresScheduleNeverRun => 'まだ実行されていません';

  @override
  String get featuresScheduleHistoryUnavailable => '履歴を利用できません';

  @override
  String get featuresScheduleHistoryReadFailed => '実行履歴を読み込めませんでした';

  @override
  String get featuresScheduleDelete => 'タスクを削除';

  @override
  String featuresExportSavedTo(String path) {
    return '$path に保存しました';
  }

  @override
  String get featuresExportTitle => 'チャットログをエクスポート';

  @override
  String get featuresExportSubtitle => 'フィードバックやバックアップ用にZIP化';

  @override
  String get featuresExportUnavailable => 'この接続ではエクスポートできません';

  @override
  String get featuresExportRemoteHint => 'リモート接続ではログを取得できません。PC の DSH Web から書き出してください';

  @override
  String get featuresExportShareHint => '不具合報告に添付したり自分に送信できます';

  @override
  String get featuresExportSaveDownloads => '「ダウンロード」に保存';

  @override
  String get featuresExportDownloadsHint => 'ダウンロード/DSH-Go に保存します';

  @override
  String get featuresExportContents => 'このチャットとサブエージェントの全記録・添付ファイルを含みます';

  @override
  String get featuresSkillUseHere => 'このチャットで使う';

  @override
  String get featuresSkillUseNew => '新しいチャットで使う';

  @override
  String get featuresSkillsCallHint => '/スキル名 を入力して呼び出し';

  @override
  String get featuresSkillsReadFailed => 'スキルを読み込めませんでした';

  @override
  String get featuresSkillsEmpty => 'このチャットにスキルはまだありません';

  @override
  String get featuresSkillsEmptyHint => '.dsh/skills に配置したスキルがここに表示されます';

  @override
  String get featuresSkillsSourceHint => 'プロジェクトと ~/.dsh 配下の skills ディレクトリから読み込み';

  @override
  String featuresSkillUsage(String usage) {
    return '用途：$usage';
  }

  @override
  String get featuresSkillManual => '手動のみ';

  @override
  String featuresArtifactsSemantic(int count) {
    return '出力ファイル、計$count件、すべて表示';
  }

  @override
  String get featuresArtifactsTitle => '出力ファイル';

  @override
  String featuresArtifactsAllCount(int count) {
    return 'すべて $count件';
  }

  @override
  String featuresArtifactsCount(int count) {
    return '$count件';
  }

  @override
  String get featuresArtifactsNoFiles => 'ファイルはまだありません';

  @override
  String featuresArtifactsTotal(int count) {
    return '$count件のファイル · 受け渡しと生成物';
  }

  @override
  String get featuresArtifactsEmpty => '出力ファイルはまだありません';

  @override
  String get featuresArtifactsEmptyHint => 'AIが受け渡したファイルや生成したファイルがここに表示されます';

  @override
  String get featuresListSeparator => '、';

  @override
  String featuresErrorReason(String title, String reason) {
    return '$title：$reason';
  }

  @override
  String featuresYearDate(int year, String date) {
    return '$year年$date';
  }

  @override
  String featuresDateWeekdayTime(String date, String week, String time) {
    return '$date $week $time';
  }

  @override
  String featuresDateWeekday(String date, String day) {
    return '$date（$day）';
  }

  @override
  String featuresOnceDescription(String rule, String date, String time) {
    return '$rule · $date $time';
  }

  @override
  String featuresCronMonthSuffix(String months) {
    return '（$months）';
  }

  @override
  String featuresRuleIntervalSeconds(int count) {
    return '$count秒ごと';
  }

  @override
  String featuresRuleIntervalMinutes(int count) {
    return '$count分ごと';
  }

  @override
  String featuresRuleIntervalHours(int count) {
    return '$count時間ごと';
  }

  @override
  String featuresSchedulesActiveCount(int count) {
    return '有効 $count';
  }

  @override
  String featuresSchedulesEndedCount(int count) {
    return '終了済み $count';
  }

  @override
  String featuresScheduleRetention(int days, int count) {
    return '直近$days日間・最大$count件を保持';
  }

  @override
  String featuresScheduleRetentionUnknown(int days) {
    return '直近$days日間・上限情報なし';
  }

  @override
  String featuresArtifactsDeliveredTurn(int turn) {
    return 'ターン $turn · 受け渡し';
  }

  @override
  String featuresArtifactsGeneratedTurn(int turn) {
    return 'ターン $turn · 生成';
  }

  @override
  String featuresPresetCreateRequest(String name, String id, String directory) {
    return 'エージェントプリセット「$name」（$id）を新規作成してください：ワークスペースに以下の2ファイルをそのまま書き込み、plugin_manager の install_bundle で `$directory` ディレクトリをインストールします。これ以外の操作は行わないでください。\n\n';
  }

  @override
  String featuresPresetUpdateRequest(String name, String id, String replacing, String directory) {
    return 'エージェントプリセット「$name」（$id）を更新してください：ワークスペースに以下の2ファイルをそのまま書き込み、plugin_manager でバンドル `$replacing` を削除してから install_bundle で `$directory` ディレクトリをインストールします。これ以外の操作は行わないでください。\n\n';
  }

  @override
  String featuresZoneThisPhone(String city) {
    return '$city · この端末';
  }

  @override
  String get featuresPermissionResetHint => '新しいチャットのデフォルト権限が無効になりました';

  @override
  String get featuresPermissionResetDefault => 'デフォルトに戻す';

  @override
  String get featuresSkillImport => 'スキルをインポート';

  @override
  String get featuresSkillImportHint => 'name 欄のある SKILL.md か、スキルを含む .dshgo ファイルを選択します';

  @override
  String get featuresSkillRead => 'SKILL.md を表示';

  @override
  String get featuresSkillsRefresh => 'スキル一覧を更新';

  @override
  String get featuresHostDefault => 'ホストの既定';

  @override
  String get featuresPresetSetHostDefault => 'ホストの既定にする';

  @override
  String get featuresPresetHostOnlyHint => '専用モードのプリセットです。通常の新規チャットでは一覧の先頭が使われます。';

  @override
  String get featuresPresetHostDefaultSet => 'ホストの既定のプリセットを更新しました';

  @override
  String get featuresSchedulesRefresh => '自動化タスクを更新';

  @override
  String get feelSection => 'サウンドと触覚';

  @override
  String get feelHaptics => '触覚フィードバック';

  @override
  String get feelHapticsHint => 'タップ・切り替え・返信完了時に軽く振動';

  @override
  String get feelTouchStrength => 'タップ時の振動の強さ';

  @override
  String get feelTouchStrengthHint => '選択中の強さをもう一度タップすると試せます';

  @override
  String get feelTouchLight => '弱い';

  @override
  String get feelTouchStandard => '標準';

  @override
  String get feelTouchStrong => '強い';

  @override
  String get feelLaunchHaptics => '起動時の振動';

  @override
  String get feelLaunchHapticsHint => '標準の起動アニメーションに合わせて振動します。起動音とは別に設定できます。';

  @override
  String get searchKwFeelLaunchHaptics => '起動,振動,アニメーション,触覚,バイブ';

  @override
  String get feelStreamHaptics => '返信出力中の振動';

  @override
  String get feelStreamHapticsHint => '返信の表示に合わせて軽く振動';

  @override
  String get feelStreamHapticsCoarse => 'この端末では振動が続くことがあるため、初期設定はオフです';

  @override
  String get feelSounds => 'UIサウンド';

  @override
  String get feelSoundsHint => '送信・完了・質問・エラー時の音。メディア音量に連動し、マナーモードでは鳴りません。';

  @override
  String get feelSoundsHintIos => '送信・完了・質問・エラー時の音。着信音量に連動し、消音モードでは鳴りません。';

  @override
  String get feelLaunchSound => '起動音';

  @override
  String get feelLaunchSoundHint => 'アプリを開いたとき、起動画面に合わせて短いサウンドを鳴らします';

  @override
  String get searchKwFeelHaptics => '振動,バイブ,バイブレーション,触覚,ハプティクス,フィードバック,モーター,haptic';

  @override
  String get searchKwFeelSounds => '音,サウンド,効果音,通知音,完了音,サイレント,マナーモード,音量,メディア音量,着信音,sound';

  @override
  String get searchKwFeelLaunchSound => '起動音,スタートアップ音,起動サウンド,起動画面,スプラッシュ,launch sound';

  @override
  String get fileImageName => '画像';

  @override
  String get fileSharedText => '共有テキスト.txt';

  @override
  String get fileChatFallback => 'チャット';

  @override
  String get fileUploadToHost => 'PCにファイルを送信';

  @override
  String get fileUploadToHostHint => '元のファイルをチャットのワークスペースに保存';

  @override
  String fileUploadProgress(int done, int total, String name) {
    return '送信中 $done/$total：$name';
  }

  @override
  String fileUploadDone(String names) {
    return 'PCに送信しました：$names';
  }

  @override
  String get fileUploadFailed => 'PCに送信できませんでした';

  @override
  String fileUploadPercent(int percent, String name) {
    return '$percent% · $name';
  }

  @override
  String get fileDisplayOptions => '並べ替えと表示';

  @override
  String get fileSortByName => '名前順';

  @override
  String get fileSortRecent => '更新日時の新しい順';

  @override
  String get fileSortLargest => 'サイズの大きい順';

  @override
  String get fileShowHidden => '隠しファイルとフォルダを表示';

  @override
  String get fileHiddenOnly => 'このフォルダには隠し項目だけがあります';

  @override
  String get fileWordText => '本文をプレビュー';

  @override
  String get fileWordLayout => 'PDF レイアウトを表示';

  @override
  String get fileWordTextNote => '本文プレビューでは画像と元のレイアウトが省略されます。';

  @override
  String get fileRecentlyViewed => '最近見たファイル';

  @override
  String get fileClearRecentlyViewed => 'このチャットのファイル閲覧履歴を消去';

  @override
  String get fileSharingTitle => 'Ubuntuフォルダ共有';

  @override
  String get fileSharingWorkspaceTitle => 'ワークスペース共有を有効化';

  @override
  String get fileSharingWorkspaceHint => '他のアプリに /root/workspace の読み書きを許可';

  @override
  String get fileSharingWorkspaceActive => 'オン：他のアプリが /root/workspace を読み書きできます';

  @override
  String get fileSharingRootMaintenanceTitle => 'Ubuntuルートディレクトリ（メンテナンスモード）';

  @override
  String get fileSharingRootMaintenanceHint => 'エンジンを止め、修復用に全システムファイルを公開します。誤ると起動できなくなります';

  @override
  String get fileSharingRootMaintenanceActive => 'エンジンはロック中です。終わったらオフにしてください';

  @override
  String get fileSharingOpenFilesTitle => 'ファイルマネージャーで開く';

  @override
  String get fileSharingOpenFilesHint => 'USB 接続のパソコンには表示されません';

  @override
  String get fileSharingWorking => '処理中…';

  @override
  String get fileSharingEnableRootTitle => 'エンジンを止めてメンテナンスモードにしますか？';

  @override
  String get fileSharingEnableRootBody => '許可したファイルマネージャーがすべてのシステムファイルを変更できます。誤ると起動できなくなります。オフにするまでエンジンは起動できません。';

  @override
  String get fileSharingEnableRootConfirm => '停止してオン';

  @override
  String get fileSharingBannerTitle => 'Ubuntuルートディレクトリのメンテナンスモードが有効です';

  @override
  String get fileSharingBannerBody => 'エンジンはロック中です。修復後にメンテナンスモードをオフにして起動してください。';

  @override
  String get fileSharingBannerOpen => 'マウント手順';

  @override
  String get fileSharingBannerExitAndStart => '終了してエンジンを起動';

  @override
  String get fileSharingMountGuideTitle => 'DSH Goフォルダのマウント方法';

  @override
  String get fileSharingMountGuideBody =>
      'システムに入口がないため、ファイルマネージャーで追加します：\n\n1. MT Manager または Material Files を開く\n2. サイドバーで「ローカルストレージを追加」を選ぶ\n3. 「DSH Go」のフォルダを選んで許可する\n\n共有をオフにすると、アクセスはすぐに無効になります。';

  @override
  String get fileSharingMountGuideEnableFirst => '先に上の共有スイッチのいずれかをオンにしてください。';

  @override
  String get fileSharingFailureAction => 'ルートメンテナンスモード';

  @override
  String get fileSharingEngineLocked => 'ルートメンテナンスモード有効（起動ロック中）';

  @override
  String get fileSharingUnavailable => 'このバージョンではUbuntuフォルダ共有に対応していません。アプリを更新してください。';

  @override
  String get fileSharingSaveFailed => '共有設定の保存に失敗しました。しばらくしてから再試行してください。';

  @override
  String get fileSharingErrorLocked => 'メンテナンスモードがオンです。オフにするとエンジンを起動できます。';

  @override
  String get fileSharingErrorFailed => '処理が完了しませんでした。エンジン状態とログを確認してください。';

  @override
  String get fileSharingBackupTitle => 'ホームディレクトリのバックアップ';

  @override
  String get fileSharingBackupHint => '/root を隠しファイルごと ZIP で保存';

  @override
  String get fileSharingBackupBody =>
      'ZIP は暗号化されず、チャット、キー、ログイン情報を含む場合があります。信頼できる場所に保存してください。完了まではファイルを変更せず、メンテナンスモードも終了しないでください。';

  @override
  String fileSharingBackupSaved(int files, int skipped) {
    return '$files ファイルを保存し、$skipped 件をスキップしました。';
  }

  @override
  String get fileSharingBackupFailed => 'バックアップを完了できませんでした。空き容量を確認し、不完全な ZIP を削除してお試しください。';

  @override
  String get fileSharingBackupDestination => 'DSH Go の共有フォルダ以外を選んでください。';

  @override
  String get fileSharingBackupUnavailable => '保存先を選択できません。メンテナンスモードを確認するか、ファイルマネージャーでコピーしてください。';

  @override
  String get fileSharingBackupDshOnly => '/root/.dsh のみバックアップ';

  @override
  String get fileSharingBackupDshOnlyHint => 'チャット、履歴、設定のみ。ワークスペースは含みません';

  @override
  String get fileSharingBackupAsk => 'ホームフォルダをバックアップしますか？';

  @override
  String get fileSharingBackupConfirm => '保存先を選ぶ';

  @override
  String get harmonyUnknownResults => '中断された操作があり、実行済みの可能性があります。確認するとツールを使えます。';

  @override
  String get harmonyUnknownResultsReview => '確認';

  @override
  String get harmonyUnknownResultsTitle => '以下のツール呼び出しは結果が不明です';

  @override
  String harmonyUnknownResultsBody(String tools) {
    return '$tools\n\nすでに実行された可能性があります。先に結果を確認してください。続けても再実行はされません。';
  }

  @override
  String get harmonyUnknownResultsContinue => 'このチャットを続行';

  @override
  String get harmonyUnknownResultsChanged => '状況が変わりました。もう一度確認してください。';

  @override
  String get harmonyUnknownResultsFailed => '確認を完了できませんでした。もう一度お試しください。';

  @override
  String get harmonyCallsNotRecorded => 'エンジンがツールの状態を保存できないため、一時停止しました。エンジンを再起動してください。';

  @override
  String get harmonyAccessSubtitle => '各機能に必要なHarmonyOSのシステム権限';

  @override
  String get harmonyNotifyWhy => 'アプリ実行中に返信完了や確認待ちをお知らせします';

  @override
  String get harmonyKwSystemAccess => '権限一覧,許可,マイク,通知権限,返信通知,音声入力,権限追加';

  @override
  String get harmonyBackgroundSubtitle => 'アプリが画面から離れると、ローカルチャットはまもなく一時停止します';

  @override
  String get harmonyBackgroundAway => '画面から離れた時';

  @override
  String get harmonyBackgroundLocal => 'アプリを離れると間もなく一時停止し、戻ると再開します';

  @override
  String get harmonyBackgroundRemoteTitle => '接続済みのリモートホスト';

  @override
  String get harmonyBackgroundRemote => 'ホスト上の返信は影響を受けずそのまま継続します';

  @override
  String get harmonyBackgroundLong => '長時間タスク';

  @override
  String get harmonyBackgroundStay => 'アプリを画面に表示したままにする';

  @override
  String get harmonyBackgroundUseRemote => 'または接続済みのリモートホスト上で実行する';

  @override
  String get harmonyEngineBackgroundHint => '画面から離れるとローカルエンジンはまもなく一時停止します';

  @override
  String get harmonyKwBackground => 'バックグラウンド,常駐,サスペンド,一時停止,強制終了,タスクキル';

  @override
  String get harmonyPausedInBackground => 'チャットがバックグラウンドで一時停止した可能性があります';

  @override
  String get harmonyAlertsRequirement => 'アプリがバックグラウンドに移ると、間もなく通知が届かなくなります';

  @override
  String get harmonyLiveUnavailable => 'このバージョンでは進行状況通知に対応していません';

  @override
  String get harmonySchedulesLocal => 'アプリの動作中のみ実行。停止中の分は実行されません';

  @override
  String get harmonyPageUnavailable => 'このバージョンではこのページを利用できません';

  @override
  String get harmonyNotificationSettingsFailed => 'システム設定を開けませんでした。「設定 → 通知とステータスバー → DSH Go」でオンにしてください';

  @override
  String get harmonySearchUnavailable => 'このバージョンではこの機能を利用できません';

  @override
  String get harmonyCredentialsSection => 'キー';

  @override
  String get harmonyCredentialsUnreadable => '保存済みのキーを読み込めません';

  @override
  String get harmonyCredentialsUnreadableHint => '保存済みのキーを読み込めません。「設定 → プライバシーと共有」から消去して再試行してください';

  @override
  String get harmonyCredentialsClear => '保存済みのキーを消去';

  @override
  String get harmonyCredentialsClearBody =>
      'この端末の API キー、DSH Remote とフォーラムのログイン、SSH のパスワードと秘密鍵を削除します。元に戻せません。チャットとホストは残りますが、共有済みリンクはこの端末から削除できなくなります。';

  @override
  String get harmonyCredentialsClearAction => 'キーを消去';

  @override
  String get harmonyCredentialsCleared => '消去しました。再入力または再ログインしてください';

  @override
  String get harmonyCredentialsClearFailed => '消去できませんでした。もう一度お試しください';

  @override
  String get harmonyIconChangeFailed => '変更できません。カスタムテーマやアプリの複製では変更できません';

  @override
  String get harmonyEngineUnclean => '正常終了しませんでした';

  @override
  String get harmonyFailureUnclean => 'エンジンが正常終了しませんでした';

  @override
  String get harmonyFailureUncleanHint => 'システムに終了されたか、エンジンのエラーの可能性があります';

  @override
  String get harmonyFailureHeld => 'エラーが続いたため、自動起動を停止しました。手動で再試行できます。';

  @override
  String get harmonyResetKept => 'ホスト、アプリ設定、キーは残ります。アプリは開き直されます。';

  @override
  String get harmonyResetReopening => 'リセットを記録しました。アプリを開き直しています';

  @override
  String get harmonyResetCommittedTitle => 'アプリの再起動が必要です';

  @override
  String get harmonyResetCommittedBody => '次回アプリを開いたときに完了します。';

  @override
  String get harmonyResetUnknownTitle => 'リセットが記録されたか確認できません';

  @override
  String get harmonyResetUnknownBody => 'アプリを開き直して確認してください。リセットされていなければ、チャットとファイルは残っています。';

  @override
  String get harmonyResetNotCommittedTitle => 'リセットは行われませんでした';

  @override
  String get harmonyResetNotCommittedBody => 'チャットとファイルは無事です。エンジンは停止済みで、アプリを開き直すと復帰します。';

  @override
  String get harmonyResetInstalling => '実行環境をインストール中です。完了してからお試しください';

  @override
  String get harmonyResetOlderPendingTitle => 'すでに待機中のリセットがあります';

  @override
  String get harmonyResetOlderPendingBody => '前回のリセットが未完了です。アプリを開き直すと完了します。今回の選択は適用されていません。';

  @override
  String get harmonyReopenApp => '開き直す';

  @override
  String get harmonyResetPendingTitle => 'リセットがまだ完了していません';

  @override
  String get harmonyResetPendingBody => 'アプリを開き直して完了してください。それまでエンジンは起動しません。';

  @override
  String get harmonyResetFinishing => 'リセットを完了しています';

  @override
  String get harmonyResetDone => '実行環境をリセットしました';

  @override
  String get harmonyResetMaybeDone => 'アプリを開き直しました。以前のチャットが残っている場合は再度リセットしてください';

  @override
  String get harmonyUninstallHint => '展開済みの実行環境とローカルデータを削除します';

  @override
  String get harmonyUninstallBody => 'この端末のチャット、ワークスペース、プラグイン、設定、スキルも削除し、アプリを開き直します。';

  @override
  String get harmonyKwEngineUninstall => 'アンインストール,実行環境削除,ローカルデータ消去';

  @override
  String get harmonyUpdateNoticeTitle => '入手方法はリリースページをご確認ください';

  @override
  String get harmonyUpdateNoticeText => 'HarmonyOS 版の更新はリリースページから';

  @override
  String get harmonyUpdateNoticeNoPage => 'このバージョンにはダウンロードページがありません。しばらくしてから再度ご確認ください。';

  @override
  String get harmonyLiveTitle => '進行状況通知';

  @override
  String get harmonyLiveSwitch => '進行状況通知を表示';

  @override
  String get harmonyLiveSubtitle => 'チャット実行中、通知欄にステータスを1件表示します';

  @override
  String get harmonyLiveFooter => '通常の通知です。アプリがシステムに一時停止されると更新は止まります。';

  @override
  String get harmonyLockScreenPrivacy => 'ロック画面の表示は「設定 › 通知」で変更';

  @override
  String get harmonyLiveBlockedTitle => 'システムで進行状況通知が許可されていません';

  @override
  String get harmonyLiveBlockedText => 'システム設定でDSH Goの通知をオンにしてください';

  @override
  String get harmonyAlertsOffTitle => 'リマインド通知がオフです';

  @override
  String get harmonyAlertsOffText => '返信の完了時や承認待ち時に通知が届きません';

  @override
  String get harmonyEnableBanner => 'バナーはデフォルトでオフです。ポップアップ表示するには「バナー通知」をオンにしてください';

  @override
  String get harmonyKwNotifyLive => '進行状況通知,通知バー進捗,ステータスバー進捗';

  @override
  String get harmonyTerminalNoPty => 'このエンジンには対話ターミナルがありません。SSHホストに接続してご利用ください';

  @override
  String get harmonyTerminalSupportedHosts => 'SSHホストで利用可能';

  @override
  String get harmonyPluginRemoveRefused => 'このエンジンではプラグインを削除できません';

  @override
  String get harmonyPluginRefusedHint => '同梱プラグインのオン／オフを切り替えられます。プラグイン管理にはPCに接続してください';

  @override
  String get harmonyVoiceLocalLine => 'HarmonyOS端末にはローカル音声モデルがありません';

  @override
  String get harmonyPasswordStorageHelp => 'この端末内にのみ保存され、システムのキーストアで暗号化されます';

  @override
  String get harmonyKeyStorageHelp => '端末内に暗号化して保存。Ed25519、RSA、ECDSA に対応';

  @override
  String get harmonyUsageNotSent => 'HarmonyOS版では現在利用統計を送信していません';

  @override
  String get harmonyVoiceSystemHint => 'システムの音声認識を使用します';

  @override
  String get harmonyVoiceSystemHintChinese => 'システムの音声認識を使用します（中国語のみ対応）';

  @override
  String get harmonyVoiceAutoHint => 'DeepSeek を優先し、未ログイン時はシステムを使用';

  @override
  String get harmonyVoiceSystemUnavailable => 'システムの音声認識は利用できません';

  @override
  String get harmonyNetworkRelayOnly => 'このバージョンはリレー経由で通信し、全経路をエンドツーエンド暗号化します。';

  @override
  String get harmonyNetworkFallbackRelayOnly => 'このバージョンはリレー経由のみ使用します';

  @override
  String get harmonySetupStay => 'インストール中はこの画面のままお待ちください';

  @override
  String get harmonyLaunchEmbedded => 'アプリ内起動';

  @override
  String get harmonyLaunchNodeExited => 'エンジンが終了しました';

  @override
  String get harmonyKwAccent => 'カラー,テーマカラー,アクセントカラー';

  @override
  String get harmonyKwPets => 'ペット,クジラ,デスクトップペット';

  @override
  String get harmonyKwVoice => '音声認識,マイク,音声入力,ディクテーション,音声';

  @override
  String get harmonyBackgroundSubtitleLong => 'アプリが画面から離れても、実行中のチャットはできる限り継続します';

  @override
  String get harmonyBackgroundLocalLong => '可能な限りバックグラウンドで続き、通知が表示されます。停止した場合は、戻ると再開します';

  @override
  String get harmonyEngineBackgroundHintLong => '画面から離れても、実行中のチャットはできる限り継続します';

  @override
  String get harmonyAlertsRequirementLong => 'バックグラウンド動作中は通知が届きますが、停止されると届きません';

  @override
  String get harmonySaveToFile => 'ファイルに保存';

  @override
  String get harmonySaveChooseLocation => '保存先を選択';

  @override
  String get harmonySaving => '保存中…';

  @override
  String get harmonySaved => '保存しました';

  @override
  String get harmonyCommandExportDescription => 'このチャットの全履歴をZIPにまとめ、共有またはファイルに保存します';

  @override
  String get harmonySafeEnterTitle => 'セーフモードで起動しますか？';

  @override
  String get harmonySafeEnterBody => '同梱の設定で起動し、追加したプラグインは読み込みません。チャットと元の設定は残ります。';

  @override
  String get harmonySafeReopenNote => '生成中の返信は中断され、アプリが開き直されます。';

  @override
  String get harmonyRestoredReopening => '前回の正常な設定を復元しました。アプリを開き直しています';

  @override
  String harmonySafeRepairPrompt(String what) {
    return 'DSHの通常モードで問題が発生しました（$what）。現在はセーフモードで、同梱のデフォルト設定を使っており、元の設定は変更していません。原因を調べ、何か変更する前に変更内容を教えてください。';
  }

  @override
  String get harmonyRemindersTitle => 'アラームとタイマー';

  @override
  String get harmonyRemindersCanHint => 'システムが通知します。アプリを開いておく必要はありません';

  @override
  String get harmonyRemindersNoBuild => 'このバージョンではシステムリマインダーに対応していません';

  @override
  String get harmonyRemindersNoDevice => 'この端末にはシステムリマインダーがありません';

  @override
  String get harmonyReminderSet => 'リマインダーを設定しました';

  @override
  String get harmonyReminderRefused => 'システムが受け付けず、リマインダーは設定されていません。上限に達した可能性があります。';

  @override
  String get harmonyPluginVoiceUnavailable => 'この端末では音声の聞き取りを利用できません';

  @override
  String get hiveDesktopChat => 'この会話は DSH Desktop で見るか、ルームでメッセージを送ってください。';

  @override
  String get hiveUseCurrentDsh => '現在の DSH チャットを使う';

  @override
  String get hiveUseCurrentDshAbout => 'この会話を引き継ぎます。以降のメッセージはメンバーにも見えます';

  @override
  String get hiveTitle => 'ハイブ';

  @override
  String get hiveSubtitle => 'エージェントたちの居場所と作業状況を確認し、協力して作業させます';

  @override
  String get hiveYou => 'あなた';

  @override
  String get hiveOnline => 'オンライン';

  @override
  String get hiveBusy => '作業中';

  @override
  String get hiveIdle => '待機中';

  @override
  String get hiveWaitsForYou => 'あなたの判断待ち';

  @override
  String hiveCounts(int devices, int agents, int busy) {
    return '端末 $devices台 · エージェント $agents体 · 作業中 $busy体';
  }

  @override
  String hiveCountsQuiet(int devices, int agents) {
    return '端末 $devices台 · エージェント $agents体';
  }

  @override
  String get hiveLastHour => '直近1時間';

  @override
  String get hiveBackToNow => '現在に戻る';

  @override
  String get hiveJustNow => 'たった今';

  @override
  String hiveSecondsAgo(int count) {
    return '$count秒前';
  }

  @override
  String hiveMinutesAgo(int count) {
    return '$count分前';
  }

  @override
  String hiveHoursAgo(int count) {
    return '$count時間前';
  }

  @override
  String hiveDaysAgo(int count) {
    return '$count日前';
  }

  @override
  String hiveClaimed(String task) {
    return '「$task」を引き受けました';
  }

  @override
  String hiveFinished(String task) {
    return '「$task」を完了しました';
  }

  @override
  String hiveGaveBack(String task) {
    return '「$task」を手放しました';
  }

  @override
  String hiveAsksYou(String question) {
    return '質問：$question';
  }

  @override
  String hiveWaitsOn(String task) {
    return '確認待ち：$task';
  }

  @override
  String hiveDoing(String agent, String task) {
    return '$agent：$task';
  }

  @override
  String get hiveAllDone => 'すべて完了';

  @override
  String get hiveNobodyYet => '引き受け待ち';

  @override
  String get hiveStopped => '停止しました';

  @override
  String hiveNoTasks(String agent) {
    return '$agent が役割分担を検討中';
  }

  @override
  String get hiveNewRoom => 'ルームを作成';

  @override
  String get hiveNewRoomHint => '何を達成したいですか？';

  @override
  String get hiveNewRoomWho => '参加メンバー';

  @override
  String get hiveNewRoomWhere => '作業フォルダ';

  @override
  String get hiveNewRoomHome => 'ホームフォルダ';

  @override
  String get hiveNewRoomStart => '開始';

  @override
  String get hiveEmptyTitle => 'まだ共同作業の履歴がありません';

  @override
  String get hiveEmptyText => 'エージェントをルームに集めて、やりたいことを伝えましょう。';

  @override
  String get hiveNoAgents => 'まだエージェントがいません';

  @override
  String get hiveNoAgentsText => 'パソコンに接続するか、設定でエージェントを入れてください。';

  @override
  String hiveSayTo(String name) {
    return '$name にメッセージ…';
  }

  @override
  String get hiveEverybody => '全員';

  @override
  String get hiveOpenChat => 'チャットを開く';

  @override
  String get hiveNewChatWith => '新しいチャット';

  @override
  String get hiveFilesAdd => '画像やファイルを追加';

  @override
  String get hiveFilesPictures => '画像';

  @override
  String get hiveFilesFiles => 'ファイル';

  @override
  String hiveFilesTooMany(int count) {
    return '一度に最大 $count個まで添付できます';
  }

  @override
  String hiveFilesTooBig(String size) {
    return '$size を超える項目は追加されませんでした';
  }

  @override
  String get hiveFilesFailed => '読み込めませんでした';

  @override
  String hiveFilesRemove(String name) {
    return '$name を外す';
  }

  @override
  String get hiveFilesElsewhere => '別の端末上';

  @override
  String get hiveFilesOnly => '添付ファイルあり';

  @override
  String hiveRecipientKey(String name) {
    return '宛先：$name';
  }

  @override
  String get roomMembersTitle => 'メンバー';

  @override
  String get roomMemberAway => '未接続';

  @override
  String hiveOpenChatOf(String name) {
    return '$name のチャットを開く';
  }

  @override
  String get hiveAsksTitle => '判断待ち';

  @override
  String hiveAsksMore(int count) {
    return 'ほか $count件';
  }

  @override
  String hiveAsksApproveAllOnce(int count) {
    return '今回すべて許可（$count）';
  }

  @override
  String get hiveAskWantsLeave => '許可待ち';

  @override
  String get hiveAskAsksYou => '質問';

  @override
  String get hiveAskAllow => '許可';

  @override
  String get hiveAskDeny => '拒否';

  @override
  String hiveAskAllowForRoom(String name) {
    return 'このルームで $name を許可';
  }

  @override
  String get hiveAskRejectWithReason => '理由を添えて拒否';

  @override
  String get hiveAskRejectReasonHint => '拒否する理由を入力…';

  @override
  String get hiveAskOwnWords => '自分の言葉で回答…';

  @override
  String get hiveAskFailed => '送信できませんでした。もう一度お試しください';

  @override
  String get hiveModeAsk => '毎回確認';

  @override
  String get hiveModeAuto => '自動編集';

  @override
  String get hiveModePlan => '計画';

  @override
  String get hiveModeReadOnly => '読み取り専用';

  @override
  String get hiveModeBypass => 'すべて許可';

  @override
  String hiveModeSemantics(String name, String mode) {
    return '$name の権限：$mode';
  }

  @override
  String hiveSeatModeTitle(String name) {
    return '$name の権限';
  }

  @override
  String get hiveKeyTooltip => 'ハイブ';

  @override
  String hiveKeyRoom(String room) {
    return 'ルーム「$room」に戻る';
  }

  @override
  String get hiveSend => '送信';

  @override
  String get hiveClose => '閉じる';

  @override
  String get hiveThisDevice => '手元のこの端末';

  @override
  String get hiveConnected => '接続済み';

  @override
  String roomMembers(int agents) {
    return 'エージェント $agents体とあなた';
  }

  @override
  String get roomBoard => 'ボード';

  @override
  String roomProgress(int total, int done) {
    return '$total件中 $done件完了';
  }

  @override
  String get roomNobody => '担当者なし';

  @override
  String get roomYourCall => 'あなたの番';

  @override
  String roomTook(String agent, int minutes) {
    return '$agent（所要 $minutes分）';
  }

  @override
  String get roomGiveTo => '担当を割り当て';

  @override
  String roomAddTo(String agent) {
    return '$agent に一言添える…';
  }

  @override
  String roomAbout(String task, String text) {
    return '「$task」$text';
  }

  @override
  String roomWhole(int count) {
    return '全文を見る · $count文字';
  }

  @override
  String get roomLess => '折りたたむ';

  @override
  String roomAsks(String who, String to) {
    return '$who から $to へ質問';
  }

  @override
  String roomReplies(String who, String to) {
    return '$who から $to へ返信';
  }

  @override
  String roomTells(String who, String to) {
    return '$who から $to へ';
  }

  @override
  String roomAsksYou(String who) {
    return '$who からあなたへ質問';
  }

  @override
  String roomRepliesYou(String who) {
    return '$who からあなたへ返信';
  }

  @override
  String roomTellsYou(String who) {
    return '$who からあなたへ';
  }

  @override
  String get roomPaused => '全員停止中です。メッセージを送ると再開します';

  @override
  String get roomAddTask => 'タスクを追加';

  @override
  String get roomStopAll => '全員停止';

  @override
  String get roomOther => 'その他…';

  @override
  String roomFailed(String reason) {
    return '送信失敗：$reason';
  }

  @override
  String roomWaitsFor(String task) {
    return '「$task」の完了待ち';
  }

  @override
  String hiveTrouble(String reason) {
    return '続行できませんでした：$reason';
  }

  @override
  String hiveRefusedModel(String model, String current) {
    return '$model を使えませんでした。この会話は $current のままです。別のモデルでお試しください';
  }

  @override
  String hiveRefusedModelOnly(String model) {
    return '$model を使えませんでした。別のモデルでお試しください';
  }

  @override
  String get hiveAfresh => '元のチャットが開けなかったため、新しいチャットで引き継ぎました';

  @override
  String get roomNewTask => '何を行いますか？';

  @override
  String roomHeldUp(String agent) {
    return '$agent が操作の許可を待っています';
  }

  @override
  String hiveStuck(String task) {
    return '「$task」で停止中';
  }

  @override
  String roomStuck(String task) {
    return '「$task」で止まっています。メッセージを送ると再開します';
  }

  @override
  String hiveStill(int minutes) {
    return '$minutes分間動きなし';
  }

  @override
  String hiveStillWho(String agent, int minutes) {
    return '$agent は $minutes分間動きがありません';
  }

  @override
  String get hiveHow => '進め方';

  @override
  String get hiveHowSplit => '分担して進める';

  @override
  String get hiveHowSplitAbout => 'タスクを分けてそれぞれ担当';

  @override
  String get hiveHowEach => '個別に考える';

  @override
  String get hiveHowEachAbout => '全員が回答し、結論をまとめる';

  @override
  String hiveNewRoomSplit(String agent) {
    return '$agent がまず作業を分割し、他のメンバーが引き受けます。';
  }

  @override
  String get hiveNewRoomFirst => '最初に動くメンバー';

  @override
  String hiveNewRoomSplitWith(String agent, String others) {
    return '$agent が分担を考え、$others は状況を確認します。';
  }

  @override
  String hiveNewRoomEach(String agent) {
    return '互いの答えは見えません。最後に $agent がまとめます。';
  }

  @override
  String get hiveNewRoomElsewhere => '他の端末では同名のフォルダを使用し、なければホームフォルダを使います';

  @override
  String get hiveAcross => '他の端末と連携';

  @override
  String get hiveAcrossAbout => 'このスマホを中継して、端末間で質問したり同じルームに参加したりできます';

  @override
  String roomAway(String agents) {
    return '$agents の端末が未接続です。復帰後に作業を再開します';
  }

  @override
  String get hiveLook => '別のエージェントに見てもらう';

  @override
  String get hiveLookHint => '独立してレビューしてもらい、結果をここに持ち帰ります';

  @override
  String get hiveLookFocus => '特に確認してほしい点（任意）';

  @override
  String get hiveLookGo => '見てもらう';

  @override
  String hiveLookAsk(String agents) {
    return '$agents に先ほどの作業を独立して見直してもらい、指摘された点、同意した点、修正した点を教えてください。';
  }

  @override
  String hiveLookAskFocus(String agents, String focus) {
    return '$agents に先ほどの作業を独立して見直してもらってください（重点：$focus）。指摘された点、同意した点、修正した点を教えてください。';
  }

  @override
  String hiveViewOf(String agent) {
    return '$agent の見解';
  }

  @override
  String hiveThinking(String agents) {
    return '$agents が検討中';
  }

  @override
  String get roomSee => '確認する';

  @override
  String roomSideStarted(String ago) {
    return '$agoに開始';
  }

  @override
  String get roomSideTasks => 'タスク';

  @override
  String get roomSideSaid => '発言';

  @override
  String get roomSideTime => '所要時間';

  @override
  String roomSpanMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String roomSpanHours(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String roomSideSayTo(String agent) {
    return '$agent に話す';
  }

  @override
  String get roomSideFiles => '画像とファイル';

  @override
  String get roomSideFolder => '作業フォルダ';

  @override
  String get roomSideCopyFolder => '作業フォルダをコピー';

  @override
  String get roomLiveThinking => '思考中…';

  @override
  String get roomLatest => '最新へ';

  @override
  String roomMadeCount(int count) {
    return '$count 件のファイル';
  }

  @override
  String get roomMade => '成果物';

  @override
  String get roomMadeRefresh => 'ファイルを更新';

  @override
  String roomMadeChanged(String time) {
    return '完了時と相違 · 更新 $time';
  }

  @override
  String get roomReportReview => '要確認';

  @override
  String get roomReportMember => 'メンバーの報告';

  @override
  String get roomReportChanged => '変更したファイル';

  @override
  String get roomReportPassed => '成功';

  @override
  String get roomReportFailed => '失敗';

  @override
  String get roomReportSkipped => 'スキップ';

  @override
  String get roomReportRemaining => '残りの作業';

  @override
  String get roomReportNewReview => '確認タスクを追加。確認する内容を入力';

  @override
  String roomReportReviewTask(String task, String text) {
    return '$task を確認 · $text';
  }

  @override
  String get hiveNowTitle => '進行中';

  @override
  String get roomDigestProgress => '進捗';

  @override
  String get roomDigestStuck => '滞留中';

  @override
  String get roomDigestYours => '確認待ち';

  @override
  String roomDigestSilent(String agent, String task, int minutes) {
    return '$agent は「$task」で $minutes分間動きがありません';
  }

  @override
  String roomDigestWaits(String task, String other) {
    return '「$task」が「$other」の完了を待っています';
  }

  @override
  String get roomChronicleTitle => 'タイムライン';

  @override
  String roomChronicleGap(String span) {
    return '$span 休止';
  }

  @override
  String roomChronicleSteps(int count) {
    return '$countステップ進行';
  }

  @override
  String roomChronicleSaid(int count) {
    return '$count件の発言';
  }

  @override
  String roomChronicleMore(int count) {
    return 'それ以前の $count件';
  }

  @override
  String hiveMsgInRoomToYou(String room) {
    return '「$room」であなた宛て';
  }

  @override
  String hiveMsgInRoomToAll(String room) {
    return '「$room」で全員宛て';
  }

  @override
  String hiveMsgOpenedRoom(String room) {
    return 'ルーム「$room」を作成';
  }

  @override
  String hiveMsgEachAlone(String room) {
    return '「$room」で個別検討';
  }

  @override
  String hiveMsgAssignedInRoom(String room) {
    return '「$room」でタスクを割り当て';
  }

  @override
  String hiveMsgAnsweredInRoom(String room) {
    return '「$room」で回答';
  }

  @override
  String get hiveMsgTookOver => '引き受け済み';

  @override
  String get hiveMsgCompletedTask => '完了済み';

  @override
  String get hiveMsgTaskOffer => '新規タスク';

  @override
  String get hiveMsgTaskAssigned => 'タスク割当';

  @override
  String get hiveMsgTaskReminder => 'タスク続行';

  @override
  String get hiveMsgTaskRefusedNote => '前回の操作は許可されませんでした。別の方法を試すかユーザーに確認してください';

  @override
  String get hiveMsgSynthesize => '統合レビュー';

  @override
  String get hiveMsgFinalReview => 'すべて完了 · 最終確認';

  @override
  String get hiveMsgFinalReviewBody => 'すべてのタスクが完了しました。全体の整合性を確認して結果を要約してください。';

  @override
  String get hiveMsgNotice => 'ハイブ通知';

  @override
  String get hiveMsgEmptyReply => '応答内容はありませんでした';

  @override
  String hiveMsgContextTasks(int count) {
    return 'タスク $count件';
  }

  @override
  String hiveMsgContextNews(int count) {
    return '更新 $count件';
  }

  @override
  String hiveMsgContextRoom(String room) {
    return 'ルーム「$room」';
  }

  @override
  String get hiveMsgTaskYours => '担当中';

  @override
  String hiveMsgTaskDoneBy(String who) {
    return '$who が完了';
  }

  @override
  String hiveMsgTaskDoingBy(String who) {
    return '$who が進行中';
  }

  @override
  String get hiveMsgSessionReset => '元のセッションを復元できなかったため、新しいセッションで続行します';

  @override
  String roomSeatActions(String name) {
    return '$name を管理';
  }

  @override
  String get roomManage => 'ルームを管理';

  @override
  String get roomSeatRename => '名前を変更';

  @override
  String roomSeatRenameTitle(String name) {
    return '$name の名前を変更';
  }

  @override
  String get roomSeatRenameHint => '新しい名前を入力';

  @override
  String get roomSeatRenameCaption => '空欄でデフォルト名に戻ります。@メンション用に空白は避けてください';

  @override
  String get roomSeatRebind => '新しい会話にする';

  @override
  String get roomSeatRebindAbout => '次の発言から最初に戻ります。ルームの記録は残ります';

  @override
  String get roomSeatRebindAgent => '別のエージェントに変更';

  @override
  String get roomSeatRebindAgentAbout => '別のオンラインのエージェントに交代。記録は残ります';

  @override
  String get roomSeatRemove => 'ルームから外す';

  @override
  String roomSeatRemoveTitle(String name) {
    return '$name を外しますか？';
  }

  @override
  String get roomSeatRemoveBody => '未完了のタスクはボードに戻り、会話の記録は残ります。';

  @override
  String get roomSeatRemoveConfirm => '外す';

  @override
  String get roomDelete => 'ルームを削除';

  @override
  String roomDeleteTitle(String title) {
    return 'ルーム「$title」を削除しますか？';
  }

  @override
  String get roomDeleteBody =>
      '進行中の作業を停止し、このルームの会話ログ・タスクボード・添付ファイルを削除します。各エージェントの個別チャット履歴やワークスペースのファイルは残ります。この操作は取り消せません。';

  @override
  String get hivePairSshNode => 'パソコンとしてペアリング';

  @override
  String get hivePairSshNodeAbout => 'SSH を通さずに連携できます';

  @override
  String hivePairSshNodeDone(String name) {
    return '$name をペアリングしました';
  }

  @override
  String get roomAddMember => 'メンバーを追加';

  @override
  String get roomAddMemberAction => 'ルームに追加';

  @override
  String get roomNoMembers => 'メンバーがいません';

  @override
  String get roomNoMembersAbout => 'エージェントを追加して作業を続けましょう';

  @override
  String get roomSeatConfigure => 'メンバー設定';

  @override
  String get roomSeatConfigureAbout => 'モデル・思考レベル・権限・名前・作業フォルダ';

  @override
  String roomSeatConfigureTitle(String name) {
    return '$name の設定';
  }

  @override
  String get roomMemberBackend => 'エージェント';

  @override
  String get roomMemberBackendHint => '同じエージェントを何度でも追加できます';

  @override
  String get roomMemberNameLabel => '名前';

  @override
  String get roomMemberNameHint => '空欄なら自動で付きます';

  @override
  String get roomMemberNameInvalidAt => '名前に @ は使えません';

  @override
  String get roomMemberModelCustomHint => '一覧にないときだけ。モデル名を正確に入力してください';

  @override
  String get roomMemberModelCustom => 'ほかのモデルを入力';

  @override
  String get roomMemberCwdFollowRoom => 'ルームのフォルダを使う';

  @override
  String get roomMemberCwdBrowse => 'フォルダを選ぶ';

  @override
  String get roomMemberCwdPathHint => '空欄ならルームのフォルダ';

  @override
  String get roomMemberCwdResetNote => 'フォルダを変えると新しい会話になります。ルームの記録は残ります';

  @override
  String get roomMemberRemoveFromDraft => 'リストから削除';

  @override
  String hiveSeatModelTitle(String name) {
    return '$name のモデル';
  }

  @override
  String hiveSeatModelSemantics(String name, String model) {
    return '$name のモデル：$model';
  }

  @override
  String get hiveModelDefaultOwn => 'エージェントに任せる';

  @override
  String get hiveModelDefaultLater => '今の会話はそのまま。新しい会話からデフォルトになります';

  @override
  String hiveEffortDefault(String level) {
    return 'デフォルトは「$level」';
  }

  @override
  String get hiveModelsLoading => 'モデルを読み込んでいます。初回は時間がかかることがあります';

  @override
  String get hiveModelsFailed => 'モデル一覧を読み込めませんでした';

  @override
  String get hiveModelsTooOld => 'この端末を更新するとモデルを選べます';

  @override
  String get hiveModelsAway => 'この端末に接続できません。接続するとモデルを選べます';

  @override
  String get hiveModelNotListed => '今の一覧にはありません';

  @override
  String hiveModelsNotInstalled(String agent) {
    return 'この端末に $agent が見つかりません。インストールしてからお試しください';
  }

  @override
  String hiveModelsSignIn(String agent) {
    return 'この端末の $agent は未ログインです。ログインしてからお試しください';
  }

  @override
  String get roomMemberMore => '名前と作業フォルダ';

  @override
  String get roomMemberNameAuto => '自動で命名';

  @override
  String hiveNewRoomAddAnother(String name) {
    return '$name をもう 1 つ追加';
  }

  @override
  String hiveRoomSeatLimitReached(int count) {
    return '1 ルーム最大 $count メンバー';
  }

  @override
  String get hivePickExistingDsh => '既存の DSH チャットを選択';

  @override
  String get hiveUseExistingDsh => '選択した DSH チャットを使用';

  @override
  String get hiveExistingAbout => '追加すると、以降のメッセージがメンバーに見えます';

  @override
  String get hiveExistingReplaceDefaults => '自動で選ばれたメンバーと入れ替わります';

  @override
  String get hiveExistingOccupied => 'グループに参加済み';

  @override
  String get hiveExistingUnavailable => '選んだ会話は使えなくなりました。選び直してください。';

  @override
  String get hiveReportOlderOutput => 'タスクより古いファイルです。版を確認してください';

  @override
  String get hiveReportLaterChange => '完了後に別のタスクが変更しました。確認してください';

  @override
  String get roomArchiveDone => '完了したタスクをアーカイブ';

  @override
  String get roomArchiveTitle => '完了したタスクをアーカイブしますか？';

  @override
  String get roomArchiveConfirm => 'アーカイブ';

  @override
  String get roomArchiveBody => 'ボードから外れます。記録とファイルは残ります。';

  @override
  String get hiveLaterTitle => 'あとで';

  @override
  String hiveLaterAfter(String name) {
    return '$nameの完了後';
  }

  @override
  String get hiveLaterGoing => '進行中';

  @override
  String get hiveLaterInterrupted => '中断';

  @override
  String hiveCardCores(int count) {
    return '$countコア';
  }

  @override
  String get hiveCardBuilds => 'ビルド対象';

  @override
  String get hiveCardTools => 'ツール';

  @override
  String get hostDetailsConnectionType => '接続方式';

  @override
  String get hostDetailsSshNetworkHint => 'SSH トンネル接続。遅延は測定しません';

  @override
  String get hubSessionDetails => 'チャット詳細';

  @override
  String get hubTerminal => 'ターミナル';

  @override
  String get hubSessionNoTurns => 'まだ完了したターンがありません';

  @override
  String get hubSessionElapsed => '所要時間';

  @override
  String get hubSessionSteps => 'ステップ';

  @override
  String get hubSessionChangedFiles => '変更ファイル';

  @override
  String get hubSessionTrajectoryHint => '各ターンのステップと所要時間がここに表示されます';

  @override
  String get hubSessionJumpByDate => '日付で読み込み済みのターンに移動';

  @override
  String get hubSessionLoadEarlier => '以前のターンを読み込む';

  @override
  String get hubSessionShowInChat => 'チャットで表示';

  @override
  String get hubSessionShowSteps => 'ステップを表示';

  @override
  String get hubSessionError => 'エラー';

  @override
  String get hubSessionInterrupted => '中断されました';

  @override
  String get hubSessionOutputLimit => '出力上限に到達';

  @override
  String get hubSessionNoChanges => '変更されたファイルはまだありません';

  @override
  String get hubSessionShellChangesHint => 'シェルコマンドで変更したファイルはここには表示されません';

  @override
  String get hubSessionChanges => 'チャットの変更点';

  @override
  String get hubSessionChangesNote => '読み込んだ履歴内の、書き込み・編集ツールの変更';

  @override
  String get hubSessionNoGoal => '目標や To-Do はまだありません';

  @override
  String get hubSessionGoalHint => '複雑なタスクでは AI が To-Do を作成し、進捗をここで確認できます';

  @override
  String get hubSessionGoal => '目標';

  @override
  String get hubSessionPlanMode => '計画モード';

  @override
  String get hubSessionPlanSwitching => '計画モードを切り替え中';

  @override
  String get hubSessionPlanHint => 'ファイルを変更せず、まず計画を立てます';

  @override
  String get hubSessionTodos => 'To-Do';

  @override
  String get hubSessionNotStarted => '未開始';

  @override
  String get hubSessionTokenSpeed => 'tokens/秒';

  @override
  String get hubSessionTurnUsage => 'ターンごとの使用量';

  @override
  String get hubSessionNoSubagents => 'サブエージェントは使用されていません';

  @override
  String get hubSessionDelegations => '委任履歴';

  @override
  String get hubTabTrajectory => '軌跡';

  @override
  String get hubTabChanges => '変更';

  @override
  String get hubTabFiles => 'ファイル';

  @override
  String get hubTabProgress => '進捗';

  @override
  String get hubTabContext => 'コンテキスト';

  @override
  String get hubTabSubagents => 'サブエージェント';

  @override
  String get hubTabJobs => 'バックグラウンド';

  @override
  String get hubSessionJobs => 'バックグラウンドタスク';

  @override
  String get hubPlugins => 'プラグイン';

  @override
  String get hubSettingsFullAccessTitle => 'フルアクセスをオンにしますか？';

  @override
  String get hubSettingsFullAccessBody => 'コマンド実行やファイル変更の前に確認を求めなくなります。';

  @override
  String get hubSettingsStorageTitle => 'AI にスマホのファイルへのアクセスを許可しますか？';

  @override
  String get hubSettingsStorageAllow => '読み書きを許可';

  @override
  String get hubSettingsStorageDenied => 'ストレージの権限がありません。システム設定で「すべてのファイルへのアクセス」を許可してください';

  @override
  String get hubSettingsRestartRequired => 'エンジンの再起動後に反映されます';

  @override
  String get hubSettingsRestartNow => '今すぐ再起動';

  @override
  String get hubSettingsInterface => 'インターフェース';

  @override
  String get hubComposerShortcut => '入力欄の右側のボタン';

  @override
  String get hubComposerShortcutHint => 'コンテキスト使用量、クイック操作、プラグインボタン';

  @override
  String get hubComposerShortcutNone => '表示しない';

  @override
  String get hubComposerShortcutContext => 'コンテキスト使用量';

  @override
  String get hubComposerShortcutUnavailable => '選択したボタンは現在利用できません';

  @override
  String get hubRecentPluginCapsules => '最近使ったプラグインボタンを先頭に';

  @override
  String get hubRecentPluginCapsulesHint => '使ったものが先頭に。長押しでも並べ替え';

  @override
  String get hubSettingsChat => 'チャット';

  @override
  String get hubSettingsPhoneFiles => 'スマホのファイルにアクセス';

  @override
  String get hubSettingsPhoneFilesHint => 'AI がスマホのストレージを読み書きできます';

  @override
  String get hubSettingsVisualReplies => 'ビジュアル応答';

  @override
  String get hubSettingsVisualRepliesHint => 'グラフ、比較カード、タップ可能な選択肢';

  @override
  String get hubSettingsPhoneControl => 'スマホ操作';

  @override
  String get hubSettingsPreferences => '個人設定';

  @override
  String get hubSettingsAppearance => '外観';

  @override
  String get hubSettingsChatTextSize => 'チャットの文字サイズ';

  @override
  String get hubSettingsChatFollowWindow => '会話の幅をウィンドウに合わせる';

  @override
  String get hubSettingsChatFollowWindowHint => 'ネイティブの会話でメッセージと入力欄をチャット領域の幅に合わせます。';

  @override
  String get hubSettingsAssistantAvatarSize => 'アシスタントのアイコンサイズ';

  @override
  String get hubSettingsAssistantAvatarLocal => 'この端末の全テーマにすぐ反映されます。テーマファイルには保存されません。';

  @override
  String get hubSettingsExpandProcessDetails => '思考とツールの詳細を自動展開';

  @override
  String get hubSettingsExpandProcessDetailsHint => '思考とツールの全文を表示';

  @override
  String get hubSettingsCollapseSteps => '完了後に過程を折りたたむ';

  @override
  String get hubSettingsWebPhoneLayoutHint => 'スマホ画面に合わせて Web 版を再配置します';

  @override
  String get hubSettingsEngine => 'ローカルエンジン';

  @override
  String get hubSettingsProviders => 'モデル';

  @override
  String get hubSettingsShareConfig => '設定を共有';

  @override
  String get hubSettingsAllFeatures => 'すべての機能';

  @override
  String get hubSettingsCommunity => 'コミュニティ';

  @override
  String get hubSettingsLicenses => 'オープンソースライセンス';

  @override
  String get hubSettingsAccount => 'DeepSeek アカウント';

  @override
  String get hubSettingsSigningIn => 'ログイン中…';

  @override
  String get hubSettingsInvalidKey => 'キーが無効なため残高を確認できません';

  @override
  String get hubSettingsNoApiKey => 'APIキー未設定';

  @override
  String get hubSettingsApiKeyHint => 'キーを入力するとチャットを始められます';

  @override
  String get hubSettingsSignInAccount => 'DeepSeek アカウントにログイン';

  @override
  String get hubSettingsOrApiKey => 'または APIキーを入力';

  @override
  String get hubPluginShare => 'プラグインを共有';

  @override
  String get hubPluginDetails => 'プラグイン詳細';

  @override
  String get hubPluginFeatured => '編集部おすすめ';

  @override
  String get hubPluginWebOnly => 'Web 版専用';

  @override
  String get hubPluginStars => 'スター';

  @override
  String get hubPluginSource => 'ソース';

  @override
  String get hubPluginInstalledVersion => 'インストール済みバージョン';

  @override
  String get hubPluginRequiresDsh => '必要な DSH';

  @override
  String get hubPluginPackageName => 'パッケージ名';

  @override
  String get hubPluginHomepage => 'ホームページ';

  @override
  String get hubPluginRepository => 'リポジトリ';

  @override
  String get hubPluginManageTitle => 'プラグイン管理';

  @override
  String get hubPluginManage => '管理';

  @override
  String get hubPluginSafeModeInstall => 'セーフモードではインストールできません';

  @override
  String get hubPluginInstallCommand => 'インストールコマンドを取得';

  @override
  String get hubPluginInstallComputer => 'パソコンでインストール';

  @override
  String get hubPluginInstalling => 'インストール中…';

  @override
  String get hubPluginAllowBuilds => 'ビルドスクリプトを許可して再試行';

  @override
  String get hubPluginRetryInstall => 'インストールを再試行';

  @override
  String get hubPluginOfficial => 'DSH 公式';

  @override
  String get hubPluginNotLoaded => '正常に読み込まれませんでした';

  @override
  String get hubPluginComponents => 'コンポーネント';

  @override
  String get hubPluginSafeModeRemove => 'セーフモードではアンインストールできません';

  @override
  String get hubPluginRemoveCommand => 'アンインストールコマンドを取得';

  @override
  String get hubPluginRemoveComputer => 'パソコンでアンインストール';

  @override
  String get hubPluginUninstall => 'アンインストール';

  @override
  String hubSessionTurns(int count) {
    return '全 $countターン';
  }

  @override
  String hubSessionTurnsRunning(int count) {
    return '全 $countターン · 実行中';
  }

  @override
  String hubSessionStepCount(int count) {
    return '$countステップ';
  }

  @override
  String hubSessionWaitTime(String duration) {
    return '待機 $duration';
  }

  @override
  String hubSessionTurn(int turn) {
    return '第 $turnターン';
  }

  @override
  String hubSessionFileCount(int count) {
    return '$count個のファイルを変更';
  }

  @override
  String hubSessionEditCount(int count) {
    return '$count回編集';
  }

  @override
  String hubSessionTurnOf(int turn, int total) {
    return '第 $turn / $totalターン';
  }

  @override
  String hubSessionCacheHit(String percent) {
    return 'キャッシュ $percent';
  }

  @override
  String get hubSessionBlocked => 'ブロック中';

  @override
  String hubSessionBlockedReason(String reason) {
    return 'ブロック中：$reason';
  }

  @override
  String hubSessionTodoSemantics(String content, String status) {
    return '$content、$status';
  }

  @override
  String get hubSettingsStorageBody => 'AI が写真・ダウンロード・ドキュメントなどのスマホのファイルを読み書きできるようになります。エンジンが一度再起動します。';

  @override
  String hubSettingsBalance(String amount) {
    return '残高 $amount';
  }

  @override
  String hubSettingsBalanceLow(String amount) {
    return '残高 $amount · 残高不足';
  }

  @override
  String hubSettingsAccountSemantics(String title, String subtitle) {
    return 'アカウント：$title、$subtitle';
  }

  @override
  String hubSettingsHostSemantics(String name, String status) {
    return 'リモートホスト：$name、$status';
  }

  @override
  String get hubSettingsApiKey => 'DeepSeek APIキー';

  @override
  String hubPluginBrowserFailed(String address) {
    return 'ブラウザを開けませんでした。手動で $address にアクセスしてください';
  }

  @override
  String hubPluginYearMonth(int year, String month) {
    return '$year年$month月';
  }

  @override
  String hubPluginUpdateTo(String version) {
    return '$version に更新';
  }

  @override
  String hubPluginInstallOn(String host) {
    return '$host にインストール';
  }

  @override
  String hubPluginComponentCount(int count) {
    return '$count個';
  }

  @override
  String get hubPluginComponentSeparator => '、';

  @override
  String get hubGroupAi => 'AI';

  @override
  String get hubGroupCapabilities => '機能';

  @override
  String get hubGroupGeneral => '一般';

  @override
  String get hubGroupHosts => 'ホスト';

  @override
  String get hubGroupHelp => 'ヘルプと情報';

  @override
  String get hubPersonalization => 'パーソナライズ';

  @override
  String get hubPersonalizationAboutYou => 'あなたについて';

  @override
  String get hubPersonalizationReplies => '応答スタイル';

  @override
  String get hubPersonalizationWorkStyle => '作業スタイル';

  @override
  String get hubPrivacy => 'プライバシーと共有';

  @override
  String get hubRecentsPreview => '最近使ったアプリでプレビューを隠す';

  @override
  String get hubRecentsPreviewHint => 'アプリ切り替え画面で内容を隠します';

  @override
  String get hubBackupTitle => 'アプリ設定のバックアップと復元';

  @override
  String get hubBackupInfo => 'テーマ・文字サイズ・チャット設定を含みます。会話とキーは含みません';

  @override
  String get hubBackupSsh => 'SSH の接続先も書き出す';

  @override
  String get hubBackupSshHint => 'アドレスとユーザー名は平文で保存されます';

  @override
  String get hubBackupSave => 'ファイルに書き出す';

  @override
  String get hubBackupOpen => 'ファイルから復元';

  @override
  String get hubBackupRestore => '設定を復元';

  @override
  String get hubBackupRestoreTitle => '現在の設定をバックアップで置き換えますか？';

  @override
  String get hubBackupConfirm => 'テーマ・文字サイズ・チャット設定が置き換わります。';

  @override
  String get hubBackupHosts => '次のホストも追加します（既存のものは変わりません）：';

  @override
  String get hubBackupInvalid => 'DSH Go の設定バックアップではありません。別のファイルを選んでください';

  @override
  String get hubBackupFailed => '一部の設定を復元できませんでした。もう一度お試しください。';

  @override
  String get hubBackupSaved => 'アプリ設定を復元しました';

  @override
  String get hubPrivacySharing => '共有';

  @override
  String get hubInterfaceHome => 'ホーム';

  @override
  String get hubInterfaceWebHint => 'DSH 公式 Web 版';

  @override
  String get hubInterfaceOpenWeb => 'Web 版を開く';

  @override
  String get hubInterfacePhoneLayout => 'スマホレイアウト';

  @override
  String get hubTableTint => 'テーブルの背景色';

  @override
  String get hubTableTintFollow => 'テーマに合わせる';

  @override
  String get hubTableTintFill => '全体を着色';

  @override
  String get hubTableTintNone => '背景色なし';

  @override
  String get hubTableTintFillHint => '行ごとに淡く色分けし、長い表を見やすくします';

  @override
  String get hubTableTintFollowHint => 'ヘッダーのみ淡く着色し、本文は通常表示に合わせます';

  @override
  String get hubTableTintNoneHint => '罫線のみの最もシンプルな表示';

  @override
  String get hubAbout => 'DSH Go について';

  @override
  String get hubAboutContributors => 'プロジェクトの貢献者';

  @override
  String get hubAboutProjectLicense => 'ライセンスと素材';

  @override
  String get hubAboutProjectLicenseHint => '本体は AGPL-3.0、SDK とサンプルは MIT';

  @override
  String get hubAboutAuthor => 'DSH Go 原作者';

  @override
  String get hubAboutWebsite => '個人サイト';

  @override
  String get hubAboutBilibili => 'Bilibili プロフィール';

  @override
  String get hubAboutX => 'X プロフィール';

  @override
  String get hubAboutGithub => 'GitHub プロフィール';

  @override
  String get hubAboutNewVersion => '新バージョンあり';

  @override
  String get hubValueSet => '設定済み';

  @override
  String get hubValueOff => 'オフ';

  @override
  String get hubValueOneStep => 'あと1歩';

  @override
  String get hubValueAllowed => '許可済み';

  @override
  String get hubValueNeedsSetup => '要設定';

  @override
  String hubValueHosts(int count) {
    return '$count台';
  }

  @override
  String hubValuePlugins(int count) {
    return '$count個';
  }

  @override
  String get hubEngineStartup => '起動';

  @override
  String get hubThemeLightDark => 'ライト / ダーク';

  @override
  String get hubAssistantStyle => 'アシスタントの返信スタイル';

  @override
  String get hubAssistantStyleHint => 'デフォルトテーマ用';

  @override
  String get hubAssistantPlain => '枠なし';

  @override
  String get hubAssistantCard => 'カード';

  @override
  String get hubAssistantLeftRule => '左縦線';

  @override
  String get searchKwAssistantStyle => '返信,吹き出し,枠線,カード,縦線,レイアウト';

  @override
  String get hubPermissionPhone => 'スマホ';

  @override
  String get hubPermissionPhoneConfirm => 'スマホ操作の確認';

  @override
  String get hubStartNewChat => '起動時に新しいチャットを開く';

  @override
  String get hubStartNewChatHint => '起動のたびに新しいチャットから始めます';

  @override
  String get hubQueueDuringTurn => '生成中は送信をキューに追加';

  @override
  String get hubQueueDuringTurnHint => '現在の応答後に送信。送信ボタンの長押しで今回だけ切り替え';

  @override
  String get hubHardwareEnterSends => '外付けキーボードの Enter で送信';

  @override
  String get hubHardwareEnterSendsHint => '物理キーボード用。Shift+Enter で改行';

  @override
  String get hubQuickPanel => '左スワイプショートカット';

  @override
  String get hubQuickPanelSwipe => '左スワイプで開く';

  @override
  String get hubQuickPanelSwipeHint => 'チャットで右から左へスワイプ';

  @override
  String get hubQuickPanelItems => '表示する項目';

  @override
  String get hubQuickPanelItemsNone => '項目が選択されていないため、左スワイプしても開きません';

  @override
  String get hubDrawerFeaturesButton => '「すべての機能」ボタンを表示';

  @override
  String get hubDrawerFeaturesButtonHint => '非表示にすると、設定から「すべての機能」を直接開けます。';

  @override
  String get hubDrawerSmallGroupIcons => 'グループのアイコンを小さくする';

  @override
  String get hubDrawerSmallGroupIconsHint => 'ピン留め・フォルダ・プロジェクトのアイコンを小さく';

  @override
  String easterEggKnockHint(int remaining) {
    return 'あと $remaining回ノック';
  }

  @override
  String easterEggKeepsakePill(int unlocked, int total) {
    return 'コレクション $unlocked/$total';
  }

  @override
  String get easterEggTicketEyebrow => 'DEEP-SEA SONAR · 秘密のチャンネル';

  @override
  String get easterEggTicketTitle => '煙突の底の隠し扉をノックしました';

  @override
  String get easterEggTicketBody => 'ここまでタップしてくれてありがとう。この小さな飛び魚が、あなたのひらめきを形にするお供になりますように。';

  @override
  String get easterEggTicketFirstEcho => '出会いの日';

  @override
  String get easterEggTicketHull => '航海バージョン';

  @override
  String get easterEggTicketBadges => '解放した記念品';

  @override
  String get easterEggOpenCabinet => '深海コレクションを開く';

  @override
  String get easterEggKeepTicket => '乗船券をしまう';

  @override
  String get easterEggCabinetTitle => '深海コレクション';

  @override
  String get easterEggCabinetSubtitle => '航海の途中に散らばるささやかな証。いつかトビウオの名刺にも飾られます';

  @override
  String get easterEggViewTicket => '記念乗船券をもう一度見る';

  @override
  String get easterEggBadgeUnlit => '未解放';

  @override
  String get easterEggBadgeKnockerTitle => '煙突をノックした人';

  @override
  String get easterEggBadgeKnockerDesc => '作者名を10回ノックして、煙突の奥からのこだまを聴いた';

  @override
  String get easterEggBadgeNightTitle => '夜更けの航海者';

  @override
  String get easterEggBadgeNightDesc => '静まり返った深夜の時間帯にも、深海と周波数を合わせていた';

  @override
  String get easterEggBadgeNightHint => 'ヒント：深夜 0:00〜5:00 のあいだにここを訪れる';

  @override
  String get easterEggBadgeCabinTitle => 'ルームの親友';

  @override
  String get easterEggBadgeCabinDesc => 'コンパニオンルームに住人が増え、秘密を分け合える相手ができた';

  @override
  String get easterEggBadgeCabinHint => 'ヒント：「コンパニオンルーム」に誰かを招いて、話を聞いてみる';

  @override
  String get easterEggBadgeVoyagerTitle => '遠洋の来訪者';

  @override
  String get easterEggBadgeVoyagerDesc => 'chimneys.ai の岸辺を訪れたか、遠くのホストと結ばれた';

  @override
  String get easterEggBadgeVoyagerHint => 'ヒント：chimneys.ai を訪れるか、リモートホストに接続';

  @override
  String get easterEggBadgeWorkshopTitle => 'ワークショップの作り手';

  @override
  String get easterEggBadgeWorkshopDesc => 'あなたの作品がワークショップに並び、他の船長たちのもとへ届いた';

  @override
  String get easterEggBadgeWorkshopHint => 'ヒント：ワークショップで作品を公開';

  @override
  String get stargazerBadgeTitle => '星海の同行者';

  @override
  String stargazerBadgeDesc(String login) {
    return 'GitHub で DSH Go に Star を灯した · @$login を刻印済み';
  }

  @override
  String get stargazerBadgeHint => 'ヒント：「このアプリについて」で GitHub Star を点灯';

  @override
  String get stargazerSignInTitle => 'GitHub に接続して Star を認証';

  @override
  String get stargazerSignInLead => '公開プロフィールと Star の状態だけを読み取ります';

  @override
  String stargazerChecking(String login) {
    return '@$login の Star を確認中…';
  }

  @override
  String stargazerNotYetStarred(String login) {
    return '@$login はまだ Star していません。Star した後、もう一度確認してください。';
  }

  @override
  String get stargazerVerifyAgain => 'Star をつけたので再認証';

  @override
  String get stargazerNetworkError => 'GitHub に接続できません。後で再試行してください';

  @override
  String get stargazerUnconfigured => 'このビルドでは確認できません。リリース版をお使いください';

  @override
  String get whaleIslandTitle => 'クジラ島 · 3D ジオラマ';

  @override
  String whaleIslandNumberedTitle(int serialNo) {
    return '第 $serialNo号クジラ島';
  }

  @override
  String get whaleIslandCardLitPendingSubtitle => '暖かな灯りが点きました · 固有の島番号を同期して受け取りましょう';

  @override
  String get whaleIslandOneTapStarCta => 'GitHub で Star をつけて専用のクジラ島を受け取る';

  @override
  String whaleIslandVerifyNowSignedIn(String login) {
    return 'Star 済みですか？ @$login を今すぐ認証';
  }

  @override
  String get whaleIslandVerifyNowConnect => 'Star 済みですか？ GitHub に接続して受け取る';

  @override
  String get whaleIslandReturnGuideSignedIn => 'Star して戻ると、自動で確認します';

  @override
  String get whaleIslandReturnGuideSignIn => 'Star して戻り、GitHub に接続すると受け取れます';

  @override
  String whaleIslandDaysTogether(int days) {
    return '一緒に過ごして $days日';
  }

  @override
  String get whaleIslandMoodNight => '深夜';

  @override
  String get whaleIslandMoodSunset => '夕暮れ';

  @override
  String get whaleIslandMoodMorning => '早朝';

  @override
  String get whaleIslandCamOverview => '全景';

  @override
  String get whaleIslandCamWhale => 'クジラ';

  @override
  String get whaleIslandCamPlaque => 'プレート';

  @override
  String get whaleIslandSyncNumber => '島番号を同期';

  @override
  String get whaleIslandSyncingNumber => 'グローバル島番号を取得中…';

  @override
  String get whaleIslandClaimSyncError => 'Star は確認済みですが、番号はまだです。後で番号を同期してください。';

  @override
  String get whaleIslandClaimUnauthorized => 'GitHub のログインが切れました。再接続してから同期してください';

  @override
  String get whaleIslandStageLoading => '3D クジラ島の灯りを点けています…';

  @override
  String get whaleIslandStaticPreview => 'このバージョンでは3D表示に対応していないため、静止画でプレビューします。';

  @override
  String get whaleIslandStageWebView => '3D の島を表示するには、システムの WebView を更新してください';

  @override
  String get whaleIslandStageWebGl => 'この端末は WebGL 2 非対応のため、3D の島を表示できません';

  @override
  String get whaleIslandStageTimeout => '3D クジラ島の読み込みがタイムアウトしました。もう一度お試しください。';

  @override
  String get whaleIslandStageUnavailable => '現在 3D クジラ島を読み込めません。しばらくしてからお試しください。';

  @override
  String get whaleIslandZeroScopeNote => '書き込み権限なし · 公開 Star 状態のみ確認';

  @override
  String whaleIslandUnlockCelebration(int serialNo) {
    return 'おかえりなさい、第 $serialNo号クジラ島のオーナー';
  }

  @override
  String whaleIslandStatsScarcity(int claimed, String nextSerial) {
    return '$claimed人の星見者が入島済み · 次の番号 NO. $nextSerial';
  }

  @override
  String get whaleIslandSettingsEntryTitle => 'クジラ島 · 専用 3D キャビン';

  @override
  String get whaleIslandSettingsEntryUnlit => 'Star で専用番号を受け取る';

  @override
  String get whaleIslandEntryValueUnlit => 'Star で受取';

  @override
  String whaleIslandSettingsEntryLit(int serial) {
    return '第 $serial号クジラ島 · 360° ジオラマへ';
  }

  @override
  String get whaleIslandStarPromptCardTitle => 'Star を灯して、世界に1つの 3D 小屋を受け取ろう';

  @override
  String get whaleIslandStarPromptCardSub => '829,440通りの組み合わせ · 専用エンボス番号プレート';

  @override
  String get whaleIslandStarPromptPreviewBtn => '3D 小屋を先に覗く';

  @override
  String get whaleIslandPosterBtn => 'カード';

  @override
  String get whaleIslandPosterTitle => 'クジラ島カード';

  @override
  String get whaleIslandPosterSave => '写真に保存';

  @override
  String get whaleIslandPosterShare => 'カードを共有';

  @override
  String get whaleIslandPosterSaved => '写真に保存しました';

  @override
  String get whaleIslandPosterSaveFailed => '保存できませんでした。システム共有をお試しください';

  @override
  String get whaleIslandPosterUnlitHint => 'Star を灯して専用番号を受け取る';

  @override
  String get whaleIslandCardUnnumbered => 'クジラ島 · 番号未発行';

  @override
  String get whaleIslandCardPalette => 'カード配色';

  @override
  String get whaleIslandCardVerseCreamStudio => '午後の光がキャンバスに落ちて、\n急ぐものは何もない。';

  @override
  String get whaleIslandCardVerseMidnightGalaxy => '夜が更けても、\n星も灯りもまだ起きている。';

  @override
  String get whaleIslandCardVerseForestLetter => '手紙を書きかけているうちに、\n窓の外の木々がまた少し青くなった。';

  @override
  String get whaleIslandCardVerseSunsetAmber => '陽が沈むころ、\n小さな部屋に灯りがともった。';

  @override
  String get whaleIslandCardVerseDeepseaCabin => 'キャビンの外は深い海、\n中にはあたたかな灯り。';

  @override
  String get whaleIslandCardVerseSakuraLoft => 'お茶がぬるくなっても、\n花びらはまだ舞っている。';

  @override
  String get themeApplyFontToUiAndTavern => '画面とタバーンにもこのフォントを使う';

  @override
  String get hubSessionJumpByTurn => 'ターン番号で移動';

  @override
  String get hubSessionTurnNotFound => 'このターンの質問が見つかりません';

  @override
  String get themeFontBudget => 'フォントと画像は合計 32 MiB まで';

  @override
  String get hubStopOnTaskRemoval => '履歴から消すと端末のエンジンを停止';

  @override
  String get hubStopOnTaskRemovalHint => 'アプリを履歴から消すと、端末上のタスクを中断します';

  @override
  String get hubRecentsTask => '最近使ったアプリに表示しない';

  @override
  String get hubRecentsTaskHint => '履歴に表示しません。ホーム画面か通知から開けます';

  @override
  String get hubDetailPanelStart => '右側のチャット詳細';

  @override
  String get hubDetailPanelStartHint => '横幅の広い画面でチャットを開くときに適用されます。開いた後も手動で切り替えられます。';

  @override
  String get hubPanelRemember => '前回の状態';

  @override
  String get hubSettingsLiveProcessCount => '生成中に表示するステップ数';

  @override
  String get hubSettingsLiveProcessCountHint => '古いステップは1行にまとめます。0 は進行中のみ';

  @override
  String get hubSettingsHideInlineThinking => '会話内の思考を非表示';

  @override
  String get hubSettingsHideInlineThinkingHint => '本文・ツール・承認だけを表示';

  @override
  String get hubSettingsThinkingHiddenByHost => 'ホスト側で思考を非表示にしているため、ここでは表示できません';

  @override
  String get hubSessionSearchLoaded => '読み込み済みのメッセージを検索';

  @override
  String get hubSessionSearchLoadedEmpty => '読み込み済みの質問と回答に一致するものはありません。';

  @override
  String get hubCompactColumns => '小さな画面でも並べて表示';

  @override
  String get hubCompactColumnsHint => '幅があれば、チャット一覧を左に表示します';

  @override
  String get hubMobileWebEnterSends => 'モバイルウェブ画面で Enter で送信';

  @override
  String get hubMobileWebEnterSendsHint => '改行は Shift+Enter';

  @override
  String get hubHideReplyFork => '「分岐」をその他のメニューに移す';

  @override
  String get hubHideReplyRegenerate => '「再生成」をその他のメニューに移す';

  @override
  String get hubSessionQuestionIndex => '質問一覧';

  @override
  String get iosSaveToFiles => '「ファイル」に保存';

  @override
  String get iosFilesFolderHint => '「ファイル」アプリのDSH Goフォルダ';

  @override
  String get iosSavingToFiles => '「ファイル」に保存中…';

  @override
  String get iosCommandExportDescription => 'このチャットの全履歴をZIPにまとめ、共有または「ファイル」に保存します';

  @override
  String get iosEnableBanners => 'バナーが表示されない場合は、システム設定で「バナー」をオンにしてください';

  @override
  String get iosNotificationSettingsFailed => 'システム設定を開けませんでした。「設定 → DSH Go → 通知」でオンにしてください';

  @override
  String get iosRemoteAlertsRequirement => 'リモートホストの通知はアプリを開いている間だけ。ローカルのタスクはバックグラウンドで続けられます';

  @override
  String get iosVoiceSystemHint => 'システムの音声認識を使用します';

  @override
  String get iosVoiceAllowSystem => 'システム設定で音声認識を許可してください';

  @override
  String get iosPluginsPermissionLocalThirdParty => 'このサードパーティ製プラグインは、ワークスペース外でもファイルの変更、コマンドの実行、API キーの読み取りができます。';

  @override
  String get iosPluginsPermissionLocalTrusted => 'プラグインは、ワークスペース外でもファイルの変更、コマンドの実行、API キーの読み取りができます。信頼できるものだけを入れてください。';

  @override
  String get iosIconChanged => 'アプリアイコンを変更しました';

  @override
  String get iosPhotosDenied => '写真へのアクセス権限がないため保存できませんでした';

  @override
  String get iosRelocationOriginUnavailable => '一部の古いチャットの元フォルダが見つかりません。内容は残っていますが、今は続けられません。';

  @override
  String get iosRelocationSessionIsolated => '一部のチャットを移行できませんでした。元のファイルは残っています。「診断」から書き出せます。';

  @override
  String get iosAccessSubtitle => '各機能に必要なiOSのシステム権限';

  @override
  String get iosLinuxTitle => 'Linux環境';

  @override
  String get iosLinuxIntro => 'インストール後にエンジンを再起動すると、コマンドは Linux で実行されます。アクセスできるのはワークスペースと一時フォルダだけです。';

  @override
  String get iosLinuxInstall => 'Linux環境をインストール';

  @override
  String get iosLinuxDownloadSize => '約 4 MB';

  @override
  String get iosLinuxDownloading => 'ダウンロード中';

  @override
  String get iosLinuxVerifying => '検証中';

  @override
  String get iosLinuxExtracting => '展開中';

  @override
  String get iosLinuxFinishing => 'まもなく完了';

  @override
  String get iosLinuxSystem => 'システム';

  @override
  String get iosLinuxStorage => '使用容量';

  @override
  String get iosLinuxUninstall => 'Linux環境をアンインストール';

  @override
  String get iosLinuxUninstallBody => '中にインストールしたソフトも削除されます。ワークスペースのファイルは残ります。';

  @override
  String get iosLinuxUninstallConfirm => 'アンインストール';

  @override
  String get iosLinuxUninstalling => 'アンインストール中…';

  @override
  String get iosLinuxRestartEngine => 'インストールしました。コマンドで使うにはローカルエンジンを再起動してください。';

  @override
  String get iosLinuxErrorNetwork => 'ダウンロードに失敗しました。ネットワークを確認してもう一度お試しください。';

  @override
  String get iosLinuxErrorDamaged => 'ダウンロードが不完全だったため破棄しました。もう一度お試しください。';

  @override
  String get iosLinuxErrorNoSpace => 'この端末のストレージ空き容量が不足しています。';

  @override
  String get iosLinuxErrorInUse => 'Linux環境が使用中のため、アンインストールするにはアプリを開き直してください。';

  @override
  String get iosLinuxErrorOther => '完了できませんでした。もう一度お試しください。';

  @override
  String get iosLinuxState => '状態';

  @override
  String get iosLinuxStatePaused => '一時停止中';

  @override
  String get iosLinuxSuspendedBody => '前回終了時に Linux のコマンドが実行中で、クラッシュの原因になった可能性があるため、一時停止しました。必要なときに再開できます。';

  @override
  String get iosLinuxResume => 'Linux環境を再度有効にする';

  @override
  String get iosLinuxResumed => '再度有効にしました。コマンドで使うにはローカルエンジンを再起動してください。';

  @override
  String get iosLinuxErrorBusy => 'Linux環境がまだ使用中です。コマンド終了後に再試行するか、アプリを開き直してください。';

  @override
  String get iosPhoneLinkTitle => '端末内接続';

  @override
  String get iosPhoneLinkIntro =>
      'この iPhone の開発者サービスで画面の読み取りとタップを行います。PC は不要です。先にデベロッパモードをオンにし、ループバック VPN を接続してください。許可はタスクごとに1回、最大30分です。';

  @override
  String get iosPhoneLinkUnavailable => 'iOS 17以降が必要です。';

  @override
  String get iosPhoneLinkStepPairing => 'ペアリング認証情報をインポート';

  @override
  String get iosPhoneLinkPairingHint => 'MacまたはWindows PCで作成したリモートペアリングファイル（.plist）';

  @override
  String get iosPhoneLinkPairingDevice => 'このiPhoneに保存済み';

  @override
  String get iosPhoneLinkPairingSession => '今回のみ使用（アプリ終了時に消去）';

  @override
  String get iosPhoneLinkPairingLocked => '保存済みの認証情報を読み込むにはロックを解除してください';

  @override
  String get iosPhoneLinkPairingUnreadable => '保存済みの認証情報を読み込めません。もう一度インポートしてください。';

  @override
  String get iosPhoneLinkImport => 'インポート';

  @override
  String get iosPhoneLinkReplace => '差し替え';

  @override
  String get iosPhoneLinkLegacy => '旧バージョンのペアリングファイルが見つかりました';

  @override
  String get iosPhoneLinkLegacyHint => '移行後に古いファイルは削除されます。移行前は使われません';

  @override
  String get iosPhoneLinkMigrate => '移行';

  @override
  String get iosPhoneLinkStepEnable => '開発者接続をオンにする';

  @override
  String get iosPhoneLinkEnableHint => 'オフにすると、実行中のタスクはすぐに停止します';

  @override
  String get iosPhoneLinkStepCheck => '接続を確認';

  @override
  String get iosPhoneLinkCheckHint => 'VPN・ペアリング・開発者サービスがすべて疎通しているか確認します';

  @override
  String get iosPhoneLinkCheck => '確認';

  @override
  String get iosPhoneLinkChecked => '前回のチェックは正常でした';

  @override
  String get iosPhoneLinkReadOnly => '前回のチェックは正常。タップ、スクロール、入力には XCTest 拡張が必要です';

  @override
  String get iosPhoneLinkErrorServices => '開発者サービスがこの接続に対応していません。XCTest 拡張を使うか、手動で操作してください。';

  @override
  String get iosPhoneLinkDdi => 'デベロッパディスクイメージ';

  @override
  String get iosPhoneLinkDdiHint => '約17 MB。一部の機能に必要です。サードパーティのミラー（Apple 公式ではありません）から取得し、検証します。';

  @override
  String get iosPhoneLinkDdiPrepare => '準備';

  @override
  String get iosPhoneLinkDdiMount => 'マウント';

  @override
  String get iosPhoneLinkDdiMounted => 'マウント済み';

  @override
  String get iosPhoneLinkDdiMountedHint => 'このiPhoneにデベロッパディスクイメージがマウントされているため、再ダウンロード不要です。';

  @override
  String get iosPhoneLinkDdiCachedHint => 'ダウンロード済み。ループバック VPN を接続して「マウント」をタップ';

  @override
  String get iosPhoneLinkDdiDownloadOnly => '先にイメージをキャッシュ保存';

  @override
  String get iosPhoneLinkDdiDownloadOnlyHint => 'GitHub に接続できるネットワークでダウンロードし、ループバック VPN でマウントします';

  @override
  String get iosPhoneLinkDdiDownload => 'ダウンロード';

  @override
  String get iosPhoneLinkWorking => '処理中…';

  @override
  String iosPhoneLinkDownloading(String done, String total) {
    return 'ダウンロード中 $done / $total';
  }

  @override
  String get iosPhoneLinkClear => 'ペアリング認証情報を消去';

  @override
  String get iosPhoneLinkClearHint => '開発者接続もオフになります。PC や「ファイル」の元ファイルはご自身で削除してください。';

  @override
  String get iosPhoneLinkClearConfirm => 'ペアリング認証情報を消去しますか？';

  @override
  String get iosPhoneLinkEnhanceTitle => '任意拡張';

  @override
  String get iosPhoneLinkXctest => 'XCTest拡張';

  @override
  String get iosPhoneLinkXctestHint => 'より多くの要素を読み取れます。PhoneRunner の別途インストールと署名が必要です。再ログインを求めたり利用を拒否したりするアプリもあります。';

  @override
  String get iosPhoneLinkClipboardTitle => 'アプリに戻って元のクリップボードを復元';

  @override
  String get iosPhoneLinkClipboardHint => '入力にクリップボードを使いました。相手のアプリの貼り付けが終わってから復元してください。';

  @override
  String get iosPhoneLinkClipboardRestore => '復元';

  @override
  String get iosPhoneLinkClipboardOverwrite => '現在のクリップボードを上書きして復元';

  @override
  String get iosPhoneLinkClipboardDiscard => '退避した旧クリップボードを破棄';

  @override
  String get iosPhoneLinkErrorBusy => '別の準備が進行中です。「端末内接続」でキャンセルし、もう一度チェックしてください。';

  @override
  String get iosPhoneLinkErrorForeground => 'アプリを開き、端末のロックを解除した状態で操作してください。';

  @override
  String get iosPhoneLinkErrorPairingInvalid => 'このファイルは利用可能なリモートペアリング認証情報ではありません。';

  @override
  String get iosPhoneLinkErrorStorage => '保存できません。記憶するには、先に端末のパスコードを設定してください。';

  @override
  String get iosPhoneLinkErrorPairingRequired => '先にペアリング認証情報をインポートしてください。';

  @override
  String get iosPhoneLinkErrorTunnel =>
      '端末内サービスに接続できません。デベロッパモードと、VPN が 10.7.0.1 をこの iPhone に戻すことを確認してください。ネットワークを変えた場合は VPN を再接続してください。';

  @override
  String get iosSpeechCallEndNoRecognizer => '利用できる音声認識がありません。DeepSeek にログインするか、API キーまたは他のクラウド認識を設定してください。';

  @override
  String get iosSpeechCallEndNoRecognizerSignedIn => 'この接続ではログイン中のアカウントで音声認識できません。DeepSeek の API キーか他のクラウド認識を設定してください。';

  @override
  String get iosPhoneLinkErrorPairingRejected => 'このiPhoneがペアリング認証情報を受け入れませんでした。新しく作成してインポートし直してください。';

  @override
  String get iosPhoneLinkErrorDdiNeeded => 'デベロッパディスクイメージをマウントしてから、もう一度チェックしてください。';

  @override
  String get iosPhoneLinkErrorDdiDownload => 'イメージのダウンロードに失敗しました。ネットワークを確認して再試行してください。';

  @override
  String get iosPhoneLinkErrorDdiIntegrity => 'イメージの検証に失敗しました。再ダウンロードしてください。';

  @override
  String get iosPhoneLinkErrorDdiUnsupported => 'このiPhoneの機種またはiOSバージョンに対応するイメージがありません。';

  @override
  String get iosPhoneLinkErrorDdiMount => '開発者ディスクイメージをマウントできませんでした。';

  @override
  String get iosPhoneLinkErrorDdiPersonalization => 'イメージのパーソナライズに失敗しました。ネットワークを確認して再試行してください。';

  @override
  String get iosPhoneLinkErrorDdiPresent => '他のイメージが使用中です。置き換えは行いません。';

  @override
  String get iosPhoneLinkErrorMediaBusy => '別のメディア接続を終了して再試行してください。';

  @override
  String get iosPhoneLinkErrorClipboardChanged => 'その後別の内容がコピーされたため、復元しませんでした。';

  @override
  String get iosPhoneLinkFaulted => '前回の接続終了を確認できませんでした';

  @override
  String get iosPhoneLinkFaultedHint => '前の接続が終了していないため、新しい接続を保留しています。解消しない場合は、アプリを終了して開き直してください。';

  @override
  String iosPhoneLinkErrorOther(String code) {
    return '完了できませんでした（$code）。';
  }

  @override
  String get iosPetPipTitle => 'ペットのピクチャ・イン・ピクチャ';

  @override
  String get iosPetPipHint => 'ペットの小窓を表示すると、アプリがバックグラウンドで終了されにくくなります。スマホ操作には不要です。';

  @override
  String get iosPetPipRequired => '任意（デフォルトはオフ）';

  @override
  String get iosPetPipReady => '準備完了（スマホタスク開始時に表示）';

  @override
  String get iosPetPipKeepingAlive => 'バックグラウンドでアプリを継続稼働中';

  @override
  String get iosPetPipAlways => 'タスク終了後も表示を残す';

  @override
  String get iosPetPipStart => 'ピクチャ・イン・ピクチャを開始';

  @override
  String get iosPetPipStartHint => '自動で表示されない場合はここから開いてください';

  @override
  String get iosPetPipPaused => 'ピクチャ・イン・ピクチャからスマホタスクを一時停止しました';

  @override
  String get iosPetPipReview => '再開または停止';

  @override
  String get iosPetPipResume => '再開';

  @override
  String get iosPetPipChoosePet => 'ペットを選ぶ';

  @override
  String get iosPetPipErrorNoPet => '先にペットを1体選んでください';

  @override
  String get iosPetPipErrorUnsupported => 'この端末はピクチャ・イン・ピクチャに対応していません';

  @override
  String get iosPetPipErrorLocked => '画面ロックによりピクチャ・イン・ピクチャが停止しました';

  @override
  String get iosPetPipErrorAudio => '録音・通話・他の音声再生によりピクチャ・イン・ピクチャが停止しました';

  @override
  String get iosPetPipErrorPack => 'このペットの素材に問題があります。別のペットをお試しください。';

  @override
  String get iosPetPipErrorStart => 'ピクチャ・イン・ピクチャを開けませんでした';

  @override
  String get iosPetPipErrorClosed => 'ピクチャ・イン・ピクチャが閉じられました';

  @override
  String iosPetPipErrorOther(String code) {
    return 'ピクチャ・イン・ピクチャが停止しました（$code）';
  }

  @override
  String get iosPetPipChoosePetHint => 'ペット設定から1体選んでください';

  @override
  String get iosPetPipReopen => 'ピクチャ・イン・ピクチャを再準備';

  @override
  String get iosPhoneLinkPickerHelp => 'ペアリングファイルを選択できない場合';

  @override
  String get iosPhoneLinkPickerHelpBody =>
      '1. 「ファイル」で、ペアリングファイルを「この iPhone 内」または「この iPad 内」の DSH Go フォルダにコピー\n2. 名前を pairingFile.plist に変更\n3. ここに戻って「移行」をタップ\n\n移行が終わると、コピーは削除されます。';

  @override
  String get iosPhoneLinkVpnSetup => '10.7.0.1 をこの iPhone に戻す VPN を別途用意してください';

  @override
  String get iosPhoneLinkPeerReached => '端末内サービスに接続しましたが、ペアリングは未確認です。ロックを解除したまま、ペアリング情報を確認してください。';

  @override
  String get iosPhoneLinkPairingReached => 'ペアリングは正常ですが、開発者接続の準備ができていません。ロックを解除したまま、デベロッパモードを確認してください。';

  @override
  String get iosPhoneLinkPromptUnavailable => 'システム画面を開けませんでした。他のダイアログを閉じて、ここでもう一度お試しください。';

  @override
  String get iosPhoneLinkPreparationInterrupted => '本体接続の準備が中断されました。接続を再確認してください。';

  @override
  String get iosPhoneLinkCheckCopy => '書類内のコピーを確認';

  @override
  String get iosPhoneLinkCopyNotFound => 'pairingFile.plist が見つかりません。コピーの名前と保存先を確認してください。';

  @override
  String get iosLinuxUninstallTitle => 'Linux 環境をアンインストールしますか？';

  @override
  String get launchScreenTitle => '起動画面';

  @override
  String get launchPlayOnStartup => '起動時に再生';

  @override
  String get launchPlaybackOff => 'アプリを直接開きます。選んだ画面は保持されます';

  @override
  String get launchDefault => 'デフォルト';

  @override
  String get launchCustom => 'カスタム';

  @override
  String get launchFit => '表示方法';

  @override
  String get launchFitFill => '画面に合わせる';

  @override
  String get launchFitCenter => '中央に表示';

  @override
  String get launchFrame => '位置を調整';

  @override
  String get launchBackground => '背景色';

  @override
  String get launchBackdropAuto => '自動';

  @override
  String get launchBackdropEdge => '画像から取得';

  @override
  String get launchBackdropWhite => '白';

  @override
  String get launchBackdropBlack => '黒';

  @override
  String get launchSound => '音声を再生';

  @override
  String get launchSoundHint => '動画に含まれる音声を再生します。マナーモード・サイレント時は鳴りません';

  @override
  String get launchReplace => '画像または動画を変更';

  @override
  String get launchPreview => 'プレビュー';

  @override
  String get launchFooterPictures => '画像は8 MBまで。起動時に1回再生、クリックでスキップ';

  @override
  String get launchPickerUnavailable => 'ファイル選択画面を開けませんでした';

  @override
  String get launchFooter => '画像は8 MB、動画は30 MBまで。起動時に1回再生、タップでスキップ';

  @override
  String get launchChanged => '起動画面を変更しました';

  @override
  String launchChangedSize(String size) {
    return '起動画面を変更しました · $size';
  }

  @override
  String get launchTooLarge => '画像サイズが8 MBを超えています';

  @override
  String get launchOverLimit => 'ファイルサイズが30 MBを超えています';

  @override
  String get launchUnsupported => 'PNG、JPEG、WebP、GIF、MP4に対応しています';

  @override
  String get launchUnreadable => 'このファイルを読み込めませんでした';

  @override
  String get launchUnavailable => 'アルバムを開けませんでした';

  @override
  String get launchBroken => '読み込めません';

  @override
  String get iconShortcutRow => '画像ショートカット';

  @override
  String get iconShortcutRowSubtitle => '好きな画像でホーム画面にアイコンを配置';

  @override
  String get iconShortcutPick => '画像を選択';

  @override
  String get iconShortcutChange => '別の画像を選ぶ';

  @override
  String get iconShortcutHint => 'ドラッグまたはピンチで調整';

  @override
  String get iconShortcutName => '名前';

  @override
  String get iconShortcutAdd => 'ホーム画面に追加';

  @override
  String get iconShortcutChatAdd => 'ホーム画面に画像ショートカットを追加';

  @override
  String get iconShortcutChatNote => 'タップするとこの会話を開きます。もう一度追加すると画像が更新されます。';

  @override
  String get iconShortcutChatUnavailable => '現在この会話を開けません。会話一覧からもう一度お試しください。';

  @override
  String get iconShortcutChatUpdated => 'ホーム画面のショートカットを更新しました';

  @override
  String get iconShortcutNote => '別のショートカットを追加します。アプリアイコンは変わりません';

  @override
  String get iconShortcutAdded => 'ホーム画面に追加しました';

  @override
  String get iconShortcutConfirm => '表示されたダイアログで確認してください';

  @override
  String get iconShortcutNoDialog => 'ダイアログが出ない場合は、システム設定でDSH Goにホーム画面ショートカットの作成を許可してください';

  @override
  String get iconShortcutSettings => '設定を開く';

  @override
  String get iconShortcutUnsupported => 'このホーム画面はショートカット追加に対応していません';

  @override
  String get iconShortcutFailed => '追加できませんでした。しばらくしてから再試行してください。';

  @override
  String get searchKwLaunchScreen => '起動画面,スプラッシュ,起動アニメーション,起動音声,起動動画';

  @override
  String get searchKwIconShortcut => 'ショートカット,カスタムアイコン,ホーム画面画像,アイコン変更';

  @override
  String get iconShortcutUseCurrent => '現在のアプリアイコンを使う';

  @override
  String get launchRefreshStatus => 'エンジンの状態を再確認';

  @override
  String get launchWaitingSettings => '設定を読み込んでいます。時間がかかる場合はアプリを開き直してください。';

  @override
  String get linuxTitle => 'Linux環境';

  @override
  String get linuxSubtitle => 'スマホ内でgh、Python、gitなどのコマンドラインツールを実行';

  @override
  String get linuxSwitch => 'Linuxを有効にする';

  @override
  String get linuxStatus => '状態';

  @override
  String get linuxFirstHint => '初回は約3.5 MB をダウンロードし、1〜2分かかります';

  @override
  String get linuxMemoryNote => 'メモリを 100 MB 以上使います。オフにした後、再びオンにするにはアプリを開き直してください。';

  @override
  String get linuxStateOn => 'オン';

  @override
  String get linuxStateOff => 'オフ';

  @override
  String get linuxStateInstalling => '準備中';

  @override
  String get linuxStateStopping => '停止中';

  @override
  String get linuxStateFailed => 'エラー';

  @override
  String get linuxStateUnavailable => '利用不可';

  @override
  String get linuxStageDownload => 'ベースシステムをダウンロード';

  @override
  String get linuxStageDisk => 'ディスクを準備';

  @override
  String get linuxStageBoot => '起動';

  @override
  String get linuxStageTools => 'ツールをインストール';

  @override
  String get linuxEngineOffline => 'ローカルエンジンが起動していません。エンジンを起動してからLinuxを有効にしてください。';

  @override
  String get linuxRequestFailed => 'エンジンと通信できませんでした。しばらくしてから再試行してください。';

  @override
  String get linuxAssetsUnavailable => 'このパッケージには Linux が含まれていません。含まれる版を使ってください。';

  @override
  String get linuxRestartRequired => 'Linuxは停止しました。再度有効にするにはアプリを開き直してください。';

  @override
  String get linuxReopenApp => 'アプリを開き直す';

  @override
  String get linuxReopenFailed => '自動で開き直せませんでした。アプリを手動で終了してから開き直してください。';

  @override
  String linuxErrorWithCode(String code) {
    return '有効にできませんでした：$code';
  }

  @override
  String get linuxReinstall => 'Linuxを再インストール';

  @override
  String get linuxReinstallHint => 'Linux内のデータをすべて削除し、次回有効時に新規インストールします';

  @override
  String get linuxReinstallAfterRestart => '再インストールするには、アプリを終了して開き直してください';

  @override
  String get linuxReinstallTitle => 'Linuxを再インストールしますか？';

  @override
  String get linuxReinstallBody => 'Linux 内のソフト、ファイル、ログイン状態を完全に削除します。元に戻せません。チャットのワークスペースには影響しません。';

  @override
  String linuxRetainedRefused(String code) {
    return '以前の Linux データはこのバージョンと互換性がありません。「Linux を再インストール」で消去してからオンにしてください。（$code）';
  }

  @override
  String get linuxReinstallRestart => 'Linux のデータが使用中の可能性があります。アプリを終了して開き直してから、再インストールしてください。';

  @override
  String linuxReinstallFailed(String code) {
    return '再インストールできませんでした：$code';
  }

  @override
  String get linuxProxyTitle => 'ネットワークプロキシ';

  @override
  String get linuxProxyFooter => 'Linux 内のコマンドにのみ適用。中国国内のミラーは直接接続します。';

  @override
  String get linuxProxyMode => '方式';

  @override
  String get linuxProxyInherit => 'アプリに従う';

  @override
  String get linuxProxyDirect => 'プロキシなし';

  @override
  String get linuxProxyManual => '手動';

  @override
  String get linuxProxyHttp => 'HTTPプロキシ';

  @override
  String get linuxProxyHttps => 'HTTPSプロキシ';

  @override
  String get linuxProxyNoProxy => 'プロキシ除外アドレス';

  @override
  String get linuxProxyUnset => '未設定';

  @override
  String get linuxProxySameAsHttp => 'HTTPと同じ';

  @override
  String get linuxProxyLoopbackNote => '127.0.0.1はPCではなくこのスマホ自身を指します。';

  @override
  String get linuxProxyUrlInvalid => 'http:// または https:// で始まるアドレスを入力してください（例：http://127.0.0.1:7890）';

  @override
  String get searchKwLinux => 'Linux,ターミナル,コマンドライン,仮想マシン,gh,GitHub CLI,python,pip,プロキシ';

  @override
  String get linuxCloseUnconfirmed => '前回 Linux が正常に終了しませんでした。データは残っています。オフにすると自動復旧が止まります。再インストールするとすべて消去されます。';

  @override
  String get notifyHideDetails => '会話の詳細を非表示';

  @override
  String get notifyHideDetailsHint => '通知とペットには状態だけを表示。詳細はチャットで';

  @override
  String get searchKwNotifyHideDetails => 'プライバシー ロック画面 通知 プレビュー 非表示 要約 承認';

  @override
  String get liveThinking => '思考中';

  @override
  String get liveWorking => '作業中';

  @override
  String get liveJuggling => 'サブエージェントが作業中';

  @override
  String get liveSweeping => 'コンテキストを整理中';

  @override
  String liveRunsCount(int count) {
    return '$count件のチャットを実行中';
  }

  @override
  String get liveChipThinking => '思考中';

  @override
  String get liveChipWorking => '作業中';

  @override
  String get liveChipJuggling => '連携中';

  @override
  String get liveChipSweeping => '整理中';

  @override
  String get liveChipApproval => '確認待ち';

  @override
  String get liveChipQuestion => '回答待ち';

  @override
  String get liveChipDone => '完了';

  @override
  String get liveChipFailed => 'エラー';

  @override
  String get liveFocusChipThinking => '思考中';

  @override
  String get liveFocusChipWorking => '作業中';

  @override
  String get liveFocusChipJuggling => '連携中';

  @override
  String get liveFocusChipSweeping => '整理中';

  @override
  String get liveFocusChipApproval => '確認待ち';

  @override
  String get liveFocusChipQuestion => '回答待ち';

  @override
  String get liveFocusChipDone => '完了';

  @override
  String get liveFocusChipFailed => 'エラー';

  @override
  String get liveApprove => '許可';

  @override
  String get liveDecline => '拒否';

  @override
  String get livePublicRunning => 'DSHが作業中です';

  @override
  String get livePublicWaiting => 'DSHがあなたの対応を待っています';

  @override
  String get livePublicDone => 'DSHの作業が完了しました';

  @override
  String get livePublicFailed => 'DSHでエラーが発生しました';

  @override
  String get liveSettingsTitle => 'ライブアクティビティ';

  @override
  String get liveSettingsSwitch => 'ライブアクティビティを表示';

  @override
  String get liveSettingsSubtitle => 'タスクの進行状況をステータスバーやロック画面に表示';

  @override
  String get liveChipStatus => '折りたたみ時に状態を表示';

  @override
  String get liveChipStatusHint => 'チップに時間ではなく状態を表示';

  @override
  String get searchKwLiveChipStatus => 'ステータスバー,チップ,経過時間,アイランド,ライブアクティビティ';

  @override
  String get searchNeedsLiveUpdates => 'Android 16 以降でライブアップデートの許可が必要です';

  @override
  String get liveSettingsFooter => 'Android 16 の Live Updates または HyperOS のフォーカス通知が必要です。表示位置はシステムが決めます。';

  @override
  String get liveUnsupported => 'このシステムではライブアクティビティに対応していません';

  @override
  String get liveBlockedTitle => 'ライブアクティビティの権限がオフです';

  @override
  String get liveBlockedText => 'システム設定でDSH Goの「ライブアクティビティ」をオンにしてください（機種によっては「ライブアラート」などの名称です）。';

  @override
  String get liveBlockedTextXiaomi => 'システム設定でDSH Goの「ライブアクティビティ」または「フォーカス通知」（Super Island）をオンにしてください。';

  @override
  String get liveBlockedTextOppo => 'システム設定でDSH Goの「Fluid Cloud」（ライブアラート）をオンにしてください。';

  @override
  String get liveBlockedTextHonor => 'システム設定でDSH Goの「Magic Capsule」（ライブアクティビティ）をオンにしてください。';

  @override
  String get liveBlockedTextSamsung => 'システム設定でDSH Goの「ライブ通知」（Now Bar）をオンにしてください。';

  @override
  String get liveChannelBlockedTitle => 'ライブアクティビティ通知チャンネルがオフまたはミュートです';

  @override
  String get liveChannelBlockedText => 'システムの通知設定で「ライブアクティビティ」チャンネルをオンにし、重要度をデフォルト以上に設定してください。';

  @override
  String get liveFocusBlockedTitle => 'HyperOSフォーカス通知がオフです';

  @override
  String get liveFocusBlockedText => 'システムの通知設定でDSH Goの「フォーカス通知」または「Super Island」の権限をオンにしてください。';

  @override
  String get liveDiagBackendAndroid16 => 'Android 16 Live Updates';

  @override
  String get liveDiagBackendFocus => 'HyperOSフォーカス通知';

  @override
  String get liveDiagBackendBoth => 'Android 16 Live Updates + HyperOSフォーカス通知';

  @override
  String get liveDiagBackendIos => 'ActivityKit Dynamic Island';

  @override
  String get liveDiagBackendNone => 'システムのライブアクティビティ対応チャンネルが検出されませんでした';

  @override
  String get liveDiagAllowed => '準備完了';

  @override
  String get liveDiagChannelMuted => 'チャンネルがオフまたはミュート';

  @override
  String get liveDiagPermissionOff => '権限がオフ';

  @override
  String get liveDiagFocusOff => 'フォーカス通知がオフ';

  @override
  String get liveStop => '停止';

  @override
  String get liveStale => '更新一時停止・アプリを開いて確認';

  @override
  String get liveIosSubtitle => 'ダイナミックアイランドとロック画面に進行状況を表示';

  @override
  String get liveIosFooter => 'iOS 16.2 以降が必要です。iOS 17 以降はカードから停止できます。ロック画面にタイトルは表示されず、アプリの停止中は更新も止まります。';

  @override
  String get liveIosUnsupported => 'iOS 16.2以降が必要です';

  @override
  String get liveIosBlockedText => '「設定」→「DSH Go」で「ライブアクティビティ」をオンにしてください';

  @override
  String get localeTitle => '言語';

  @override
  String get localeSystem => 'システムに従う';

  @override
  String get localeZh => '简体中文';

  @override
  String get localeEn => 'English';

  @override
  String get localeJa => '日本語';

  @override
  String get localeRu => 'Русский';

  @override
  String get localeEs => 'Español';

  @override
  String get localeKo => '한국어';

  @override
  String get localEnvChooseTitle => 'DSHをどこで実行しますか？';

  @override
  String get localEnvChooseMessage => 'あとから設定で変更できます';

  @override
  String localEnvThisPhoneDetail(int storage, int memory) {
    return 'ストレージ約 $storage MB · メモリ約 $memory MB';
  }

  @override
  String localEnvThisPhoneDetailShort(int memory) {
    return '実行時メモリ約 $memory MB';
  }

  @override
  String localEnvLowStorage(int needed) {
    return '空き容量が不足しています（約 $needed MB必要）';
  }

  @override
  String get localEnvRemoteDetail => 'PCやサーバー上のDSHに接続';

  @override
  String get localEnvUnavailable => 'この端末ではまだDSHをローカル実行できません';

  @override
  String get localEnvUnsupported => '非対応';

  @override
  String get localEnvRecommended => 'おすすめ';

  @override
  String get localEnvInstallTitle => 'ローカル実行環境をインストール';

  @override
  String get localEnvInstallMessage => 'このスマホ上でDSHを実行します';

  @override
  String localEnvFactStorage(int storage) {
    return '約 $storage MBのストレージ容量';
  }

  @override
  String localEnvFactMemory(int memory) {
    return '実行時に約 $memory MBのメモリ';
  }

  @override
  String get localEnvUseRemote => 'リモートホストを使う';

  @override
  String get localEnvNotInstalled => 'ローカル実行環境は未インストールです';

  @override
  String get localEnvUninstall => '実行環境をアンインストール';

  @override
  String get localEnvUninstallHint => 'ストレージの空き容量を確保します';

  @override
  String get localEnvUninstallTitle => '実行環境をアンインストールしますか？';

  @override
  String get localEnvUninstallBody => 'この端末の会話・ワークスペース・プラグイン・設定・スキルがすべて削除されます。元に戻せません。';

  @override
  String get localEnvUninstallConfirm => 'アンインストール';

  @override
  String get localEnvUninstallFailed => 'アンインストールできませんでした。もう一度お試しください。';

  @override
  String get localEnvPhoneNeedsRuntime => 'ローカル実行環境のインストール後に利用できます';

  @override
  String get localEnvSignInNeedsRuntime => 'ローカル実行環境が必要です';

  @override
  String get localEnvSignInInstallFirst => 'インストールするとログインできます';

  @override
  String get engineStartReopensApp => 'エンジンを再び起動すると、アプリを開き直します。';

  @override
  String get engineLifecycleRetry => '端末上のタスクの状態を確認中…';

  @override
  String get engineReopenFailed => 'アプリを閉じて開き直すと、エンジンを起動できます';

  @override
  String get engineCapShell => 'コマンドライン';

  @override
  String engineCapShellBuiltin(int count) {
    return '組み込みコマンド $count個';
  }

  @override
  String get engineCapShellSystem => 'システム';

  @override
  String get engineCapNodeScripts => 'Nodeスクリプト';

  @override
  String get engineCapMarket => 'マーケットプラグイン導入';

  @override
  String get engineCapBackground => 'バックグラウンド移行時';

  @override
  String get engineCapMayFreeze => 'システムにより一時停止される場合あり';

  @override
  String get engineCapKeepsRunning => '実行を継続';

  @override
  String get engineCapYes => '利用可';

  @override
  String get engineCapNone => '利用不可';

  @override
  String get marketInstallRefused => 'このエンジンではマーケットプラグインをインストールできません';

  @override
  String get localEnvChooseUseTitle => 'DSH Goをどのように使いますか？';

  @override
  String get localEnvTavernTitle => 'キャラクターと話す';

  @override
  String get localEnvTavernDetail => 'DeepSeekのチャット引き継ぎもこちら · インストール不要';

  @override
  String get marketDisclaimerTitle => 'プラグインは第三者が提供します';

  @override
  String get marketDisclaimerBody => 'プラグインは第三者の開発者が提供し、インストールするとこの端末でコードを実行できます。信頼できるものだけを入れてください。問題があれば作者にご連絡ください。';

  @override
  String get marketDisclaimerLeave => '今は入らない';

  @override
  String get marketDisclaimerAccept => 'マーケットへ';

  @override
  String get marketBookmarks => 'お気に入り';

  @override
  String get marketBookmarkDefault => '既定のフォルダ';

  @override
  String get marketBookmarkNew => '新しいフォルダ';

  @override
  String get marketBookmarkRemove => 'お気に入りから削除';

  @override
  String get marketSectionOfficial => '公式';

  @override
  String get marketSectionAdapted => 'DSH Go対応';

  @override
  String get marketSectionAll => 'すべて';

  @override
  String get marketSectionLoading => '読み込み中…';

  @override
  String get marketSectionFailed => '公式カタログを開けませんでした';

  @override
  String get marketSectionEmpty => 'まだありません';

  @override
  String get marketTierOfficial => '公式';

  @override
  String get marketTierAdapted => 'DSH Go対応';

  @override
  String get marketRiskMedium => '中リスク';

  @override
  String get marketRiskHigh => '高リスク';

  @override
  String get marketFlagInstallScripts => 'インストール時にスクリプトを実行';

  @override
  String get marketFlagInstallScriptsBody => 'インストール時にパッケージのスクリプトを自動実行します';

  @override
  String get marketFlagNativeCode => 'ネイティブコードを含む';

  @override
  String get marketFlagNativeCodeBody => 'ソースを確認できないコンパイル済みプログラムを含みます';

  @override
  String get marketFlagShell => 'システムコマンド実行の可能性';

  @override
  String get marketFlagShellBody => 'システムコマンドを呼び出す可能性のあるコードがあります';

  @override
  String get marketFlagNetwork => 'ネットワーク接続';

  @override
  String get marketFlagNetworkBody => 'コード内でネットワーク通信を行います';

  @override
  String get marketFlagFilesystem => 'ファイル書き込みコードあり';

  @override
  String get marketFlagFilesystemBody => 'ワークスペース外を含め、ファイルを書き込む可能性があります';

  @override
  String get marketFlagObfuscated => 'コードの確認が困難';

  @override
  String get marketFlagObfuscatedBody => '圧縮または難読化された大きなファイルが含まれており、動作を把握しにくくなっています';

  @override
  String get marketFlagNotAdapted => 'ネイティブ画面を検出できませんでした';

  @override
  String get marketFlagNotAdaptedBody => 'ネイティブ画面がなく、ツールのみの可能性があります';

  @override
  String get marketFlagOtherBody => '自動チェックで検出されたその他の特徴です';

  @override
  String get marketChecksTitle => '自動チェック';

  @override
  String get marketChecksClean => 'リスク特徴は見つかりませんでした';

  @override
  String get marketChecksNote => '自動チェックの結果です。誤検出の場合があります';

  @override
  String marketCheckedOn(String date) {
    return '$dateにチェック済み';
  }

  @override
  String marketScreenshot(int index) {
    return 'スクリーンショット $index';
  }

  @override
  String marketRiskConfirmTitle(String name) {
    return '「$name」をインストールしますか？';
  }

  @override
  String get marketRiskConfirmAction => 'このままインストール';

  @override
  String get marketPinnedVersion => 'バージョン固定';

  @override
  String get marketRequiresApp => 'DSH Goが必要';

  @override
  String marketNeedsApp(String version) {
    return 'DSH Go $version以降が必要です';
  }

  @override
  String get marketUpdateAvailable => 'アップデートあり';

  @override
  String get marketBlockedTitle => 'このバージョンは公開停止されました';

  @override
  String marketBlockedMessage(String version) {
    return 'インストール済みの $version は公開停止になりました。アンインストールをおすすめします';
  }

  @override
  String get marketBlockedRow => 'このバージョンは取り下げられました。アンインストールをおすすめします';

  @override
  String get marketBlockedBadge => '公開停止';

  @override
  String get marketVerifying => 'バージョンを確認中…';

  @override
  String get marketMismatchTitle => 'バージョン検証が一致しません';

  @override
  String marketMismatchMessage(String version) {
    return 'npm の $version が検査済みパッケージと異なるため、中止しました';
  }

  @override
  String get marketSubmit => 'プラグインを提出';

  @override
  String get marketSubmitHint => 'GitHubから提出し、自動チェックに通ると掲載されます';

  @override
  String marketLinkNotFound(String name) {
    return 'プラグインマーケットに$nameが見つかりません';
  }

  @override
  String get marketVerificationUnavailableTitle => '現在バージョンを確認できません';

  @override
  String get marketVerificationUnavailableBody => 'npm のバージョンを確認できず、インストールしていません。ネットワークを確認して再試行してください。';

  @override
  String marketCombinedCount(int count) {
    return '$count個のプラグイン';
  }

  @override
  String get marketViewOfficial => 'DSH Goマーケット';

  @override
  String get marketViewCommunity => 'コミュニティカタログ';

  @override
  String get marketAllCategories => 'すべてのカテゴリ';

  @override
  String get marketResetFilters => '絞り込みをリセット';

  @override
  String get marketNoFilteredPlugins => '条件に一致するプラグインがありません';

  @override
  String get marketSourcePro => 'DSH Market Pro';

  @override
  String get marketSourceDshfind => 'dshfind';

  @override
  String get marketSwitchSource => 'データソースを切り替え';

  @override
  String get marketSourceNotePro => 'Bruce Van 氏によるサードパーティ製カタログ（MIT）。安全審査は受けていません';

  @override
  String get marketSourceNoteDshfind => 'dshfind のサードパーティ製カタログ。安全審査は受けていません';

  @override
  String get marketOfficialEmpty => '公式カタログにはまだプラグインがありません';

  @override
  String get marketTagsTitle => 'タグ';

  @override
  String get marketFeaturesTitle => 'DSH Go対応機能';

  @override
  String get marketFeatureNativeSlots => 'ネイティブスロット';

  @override
  String get marketFeatureNativeCards => 'ネイティブカード';

  @override
  String get marketFeatureMedia => 'メディア生成';

  @override
  String get marketFeatureSettingsPage => 'ネイティブ設定画面';

  @override
  String get marketGitBadge => 'Git';

  @override
  String get marketGitInstallNote => 'Git リポジトリからインストールします。GitHub への接続が必要です';

  @override
  String get marketSortLabel => '並び替え';

  @override
  String get marketSortDefault => 'デフォルト';

  @override
  String get marketSortTrending => '人気';

  @override
  String get marketSortDownloads => 'インストール数順';

  @override
  String get marketSortLikes => 'いいね数順';

  @override
  String get marketSortNewest => '新着順';

  @override
  String get marketStatsDownloads => 'インストール';

  @override
  String get marketStatsLikes => 'いいね';

  @override
  String get marketLikeAction => 'いいね';

  @override
  String get marketLikedAction => 'いいね済み';

  @override
  String get marketLikeRateLimited => '操作が集中しています。しばらくしてからお試しください';

  @override
  String get marketLikeFailed => '保存できませんでした。しばらくしてからお試しください';

  @override
  String get marketReactionsTitle => 'みんなの印象';

  @override
  String get marketReactionsHint => '最大2つまで選択';

  @override
  String get marketReactionsLimitNotice => '印象タグは最大2つまで選択できます';

  @override
  String get marketReactionStable => '安定して安心';

  @override
  String get marketReactionAdapted => '対応が抜群';

  @override
  String get marketReactionUseful => '実用的で便利';

  @override
  String get marketReactionCute => '見た目がおしゃれ';

  @override
  String get marketReactionPolished => '細部まで丁寧';

  @override
  String get marketReactionFun => '楽しくて面白い';

  @override
  String get marketSearchCommunity => 'コミュニティカタログで検索';

  @override
  String get marketSearchOfficial => 'DSH Goマーケットで検索';

  @override
  String get mcpAddTitle => 'MCP サーバーを追加';

  @override
  String get mcpImport => 'Codex / Claude Code からインポート';

  @override
  String get mcpOff => 'オフ';

  @override
  String get mcpUnrecognized => '認識できない設定です。ホスト上で編集してください';

  @override
  String get mcpNotEditable => 'このサーバーはコネクタにより提供されているため、ここでは編集できません';

  @override
  String get mcpEnableFailed => 'コネクタプラグインを有効にできませんでした';

  @override
  String get mcpUnsupported => 'このホストの DSH は MCP サーバーの管理に対応していません';

  @override
  String get mcpChangedElsewhere => 'このサーバーは他所で変更されました。閉じてから開き直してください';

  @override
  String get mcpConflict => 'サーバー一覧が更新されました。もう一度お試しください';

  @override
  String get mcpSignIn => 'ログイン';

  @override
  String get mcpNameHint => '英数字・-・_（最大 32文字）';

  @override
  String get mcpNameFixed => '名前は保存後に変更できません';

  @override
  String get mcpNameRequired => '名前を入力してください';

  @override
  String get mcpTransport => '接続方式';

  @override
  String get mcpTransportHttp => 'リモート URL';

  @override
  String get mcpTransportStdio => 'ローカルコマンド';

  @override
  String get mcpCommandHelp => 'コマンドはサンドボックス外で、ユーザーの権限のままホスト上で実行されます';

  @override
  String get mcpUrl => 'URL';

  @override
  String get mcpUrlRequired => 'サーバーの URL を入力してください';

  @override
  String get mcpHeaders => 'ヘッダー';

  @override
  String get mcpHeaderAdd => 'ヘッダーを追加';

  @override
  String get mcpCommand => 'コマンド';

  @override
  String get mcpCommandRequired => 'コマンドを入力してください';

  @override
  String mcpArg(int index) {
    return '引数 $index';
  }

  @override
  String get mcpArgAdd => '引数を追加';

  @override
  String get mcpEnv => '環境変数';

  @override
  String get mcpEnvAdd => '環境変数を追加';

  @override
  String get mcpCwd => '作業ディレクトリ';

  @override
  String get mcpCwdHint => '空欄の場合はホストのデフォルトディレクトリを使用';

  @override
  String get mcpRowValue => '値';

  @override
  String get mcpRowSecret => 'シークレット';

  @override
  String get mcpRowSecretHelp => 'シークレットに指定した値はホストの認証情報ストアに保存され、設定には参照のみ残ります';

  @override
  String get mcpSecretKept => '保存済み（空欄のままにすると変更しません）';

  @override
  String get mcpAuth => '認証';

  @override
  String get mcpAuthNone => 'なし';

  @override
  String get mcpAuthToken => 'トークン';

  @override
  String get mcpToken => 'Bearer トークン';

  @override
  String get mcpTokenRequired => 'トークンを入力してください';

  @override
  String get mcpClientId => 'Client ID（任意）';

  @override
  String get mcpScope => 'Scope（任意）';

  @override
  String get mcpOAuthHelp => '保存して有効にすると、この画面でそのままログインできます';

  @override
  String get mcpInheritedNote => 'プラグインが追加したサーバーです。編集や無効化はできますが、削除はできません';

  @override
  String get mcpDelete => 'サーバーを削除';

  @override
  String mcpDeleteTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get mcpDeleteBody => 'キーと OAuth 認可も一緒に削除されます。';

  @override
  String get mcpProblemNameInvalid => '名前には英数字・-・_ のみ使用できます（最大 32文字）';

  @override
  String get mcpProblemNameTaken => '同じ名前があります（大文字小文字、- と _ は区別しません）';

  @override
  String get mcpProblemUrlInvalid => 'URL は http:// または https:// で始まる必要があります';

  @override
  String get mcpProblemRowKeyMissing => 'すべての行に名前を入力してください';

  @override
  String get mcpProblemRowKeyReserved => '名前に __jsExpr は使用できません';

  @override
  String get mcpProblemRowKeyDuplicate => '名前が重複している行があります（大文字小文字と - / _ は区別されません）';

  @override
  String get mcpProblemRowSecretMissing => 'シークレットに指定した行には値を入力してください';

  @override
  String get mcpProblemAuthorizationHeader => 'トークンや OAuth を使う場合は Authorization ヘッダーを外してください';

  @override
  String get mcpProblemNameOAuth => 'OAuth の名前は英字で始め、英小文字・数字・- のみ使えます';

  @override
  String get mcpImportTitle => 'MCP サーバーをインポート';

  @override
  String get mcpImportNote => '名前と URL またはコマンドのみ取り込みます。キーとログインは後で設定します';

  @override
  String mcpImportMissing(String path) {
    return 'ファイルが見つかりません：$path';
  }

  @override
  String mcpImportUnreadable(String path) {
    return 'ファイルを読み込めませんでした：$path';
  }

  @override
  String get mcpImportEmpty => 'MCP サーバーが含まれていません';

  @override
  String mcpImportAction(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件をインポート', zero: 'インポート');
    return '$_temp0';
  }

  @override
  String mcpImportDone(int count) {
    return '$count件のサーバーをインポートしました';
  }

  @override
  String get mcpImportDisabled => '元のツールではオフになっています';

  @override
  String mcpImportProject(String project) {
    return 'プロジェクト $project 専用';
  }

  @override
  String get mcpImportImported => 'インポート済み';

  @override
  String get mcpImportSkipped => '未インポート：読み込み後に設定が変更されました';

  @override
  String mcpImportFailedItem(String message) {
    return '未完了：$message';
  }

  @override
  String get mcpBlockedAppEntry => 'Codex アプリでのみ動作します';

  @override
  String get mcpBlockedTemplate => 'DSH で保持できない \${…} 式が含まれています';

  @override
  String get mcpBlockedDirectory => '所属するプロジェクトフォルダが存在しません';

  @override
  String mcpBlockedTransport(String detail) {
    return '$detail 接続方式には対応していません';
  }

  @override
  String mcpBlockedEnvironment(String detail) {
    return 'Codex 環境 $detail でのみ動作します';
  }

  @override
  String mcpBlockedEntry(String detail) {
    return '設定項目 $detail が不足しているか使用できません';
  }

  @override
  String mcpBlockedNameTaken(String detail) {
    return '既存のサーバー「$detail」と名前が重複しています';
  }

  @override
  String get mcpBlockedDraft => 'DSH はこの設定を受け入れられません：';

  @override
  String get connectorsOfficial => '公式コネクタ';

  @override
  String get connectorFeishu => 'Feishu';

  @override
  String get connectorWecom => 'WeCom';

  @override
  String get connectorDingtalk => 'DingTalk';

  @override
  String get connectorTencentMeeting => 'Tencent Meeting';

  @override
  String get connectorTencentDocs => 'Tencent Docs';

  @override
  String get connectorFeishuHint => 'ドキュメント、メッセージなど許可済みの内容';

  @override
  String get connectorWecomHint => 'ドキュメント、予定、会議、To-Do、メッセージ';

  @override
  String get connectorDingtalkHint => '予定、To-Do、ドキュメント、AI テーブル、グループチャット';

  @override
  String get connectorTencentMeetingHint => '会議、録画、議事録、レポート';

  @override
  String get connectorNotionHint => 'ページ、データベースなど許可済みの内容';

  @override
  String get connectorTencentDocsHint => 'アクセス権のあるドキュメント';

  @override
  String get connectorLinearHint => 'Issue、プロジェクト、コメント';

  @override
  String connectorStillRemoving(String title) {
    return '「$title」をアンインストール中です。完了してからインストールしてください';
  }

  @override
  String get mcpHostAdd => 'ホスト設定に追加';

  @override
  String get mcpHostAddHint => 'ツールの読み込み方法・タイムアウト・自動再接続を設定できます';

  @override
  String get mcpHostHint => 'ホスト設定に保存され、変更はすぐ反映されます';

  @override
  String get mcpHostPlainValues => 'ヘッダーと環境変数はホスト設定に平文で保存されます。トークンは「MCP サーバーを追加」を使ってください。';

  @override
  String get mcpHeaderLines => '1行に1件（Name: value）';

  @override
  String get mcpArgs => '引数';

  @override
  String get mcpArgLines => '1行に1つの引数';

  @override
  String get mcpEnvLines => '1行に1件（NAME=value）';

  @override
  String get mcpToolLoading => 'ツールの読み込み';

  @override
  String get mcpToolLoadingEager => '起動時にすべて読み込む';

  @override
  String get mcpToolLoadingOnDemand => '必要なときに読み込む';

  @override
  String get mcpToolLoadingHint => 'ツールが多い場合は「必要なときに読み込む」が軽量です';

  @override
  String get mcpTimeouts => 'タイムアウト（秒）';

  @override
  String get mcpDefaultsHint => '空欄にすると薄く表示されているデフォルト値が使われます。';

  @override
  String get mcpTimeoutToolCall => 'ツール呼び出しごと';

  @override
  String get mcpTimeoutStartup => '起動';

  @override
  String get mcpTimeoutClose => '終了';

  @override
  String get mcpReconnect => '自動再接続';

  @override
  String get mcpReconnectOn => '切断時に自動で再接続';

  @override
  String get mcpReconnectAttempts => '最大リトライ回数';

  @override
  String get mcpReconnectFirst => '初回待機時間（秒）';

  @override
  String get mcpReconnectLongest => '最大待機時間（秒）';

  @override
  String get mcpUseOAuth => 'OAuth でログイン';

  @override
  String get mcpHostOAuthHelp => 'ここは OAuth オプションのみです。ログインは「MCP サーバーを追加」から行います';

  @override
  String get mcpOAuthRequestTimeout => 'リクエストタイムアウト（秒）';

  @override
  String get mcpOAuthWait => '認可の待機時間（秒）';

  @override
  String get mcpOpenAuthorization => '認可ページを開く';

  @override
  String get mcpHostInherited => 'ホストの既定サーバーです。編集や無効化はできますが、削除はできません';

  @override
  String get mcpHostDeleteBody => 'ホスト設定から削除します。保存済みの OAuth 認可は残ります。';

  @override
  String get mcpWholeNumber => 'リトライ回数には 1 以上の整数を入力してください';

  @override
  String get mcpPositiveSeconds => '秒数には 0 より大きい値を入力してください';

  @override
  String get mcpSecondsTooLong => '長すぎます（最大約 24日間）';

  @override
  String get mcpAdvanced => '詳細設定';

  @override
  String get mcpAdvancedHint => 'ツール読み込み・タイムアウト・自動再接続';

  @override
  String get mcpAdvancedUnavailable => '今は変更できません。サーバーが停止中か、ホストが未対応です。';

  @override
  String get mcpAdvancedReadOnly => 'このホストでは閲覧のみ可能です。';

  @override
  String get mcpReconnectOrder => '初回待機時間は最大待機時間より長く設定できません';

  @override
  String get mcpPlaywrightTemplate => 'Playwright MCP のコマンドを入力';

  @override
  String get mcpPlaywrightHint => 'ホストに Playwright MCP とブラウザーが必要です';

  @override
  String get mcpJsonImport => 'JSON からインポート';

  @override
  String get mcpJsonHint => 'mcpServers または 1 件のサーバー設定を貼り付けます';

  @override
  String get mcpJsonUnsupported => 'この設定には対応していません';

  @override
  String get mcpJsonInvalid => '形式が正しくありません。ローカルは command、HTTP は url が必要です';

  @override
  String get mcpPlaywrightProfile => 'ブラウザのプロファイルディレクトリ（任意）';

  @override
  String get mcpPlaywrightProfileHint => '空欄なら毎回ログインが必要です。個人用プロファイルは使わないでください';

  @override
  String get mcpPlaywrightOutput => 'ホスト上の出力ディレクトリ（任意）';

  @override
  String get mediaGenerateTile => '生成';

  @override
  String get mediaAiGenerated => 'AI生成';

  @override
  String mediaCostEstimate(String amount) {
    return '約$amount';
  }

  @override
  String mediaSavedCount(int count) {
    return '$count枚をアルバムに保存しました';
  }

  @override
  String get mediaRegenerate => '再生成';

  @override
  String get mediaCopyPrompt => 'プロンプトをコピー';

  @override
  String get mediaFileGone => 'ファイルが見つかりません';

  @override
  String get mediaKindImage => '画像';

  @override
  String get mediaKindVideo => '動画';

  @override
  String get mediaTitleImage => '画像を生成';

  @override
  String get mediaTitleVideo => '動画を生成';

  @override
  String get mediaOpenElsewhere => 'ほかのアプリで開く';

  @override
  String get mediaShowInFiles => 'ファイルに表示';

  @override
  String get mediaGenerating => '生成中';

  @override
  String get mediaCancelled => 'キャンセル済み';

  @override
  String get mediaNotGenerated => '未生成';

  @override
  String mediaPartial(int done, int total) {
    return '$done / $total枚';
  }

  @override
  String mediaCount(int count) {
    return '$count枚';
  }

  @override
  String mediaSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String mediaImageOf(int index, int count) {
    return '$count枚中$index枚目';
  }

  @override
  String mediaPageOf(int index, int count) {
    return '$index / $count';
  }

  @override
  String get mediaErrorPolicyInput => '説明がコンテンツ審査を通過しませんでした';

  @override
  String get mediaErrorPolicyOutput => '生成結果がコンテンツ審査を通過しませんでした';

  @override
  String get mediaErrorAuth => 'サービスが未認証です';

  @override
  String get mediaErrorBalance => '残高不足です';

  @override
  String get mediaErrorQuota => '本日の利用枠を使い切りました';

  @override
  String get mediaErrorUnavailable => 'サービスが一時的に利用できません';

  @override
  String get mediaErrorExpired => '結果の有効期限が切れました';

  @override
  String get mediaErrorGeneric => '生成できませんでした';

  @override
  String get mediaVary => 'バリエーション';

  @override
  String get mediaEdit => '編集';

  @override
  String get mediaRevise => '修正';

  @override
  String get mediaUpscale => '高解像度化';

  @override
  String get mediaMakeVideo => '動画にする';

  @override
  String get mediaDetailModel => 'モデル';

  @override
  String get mediaDetailSize => 'サイズ';

  @override
  String get mediaDetailCost => '費用';

  @override
  String get mediaDetailProvenance => '来歴情報';

  @override
  String get mediaDetailFile => 'ファイル';

  @override
  String mediaOriginalPrompt(String text) {
    return '元のプロンプト：$text';
  }

  @override
  String get mediaProvenanceC2pa => 'C2PA';

  @override
  String get mediaProvenanceImplicit => '埋め込み';

  @override
  String get mediaProvenanceVisible => '可視透かし';

  @override
  String get mediaModeExit => '生成モードを終了';

  @override
  String mediaModeLabel(String summary) {
    return '生成設定：$summary';
  }

  @override
  String get mediaParamModel => 'モデル';

  @override
  String get mediaParamAspect => '比率';

  @override
  String get mediaParamCount => '枚数';

  @override
  String get mediaParamQuality => '画質';

  @override
  String get mediaParamDuration => '長さ';

  @override
  String get mediaQualityAuto => '自動';

  @override
  String get mediaQualityStandard => '標準';

  @override
  String get mediaQualityHigh => 'HD';

  @override
  String get mediaQuality4k => '4K';

  @override
  String get mediaQualityLevelLow => '低';

  @override
  String get mediaQualityLevelMedium => '中';

  @override
  String get mediaQualityLevelHigh => '高';

  @override
  String get mediaModelPick => '選択してください';

  @override
  String get mediaPickModelFirst => '先にモデルを選択してください';

  @override
  String mediaPricePerImage(String price) {
    return '$price / 枚';
  }

  @override
  String mediaPricePerSecond(String price) {
    return '$price / 秒';
  }

  @override
  String get mediaManageModels => '管理';

  @override
  String get mediaHintImage => '生成したい画像を説明してください…';

  @override
  String get mediaHintVideo => 'シーンやカメラワークを説明してください…';

  @override
  String get mediaHintEdit => 'どのように変更しますか…';

  @override
  String get mediaFirstFrame => '先頭フレーム';

  @override
  String get mediaLastFrame => '末尾フレーム';

  @override
  String get mediaNoLastFrame => 'このモデルは末尾フレームに対応していません';

  @override
  String get mediaNoRefs => 'このモデルは参照画像に対応していません';

  @override
  String mediaRefLimit(int count) {
    return '参照画像は最大$count枚までです';
  }

  @override
  String get mediaNoDescription => '先に作りたい内容を書いてください';

  @override
  String get mediaDescriptionTooLong => '説明が長すぎます。短くしてから生成してください';

  @override
  String get mediaInstallTitle => '画像と動画';

  @override
  String get mediaInstallBody => 'このホストには画像と動画プラグインがまだ入っていません';

  @override
  String get mediaInstallAction => 'このホストにインストール';

  @override
  String get mediaUnavailableTitle => '生成モードを利用できません';

  @override
  String get mediaUnavailableBody => 'ホストの画像・動画プラグインに互換性がありません。チャットで内容を伝えることはできます。';

  @override
  String get mediaUnavailableAction => 'プラグインを管理';

  @override
  String get mediaSettingsTitle => '画像と動画';

  @override
  String get searchKwMediaGeneration => '画像生成,テキストから画像,動画生成,AIイラスト,画像作成,動画作成';

  @override
  String get mediaSettingsDefaults => 'デフォルト';

  @override
  String get mediaSettingsLegacyDefault => '旧版の共通デフォルト';

  @override
  String get mediaSettingsLegacyDefaultHint => '画像や動画に個別の既定がない時に使用';

  @override
  String get mediaSettingsLegacyDefaultStale => '参照先のサービスが利用できなくなっています。生成エラーを防ぐためクリアしてください';

  @override
  String get mediaSettingsLegacyDefaultClear => '旧版の共通デフォルトをクリア';

  @override
  String get mediaSettingsDefaultModel => 'デフォルトモデル';

  @override
  String get mediaSettingsDefaultFooterLegacy => 'プラグインを更新すると、画像と動画を別々に設定できます。';

  @override
  String get mediaSettingsDefaultsFooter => '空欄なら最初に使えるモデルを使用';

  @override
  String get mediaSettingsNoVideoModels => 'このホストのカタログにはまだ動画モデルがありません';

  @override
  String get mediaSettingsServices => 'サービス';

  @override
  String get mediaSettingsAddService => 'サービスを追加';

  @override
  String get mediaSettingsAddServiceHint => '提供元を選ぶと、アドレスとモデルが入力されます';

  @override
  String mediaSettingsServiceLimit(int count) {
    return 'サービスは最大$count件までです';
  }

  @override
  String get mediaSettingsNoServices => '提供元を追加すると、画像や動画を生成できます';

  @override
  String get mediaSettingsNoModels => 'モデル未選択';

  @override
  String get mediaSettingsKeyMissing => 'APIキー未設定';

  @override
  String get mediaSettingsCatalogMissing => 'ホストのプラグインにモデル一覧がないため、既存サービスの編集だけができます。';

  @override
  String get mediaSettingsCatalogBroken => 'モデル一覧を読めないため、既存サービスの編集だけができます。プラグインを更新してみてください。';

  @override
  String get mediaSettingsCatalogEmpty => 'モデル一覧が空のため、既存サービスの編集だけができます。';

  @override
  String get mediaSettingsNoPresets => 'このカタログから追加できるサービスがまだありません。';

  @override
  String get mediaSettingsLimits => 'リクエスト上限';

  @override
  String get mediaSettingsLimitsHint => '1回の枚数とサイズの上限';

  @override
  String get mediaSettingsMaxImages => '1回あたりの画像枚数';

  @override
  String get mediaSettingsMaxImageBytes => '原本画像1枚あたりの最大バイト数';

  @override
  String get mediaSettingsMaxResponseBytes => 'サービス応答の最大バイト数';

  @override
  String get mediaSettingsMaxTotalImageBytes => '1回あたりの画像合計最大バイト数';

  @override
  String get mediaSettingsMaxVideoBytes => '動画ファイルの最大バイト数';

  @override
  String get mediaSettingsBudget => '費用保護';

  @override
  String get mediaSettingsDailyBudget => '1日の予算（CNY）';

  @override
  String get mediaSettingsDailyBudgetHint => '上海時間の日付でリセットされ、上限に達すると生成を一時停止します';

  @override
  String get mediaSettingsUnknownPriceHold => '価格不明時の1回あたり予約額（CNY）';

  @override
  String get mediaSettingsUnknownPriceHoldHint => 'リクエストごとに確認用の仮押さえを行う金額であり、プロバイダーの課金上限ではありません';

  @override
  String get mediaSettingsApiKey => 'APIキー';

  @override
  String get mediaSettingsReuseKey => 'キーを共有';

  @override
  String get mediaSettingsReuseKeyHint => '同じ提供元の画像と動画でキーを共用します';

  @override
  String get mediaSettingsReuseKeyNone => 'このプロバイダーのほかのサービスはまだありません。';

  @override
  String get mediaSettingsReuseKeyShared => '共有中';

  @override
  String get mediaSettingsModels => 'モデル';

  @override
  String get mediaSettingsModelsEmpty => 'カタログにこのプロトコルのモデルがありません';

  @override
  String get mediaSettingsModelKeepOne => '少なくとも1つのモデルを残してください';

  @override
  String get mediaSettingsModelMissing => 'カタログに存在しません';

  @override
  String get mediaSettingsAdvanced => '詳細設定';

  @override
  String get mediaSettingsBaseUrl => 'APIルートURL';

  @override
  String get mediaSettingsProvider => 'プロバイダーID';

  @override
  String get mediaSettingsKeyRef => '認証情報名';

  @override
  String get mediaSettingsKeyRefInvalid => '認証情報名には英数字とアンダースコアのみ使用できます';

  @override
  String get mediaSettingsResponseFormat => '応答形式';

  @override
  String get mediaSettingsResponseFormatAuto => 'プロトコルに従う';

  @override
  String get mediaSettingsServiceId => 'サービスID';

  @override
  String get mediaSettingsServiceGone => 'このサービスはすでに存在しません';

  @override
  String get mediaSettingsServiceGoneBody => '別の場所で削除された可能性があります。戻って追加し直せます';

  @override
  String get mediaSettingsDelete => 'サービスを削除';

  @override
  String mediaSettingsDeleteTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get mediaSettingsDeleteBody => 'これを使う既定モデルは解除されます。API キーはホストに残ります。';

  @override
  String get mediaSettingsNoImageModels => 'カタログにまだ画像モデルがありません';

  @override
  String get mediaSettingsNoAvailableService => '利用可能なサービスがありません（追加してキーを入力してください）';

  @override
  String get mediaSettingsNoImageService => '利用可能な画像サービスがありません（追加してキーを入力してください）';

  @override
  String get mediaSettingsNoVideoService => '利用可能な動画サービスがありません（追加してキーを入力してください）';

  @override
  String get mediaSettingsKeyExternal => 'ほかの設定で管理されており、ここでは参照のみ行います';

  @override
  String get mediaSettingsEnabledHint => 'オフにするとこのサービスでの生成を行いません';

  @override
  String get mediaConfigKeySaved => '保存済み・未検証';

  @override
  String get mediaConfigKeyUnknown => '状態不明';

  @override
  String get mediaConfigKeyNote => 'キーの状態はホストの情報です。実際に生成して確認してください';

  @override
  String mediaConfigConsumers(String services) {
    return '$services で共用しており、ホストの他の連携でも使われている可能性があります。変更や削除はすべてに影響します。';
  }

  @override
  String get mediaConfigCheck => '保存済みの設定をチェック';

  @override
  String get mediaConfigCheckNote => 'ローカル設定のみを確認します。通信も課金もありません。キーとモデルは実際に生成して確認してください。';

  @override
  String get mediaConfigCheckReady => 'ローカル設定に問題は見つかりませんでした';

  @override
  String get mediaConfigCheckMissingKey => 'ホストから保存済みキーが報告されていません。';

  @override
  String get mediaConfigCheckModels => 'モデルが未選択か、選択したモデルを利用できません。';

  @override
  String get mediaConfigCheckDisabled => 'このサービスはオフになっています。';

  @override
  String get mediaConfigUrlInvalid => 'https:// で始まる API ルートを入力してください（パラメータやキーは不要）';

  @override
  String get mediaConfigUrlEndpoint => '完全なエンドポイントです。API ルートのみ入力してください';

  @override
  String get mediaConfigUrlRoot => 'ドメインのみ入力してください（例 https://host）';

  @override
  String get mediaConfigUrlHint => 'API ルートを入力します。OpenAI 互換サービスは /v1 などを残してください';

  @override
  String get mediaConfigPreview => '生成リクエストのプレビュー';

  @override
  String get mediaConfigPreviewNote => '生成リクエストの送信先です';

  @override
  String get mediaConfigPreviewUnavailable => 'このホストのカタログではリクエストパスが提供されていません。';

  @override
  String get mediaConfigTargetTitle => '別の接続先でこのキーを使いますか？';

  @override
  String mediaConfigTargetBody(String before, String after) {
    return '今後、キーとリクエストは $before ではなく $after に送信されます。信頼できる場合のみ続行してください。';
  }

  @override
  String get mediaConfigTargetConfirm => '接続先を信頼して続行';

  @override
  String get mediaVideoLoading => '動画を読み込み中…';

  @override
  String get mediaVideoCannotPlay => 'この動画を再生できません。再試行するか、他のアプリで開いてください。';

  @override
  String get mediaVideoUnsupported => 'ここでは動画を再生できません。保存するか、他のアプリで開いてください。';

  @override
  String get mediaVideoPlay => '再生';

  @override
  String get mediaVideoPause => '一時停止';

  @override
  String get mediaVideoSaveFailed => '動画を保存できませんでした。もう一度お試しください。';

  @override
  String get mediaImageLoading => '画像を読み込み中';

  @override
  String get mediaImageReload => '再読み込み';

  @override
  String get mediaImageReloadHint => 'ファイルを読み込み直すだけで、再生成や課金は発生しません';

  @override
  String get mediaVideoNoPoster => 'タップして動画を再生';

  @override
  String mediaSavedFilesCount(int count) {
    return '$count件のファイルをアルバムに保存しました';
  }

  @override
  String get modeSheetTitle => 'モード';

  @override
  String get modeKeyTooltip => 'モードを切り替え';

  @override
  String get modeWork => 'ワーク';

  @override
  String get modeWorkSubtitle => 'DSHと一緒に作業を進める';

  @override
  String get modeCompanionShort => 'コンパニオン';

  @override
  String get modeTavernSubtitle => 'キャラクターカードを取り込んで物語を始める';

  @override
  String get modeStartup => '起動時に開く';

  @override
  String get plugslotsSurfaceSettingsItems => '設定項目';

  @override
  String get plugslotsSurfaceChatHeaderActions => 'チャット上部ボタン';

  @override
  String get plugslotsSurfaceEmptyStateStarters => '新規チャット候補';

  @override
  String get plugslotsSurfaceQuickPanelEntries => 'クイックパネル項目';

  @override
  String get plugslotsSurfaceDrawerShortcuts => 'ドロワーショートカット';

  @override
  String get plugslotsSurfaceDrawerSessionBadge => '会話一覧バッジ';

  @override
  String get plugslotsSurfaceOverviewCards => '概要カード';

  @override
  String get plugslotsSurfaceFilesActions => 'ファイル操作';

  @override
  String get plugslotsSurfaceDiffActions => '差分操作';

  @override
  String get plugslotsSurfaceArtifactsActions => '成果物操作';

  @override
  String get plugslotsSurfaceTerminalToolbar => 'ターミナルツールバー';

  @override
  String get plugslotsSurfaceComposerCommands => 'スラッシュコマンド';

  @override
  String get plugslotsSurfaceComposerMentions => '@ メンション候補';

  @override
  String get plugslotsSurfaceMessageFences => 'メッセージビューブロック';

  @override
  String get plugslotsSurfaceComposerDocks => '入力欄ドック';

  @override
  String get plugslotsSurfaceThemes => 'テーマ';

  @override
  String get plugslotsSurfaceCanvases => 'オフラインキャンバス';

  @override
  String plugslotsPluginSource(String plugin) {
    return '「$plugin」より';
  }

  @override
  String get plugslotsMoreSettings => 'その他のプラグイン設定';

  @override
  String get plugslotsHeaderMore => 'その他のプラグイン操作';

  @override
  String get plugslotsQuickPanelSection => 'プラグインショートカット';

  @override
  String get plugslotsTerminalToolbar => 'プラグインコマンド';

  @override
  String get plugslotsTerminalRunConfirmTitle => 'ターミナルでコマンドを実行しますか？';

  @override
  String plugslotsTerminalRunConfirmBody(String plugin, String cwd, String command) {
    return '「$plugin」が $cwd で次を実行しようとしています:\n$command';
  }

  @override
  String get plugslotsTerminalRunAction => '実行';

  @override
  String get plugslotsFilesActions => 'プラグインファイル操作';

  @override
  String get plugslotsDiffActions => 'プラグイン差分操作';

  @override
  String plugslotsWantsDiff(String plugin) {
    return '「$plugin」がこの差分を読み取ろうとしています';
  }

  @override
  String plugslotsFenceExpand(String plugin) {
    return '「$plugin」のビューを展開';
  }

  @override
  String get plugslotsFenceSource => 'ソースを見る';

  @override
  String get plugslotsFenceLoading => 'プラグインビューを読み込み中…';

  @override
  String get plugslotsDockPin => 'ドックを固定';

  @override
  String get plugslotsHeaderPin => 'ヘッダーボタンを固定';

  @override
  String get plugslotsDrawerPin => 'ドロワーショートカットを固定';

  @override
  String plugslotsPinLimit(int max) {
    return 'ここには最大 $max 件まで固定できます';
  }

  @override
  String plugslotsAttachFailed(String plugin) {
    return '「$plugin」のファイルを添付できませんでした';
  }

  @override
  String plugslotsAttachLimit(int count) {
    return '一度に最大 $count 件、各 8 MiB まで添付できます';
  }

  @override
  String get plugslotsPromptSubmit => 'OK';

  @override
  String get plugslotsPromptCancel => 'キャンセル';

  @override
  String get plugslotsBeforeSendSwitch => '送信前にメッセージを確認';

  @override
  String get plugslotsBeforeSendSubtitle => '送信前に下書きの確認や修正を許可（既定オフ）';

  @override
  String plugslotsBeforeSendBlocked(String plugin, String warning) {
    return '「$plugin」が送信を止めました: $warning';
  }

  @override
  String get plugslotsBeforeSendSendAnyway => '無視してそのまま送信';

  @override
  String plugslotsBeforeSendConfirmTitle(String plugin) {
    return '「$plugin」からの送信前確認';
  }

  @override
  String get plugslotsBeforeSendUseModified => '変更を反映して送信';

  @override
  String get plugslotsBeforeSendSendOriginal => '元のまま送信';

  @override
  String plugslotsBeforeSendModifiedToast(String plugin) {
    return '「$plugin」が下書きを変更しました。確認してから送信してください';
  }

  @override
  String get plugslotsThemesSection => 'プラグインテーマ';

  @override
  String get plugslotsThemePreview => 'プレビュー';

  @override
  String get plugslotsThemeApply => 'テーマを適用';

  @override
  String get plugslotsThemeSafeModeFallback => 'セーフモード中はプラグインテーマが一時停止されます';

  @override
  String get plugslotsThemeUnavailableFallback => 'プラグインテーマを利用できないため標準外観に戻しました';

  @override
  String get plugslotsCanvasLoading => 'プラグインキャンバスを読み込み中…';

  @override
  String get plugslotsCanvasUnavailable => 'このプラットフォームではプラグインキャンバスに未対応です';

  @override
  String get plugslotsCanvasFallbackAction => 'ネイティブパネルで開く';

  @override
  String get plugslotsCanvasCrashed => 'プラグインキャンバスが応答しなくなりました';

  @override
  String plugslotsCanvasCircuitOpen(String plugin) {
    return '「$plugin」のキャンバスでエラーが続いたため、停止しました';
  }

  @override
  String get plugslotsCanvasOffline => '現在プラグインキャンバスのリソースを読み込めません';

  @override
  String get plugslotsCanvasRetry => '再読み込み';

  @override
  String get marketFlagBeforeSend => '送信前にメッセージを確認';

  @override
  String get marketFlagBeforeSendBody => '許可すると、送信前の内容を読み取り・変更できます';

  @override
  String get marketFlagCanvas => 'オフラインサンドボックスキャンバス';

  @override
  String get marketFlagCanvasBody => '独自の画面を表示します。ネットには接続できません';

  @override
  String get marketFeatureNativeCanvas => 'オフラインキャンバス';

  @override
  String get marketFeatureNativeTheme => 'テーマ';

  @override
  String get marketFeatureNativeHooks => 'イベントフック';

  @override
  String get nearbyThisChat => 'このチャット';

  @override
  String get nearbyPermissionTitle => 'このチャットの権限';

  @override
  String nearbyNewChatDefault(String name) {
    return '新しいチャットの既定：$name';
  }

  @override
  String get nearbySetAsDefault => '新しいチャットの既定にする';

  @override
  String get nearbyManageModels => 'モデルを管理';

  @override
  String nearbyPermissionPill(String name) {
    return 'このチャットの権限：$name';
  }

  @override
  String get nearbyChange => '変更';

  @override
  String get performanceTitle => 'パフォーマンス';

  @override
  String get performanceAuto => '自動';

  @override
  String get performanceFull => 'フル';

  @override
  String get performanceLight => '軽量';

  @override
  String get performanceAutoHint => '端末に合わせて標準エフェクトを自動調整';

  @override
  String get performanceFullHint => 'ぼかしとアニメーションを維持';

  @override
  String get performanceLightHint => '常駐エフェクトとリソース消費を低減';

  @override
  String get performanceChoiceHint => '手動で選んだペットやエンジンの設定を優先します';

  @override
  String get performanceCooling => '端末の温度が下がるまでエフェクトを軽減しています';

  @override
  String get performanceEffects => '画面エフェクト';

  @override
  String get performanceBlur => 'ガラスぼかし';

  @override
  String get performanceAnimations => '画面アニメーション';

  @override
  String get performanceSystemMotion => 'システムのアニメーション削除設定にも従います';

  @override
  String get performanceFluid => 'フルイドモーション';

  @override
  String get performanceFluidHint => 'バウンス、押した時の光、カードの展開';

  @override
  String get performanceMotionDetails => 'モーション詳細';

  @override
  String get performanceMotionDetailsHint => '段階的ぼかし、シマー、テキスト演出を個別に設定';

  @override
  String get performanceProgressiveBlur => '段階的エッジぼかし';

  @override
  String get performanceProgressiveBlurHint => '上下バーの下でコンテンツを柔らかくぼかします';

  @override
  String get performanceTextShimmer => '思考テキストシマー';

  @override
  String get performanceTextShimmerHint => '思考中・実行中のステータス文字に柔らかな光を流します';

  @override
  String get performanceTextScramble => 'テキストスクランブル表示';

  @override
  String get performanceTextScrambleHint => 'タイトルや状態切替時に文字を軽やかにデコード表示します';

  @override
  String get performanceDynamicToolbar => '動的ツールバーモーション';

  @override
  String get performanceDynamicToolbarHint => 'ツールバーの展開と収納にスプリングアニメーションを使います';

  @override
  String get performanceFollowMode => 'エフェクトをパフォーマンスモードに連動';

  @override
  String get performanceRemoteHint => 'PCやサーバーに接続すると、このスマホの負荷を減らせます';

  @override
  String get performanceRefresh => 'リフレッシュレート';

  @override
  String get performanceRefreshMax => '最大';

  @override
  String get performanceRefreshSystem => 'システム';

  @override
  String get performanceRefreshHint => '自動：動作中は最高、停止後はシステムに任せます';

  @override
  String get performanceRefreshHintOhos => '自動：動作中は最高、停止後はシステムに任せます。常に最高は電池消費と発熱が増えます。';

  @override
  String get performanceFrameCache => 'フレームキャッシュ';

  @override
  String get performanceFrameCacheHint => '描画がより滑らかになりますが、タッチ応答がわずかに遅れます';

  @override
  String get searchKwRefreshRate => 'リフレッシュレート 高リフレッシュ 120Hz 90Hz 滑らか';

  @override
  String get performanceKeepScreenOn => 'タスク実行中は画面を点灯したままにする';

  @override
  String get performanceKeepScreenOnHint => '実行中のチャットやバックグラウンド画面を見ている間は消灯しません';

  @override
  String get performanceSlowConnect => 'ローカルエンジンの接続待機時間を延長';

  @override
  String get performanceSlowConnectHint => '低速で再試行が続く場合に。エンジンの再起動後に有効';

  @override
  String get performanceEngineHeapCap => 'ローカルエンジンのヒープ上限 (MiB)';

  @override
  String get performanceEngineHeapHint => '次回起動時に有効。低すぎると長いチャットが中断することがあります。';

  @override
  String get petActionSending => '送信中…';

  @override
  String get petActionTargetChanged => 'ホストが変更されました。「クイック質問」を開き直してください（入力テキストは保持されています）';

  @override
  String get petActionSendFailed => '送信できませんでした。入力テキストは保持されていますので、再試行してください';

  @override
  String get petActionBusy => 'このチャットは処理中です。「新しいチャット」を選択してください';

  @override
  String get petActionVoiceMissing => '先にアプリでオフライン音声モデルをダウンロードしてください';

  @override
  String get petActionVoiceTitle => '音声クイック質問';

  @override
  String get petActionVoiceReturn => 'ペットに戻る';

  @override
  String get petActionVoiceStop => '録音を終了';

  @override
  String get petActionVoiceStart => '録音を開始';

  @override
  String get phoneDiagnosticsCollecting => '収集中…';

  @override
  String get phoneDiagnosticsPacking => 'パッケージ作成中…';

  @override
  String get phoneDiagnosticsSharing => '共有シートを開いています…';

  @override
  String get phoneDiagnosticsSaving => '「ダウンロード」に保存中…';

  @override
  String get phoneDiagnosticsShare => '診断パッケージを共有';

  @override
  String get phoneDiagnosticsShareHint => '不具合報告に添付';

  @override
  String get phoneDiagnosticsSave => '「ダウンロード」に保存';

  @override
  String get phoneDiagnosticsSaveHint => 'ダウンロード/DSH-Go に保存';

  @override
  String get phoneDiagnosticsNote => 'バージョン・端末情報・ログ・最新のクラッシュを含みます（キーやトークンは含まれません）';

  @override
  String get phoneDiagnosticsExport => '診断パッケージをエクスポート';

  @override
  String get phoneSafeMode => 'セーフモード';

  @override
  String get phoneEngineStartingSafeEllipsis => 'セーフモードで起動中…';

  @override
  String get phoneEngineStartingEllipsis => '起動中…';

  @override
  String get phoneEngineTidyingFilesEllipsis => 'プラグインファイルを整理中…';

  @override
  String get phoneEngineStoppingEllipsis => '停止中…';

  @override
  String get phoneEngineStoppedNextSafe => '停止中 · 次回はセーフモードで起動';

  @override
  String get phoneEngineInstallingRuntime => 'ランタイムをインストール中…';

  @override
  String get phoneEngineRuntimeNotInstalled => 'ランタイム未インストール';

  @override
  String get phoneEngineErrorSeeLogs => 'エンジンでエラーが発生しました。詳細はログをご確認ください';

  @override
  String get phoneEngineTitle => 'ローカルエンジン';

  @override
  String get phoneEngineLocal => 'ローカルエンジン';

  @override
  String get phoneEngineLogs => 'ログ';

  @override
  String get phoneEngineAutoStart => 'アプリ起動時に自動で開始';

  @override
  String get phoneEngineKeepAlive => 'バックグラウンド実行';

  @override
  String get phoneEngineKeepAliveHint => 'システムによるエンジン終了を防止';

  @override
  String get phoneEngineDiagnostics => '診断';

  @override
  String get phoneEngineDiagnosticsHint => '実行情報と不具合報告';

  @override
  String get phoneEngineRuntime => 'ランタイム';

  @override
  String get phoneEngineArchitecture => 'アーキテクチャ';

  @override
  String get phoneEngineStopTitle => 'エンジンを停止しますか？';

  @override
  String get phoneEngineStopBody => '進行中のチャットは中断されます。いつでも再起動できます。';

  @override
  String get phoneEngineInstallRuntime => 'ランタイムをインストール';

  @override
  String get phoneEngineStartAgain => 'もう一度起動';

  @override
  String get phoneEngineStart => '起動';

  @override
  String get phoneEngineRestart => '再起動';

  @override
  String get phoneEngineResetFailed => 'リセットできませんでした';

  @override
  String get phoneEngineReset => 'ランタイムをリセット';

  @override
  String get phoneEngineResetHint => 'チャットとファイルを削除して再展開';

  @override
  String get phoneEngineResetTitle => 'ランタイムをリセットしますか？';

  @override
  String get phoneResetAlsoDeletes => '保持を選ばなかった /root のファイル（AGENTS.md やメモリなど）も消去されます。';

  @override
  String get phoneEngineKeepUiSkills => '画面設定とスキルを保持';

  @override
  String get phoneEngineKeepPluginsSettings => 'インストール済みプラグインと設定を保持';

  @override
  String get phoneEngineDeleteReset => '削除してリセット';

  @override
  String get phoneEngineNotInstalled => '未インストール';

  @override
  String get phoneEngineInstalling => 'インストール中';

  @override
  String get phoneEngineStoppedSafe => '停止中 · セーフモード';

  @override
  String get phoneEngineStartingSafe => 'セーフモードで起動中';

  @override
  String get phoneEngineStarting => '起動中';

  @override
  String get phoneEngineTidyingFiles => 'プラグインファイルを整理中';

  @override
  String get phoneEngineRunningProbation => '実行中 · 試運転';

  @override
  String get phoneEngineStartupFailed => '起動失敗';

  @override
  String get phoneEngineCrashed => 'クラッシュ';

  @override
  String get phoneEngineKilled => 'システムにより終了';

  @override
  String get phoneEngineError => 'エラーが発生しました';

  @override
  String get phoneEngineRuntimeCorrupt =>
      'アプリパッケージの検証に失敗しました。公式リリースページから再ダウンロードし、上書きインストールしてください。データは残ります。アンインストールはしないでください。';

  @override
  String get phoneEngineExited => 'エンジンが予期せず終了しました';

  @override
  String get phoneEngineRuntimeMissing => 'ランタイムがまだインストールされていません';

  @override
  String get phoneEngineSafeUnsupported => 'このバージョンのランタイムはセーフモードに対応していません。アプリを更新してください';

  @override
  String get phoneEngineRuntimeIncomplete => 'アプリ内のランタイムパッケージが不完全です。アプリを再インストールしてください';

  @override
  String get phoneLogProotTempGone => 'PRoot の一時ディレクトリはすでにありません';

  @override
  String get phoneLogEmpty => 'ログはまだありません';

  @override
  String get phoneLogShareTitle => 'DSH エンジンログ';

  @override
  String get phoneLogCopyAll => 'すべてコピー';

  @override
  String get phoneBackgroundAllow => '許可へ進む';

  @override
  String get phoneToolListApps => 'アプリ一覧を見る';

  @override
  String get phoneToolAction => '操作';

  @override
  String get phoneDecisionContinued => '続行を選択';

  @override
  String get phoneDecisionDone => '実行済み';

  @override
  String get phoneDecisionAllowed => '許可済み';

  @override
  String get phoneDecisionPauseExpired => '一時停止の期限切れ';

  @override
  String get phoneDecisionBlocked => 'ブロック済み';

  @override
  String get phoneDecisionTimeout => 'タイムアウト';

  @override
  String get phoneDecisionUnavailable => '利用不可';

  @override
  String get phoneDecisionScreenChanged => '画面が変化';

  @override
  String get phoneDecisionFailed => '失敗';

  @override
  String get phoneActionLogTitle => '操作ログ';

  @override
  String get phoneActionLogSubtitle => '最近の操作だけをメモリに保存し、画面の内容は記録しません';

  @override
  String get phoneActionLogRefresh => '更新';

  @override
  String get phoneActionLogEmpty => '記録はまだありません';

  @override
  String get phoneActionLogEmptyHint => 'DSH の最近のスマホ操作がここに表示されます';

  @override
  String get phoneAppRuleDeny => '操作しない';

  @override
  String get phoneAppRuleConfirm => '毎回確認する';

  @override
  String get phoneAppRuleNormal => '通常';

  @override
  String get phoneAppRuleDenyHint => '読み取りもタップも行いません（銀行・決済系のデフォルト）';

  @override
  String get phoneAppRuleConfirmHint => '画面は読み取り、タップや入力の前に確認します';

  @override
  String get phoneAppRuleNormalHint => '送信などの重要な操作の前にのみ確認します';

  @override
  String get phoneAppRulesTitle => 'アプリルール';

  @override
  String get phoneAppRulesSubtitle => '未登録のアプリは通常どおり扱われ、重要な操作の前には確認します';

  @override
  String get phoneAppRulesUnavailable => 'アプリルールを読み込めません';

  @override
  String get phoneTryLater => 'しばらくしてからお試しください';

  @override
  String get phoneAppRulesChanged => '通常 · 変更済み';

  @override
  String get phoneAppRulesAdd => 'アプリを追加';

  @override
  String get phoneAppRulesAddHint => 'パッケージ名で追加';

  @override
  String get phoneSensitiveActionsNote => 'パスワード・認証コード・決済・システム設定はユーザーが行います';

  @override
  String get phoneAppRulesSaveFailed => '保存できませんでした。しばらくしてからお試しください';

  @override
  String get phoneAppRulesAcceptRisk => 'リスクを理解して変更する';

  @override
  String get phoneAppRulesPackage => 'パッケージ名';

  @override
  String get phoneAppRulesPackageHint => '「設定 → アプリ → アプリ情報」で確認できます';

  @override
  String get phoneAlwaysAllowTitle => '常に許可';

  @override
  String get phoneAlwaysAllowOff => 'オフ';

  @override
  String phoneAlwaysAllowCount(int count) {
    return '$count個のアプリを許可済み';
  }

  @override
  String get phoneAlwaysAllowSwitchHint => '選択したアプリへ確認なしで内容を送信します';

  @override
  String get phoneAlwaysAllowWarning => '選んだアプリに DSH が直接送信します。送信後は取り消せません。';

  @override
  String get phoneAlwaysAllowConfirm => 'オンにする';

  @override
  String get phoneAlwaysAllowAdd => 'アプリを追加';

  @override
  String get phoneAlwaysAllowEmpty => '許可されたアプリはまだありません';

  @override
  String get phoneAlwaysAllowRemove => '削除';

  @override
  String get phoneAlwaysAllowSaveFailed => '保存に失敗しました';

  @override
  String get phoneDndRequiresAndroid => 'Android 14 以降が必要です';

  @override
  String get phoneDndHiddenScreen => '見えないバックグラウンド画面で操作';

  @override
  String get phoneNotReadyYet => 'まだ準備できていません';

  @override
  String get phoneActionFailedLater => '完了できませんでした。しばらくしてからお試しください';

  @override
  String get phoneDndDisabled => '邪魔しないモードをオフにしました';

  @override
  String get phoneDndEnabled => '邪魔しないモードをオンにしました';

  @override
  String get phoneDndShizukuPermissionFailed => '許可されていません。Shizuku の「アプリ管理」で DSH Go を許可してください';

  @override
  String get phoneDndPairedConnect => 'ペアリングが完了しました。「接続」をタップしてください';

  @override
  String get phoneDndTitle => '邪魔しないモード';

  @override
  String get phoneDndSubtitle => '見えない画面で操作するため、スマホの使用を妨げません';

  @override
  String get phoneDndUnsupported => 'この端末では利用できません（Android 14 以降が必要）。';

  @override
  String get phoneDndRequirements => '利用条件';

  @override
  String get phoneDndKeepUnlocked => '画面を点灯し、ロック解除した状態を維持してください。';

  @override
  String get phoneDndReactivate => '端末を再起動した後は再有効化が必要です。';

  @override
  String get phoneDndKeepDebugging => 'Shizuku またはダイレクトADB を使う場合は、Wi‑Fi に接続しワイヤレスデバッグをオンに保ってください。';

  @override
  String get phoneReady => '利用可能';

  @override
  String get phoneDndDirectAdb => 'ダイレクトADB';

  @override
  String get phoneDndChannels => '接続方式';

  @override
  String get phoneDndShizukuFor => 'Shizuku アプリが入っている端末向け';

  @override
  String get phoneDndSuiFor => 'Magisk / KernelSU に Sui モジュールが入っている端末向け';

  @override
  String get phoneDndRootFor => 'root 化済みの端末向け';

  @override
  String get phoneDndAdbFor => '追加アプリ不要・ワイヤレスデバッグを使用';

  @override
  String get phoneDndStateInUse => '接続済み';

  @override
  String get phoneDndStateNotReady => '未準備';

  @override
  String get phoneDndStateUsable => '利用可能';

  @override
  String get phoneDndStateNeedsGrant => '許可待ち';

  @override
  String get phoneDndStateNotRunning => '未起動';

  @override
  String get phoneDndStateNotInstalled => '未インストール';

  @override
  String get phoneDndStateNotFound => '未検出';

  @override
  String get phoneDndStateViaSui => 'Sui 経由で提供';

  @override
  String get phoneDndStateWaiting => '許可待ち';

  @override
  String get phoneDndStateDisconnected => '未接続';

  @override
  String get phoneDndStateNotPaired => '未ペアリング';

  @override
  String get phoneDndShizukuViaSui => 'この端末の Shizuku インターフェースは Sui によって提供されています。Sui をお使いください。';

  @override
  String get phoneDndSuiMissing => 'Sui が見つかりません。Magisk または KernelSU で導入し、端末を再起動してください。';

  @override
  String get phoneDndSuiStopped => 'Sui インターフェースを利用できません。モジュールが有効か確認し、再起動してからお試しください。';

  @override
  String get phoneDndSuiAllSet => 'Sui が起動・許可されました。次にバックグラウンド画面へ接続します。';

  @override
  String get phoneDndSuiPermissionFailed => 'Sui の許可を要求できませんでした。Sui モジュールが有効か確認して再試行してください。';

  @override
  String get phoneDndRootWaiting => 'root 権限の承認を待っています。root マネージャーのダイアログで選択してください。';

  @override
  String get phoneDndRootConnected => 'root に接続しました。切断されたらここで選び直すか、「その他の設定」で「root チャンネルを維持」をオンにします。';

  @override
  String get phoneDndRootConnectedKept => 'root に接続しました。切断後は DSH Go が自動で再申請します。';

  @override
  String get phoneDndRootRetry => 'root 権限を再申請';

  @override
  String get phoneDndInstallShizuku => '先に Shizuku（無料・オープンソース）をインストールしてください。';

  @override
  String get phoneDndOpenShizukuSite => 'Shizuku 公式サイトを開く';

  @override
  String get phoneDndStartShizuku => 'Shizuku を開き、Wi‑Fi 接続中に「ワイヤレスデバッグで開始」を選びます。';

  @override
  String get phoneDndGrantShizukuHint => 'Shizuku は起動済みです。次に DSH Go への許可を与えてください。';

  @override
  String get phoneDndGrantShizuku => 'DSH Go を許可';

  @override
  String get phoneDndShizukuAllSet => 'Shizuku が起動・許可されました。次にバックグラウンド画面へ接続します。';

  @override
  String get phoneDndShizukuCompatibility => 'この Android バージョンには公式版 Shizuku との互換性の問題があります。';

  @override
  String get phoneDndPaired => 'ペアリング済み';

  @override
  String get phoneDndConnected => '接続済み';

  @override
  String get phoneDndDeveloperOptionsStep =>
      '開発者向けオプションを有効化：「デバイス情報」で「ビルド番号」を 7回連続タップします。\n\nXiaomi は「デバイス情報 → 詳細情報と仕様」で「OS バージョン」、vivo は「ソフトウェアバージョン」をタップしてください。';

  @override
  String get phoneDndWirelessDebuggingStep => 'Wi‑Fi に接続し、開発者向けオプション（「システム」や「追加設定」内にあります）で「ワイヤレスデバッグ」をオンにします。';

  @override
  String get phoneDndStartPairingStep => 'ここに戻って「ペアリング開始」をタップすると、DSH から通知が届きます。';

  @override
  String get phoneDndGetPairingCodeStep => '「ワイヤレスデバッグ」で「ペアリングコードによるデバイスのペアリング」をタップし、6桁のコードを控えます。';

  @override
  String get phoneAdbMissingCodeHint => 'システムに表示される6桁のコードが必要です。ワイヤレスデバッグ画面のポートはコードではありません。';

  @override
  String get phoneDndEnterPairingCodeStep => '通知パネルを開いて DSH の通知にペアリングコードを入力し、ペアリング完了後に「接続」をタップします。';

  @override
  String get phoneDndStartPairing => 'ペアリング開始';

  @override
  String get phoneDndPairingNotificationSent => '通知を送信しました。「ワイヤレスデバッグ」でペアリングコードを確認してください';

  @override
  String get phoneDndManualEntry => '手動で入力';

  @override
  String get phoneDndConnect => '接続';

  @override
  String get phoneDndManualEntryHint => '通知に入力欄がない場合は「手動で入力」を使用してください';

  @override
  String get phoneDndXiaomiUsbHint => '「USB デバッグ（セキュリティ設定）」をオンにするには SIM カードの挿入と Xiaomi アカウントへのログインが必要です。';

  @override
  String get phoneDndEnterCodeTitle => 'ペアリングコードを入力';

  @override
  String get phoneDndCodeLabel => '6桁のペアリングコード';

  @override
  String get phoneDndPortLabel => 'ポート（任意）';

  @override
  String get phoneDndPortHint => 'ペアリングコード下の「IP アドレスとポート」にあるコロンの後ろの数字';

  @override
  String get phoneDndPair => 'ペアリング';

  @override
  String get phoneConfirmAsk => '毎回確認する';

  @override
  String get phoneConfirmTask => 'このタスクでは省略';

  @override
  String get phoneConfirmAlways => '常に確認を省略';

  @override
  String get phoneConfirmAskHint => '別アプリ起動・送信・削除・決済の前に確認します';

  @override
  String get phoneConfirmTaskHint => '「このターンで許可」を選ぶと、このターンの通常操作では以後確認しません。';

  @override
  String get phoneConfirmAlwaysHint => '通常の操作は確認なし。画面を読めないときの座標操作だけ確認します';

  @override
  String get phoneConfirmTitle => '確認方式';

  @override
  String get phoneConfirmAlwaysTitle => '常に確認を省略しますか？';

  @override
  String get phoneConfirmAlwaysBody => 'アプリの起動、タップ、送信、削除を確認なしで実行します。画面を読めないときの座標操作は引き続き確認します。';

  @override
  String get phoneConfirmSaveFailed => '変更できませんでした。しばらくしてからお試しください';

  @override
  String get phoneEnableFailed => 'オンにできませんでした。しばらくしてからお試しください';

  @override
  String get phoneDisableFailed => 'オフにできませんでした。しばらくしてからお試しください';

  @override
  String get phoneEnabled => 'オン';

  @override
  String get phoneDisabled => 'オフ';

  @override
  String get phoneOpenAccessibilityFailed => 'システム設定を開けません。「設定 → ユーザー補助」から DSH を探してください';

  @override
  String get phoneOpenAppInfoFailed => 'アプリ情報を開けません。「設定 → アプリ」から DSH Go を探してください';

  @override
  String get phoneStopFailed => '停止できませんでした。フローティングバーまたは通知の「停止」をタップしてください';

  @override
  String get phoneControlTitle => 'スマホ操作';

  @override
  String get phoneControlSubtitle => '画面を読み取り、代わりにタップします（いつでも停止可能）';

  @override
  String get phoneControlWorking => 'スマホを操作中';

  @override
  String get phoneControlTaskNoConfirmHint => 'このタスクでは確認省略 · フローティングバーからも一時停止・停止可能';

  @override
  String get phoneControlFloatingBarHint => 'フローティングバーからも一時停止・停止できます';

  @override
  String get phoneControlAdvanced => '詳細設定';

  @override
  String get phoneDndMoreChannels => 'その他の接続方式（Root / Sui）';

  @override
  String get phoneDndChangeChannel => '接続方式を変更';

  @override
  String get phoneDndPairingHelp => 'ペアリングヘルプ / 手動入力';

  @override
  String get phoneDndConnectHelp => '接続できない場合';

  @override
  String get phoneDndPairNext => '先に開発者向けオプションで「ワイヤレスデバッグ」をオンにし、「ペアリング開始」をタップして通知にコードを入力してください。';

  @override
  String get phoneControlKeepAliveHint => 'システムによりユーザー補助がオフにされるのを防ぎます';

  @override
  String get phoneControlReadingEllipsis => '読み取り中…';

  @override
  String get phoneControlNotReady => '未準備';

  @override
  String get phoneControlNotEnabled => 'オフ';

  @override
  String get phoneControlSafeModeNotLoaded => 'セーフモードでは読み込まれません';

  @override
  String get phoneControlLocalOnly => 'ローカルエンジンでのみ利用可能';

  @override
  String get phoneControlAfterEngineStarts => 'エンジン起動後に有効になります';

  @override
  String get phoneControlNeedsAccessibility => 'あと1歩：ユーザー補助をオンにしてください';

  @override
  String get phoneControlReady => 'スマホ操作の準備完了';

  @override
  String get phoneControlSetup => '準備';

  @override
  String get phoneControlAccessibilityService => 'ユーザー補助サービス';

  @override
  String get phoneControlAccessibilityReconnect => 'サービスに接続できていません。システム設定で一度オフにして、もう一度オンにしてください。';

  @override
  String get phoneControlAccessibilityHint => '画面の読み取りとタップに必要です';

  @override
  String get phoneControlGoSettings => '設定へ';

  @override
  String get phoneControlGoEnable => 'オンにする';

  @override
  String get phoneControlAccessibilityBlocked => 'ユーザー補助のスイッチを押せない場合';

  @override
  String get phoneControlRestrictedAfterAttempt => 'スイッチが自動でオフになる場合はセキュリティ通知を、グレー表示の場合は「制限付き設定」を確認';

  @override
  String get phoneControlRestrictedHint => 'サイドロードしたアプリは先に「制限付き設定を許可」が必要です';

  @override
  String get phoneControlNotifications => '通知';

  @override
  String get phoneControlNotificationsHint => '確認や「停止」ボタンの表示に使用します';

  @override
  String get phoneControlTry => '試してみる';

  @override
  String get phoneControlReadScreen => '現在の画面を読み取る';

  @override
  String get phoneControlReadScreenHint => 'DSH が読み取る内容を確認します（モデルには送信しません）';

  @override
  String get phoneControlEnableAccessibilityFirst => '先にユーザー補助サービスをオンにしてください';

  @override
  String get phoneControlLoading => '読み込み中';

  @override
  String get phoneControlRules => 'ルール';

  @override
  String get phoneControlRecentActions => '最近の操作';

  @override
  String get phoneControlRecentActionsHint => '最近の操作のみを記録し、画面の内容は含みません';

  @override
  String get phoneControlAllActions => 'すべての記録';

  @override
  String get phoneControlModuleNotReady => 'このバージョンではスマホ操作モジュールがまだ準備できていません';

  @override
  String get phoneControlSafeModeUnavailable => 'セーフモードでは利用できません';

  @override
  String get phoneControlSafeModeHint => 'セーフモードではプラグインを読み込みません。通常モードに戻すと利用できます';

  @override
  String get phoneControlRemoteHost => '現在リモートホストに接続中';

  @override
  String get phoneControlCapabilities => 'オンにするとできること';

  @override
  String get phoneControlIntents => 'アラーム・予定作成・ナビ・共有';

  @override
  String get phoneControlNoExtraPermissions => '追加の権限は不要';

  @override
  String get phoneControlReadToTable => '画面を読み取り、表や To-Do に整理';

  @override
  String get phoneControlNeedsAccessibilityHint => 'ユーザー補助の有効化が必要';

  @override
  String get phoneControlTapType => '代わりにタップや入力を実行';

  @override
  String get phoneControlSensitiveHint => '送信や注文の前に確認します（決済はユーザーが行います）';

  @override
  String get phoneDisclosureWhatTitle => '読み取る内容';

  @override
  String get phoneDisclosureWhatBody => '現在の画面テキスト。画像認識モデル使用時はスクリーンショットを含む場合があります。';

  @override
  String get phoneDisclosureWhenTitle => '読み取るタイミング';

  @override
  String get phoneDisclosureWhenBody => 'タスクを始めたとき、または「現在の画面を読み取る」をタップしたときだけです。';

  @override
  String get phoneDisclosureWhoTitle => '送信先';

  @override
  String get phoneDisclosureWhoBody => '選択したクラウドの DeepSeek モデルへ送信されます。カード番号や身分証番号は事前にマスク処理されます。';

  @override
  String get phoneDisclosureNeverTitle => 'デフォルトで行わないこと';

  @override
  String get phoneDisclosureNeverBody => 'パスワードや認証コードの入力、システム設定の変更、銀行・決済アプリの操作はしません。';

  @override
  String get phoneDisclosureStopTitle => 'いつでも停止できます';

  @override
  String get phoneDisclosureStopBody => 'フローティングバーからいつでも一時停止、停止、割り込みができます。操作中は画面をオンにし、ロックを解除しておいてください。';

  @override
  String get phoneDisclosureTitle => 'スマホ操作をオンにする前に';

  @override
  String get phoneDisclosureIntro => 'オンにすると、DSH が画面を読み取って代わりにタップ操作を行えます。まず以下をご確認ください：';

  @override
  String get phoneDisclosureRestartNote => 'オンにするとエンジンが一度再起動され、進行中の応答は中断されます';

  @override
  String get phoneDisclosureNotNow => '今はオンにしない';

  @override
  String get phoneDisclosureAgreeEnable => '同意してオンにする';

  @override
  String get phoneCheckUnknown => '不明';

  @override
  String get phoneCheckYes => 'はい';

  @override
  String get phoneCheckNotYet => 'まだ';

  @override
  String get phoneRomStock => '標準 Android / その他';

  @override
  String get phoneRestrictedAccessibility => 'ユーザー補助';

  @override
  String get phoneRestrictedOpenAccessibility => 'ユーザー補助を開く';

  @override
  String get phoneRestrictedOverlay => 'フローティングウィンドウ';

  @override
  String get phoneRestrictedOpenOverlay => 'フローティングウィンドウを開く';

  @override
  String get phoneRestrictedTryAccessibility => '「ユーザー補助」で DSH のスイッチを一度タップし、「制限付き設定」で「OK」を押すと、次の項目が表示されます。';

  @override
  String get phoneRestrictedOpenInfoStep => 'ここに戻り、「アプリ情報を開く」をタップします。';

  @override
  String get phoneRestrictedBackAccessibility => '「ユーザー補助」に戻り、DSH をオンにします。';

  @override
  String get phoneRestrictedMenuStep => '右上の三点メニューをタップし、「制限付き設定を許可」を選んで画面ロックを認証します。';

  @override
  String get phoneRestrictedTryOverlay => '「他のアプリの上に重ねて表示」で DSH Go のスイッチを一度タップし、「制限付き設定」で「OK」を押すと、次の項目が表示されます。';

  @override
  String get phoneRestrictedBackOverlay => '「フローティングウィンドウ」設定に戻り、DSH Go をオンにします。';

  @override
  String get phoneRestrictedHuaweiOverlay => 'HarmonyOS 4 以前では通常この手順は不要です。「他のアプリの上に重ねて表示」で DSH Go をオンにしてください。';

  @override
  String get phoneRestrictedHuaweiAccessibility => 'HarmonyOS 4 以前では通常この手順は不要です。「ユーザー補助」で DSH をオンにしてください。';

  @override
  String get phoneRestrictedVivoNote => 'OriginOS のバージョンにより場所が異なる場合があります。右上に三点メニューがない場合はアプリ情報の一番下までスクロールしてください。';

  @override
  String get phoneRestrictedAdvancedStep => '「詳細設定」にある「制限付き設定を許可」をオンにします。';

  @override
  String get phoneRestrictedOppoNote => '項目が見つからない場合は、標準のファイルマネージャーで DSH のパッケージを開き、上書きインストールしてください。データは残ります。';

  @override
  String get phoneRestrictedHuaweiNote => 'ユーザー補助で「制限付き設定」と表示された場合は、「標準 Android / その他」の手順に従ってください。';

  @override
  String get phoneRestrictedTitle => '制限付き設定を許可';

  @override
  String get phoneRestrictedSteps => '手順';

  @override
  String get phoneRestrictedDiagram => '図解';

  @override
  String get phoneRestrictedOpenInfo => 'アプリ情報を開く';

  @override
  String get phoneRestrictedOpenOverlayFailed => 'フローティングウィンドウ設定を開けません。「設定」で「他のアプリの上に重ねて表示」または「フローティング」を検索してください';

  @override
  String get phoneRestrictedOpenAccessibilityFailed => 'ユーザー補助設定を開けません。「設定」で「ユーザー補助」を検索してください';

  @override
  String get phoneRestrictedFootnote => '名称は機種により異なります。設定で「制限」を検索してください。解決しない場合は端末を再起動してください。';

  @override
  String get phoneRestrictedAppInfo => 'アプリ情報';

  @override
  String get phoneRestrictedPermissionsManager => '権限管理';

  @override
  String get phoneRestrictedBatterySaver => '省電力設定';

  @override
  String get phoneRestrictedAdvanced => '詳細設定';

  @override
  String get phoneRestrictedPermissions => '権限';

  @override
  String get phoneRestrictedBattery => 'バッテリー';

  @override
  String get phoneRestrictedDiagramAdvanced => '図解：アプリ情報で「詳細設定」をタップし、「制限付き設定を許可」をオンにします';

  @override
  String get phoneRestrictedDiagramMenu => '図解：アプリ情報で右上の三点メニューをタップし、「制限付き設定を許可」を選択します';

  @override
  String get phoneRestrictedCaptionAdvanced => '①「詳細設定」をタップ';

  @override
  String get phoneRestrictedCaptionMenu => '① 右上の三点メニューをタップ';

  @override
  String get phoneRestrictedCaptionToggle => '② このスイッチをオン';

  @override
  String get phoneRestrictedCaptionOption => '② この項目を選択';

  @override
  String get phoneScreenReadFailed => '画面を読み取れませんでした';

  @override
  String get phoneScreenUnknownReason => '原因不明';

  @override
  String get phoneScreenReadFailedHint => 'ユーザー補助がオンか確認してください。パスワードや決済画面はシステムにより読み取りが制限されます';

  @override
  String get phoneScreenCurrent => '現在の画面';

  @override
  String get phoneScreenEmpty => '（画面上に読み取れるテキストがありません）';

  @override
  String get phoneScreenReadNote => 'モデルにはこのテキストが見えます（今回の読み取り内容はモデルに送信されていません）';

  @override
  String get phoneFailureSafeStartup => 'セーフモードでも起動できませんでした';

  @override
  String get phoneFailureSafeStartupHint => 'グローバル設定またはランタイムの問題の可能性が高いです';

  @override
  String get phoneFailureKilled => 'エンジンがシステムに終了されました';

  @override
  String get phoneFailureKilledHint => 'メモリ不足または省電力制限が原因の可能性が高いです';

  @override
  String get phoneFailureLaunch => 'ローカルランタイムを起動できませんでした';

  @override
  String get phoneFailureLaunchHint => 'ログで原因を確認するか、リモートホストに接続して続行してください';

  @override
  String get phoneFailureTawcHint => 'PRoot で起動できませんでした。tawcroot に切り替えられます。データに影響はありません。';

  @override
  String get phoneFailureRetryWithTawcroot => 'tawcroot で起動';

  @override
  String get phoneFailureReinstallEngine => 'エンジンのみ再インストール';

  @override
  String get phoneFailureReinstallEngineBody =>
      'DSH、Node.js、pnpm、起動スクリプトを同梱版に戻します。これらへの変更は失われます。ワークスペース、設定、プラグインは残ります。';

  @override
  String get phoneFailureNoSpaceHint => '空き容量を確保してから再試行してください';

  @override
  String get phoneFailureStartup => 'DSH の起動に失敗しました';

  @override
  String get phoneFailureCrashedEarly => 'DSH が起動直後にクラッシュしました';

  @override
  String get phoneFailureCrashedLate => 'DSH が実行中にクラッシュしました';

  @override
  String get phoneFailureFatal => 'エンジンから致命的なエラーが報告されました';

  @override
  String get phoneFailureRestore => '設定を復元';

  @override
  String get phoneFailureDisableThirdParty => 'サードパーティプラグインを無効化';

  @override
  String get phoneFailureEnterSafe => 'セーフモードに入る';

  @override
  String get phoneFailureStartNormal => '通常起動';

  @override
  String get phoneFailureGlobalPatch => 'グローバルパッチ';

  @override
  String get phoneFailureEnvironment => '環境変数';

  @override
  String get phoneSafeMoveAsideTitle => '先にこれらのファイルを退避しますか？';

  @override
  String get phoneSafeMoveAsideNote => 'セーフモードでも読み込まれるファイルです。名前に .off-時刻 を付けるだけなので、いつでも戻せます。';

  @override
  String get phoneSafeStartDirectly => 'そのまま起動';

  @override
  String get phoneSafeMoveAsideStart => '退避して起動';

  @override
  String get phoneSafeNoRestoreNeeded => '設定は前回の正常起動時と同じため、復元は不要です';

  @override
  String get phoneSafeNoRestoreRecord => '正常に動作していた設定の記録がまだありません';

  @override
  String get phoneSafeRestoreTitle => '前回の正常な設定を復元しますか？';

  @override
  String get phoneSafeRestoreStart => '復元して起動';

  @override
  String get phoneSafeRestoredStarting => '前回の正常な設定を復元しました。起動中…';

  @override
  String get phoneSafeRestoreFailed => '復元できませんでした';

  @override
  String get phoneSafeStopIncomplete => 'エンジンが停止しなかったため、設定は変更していません。ログを確認して再試行してください。';

  @override
  String get phoneSafeRestartIncomplete => '設定は変更済みですが、エンジンがまだ停止していません。停止後に起動してください。';

  @override
  String get phoneSafeRestoreIntro => 'DSH を前回の正常動作時の設定に戻します：';

  @override
  String get phoneSafeRestoreSettings => '• 設定をその時点のバージョンへ戻す（現在の設定はバックアップ保存）';

  @override
  String get phoneSafeRestoreNote => 'プラグインは削除されず、ネット接続も不要です。';

  @override
  String get phoneSafeDisableThirdPartyTitle => 'サードパーティプラグインを無効化して通常再起動しますか？';

  @override
  String get phoneSafeDisableThirdPartyStart => '無効化して再起動';

  @override
  String get phoneSafeDisableThirdPartyNone => '現在有効なサードパーティプラグインはありません';

  @override
  String get phoneSafeDisableThirdPartyIntro => '次のサードパーティ製プラグインを無効にし、通常モードで再起動します：';

  @override
  String get phoneSafeDisableThirdPartyNote => 'プラグインは削除されません。チャットと設定も残ります。';

  @override
  String get phoneSafeDisableThirdPartyStarting => 'サードパーティプラグインを無効化しました。通常起動中…';

  @override
  String get phoneSafeDisableThirdPartyReopening => 'サードパーティプラグインを無効化しました。反映のためアプリを再起動しています…';

  @override
  String get phoneSafeDisableThirdPartyFailed => 'サードパーティプラグインを無効化できませんでした';

  @override
  String get phoneSafeDisableThirdPartySettings => 'サードパーティプラグインを無効化して再起動';

  @override
  String get phoneSafeLeaveTitle => '通常モードに戻りますか？';

  @override
  String get phoneSafeLeaveBody => '元の設定とプラグインで起動します。セーフモード中に変更した Web 版の設定は失われます。';

  @override
  String get phoneSafeLeave => '通常モードに戻る';

  @override
  String get phoneSafeMovePatch => 'パッチを退避';

  @override
  String get phoneSafeMoveFiles => 'ファイルを退避';

  @override
  String get phoneSafeFailureLog => '失敗前後のログ';

  @override
  String get phoneSafeFailureLogEmpty => '失敗時の出力は記録されていません';

  @override
  String get phoneSafeBannerTitle => 'セーフモード · プラグイン未読み込み';

  @override
  String get phoneSafeBannerProbation => '通常モードを試運転中';

  @override
  String get phoneSafeBannerProbationHint => '2分以内にエラーがなければ復旧完了、問題が起きれば自動でセーフモードに戻ります';

  @override
  String get phoneSafeBannerRunningHint => 'チャットは残っています。設定を修復してから通常モードへ戻ってください';

  @override
  String get phoneSafeBannerFailedHint => 'セーフモードでも起動できませんでした。エンジン画面を確認してください';

  @override
  String get phoneSafeBannerStoppedHint => 'エンジンは停止中です。次回もセーフモードで起動します';

  @override
  String get phoneSafeRepair => '修復を手伝って';

  @override
  String get phoneSafeReasonStartup => '2回連続で起動に失敗';

  @override
  String get phoneSafeReasonProbation => '通常モード復帰後に再びクラッシュ';

  @override
  String get phoneSafeReasonManual => '手動で有効化';

  @override
  String get phoneSafeNormalSettingsHint => '元の設定とプラグインで再起動';

  @override
  String get phoneSafeStartSettings => 'セーフモードで起動';

  @override
  String get phoneSafeStartSettingsHint => 'プラグインを読み込まずに起動問題を切り分け';

  @override
  String get phoneSafeAutoSettings => '自動でセーフモードに入る';

  @override
  String get phoneSafeAutoSettingsHint => '起動失敗が続いたときに自動で有効化';

  @override
  String get phoneAccentMist => 'ミストブルー';

  @override
  String get phoneAccentDaiqing => '藍緑';

  @override
  String get phoneAccentDusk => 'ダスクパープル';

  @override
  String get phoneAccentTurquoise => 'ターコイズ';

  @override
  String get phoneAccentAmber => 'アンバー';

  @override
  String get phoneAccentGraphite => 'グラファイト';

  @override
  String get phoneAccentCustom => 'カスタム';

  @override
  String phoneEngineInstallPercent(int percent) {
    return 'インストール中 · $percent%';
  }

  @override
  String phoneEngineStatusSemantics(String prefix, String status) {
    return '$prefixエンジン：$status';
  }

  @override
  String phoneLogLineCount(int count) {
    return '$count行';
  }

  @override
  String phoneSafeDisableThirdPartySettingsHint(int count) {
    return '有効なサードパーティプラグイン $count個を無効化して通常再起動します（アンインストールやチャット削除はしません）';
  }

  @override
  String phoneLogCopiedLines(int count) {
    return '$count行をコピーしました';
  }

  @override
  String phoneAppRuleDefault(String rule) {
    return 'デフォルト：$rule';
  }

  @override
  String phoneAppRulesLoosenTitle(String app) {
    return 'DSH に「$app」の操作を許可しますか？';
  }

  @override
  String phoneAppRulesSkipStepsTitle(String app) {
    return '「$app」での毎回確認をオフにしますか？';
  }

  @override
  String phoneDndBrowserFailed(String url) {
    return 'ブラウザを開けません。URL：$url';
  }

  @override
  String phoneDndChannelReady(String channel) {
    return '$channel · バックグラウンド接続済み';
  }

  @override
  String phoneDndChannelStatus(String channel, String reason) {
    return '$channel · $reason';
  }

  @override
  String phoneDndUsing(String channel) {
    return '$channel で接続中';
  }

  @override
  String phoneDndEnableWith(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'shizuku': 'Shizuku でオンにする',
      'sui': 'Sui でオンにする',
      'root': 'Root でオンにする',
      'adb': 'ダイレクトADB でオンにする',
      'other': '邪魔しないモードをオンにする',
    });
    return '$_temp0';
  }

  @override
  String phoneDndSwitchTo(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'shizuku': 'Shizuku に切り替え',
      'sui': 'Sui に切り替え',
      'root': 'Root に切り替え',
      'adb': 'ダイレクトADB に切り替え',
      'other': 'このチャンネルに切り替え',
    });
    return '$_temp0';
  }

  @override
  String phoneControlWorkingApp(String app) {
    return '「$app」を操作中';
  }

  @override
  String phoneControlPolicySummary(int denied, int confirmed) {
    return '操作しない $denied件 · 毎回確認 $confirmed件';
  }

  @override
  String phoneControlRemoteHint(String host) {
    return '「$host」上の DSH はこのスマホを操作できません。「ローカル」へ切り替えると利用できます';
  }

  @override
  String phoneRestrictedSubtitle(String place) {
    return 'サイドロードしたアプリはこの項目を許可すると「$place」のスイッチが押せるようになります';
  }

  @override
  String phoneRestrictedDone(String place) {
    return '「$place」はオンになりました。戻って大丈夫です';
  }

  @override
  String phoneFailurePlugins(String plugins) {
    return 'プラグイン「$plugins」が原因の可能性があります';
  }

  @override
  String phoneFailureRequired(String components) {
    return '必須コンポーネント $components が起動チェックに通りませんでした';
  }

  @override
  String phoneSafeRestoreAt(String when) {
    return 'DSH を $when に正常動作していた設定に戻します：';
  }

  @override
  String phoneSafeRestoreDisable(String plugins) {
    return '• 無効化：$plugins';
  }

  @override
  String phoneSafeRestoreChanged(String plugins) {
    return '  （$plugins はその後更新されたため、いったん無効化します）';
  }

  @override
  String phoneSafeRestoreEnable(String plugins) {
    return '• 再有効化：$plugins';
  }

  @override
  String phoneSafeTodayTime(String time) {
    return '今日 $time';
  }

  @override
  String phoneSafeReasonPlugins(String plugins) {
    return '2回連続で起動に失敗（原因候補プラグイン：$plugins）';
  }

  @override
  String get phoneListSeparator => '、';

  @override
  String get phonePluginQuoteSeparator => '」「';

  @override
  String phoneEngineRunningAt(String address) {
    return '実行中 · $address';
  }

  @override
  String phoneEngineSafeAt(String address) {
    return 'セーフモード · $address';
  }

  @override
  String get phoneAppRulesLoosenBody => '銀行・決済アプリは自動操作を不正と判断し、ログイン制限やアカウント凍結を行うことがあります。';

  @override
  String get phoneAppRulesSkipStepsBody => 'WeChat などは自動操作を検知して強制ログアウトさせることがあります。「通常どおり」では、送信などの重要な操作だけ確認します。';

  @override
  String get phoneResetDeletesChatsWorkspaces => 'チャットとワークスペース';

  @override
  String get phoneResetBodyChatsWorkspaces => 'チャットとワークスペースを削除してから、ランタイムを再インストールします。';

  @override
  String get phoneResetDeletesWithPlugins => 'チャット・ワークスペース・プラグイン・設定';

  @override
  String get phoneResetBodyWithPlugins => 'チャット・ワークスペース・プラグイン・設定を削除してから、ランタイムを再インストールします。';

  @override
  String get phoneResetDeletesWithUi => 'チャット・ワークスペース・画面設定・スキル';

  @override
  String get phoneResetBodyWithUi => 'チャット・ワークスペース・画面設定・スキルを削除してから、ランタイムを再インストールします。';

  @override
  String get phoneResetDeletesEverything => 'チャット・ワークスペース・プラグイン・設定・画面設定・スキル';

  @override
  String get phoneResetBodyEverything => 'チャット・ワークスペース・プラグイン・設定・画面設定・スキルを削除してから、ランタイムを再インストールします。';

  @override
  String phoneEngineStorageDetails(String needed, String free) {
    return 'ストレージ容量が不足しています：約 $needed MB 必要（現在 $free MB 空き）';
  }

  @override
  String get phoneControlEnabledRestarting => 'オン · エンジンを再起動中';

  @override
  String get phoneControlDisabledRestarting => 'オフ · エンジンを再起動中';

  @override
  String get phoneControlEnabledPending => 'オン · エンジン起動後に有効になります';

  @override
  String get phoneReturnAfterDone => '完了後に DSH Go へ戻る';

  @override
  String get phoneReturnAfterDoneHint => 'フローティングバーを閉じ、チャット画面に戻って結果を表示';

  @override
  String get phoneFloatingBar => 'フローティングバー';

  @override
  String get phoneIdleOpacity => '待機時の不透明度';

  @override
  String get phoneAutoCollapse => '待機時に自動で折りたたむ';

  @override
  String get phoneAutoCollapseHint => 'しばらく操作がないと小さな丸になります';

  @override
  String get phoneEdgeGlow => '画面エッジのグロー演出';

  @override
  String get phoneEdgeGlowHint => '操作中に画面の周囲に光の演出を表示します';

  @override
  String get phoneGlowOnActionOnly => '操作中のみ点灯';

  @override
  String get phoneGlowOnActionOnlyHint => '思考中、一時停止中、確認待ちのときは消灯します';

  @override
  String get phoneSystemIsland => 'システムのアイランドに表示';

  @override
  String get phoneSystemIslandHint => '進行状況をシステムのアイランドやステータスバーに表示';

  @override
  String get phoneCheckLiveSettings => 'ライブアクティビティの設定を確認';

  @override
  String get phoneSystemIslandOff => '先に通知設定で「ライブアクティビティ」をオンにしてください';

  @override
  String get phoneSystemIslandUnsupported => 'この端末には利用できるシステムアイランドがないため、フローティングバーを使用します';

  @override
  String get phoneDeveloperOptions => '開発者向けオプション';

  @override
  String get phoneStartupTimeout => 'ローカルエンジンの起動タイムアウト';

  @override
  String get phoneStartupTimeoutHint => '起動が遅い端末では長めに。デフォルトは3分';

  @override
  String get phoneDirectEngine => 'ローカルエンジンを直接起動';

  @override
  String get phoneDirectHint => '実験的機能。次回起動から有効です。ブロックする端末では自動で互換起動に切り替わります。';

  @override
  String get phoneDirectFailedHint => '直接起動に失敗し、互換起動に切り替えました。エンジンを停止すると再度オンにできます。';

  @override
  String get phoneDirectCompatibleHint => '今回は互換起動でした。次回起動時に再試行します';

  @override
  String get phoneDirectStopFirst => '起動方式を切り替える前に、ローカルエンジンを停止してください。';

  @override
  String get phoneDirectSafeHint => 'セーフモードでは互換起動。通常モードに戻ると有効になります';

  @override
  String get phoneDirectNeedsRuntime => 'このオプションには直接起動対応のランタイムが必要です。';

  @override
  String get phoneDirectChangeFailed => '起動方式を切り替えられませんでした。ローカルエンジンを停止してから再試行してください。';

  @override
  String get phoneTawcEngine => 'tawcroot 高速起動';

  @override
  String get phoneTawcHint => '起動が約3倍速くなり、パッケージ導入も高速化。失敗時は互換起動に切り替わります。次回起動から有効で、「直接起動」とはどちらか一方です。';

  @override
  String get phoneTawcFailedHint => 'tawcroot の起動に失敗し、互換起動に切り替えました。エンジンを停止すると再度オンにできます。';

  @override
  String get phoneTawcUnavailable => 'このビルドには tawcroot が含まれていないか、Android 10 未満です';

  @override
  String get phoneLaunchTawcroot => 'tawcroot';

  @override
  String get phoneTawcLaunchFailed => 'tawcroot の起動に失敗しました';

  @override
  String get phoneTawcUnsupported => '今回の起動設定は tawcroot 未対応のため、一時的に互換起動を使用します';

  @override
  String get phoneActualLaunchMode => '現在の実行方式';

  @override
  String get phoneLaunchNotObserved => '未起動';

  @override
  String get phoneLastLaunchSelection => '前回の起動方式';

  @override
  String get phoneDirectRejectedReason => '互換起動の理由';

  @override
  String get phoneLaunchFailureReason => '前回の起動失敗';

  @override
  String get phoneReturnCompatible => '互換起動に戻す';

  @override
  String get phoneLaunchDirect => '直接起動';

  @override
  String get phoneLaunchCompatible => '互換起動';

  @override
  String get phoneDirectIncompatibleFiles => 'プラグインファイル未整理のため互換起動を使用中';

  @override
  String get phoneDirectNotEnoughSpace => '空き容量不足のため互換起動を使用中';

  @override
  String get phoneDirectMigrationFailed => 'ファイル整理が未完了のため互換起動を使用中';

  @override
  String get phoneDirectLaunchFailed => '直接起動に失敗しました';

  @override
  String get phoneLaunchStartFailed => '起動を完了できませんでした';

  @override
  String phoneLaunchExited(String code) {
    return '終了コード $code';
  }

  @override
  String get phoneDndManualConnect => 'ポート指定で接続';

  @override
  String get phoneDndConnectPortLabel => '接続ポート';

  @override
  String get phoneDndConnectPortHint => '「ワイヤレスデバッグ」画面の「IP アドレスとポート」で、コロンの後の数字を入力します。';

  @override
  String get phonePreviewTitle => 'バックグラウンド画面のライブプレビュー';

  @override
  String get phonePreviewDescription => '画像は端末内のみ。表示専用です';

  @override
  String get phonePreviewOpen => 'バックグラウンド画面を見る';

  @override
  String phonePreviewTask(String taskId) {
    return 'タスク $taskId をプレビュー';
  }

  @override
  String get phonePreviewInUse => '別のタスクをプレビュー中です';

  @override
  String get phonePreviewOff => 'タスクが終了したか、プレビューがオフです';

  @override
  String get phonePreviewUnavailable => '現在プレビューできません';

  @override
  String get phonePreviewWaiting => 'バックグラウンド画面の新しい映像を待機中';

  @override
  String get phoneViewportTitle => 'バックグラウンド画面の向き';

  @override
  String get phoneViewportDescription => '次に作成するバックグラウンド画面から有効です。';

  @override
  String get phoneViewportPortrait => '縦向き';

  @override
  String get phoneViewportLandscape => '横向き';

  @override
  String get phoneResumeTask => 'スマホ操作を再び許可';

  @override
  String get phoneResumeTaskHint => '再開するとスマホ操作を続けられます。完了した操作は繰り返しません';

  @override
  String get phoneResumeTaskFailed => '再開できませんでした。直前の操作がまだ終了処理中の可能性があります。';

  @override
  String phoneStoppedTask(int task) {
    return 'スマホタスク $task を停止しました';
  }

  @override
  String get phoneTaskDrainingHint => '直前の操作の終了とバックグラウンド画面のクリーンアップを待機中です。';

  @override
  String get phoneTaskCleanupFailedHint => 'このタスクがまだ画面を使用中です。他のタスクは待機します';

  @override
  String phoneFinishingTask(int task) {
    return 'スマホタスク $task を終了処理中';
  }

  @override
  String get phoneCleanupRetry => 'クリーンアップを再試行';

  @override
  String get phoneCleanupRetryFailed => 'バックグラウンド画面をまだ解放できていません';

  @override
  String get phoneSelfCheckTitle => 'スマホ操作のセルフチェック';

  @override
  String get phoneOperatorModelTitle => '高速スマホ操作';

  @override
  String get phoneOperatorModelHint => '各操作は高速なモデルが行い、メインモデルは目標だけを決めます。メインモデルが十分速ければオフにできます。';

  @override
  String get phoneOperatorModelOff => 'オフ';

  @override
  String get phoneOperatorModelOffDetail => 'メインモデルが直接スマホを操作';

  @override
  String get phoneSelfCheckTechnicalDetails => '技術詳細';

  @override
  String get phoneLocalOcrSummary => '端末内で認識します。結果はモデルへ送信される場合があり、SDK は利用統計を収集します。';

  @override
  String get phoneLocalOcrPrivacyDetails => 'プライバシー詳細';

  @override
  String get phoneTraceSelfCheckScope => '現在の画面を3回読み取り、所要時間を記録します。モデルは使いません。';

  @override
  String get phoneTraceSelfCheckTiming => 'T は合計時間、Σ は3回の読み取りの合計、R は残りの時間です。';

  @override
  String get phoneSelfCheckScope => 'バックグラウンド画面がタッチを受け取れるか確認';

  @override
  String get phoneSelfCheckStart => 'チェック開始';

  @override
  String get phoneSelfCheckCancel => 'キャンセル';

  @override
  String get phoneSelfCheckRefresh => '状態を更新';

  @override
  String get phoneSelfCheckSave => 'レポートを保存';

  @override
  String get phoneSelfCheckSaving => '保存中…';

  @override
  String get phoneSelfCheckSaved => 'レポートを ダウンロード/DSH-Go に保存しました';

  @override
  String get phoneSelfCheckSaveFailed => 'レポートを保存できませんでした。';

  @override
  String get phoneSelfCheckReportHint => 'レポートは結果のみで、画像、文字、アカウント情報は含みません';

  @override
  String phoneSelfCheckRunState(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'idle': '未チェック',
      'running': 'チェック中…',
      'cleaning': '後処理中…',
      'done': 'チェック完了',
      'cancelled': 'キャンセルしました',
      'other': '状態を取得できません',
    });
    return '$_temp0';
  }

  @override
  String phoneSelfCheckStepState(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'not_run': '未チェック',
      'running': '実行中',
      'pass': '正常',
      'fail': '失敗',
      'skipped': 'スキップ',
      'unknown': '不明',
      'cancelled': 'キャンセル',
      'other': '不明',
    });
    return '$_temp0';
  }

  @override
  String phoneSelfCheckStage(String stage) {
    String _temp0 = intl.Intl.selectLogic(stage, {
      'device': '端末の状態',
      'channel': '接続チャンネル',
      'display': 'バックグラウンド画面の作成',
      'input_probe': 'タッチの受信',
      'launch': 'アプリを開く',
      'tree': '要素の読み取り',
      'tap': 'ボタンのタップ',
      'scroll': 'スクロール',
      'back': '戻る',
      'text_ascii': '英字の入力',
      'text_zh': '中国語の入力',
      'capture': 'スクリーンショット',
      'continuity': '画面の更新',
      'main': 'メイン画面への影響なし',
      'ocr': '文字認識',
      'cleanup': '後片付け',
      'other': 'その他',
    });
    return '$_temp0';
  }

  @override
  String phoneSelfCheckReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'busy': '端末またはチャンネルが使用中です。しばらくしてからお試しください。',
      'unsupported': 'この端末はこのチェックに対応していません。',
      'cancelled': 'チェックをキャンセルしました。',
      'disabled': 'スマホ操作がオフです。',
      'locked': '先に端末のロックを解除してください。',
      'identity': '途中で接続が変わりました。もう一度チェックしてください。',
      'invalid': '有効な結果を取得できません。もう一度お試しください。',
      'display': 'バックグラウンド画面を作成できませんでした。',
      'input_window': 'テスト画面の準備ができていません。もう一度お試しください。',
      'input': 'テスト用のタッチが届きませんでした。',
      'cleanup': 'バックグラウンド画面を片付けられませんでした。チャンネルを再接続してください。',
      'denied': 'システムがこの操作を拒否しました。',
      'timeout': '時間切れです。もう一度お試しください。',
      'foreground': 'この画面を開いたままチェックを開始してください。',
      'receiver': 'チェックを開始できません。アプリを開き直してください。',
      'channel': '選択したチャンネルに接続できません。「邪魔しないモード」で接続を確認してください。',
      'unavailable': '端末またはチャンネルを一時的に利用できません。',
      'target_unavailable': 'テスト画面が開きませんでした。もう一度お試しください。',
      'target_changed': '途中でテスト画面が変わりました。もう一度チェックしてください。',
      'target_cleanup': 'テスト画面を閉じられませんでした。チャンネルを再接続してください。',
      'target_main': 'テスト画面がメイン画面に表示されたため、中止しました。',
      'target_readback': 'タップまたは入力の結果が一致しません。',
      'tree_cleanup': '画面の読み取りが正常に終了しませんでした。チャンネルを再接続してください。',
      'target_launch': 'テスト画面を開けませんでした。',
      'frame_unavailable': 'バックグラウンド画面の映像を取得できません。もう一度お試しください。',
      'frame_mismatch': '映像がテスト画面と一致しません。',
      'continuity': '画面が正常に更新されませんでした。',
      'main_changed': 'チェック中にメイン画面が変化しました。ご自身の操作によるものかもしれません。',
      'main_unchanged': 'チェック中、メイン画面に変化はありませんでした。',
      'main_incomplete': 'メイン画面を最後まで確認できませんでした。',
      'not_installed': 'このチェックに文字認識は含まれません。',
      'other': '問題が発生しました。もう一度お試しください。',
    });
    return '$_temp0';
  }

  @override
  String get phoneSelfCheckTargetScope => 'テスト画面を開き、読み取りとタップを確認';

  @override
  String get phoneSelfCheckProfileChoice => 'チェック内容';

  @override
  String phoneSelfCheckProfile(String profile) {
    String _temp0 = intl.Intl.selectLogic(profile, {
      'probe_b': 'タッチ',
      'target_c1': '読み取りとタップ',
      'target_c2': '入力と画面',
      'other': '不明',
    });
    return '$_temp0';
  }

  @override
  String phoneSelfCheckReportProfile(String profile) {
    String _temp0 = intl.Intl.selectLogic(profile, {
      'probe_b': '結果 · タッチ',
      'target_c1': '結果 · 読み取りとタップ',
      'target_c2': '結果 · 入力と画面',
      'other': '結果',
    });
    return '$_temp0';
  }

  @override
  String get phoneSelfCheckTargetC2Scope => 'さらに文字入力、スクリーンショット、画面更新も確認';

  @override
  String phoneTaskWaiting(int taskId) {
    return 'タスク $taskId · リソース待機中';
  }

  @override
  String phoneTaskWaitingApp(String packageName, int seconds) {
    return 'アプリ $packageName を待機中（$seconds秒経過）。';
  }

  @override
  String phoneTaskWaitingUnknown(int seconds) {
    return '画面リソースを待機中（アプリ未特定・$seconds秒経過）。';
  }

  @override
  String phoneTaskWaitingScreen(String screen, int seconds) {
    return '$screenを待機中（$seconds秒経過）。';
  }

  @override
  String get phoneTaskMainResource => 'メイン画面';

  @override
  String get phoneTaskBackgroundResource => 'バックグラウンド画面';

  @override
  String get phoneInterruptionTitle => '前回のスマホタスクの完了が未確認です';

  @override
  String get phoneInterruptionLoading => '中断タスクの記録を読み込み中…';

  @override
  String get phoneInterruptionStorageError => 'タスクの記録を読み書きできません。もう一度お試しください';

  @override
  String get phoneInterruptionCorrupt => 'タスクの記録が破損しています。前回の操作は反映済みかもしれません。再作成しても操作は繰り返されません。';

  @override
  String get phoneInterruptionRebuild => '記録を再構築';

  @override
  String get phoneInterruptionNoticeTitle => '前回のスマホタスクが途中で中断されました';

  @override
  String get phoneInterruptionUnknownAction => '操作内容の記録なし';

  @override
  String phoneInterruptionHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'アプリ終了時に $count 件のタスクが中断されました。該当アプリで結果を確認してください。',
      one: 'アプリ終了時にこのタスクが中断されました。該当アプリで結果を確認してください。',
    );
    return '$_temp0';
  }

  @override
  String get phoneInterruptionAcknowledge => '確認しました・続行';

  @override
  String get phoneInterruptionRetry => '保存・読み込みを再試行';

  @override
  String get phoneInterruptionActionFailed => 'タスク記録がまだ確認されていません。もう一度お試しください';

  @override
  String get phoneLocalOcrTitle => 'テキスト認識';

  @override
  String get phoneAutoDismissTitle => 'ポップアップを自動で閉じる';

  @override
  String get phoneAutoDismissSummary => '「スキップ」「あとで」などのポップアップを自動で閉じます';

  @override
  String get phoneLocalOcrUnknown => '設定を読み込めません。更新してもう一度お試しください';

  @override
  String get phoneLocalOcrDisclosure => '認識は端末内で行い、画像と文字を Google に送りません。Google の SDK は機種、アプリのバージョン、処理時間などの統計を収集します。';

  @override
  String get phoneLocalOcrDetails => '画像と認識した文字は、設定したモデルに送られることがあります。オフにすると認識は止まりますが、それまでの統計は送信される場合があります。';

  @override
  String get phoneBackgroundParallelTitle => 'バックグラウンドタスク上限';

  @override
  String phoneBackgroundParallelStatus(int configured, int effective, int held) {
    return '設定上限：$configured · 利用可能：$effective · 使用中：$held';
  }

  @override
  String get phoneBackgroundParallelDescription => '新しいタスクにのみ適用されます';

  @override
  String phoneBackgroundParallelChoice(int limit) {
    return 'バックグラウンドタスクスロット $limit個';
  }

  @override
  String get phoneBackgroundParallelOff => 'チャンネル接続後に有効になります';

  @override
  String get phoneBackgroundParallelUnsupported => 'この端末では現在バックグラウンド操作を利用できません。';

  @override
  String get phoneBackgroundParallelConnection => '接続すると新しいバックグラウンドタスクを開始できます';

  @override
  String get phoneBackgroundParallelBusy => 'チャンネルを準備中です。しばらくしてからお試しください';

  @override
  String get phoneGateRetest => 'このチャンネルを再チェック';

  @override
  String get phoneBackgroundParallelSerial => 'この接続で同時に実行できるバックグラウンドタスクは1つです';

  @override
  String phoneSkillBundleRevision(String revision) {
    return 'ルート版数：$revision';
  }

  @override
  String get phoneSkillReplayReview => 'スマホルートを確認';

  @override
  String get phoneSkillReplaySourceChanged => 'ローカルセッションまたは接続が変更されました。現在のローカルチャットから選び直してください';

  @override
  String get phoneSkillReplayUnavailable => 'このルートは今は再生できませんが、通常のスキルとして使えます。';

  @override
  String get phoneSkillReplayConfirm => 'このルートと今回選択したアプリを確認しました。';

  @override
  String get phoneSkillReplayToComposer => '現在のチャットに入力';

  @override
  String phoneSkillReplayStartText(String request) {
    return '端末側でスマホルートを選択・確認済みです。引数 $request で mcp__phone__replay のみを呼び出してください。利用不可または拒否された場合はユーザー／モデルへ引き継ぎ、通常操作として再生しないでください。';
  }

  @override
  String get phoneSkillReplayQueue => 'ルートを送信（キュー）';

  @override
  String get phoneSkillReplayQueued => '送信済み。実行待ちです';

  @override
  String get phoneSkillReplaySendUncertain => 'メッセージが送信されたか確認できません。元のチャットを確認してください。';

  @override
  String get phoneIosServiceTitle => 'iOS 自動化サービス';

  @override
  String get phoneIosServiceHint => '必要なときに起動し、タスク終了後に停止します';

  @override
  String get phoneIosSetupHint => 'ループバック VPN を接続したままにしてください。初回は最大30分の操作許可が必要です。';

  @override
  String get phoneIosReturnHint => 'タスク完了後、現在のチャットに戻ります';

  @override
  String get phoneIosNeedsSetup => 'ランナーの準備ができていません。ローカルエンジンと開発者環境の設定を確認してください。';

  @override
  String get phoneRuntimeUpgradeObservationFailed =>
      '古いエンジンが動作中の可能性があるため、更新を中断しました。端末を再起動してお試しください。リセットやアンインストールはしないでください。';

  @override
  String get phoneEngineUpdateHint => 'アプリと一緒に更新されます。タップで更新内容を表示';

  @override
  String get phoneEngineBundledVersion => '内蔵バージョン';

  @override
  String get phoneScreenshotLabelsTitle => 'スクリーンショットに要素番号を表示';

  @override
  String get phoneScreenshotLabelsSummary => 'スクリーンショットの要素に枠と番号を付けます';

  @override
  String get phoneSelfCheckNoReport => 'チェックが終わるとレポートを保存できます';

  @override
  String get phoneDirectSyscallFilter => '直接起動に必要なシステムコールがブロックされたため（SIGSYS）、互換起動に戻しました。';

  @override
  String get phoneControlBridgeUnavailable => 'スマホ操作はローカルエンジンに接続されていません';

  @override
  String get phoneScreenNoControlsHint => '操作できる要素が見つかりません。複数の画面で起きる場合は、他のユーザー補助サービスの影響を確認してください。';

  @override
  String get phoneChatAccessibilityNeeded => '画面を読み取るには、ユーザー補助の設定で「DSH スマホ操作」をオンにしてください。';

  @override
  String get phoneParkedDisplay => 'タスク終了後に保持されたバックグラウンド画面';

  @override
  String get phoneParkedDisplayCloseHint => '保存していない内容は失われることがあります。アプリ自体は停止しません。';

  @override
  String get phoneRestrictedXiaomiTry => '「ユーザー補助 → ダウンロードしたアプリ」で「DSH スマホ操作」をタップし、制限の通知を確認してからアプリ情報を開きます。';

  @override
  String get phoneRestrictedXiaomiPermissions => '「権限の管理」を開き、右上の ⋮ から「アプリによる権限の取得を許可」を選びます。';

  @override
  String get phoneAppRulesMessaging => 'メッセージアプリを選択';

  @override
  String get phoneControlAccessLost => 'システムのセキュリティ通知を確認してから、ユーザー補助のスイッチを確認してください。';

  @override
  String get phoneControlAccessUnknown => 'ユーザー補助の状態を一時的に確認できません';

  @override
  String get phonePreviewProtected => '保護された画面はプレビューできません。スマートフォンで確認してください。';

  @override
  String get phoneDndStatusUnavailable => 'バックグラウンド画面の状態を確認できません';

  @override
  String get phoneTaskStoppedScreenOff => '画面がオフになり、操作が中断されました。';

  @override
  String get phoneTaskStoppedEnvironment => '端末の状態が変化し、操作が中断されました。';

  @override
  String get phoneActionLogUnavailable => '操作履歴を読み込めません';

  @override
  String get phonePreviewBlackFrame => '画面がほぼ真っ暗です。新しい映像を待っています。';

  @override
  String get phonePreviewFrameTooLarge => '画像が大きすぎるため、このフレームをスキップしました。';

  @override
  String get phonePreviewCaptureFailed => 'バックグラウンド画面を取得できません。端末でタスクの進行状況を確認してください。';

  @override
  String get phoneControlCheckNotifications => 'スマホ操作の確認通知を確認してください';

  @override
  String get phoneSelfCheckProbeSendFailed => 'バックグラウンド画面は開けますが、その中をタップできません。';

  @override
  String get phoneSelfCheckProbeNoReceipt => 'タッチを送信しましたが応答がありません。重複を避けるため、先に実際の結果を確認してください。';

  @override
  String get phonePreviewHd => '高画質プレビュー';

  @override
  String get phonePreviewHdDescription => 'より鮮明ですが、電池を多く使います';

  @override
  String get phoneOperatorReviewProvider => '選択したモデルを利用できません。チャンネル設定を確認し、アドレスを変更した場合は API キーを入力し直して保存してください。';

  @override
  String get phoneAdbPortInputHint => 'IP:ポートを貼り付けるとポートのみ使用';

  @override
  String get phoneDndRouting => 'タスクでバックグラウンド画面を指定してください。指定がないとメイン画面を使う場合があります';

  @override
  String get phoneTaskStoppedAccessibility => 'ユーザー補助の接続が切れました。サービスの接続を確認してください。';

  @override
  String get phoneSelfCheckProbeStartFailed => 'テスト画面をバックグラウンド画面で開けませんでした。';

  @override
  String get phoneSelfCheckProbeScope => 'メイン画面は正常に使える場合があります。別途お試しください。';

  @override
  String get phoneViewportDevice => 'メイン画面に合わせる';

  @override
  String get phoneViewportDeviceHint => 'メイン画面に合わせます。大画面は縮小します';

  @override
  String get phoneViewportDeviceLandscape => 'メイン画面の比率で横向き';

  @override
  String get phoneRemoteAutoStartHint => 'リモートホスト使用時もローカルエンジンを起動します';

  @override
  String get phoneActionCursor => '操作カーソル';

  @override
  String get phoneActionCursorHint => 'メイン画面で AI がタップ、長押し、スワイプする位置を表示';

  @override
  String get phoneFailureReinstallEngineAsk => 'エンジンを再インストールしますか？';

  @override
  String get phoneFailureReinstallEngineStart => '再インストールして起動';

  @override
  String get phoneParkedDisplayCloseTitle => 'このバックグラウンド画面を閉じますか？';

  @override
  String get phoneAlwaysAllowAsk => '確認せずに送信しますか？';

  @override
  String get phoneToolScreen => '画面を読み取る';

  @override
  String get phoneToolCollect => 'スクロール収集';

  @override
  String get phoneToolTap => 'タップ';

  @override
  String get phoneToolType => '入力';

  @override
  String get phoneToolScroll => 'スワイプ';

  @override
  String get phoneToolKey => 'キー操作';

  @override
  String get phoneToolTapCoordinates => '座標タップ';

  @override
  String get phoneToolHandoff => 'ユーザーへ引き継ぐ';

  @override
  String get phoneToolIntent => 'システム操作';

  @override
  String get phoneToolNotify => '通知を送る';

  @override
  String get phoneToolClipboard => 'クリップボード';

  @override
  String get phoneTaskResultReady => 'タスク完了 · 結果を見る';

  @override
  String get phoneTaskEndedResult => 'タスク終了 · 結果を見る';

  @override
  String get phoneBackgroundGuideTitle => 'バックグラウンドでの確認と復帰';

  @override
  String get phoneBackgroundGuideBody => '確認が必要なとき、DSH Go がカードや通知を表示します。スマホ操作の通知とポップアップを許可してください。';

  @override
  String get phoneBackgroundOemHint => '「バックグラウンドでのポップアップ表示」も許可すると、終了後に自動で DSH Go に戻れます。';

  @override
  String get phoneBackgroundGotIt => '了解';

  @override
  String get phoneBackgroundOpenSettings => 'システム設定を開く';

  @override
  String get phoneBackgroundNotificationBlocked => 'アプリの通知はオンです。「スマホ操作の承認」のポップアップを許可してください。';

  @override
  String get phonePrivilegedUpgrade => 'このバージョンではこの特権チャンネルに対応していません。DSH Go を更新してください。';

  @override
  String get phonePrivilegedSui => 'Sui';

  @override
  String get phonePrivilegedRoot => 'Root';

  @override
  String get phonePrivilegedSuiDescription => 'Sui モジュール経由で接続します。許可すると使えます。';

  @override
  String get phonePrivilegedRootDescription => 'Magisk、KernelSU、APatch に対応。選択すると許可を求めます。';

  @override
  String get phonePrivilegedRootPrepare => 'root 権限を申請';

  @override
  String get phonePrivilegedRootUnchecked => '未確認';

  @override
  String get phonePrivilegedGrantRoot => 'root で付与';

  @override
  String get phonePrivilegedGrantSui => 'Sui で付与';

  @override
  String get phonePrivilegedGrantSuiPermission => '先に Sui を許可してから権限を付与';

  @override
  String get phonePrivilegedRootRiskTitle => 'DSH Go に root 権限を付与しますか？';

  @override
  String get phonePrivilegedRootRiskBody => 'DSH Go がバックグラウンドサービスを root で実行し、システム全体を変更できるようになります。root マネージャーでも許可が必要です。';

  @override
  String phoneKeepTitle(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'shizuku': 'Shizuku チャンネルを維持',
      'sui': 'Sui チャンネルを維持',
      'root': 'root チャンネルを維持',
      'adb': 'ダイレクトADB チャンネルを維持',
      'other': 'このチャンネルを維持',
    });
    return '$_temp0';
  }

  @override
  String get phoneKeepRootDescription => '切断や再起動のあと、root マネージャーに自動で再申請';

  @override
  String get phoneKeepSharedDescription => '切断や再起動のあと、既存の許可で自動再接続';

  @override
  String get phoneKeepAdbDescription => '切断や再起動のあと、Wi‑Fi で自動再接続。権限があればワイヤレスデバッグもオンにします';

  @override
  String get phoneKeepRestoring => '再接続中';

  @override
  String get phoneKeepWaiting => 'チャンネルが利用可能になるまで待機中';

  @override
  String get phoneKeepWaitingService => '選択したサービスが起動するまで待機中';

  @override
  String get phoneKeepWaitingPermission => '未許可です。許可すると自動で接続します';

  @override
  String get phoneKeepWaitingNetwork => 'Wi‑Fi 接続を待機中';

  @override
  String get phoneKeepNotPaired => '未ペアリングです。先にワイヤレスデバッグのペアリングを完了してください';

  @override
  String get phoneKeepFailed => '接続できません。次にアプリを開いたとき再試行します';

  @override
  String get phoneSkillsTitle => 'スマホスキル';

  @override
  String get phoneSkillImport => 'スマホスキルをインポート';

  @override
  String get phoneSkillImportHint => 'UTF-8 形式の .md ファイルを選択してください';

  @override
  String get phoneSkillImportConfirm => 'インポートを確定';

  @override
  String get phoneSkillImportDone => 'スマホスキルをインポートしました';

  @override
  String get phoneSkillImportExtension => '.md ファイルを選択してください。';

  @override
  String get phoneSkillImportEncoding => 'ファイルが有効な UTF-8 テキストではありません。';

  @override
  String get phoneSkillImportFileTooLarge => 'ファイルが大きすぎます（上限 96 KiB）。';

  @override
  String get phoneSkillImportTextTooLong => 'スキルが長すぎます。上限は 32,768 文字です。';

  @override
  String get phoneSkillImportReadFailed => 'ファイルを読み込めませんでした。もう一度選択してください。';

  @override
  String get phoneSkillImportInvalid => '有効なスマホスキルのファイルではありません。形式を確認してください。';

  @override
  String get phoneSkillImportDuplicate => '同名のスキルがあります。名前を変えてインポートしてください。';

  @override
  String get phoneSkillImportCheckList => '保存できていない可能性があります。一覧を確認してください。';

  @override
  String get phoneSkillsSummaryNone => '成功した操作がここでスキルになります';

  @override
  String phoneSkillsSummary(int count) {
    return '$count件習得済み';
  }

  @override
  String phoneSkillsSummaryDrafts(int count, int drafts) {
    return '$count件習得済み · $drafts件確認待ち';
  }

  @override
  String get phoneSkillsLearn => '成功した操作から学習';

  @override
  String get phoneSkillsLearnHint => '再利用できる手順を下書きにします。承認後に使われます';

  @override
  String get phoneSkillsLearnOffHint => 'オフの間は新しい下書きを作りません（承認済みのスキルは引き続き利用可能）';

  @override
  String get phoneSkillsTabMine => 'マイスキル';

  @override
  String phoneSkillsTabDrafts(int count) {
    return '確認待ち $count';
  }

  @override
  String get phoneSkillsTabDraftsNone => '確認待ち';

  @override
  String get phoneSkillsEmpty => 'スマホ操作のタスクが終わると、下書きが隣のタブに表示されます';

  @override
  String get phoneSkillsRecentSkip => 'この端末で最後に下書きを見送った記録';

  @override
  String get phoneSkillsSkipGoal => 'タスクの目的が不明でした。次は、してほしいことを具体的に伝えてください。';

  @override
  String get phoneSkillsSkipOutcome => 'タスクが正常に終了しなかったか、最終回答がありませんでした。';

  @override
  String get phoneSkillsSkipActions => '学習できる操作が足りませんでした。';

  @override
  String get phoneSkillsSkipModel => 'モデルから利用できる下書きが返されませんでした。';

  @override
  String get phoneSkillsSkipExisting => '既存のスキルを使ったため、新しい下書きは作成されませんでした。';

  @override
  String get phoneSkillsSkipProvider => 'タスクと同じモデルとプロバイダーを利用できませんでした。';

  @override
  String get phoneSkillsSkipOff => 'その時点でスマホ操作または学習がオフでした。';

  @override
  String get phoneSkillsSkipFailed => '下書きを保存できませんでした。診断でログを確認できます。';

  @override
  String get phoneSkillsDraftsEmpty => '確認待ちの下書きはありません';

  @override
  String get phoneSkillsFootnote => '似たタスクのとき、DSH は先にスキルを読んでから始めます。';

  @override
  String phoneSkillStateActive(int uses) {
    return '常用 · $uses回使用';
  }

  @override
  String get phoneSkillStateTrial => '試用中 · まだ成功実績なし';

  @override
  String get phoneSkillStateSuspended => '停止中';

  @override
  String get phoneSkillStateSuspendedMisses => '停止中 · 最近の成功率低下';

  @override
  String get phoneSkillSourceWritten => '手動追加';

  @override
  String get phoneSkillUse => 'このスキルを使う';

  @override
  String get phoneSkillLearnedTitle => 'DSH が新しい手順を学びました';

  @override
  String phoneSkillUpdateTitle(String name) {
    return 'DSH が「$name」の改善を提案しています';
  }

  @override
  String get phoneSkillAccept => '採用';

  @override
  String get phoneSkillAcceptUpdate => 'この変更を採用';

  @override
  String get phoneSkillEditDraft => '編集';

  @override
  String get phoneSkillDiscard => '破棄';

  @override
  String get phoneSkillDiscarded => '下書きを破棄しました';

  @override
  String phoneSkillAccepted(String name) {
    return '「$name」を採用しました（まず試用します）';
  }

  @override
  String get phoneSkillOpenSource => '元のチャットを見る';

  @override
  String get phoneSkillLegacyTitle => '旧バージョンの保存データ';

  @override
  String get phoneSkillLegacyHint => '古いテンプレートです。使われないため削除できます';

  @override
  String get phoneSkillDelete => 'スキルを削除';

  @override
  String phoneSkillDeleteTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get phoneSkillDeleteBody => '削除すると、DSH は今後このスキルを使用しません。';

  @override
  String get phoneSkillRestore => '前のバージョンを復元';

  @override
  String get phoneSkillRestored => '前のバージョンを復元しました';

  @override
  String get phoneSkillUseInChat => 'チャットで使う';

  @override
  String get phoneSkillSaved => '保存しました';

  @override
  String get phoneSkillSectionEntry => '開始位置';

  @override
  String get phoneSkillSectionSteps => '手順';

  @override
  String get phoneSkillSectionPitfalls => '注意点';

  @override
  String get phoneSkillSectionSuccess => '完了条件';

  @override
  String get phoneSkillSectionHandoff => 'ユーザーへ引き継ぐタイミング';

  @override
  String get phoneSkillFieldName => '名前';

  @override
  String get phoneSkillFieldDescription => '内容';

  @override
  String get phoneSkillFieldWhen => '使うタイミング';

  @override
  String get phoneSkillEditHint => '人名や番号など変わる内容は <パラメータ> と書くと、DSH が毎回入力します。';

  @override
  String get phoneSkillRecent => '最近の実行';

  @override
  String get phoneSkillRecentNone => '未使用';

  @override
  String get phoneSkillRecentOk => '成功';

  @override
  String get phoneSkillRecentMiss => '失敗';

  @override
  String get phoneSkillRecentVoid => '対象外';

  @override
  String get phoneSkillRecentSeparator => '、';

  @override
  String get phoneSkillErrorChanged => 'このスキルは変更されたため、編集を保存していません。戻って最新の内容を確認してください。';

  @override
  String get phoneSkillErrorInvalid => 'すべての項目に入力が必要です。確認して保存してください。';

  @override
  String get phoneSkillErrorSensitive => 'パスワードや認証コードなどの機密情報が含まれています。取り除いてから保存してください。';

  @override
  String get phoneSkillErrorUnavailable => 'スマホスキルは現在利用できません。しばらくしてからお試しください。';

  @override
  String phoneSkillPromoted(String name) {
    return '「$name」が成功したため常用へ昇格しました';
  }

  @override
  String phoneSkillSuspended(String name) {
    return '「$name」の成功率が低いため一時停止しました';
  }

  @override
  String get phoneSkillTurnOn => '再開';

  @override
  String phoneSkillApps(String apps) {
    return '対象：$apps';
  }

  @override
  String get phoneSkillUndo => '元に戻す';

  @override
  String get searchKwPhoneSkills => 'スキル,スマホスキル,学習,手順,習得,再現,スクリプト';

  @override
  String get phoneSkillScriptTitle => 'リプレイスクリプト';

  @override
  String phoneSkillScriptStepCount(int count) {
    return '$countステップ';
  }

  @override
  String get phoneSkillScriptParameters => 'パラメータ';

  @override
  String get phoneSkillScriptStepsTitle => 'ステップ';

  @override
  String phoneSkillScriptParamFrom(String label) {
    return '「$label」入力欄より';
  }

  @override
  String get phoneSkillScriptNote => '成功したタスクから学んだ手順です。順番に実行し、合わないときはモデルに引き継ぎます。';

  @override
  String get phoneSkillScriptRelearn => 'アプリが更新されました。次回の再生で手順がずれた際に再学習します。';

  @override
  String phoneSkillStepOpen(String app) {
    return '$app を開く';
  }

  @override
  String phoneSkillStepTap(String target) {
    return '$target をタップ';
  }

  @override
  String phoneSkillStepLongPress(String target) {
    return '$target を長押し';
  }

  @override
  String phoneSkillStepType(String target, String text) {
    return '$target に $text を入力';
  }

  @override
  String phoneSkillStepTypeFocused(String text) {
    return '$text を入力';
  }

  @override
  String get phoneSkillStepSubmit => 'して送信';

  @override
  String phoneSkillStepScroll(String dir) {
    return '$dirへスクロール';
  }

  @override
  String phoneSkillStepKey(String key) {
    return '$keyを押す';
  }

  @override
  String phoneSkillStepWait(String condition) {
    return '$conditionまで待機';
  }

  @override
  String phoneSkillStepCollect(String target) {
    return '$target の内容を収集';
  }

  @override
  String phoneSkillStepCollectUntil(String target, String until) {
    return '$until が出るまで $target の内容を収集';
  }

  @override
  String get phoneSkillStepRead => '画面を読み取る';

  @override
  String get phoneSkillStepOptional => '（あれば実行）';

  @override
  String phoneSkillStepExpect(String condition) {
    return '確認：$condition';
  }

  @override
  String phoneSkillConditionExists(String target) {
    return '$target が表示される';
  }

  @override
  String phoneSkillConditionGone(String target) {
    return '$target が消える';
  }

  @override
  String phoneSkillConditionApp(String app) {
    return '$app が開く';
  }

  @override
  String get phoneSkillConditionChanged => '画面が変化する';

  @override
  String phoneSkillConditionTextEquals(String target, String text) {
    return '$target が $text と表示される';
  }

  @override
  String get phoneSkillConditionOr => ' または ';

  @override
  String get phoneSkillConditionAnd => ' かつ ';

  @override
  String phoneSkillQuoted(String text) {
    return '「$text」';
  }

  @override
  String get phoneSkillTargetAny => '要素';

  @override
  String get phoneSkillTargetFocused => '入力中の欄';

  @override
  String phoneSkillTargetWithin(String target, String container) {
    return '$container 内の $target';
  }

  @override
  String phoneSkillTargetIndex(String target, int n) {
    return '$n番目の$target';
  }

  @override
  String get phoneSkillRoleButton => 'ボタン';

  @override
  String get phoneSkillRoleInput => '入力欄';

  @override
  String get phoneSkillRoleList => 'リスト';

  @override
  String get phoneSkillRoleTab => 'タブ';

  @override
  String get phoneSkillRoleSwitch => 'スイッチ';

  @override
  String get phoneSkillRoleCheckbox => 'チェックボックス';

  @override
  String get phoneSkillRoleImage => '画像';

  @override
  String get phoneSkillRoleLink => 'リンク';

  @override
  String get phoneSkillDirUp => '上';

  @override
  String get phoneSkillDirDown => '下';

  @override
  String get phoneSkillDirLeft => '左';

  @override
  String get phoneSkillDirRight => '右';

  @override
  String get phoneSkillKeyBack => '戻るキー';

  @override
  String get phoneSkillKeyHome => 'ホームキー';

  @override
  String get phoneSkillKeyEnter => 'Enter';

  @override
  String phoneSkillConditionGroup(String text) {
    return '（$text）';
  }

  @override
  String phoneSkillStepPageCap(int pages) {
    return '（最大 $pagesページ）';
  }

  @override
  String phoneSkillStepScrollIn(String target, String dir) {
    return '$target 内で$dirへスクロール';
  }

  @override
  String get phoneSkillScriptRemove => '自動再生をオフ';

  @override
  String get phoneSkillScriptRemoveTitle => 'このスキルの自動再生をオフにしますか？';

  @override
  String get phoneSkillScriptRemoveBody => 'スキルは残り、以後はモデルが順に操作します。「前のバージョンに戻す」で復元できます。';

  @override
  String get phoneSkillScriptRemoveConfirm => '自動再生をオフ';

  @override
  String get phoneSkillScriptRemoved => 'モデルがステップごとに実行するよう切り替えました';

  @override
  String get phoneSkillScriptRenameTitle => 'パラメータ名';

  @override
  String get phoneSkillScriptRenameHint => '再生時にモデルがこの名前で値を渡します';

  @override
  String get phoneSkillScriptRenamed => '名前を変更しました';

  @override
  String get phoneSkillScriptGone => 'このスキルにはもうリプレイスクリプトがありません。';

  @override
  String get phoneSkillsEmptyTitle => 'スキルはまだありません';

  @override
  String get phoneModeTitle => '確認方式を選択';

  @override
  String get phoneModeMessage => 'いつでも設定から変更できます';

  @override
  String get phoneModeAsk => '重要な操作は確認する';

  @override
  String get phoneModeAskHint => '別アプリ起動・送信・削除・決済の前に確認します';

  @override
  String get phoneModeAuto => 'フルオート';

  @override
  String get phoneModeAutoHint => '確認なしで自動的に最後まで実行します';

  @override
  String get phoneModeAutoNoteTitle => '以下は引き続きユーザーが操作します';

  @override
  String get phoneModeAutoNote => 'システム設定、パスワードや認証コード、DSH Go 自体の操作はご自身で行います。銀行・決済アプリは初期設定では操作しません。';

  @override
  String get phoneModeAutoUnlockNote => 'AI に任せるには、「設定 › スマホ操作 › 制限を解除」でオンにします。';

  @override
  String get phoneModeConfirmAuto => 'フルオートを有効化';

  @override
  String get phoneYoursTitle => 'ユーザーが操作する項目';

  @override
  String get phoneYoursSystem => 'システム設定と権限画面';

  @override
  String get phoneYoursSecrets => 'パスワードと認証コード';

  @override
  String get phoneYoursOwnApp => 'DSH Go 自身';

  @override
  String get phoneYoursDenyList => 'アプリルールで「操作しない」に設定されたアプリ（デフォルトで銀行・決済系を含む）';

  @override
  String get phoneUnlockTitle => '制限を解除';

  @override
  String get phoneUnlockSubtitle => 'デフォルトではユーザー専用の操作を AI に許可します';

  @override
  String get phoneUnlockSystem => 'システム設定';

  @override
  String get phoneUnlockSystemHint => '権限画面・インストーラー・セキュリティセンター・通知パネルを含む';

  @override
  String get phoneUnlockSecrets => 'パスワードと認証コード';

  @override
  String get phoneUnlockSecretsHint => 'パスワード・認証コード・決済パスワードを入力';

  @override
  String get phoneUnlockOwnApp => 'DSH Go 自身';

  @override
  String get phoneUnlockOwnAppHint => '読み取り専用。タップ、スクロール、入力は不可';

  @override
  String get phoneUnlockBusy => 'タスク実行中は有効にできません。終了後にお試しください';

  @override
  String get phoneUnlockFootnote => '必要なときだけオンにし、終わったらオフにしてください。';

  @override
  String get phoneUnlockBanks => '銀行・決済アプリ';

  @override
  String get phoneUnlockBanksHint => 'アプリルールで変更';

  @override
  String get phoneUnlockNone => 'すべてオフ';

  @override
  String phoneUnlockCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件オン');
    return '$_temp0';
  }

  @override
  String get phoneUnlockedBadge => '制限解除中';

  @override
  String get phoneUnlockConfirmSystemTitle => 'AI にシステム設定の操作を許可しますか？';

  @override
  String get phoneUnlockConfirmSecretsTitle => 'AI にパスワードと認証コードの入力を許可しますか？';

  @override
  String get phoneUnlockConfirmOwnAppTitle => 'AI に DSH Go 自身の読み取りを許可しますか？';

  @override
  String get phoneUnlockCanTitle => '有効にすると AI ができること';

  @override
  String get phoneUnlockRiskTitle => '想定されるリスク';

  @override
  String get phoneUnlockDisclaimerTitle => '免責事項';

  @override
  String get phoneUnlockSystemCan1 => '権限・ユーザー補助・開発者向けオプションを含むシステム設定を開いて変更する';

  @override
  String get phoneUnlockSystemCan2 => 'インストーラーでアプリのインストール・更新・アンインストールを行う';

  @override
  String get phoneUnlockSystemCan3 => 'セキュリティセンターや通知パネル（通知上のボタンを含む）をタップする';

  @override
  String get phoneUnlockSystemRisk1 => 'ウェブページ、メッセージ、ファイル内の悪意ある指示により、AI が保護をオフにしたり、権限の付与やアプリのインストールをしたりするおそれがあります';

  @override
  String get phoneUnlockSystemRisk2 => '誤って変更されたネットワーク・アカウント・セキュリティ設定はご自身で元に戻す必要があります';

  @override
  String get phoneUnlockSecretsCan1 => 'パスワード・認証コード・決済パスワード欄へ入力する';

  @override
  String get phoneUnlockSecretsCan2 => 'チャット・SMS・通知に表示された認証コードを使ってログインや認証を完了する';

  @override
  String get phoneUnlockSecretsCan3 => '操作ログには •••• のみ表示され、入力した内容は記録されません';

  @override
  String get phoneUnlockSecretsRisk1 => '悪意ある指示により、認証コードを別の場所に入力して第三者にログインを許してしまう恐れがあります';

  @override
  String get phoneUnlockSecretsRisk2 => '意図しない決済や送金が完了してしまう恐れがあります';

  @override
  String get phoneUnlockOwnAppCan1 => 'DSH Go の画面を開けます。タップ、スクロール、入力はできません';

  @override
  String get phoneUnlockOwnAppCan2 => 'DSH Go 画面上のチャットや設定を読み取る';

  @override
  String get phoneUnlockOwnAppRisk1 => '画面上のテキストに AI を誤誘導する指示が含まれている可能性があります';

  @override
  String get phoneUnlockOwnAppRisk2 => '画面上の内容がモデルへ送信されます';

  @override
  String get phoneUnlockDisclaimer1 => '有効にすると、AI はユーザーの確認なしで上記の操作を実行できます。';

  @override
  String get phoneUnlockDisclaimer2 => 'AI は Web ページ・メッセージ・ファイル内の内容によって誤誘導される可能性があります。';

  @override
  String get phoneUnlockDisclaimer3 => 'これによって生じたアカウント・資金・データ・端末の損害はすべてユーザー自身の責任となり、DSH Go および開発者は一切の責任を負いません。';

  @override
  String get phoneUnlockDisclaimer4 => '必要なときだけ一時的にオンにし、完了後はオフにすることを推奨します。';

  @override
  String get phoneUnlockDisclaimer5 => '決済情報や銀行情報を保存している端末では有効にしないことを推奨します。';

  @override
  String get phoneUnlockHold => 'リスクを理解した上でオンにする';

  @override
  String get phoneUnlockHoldHint => 'ボタンを約 1.5 秒間長押ししてください';

  @override
  String phoneUnlockOnNotice(String name) {
    return '「$name」をオンにしました';
  }

  @override
  String phoneUnlockOffNotice(String name) {
    return '「$name」をオフにしました';
  }

  @override
  String get searchKwPhoneUnlock => '制限解除,制限を解除,パスワード,認証コード,システム設定,DSH Go 自身,リスク,免責';

  @override
  String get pluginConfigUnsaved => '未保存';

  @override
  String get pluginConfigSecretSet => '設定済み';

  @override
  String get pluginConfigAdvanced => '詳細';

  @override
  String get pluginConfigSearchHint => '設定を検索';

  @override
  String get pluginConfigNoMatch => '一致する設定がありません';

  @override
  String get pluginConfigOpenWeb => 'Web 版で設定';

  @override
  String get pluginConfigOpenWebHint => 'プラグイン独自の設定ページ';

  @override
  String get pluginConfigResetAll => 'すべてデフォルトに戻す';

  @override
  String get pluginConfigResetAllTitle => 'すべてデフォルトに戻しますか？';

  @override
  String get pluginConfigReset => 'リセット';

  @override
  String pluginConfigChanges(int count) {
    return '$count件の変更';
  }

  @override
  String get pluginConfigAppliesOnReload => '保存するとプラグインを再読み込みします';

  @override
  String get pluginConfigSaving => '保存中…';

  @override
  String get pluginConfigReloading => '再読み込み中…';

  @override
  String get pluginConfigApplied => '反映されました';

  @override
  String get pluginConfigFailed => '反映できませんでした';

  @override
  String get pluginConfigRestored => '元の設定を復元しました';

  @override
  String get pluginConfigStopped => '反映できず、元の設定も復元できませんでした';

  @override
  String get pluginConfigRestore => '元の設定に戻す';

  @override
  String get pluginConfigDiscard => '破棄';

  @override
  String get pluginConfigNotStarted => 'プラグインが起動していません';

  @override
  String get pluginConfigNone => '設定できる項目はありません';

  @override
  String get pluginConfigInvalidOperation => 'この変更は適用できません';

  @override
  String get pluginConfigGone => 'プラグインが動作していないため一覧を更新しました';

  @override
  String get pluginConfigUnknown => '接続が中断されたため設定を再読み込みしました';

  @override
  String get pluginConfigUnsupported => 'ここでの設定にはまだ対応していません';

  @override
  String get pluginConfigSecretUnbound => 'プラグイン側の対応が必要です';

  @override
  String get pluginConfigListFailed => 'プラグイン一覧を読み込めませんでした。しばらくしてからお試しください';

  @override
  String get pluginConfigListUpdating => 'プラグイン一覧を更新中です。しばらくしてからお試しください';

  @override
  String get pluginConfigFixed => '設定ファイルで固定';

  @override
  String get pluginConfigFixedNote => '設定ファイルで固定されているため、ここでは閲覧のみ可能です';

  @override
  String get pluginConfigReadOnly => '読み取り専用';

  @override
  String pluginConfigEntryTitle(String bundle, String entry) {
    return '$bundle · $entry';
  }

  @override
  String get pluginConfigNameSpeechToText => '音声認識';

  @override
  String get pluginConfigNameSenseVoice => 'SenseVoice 認識';

  @override
  String get pluginConfigNameSpeechApi => '文字起こし API';

  @override
  String get pluginConfigNameTranslator => '翻訳サービス';

  @override
  String get pluginConfigNameSessionIndex => 'セッションインデックス';

  @override
  String get pluginConfigNameSessionSearchTool => 'セッション検索ツール';

  @override
  String get pluginConfigNameTerminalService => 'ターミナルサービス';

  @override
  String get pluginConfigNameTerminalBash => 'Bash ターミナル';

  @override
  String get pluginConfigNameTerminalPwsh => 'PowerShell ターミナル';

  @override
  String get pluginConfigNameTerminalTools => 'ターミナルツール';

  @override
  String get pluginConfigNameWorktree => 'Worktree 管理';

  @override
  String get pluginConfigNameWorktreeTools => 'Worktree ツール';

  @override
  String get pluginConfigNameRalphWorkflow => 'ワークフローエンジン';

  @override
  String get pluginConfigNameRalphTools => 'Ralph ツール';

  @override
  String get pluginConfigShortcut => 'プラグインの設定';

  @override
  String get pluginConfigRelayHint => 'ウェブ版のプラグイン一覧で選んでください';

  @override
  String get plugInputRequired => 'この項目を入力してください';

  @override
  String get plugInputInvalidValue => '無効な値です';

  @override
  String get plugInputNumber => '有効な数値を入力してください';

  @override
  String plugInputBounds(String min, String max) {
    return '$min〜$max の範囲で入力してください';
  }

  @override
  String plugInputLength(int min, int max) {
    return '$min〜$max文字で入力してください';
  }

  @override
  String get plugInputPattern => '書式が正しくありません';

  @override
  String get plugInputDate => '有効な日付を選択してください';

  @override
  String get plugInputTime => '有効な時刻を選択してください';

  @override
  String get plugInputUnavailable => 'このコンポーネントはここでは利用できません';

  @override
  String get plugInputNoPassword => 'プラグインはパスワード入力欄を使用できません';

  @override
  String get plugInputBadBinding => '入力バインディングは data 配下のフィールドパスである必要があります';

  @override
  String get plugInputDuplicateBinding => '1つのフィールドにバインドできる入力コンポーネントは1つだけです';

  @override
  String get plugInputNamedPattern => '組み込みの形式チェックのみ対応しています';

  @override
  String get plugInputNestedForm => 'フォームはネストできません';

  @override
  String get plugInputSubmitMissing => 'フォームに送信アクションがありません';

  @override
  String get plugInputTooLarge => '内容が多すぎます。短くしてから再試行してください';

  @override
  String get plugInputCheckFields => '強調表示された項目を確認してください';

  @override
  String get plugInputFailed => '保存できませんでした。もう一度お試しください';

  @override
  String get plugInputSubmit => '保存';

  @override
  String get plugInputChoose => '選択';

  @override
  String get plugInputPrevious => '前へ';

  @override
  String get plugInputNext => '次へ';

  @override
  String plugInputDecrease(String label) {
    return '$labelを減らす';
  }

  @override
  String plugInputIncrease(String label) {
    return '$labelを増やす';
  }

  @override
  String plugInputRating(String label, int value, int max) {
    return '$label：$value / $max';
  }

  @override
  String get plugInputFormula => '数式が無効または上限を超えています';

  @override
  String get plugInputDatePicker => 'プラグイン日付';

  @override
  String get plugInputTimePicker => 'プラグイン時刻';

  @override
  String get plugInputChoices => 'プラグイン選択肢';

  @override
  String get plugInputGestureRequired => 'この効果にはユーザーのタップが必要です';

  @override
  String get seamsTitle => 'アプリ内インターフェース';

  @override
  String get seamsOverlay => 'チャット画面オーバーレイ';

  @override
  String get seamsOverlayNote => 'チャット領域に常駐し、メモリ不足時は自動で退避します';

  @override
  String get seamsSidebarPage => 'サイドバー項目';

  @override
  String get seamsSettingsPage => 'プラグイン設定ページ';

  @override
  String get seamsDetailPage => 'プラグイン詳細拡張';

  @override
  String get seamsChatPages => '会話にウェブプラグインを表示';

  @override
  String get seamsChatPagesNote => 'オフにすると、チャットにプラグインのページを表示しません';

  @override
  String get seamsOpenPluginPages => 'プラグインページを見る';

  @override
  String get pluginsOperationHostChanged => 'ホストが切り替わったため実行されませんでした';

  @override
  String get pluginsReloadLocal => 'エンジンを再起動して再読み込み';

  @override
  String get pluginsReloadInterrupts => '実行中のタスクが中断されます';

  @override
  String pluginsReloadConfirm(String name) {
    return '「$name」を再読み込みしますか？';
  }

  @override
  String get pluginsReloadExplanation => 'エンジンを再起動します。実行中のタスクは中断されます。';

  @override
  String get pluginsReloadProceed => '再起動して再読み込み';

  @override
  String get pluginsReloadRequested => 'エンジンを再起動しています';

  @override
  String get pluginsReloadChanged => 'ホストまたはプラグインの状態が変わりました。もう一度お試しください';

  @override
  String get pluginsReloadFailed => 'エンジンを再起動できませんでした。エンジンログをご確認ください';

  @override
  String get pluginsFile => 'ファイル';

  @override
  String get pluginsChat => 'チャット';

  @override
  String get pluginsImage => '画像';

  @override
  String get pluginsNamespaceDefaultModel => 'デフォルトモデル';

  @override
  String get pluginsNamespaceDefaultPreset => 'デフォルトプリセット';

  @override
  String get pluginsNamespaceAgent => 'エージェント';

  @override
  String get pluginsNamespaceSubagent => 'サブエージェント';

  @override
  String get pluginsNamespaceSubagentModels => 'サブエージェントモデル';

  @override
  String get pluginsNamespaceDeepSeekModel => 'DeepSeek モデル';

  @override
  String get pluginsNamespaceAccountModel => 'DeepSeek アカウントモデル';

  @override
  String get pluginsNamespaceCustomModels => 'カスタムモデルサービス';

  @override
  String get pluginsNamespaceNetwork => 'インターネット接続';

  @override
  String get pluginsNamespaceWebSearch => 'Web 検索';

  @override
  String get pluginsNamespaceSearchApi => 'Web 検索 API';

  @override
  String get pluginsNamespaceCommands => 'コマンド実行';

  @override
  String get pluginsNamespacePermissions => '権限';

  @override
  String get pluginsNamespaceChatLog => 'チャットログ';

  @override
  String get pluginsNamespaceThinkingTranslation => '思考の翻訳';

  @override
  String get pluginsNamespaceTranslation => '翻訳';

  @override
  String get pluginsNamespaceLanguage => '言語';

  @override
  String get pluginsNamespaceWebAppearance => 'Web 版の外観';

  @override
  String get pluginsNamespaceWebChat => 'Web 版チャット';

  @override
  String get pluginsNamespaceWebInput => 'Web 版入力';

  @override
  String get pluginsNamespaceWebSettings => 'Web 版設定';

  @override
  String get pluginsNamespaceWebGeneral => 'Web 版一般';

  @override
  String get pluginsNamespaceAutoReview => '自動レビュー';

  @override
  String get pluginsNamespaceAgentTeam => 'エージェントチーム';

  @override
  String get pluginsNamespaceVoiceInput => '音声入力';

  @override
  String get pluginsOfficialPlugin => '公式プラグイン';

  @override
  String get pluginsLocalUnshareable => 'ローカルインストールのため共有不可';

  @override
  String pluginsIncludesPresets(String names) {
    return 'プリセット「$names」を含む';
  }

  @override
  String get pluginsSecretsUnshareable => 'シークレットを含むため共有不可';

  @override
  String pluginsLineCount(int count) {
    return '$count行';
  }

  @override
  String get pluginsEmptyValue => '空';

  @override
  String get pluginsOnValue => 'オン';

  @override
  String get pluginsOffValue => 'オフ';

  @override
  String get pluginsOfficialUnavailable => 'このホストにはこの公式プラグインがありません';

  @override
  String get pluginsEnabled => '有効';

  @override
  String get pluginsVersionMismatch => '共有時のバージョンと異なります';

  @override
  String get pluginsCurrentVersion => '現在のバージョン';

  @override
  String get pluginsNewVersion => '新しいバージョン';

  @override
  String pluginsAddedWith(String title) {
    return '「$title」と一緒に追加';
  }

  @override
  String pluginsApplyAfterInstall(String detail) {
    return 'プラグインのインストール後に適用 · $detail';
  }

  @override
  String get pluginsSettingsReadFailed => 'このホストの設定を読み込めませんでした';

  @override
  String get pluginsSettingUnavailable => 'このホストにはこの設定がありません';

  @override
  String get pluginsSettingsReadOnly => 'このホストの設定は読み取り専用です';

  @override
  String get pluginsImportLocal => 'ローカルからインポート';

  @override
  String pluginsImportLocalConfirm(String name, String version) {
    return '$name $version をインストールしますか？';
  }

  @override
  String get pluginsImportLocalWarning => 'コードはこの端末で実行されます。信頼できるパッケージだけを入れてください。';

  @override
  String get pluginsImportLocalInvalid => 'npm pack で作成した .tgz ファイルを選択してください';

  @override
  String get pluginsImportLocalTooLarge => 'パッケージが大きすぎます（圧縮時 32 MB、展開後 128 MB まで）';

  @override
  String get pluginsImportLocalReadFailed => 'プラグインパッケージを読み書きできませんでした。ファイルを選び直してください。';

  @override
  String get pluginsImportLocalOnly => 'この端末にのみインポートできます';

  @override
  String get pluginsReplaceSkill => '同名のスキルを置き換える';

  @override
  String get pluginsReplaceContent => '既存の内容を置き換える';

  @override
  String get pluginsSafeModeInstallBlocked => 'セーフモードではプラグインをインストールできません';

  @override
  String get pluginsHostInstallBlocked => 'このホストにはここからプラグインをインストールできません';

  @override
  String get pluginsInstallFailed => 'インストールに失敗しました';

  @override
  String get pluginsAfterRestart => '再起動後に反映されます';

  @override
  String get pluginsPhoneSkillNotCarried => 'インポートしました。スマホスキルはこの端末で学習し直してください';

  @override
  String get pluginsSettingsChanged => '設定が直前に変更されました';

  @override
  String get pluginsWriteFailed => '書き込めませんでした';

  @override
  String get pluginsHostUnreachable => 'ホストに接続できませんでした';

  @override
  String get pluginsFileWriteFailed => 'ファイルに書き込めませんでした';

  @override
  String get pluginsProfileTitle => 'DSH Go 設定';

  @override
  String get pluginsGistTokenInvalid => 'GitHub トークンが無効か、Gist 権限がありません';

  @override
  String pluginsGistCreateHttpFailed(int status) {
    return 'Gist を作成できませんでした（HTTP $status）';
  }

  @override
  String get pluginsGistCreateFailed => 'Gist を作成できませんでした';

  @override
  String get pluginsGitHubUnreachable => 'GitHub に接続できません';

  @override
  String get pluginsGitHubTimeout => 'GitHub への接続がタイムアウトしました';

  @override
  String get pluginsGistNotFound => 'この Gist が見つかりません';

  @override
  String get pluginsGistNoProfile => 'この Gist にはインポート可能な設定がありません';

  @override
  String get pluginsGistReadFailed => 'Gist を読み込めませんでした';

  @override
  String get pluginsListReadFailed => 'プラグイン一覧を読み込めませんでした';

  @override
  String get pluginsReadingPlugins => 'プラグインを読み込み中…';

  @override
  String get pluginsDshOfficial => 'DSH 公式';

  @override
  String get pluginsOfficialToggleOnly => 'このホストのすべてのチャットに適用されます';

  @override
  String get pluginsOfficial => '公式';

  @override
  String get pluginsNoThirdParty => 'サードパーティプラグインはまだありません';

  @override
  String get pluginsPluginsDescription => 'プラグインで DSH にツール・メモリ・モデルを追加できます';

  @override
  String get pluginsBrowseMarket => 'プラグインマーケットを見る';

  @override
  String get pluginsLoading => '読み込み中';

  @override
  String get pluginsIslandClosed => 'プラグイン画面を閉じました';

  @override
  String get pluginsReopen => 'もう一度開く';

  @override
  String pluginsOpenBrowserHost(String host) {
    return 'ブラウザで $host を開きますか？';
  }

  @override
  String get pluginsSearch => 'プラグインを検索';

  @override
  String get pluginsMarketLoading => 'プラグインディレクトリを読み込み中…';

  @override
  String get pluginsMarketLoadFailed => 'プラグインディレクトリを開けませんでした';

  @override
  String get pluginsMarketInvalid => 'ディレクトリの書式が不正です';

  @override
  String get pluginsAll => 'すべて';

  @override
  String pluginsMarketCount(int count, String source) {
    return '$count個のプラグイン · 提供元：$source';
  }

  @override
  String get pluginsHideWeb => 'Web プラグインを隠す';

  @override
  String pluginsShowWebCount(int count) {
    return 'Web プラグイン $count個を表示';
  }

  @override
  String get pluginsNoCategoryPlugins => 'このカテゴリにはプラグインがありません';

  @override
  String pluginsNoSearchResults(String query) {
    return '「$query」に一致する結果はありません';
  }

  @override
  String pluginsFailureDetails(String title) {
    return '$title · タップして詳細を見る';
  }

  @override
  String get pluginsFeatured => 'おすすめ';

  @override
  String pluginsInstalledRemoteRestart(String name, String host) {
    return '「$name」をインストールしました。$host の DSH を再起動すると反映されます';
  }

  @override
  String pluginsInstalledNamed(String name) {
    return '「$name」をインストールしました';
  }

  @override
  String get pluginsInstallCancelled => 'インストールをキャンセルしました';

  @override
  String pluginsInstallFailureNamed(String name, String reason) {
    return '「$name」$reason';
  }

  @override
  String get pluginsRestartRequired => '今すぐエンジンを再起動しますか？';

  @override
  String pluginsRestartExplanation(String name) {
    return '再起動すると「$name」が反映されます。進行中の応答は中断されます。';
  }

  @override
  String get pluginsRestartEngine => 'エンジンを再起動';

  @override
  String get pluginsAllowBuildScripts => 'ビルドスクリプトを許可しますか？';

  @override
  String pluginsBuildScriptWarning(String host) {
    return '次のパッケージが $host でスクリプトを実行し、ファイルの読み書きや通信を行えます。信頼できる場合のみ許可してください。';
  }

  @override
  String get pluginsThisDevice => 'この端末';

  @override
  String get pluginsAllowRetry => '許可して再試行';

  @override
  String pluginsUpdateNamed(String name) {
    return '「$name」を更新しますか？';
  }

  @override
  String pluginsUninstallNamed(String title) {
    return '「$title」をアンインストールしますか？';
  }

  @override
  String pluginsUninstallExplanation(String host) {
    return '$host から削除します。データと設定は残ります。';
  }

  @override
  String get pluginsThisHost => 'このホスト';

  @override
  String get pluginsUninstall => 'アンインストール';

  @override
  String pluginsUninstalledNamed(String title) {
    return '「$title」をアンインストールしました';
  }

  @override
  String get pluginsRestartNow => '今すぐ再起動';

  @override
  String get pluginsUninstallFailed => 'アンインストールできませんでした';

  @override
  String get pluginsThatComputer => 'そのパソコン';

  @override
  String get pluginsCommandAfterInstall => 'インストール後、そのパソコンの DSH を再起動してからここを更新してください';

  @override
  String get pluginsError => 'エラー';

  @override
  String get pluginsInventoryTitle => 'プラグイン一覧';

  @override
  String get pluginsGlobalPlugins => 'グローバルプラグイン';

  @override
  String get pluginsAgentPresets => 'エージェントプリセット';

  @override
  String get pluginsInventoryReadFailed => 'プラグイン一覧を読み込めませんでした';

  @override
  String pluginsComponentCount(int count) {
    return '$count個のコンポーネント';
  }

  @override
  String pluginsEnabledCount(int count) {
    return '$count個有効';
  }

  @override
  String pluginsErrorCount(int count) {
    return '$count件のエラー';
  }

  @override
  String get pluginsNoPlugins => 'プラグインがありません';

  @override
  String get pluginsNoMatchingPlugins => '一致するプラグインがありません';

  @override
  String get pluginsPresetLoadFailed => 'このプリセットを読み込めませんでした';

  @override
  String get pluginsPresetNoPlugins => 'このプリセットにはプラグインがありません';

  @override
  String get pluginsStandard => '標準';

  @override
  String get pluginsMinimal => 'ミニマル';

  @override
  String pluginsDefaultPresetName(String name) {
    return '$name（デフォルト）';
  }

  @override
  String get pluginsSystemComponents => 'システムコンポーネント';

  @override
  String pluginsCount(int count) {
    return '$count個';
  }

  @override
  String get pluginsSource => 'ソース';

  @override
  String get pluginsDisableCondition => '無効化条件';

  @override
  String get pluginsProvidedByPreset => 'プリセットにより提供';

  @override
  String get pluginsDetailsTitle => 'プラグイン詳細';

  @override
  String pluginsPackageInfoError(String error) {
    return 'パッケージ情報に誤りがあります：$error';
  }

  @override
  String get pluginsInstalling => 'インストール中';

  @override
  String get pluginsGet => '入手';

  @override
  String get pluginsLoadingCannotCancel => 'プラグインを読み込み中です。この手順はキャンセルできません';

  @override
  String get pluginsInstallDuration => '1〜2分ほどかかります。この画面を離れても構いません';

  @override
  String get pluginsViewInstallLogs => 'インストールログを見る';

  @override
  String get pluginsViewDetails => '詳細を見る';

  @override
  String get pluginsCopyCommand => 'コマンドをコピー';

  @override
  String get pluginsCommandCopied => 'コマンドをコピーしました';

  @override
  String get pluginsMissingFiles => 'プラグインファイルが不足しています。再インストールすると修復できます';

  @override
  String get pluginsNotDshPlugin => 'DSH プラグインではないため読み込めません';

  @override
  String get pluginsIncompatible => '現在の DSH バージョンと互換性がないため読み込まれませんでした';

  @override
  String pluginsRequiresDshVersion(String requiredVersion, String currentVersion) {
    return '未読み込み：DSH $requiredVersion が必要です（現在 $currentVersion）';
  }

  @override
  String pluginsLoadFailure(String reason) {
    return '読み込み失敗：$reason';
  }

  @override
  String get pluginsUnknownReason => '原因不明';

  @override
  String pluginsBundleProblem(String reason) {
    return '問題：$reason';
  }

  @override
  String pluginsRefreshFailure(String reason) {
    return '更新失敗：$reason';
  }

  @override
  String get pluginsTitle => 'プラグイン';

  @override
  String get pluginsRefresh => '更新';

  @override
  String get pluginsMarketTitle => 'プラグインマーケット';

  @override
  String get pluginsConnectToManage => 'エンジンに接続するとプラグインを管理できます';

  @override
  String get pluginsSafeModeOperationsBlocked => 'セーフモードではプラグインのインストールやアンインストールはできません';

  @override
  String get pluginsRemoteNativeHint => 'リモート接続中はプラグインのボタンとサブエージェントの状態が表示されません。ホストのデスクトップアプリで確認できます。';

  @override
  String pluginsRelayToggleOnly(String host) {
    return '$host · ここではオン／オフのみ。インストールはそのパソコンで行います';
  }

  @override
  String get pluginsInstallThisPhone => 'インストール先：この端末';

  @override
  String pluginsInstallHost(String host) {
    return 'インストール先：$host';
  }

  @override
  String get pluginsOfflineDescription => 'エンジンを起動するとインストール済みプラグインが表示されます。プラグインマーケットは今すぐ閲覧できます';

  @override
  String get pluginsIconChanged => 'アプリアイコンを選択しました。ホーム画面に戻ると更新されます';

  @override
  String get pluginsIconChangeFailed => '変更できませんでした。しばらくしてからお試しください';

  @override
  String get pluginsTheme => 'テーマ';

  @override
  String get pluginsAppearance => '外観';

  @override
  String get pluginsColors => 'カラー';

  @override
  String get pluginsFeatureIcons => '機能アイコン';

  @override
  String get pluginsAppIcon => 'アプリアイコン';

  @override
  String get pluginsPet => 'ペット';

  @override
  String get pluginsCustomColor => 'カスタム';

  @override
  String pluginsColorLabel(String label) {
    return 'カラー：$label';
  }

  @override
  String get pluginsCoral => 'コーラル';

  @override
  String get pluginsRouge => 'ルージュ';

  @override
  String get pluginsOchre => 'オーカー';

  @override
  String get pluginsMoss => 'モス';

  @override
  String get pluginsLake => 'レイク';

  @override
  String get pluginsIndigo => 'インディゴ';

  @override
  String get pluginsHue => '色相';

  @override
  String get pluginsWallpaper => '壁紙';

  @override
  String get pluginsFollowWallpaper => '壁紙のカラーに合わせる';

  @override
  String get pluginsAllowHighPower => 'バックグラウンド高消費電力を許可';

  @override
  String pluginsVivoBatteryPath(String app) {
    return 'バッテリー › バックグラウンド消費電力管理 › $app';
  }

  @override
  String get pluginsXiaomiBatterySetting => 'バッテリーセーバー：制限なし';

  @override
  String pluginsXiaomiBatteryPath(String app) {
    return 'アプリを管理 › $app › バッテリーセーバー';
  }

  @override
  String get pluginsHuaweiBatterySetting => 'バックグラウンド活動を許可';

  @override
  String pluginsHuaweiBatteryPath(String app) {
    return '電池 › アプリ起動 › $app';
  }

  @override
  String get pluginsOppoBatterySetting => 'バックグラウンド動作を許可';

  @override
  String pluginsOppoBatteryPath(String app) {
    return 'バッテリー › アプリのバッテリー管理 › $app';
  }

  @override
  String get pluginsSamsungBatterySetting => 'バッテリー：制限なし';

  @override
  String pluginsSamsungBatteryPath(String app) {
    return 'アプリ › $app › バッテリー';
  }

  @override
  String get pluginsVivoBatteryStep => '「バックグラウンド高消費電力を許可」をオンにする';

  @override
  String pluginsXiaomiBatteryFullPath(String app) {
    return 'アプリ設定 › アプリを管理 › $app › バッテリーセーバー › 制限なし';
  }

  @override
  String get pluginsXiaomiAutostart => '同じページで「自動起動」もオンにする';

  @override
  String get pluginsHuaweiBatteryStep => '「自動で管理」をオフにし、「バックグラウンド活動を許可」をオンにする';

  @override
  String get pluginsOppoBatteryStep => '「バックグラウンド動作を許可」をオンにする';

  @override
  String get pluginsSamsungBatteryStep => '「制限なし」を選択する';

  @override
  String get pluginsBackgroundTitle => 'バックグラウンド実行';

  @override
  String get pluginsBackgroundDescription => 'バックグラウンドでもチャットを最後まで完了させます';

  @override
  String get pluginsSystem => 'システム';

  @override
  String get pluginsSystemBatteryOptimization => 'システムのバッテリー最適化';

  @override
  String get pluginsTurnedOff => 'オフ';

  @override
  String get pluginsNotTurnedOff => 'オン';

  @override
  String get pluginsStayOnline => 'オンライン維持';

  @override
  String get pluginsKeepEngineNotification => '「エンジン実行中」の通知を維持';

  @override
  String pluginsLockInRecents(String app) {
    return '最近のアプリ一覧で $app をロック';
  }

  @override
  String get pluginsPhoneBrands => '各メーカー';

  @override
  String get pluginsOtherBrands => 'その他のメーカー';

  @override
  String pluginsConnectedHost(String host) {
    return '接続済み（$host）';
  }

  @override
  String pluginsConnectionError(String error) {
    return '接続失敗：$error';
  }

  @override
  String get pluginsConnecting => '接続中';

  @override
  String get pluginsDiagnosticsCopied => '診断情報をコピーしました';

  @override
  String get pluginsDiagnostics => '診断';

  @override
  String get pluginsDiagnosticsDescription => '不具合報告に添付してください（キーやトークンは含まれません）';

  @override
  String get pluginsRuntime => 'ランタイム';

  @override
  String get pluginsArchitecture => 'アーキテクチャ';

  @override
  String get pluginsBundledVersion => '内蔵バージョン';

  @override
  String get pluginsInstalledVersion => 'インストール済みバージョン';

  @override
  String get pluginsErrorLabel => 'エラー';

  @override
  String get pluginsConnection => '接続';

  @override
  String get pluginsAddress => 'アドレス';

  @override
  String get pluginsClient => 'クライアント';

  @override
  String get pluginsConfigured => '設定済み';

  @override
  String get pluginsExport => 'エクスポート';

  @override
  String get pluginsCopyDiagnostics => '診断情報をコピー';

  @override
  String get pluginsDiagnosticsContents => 'バージョンと接続状態のみを含みます';

  @override
  String get pluginsNotificationsPartlyBlocked => '一部システムでオフ';

  @override
  String get pluginsNotificationsBlocked => 'システムでオフ';

  @override
  String get pluginsTurnedOn => 'オン';

  @override
  String get pluginsNotifications => '通知';

  @override
  String get pluginsNotificationSettingsFailed => '設定を開けません。「設定 › アプリ › DSH Go › 通知」で有効にしてください';

  @override
  String get pluginsSystemNotificationsOff => 'システム通知がオフです';

  @override
  String get pluginsBackgroundNoAlerts => 'バックグラウンド実行中に通知が届きません';

  @override
  String get pluginsApprovalNotificationsOff => '「承認待ち」通知がオフです';

  @override
  String get pluginsBackgroundNoApprovalAlerts => 'バックグラウンド実行中に承認待ちの通知が届きません';

  @override
  String get pluginsDoneNotificationsOff => '「ターン完了」通知がオフです';

  @override
  String get pluginsBackgroundNoDoneAlerts => 'バックグラウンド実行中に完了・エラー通知が届きません';

  @override
  String get pluginsFailedNotificationsOff => '「エラー通知」がオフです';

  @override
  String get pluginsBackgroundNoFailedAlerts => 'バックグラウンド実行中にエラー通知が届きません';

  @override
  String get pluginsSendTestNotification => 'テスト通知を送信';

  @override
  String get pluginsSendTestNotificationSubtitle => '通知音・バナー・ロック画面表示が正常か確認';

  @override
  String get pluginsSendTestAction => '送信';

  @override
  String get pluginsTestNotificationTitle => 'テスト通知';

  @override
  String get pluginsTestNotificationBody => '通知・サウンド・バナーは正常に動作しています';

  @override
  String get pluginsTestNotificationPublic => 'DSH 通知テスト';

  @override
  String get pluginsTestNotificationSent => 'テスト通知を送信しました';

  @override
  String get pluginsTestNotificationBlocked => 'システム通知がオフのためテスト通知を表示できません';

  @override
  String get pluginsTurnOn => 'オンにする';

  @override
  String get pluginsNotificationsDescription => '応答の完了や承認が必要なときに通知します';

  @override
  String get pluginsAllowNotifications => '通知を許可';

  @override
  String get pluginsNotificationsAndBanners => 'システム通知と上部バナー';

  @override
  String get pluginsAlerts => '通知項目';

  @override
  String get pluginsRemoteAlertsRequirement => 'アプリが起動中でオンラインのときに届きます';

  @override
  String get pluginsTurnComplete => 'ターン完了';

  @override
  String get pluginsReplyPreview => '応答の冒頭を含める';

  @override
  String get pluginsErrorOrStopped => 'エラーまたは停止';

  @override
  String get pluginsErrorOrStoppedDescription => 'リクエスト失敗、エンジン再起動、または停止時';

  @override
  String get pluginsApprovalDescription => 'コマンド実行やファイル編集などの承認が必要なとき';

  @override
  String get pluginsQuestions => '質問';

  @override
  String get pluginsQuestionsDescription => 'AI から回答を求められたとき';

  @override
  String get pluginsSystemSettings => 'システム設定';

  @override
  String get pluginsLockScreenPrivacy => 'ロック画面でチャット内容を隠す';

  @override
  String get pluginsSoundBannerLockScreen => 'サウンド・バナー・ロック画面';

  @override
  String get pluginsEnableFloatingNotifications => 'バナーが表示されない場合は「フローティング通知」をオンにしてください';

  @override
  String get pluginsPersonalPreferences => '個人設定';

  @override
  String get pluginsPreferencesDescription => '新しいチャットはこの指示に従って応答します';

  @override
  String get pluginsPreferencesHint => '例：日本語で回答してください。主に Flutter を書いています';

  @override
  String get pluginsSaving => '保存中';

  @override
  String get pluginsShareLink => '共有リンク';

  @override
  String get pluginsInstallPlugin => 'プラグインをインストール';

  @override
  String get pluginsImportProfile => '設定をインポート';

  @override
  String get pluginsImportTo => 'インポート先';

  @override
  String get pluginsInstallTo => 'インストール先';

  @override
  String get pluginsVerification => '検証';

  @override
  String get pluginsSize => 'サイズ';

  @override
  String get pluginsVerified => '検証済み';

  @override
  String get pluginsVerificationMismatch => '検証不一致';

  @override
  String get pluginsCannotVerify => '検証できません';

  @override
  String get pluginsVerifying => '検証中';

  @override
  String get pluginsPresets => 'プリセット';

  @override
  String get pluginsSkills => 'スキル';

  @override
  String get pluginsAdded => '追加';

  @override
  String get pluginsModified => '変更';

  @override
  String get pluginsNoChanges => '変更なし';

  @override
  String get pluginsUnavailable => '利用不可';

  @override
  String get pluginsHostProfileReadFailed => 'このホストの設定を読み込めませんでした';

  @override
  String get pluginsAlreadyMatches => 'このホストはすでに同じ状態です';

  @override
  String get pluginsUnsuccessful => '失敗';

  @override
  String get pluginsSkipped => 'スキップ';

  @override
  String get pluginsView => '確認';

  @override
  String get pluginsImport => 'インポート';

  @override
  String get pluginsHostPluginsReadFailed => 'このホストのプラグインを読み込めませんでした';

  @override
  String pluginsUpdateTo(String version) {
    return '$version に更新';
  }

  @override
  String pluginsImportCount(int count) {
    return '$count件をインポート';
  }

  @override
  String get pluginsImporting => 'インポート中';

  @override
  String get pluginsInstallingActive => 'インストール中';

  @override
  String pluginsImportFailedCount(int count) {
    return '$count件失敗';
  }

  @override
  String get pluginsCouldNotInstall => 'インストールできませんでした';

  @override
  String get pluginsEngineRestartToApply => 'エンジンを再起動すると反映されます';

  @override
  String pluginsRemoteRestartToApply(String host) {
    return '$host の DSH を再起動すると反映されます';
  }

  @override
  String pluginsImportedCount(int count) {
    return '$count件をインポートしました';
  }

  @override
  String get pluginsLocalPluginUnshareable => 'ローカルインストールしたプラグインは共有できません';

  @override
  String get pluginsSharePlugin => 'プラグインを共有';

  @override
  String pluginsPluginCount(int count) {
    return 'プラグイン $count個';
  }

  @override
  String pluginsSettingsCount(int count) {
    return '設定 $count件';
  }

  @override
  String pluginsPresetCount(int count) {
    return 'プリセット $count個';
  }

  @override
  String pluginsSkillCount(int count) {
    return 'スキル $count個';
  }

  @override
  String get pluginsNothingSelected => '未選択';

  @override
  String get pluginsNext => '次へ';

  @override
  String get pluginsNothingToShare => '共有できる項目がありません';

  @override
  String get pluginsProfileReadFailed => '設定を読み込めませんでした';

  @override
  String get pluginsShareProfile => '設定を共有';

  @override
  String pluginsFileCount(int count) {
    return 'ファイル $count個';
  }

  @override
  String get pluginsShareNeedsUpdate => '開くにはアプリの更新が必要です';

  @override
  String get pluginsShareUnusable => 'この共有コードは使用できません';

  @override
  String get pluginsShareDamaged => 'この共有コードは不完全または破損しています';

  @override
  String get pluginsShareFileReadFailed => 'このファイルを読み込めませんでした';

  @override
  String get pluginsShareOpenFailed => 'この共有コードを開けませんでした';

  @override
  String get pluginsPluginShareTitle => 'DSH Go プラグイン';

  @override
  String get pluginsShareSheetOpenFailed => '共有メニューを開けませんでした';

  @override
  String get pluginsSavePermissionDenied => 'ストレージ権限がないため保存できませんでした';

  @override
  String get pluginsQrCode => 'QR コード';

  @override
  String get pluginsSaveAsFile => 'ファイルとして保存';

  @override
  String get pluginsGistLinkReady => 'Gist リンクを作成しました';

  @override
  String get pluginsTooLargeShareFile => '内容が多いためファイルで共有します';

  @override
  String get pluginsGenerateLink => 'リンクを作成';

  @override
  String get pluginsGitHubToken => 'GitHub トークン';

  @override
  String get pluginsGistPermissionNeeded => 'gist 権限が必要です';

  @override
  String get pluginsGenerateGistLink => 'Gist リンクを作成';

  @override
  String get pluginsShareQrCode => '共有コードの QR コード';

  @override
  String pluginsUpdateCurrentWarning(String to) {
    return '現在のバージョンを削除してから $to を入れます。失敗した場合は再インストールが必要です。';
  }

  @override
  String pluginsUpdateVersionWarning(String from, String to) {
    return '$from を削除してから $to を入れます。失敗した場合は再インストールが必要です。';
  }

  @override
  String pluginsUninstalledRestartLocal(String title) {
    return '「$title」をアンインストールしました。エンジンを再起動すると完全に削除されます';
  }

  @override
  String pluginsUninstalledRestartRemote(String title, String host) {
    return '「$title」をアンインストールしました。$host の DSH を再起動すると完全に削除されます';
  }

  @override
  String get pluginsEnableFailed => '有効にできませんでした';

  @override
  String get pluginsDisableFailed => '無効にできませんでした';

  @override
  String get pluginsEnabledRestartLocal => '有効にしました。エンジンを再起動すると反映されます';

  @override
  String pluginsEnabledRestartRemote(String host) {
    return '有効にしました。$host の DSH を再起動すると反映されます';
  }

  @override
  String get pluginsDisabledRestartLocal => '無効にしました。エンジンを再起動すると反映されます';

  @override
  String pluginsDisabledRestartRemote(String host) {
    return '無効にしました。$host の DSH を再起動すると反映されます';
  }

  @override
  String pluginsRelayCommandInstruction(String host) {
    return '$host のターミナルで実行してください：';
  }

  @override
  String get pluginsPermissionLocalThirdParty =>
      'サンドボックス外で動作し、ファイルの読み書き、コマンド実行、API キーと許可済みストレージの読み取りができます。\nサードパーティ製で、DSH の審査は受けていません。';

  @override
  String get pluginsPermissionLocalTrusted =>
      'サンドボックス外で動作し、ファイルの読み書き、コマンド実行、API キーと許可済みストレージの読み取りができます。\n信頼できるプラグインだけをインストールしてください。';

  @override
  String get pluginsPermissionRemoteThirdParty =>
      'サンドボックス外で動作し、ファイルの読み書き、コマンド実行、API キーの読み取りができます。\nサードパーティ製で、DSH の審査は受けていません。';

  @override
  String get pluginsPermissionRemoteTrusted =>
      'サンドボックス外で動作し、ファイルの読み書き、コマンド実行、API キーの読み取りができます。\n信頼できるプラグインだけをインストールしてください。';

  @override
  String pluginsSelectedQrCount(int count) {
    return '$count件選択済み · QR コード作成可';
  }

  @override
  String pluginsSelectedFileCount(int count) {
    return '$count件選択済み · ファイルで共有';
  }

  @override
  String get pluginsListSeparator => '、';

  @override
  String pluginsActionFailure(String action, String reason) {
    return '$action：$reason';
  }

  @override
  String pluginsInventorySemantics(String title, String status) {
    return '$title、$status';
  }

  @override
  String pluginsSettingsChanges(String shown, int count) {
    return '$shown ほか $count件';
  }

  @override
  String get pluginsLoadStatus => '読み込み状態';

  @override
  String get pluginsLoadPartial => '一部稼働中';

  @override
  String get pluginsLoadFailed => '読み込み失敗';

  @override
  String get pluginsLoadNotReady => '未準備';

  @override
  String get pluginsLoadMetadata => 'メタデータ診断';

  @override
  String pluginsLoadRunningCount(int running, int total) {
    return '$running / $total個のコンポーネントが稼働中';
  }

  @override
  String get pluginsLoadUnreported => '未報告';

  @override
  String get pluginsLoadNoRuntimeDetail => 'エラーの詳細がありません。エンジンログをご確認ください。';

  @override
  String get pluginsLoadRemoteLogs => 'このホストのエンジンログをご確認ください。';

  @override
  String get pluginsWorkshopSection => 'ワークショップ作品';

  @override
  String pluginsWorkshopCount(int count) {
    return 'ワークショップ作品 $count件';
  }

  @override
  String get pluginsWorkshopNotFound => 'ワークショップに見つかりませんでした';

  @override
  String get pluginsWorkshopUnavailable => '現在ワークショップからインストールできません';

  @override
  String get pluginsWorkshopNeedHostForPlugins => 'プラグインをインストールできるホストに接続してください';

  @override
  String get pluginsWorkshopShareTitle => 'セットアップを共有';

  @override
  String get pluginsWorkshopShareDefaultName => 'マイセットアップ';

  @override
  String get pluginsWorkshopShareNameHint => 'セットアップ名（任意）';

  @override
  String get pluginsWorkshopKindPet => 'ピクセルペット';

  @override
  String get pluginsWorkshopKindCompanion => 'コンパニオン';

  @override
  String get pluginsWorkshopKindTheme => 'テーマ';

  @override
  String get pluginsWorkshopInstallFailed => 'ワークショップからインストールできませんでした';

  @override
  String get connectorsTitle => 'コネクタと MCP';

  @override
  String get connectorsEntrySubtitle => '公式コネクタと MCP サーバー';

  @override
  String get connectorsHint => '公式コネクタと MCP サーバー。開いてログインします';

  @override
  String get connectorsAccounts => 'アカウント';

  @override
  String get connectorsServers => 'MCP サーバー';

  @override
  String get connectorsEmpty => 'コネクタや MCP サーバーはまだありません';

  @override
  String get connectorsEmptyHint => 'プラグインで Feishu・DingTalk・Notion などの公式コネクタを有効にしてください';

  @override
  String get connectorsFailed => '完了できませんでした。もう一度お試しください';

  @override
  String get connectorsActions => 'その他の操作';

  @override
  String get connectorsProbe => '接続テスト';

  @override
  String get connectorsRestart => '再起動';

  @override
  String get connectorsStateConnected => '接続済み';

  @override
  String get connectorsStateConnecting => '接続中';

  @override
  String get connectorsStateAuthorize => '認可が必要';

  @override
  String get connectorsStateFailed => 'エラー';

  @override
  String get connectorsStateStopped => '停止中';

  @override
  String get connectorsRemoved => '設定から削除されました（クリーンアップ未完了）';

  @override
  String connectorsProbeOk(int ms) {
    return '接続成功（$ms ms）';
  }

  @override
  String get connectorsProbeFailed => '接続できませんでした';

  @override
  String connectorsTools(int count) {
    return '$count個のツールを提供';
  }

  @override
  String get connectorsToolsTruncated => 'ツールが多すぎるため一部のみ表示しています';

  @override
  String connectorsStateTools(int count) {
    return '接続済み · $count個のツール';
  }

  @override
  String get connectorsStateCredentials => '認証情報が不足しています';

  @override
  String get pluginsRestartHelp => '再起動の方法';

  @override
  String get pluginsRemoteRestartHelp =>
      '作業を保存し、ほかに利用者がいないことを確かめてから、ホストで DSH を再起動します：\n\nデスクトップアプリ：完全に終了して開き直す\nターミナル：Ctrl+C で終了し、元のコマンド（例 dsh web）を再実行\nシステムサービス：サービス管理画面で再起動';

  @override
  String get pluginsRestartPending => '再起動待ち';

  @override
  String get plugslotsSurfaceComposerTools => 'プラスパネル';

  @override
  String get plugslotsSurfaceSessionActions => 'チャット操作';

  @override
  String get plugslotsSurfaceTurnNote => 'ターン末尾メモ';

  @override
  String get plugslotsSurfaceComposerActions => '入力欄ボタン';

  @override
  String get plugslotsSurfaceMessageActions => 'メッセージメニュー';

  @override
  String get plugslotsSurfaceComposerStrip => 'ステータスバー';

  @override
  String get plugslotsSurfacePanel => 'パネル';

  @override
  String get plugslotsNativeUi => 'ネイティブ UI';

  @override
  String plugslotsIssueCount(int count) {
    return '$count件の問題';
  }

  @override
  String get plugslotsAllGood => '正常';

  @override
  String plugslotsViewSize(String size) {
    return 'ビュー $size';
  }

  @override
  String plugslotsInvokeMs(int ms) {
    return '応答 $ms ms';
  }

  @override
  String get plugslotsLastView => '最新のビュー';

  @override
  String get plugslotsLastInvoke => '最新の応答';

  @override
  String get plugslotsProblems => '問題';

  @override
  String get plugslotsNoProblems => '問題なし';

  @override
  String plugslotsWantsDraft(String plugin) {
    return '「$plugin」が入力欄の読み取りを求めています';
  }

  @override
  String plugslotsWantsClipboard(String plugin) {
    return '「$plugin」がクリップボードの読み取りを求めています';
  }

  @override
  String plugslotsWantsBoth(String plugin) {
    return '「$plugin」が入力欄とクリップボードの読み取りを求めています';
  }

  @override
  String get plugslotsWantsWhen => 'タップしたときのみ読み取ります';

  @override
  String get plugslotsAllow => '許可';

  @override
  String plugslotsNoResponse(String plugin) {
    return '「$plugin」から応答がありません';
  }

  @override
  String plugslotsFailed(String plugin) {
    return '「$plugin」でエラーが発生しました';
  }

  @override
  String get plugslotsNewCommandTitle => '新しいチャットでこのコマンドを実行しますか？';

  @override
  String get plugslotsNewCommandRun => '作成して実行';

  @override
  String get plugslotsNeedsChat => '先にチャットを開いてください';

  @override
  String plugslotsFromPlugin(String plugin) {
    return '「$plugin」より';
  }

  @override
  String get plugslotsPanelOffline => 'プラグインに接続できません';

  @override
  String plugslotsIssueTrimmed(int max) {
    return '$max文字を超えたため省略されました';
  }

  @override
  String get plugslotsIssueNewerProtocol => 'アプリの更新が必要です';

  @override
  String plugslotsIssueUnknownEffect(String name) {
    return '未対応の効果「$name」です';
  }

  @override
  String get plugslotsIssueLate => 'タップから 3秒以上経って返されたため無視されました';

  @override
  String get plugslotsIssueHttps => 'https リンクのみ対応しています';

  @override
  String plugslotsIssueUnknownPage(String page) {
    return '「$page」というページは存在しません';
  }

  @override
  String get plugslotsIssueThrottled => '通知の頻度が高すぎるためスキップされました';

  @override
  String get plugslotsIssueMissing => '必須項目が不足しています';

  @override
  String get plugslotsIssueDuplicate => 'id が重複しているためスキップされました';

  @override
  String plugslotsWantsMessage(String plugin) {
    return '「$plugin」がこの返信の読み取りを求めています';
  }

  @override
  String get plugslotsCodeInvalidManifest => 'マニフェストが無効なため、ネイティブ機能は無効化されました';

  @override
  String get plugslotsCodeInvalidField => '書式が不正なためスキップされました';

  @override
  String get plugslotsCodeUnknownField => '不明なフィールドは無視されました';

  @override
  String get plugslotsCodeUnknownSurface => 'このスロットはまだ未対応のため無視されました';

  @override
  String get plugslotsCodeTooMany => '上限を超えた分は非表示になります';

  @override
  String get plugslotsCodeTooLong => '文字数が長すぎるため省略されました';

  @override
  String get plugslotsCodeNoHandler => 'プラグインが未対応のため一時非表示にしています';

  @override
  String get plugslotsCodeUndeclared => 'マニフェストに未宣言の項目が登録されたため無視されました';

  @override
  String get plugslotsCodeViewFile => 'ビューファイルを読み込めませんでした';

  @override
  String get plugslotsCodeBadEffect => 'アクションの書式が不正なためスキップされました';

  @override
  String plugslotsCodeViolation(int count) {
    return '$count回エラーが発生しました';
  }

  @override
  String get plugslotsCodeDegraded => 'エラーが多すぎるため、次回起動まで無効化されました';

  @override
  String get plugslotsCodeTimeout => 'プラグインの応答がタイムアウトしました';

  @override
  String get plugslotsCodeRateLimited => 'タップの間隔が短すぎます';

  @override
  String get plugslotsCodeNotFound => 'プラグインが無効または見つかりません';

  @override
  String get plugslotsCodePluginError => 'プラグインでエラーが発生しました';

  @override
  String get plugslotsCodeInvalidView => 'ビューが無効です';

  @override
  String get plugslotsCodeLimit => '購読数が上限を超えています';

  @override
  String get plugslotsCodeOther => 'その他の問題';

  @override
  String get plugslotsCodeUnknownEffect => '未対応のアクションのためスキップされました';

  @override
  String get plugslotsNotDone => '未完了';

  @override
  String get plugslotsWorking => '実行中';

  @override
  String get plugslotsTapToCancel => 'タップでキャンセル';

  @override
  String get plugslotsCodeTooManyPending => '未完了の処理が 2件残っています';

  @override
  String get plugslotsCodeNoStream => '接続が切れました';

  @override
  String plugslotsVoiceAsk(String plugin) {
    return '「$plugin」に発話の検知を許可しますか？';
  }

  @override
  String get plugslotsVoiceWhen => '話し始めると読み上げを止めます。音声の判定は端末内だけで行います。';

  @override
  String get plugslotsVoiceDeny => '許可しない';

  @override
  String get plugslotsVoiceSwitch => '発話を検知';

  @override
  String get plugslotsPickerUnavailable => 'この端末ではファイル選択に対応していません';

  @override
  String get plugslotsPickerBusy => '現在のファイル選択を先に完了してください';

  @override
  String plugslotsPickerLimit(int count) {
    return '最大 $countファイル、1件あたり 8 MiB、合計 16 MiB まで';
  }

  @override
  String get plugslotsPickerFailed => 'ファイルをプラグインに渡せませんでした。もう一度お試しください';

  @override
  String get plugslotsWebPlacesTitle => 'Web 版インターフェース';

  @override
  String get plugslotsPlaceBesideComposer => '入力欄の横';

  @override
  String get plugslotsPlaceHeader => 'チャット上部バー';

  @override
  String get plugslotsPlaceMessages => 'メッセージ内';

  @override
  String get plugslotsPlaceOverlay => 'オーバーレイ';

  @override
  String get plugslotsPlaceSidebar => 'サイドバー';

  @override
  String get plugslotsPlaceRightbar => '右サイドバー';

  @override
  String get plugslotsPlaceFiles => 'ファイルプレビュー';

  @override
  String get plugslotsPlaceSettings => '設定';

  @override
  String get plugslotsPlacePlugins => 'プラグイン画面';

  @override
  String get plugslotsPlaceNewChat => '新しいチャット画面';

  @override
  String get plugslotsPlaceElsewhere => 'その他の場所';

  @override
  String get plugslotsPlaceUnknown => '独自の Web 画面';

  @override
  String get plugslotsChatEntry => 'プラグイン';

  @override
  String plugslotsChatWebFrom(String names) {
    return 'Web プラグイン · $names';
  }

  @override
  String get plugslotsDraftPreserved => '下書きを置き換えず、現在の文章を残しました。';

  @override
  String get plugViewInvalid => 'プラグインビューにエラーがあります';

  @override
  String get plugViewEmpty => 'データがありません';

  @override
  String get plugViewImageUnavailable => '画像を表示できません';

  @override
  String get plugViewUnavailableList => 'リストを表示できません';

  @override
  String get plugViewUnavailableKeyValue => '詳細情報を表示できません';

  @override
  String get plugViewUnavailableProgress => '進捗を表示できません';

  @override
  String get plugViewUnavailableTable => 'テーブルを表示できません';

  @override
  String get plugViewUnavailableActions => 'ボタンを表示できません';

  @override
  String plugViewFrom(String name) {
    return '$name より';
  }

  @override
  String plugViewUnknownTone(String value) {
    return '不明な tone $value は無視されました（使用可能：good, warn, bad, info, muted）';
  }

  @override
  String plugViewBadActionId(String value) {
    return 'アクション id $value が不正なため、この要素はタップできません';
  }

  @override
  String plugViewBadAction(String shape) {
    return 'アクションは id 文字列または $shape である必要があります（無視されました）';
  }

  @override
  String plugViewArgsLimit(int limit) {
    return 'アクション引数が上限（$limit バイト）を超えたため無視されました';
  }

  @override
  String plugViewUnknownIcon(String value) {
    return '不明なアイコン $value のためデフォルトアイコンを表示します';
  }

  @override
  String plugViewExpectedItems(String shape) {
    return '各要素が $shape の配列である必要があります';
  }

  @override
  String plugViewSkippedItem(String shape) {
    return '$shape である必要があるため、この項目をスキップしました';
  }

  @override
  String get plugViewBadMax => 'max は 0 より大きい数値である必要があります（100 として扱います）';

  @override
  String plugViewColumnLimit(int first, int second) {
    return '$first列あり、上限の $second列を超えています';
  }

  @override
  String plugViewFirstColumns(int limit) {
    return '先頭 $limit列のみ表示します';
  }

  @override
  String plugViewFirstRows(int limit) {
    return '先頭 $limit行のみ表示します';
  }

  @override
  String get plugViewOnePrimary => '1つのビューにプライマリボタンは1つまでです。通常ボタンとして表示します';

  @override
  String get plugViewBadImageSource => '画像はプラグインリソース asset:<パス>（png・jpg・webp・gif）または data:image/… のみ対応しています';

  @override
  String get plugViewBadAspect => 'aspect は 0.25〜4 の数値である必要があります（無視されました）';

  @override
  String plugViewImageTooLarge(int limit) {
    return 'data: 画像が上限（$limit バイト）を超えています';
  }

  @override
  String get plugViewImageDecode => '画像をデコードできません（PNG・JPEG・WebP・GIF のみ対応）';

  @override
  String get plugViewImagePixels => '画像サイズが上限を超えています（1辺 4096 ピクセル、合計 400万ピクセルまで）';

  @override
  String plugViewTooDeep(int limit) {
    return 'JSON のネストが上限（$limit階層）を超えています';
  }

  @override
  String get plugViewV2Content => 'プラグインコンテンツ';

  @override
  String plugViewVersionFallback(String version) {
    return 'ビューバージョン $version には未対応のため、互換表示を使用します';
  }

  @override
  String plugViewStyleInvalid(String values) {
    return 'スタイルが無効です（対応値：$values）';
  }

  @override
  String get plugViewStyleReserved => 'このスタイルはアプリ予約済みのため無視されました';

  @override
  String get plugViewStyleContainerOnly => 'このスタイルは stack と row でのみ使用できます';

  @override
  String get plugViewStyleTextOnly => 'このスタイルは text・metric・callout でのみ使用できます';

  @override
  String plugViewContrastAdjusted(String mode, String before, String after, String minimum) {
    return '$mode：$before を $after に補正しました（コントラスト比 $minimum:1 以上）';
  }

  @override
  String get plugViewRichLimit => 'リッチテキストが上限を超えたため省略されました';

  @override
  String plugViewBadTrend(int max) {
    return 'trend には 2〜$max個の数値（null 可）が必要です（無視されました）';
  }

  @override
  String plugViewGalleryPicture(int index) {
    return '$index枚目';
  }

  @override
  String get pullRequestRowTitle => 'PR';

  @override
  String get pullRequestDraft => 'ドラフト';

  @override
  String get pullRequestMerged => 'マージ済み';

  @override
  String get pullRequestClosed => 'クローズ済み';

  @override
  String get pullRequestOpen => 'オープン';

  @override
  String pullRequestChecksShort(int passed, int total) {
    return 'CI $passed/$total';
  }

  @override
  String get pullRequestConflicts => '競合あり';

  @override
  String get pullRequestChangesRequested => '修正要求あり';

  @override
  String get pullRequestApproved => '承認済み';

  @override
  String get pullRequestReviewRequired => 'レビュー待ち';

  @override
  String get pullRequestSignInValue => 'ログインで表示';

  @override
  String get pullRequestNoAccessValue => 'アクセス権なし';

  @override
  String get pullRequestRateLimitedValue => 'GitHub制限中';

  @override
  String get pullRequestCiFailing => '失敗したチェックあり';

  @override
  String get pullRequestCiRunning => 'チェック実行中';

  @override
  String get pullRequestCiPassing => 'すべてのチェックに合格';

  @override
  String get pullRequestCiCancelled => 'キャンセルされたチェックあり';

  @override
  String get pullRequestChecks => 'チェック';

  @override
  String pullRequestChecksFailed(int count) {
    return '$count件失敗';
  }

  @override
  String pullRequestChecksRunning(int count) {
    return '$count件実行中';
  }

  @override
  String pullRequestChecksPassed(int count) {
    return '$count件合格';
  }

  @override
  String pullRequestChecksCancelled(int count) {
    return '$count件キャンセル';
  }

  @override
  String pullRequestChecksSkipped(int count) {
    return '$count件スキップ';
  }

  @override
  String get pullRequestChecksNone => 'このコミットにチェックはありません';

  @override
  String get pullRequestChecksTruncated => '最初の100件のみ表示しています';

  @override
  String pullRequestChecksShowRest(int count) {
    return '残り$count件を表示';
  }

  @override
  String get pullRequestChecksHideRest => '折りたたむ';

  @override
  String get pullRequestReview => 'レビュー';

  @override
  String get pullRequestReviewNone => 'まだレビューはありません';

  @override
  String get pullRequestReviewWaiting => 'レビュー待ち';

  @override
  String get pullRequestMerge => 'マージ可否';

  @override
  String get pullRequestMergeReady => 'マージ可能';

  @override
  String get pullRequestMergeConflicts => '競合があるため先に解消してください';

  @override
  String get pullRequestMergeBlocked => 'ブランチ保護によりブロックされています';

  @override
  String pullRequestMergeBehind(String base) {
    return '$baseより遅れています';
  }

  @override
  String get pullRequestMergeUnknown => 'GitHubが確認中';

  @override
  String get pullRequestOpenOnGitHub => 'GitHubで開く';

  @override
  String get pullRequestOpenFailed => 'ブラウザを開けませんでした';

  @override
  String get pullRequestRefresh => '更新';

  @override
  String get pullRequestStale => '現在GitHubに接続できません。以下は前回取得した結果です。';

  @override
  String pullRequestRateLimited(String time) {
    return 'GitHub の回数制限に達しました。$time に回復します。ログインすると上限が上がります';
  }

  @override
  String pullRequestSignInNeeded(String repo) {
    return '$repo の PR を表示できません。GitHub にログインして再試行してください';
  }

  @override
  String pullRequestNoAccess(String login, String repo) {
    return '@$login には $repo の権限がありません。別のアカウントを使うか、組織にこのアプリの承認を依頼してください';
  }

  @override
  String get pullRequestSignIn => 'GitHubにログイン';

  @override
  String get pullRequestSwitchAccount => 'アカウントを切り替え';

  @override
  String pullRequestSignedIn(String login) {
    return 'GitHubアカウント @$login で取得中';
  }

  @override
  String get pullRequestAnonymous => '未ログイン。公開リポジトリのみ';

  @override
  String get pullRequestSignOut => 'ログアウト';

  @override
  String get pullRequestSignInTitle => 'GitHubにログインしてPRを確認';

  @override
  String get pullRequestSignInLead =>
      '非公開リポジトリの PR と CI を表示できます。権限には書き込みも含まれますが、アプリは読み取りにのみ使います。トークンはこの端末に保存され、GitHub にのみ送信されます。GitHub の Settings › Applications でいつでも取り消せます。';

  @override
  String get readListUpdating => '更新中 · 前回の結果';

  @override
  String get readListOffline => 'オフライン · 前回の結果';

  @override
  String get readListFailed => '未更新 · 前回の結果';

  @override
  String get remoteAttentionTitle => 'リモート受信トレイ';

  @override
  String get remoteAttentionRead => '既読にする';

  @override
  String get remoteAttentionEmpty => 'このホストに保留中のセッションはありません';

  @override
  String get remoteAttentionChanged => '接続が変わりました。チャット一覧から開き直してください';

  @override
  String get remoteAttentionPending => '待機中';

  @override
  String get remoteDshMode => 'インスタンス管理';

  @override
  String get remoteManaged => 'マネージド DSH';

  @override
  String get remoteAttachOnly => '既存 DSH';

  @override
  String get remoteAgentsOnly => 'Agent のみ';

  @override
  String get remoteManagedHelp => '自動で起動、または実行中のものを使用';

  @override
  String get remoteAttachOnlyHelp => '実行中の DSH に接続し、起動や停止はしません';

  @override
  String get remoteAgentsOnlyConnected => 'SSH 接続済み（Agent のみ）';

  @override
  String get remoteDshPort => 'リモート DSH ポート';

  @override
  String get remoteDshToken => 'DSH ログイントークン';

  @override
  String get remoteTokenManual => '手動入力';

  @override
  String get remoteTokenFile => 'リモートファイル';

  @override
  String get remoteTokenFileRequired => 'リモートのトークンファイルのパスを入力してください。';

  @override
  String get remoteTokenFileHelp => 'SSH ホスト上のパス。ファイルには 1 行でトークンだけを入れます';

  @override
  String get remoteErrAttachTokenFile => 'ホストのトークンファイルを読めません。パスと読み取り権限を確認してください';

  @override
  String get remoteDshTokenHelp => '起動リンクの token。この端末にのみ保存';

  @override
  String get remoteAttachWorkingDirectoryHelp => 'ホスト上の絶対パス。空欄なら DSH の既定';

  @override
  String get remoteSshCompression => 'SSH 圧縮';

  @override
  String get remoteSshCompressionHelp => '低速回線で通信量を節約';

  @override
  String remoteRestartManagedTitle(String name) {
    return '「$name」の DSH を再起動しますか？';
  }

  @override
  String get remoteRestartManaged => 'マネージド DSH を再起動';

  @override
  String get remoteErrSharedInstance => 'マネージド DSH は実行中ですが、接続できませんでした。\n\n「既存 DSH」に切り替えるか、「ホストを編集」で再起動してください。';

  @override
  String get remoteErrAttachSettings => '有効なリモート DSH ポートとログイントークンを入力してください';

  @override
  String get remoteDshAttached => '既存の DSH に接続しました';

  @override
  String get remoteConnectionSettings => '接続設定';

  @override
  String get remoteAutoConnectOnStartup => '前回使用したホストに自動接続';

  @override
  String get remoteAutoConnectOnStartupHint => 'オフ時はこの端末のローカルから開始します';

  @override
  String get remoteStepConnect => 'サーバーに接続';

  @override
  String get remoteStepVerifyHostKey => 'ホストのフィンガープリントを検証';

  @override
  String get remoteStepStartDsh => 'DSH を起動';

  @override
  String get remoteStepTunnel => 'トンネルを確立';

  @override
  String get remoteConnecting => '接続中';

  @override
  String get remoteConnected => '接続済み';

  @override
  String get remoteReconnecting => '再接続中';

  @override
  String remoteReconnectAttempt(int count) {
    return '再接続中 · $count回目';
  }

  @override
  String get remoteErrInvalidServer => 'サーバーアドレスが無効です';

  @override
  String get remoteErrEmailPassword => 'メールアドレスまたはパスワードが正しくありません';

  @override
  String get remoteErrHostNotInAccount => 'このアカウントにこのホストが見つかりません';

  @override
  String get remoteHostFallback => 'このホスト';

  @override
  String get remoteErrHostOffline => 'ホストは現在オフラインです';

  @override
  String remoteErrHostRemoved(String name) {
    return '$name はあなたの DSH Remote アカウントから削除されています';
  }

  @override
  String get remoteErrRelaySignInExpired => 'DSH Remote のログインが期限切れです';

  @override
  String get remoteErrIdentityKeyChanged => 'ホストの身元キーが前回と一致しません';

  @override
  String get remoteErrIdentityUnconfirmed => 'ホストの身元フィンガープリントが未確認です';

  @override
  String get remoteErrConnectionReplaced => 'リモート接続が別の接続に置き換わりました';

  @override
  String get remoteErrHostRejected => 'ホストにより接続が拒否されました';

  @override
  String get remoteErrHostNotOwned => 'このホストはあなたの DSH Remote アカウントに紐付いていません';

  @override
  String get remoteErrUpdateNeeded => 'バージョンが一致しません。DSH Go とホストの Remote プラグインを更新してください';

  @override
  String get remoteErrVersionIncompatible => 'ホスト上の DSH または Remote プラグインの更新が必要です';

  @override
  String get remoteErrSignInTimeout => 'ログインがタイムアウトしました';

  @override
  String get remoteSignInCancelled => 'ログインをキャンセルしました';

  @override
  String get remoteErrBrowserSignInUnsupported => 'サーバーがブラウザログインに対応していません';

  @override
  String get remoteErrTooManyRequests => 'リクエストが多すぎます';

  @override
  String get remoteErrHostUnreachable => 'リモートホストに接続できませんでした';

  @override
  String get remoteErrTlsHandshake => 'TLS ハンドシェイクに失敗しました。サーバーのアドレスと HTTPS の設定を確認してください。';

  @override
  String get remoteErrRemoteConnection => 'リモート接続に失敗しました';

  @override
  String get remoteOnline => 'オンライン';

  @override
  String get remoteOffline => 'オフライン';

  @override
  String get remoteUnavailable => '一時利用不可';

  @override
  String get remoteErrHostNotFound => 'ホストが見つかりません';

  @override
  String get remoteConnectionStopped => 'リモート接続を停止しました';

  @override
  String remoteBootstrapReusePort(int port) {
    return '稼働中の DSH を再利用します（ポート $port）';
  }

  @override
  String get remoteBootstrapStarting => 'リモートで DSH を起動中…';

  @override
  String remoteErrCommandNotFound(String command) {
    return 'リモートに「$command」が見つかりません';
  }

  @override
  String get remoteErrDshMissing => 'ホストに dsh がありません。インストールするか、起動コマンドにフルパスを入力してください';

  @override
  String get remoteStartCommandExample => '起動コマンドの例：~/.nvm/versions/node/v22.0.0/bin/dsh web';

  @override
  String get remoteErrDshStartTimeout => 'リモート DSH の起動がタイムアウトしました';

  @override
  String get remoteErrDshLaunchPending => 'DSH は実行中ですが、アドレスをまだ取得できません。少し待って再試行してください';

  @override
  String get remoteErrDshExited => 'リモート DSH が起動直後に終了しました';

  @override
  String get remoteErrDshStart => 'リモートで DSH を起動できませんでした';

  @override
  String remoteExitCode(int code) {
    return '終了コード $code';
  }

  @override
  String get remoteErrNoShell => 'ホストに利用可能な sh がありません。Windows ホストには先に Git for Windows をインストールしてください';

  @override
  String get remoteErrFingerprintChanged => 'ホストのフィンガープリントが前回と異なるため切断しました';

  @override
  String get remoteErrFingerprintUnconfirmed => 'ホストのフィンガープリントが未確認です';

  @override
  String get remoteHostTrustCancelled => 'ホストの信頼確認をキャンセルしました';

  @override
  String get remoteCheckingDsh => 'リモートの DSH を確認中…';

  @override
  String get remoteErrDshPort => 'リモート DSH ポートに接続できません';

  @override
  String get remoteDshReused => 'リモートで稼働中の DSH を再利用しました';

  @override
  String get remoteDshStarted => 'リモートで DSH を起動しました';

  @override
  String get remoteErrDshSignIn => 'リモート DSH にログインできませんでした';

  @override
  String get remoteErrDshTunnel => 'トンネル経由で DSH に接続できませんでした';

  @override
  String get remoteErrDshSignInExpired => 'リモート DSH のログインが期限切れです';

  @override
  String get remoteErrDshStopped => 'リモート DSH が停止しました';

  @override
  String get remoteErrSshDisconnected => 'SSH 接続が切れました';

  @override
  String get remoteErrSshUnresponsive => 'SSH 接続から応答がありません';

  @override
  String remoteRetryCount(int count) {
    return '$count回再試行済み';
  }

  @override
  String get remoteErrSshNetworkChanged => 'ネットワーク切り替えにより SSH 接続が切れました';

  @override
  String get remoteErrReadFingerprint => 'ホストのフィンガープリントを読み取れませんでした';

  @override
  String get remoteErrNoFingerprint => 'サーバーからホストのフィンガープリントが提供されませんでした';

  @override
  String get remoteErrPasswordMissing => 'パスワードを入力してください';

  @override
  String remoteErrAddressUnresponsive(String host, int port) {
    return '$host:$port から応答がありません';
  }

  @override
  String get remoteErrPrivateKeyMissing => '秘密鍵を入力してください';

  @override
  String get remoteErrKeyNeedsPassword => 'この秘密鍵にはパスフレーズが必要です';

  @override
  String get remoteErrKeyPassword => '秘密鍵のパスフレーズが正しくありません';

  @override
  String get remoteErrKeyUnreadable => '秘密鍵を読み込めませんでした';

  @override
  String remotePrivateKeyFormats(String error) {
    return 'OpenSSH および PEM 形式の Ed25519・RSA・ECDSA 秘密鍵に対応しています。\n$error';
  }

  @override
  String remoteErrAddressRejected(String address) {
    return '$address に接続を拒否されました';
  }

  @override
  String remoteErrSshHostNotFound(String host) {
    return 'ホスト $host が見つかりません';
  }

  @override
  String remoteErrSshAddressUnresponsive(String address) {
    return '$address から応答がありません';
  }

  @override
  String get remoteErrUsernamePassword => 'ユーザー名またはパスワードが正しくありません';

  @override
  String get remoteErrPrivateKeyRejected => 'サーバーがこの秘密鍵を受け入れませんでした';

  @override
  String remoteAuthorizedKeysHelp(String username, String error) {
    return '公開鍵が $username の ~/.ssh/authorized_keys に登録されているか確認してください。\n$error';
  }

  @override
  String get remoteErrFingerprintUntrusted => 'ホストのフィンガープリントが信頼されていません';

  @override
  String get remoteErrSshHandshakeTimeout => 'SSH ハンドシェイクがタイムアウトしました';

  @override
  String get remoteErrSshInterrupted => 'SSH 接続が中断されました';

  @override
  String get remoteErrSshConnection => 'SSH 接続に失敗しました';

  @override
  String get remoteErrCommandTimeout => 'リモートコマンドがタイムアウトしました';

  @override
  String get remoteHostedErrNetwork => '共有サービスに接続できません。ネットワークを確認して再試行してください';

  @override
  String get remoteHostedErrTooLarge => 'チャットが大きすぎるためリンクを作成できません';

  @override
  String get remoteHostedErrRateLimited => '共有の頻度が高すぎます。しばらくしてからお試しください';

  @override
  String get remoteHostedErrCreate => 'リンクを作成できませんでした';

  @override
  String get remoteHostedErrUnavailable => '共有サービスは一時的に利用できません。しばらくしてからお試しください';

  @override
  String get remoteHostedErrGone => 'リンクの有効期限が切れたか、削除されています';

  @override
  String get remoteHostedErrForbidden => 'このリンクを削除する権限がありません';

  @override
  String get remoteHostedErrBroken => 'リンクが不完全または破損しています';

  @override
  String get remoteChat => 'チャット';

  @override
  String get remoteHostedTtlWeek => '7日間';

  @override
  String get remoteHostedTtlMonth => '30日間';

  @override
  String get remoteHostedTtlForever => '無期限';

  @override
  String get remoteForumSignIn => 'フォーラムにログイン';

  @override
  String get remoteForumSignInBenefits => '投稿・返信・いいね';

  @override
  String get remoteForumFinishSignIn => 'ブラウザでログインを完了してください';

  @override
  String get remoteReopenBrowser => 'ブラウザをもう一度開く';

  @override
  String get remoteForumSettings => 'フォーラム設定';

  @override
  String get remoteForumAccount => 'フォーラムアカウント';

  @override
  String get remoteForumTopic => 'トピック';

  @override
  String get remoteForumLikesReceived => '獲得いいね';

  @override
  String get remoteForumDaysVisited => '訪問日数';

  @override
  String get remoteForumNotifications => '通知';

  @override
  String remoteForumUnreadCount(int count) {
    return '未読 $count件';
  }

  @override
  String get remoteForumErrAddress => 'アドレスが正しくありません';

  @override
  String get remoteForumAddress => 'フォーラムアドレス';

  @override
  String remoteForumDefaultAddress(String host) {
    return 'デフォルト：$host';
  }

  @override
  String get remoteRestoreDefault => 'デフォルトに戻す';

  @override
  String get remoteForumUploadingImage => '画像をアップロード中…';

  @override
  String get remoteForumErrUploadImage => '画像をアップロードできませんでした';

  @override
  String get remoteForumTitleRequired => '先にタイトルを入力してください';

  @override
  String get remoteForumCategoryRequired => 'カテゴリを選択してください';

  @override
  String get remoteForumBodyRequired => '本文を入力してから投稿してください';

  @override
  String remoteForumReplyCaption(String username, String title) {
    return '@$username への返信 · $title';
  }

  @override
  String get remoteForumNewTopic => '新しいトピック';

  @override
  String get remoteForumTitle => 'タイトル';

  @override
  String get remoteForumComposerHint => '本文を入力（Markdown 対応）';

  @override
  String get remoteForumPublish => '投稿';

  @override
  String get remoteForumImage => '画像';

  @override
  String get remoteForumAttachShareCode => '共有コードを添付';

  @override
  String get remoteForumPendingApproval => '送信しました。承認後に公開されます';

  @override
  String get remoteForumLatest => '最新';

  @override
  String get remoteForumTop => '人気';

  @override
  String get remoteForumErrOpen => 'フォーラムを開けませんでした';

  @override
  String get remoteForumNoTopics => 'トピックはまだありません';

  @override
  String get remoteForumPost => '投稿する';

  @override
  String get remoteForum => 'フォーラム';

  @override
  String remoteForumNotificationsUnread(int count) {
    return '通知、未読 $count件';
  }

  @override
  String get remoteForumSearch => '検索';

  @override
  String get remoteForumSearchHint => 'トピックや投稿を検索';

  @override
  String get remoteForumSignedIn => 'フォーラムにログインしました';

  @override
  String get remoteForumSignInForNotifications => 'ログインして通知を確認';

  @override
  String get remoteForumErrNotifications => '通知を読み込めませんでした';

  @override
  String get remoteForumNoNotifications => '通知はまだありません';

  @override
  String get remoteForumMarkAllRead => 'すべて既読にする';

  @override
  String get remoteForumSomeone => '誰か';

  @override
  String remoteForumNotificationMention(String who) {
    return '$who さんがあなたをメンションしました';
  }

  @override
  String remoteForumNotificationGroupMention(String who) {
    return '$who さんがあなたのグループをメンションしました';
  }

  @override
  String remoteForumNotificationReply(String who) {
    return '$who さんが返信しました';
  }

  @override
  String remoteForumNotificationQuote(String who) {
    return '$who さんが引用しました';
  }

  @override
  String remoteForumNotificationEdit(String who) {
    return '$who さんがあなたの投稿を編集しました';
  }

  @override
  String remoteForumNotificationLikes(String who, int count) {
    return '$who さんほか $count人がいいねしました';
  }

  @override
  String remoteForumNotificationLike(String who) {
    return '$who さんがいいねしました';
  }

  @override
  String remoteForumNotificationLikedPosts(String who, int count) {
    return '$who さんがあなたの投稿 $count件にいいねしました';
  }

  @override
  String remoteForumNotificationReaction(String who) {
    return '$who さんがリアクションしました';
  }

  @override
  String remoteForumNotificationMessage(String who) {
    return '$who さんからダイレクトメッセージが届きました';
  }

  @override
  String remoteForumNotificationMessageInvite(String who) {
    return '$who さんがダイレクトメッセージに招待しました';
  }

  @override
  String remoteForumNotificationTopicInvite(String who) {
    return '$who さんがトピックに招待しました';
  }

  @override
  String remoteForumNotificationNewReply(String who) {
    return '$who さんが新しい返信を投稿しました';
  }

  @override
  String remoteForumNotificationNewTopic(String who) {
    return '$who さんが新しいトピックを投稿しました';
  }

  @override
  String remoteForumNotificationLink(String who) {
    return '$who さんがあなたの投稿にリンクしました';
  }

  @override
  String remoteForumNotificationBadge(String badge) {
    return 'バッジ「$badge」を獲得しました';
  }

  @override
  String remoteForumNotificationMoved(String who) {
    return '$who さんがあなたの投稿を移動しました';
  }

  @override
  String get remoteForumBookmarkReminder => 'ブックマークリマインダー';

  @override
  String get remoteForumTopicReminder => 'トピックリマインダー';

  @override
  String get remoteForumPostApproved => '投稿が承認されました';

  @override
  String get remoteForumAdminProblems => 'フォーラムに要対応の問題があります';

  @override
  String get remoteForumNewNotification => '新しい通知';

  @override
  String get remoteForumUnread => '未読';

  @override
  String get remoteForumErrShareCode => '共有コードを開けませんでした';

  @override
  String get remoteForumPoll => '投票';

  @override
  String get remoteForumVideo => '動画';

  @override
  String get remoteForumEmbed => '埋め込みコンテンツ';

  @override
  String get remoteForumVoteOnWeb => 'Web 版で投票';

  @override
  String get remoteForumErrSearch => '検索できませんでした';

  @override
  String remoteForumNoSearchResults(String term) {
    return '「$term」の検索結果はありません';
  }

  @override
  String get remoteForumBookmarkRemoved => 'ブックマークを解除しました';

  @override
  String get remoteForumBookmarkAdded => 'ブックマークに追加しました';

  @override
  String get remoteLinkCopied => 'リンクをコピーしました';

  @override
  String get remoteForumErrTopic => 'このトピックを開けませんでした';

  @override
  String get remoteForumTopicClosed => 'トピックはクローズされました';

  @override
  String get remoteForumReplyHint => '返信を入力…';

  @override
  String get remoteForumSignInToReply => 'ログインして返信';

  @override
  String remoteForumReplyTo(String username) {
    return '@$username に返信';
  }

  @override
  String get remoteForumPostDeleted => '投稿は削除されました';

  @override
  String get remoteForumPostHidden => '投稿は非表示になりました';

  @override
  String get remoteForumUnlike => 'いいねを解除';

  @override
  String get remoteForumLike => 'いいね';

  @override
  String get remoteForumRemoveBookmark => 'ブックマーク解除';

  @override
  String get remoteForumBookmark => 'ブックマーク';

  @override
  String get remoteForumActionPinned => 'トピックを固定しました';

  @override
  String get remoteForumActionUnpinned => 'トピックの固定を解除しました';

  @override
  String get remoteForumActionClosed => 'トピックをクローズしました';

  @override
  String get remoteForumActionReopened => 'トピックを再オープンしました';

  @override
  String get remoteForumActionAutoClosed => 'トピックが自動クローズされました';

  @override
  String get remoteForumActionAutoOpened => 'トピックが自動オープンされました';

  @override
  String get remoteForumActionArchived => 'トピックをアーカイブしました';

  @override
  String get remoteForumActionUnarchived => 'アーカイブを解除しました';

  @override
  String get remoteForumActionListed => 'トピックを公開しました';

  @override
  String get remoteForumActionUnlisted => 'トピックを非公開にしました';

  @override
  String get remoteForumActionSplit => 'トピックを分割しました';

  @override
  String get remoteForumActionBanner => 'バナーに設定しました';

  @override
  String get remoteForumActionRemoveBanner => 'バナーを解除しました';

  @override
  String get remoteForumActionUpdated => 'トピックを更新しました';

  @override
  String get remoteLoading => '読み込み中';

  @override
  String get remoteForumJustNow => 'たった今';

  @override
  String remoteForumMinutesAgo(int count) {
    return '$count分前';
  }

  @override
  String remoteForumHoursAgo(int count) {
    return '$count時間前';
  }

  @override
  String remoteForumDaysAgo(int count) {
    return '$count日前';
  }

  @override
  String remoteForumReplyCount(int count) {
    return '$count件の返信';
  }

  @override
  String remoteForumNewReplyCount(int count) {
    return '新着返信 $count件';
  }

  @override
  String get remoteForumNew => '新着';

  @override
  String remoteForumErrorRetry(String error) {
    return '$error · 再試行';
  }

  @override
  String get remoteForumNoMore => 'これ以上ありません';

  @override
  String get remoteHostKeyTrustTitle => 'このホストを信頼しますか？';

  @override
  String remoteHostKeyFirstConnection(String name, String address) {
    return '「$name」（$address）への初回接続です。フィンガープリントを確認してください。';
  }

  @override
  String get remoteHostKeyTrustConnect => '信頼して接続';

  @override
  String get remoteHostKeyChangedTitle => '身元フィンガープリントが変更されました';

  @override
  String remoteRelayKeyChangedBody(String name) {
    return '「$name」の ID キーが変わりました。なりすましの可能性があります。リモートプラグインを再インストールした場合を除き、続行しないでください。';
  }

  @override
  String remoteRelayKeyFirstBody(String name) {
    return '「$name」への初回接続です。ホストのリモートプラグインの表示と一致するか確認してください。';
  }

  @override
  String get remoteHostKeyTrustAgain => '再度信頼する';

  @override
  String get remoteHostKeyReading => 'ホストのフィンガープリントを読み取り中…';

  @override
  String remoteHostSwitcherSemantics(String name, String status) {
    return '現在のホスト：$name、$status。ホストを切り替え';
  }

  @override
  String get remoteSwitchHost => 'ホストを切り替え';

  @override
  String get remoteThisPhoneDsh => 'このスマホ上の DSH';

  @override
  String get remoteRemoteLabel => 'リモート';

  @override
  String remoteRemotePlatform(String platform) {
    return 'リモート · $platform';
  }

  @override
  String get remoteConnectComputer => 'パソコンやサーバーに接続';

  @override
  String get remoteManageHosts => 'リモートホストを管理';

  @override
  String get remoteConnectionMethods => 'SSH または DSH Remote 経由';

  @override
  String get remoteRelayLoginRequired => 'サーバーアドレス、メールアドレス、パスワードを入力してください';

  @override
  String get remoteErrSignIn => 'ログインできませんでした';

  @override
  String get remoteSelfHostedServer => 'セルフホストサーバー';

  @override
  String get remoteSelfHostedSignInHelp => 'メールでログイン、またはこのサーバーに切り替え';

  @override
  String get remoteUseServer => 'このサーバーを使用';

  @override
  String get remoteServerAddress => 'サーバーアドレス';

  @override
  String get remoteEmail => 'メールアドレス';

  @override
  String get remotePassword => 'パスワード';

  @override
  String get remoteRestoreServer => 'デフォルトサーバー dsh.r2049.cn に戻す';

  @override
  String get remoteConsole => 'リモートコンソール';

  @override
  String get remoteHostsIntro => 'パソコンやサーバー上の DSH をスマホからそのまま使えます';

  @override
  String get remoteSshHosts => 'SSH ホスト';

  @override
  String get remoteSshRequirements => 'SSH が有効なら接続できます。DSH なしでも Agent を使えます';

  @override
  String get remoteAddSshHost => 'SSH ホストを追加';

  @override
  String get remoteSshDirect => 'サードパーティサーバーを経由しない';

  @override
  String get remoteWebConsole => 'Web リモートコンソール';

  @override
  String get remoteWebConsoleProvider => 'dsh.r2049.cn · サードパーティページ';

  @override
  String remoteActiveHost(String name) {
    return '「$name」を使用中';
  }

  @override
  String get remoteSwitchToPhone => 'ローカルに戻す';

  @override
  String get remoteSignInAgain => '再ログイン';

  @override
  String get remoteEnrollFailed => 'このPCのログインをアプリで使えませんでした。しばらくすると自動で再試行します';

  @override
  String get remoteSignInOnDevices => '「デバイス」ページでログインすると、同じアカウントの他のパソコンを操作できます';

  @override
  String get remoteHostSettings => 'ホスト設定';

  @override
  String get remoteReconnect => '再接続';

  @override
  String get remoteReconnectingEllipsis => '再接続中…';

  @override
  String remoteReconnectReason(String reason) {
    return '再接続中 · $reason';
  }

  @override
  String get remoteConnectedEncrypted => '接続済み · エンドツーエンド暗号化';

  @override
  String remoteConnectedVia(String path) {
    return '接続済み · $path · エンドツーエンド暗号化';
  }

  @override
  String get remotePathDirect => '直接接続';

  @override
  String get remotePathTurn => 'TURN';

  @override
  String get remotePathRelay => 'Relay 中継';

  @override
  String remoteConnectedSsh(String address) {
    return '接続済み · SSH $address';
  }

  @override
  String get remoteErrRefreshHosts => 'ホスト一覧を更新できませんでした';

  @override
  String remoteHostOfflineHint(String name) {
    return '「$name」はオフラインです。パソコンで DSH を起動してから再試行してください';
  }

  @override
  String get remoteRefreshHosts => 'ホスト一覧を更新';

  @override
  String get remoteSignOut => 'ログアウト';

  @override
  String get remoteErrHostsRetry => 'ホスト一覧を取得できませんでした · タップで再試行';

  @override
  String get remoteNoHosts => 'ホストはまだありません';

  @override
  String remoteRelaySetupHelp(String packageName) {
    return 'ホストの DSH に $packageName を入れ、同じアカウントでログイン';
  }

  @override
  String get remoteRelaySignOutTitle => 'DSH Remote からログアウトしますか？';

  @override
  String get remoteRelaySignOutBody => 'このスマホがアカウントから外れます。ホスト上のチャットは残ります。';

  @override
  String get remoteRelaySignInTitle => 'DSH Remote にログイン';

  @override
  String remoteRelaySignInHelp(String packageName) {
    return '別のネットワークから会話を続けるには、パソコンの DSH に $packageName をインストールします。';
  }

  @override
  String get remoteBrowserSignIn => 'ブラウザでログイン';

  @override
  String remoteSignInWithProvider(String provider) {
    return '$provider でログイン';
  }

  @override
  String get remoteComingSoon => '近日対応';

  @override
  String get remoteSelfHostedEmailSignIn => 'セルフホストサーバー · メールログイン';

  @override
  String get remoteBrowserSignInPending => 'ブラウザでログインを完了してください…';

  @override
  String get remoteCopySignInLink => 'ログインリンクをコピー';

  @override
  String get remoteSshAddressRequired => 'ホストアドレス（IP またはドメイン）を入力してください';

  @override
  String get remoteSshUsernameRequired => 'ログインユーザー名を入力してください';

  @override
  String get remoteSshPasswordRequired => 'SSH パスワードを入力するか、秘密鍵を使用してください';

  @override
  String get remoteSshKeyRequired => '秘密鍵（-----BEGIN から始まる全文）を貼り付けてください';

  @override
  String get remoteHostKeyResetTitle => 'ホストのフィンガープリントをリセットしますか？';

  @override
  String get remoteHostKeyResetBody => 'ホストを再インストールまたは交換した場合のみ使用してください。次回接続時に再度フィンガープリントを確認します。';

  @override
  String get remoteReset => 'リセット';

  @override
  String remoteDeleteHostTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get remoteDeleteHostBody => '設定と保存済みのパスワード・秘密鍵をスマホから削除します。ホスト上のチャットは残ります。';

  @override
  String remoteErrReadKey(String error) {
    return '読み込めませんでした：$error';
  }

  @override
  String get remoteErrPublicKeyFile => '秘密鍵ファイルではありません。.pub の付いていないファイル（例：id_ed25519）を選んでください';

  @override
  String get remotePrivateKeyImported => '秘密鍵をインポートしました。元のファイルは削除して構いません';

  @override
  String get remoteEditHost => 'ホストを編集';

  @override
  String get remoteSshHostIntro => 'パソコンやサーバー上の DSH に接続';

  @override
  String get remoteHostBasicInfo => '基本情報';

  @override
  String get remoteHostNameHint => '例：パソコン、自宅の Mac';

  @override
  String get remoteHost => 'ホスト';

  @override
  String get remoteHostAddressHint => '192.168.1.20 または example.com';

  @override
  String get remoteUsername => 'ユーザー名';

  @override
  String get remotePort => 'ポート';

  @override
  String get remoteAuthentication => '認証方法';

  @override
  String get remotePasswordStorageHelp => 'この端末に暗号化して保存';

  @override
  String get remoteKeyStorageHelp => 'この端末に暗号化して保存。Ed25519、RSA、ECDSA に対応';

  @override
  String get remotePrivateKey => '秘密鍵';

  @override
  String get remotePrivateKeySavedKeep => '秘密鍵を保存済み（空欄で維持）';

  @override
  String get remotePasswordSavedKeep => 'パスワードを保存済み（空欄で維持）';

  @override
  String get remotePassphraseSavedKeep => 'パスフレーズを保存済み（空欄で維持）';

  @override
  String get remoteAttachTokenSavedKeep => 'ログイントークンを保存済み（空欄で維持）';

  @override
  String get remoteShow => '表示';

  @override
  String get remoteImportKeyFile => 'ファイルからインポート';

  @override
  String get remotePrivateKeyPassword => '秘密鍵のパスフレーズ（任意）';

  @override
  String get remoteStartCommand => '起動コマンド';

  @override
  String get remoteStartCommandHelp => 'nvm でインストールした場合はフルパスを指定できます';

  @override
  String get remoteWorkingDirectory => '作業ディレクトリ（任意）';

  @override
  String get remoteWorkingDirectoryHelp => '新しいチャットのデフォルトフォルダ（~/ 対応）';

  @override
  String get remoteHostFingerprint => 'ホストのフィンガープリント';

  @override
  String get remoteHostKeyNotConfirmed => '未確認';

  @override
  String get remoteHostKeyFirstCheck => '初回接続時にフィンガープリントの確認を求めます';

  @override
  String get remoteDeleteHost => 'このホストを削除';

  @override
  String get remoteTesting => 'テスト中';

  @override
  String get remoteTestConnection => '接続テスト';

  @override
  String get remoteHostedUpdateRequired => 'このリンクを開くにはアプリの更新が必要です';

  @override
  String get remoteHostedCannotOpen => 'このリンクを開けません';

  @override
  String get remoteOpening => '開いています…';

  @override
  String get remoteHostedNeverExpires => '無期限';

  @override
  String get remoteHostedExpired => '期限切れ';

  @override
  String get remoteHostedExpiresToday => '本日まで有効';

  @override
  String get remoteHostedExpiresTomorrow => '明日まで有効';

  @override
  String remoteHostedExpiresOn(String date) {
    return '$date まで有効';
  }

  @override
  String get remoteHostedDeleteTitle => 'このリンクを削除しますか？';

  @override
  String remoteHostedDeleteBody(String title) {
    return '「$title」のリンクは直ちに無効になります';
  }

  @override
  String get remoteHostedLinkDeleted => 'リンクを削除しました';

  @override
  String get remoteUndo => '元に戻す';

  @override
  String get remoteHostedMyLinks => 'マイ共有リンク';

  @override
  String get remoteHostedNoLinks => '共有リンクはまだありません';

  @override
  String get remoteHostedErrDeleteNetwork => '削除できませんでした。ネットワークを確認して再試行してください';

  @override
  String get remoteHostedErrDelete => '削除できませんでした。しばらくしてからお試しください';

  @override
  String get remoteDirectoryPickerTitle => 'フォルダを選択';

  @override
  String get remoteDirectoryChoose => '選択';

  @override
  String get remoteDirectoryDefault => 'デフォルト作業ディレクトリ';

  @override
  String get remoteDirectoryHome => 'ホーム';

  @override
  String get remoteDirectoryPhoneStorage => '端末ストレージ';

  @override
  String get remoteDirectoryDownloads => 'ダウンロード';

  @override
  String get remoteDirectoryDownloadsPath => '端末ストレージ/Download';

  @override
  String get remoteDirectoryDocuments => 'ドキュメント';

  @override
  String get remoteDirectoryDocumentsPath => '端末ストレージ/Documents';

  @override
  String get remoteDirectoryLocations => '場所';

  @override
  String get remoteDirectoryRecent => '最近';

  @override
  String get remoteDirectoryPathHint => 'D:/work または /home/me';

  @override
  String get remoteDirectoryDriveHelp => 'Windows では D:/ と入力すると D ドライブから開始';

  @override
  String get remoteDirectoryEnterPath => 'パスを入力';

  @override
  String get remoteDirectoryGo => '移動';

  @override
  String get remoteDirectoryAbsolutePath => 'フルパスを入力（例：/root/workspace または C:/Users/me）';

  @override
  String get remoteDirectoryNewFolder => '新規フォルダ';

  @override
  String remoteDirectoryParentCaption(String name) {
    return '「$name」内';
  }

  @override
  String get remoteDirectoryFolderName => 'フォルダ名';

  @override
  String get remoteDirectoryRoot => 'ルート';

  @override
  String get remoteDirectoryErrCreate => 'フォルダを作成できませんでした';

  @override
  String get remoteDirectoryNoSubfolders => 'サブフォルダがありません';

  @override
  String get remoteDirectoryHideHidden => '隠しフォルダを非表示';

  @override
  String remoteDirectoryShowHidden(int count) {
    return '隠しフォルダ $count個を表示';
  }

  @override
  String get remoteDirectoryTruncated => 'フォルダが多すぎるため、先頭の一部のみ表示しています';

  @override
  String get remoteWorkspaceAdd => 'ワークスペースを追加';

  @override
  String remoteWorkspaceAdded(String name) {
    return '「$name」を追加しました';
  }

  @override
  String get remoteWorkspaceErrAdd => 'ワークスペースを追加できませんでした';

  @override
  String get remoteWorkspaceNoChats => 'チャットなし';

  @override
  String remoteWorkspaceChatCount(int count) {
    return 'チャット $count件';
  }

  @override
  String get remoteWorkspaceErrRename => '名前を変更できませんでした';

  @override
  String remoteWorkspaceRemoved(String name) {
    return '「$name」を削除しました';
  }

  @override
  String get remoteWorkspaceErrRemove => 'ワークスペースを削除できませんでした';

  @override
  String get remoteWorkspaceRename => 'ワークスペース名を変更';

  @override
  String get remoteWorkspaceName => 'ワークスペース名';

  @override
  String get remoteWorkspaceNameRequired => '名前を入力してください';

  @override
  String remoteWorkspaceRemoveTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get remoteWorkspaceRemoveBody => 'フォルダとチャットはそのまま残ります';

  @override
  String get remoteWorkspaceRemove => '削除';

  @override
  String get remoteWorkspace => 'ワークスペース';

  @override
  String get remoteWorkspaceNewChatHere => 'ここで新しいチャット';

  @override
  String get remoteWorkspaceUnpin => '固定を解除';

  @override
  String get remoteWorkspaceGroup => 'グループ';

  @override
  String get remoteWorkspaceUngrouped => '未分類';

  @override
  String get remoteWorkspaceRemoveAction => 'ワークスペースを削除';

  @override
  String get remoteWorkspaceNewGroup => '新規グループ';

  @override
  String get remoteWorkspaceGroupName => 'グループ名';

  @override
  String remoteDirectoryPhonePath(String path) {
    return '端末ストレージ/$path';
  }

  @override
  String get remoteDirectoryInvalidName => 'フォルダー名に / や \\ は使えません';

  @override
  String get remoteWorkspaceErrNameConflict => '同名のワークスペースがすでに存在します';

  @override
  String get remoteWorkspaceErrInvalidPath => 'このフォルダはワークスペースとして使用できません';

  @override
  String get remoteWorkspaceErrNotFound => 'このワークスペースはもう存在しません';

  @override
  String get remoteDirectoryErrUnreadable => 'このフォルダを開けませんでした';

  @override
  String get remoteDirectoryErrExists => '同名のフォルダがすでに存在します';

  @override
  String get remoteDirectoryErrUnavailable => 'このホストではここからフォルダを閲覧できません';

  @override
  String get remoteDirectorySystemPicker => 'システムウィンドウで選択';

  @override
  String get remoteWorkspaceErrUnsupported => 'このホストはこの操作に対応していません';

  @override
  String get remoteWorkspaceAllChats => 'すべてのチャット';

  @override
  String remoteWorkspaceSwitcherSemantics(String name) {
    return 'ワークスペース：$name。ワークスペースを切り替え';
  }

  @override
  String get remoteWorkspaceManage => 'ワークスペース管理';

  @override
  String get remoteWorkspaceErrLoad => 'ワークスペースを読み込めませんでした';

  @override
  String get remoteWorkspaceEmpty => 'ワークスペースはまだありません';

  @override
  String get remoteWorkspaceEmptyHint => 'よく使うフォルダを追加してください';

  @override
  String remoteWorkspaceCount(int count) {
    return 'ワークスペース $count個';
  }

  @override
  String remoteDirectoryConfirmFolder(String action, String name) {
    return '「$name」を$action';
  }

  @override
  String remoteHostKeyMismatchDetail(String saved, String received, String type) {
    return 'ホストを再インストールまたは交換した場合だけ、ホスト設定でフィンガープリントをリセットしてください。\n保存済み：$saved\n今回：$received（$type）';
  }

  @override
  String remoteForumCompactReplies(int count, String label) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$label件の返信');
    return '$_temp0';
  }

  @override
  String remoteForumCompactViews(int count, String label) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$label回閲覧');
    return '$_temp0';
  }

  @override
  String remoteForumYearDate(int year, String month, int day) {
    return '$year年$month月$day日';
  }

  @override
  String remoteHostedMonthDate(String month, int day) {
    return '$month月$day日';
  }

  @override
  String remoteHostedYearDate(int year, String month, int day) {
    return '$year年$month月$day日';
  }

  @override
  String remoteForumTenThousands(String value) {
    return '$value万';
  }

  @override
  String get remoteForumSemanticsSeparator => '、';

  @override
  String remoteHostKeyVerifyCommand(String command) {
    return 'ホストで $command を実行して照合';
  }

  @override
  String remoteSshInstallCommand(String command) {
    return 'DSH が未インストールですか？ホストで $command を実行してください';
  }

  @override
  String remoteRelayProvider(String project) {
    return '$project により提供';
  }

  @override
  String remoteRelayProviderServer(String project, String server) {
    return '$project により提供 · 現在のサーバー：$server';
  }

  @override
  String remoteQuotedHostName(String name) {
    return '「$name」';
  }

  @override
  String remoteErrorDetail(String message, String detail) {
    return '$message（$detail）';
  }

  @override
  String get remotePathLan => 'LAN';

  @override
  String get remotePathP2p => 'P2P';

  @override
  String get remoteNetworkDetails => 'ネットワーク詳細';

  @override
  String get remoteTransportTitle => 'DSH Remote の接続方式';

  @override
  String get remoteTransportAuto => '自動';

  @override
  String get remoteTransportTurn => 'TURN 優先';

  @override
  String get remoteTransportRelay => 'Relay のみ';

  @override
  String get remoteTransportAutoHint => '直接接続、TURN、Relay の順に試行。次回の接続から有効';

  @override
  String get remoteTransportTurnHint => '直接接続を省略し TURN → Relay。次回の接続から有効';

  @override
  String get remoteTransportRelayHint => 'Relay のみ使用。次回の接続から有効';

  @override
  String get remoteNetworkAutomatic => 'LAN → P2P → TURN → Relay の順に試行し、常にエンドツーエンドで暗号化';

  @override
  String get remoteNetworkCurrentPath => '現在の経路';

  @override
  String get remoteNetworkConnectDuration => '接続所要時間';

  @override
  String get remoteNetworkRoundTripTime => '往復遅延（RTT）';

  @override
  String get remoteNetworkUnmeasured => '未計測';

  @override
  String get remoteNetworkUnknownPath => '未確認';

  @override
  String remoteNetworkMilliseconds(int value) {
    return '$value ms';
  }

  @override
  String get remoteNetworkMeasure => '遅延を測定';

  @override
  String get remoteNetworkMeasuring => '計測中…';

  @override
  String get remoteNetworkMeasureFailed => '測定できませんでした。後でもう一度お試しください';

  @override
  String get remoteNetworkDisconnected => '接続が切れています。再接続後に計測できます';

  @override
  String get remoteNetworkFallback => 'フォールバック理由';

  @override
  String get remoteNetworkFallbackUnknown => '直接接続に失敗したため、利用可能な経路へ自動切り替えしました';

  @override
  String get remoteNetworkFallbackWebrtcUnavailable => 'この端末では WebRTC を利用できないため、Relay 中継を使用しています';

  @override
  String get remoteNetworkFallbackDirectFailed => 'LAN / P2P 直接接続に失敗したため、代替経路を試行しました';

  @override
  String get remoteNetworkFallbackDirectTimeout => 'LAN / P2P 直接接続がタイムアウトしたため、代替経路を試行しました';

  @override
  String get remoteNetworkFallbackDirectRecentlyFailed => '直近の直接接続が失敗したため、今回は中継経路を使用しています';

  @override
  String get remoteNetworkFallbackTurnUnavailable => 'TURN サービスを利用できないため、Relay 中継を使用しています';

  @override
  String get remoteNetworkFallbackTurnFailed => 'TURN へ接続できなかったため、Relay 中継を使用しています';

  @override
  String get remoteNetworkFallbackTurnTimeout => 'TURN 接続がタイムアウトしたため、Relay 中継を使用しています';

  @override
  String get remoteNetworkFallbackPathUnverified => 'WebRTC 経路タイプがまだ確認できていません';

  @override
  String get remoteNetworkObservedAt => '最終確認';

  @override
  String get remoteHostedLoadFailed => '保存済みの共有リンクを読み込めませんでした。再試行してください';

  @override
  String get remoteHostedSaveFailed => '共有リンクの変更を保存できませんでした。再試行してください';

  @override
  String get remoteHostedDeleteSaveFailed => '削除を保存できなかったため、リンクはまだ有効です。再試行してください';

  @override
  String get remoteHostedUndoUnsaved => '削除を取り消しましたが保存できず、再起動後に削除が続く可能性があります。「マイ共有リンク」で再試行してください';

  @override
  String get remoteHostedUndoFailed => '元に戻せませんでした。すでに削除中の可能性があります。「マイ共有リンク」を確認してください';

  @override
  String get remoteHostedCreatedUnsaved => 'リンクは作成しましたが、この端末に保存できませんでした。コピーしてから「マイ共有リンク」で再試行してください';

  @override
  String get remoteHostedStopFailed => '共有を停止できなかったため、リンクはまだ有効です。再試行してください';

  @override
  String get remoteNetworkLocalIpVersion => 'スマホ側 ICE IP バージョン';

  @override
  String get remoteNetworkRemoteIpVersion => 'ホスト側 ICE IP バージョン';

  @override
  String get remoteNetworkIceProtocol => 'ICE プロトコル';

  @override
  String get remoteCompactHistory => 'コンパクト履歴';

  @override
  String get remoteErrHistoryModeChanged => 'ホストがコンパクト履歴に対応しなくなりました。ホストを切り替えるかアプリを再起動してください';

  @override
  String get remoteCompactHistoryHint => '古いメッセージのツール詳細を省略。ホスト切り替えかアプリ再起動後に有効';

  @override
  String get searchKwRemoteCompactHistory => 'コンパクト 軽量 スリム 履歴 ツール 通信量 リモート compact slim lite';

  @override
  String get devicesTitle => 'ログイン中の端末';

  @override
  String get devicesHint => '心当たりのない端末はログアウトできます';

  @override
  String get devicesEntryHint => 'このホストに接続している端末を確認';

  @override
  String get devicesLoadFailed => '端末一覧を読み込めませんでした';

  @override
  String get devicesUnavailable => 'このホストは端末一覧を提供していません';

  @override
  String get devicesThisDevice => 'この端末';

  @override
  String get devicesSignOutBlocked => 'この接続ではリモートログアウトできません。別のログイン済み端末で操作してください';

  @override
  String get devicesReadOnly => 'ホストがこの端末を認識できないため、閲覧のみ可能です';

  @override
  String get devicesCurrentHint => 'この端末は「リモートホスト」のアカウントカードか、別の端末からログアウトしてください';

  @override
  String get devicesOnline => 'オンライン';

  @override
  String devicesLastSignIn(String when) {
    return '$when にログイン';
  }

  @override
  String get devicesInsecure => '暗号化なし';

  @override
  String get devicesKindPhone => 'スマホ';

  @override
  String get devicesKindDesktop => 'デスクトップ版';

  @override
  String get devicesKindBrowser => 'ブラウザ';

  @override
  String get devicesKindOther => 'その他の端末';

  @override
  String get devicesSignOut => 'ログアウト';

  @override
  String devicesSignOutTitle(String name) {
    return '「$name」をログアウトさせますか？';
  }

  @override
  String get devicesSignOutBody => 'このホストへ再接続するにはもう一度ログインが必要になります。';

  @override
  String devicesSignedOut(String name) {
    return '「$name」をログアウトさせました';
  }

  @override
  String devicesSignOutUnconfirmed(String name) {
    return '「$name」の完全なログアウトを確認できません。後でもう一度確認してください';
  }

  @override
  String get devicesSignOutNotFound => 'この端末が見つかりません。すでにログアウト済みの可能性があります';

  @override
  String get devicesSignOutInProgress => 'ログアウト処理中です。少し経ってからご確認ください';

  @override
  String get devicesSignOutUnsupported => 'この端末のログイン方式はリモートログアウトに対応していません';

  @override
  String get devicesSignOutFailed => 'ログアウトできませんでした。再試行してください';

  @override
  String get dsImportTitle => 'DeepSeek からチャットをインポート';

  @override
  String dsImportHint(int max) {
    return '過去のチャットをこのワークスペースに取り込みます。一度に最大 $max 件';
  }

  @override
  String get dsImportUnavailable => 'このホストは DeepSeek チャットのインポートに対応していません';

  @override
  String get dsImportFromAccount => 'ホストでログイン中の DeepSeek アカウントからインポート';

  @override
  String get dsImportFromAccountHint => 'DeepSeek がエクスポートを準備します。数分かかることがあります';

  @override
  String get dsImportFromArchive => 'エクスポート ZIP を選択';

  @override
  String get dsImportFromArchiveHint => 'DeepSeek の設定「すべてのチャットをエクスポート」で得たファイル';

  @override
  String get dsImportStarting => '開始中…';

  @override
  String get dsImportExporting => 'DeepSeek でエクスポートを準備中…';

  @override
  String dsImportDownloading(String received, String total) {
    return 'エクスポートをダウンロード中 $received / $total MB';
  }

  @override
  String dsImportProgress(int done, int total) {
    return 'インポート中 $done / $total';
  }

  @override
  String get dsImportKeepsWritten => '途中でキャンセルまたは切断されても、インポート済みのチャットは残ります';

  @override
  String dsImportDone(int count) {
    return '$count件のチャットをインポートしました';
  }

  @override
  String dsImportSkipped(int count) {
    return '$count件はインポートできませんでした';
  }

  @override
  String dsImportOmitted(int count) {
    return '1回の上限を超えたため、残り $count件は未インポートです';
  }

  @override
  String get dsImportOpen => '最初の1件を開く';

  @override
  String get dsImportCancelled => 'キャンセルしました。インポート済みのチャットは保持されます';

  @override
  String get dsImportInterrupted => '接続が切れました。インポート済みのチャットは残っているため、再度インポートできます';

  @override
  String get dsImportFailed => 'インポートに失敗しました。再試行してください';

  @override
  String get dsImportBusy => 'ホスト上で別のインポートが進行中です。しばらくしてからお試しください';

  @override
  String get dsImportSignedOut => 'ホストで DeepSeek アカウントにログインしていないか、チャットがありません';

  @override
  String get dsImportExportTimeout => 'DeepSeek のエクスポートがタイムアウトしました。しばらくしてからお試しください';

  @override
  String get dsImportExportFailed => 'DeepSeek からエクスポートを取得できませんでした。しばらくしてからお試しください';

  @override
  String get dsImportTooLarge => 'ファイルがホストの許容上限を超えています';

  @override
  String get dsImportNotExport => 'DeepSeek のエクスポート ZIP ではないか、ファイルが破損しています';

  @override
  String get dsImportEmpty => 'エクスポート内にチャットがありません';

  @override
  String get dsImportNoWorkspace => 'このワークスペースはもう存在しません';

  @override
  String get dsImportPhaseExport => 'エクスポート';

  @override
  String get dsImportPhaseDownload => 'ダウンロード';

  @override
  String get dsImportPhaseWrite => '書き込み';

  @override
  String get dsImportWriting => 'セッションを書き込み中';

  @override
  String get devicesSignOutShort => 'ログアウト';

  @override
  String get execHostTitle => '実行先';

  @override
  String get execHostLocal => 'このホスト';

  @override
  String get execHostLocalHint => 'コマンド実行やファイル読み書きは DSH が動作するマシン上で行われます';

  @override
  String get execHostHint => 'コマンド実行とファイル操作を行うマシンを選びます';

  @override
  String get execHostPickFolder => 'フォルダを選択';

  @override
  String get execHostFailed => '変更できませんでした。再試行してください';

  @override
  String get execHostListFailed => 'このパソコンのフォルダを読み込めませんでした';

  @override
  String get execHostNoFolders => 'サブフォルダがありません';

  @override
  String get execHostTruncated => 'フォルダが多すぎるため一部のみ表示しています';

  @override
  String execHostRunHere(String folder) {
    return '「$folder」で実行';
  }

  @override
  String get execHostRunHereEmpty => 'ここで実行';

  @override
  String get execHostLocalPhone => 'このスマホ';

  @override
  String get execHostLocalPhoneHint => 'コマンド実行やファイル読み書きはこのスマホ上で行われます';

  @override
  String get execHostEmptyTitle => '実行に使えるパソコンがまだありません';

  @override
  String get execHostEmptyRemote => 'DSH を実行しているパソコンの ~/.ssh/config に Host を追加すると表示されます';

  @override
  String get execHostEmptyLocal => '追加するとコマンドはそのパソコンで実行され、チャットはスマホに残ります';

  @override
  String get execHostAdd => 'パソコンを追加';

  @override
  String execHostConnecting(String host) {
    return '$host に接続中…';
  }

  @override
  String get execHostPreparing => '初回は環境を準備します。30 秒ほどかかります';

  @override
  String get execHostHome => 'ホーム';

  @override
  String get execHostEnterPath => 'パスを入力';

  @override
  String get execHostPathHint => 'フルパス';

  @override
  String execHostHiddenCount(int count) {
    return 'ほか隠しフォルダ $count個';
  }

  @override
  String get execHostShowHidden => '表示';

  @override
  String get execHostErrNoFolder => 'このパソコンにこのフォルダはありません';

  @override
  String get execHostErrUnknownHost => 'このパソコンは選択一覧から外れています';

  @override
  String get execHostErrRefused => 'このセッションは現在実行先を変更できません';

  @override
  String get execHostErrHostKey => 'このパソコンのホストフィンガープリントが記録と一致しないため接続しませんでした';

  @override
  String get execHostErrAuth => 'ログインが拒否されました。ユーザー名と鍵を確認してください';

  @override
  String get execHostErrNoHost => 'このパソコンが見つかりません。アドレスを確認してください';

  @override
  String get execHostErrConnRefused => 'このパソコンに接続を拒否されました。SSH サービスが起動しているか確認してください';

  @override
  String get execHostErrNetwork => 'このパソコンに接続できません。ネットワークを確認してください';

  @override
  String get execHostErrPrepare => 'このパソコンに実行環境を準備できませんでした';

  @override
  String get execHostErrUnavailable => 'このパソコンに接続できません';

  @override
  String get remoteSshConnectionMode => '接続モード';

  @override
  String get remoteSshModeAgentHostHelp => 'DSH は不要。ホストに Node 22 以降があれば使えます';

  @override
  String get remoteSshAgentHostFooter => '初回接続時に軽量な Agent サービスをホストへインストールします';

  @override
  String get remoteSshJoinHive => 'ハイブに自動参加';

  @override
  String get remoteSshJoinHiveHelp => 'Hive から直接この Agent を使えます';

  @override
  String get remoteHostAlias => 'ホストの別名を設定';

  @override
  String get remoteHostAliasHint => 'この端末でのみ表示されます。空欄にすると元の名前に戻ります。';

  @override
  String get remoteRemoveHost => 'ホストを削除';

  @override
  String remoteRemoveHostTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get remoteRemoveHostBody => '再接続にはペアリングかログインが必要です。アカウントのほかの端末には影響しません。';

  @override
  String remoteHostRemoved(String name) {
    return '「$name」を削除しました';
  }

  @override
  String get remoteErrRemoveHostUnsupported => 'このサーバーはホストの直接削除にまだ対応していません。Web コンソールで管理してください。';

  @override
  String get remoteOpenConsoleShort => 'Web コンソール';

  @override
  String get remotePasteSsh => 'SSH アドレスを貼り付け';

  @override
  String get remoteSshPasteFormat => 'パスワードを含めずに user@host:2222 または ssh -p 2222 user@host を貼り付けてください。';

  @override
  String get remoteTransportSkipTurn => 'TURN なし';

  @override
  String get remoteTransportSkipTurnHint => '直接接続を試し、失敗したら Relay。次回の接続から有効';

  @override
  String get remoteCellularRelay => 'モバイル通信では Relay のみ使用';

  @override
  String get remoteCellularRelayHint => 'モバイル通信では直接接続と TURN を省略。次回の接続から有効';

  @override
  String get remoteSshNoCredentials => 'なし';

  @override
  String get remoteSshNoCredentialsHelp => 'ユーザー名だけでログインできるサーバー向け。保存すると、保存済みのパスワードと秘密鍵は削除されます';

  @override
  String get remoteSshCredentialsRequired => 'このサーバーには SSH 認証が必要です。パスワードか秘密鍵を選んでください。';

  @override
  String get remoteDshHost => 'リモート DSH アドレス';

  @override
  String get remoteDshHostHint => 'ログイントークンは平文の HTTP でこのアドレスに送られます。信頼できるネットワークでのみ使用してください';

  @override
  String get remoteDirectServers => 'サーバーに直接接続';

  @override
  String get remoteDirectAdd => '直結サーバーを追加';

  @override
  String get remoteDirectIntro => 'DSH Web のアドレスとログイントークンで接続';

  @override
  String get remoteDirectAddress => '認証情報やパラメータを含まない HTTPS アドレスを入力してください。この端末への接続は HTTP も可';

  @override
  String get remoteDirectTokenHint => 'ログイントークンはこのサーバーに送られます。信頼できるか確認してください';

  @override
  String get remoteDirectExpired => 'ログインの有効期限が切れました。「ホストを編集」でトークンを入力し直してください';

  @override
  String get remoteDirectRemove => 'この端末の設定とログイン情報を削除します。サーバーのデータは残ります。';

  @override
  String get remoteDirectNative => '直結サーバーはネイティブモードで利用できます。';

  @override
  String get remoteDirectSave => 'ログインして接続';

  @override
  String get remotePasteDshLink => '起動リンクを貼り付け';

  @override
  String get remotePasteDshSshError => 'DSH Web の HTTP 起動リンクが必要です。HTTPS の場合は「サーバーに直接接続」を使ってください';

  @override
  String get remoteWorkspacePathTree => 'フォルダ別に表示';

  @override
  String get remoteWorkspaceManualGroups => 'グループ別に表示';

  @override
  String get remoteRetainSsh => 'SSH 接続を維持';

  @override
  String get remoteRetainSshHint => 'ホストを切り替えても切断せず、バックグラウンド 5 分で解放';

  @override
  String get remoteSshReleased => '切断済み';

  @override
  String get remoteNetworkLastError => '前回のエラー';

  @override
  String get remoteNetworkNextRetry => '次の再試行';

  @override
  String remoteStopManagedTitle(String name) {
    return '「$name」の DSH を停止しますか？';
  }

  @override
  String get remoteStopManaged => '管理対象の DSH を停止';

  @override
  String get remoteStopManagedWarning => '進行中のチャットと転送は中断され、ほかの端末も切断されます。';

  @override
  String get remoteManagedStopped => '管理対象の DSH を停止しました';

  @override
  String get remoteManagedStopFailed => 'DSH の停止を確認できません。ホスト側で確認してください';

  @override
  String get remoteTmuxStartHelp => 'tmux を使う場合は、先にホストで DSH を起動し、「既存 DSH」で起動リンクを貼り付けます';

  @override
  String get remoteManagedRestartConfirm => '進行中のチャットと転送は中断されます。ほかの端末にも影響します。';

  @override
  String get remoteManagedRestarting => 'DSH を再起動中…';

  @override
  String get remoteManagedRestarted => 'DSH を再起動しました';

  @override
  String get remoteManagedRestartFailed => 'DSH を再起動できません。「リモートホスト」で接続を確認して再試行してください';

  @override
  String get remoteManagedRestartChanged => 'ホストまたは接続が変わったため、再起動を中止しました';

  @override
  String remoteWindowsJobHint(String command, String mode) {
    return 'Windows でコマンドツールを起動できません。マネージド DSH を停止し、Windows のターミナルで次を実行してください\n$command\nターミナルは開いたまま、ホスト設定で「$mode」を選び、起動リンクを貼り付けます。';
  }

  @override
  String get remoteNetworkDirectDetails => '直接接続の詳細';

  @override
  String get remoteNetworkDirectExplain => '接続要求を送った時点から計測';

  @override
  String get remoteNetworkAccepted => '要求の受理';

  @override
  String get remoteNetworkOffer => 'Offer 送信';

  @override
  String get remoteNetworkAnswer => 'Answer 受信';

  @override
  String get remoteNetworkLocalCandidate => '自端末の host 候補を送信';

  @override
  String get remoteNetworkRemoteCandidate => '相手の host 候補を受信';

  @override
  String get remoteNetworkNotObserved => '未確認';

  @override
  String get remoteNetworkIceLookup => 'ICE サーバー取得時間';

  @override
  String get remoteNetworkDirectBudget => '直接接続のタイムアウト';

  @override
  String get remoteWorkspaceTree => 'プロジェクトツリー';

  @override
  String get remoteWorkspaceNewSubgroup => 'サブグループを作成';

  @override
  String get remoteSshSingleHostBlock => 'Host ブロックを 1 つだけ貼り付けてください。ワイルドカード、ProxyJump、ProxyCommand は非対応です';

  @override
  String get remoteSshChooseKeyHere => 'SSH アドレスを入力しました。この端末で秘密鍵を選んでください';

  @override
  String get remoteNetworkWifiRetry => 'ホストと同じ Wi-Fi に戻ったら、再接続で直接接続を試せます';

  @override
  String get remoteSshCredentialsReadFailed => 'このホストのログイン情報を読み取れませんでした。';

  @override
  String get remoteSshReenterTitle => '認証情報を入力し直しますか？';

  @override
  String get remoteSshReenter => '認証情報を再入力';

  @override
  String get remoteSshReenterHint => '読み取れた認証情報は残ります。それ以外を入力してください。保存時に空欄のものは削除されます。';

  @override
  String get remotePairTitle => 'パソコンをペアリング';

  @override
  String get remotePairSubtitle => 'Remote アカウントは不要。パスワードも送信しません';

  @override
  String get remotePairNeedsDeepSeek => '先に DeepSeek アカウントにログインしてください';

  @override
  String get remotePairNeedsDeepSeekBody => 'ペアリングではアカウント ID でこのスマホを識別します。パスワードは送信しません。';

  @override
  String get remotePairScanHint => 'パソコンの Remote プラグインに表示されたペアリング QR コードに向けてください';

  @override
  String get remotePairPasteLink => 'ペアリングリンクを貼り付け';

  @override
  String get remotePairPasteEmpty => 'クリップボードにペアリングリンクがありません';

  @override
  String get remotePairScannerFailed => 'QR スキャナーを利用できません。代わりにペアリングリンクを貼り付けて続行できます';

  @override
  String get remotePairFromImage => '写真から読み取る';

  @override
  String get remotePairImageNoCode => 'この画像から QR コードが見つかりませんでした';

  @override
  String get remotePairCameraDenied => 'カメラの権限がありません。設定で許可するか、写真から読み取ってください';

  @override
  String get remotePairCameraFailed => 'カメラを開けません。写真から読み取るか、ペアリングリンクを貼り付けてください';

  @override
  String get remotePairSystemScan => 'スキャン';

  @override
  String get remotePairSystemScanHint => 'システムのスキャナーを使用（写真からのスクリーンショット選択にも対応）';

  @override
  String get remotePairReading => 'ペアリング情報を読み込み中…';

  @override
  String get remotePairConfirmTitle => 'このパソコンに接続しますか？';

  @override
  String get remotePairComputer => 'パソコン';

  @override
  String get remotePairServer => 'サーバー';

  @override
  String get remotePairFingerprint => 'パソコンのフィンガープリント';

  @override
  String get remotePairFingerprintHint => 'パソコンの Remote プラグインの表示と一致する場合のみ続行してください';

  @override
  String get remotePairConfirm => 'このパソコンとペアリング開始';

  @override
  String get remotePairNotThis => '違うパソコン・再スキャン';

  @override
  String get remotePairClaiming => '確認コードを生成中…';

  @override
  String get remotePairCodeTitle => 'パソコンでこの 8桁の確認コードを入力してください';

  @override
  String remotePairCodeSemantics(String digits) {
    return '確認コード $digits';
  }

  @override
  String get remotePairCodeHint => 'パソコンの Remote プラグインに入力し、確認を押してください';

  @override
  String get remotePairOneAttempt => '入力は 1 回だけです。間違えた場合はスキャンし直してください';

  @override
  String remotePairWaiting(String countdown) {
    return 'パソコンの確認待ち · 残り $countdown';
  }

  @override
  String get remotePairApproved => 'パソコン側で確認されました。紐付けを完了しています…';

  @override
  String get remotePairCodeExpired => '確認コードの有効期限が切れました。パソコンで QR コードを再生成してください';

  @override
  String remotePairConnecting(String name) {
    return 'ペアリング完了、$name に接続中…';
  }

  @override
  String get remotePairFailedTitle => 'ペアリングできませんでした';

  @override
  String remotePairOtherServerBody(String server) {
    return 'この QR コードは $server のものです。切り替えても両方のログインは残ります。';
  }

  @override
  String get remotePairSwitchServer => 'サーバーを切り替えて続行';

  @override
  String get remotePairScanAgain => 'もう一度スキャン';

  @override
  String get remotePairErrInvalidCode => 'DSH Go のペアリング用 QR コードではありません';

  @override
  String get remotePairErrOtherServer => '別の Remote サーバーの QR コードです';

  @override
  String get remotePairErrUnsupported => 'この Remote サーバーは QR スキャンペアリングにまだ対応していません';

  @override
  String get remotePairErrExpired => 'QR コードの有効期限切れまたは使用済みです。パソコンで新しく生成してください';

  @override
  String get remotePairErrCodeRejected => 'コードが違うため、ペアリングは無効になりました。パソコンで QR コードを作り直してください';

  @override
  String get remotePairErrCancelled => 'ペアリングをキャンセルしました';

  @override
  String get remotePairErrAccountConflict => 'このパソコンは別の Remote アカウントを使っています。切り替えるには、先に今のアカウントからログアウトしてください。';

  @override
  String get remotePairErrIdentity => '端末検証が一致しなかったためペアリングを中止しました。パソコンで QR コードを再生成してください';

  @override
  String get remotePairErrHostLimit => 'このアカウントに紐付けできるパソコンの上限に達しています';

  @override
  String get remotePairErrNetwork => 'Remote サーバーに接続できません。ネットワークを確認してから再試行してください';

  @override
  String get remotePairErrFailed => 'ペアリングが完了しませんでした。もう一度スキャンしてください';

  @override
  String remotePairSwitchFailedTitle(String name) {
    return '$name とペアリングしました';
  }

  @override
  String get remotePairSwitchFailedBody => 'まだ切り替えできていません。再試行するか、「リモートホスト」から手動で選択してください';

  @override
  String get remotePairDone => '完了';

  @override
  String get remotePairErrPinSave => 'ペアリングしましたが、フィンガープリントを保存できませんでした。もう一度スキャンしてください';

  @override
  String get stateWorkspaceFilesHint => '現在のワークスペースにアップロードされたファイル：';

  @override
  String get stateRemoteUploadNameInvalid => 'ホストがこのファイル名に対応していません。短くするか、記号を外してください';

  @override
  String get stateRemoteUploadWorkspaceUnavailable => 'このチャットには書き込み可能な作業フォルダがありません';

  @override
  String get stateRemoteUploadWorkspaceChanged => '作業フォルダが変更されました。確認してからもう一度アップロードしてください';

  @override
  String get stateRemoteUploadLimit => 'ホストによりアップロードが拒否されました。ファイルサイズを確認するか、しばらくしてからお試しください';

  @override
  String get stateRemoteUploadUnsupported => 'ホストがアップロードに未対応です。ホストの Remote プラグインを更新してください';

  @override
  String get stateRemoteUploadTooLarge => 'ファイルがリモートアップロードプロトコルのサイズ上限を超えています';

  @override
  String get remoteWebTitle => 'DSH Web';

  @override
  String get remoteWebOpening => 'DSH Web を開いています…';

  @override
  String get remoteWebFailed => 'DSH Web を開けませんでした';

  @override
  String get remoteWebRefresh => 'ホームを更新';

  @override
  String get remoteWebBusy => 'アクセスが集中しています。しばらくしてからお試しください';

  @override
  String get remoteWebPairingRequired => '接続認可の期限が切れました。ホストへ再接続または再ペアリングしてください。';

  @override
  String get remoteWebHostNotReady => 'ホストの Web 版が準備できていません。DSH Web を起動し、Remote プラグインを 0.6.6 以降に更新してください';

  @override
  String get remoteWebReconnect => '接続が切れています。ホストに再接続してから開き直してください。';

  @override
  String get remoteWebUnsafeUrl => 'Web アドレスを検証できなかったため表示を中止しました。ホスト設定を確認してください。';

  @override
  String get remoteWebExchangeRejected => 'アクセス検証に失敗しました。もう一度お試しください。';

  @override
  String get remoteWebSessionExpired => 'Web 接続の期限が切れました。もう一度お試しください。';

  @override
  String get remoteWebPlatformUnavailable => '現在のプラットフォームはこの Web 入口にまだ対応していません。ネイティブのリモート画面をご利用ください。';

  @override
  String get remoteWebTryAgain => '一時的にページを開けません。ホスト接続を確認してから再試行してください。';

  @override
  String get remoteWebUnavailable => '一時的に開けません。しばらくしてからお試しください';

  @override
  String get riskDontShowAgain => '今後表示しない';

  @override
  String get riskAskAi => '迷ったらAIに聞く';

  @override
  String get riskConfirmAlwaysAction => '常に確認をスキップ';

  @override
  String get riskFullAccessAction => 'フルアクセスを有効化';

  @override
  String get riskAutoReviewAction => '自動レビューを有効化';

  @override
  String get riskAllowForChatTitle => 'このチャットではすべて許可しますか？';

  @override
  String get riskAllowForChatBody => 'このチャットでの以降のコマンド実行と変更を確認なしで許可します。入力欄の上からいつでもオフにできます。';

  @override
  String get riskAllowForChatAction => 'すべて許可';

  @override
  String riskAllowForRoomTitle(String name) {
    return 'このルームで$nameを許可しますか？';
  }

  @override
  String riskAllowForRoomBody(String name) {
    return 'このルームでの$nameの以降の操作を確認なしで許可します。メンバー権限からいつでも戻せます。';
  }

  @override
  String riskAllowForRoomAction(String name) {
    return '$nameを許可';
  }

  @override
  String get riskPetOverlayTitle => '他のアプリの上に重ねて表示しますか？';

  @override
  String get riskPetOverlayBody => 'システム設定でDSH Goに「他のアプリの上に重ねて表示」を許可してください。';

  @override
  String get riskPetOverlayAction => '設定を開く';

  @override
  String get askAiTooltip => 'AIに聞く';

  @override
  String get askAiHelpTitle => 'ヘルプ';

  @override
  String askAiAboutApp(String question) {
    return 'DSH Goアプリについて：$question';
  }

  @override
  String askAiWithGuide(String question) {
    return 'DSH Goアプリについて：$question\n添付の使い方ガイドに沿って回答してください。';
  }

  @override
  String get askAiNoGuide => 'このホストにはDSH Goの使い方ガイドがないため、回答が正確でない場合があります';

  @override
  String get askAiQuestionOverview => 'DSH Goで何ができますか？どこから始めればいいですか？';

  @override
  String get askAiQuestionPhoneControl => 'スマホ操作はどのような仕組みですか？どんなリスクがありますか？';

  @override
  String get askAiQuestionPhoneAlways => 'スマホ操作で「常に確認をスキップ」を選ぶとどうなりますか？「毎回確認する」と比べてどんなリスクがありますか？';

  @override
  String get askAiQuestionAppRules => 'スマホ操作のアプリ一覧は何のためですか？銀行や決済系アプリを許可するとどんなリスクがありますか？';

  @override
  String get askAiQuestionFullAccess => '「フルアクセス」をオンにするとどうなりますか？どんなリスクがありますか？';

  @override
  String get askAiQuestionPhoneFiles => '「スマホのファイルにアクセス」をオンにすると、AIはどのファイルを読み書きできますか？どうやってオフにしますか？';

  @override
  String get askAiQuestionAllowForChat => '「このチャットではすべて許可」ではどの操作が許可されますか？どうやってオフにしますか？';

  @override
  String get askAiQuestionPlugins => 'プラグインで何ができますか？サードパーティ製プラグインを入れる際の注意点は？';

  @override
  String get askAiQuestionRemote => '自分のPCやサーバーにはどうやって接続しますか？スマホ単体で使う場合とどう違いますか？';

  @override
  String get rootTerminalTitle => 'Root ターミナル';

  @override
  String get rootTerminalRevokedTitle => 'Root 権限が取り消されました';

  @override
  String get rootTerminalRevokedBody => 'すべての Root プロセスが終了しました。Root プラグインを有効にすると再度開けます。';

  @override
  String get rootTerminalDenied => 'Root マネージャーが許可しませんでした';

  @override
  String get rootSettingsTitle => 'Root 権限';

  @override
  String get rootSettingsProviders => '解除元';

  @override
  String get rootSettingsAuthorized => 'Root 許可';

  @override
  String get rootSettingsAuthorizedYes => '許可済み';

  @override
  String get rootSettingsAuthorizedNo => '未許可';

  @override
  String get rootSettingsAuthorizedDone => 'Root 権限を取得しました';

  @override
  String get rootSettingsActivePty => '実行中の Root ターミナル';

  @override
  String get rootSettingsPolicy => 'プラグインからの要求の確認方法';

  @override
  String get rootPolicyAskEveryTime => '毎回確認する';

  @override
  String get rootPolicyAskForWrites => '書き込みとコマンドだけ確認する';

  @override
  String get rootPolicyTimedSession => '15 分間は確認しない';

  @override
  String rootPolicyTimedSessionUntil(String time) {
    return '$time まで確認しません（画面ロックで終了）';
  }

  @override
  String get rootSettingsBridge => 'プラグインの Root 要求を許可';

  @override
  String get rootSettingsBridgeHint => 'オフにすると、プラグインは Root を要求できません';

  @override
  String get rootSettingsOpenTerminal => 'Root ターミナルを開く';

  @override
  String get rootSettingsRevokeAll => 'すべての Root プロセスを終了';

  @override
  String get rootSettingsRevoked => 'すべての Root プロセスを終了しました';

  @override
  String rootSettingsFailed(String code) {
    return '完了しませんでした（$code）';
  }

  @override
  String get rootAuthorizeRiskTitle => 'DSH Go に Root 権限を渡しますか？';

  @override
  String get rootAuthorizeRiskBody => '有効な Root プラグインがシステムファイルの変更や任意のコマンドの実行をできるようになります。確認は設定した方法で行います。';

  @override
  String get rootAuthorizeRiskAction => 'Root を許可';

  @override
  String get rootPolicyRiskTitle => 'Root 要求の確認をゆるめますか？';

  @override
  String get rootPolicyRiskBody => '一部の Root 操作で確認がなくなります。システムの破損やデータ漏えいにつながることがあります。';

  @override
  String get rootPolicyRiskAction => '確認をゆるめる';

  @override
  String get rootTerminalRiskTitle => 'Root ターミナルを開きますか？';

  @override
  String get rootTerminalRiskBody => 'コマンドはシステムに直接作用します。誤ると端末が起動しなくなることがあります。';

  @override
  String get rootTerminalRiskAction => 'Root ターミナルを開く';

  @override
  String get androidShellRootRiskTitle => 'AI Shell に Root でコマンドを実行させますか？';

  @override
  String get androidShellRootRiskBody =>
      'AI のコマンドは UID 0 で実行され、すべてのシステムファイルを変更できます。内容をよく確認してください。「このターンで許可」を選ぶと、Root 経由の後続のコマンドはこのターン中、確認を省略します。';

  @override
  String get androidShellRootRiskAction => 'Root を使う';

  @override
  String get selfUpdateRootRiskTitle => 'Root で更新をサイレントインストールしますか？';

  @override
  String get selfUpdateRootRiskBody => 'システムの確認を出さずに、更新を直接インストールします。';

  @override
  String get selfUpdateRootRiskAction => 'Root でインストール';

  @override
  String get androidShellRootBackend => 'Root';

  @override
  String get androidShellErrorRootPluginRequired => 'Root プラグインが無効です。有効にするか、Shizuku / ADB を使ってください。';

  @override
  String get androidShellErrorRootCancelled => 'Root の許可がキャンセルされました';

  @override
  String get androidShellErrorRootStartFailed => 'Root チャネルを開始できませんでした。Root マネージャーの許可を確認してください';

  @override
  String get androidShellRootHint => 'コマンドは Root で実行されます。Root プラグインが必要です。';

  @override
  String get androidShellConnectRoot => 'Root チャネルに接続';

  @override
  String get androidShellRootAvailable => 'Root プラグイン有効';

  @override
  String get selfUpdateRoot => 'Root';

  @override
  String get selfUpdateRootHint => 'Root で直接インストール。確認は出ません';

  @override
  String get phoneRuntimeUpgradeBase =>
      '現在の Linux 環境が新しいエンジンに対応していない可能性があり、更新を中断しました。バックアップ後、メンテナーに連絡してください。リセットやアンインストールはしないでください。';

  @override
  String get phoneRuntimeUpgradeManifest => '更新の検証に失敗し、中断しました。現在の環境は無事です。公式パッケージを再ダウンロードしてください。リセットはしないでください。';

  @override
  String get phoneRuntimeArchiveExtract => '実行環境の展開に失敗しました。公式ページから再ダウンロードし、上書きインストールしてください。削除やリセットは不要です。';

  @override
  String get phoneRuntimeUpgradeInterrupted =>
      'アップグレードが中断されました。データは無事です。再インストールをお試しください。解決しない場合は診断を書き出してメンテナーに連絡してください。リセットはしないでください。';

  @override
  String get phoneRuntimeUpgradeSymlink => 'システムフォルダがシンボリックリンクに置き換えられているため、更新を中断しました。環境は無事です。バックアップ後、メンテナーに連絡してください。';

  @override
  String get phoneRuntimeUpgradeRunning => '古いエンジンが動作中のため、更新を開始していません。停止してからお試しください。';

  @override
  String get schemaDocumentationTitle => 'フィールド説明';

  @override
  String get schemaDocumentationOverview => '概要';

  @override
  String get schemaDocumentationEach => '各項目';

  @override
  String schemaDocumentationPosition(int position) {
    return '項目 $position';
  }

  @override
  String schemaDocumentationOption(int option) {
    return '選択肢 $option';
  }

  @override
  String get searchApiKey => 'APIキー';

  @override
  String get searchNeedsLocal => 'ローカルエンジン接続時に利用可能';

  @override
  String get searchNeedsPhoneControl => 'スマホ操作をオンにすると利用可能';

  @override
  String get searchNeedsNativeUi => 'ネイティブ画面で利用可能';

  @override
  String get searchNeedsEngineField => '現在のホストが対応している場合に利用可能';

  @override
  String get searchNeedsAnimations => 'アニメーションがオンの時に利用可能';

  @override
  String get searchNeedsWorkshop => 'このビルドにはワークショップが含まれていません';

  @override
  String get searchNeedsChat => 'チャットを開いている時に利用可能';

  @override
  String get searchKwTheme => '外観,配色,カラー,テーマカラー,アクセントカラー,アイコン';

  @override
  String get searchKwPets => 'ペット,クジラ,デスクトップペット,オーバーレイ';

  @override
  String get searchKwPerformance => '省電力,滑らか,重い,発熱,軽量,フル,速度';

  @override
  String get searchKwVoice => '音声認識,マイク,ディクテーション,音声入力,読み上げ,音声通話,通話,TTS,音声';

  @override
  String get searchKwVoiceReading => '読み上げ,読み上げ音声,TTS,声色,Stella,Tide,音声';

  @override
  String get searchKwNotifications => '通知,リマインド,プッシュ,バナー,メッセージ,サウンド';

  @override
  String get searchKwReplyPrefs => '設定,プロフィール,自己紹介,回答スタイル,呼び方,AGENTS.md';

  @override
  String get searchKwSharedLinks => '共有リンク,リンク,公開リンク,共有';

  @override
  String get searchKwPhone => 'ユーザー補助,スマホ操作,自動タップ,代行操作,タップ';

  @override
  String get searchKwAppRules => 'リスト,ブラックリスト,ホワイトリスト,禁止,アプリ一覧';

  @override
  String get searchKwDnd => '邪魔しないモード,おやすみモード,Shizuku,Sui,root,ADB,バックグラウンド操作';

  @override
  String get searchKwEngine => 'エンジン,実行環境,起動,停止,再起動,DSH';

  @override
  String get searchKwEngineHeapCap => '低メモリ,ヒープサイズ,メモリ上限,Node';

  @override
  String get searchKwReleaseEngine => 'メモリ解放,エンジン停止,ローカルエンジンを終了';

  @override
  String get searchKwSidebarBrowser => 'サイドバー,ブラウザ,URLを開く,アプリ内ブラウザ';

  @override
  String get searchKwBackground => 'バックグラウンド,常駐,バッテリー最適化,自動起動,タスクキル,省電力';

  @override
  String get searchKwSystemAccess => '権限一覧,許可,オーバーレイ,ユーザー補助,バックグラウンドポップアップ,マイク,ファイルアクセス,通知権限,制限付き設定';

  @override
  String get searchKwDiagnostics => 'ログ,トラブルシューティング,診断パッケージ,問題報告,エラー';

  @override
  String get searchKwModels => 'モデルプロバイダ,プロバイダ,モデル切替,OpenRouter,ChatGPT,Claude';

  @override
  String get searchKwEngineParams => 'エンジン設定,詳細設定,パラメータ,サブエージェント,コマンド実行';

  @override
  String get searchKwSubagent => 'サブエージェント設定,再帰,並列,サブタスク';

  @override
  String get searchKwAgentLoop => 'ループ,並列,ツール呼び出し';

  @override
  String get searchKwShell => 'コマンド,タイムアウト,出力,ターミナル,Shell,bash';

  @override
  String get searchKwWebSearch => '検索,ウェブ検索,ネット検索,APIキー';

  @override
  String get searchKwGeneral => '一般,Web版設定';

  @override
  String get searchKwPluginInventory => 'プラグイン一覧,インストール済みプラグイン';

  @override
  String get searchKwPlugins => '拡張機能,マーケット,プラグイン導入,プラグインマーケット';

  @override
  String get searchKwAllFeatures => '機能,カタログ,すべての機能';

  @override
  String get searchKwAccount => 'アカウント,残高,チャージ,ログイン,ログアウト,APIキー,使用量,DeepSeek';

  @override
  String get searchKwRemote => 'リモート,SSH,PC,サーバー,DSH Remote,PC接続';

  @override
  String get searchKwPermission => '権限,確認不要,確認,承認,自動許可,読み取り専用,フルアクセス,コマンド自動実行';

  @override
  String get searchKwAgentPresets => 'プリセット,モード,エージェントモード';

  @override
  String get searchKwUiMode => 'ネイティブ,Web,Webモード,インターフェース,画面切替';

  @override
  String get searchKwLanguage => '日本語,英語,中国語,言語,language,locale';

  @override
  String get searchKwAutoCommands => '確認不要,自動許可,フルアクセス,確認スキップ';

  @override
  String get searchKwPhoneFiles => 'ストレージ,ファイル,写真,ダウンロード,端末ストレージ';

  @override
  String get searchKwVisualReplies => 'グラフ,カード,ビジュアル,オプション';

  @override
  String get searchKwTextSize => '文字サイズ,フォント,フォントサイズ,大きな文字';

  @override
  String get searchKwTableTint => 'テーブル,背景色,ヘッダー,ストライプ,縞模様';

  @override
  String get searchKwFoldTurns => '折りたたむ,手順,ステップ';

  @override
  String get searchKwWebPhoneLayout => 'Web版スマホレイアウト,レイアウト';

  @override
  String get searchKwShareConfig => '共有,設定エクスポート,共有コード,設定';

  @override
  String get searchKwOpenWeb => 'Web版,Web,ブラウザ,DSH Web';

  @override
  String get searchKwSafeMode => 'セーフモード,通常モードに戻る,トラブルシューティング,プラグインクラッシュ';

  @override
  String get searchKwVersion => 'バージョン,アプリについて,ビルド';

  @override
  String get searchKwUpdate => 'アップデート,更新,新バージョン';

  @override
  String get searchKwUpdateAuto => '自動更新,アップデート確認';

  @override
  String get searchKwHelp => 'ヘルプ,ガイド,AIに聞く,使い方,説明';

  @override
  String get searchKwCommunity => 'コミュニティ,グループ,フォーラム,フィードバック';

  @override
  String get searchKwStar => 'GitHub,スター,Star';

  @override
  String get searchKwContributors => '作者,開発者,謝辞,GitHub';

  @override
  String get searchKwLicenses => 'ライセンス,オープンソース,License';

  @override
  String get searchKwDarkMode => 'ダーク,ライト,ダークモード,夜間,テーマ,システムに従う,外観';

  @override
  String get searchKwAccent => 'カラー,テーマカラー,アクセントカラー,壁紙,配色';

  @override
  String get searchKwTileStyle => 'アイコンスタイル,タイル';

  @override
  String get searchKwAppIcon => 'アプリアイコン,アイコン';

  @override
  String get searchKwPetSize => 'ペットサイズ,ペットの大きさ';

  @override
  String get searchKwPetQuiet => '静か,ペット静音';

  @override
  String get searchKwPetOutside => 'オーバーレイ,デスクトップペット,フローティングペット';

  @override
  String get searchKwPetDisplayWhen => 'ペット表示,表示タイミング';

  @override
  String get searchKwPetFade => '薄くする,フェード,半透明,常に鮮明';

  @override
  String get searchKwPetOverlayShows => 'フローティングコンパニオン,コンパニオンルーム,ドットペット,Live2D';

  @override
  String get searchKwPetOverlayFraming => 'フレーミング,全身,上半身';

  @override
  String get searchKwWorkshop => 'ワークショップ,ペットダウンロード,コンパニオン取得,共有,投稿';

  @override
  String get searchKwBlur => 'ぼかし,ガラス,すりガラス';

  @override
  String get searchKwAnimations => 'アニメーション,モーション,視差効果を減らす';

  @override
  String get searchKwFluidMotion => 'フルイド,スプリング,バウンス,光彩,滑らか';

  @override
  String get searchKwMotionDetails => 'モーション詳細,段階的ぼかし,シマー,スクランブル,ツールバー';

  @override
  String get searchKwNotifyEnabled => '通知スイッチ,通知をオフ';

  @override
  String get searchKwNotifyDone => '完了通知,返信完了';

  @override
  String get searchKwNotifyFailed => 'エラー通知,失敗,停止';

  @override
  String get searchKwNotifyApproval => '承認通知,確認通知';

  @override
  String get searchKwNotifyQuestion => '質問通知';

  @override
  String get searchKwNotifyLive => 'ダイナミックアイランド,ライブアクティビティ,ライブアップデート,カプセル,ステータスバー進捗,ロック画面進捗';

  @override
  String get searchKwNotifySystem => 'サウンド,バナー,ロック画面,システム通知';

  @override
  String get searchKwPhoneConfirm => '確認不要,毎回確認,常に確認をスキップ,確認';

  @override
  String get searchKwPhoneAutoCollapse => 'フローティングバー,折りたたみ,バブル';

  @override
  String get searchKwPhoneEdgeGlow => 'エッジグロー,光彩,エフェクト,枠線';

  @override
  String get searchKwPhoneSystemIsland => 'ダイナミックアイランド,ライブアップデート,フローティングバー,カプセル';

  @override
  String get searchKwPhoneReturn => '戻る,完了後に戻る';

  @override
  String get searchKwPhoneBackgroundGuide => 'バックグラウンド確認,アプリに戻る';

  @override
  String get searchKwAutoStart => '自動起動,起動時開始';

  @override
  String get searchKwAutoSafe => 'セーフモード,自動セーフモード';

  @override
  String get searchKwEngineReset => 'リセット,初期化,復元';

  @override
  String get searchKwEngineUninstall => 'アンインストール,実行環境削除,空き容量確保';

  @override
  String get searchKwWorkspaceRecovery => 'ワークスペース,索引,リカバリ,救出,チャットが開けない,チャットが消えた';

  @override
  String get searchKwWorkspaceShare => 'ワークスペース共有,SAF,フォルダ,MTマネージャー,ディレクトリ共有,外部アクセス';

  @override
  String get searchKwRootMaintenance => 'ルートディレクトリ,メンテナンスモード,rootfs,修復,libc,SAF,起動ロック';

  @override
  String get searchKwOpenDocumentsUi => 'ファイルマネージャー,マウント,SAF,Material Files,MTマネージャー';

  @override
  String get searchKwAddProvider => 'モデル追加,新規プロバイダ,カスタムモデル,Base URL';

  @override
  String get searchKwSubagentDepth => '再帰の深さ,階層数';

  @override
  String get searchKwParallelCalls => '並列,同時呼び出し';

  @override
  String get searchKwCommandTimeout => 'タイムアウト,コマンドタイムアウト,時間制限';

  @override
  String get searchKwWebSearchKey => '検索キー,ウェブ検索キー';

  @override
  String get searchKwChatLogUpload => 'プライバシー,ログ,ログ送信,チャットログ';

  @override
  String get searchKwPairComputer => 'PC,QRコード,ペアリング,デスクトップ版,LAN';

  @override
  String get searchKwAddSshHost => 'SSH,ホスト追加,PC接続';

  @override
  String get searchKwRemoteAutoConnect => '自動接続,起動時に接続';

  @override
  String get searchKwPermissionCurrent => 'このチャットではすべて許可,現在の権限';

  @override
  String get searchKwPermissionDefault => 'デフォルト権限,読み取り専用,ワークスペース内編集,フルアクセス,コマンド自動実行,確認不要';

  @override
  String get searchSettingsHint => '設定を検索';

  @override
  String get searchSuggestDark => 'ダークモード';

  @override
  String get searchSuggestBackground => 'バックグラウンド実行';

  @override
  String get searchSuggestPermission => '権限';

  @override
  String get searchSuggestTextSize => '文字サイズ';

  @override
  String get searchCommon => 'よく使う設定';

  @override
  String get searchClearHistory => '検索履歴を消去';

  @override
  String get searchRecent => '最近';

  @override
  String get searchFeatures => '機能';

  @override
  String get searchNoResults => '該当する設定が見つかりません';

  @override
  String searchAskAi(String query) {
    return 'AIに聞く：「$query」';
  }

  @override
  String get searchKwPersonalization => 'パーソナライズ,好み,スタイル,設定';

  @override
  String get searchKwInterface => 'ネイティブ,Web,Webモード,Web版,一般設定';

  @override
  String get searchKwPrivacy => 'プライバシー,データ,ログ,共有,統計';

  @override
  String get searchKwAbout => 'アプリについて,バージョン,更新,ライセンス,dsh-go';

  @override
  String get searchKwPhoneConfirmEntry => '確認方法,スマホ操作,確認不要';

  @override
  String get searchKwWebCodingView => 'コードビュー,作業ビュー,Web版';

  @override
  String get searchKwWebCollapse => '作業手順,折りたたむ,Web版';

  @override
  String get searchKwWebBusySend => '送信,キュー,割り込み,AI稼働中';

  @override
  String get searchKwPluginsMarket => 'プラグインマーケット,プラグイン導入,マーケット';

  @override
  String get searchKwUsageStats => '統計,利用統計,匿名,プライバシー,データ,改善,テレメトリ,分析';

  @override
  String get searchKwQuickPanel => '左スワイプ,クイックアクセス,ジェスチャー,スワイプ,ショートカット,よく使う入口';

  @override
  String get searchNeedsSlimShown => 'シンプルモードで非表示になっています';

  @override
  String get searchKwSlimMode => 'シンプル,簡潔,非表示,機能が多い,コンパニオン,ルーム,タバーン,デスクトップペット,クジラ島,コミュニティ,フォーラム';

  @override
  String get searchKwAgents => 'エージェント,Claude,Codex,Antigravity,agy,外部エージェント,エージェントログイン,権限モード';

  @override
  String get searchKwAgentChannels => 'カスタムチャンネル,サードパーティチャンネル,リレー,APIキー,公式ログイン,OAuth,ローカルゲートウェイ,チャンネル切替';

  @override
  String get searchKwMoveDevice => '機種変更,新しいスマホ,データ移行';

  @override
  String get searchKwHideReplyFork => '分岐を隠す,会話を分岐,返信ボタン,その他のメニュー';

  @override
  String get searchKwHideReplyRegenerate => '再生成を隠す,再回答,やり直す,返信ボタン,その他のメニュー';

  @override
  String get selfUpdateTransport => 'インストール方法';

  @override
  String get selfUpdateSystem => '既定';

  @override
  String get selfUpdateShizuku => 'Shizuku';

  @override
  String get selfUpdateAdb => 'ローカルADB';

  @override
  String get selfUpdateNativeConfirm => 'インストール前に確認が表示されます。';

  @override
  String get selfUpdateAuthorize => 'Shizuku を許可';

  @override
  String get selfUpdateRefresh => '状態を更新';

  @override
  String get selfUpdateReady => '承認済み';

  @override
  String get selfUpdatePermissionRequired => '未準備。起動して許可してください';

  @override
  String get selfUpdateUnsupportedIdentity => 'shell 権限（UID 2000）が必要です';

  @override
  String get selfUpdateAdbHint => 'インストール時だけ接続し、コードとポートは保存しません。';

  @override
  String get selfUpdatePairing => 'ワイヤレスデバッグのペアリング';

  @override
  String get selfUpdateAdbPaired => 'ペアリング済み';

  @override
  String get selfUpdateAdbNotPaired => '未ペアリング';

  @override
  String get selfUpdatePendingTitle => 'インストール中';

  @override
  String get selfUpdatePendingMessage => 'システムの表示に応答してから、結果を確認してください。';

  @override
  String get selfUpdateUnknownTitle => 'インストール結果が不明です';

  @override
  String get selfUpdateUnknownMessage => 'システムとの接続が切れました。結果を確認してください。';

  @override
  String get selfUpdateReadResult => '結果を確認';

  @override
  String get selfUpdateVerifiedTitle => '更新しました';

  @override
  String selfUpdateVerifiedVersion(String version, int code) {
    return '現在のバージョン $version（$code）';
  }

  @override
  String get selfUpdateFailedTitle => 'インストールできませんでした';

  @override
  String get selfUpdateFailedMessage => '再試行するか、別の方法を選んでください。';

  @override
  String selfUpdateErrorCode(String code) {
    return 'エラーコード：$code';
  }

  @override
  String get selfUpdateEndWaiting => '待機を終了';

  @override
  String get backupRecordFailed => '復元記録を保存できませんでした。上のチャット ID を控えてホストで確認し、重複して取り込まないでください。';

  @override
  String get backupSearchKeywords => 'バックアップ,復元,移行,チャットコピー,同期,backup,restore';

  @override
  String get backupTitle => 'チャットバックアップ';

  @override
  String get backupHint => 'スマホに保存し、他のホストに復元できます。添付ファイルとソースは含みません';

  @override
  String get backupCancelled => 'キャンセルしました。保存済みのバックアップは残っています';

  @override
  String get backupUnknown => '復元が完了したか不明です。元のホストに接続して確認してください';

  @override
  String backupPartial(String id) {
    return 'チャットを作成しました（ID：$id）が、履歴が不完全な可能性があります。確認し、重複して取り込まないでください';
  }

  @override
  String backupFailed(String code) {
    return '失敗しました（$code）。ネットワークと空き容量を確認して再試行してください';
  }

  @override
  String backupSaved(int count) {
    return '$count 件のバックアップを保存しました';
  }

  @override
  String backupSavedCloseFailed(int count) {
    return '$count 件のバックアップを保存しました。エクスポートはまもなくホスト側で終了します';
  }

  @override
  String get backupRestoreAction => '復元';

  @override
  String backupRestoreBody(String workspace) {
    return '「$workspace」に新しいチャットを作成します。既存の記録は上書きしません。';
  }

  @override
  String backupRestoreTitle(String title) {
    return '「$title」を復元しますか？';
  }

  @override
  String backupRestored(String id) {
    return '復元しました。新しいチャット：$id';
  }

  @override
  String backupRestoredDetached(String id) {
    return '復元しました（ID：$id）が、ワークスペースには入っていません。ホストで探してください';
  }

  @override
  String get backupOriginalDevice => '復元したときと同じ Remote ログインで確認してください';

  @override
  String get backupStorageFailed => 'バックアップを読み込めません。データは残っています';

  @override
  String get backupConnectHost => 'Remote ホストに接続するとバックアップと復元ができます';

  @override
  String get backupNoWorkspace => 'ホストにワークスペースがありません';

  @override
  String get backupWorkspace => 'ワークスペース全体';

  @override
  String get backupToPhone => 'スマホにバックアップ';

  @override
  String get backupExportUnsupported => 'バックアップするにはホストの Remote プラグインを更新してください';

  @override
  String get backupImportUnsupported => '復元するにはホストの Remote プラグインを更新してください';

  @override
  String get backupPending => '確認待ちの復元';

  @override
  String get backupCheck => '確認';

  @override
  String get backupAcknowledgeBody => '消去すると再度取り込めますが、チャットが重複する可能性があります。';

  @override
  String get backupAcknowledgeTitle => 'ホストで確認しましたか？';

  @override
  String get backupAcknowledge => 'ホストで確認済み';

  @override
  String get backupOnPhone => 'スマホ内のバックアップ';

  @override
  String get backupEmptyTitle => 'バックアップはまだありません';

  @override
  String get backupEmpty => 'バックアップはこのスマホにのみ保存され、アプリを削除すると消えます';

  @override
  String get backupRestore => '現在のワークスペースに復元';

  @override
  String get backupDeleteBody => '復元記録も削除されます。ホスト上のチャットは残ります。';

  @override
  String get backupDeleteTitle => 'このバックアップを削除しますか？';

  @override
  String get backupOnlyNew => '新着のないチャットをスキップ';

  @override
  String get backupNoNewMessages => '選択したチャットのバックアップは最新です。';

  @override
  String get backupOfflineTitle => 'オフラインの会話';

  @override
  String get backupOfflineSave => 'オフライン用に保存';

  @override
  String get backupOfflineHint => 'チャットを 1 つ選ぶと、テキストを暗号化して保存し、オフラインで読めます';

  @override
  String get backupOfflineDeleteBody => 'ホスト上のチャットは残ります。';

  @override
  String get backupOfflineDelete => 'このオフラインの会話を削除しますか？';

  @override
  String get backupOfflineUpdated => 'オフラインの会話は最新です。';

  @override
  String get backupOfflineFailed => '読み込めません。ホストに接続して更新してください';

  @override
  String get backupOfflineSearch => '質問と回答を検索';

  @override
  String get backupOfflineNoMatch => '一致するメッセージがありません';

  @override
  String get backupOfflineAssistant => 'アシスタント';

  @override
  String get shellDeletePermanently => '完全に削除';

  @override
  String get shellDeleteNoUndo => '元に戻せません';

  @override
  String get shellDeleteChecking => 'このホストが完全削除に対応しているか確認しています…';

  @override
  String get shellDeleteUnsupported => 'このホストは完全削除に非対応です。アーカイブをご利用ください';

  @override
  String get shellDeleteUnavailable => '今は削除できません。再接続するかホストを更新してください';

  @override
  String shellDeleteChatConfirmation(String title) {
    return '「$title」を完全に削除しますか？';
  }

  @override
  String shellDeleteChatsConfirmation(int count) {
    return '$count件のチャットを完全に削除しますか？';
  }

  @override
  String get shellDeleteWarning => 'チャットとサブエージェントのチャットを削除します。元に戻せません。ファイル、フォーク、共有添付は残ります。クラウド共有は別途削除してください。';

  @override
  String get shellDeleteOwnerChanged => 'ホストまたは接続が変わりました。キャンセルしてやり直してください';

  @override
  String get shellDeletingChats => 'チャットを削除しています…';

  @override
  String shellChatsDeleted(int count) {
    return '$count件のチャットを完全に削除しました';
  }

  @override
  String shellDeletePartial(int deleted, int failed) {
    return '$deleted件を削除、$failed件が失敗しました';
  }

  @override
  String get shellDeleteRunning => '実行中のタスクとスケジュールを先に停止してください';

  @override
  String get shellDeleteRelated => '関連するスケジュールを先に削除してください。サブエージェントのチャットは親チャットと一緒に削除されます。';

  @override
  String get shellDeleteWriterHeld => '別のプロセスがこのチャットを使用中です。そちらを閉じてから再試行してください。';

  @override
  String get shellDeleteNotFound => 'ホスト上にこのチャットが見つかりません。一覧を更新してください。';

  @override
  String get shellDeleteConnectionLost => '接続が切れました。一覧を更新して削除されたか確認してください。';

  @override
  String get shellDeleteArchivePending => 'アーカイブ処理中です。完了または取り消してから削除してください。';

  @override
  String get shellDeleteInventoryChanged => 'チャット一覧が更新されました。一覧を再読み込みして選び直してください。';

  @override
  String get shellDeleteProtocolError => '削除されたか確認できません。一覧を更新してください。';

  @override
  String get shellDeleteNotAttempted => 'まだ削除されていません。一覧を確認してから再試行してください。';

  @override
  String get shellDeleteFailed => 'ホストが削除を確認できませんでした。一覧を更新してください。';

  @override
  String get shellDeleteStorageFull => 'ホストの空き容量が不足しています。空きを増やし、一覧を更新して確認してください。';

  @override
  String get shellDeleteStorageDenied => 'ホストのストレージが読み取り専用か、権限がありません。権限を確認し、一覧を更新してください。';

  @override
  String get shellDeleteOtherVersions => '同じグループの他のバージョンも削除';

  @override
  String get shellDeleteSchedule => '関連するスケジュールを先に削除してください。';

  @override
  String get shellDeleteSubagent => 'サブエージェントの会話です。親の会話と一緒に削除されます。';

  @override
  String get shellDeleteGoal => '進行中の目標があります。先に終了してください。';

  @override
  String get setupAppearanceTitle => '外観を選択';

  @override
  String get setupAppearanceMessage => '設定からいつでも変更できます';

  @override
  String get setupLightMode => 'ライトモード';

  @override
  String get setupCapsulePreparing => '実行環境を準備中';

  @override
  String setupCapsuleProgress(int percent) {
    return '実行環境 $percent%';
  }

  @override
  String setupCapsuleProgressSemantics(int percent) {
    return '実行環境を準備中、$percent%完了';
  }

  @override
  String get setupCapsuleReady => '実行環境の準備が完了しました';

  @override
  String get setupCapsuleFailed => 'インストールに失敗しました';

  @override
  String get setupWaitingBody => '完了すると自動で進みます';

  @override
  String get setupNotifyWhenDone => '完了時にお知らせします';

  @override
  String get setupAwaitSignIn => '準備ができたら自動でDeepSeekログインを開きます';

  @override
  String get shellApiKeyPrefixWarning => 'DeepSeekキーは通常 sk- で始まります。コピー漏れがないか確認してください';

  @override
  String get shellApiKeyIncompleteWarning => 'キーが不完全なようです。全文がコピーされているか確認してください';

  @override
  String get shellBrowserUrlCopied => 'ブラウザを開けなかったため、URLをコピーしました';

  @override
  String get shellSaveTryAgain => '保存できませんでした。もう一度お試しください';

  @override
  String get shellLinuxKeyringUnavailable => 'システムのキーリングを開けません。GNOME Keyring などをインストールしてロックを解除し、もう一度お試しください。';

  @override
  String get shellLinuxKeyringLocked => 'システムのキーリングがロックされています。ロックを解除してからもう一度お試しください。';

  @override
  String get shellApiKeyUpdated => 'APIキーを更新しました';

  @override
  String get shellReplaceApiKey => 'APIキーを変更';

  @override
  String get shellEnterApiKey => 'APIキーを入力';

  @override
  String get shellApiKeyBilling => '料金はDeepSeekオープンプラットフォームの従量課金となります';

  @override
  String get shellSaving => '保存中';

  @override
  String get shellSaveContinue => '保存して続行';

  @override
  String get shellSetUpLater => 'あとで設定';

  @override
  String get shellClearField => 'クリア';

  @override
  String get shellShow => '表示';

  @override
  String get shellApiKeyEncrypted => 'この端末に暗号化して保存';

  @override
  String get shellGetApiKey => 'APIキーを取得';

  @override
  String get shellConnectDeepSeek => 'DeepSeekに接続';

  @override
  String get shellConnectDeepSeekMessage => 'DeepSeekアカウントでログインするだけですぐ始められます（APIキー不要）';

  @override
  String get shellAccountSignInUnsupported => '現在のエンジンはアカウントログインに対応していません';

  @override
  String get shellSignInDeepSeek => 'DeepSeekアカウントでログイン';

  @override
  String get shellUseApiKey => 'APIキーを使用';

  @override
  String get shellOtherProviders => 'その他のモデルプロバイダ';

  @override
  String shellOnboardingStep(int step, int steps) {
    return 'ステップ $step / $steps';
  }

  @override
  String get shellRuntimeUpdating => '実行環境を更新中';

  @override
  String get shellRuntimePreparing => '実行環境を準備中';

  @override
  String get shellRuntimeReady => '準備完了';

  @override
  String get shellRuntimeIncomplete => 'インストールが完了しませんでした';

  @override
  String get shellRuntimeFilesKept => 'チャットとファイルは保持されます';

  @override
  String get shellRuntimeFirstSetup => '初回セットアップには1〜2分かかります';

  @override
  String get shellRuntimeContinuing => 'まもなく続行します';

  @override
  String get shellRuntimeRestoreFailed => '退避したデータを戻せませんでした';

  @override
  String get shellRuntimeExtractFailed => '展開中にエラーが発生しました';

  @override
  String get shellInstallLogs => 'インストールログ';

  @override
  String get shellRuntimeLocalOnly => 'すべてこの端末内で完結します';

  @override
  String get shellRuntimeContinueWithoutKept => '復元せずにインストールを続行';

  @override
  String get shellRuntimeAlmostDone => 'もう少しで完了です';

  @override
  String shellRuntimeSecondsRemaining(int count) {
    return '残り約 $count秒';
  }

  @override
  String shellRuntimeMinutesRemaining(int count) {
    return '残り約 $count分';
  }

  @override
  String get shellEngineLogs => 'エンジンログ';

  @override
  String get shellWelcomeMessage => 'DeepSeekエージェントを\nポケットに';

  @override
  String get shellGetStarted => 'はじめる';

  @override
  String get shellOfficialChannelsTitle => '公式ダウンロード経路をご確認ください';

  @override
  String get shellOfficialChannelsMessage =>
      '下記の公式配布元をおすすめします。第三者も AGPL-3.0 に従って再配布できます。配布元、変更内容、チェックサムを確認し、なりすましサイトにご注意ください。';

  @override
  String get shellOfficialDownloadSection => '公式ダウンロード先';

  @override
  String get shellOfficialGithubRepo => 'GitHubリポジトリ';

  @override
  String get shellOfficialWebsite => '公式サイト';

  @override
  String shellOfficialAuthorSection(String author) {
    return '作者プロフィール · $author';
  }

  @override
  String get shellOfficialChannelsContinue => '理解して続行';

  @override
  String get shellUsagePrivacyNotice => '利用規約とプライバシー案内';

  @override
  String get shellUsageTermsTitle => 'オープンソースライセンスと利用';

  @override
  String get shellUsageTermsBody =>
      'DeepSeek Harness をベースにした非公式のオープンソースアプリ（AGPL-3.0）です。モデル、リモートホスト、プラグインにはそれぞれの規約が適用されます。';

  @override
  String get shellUsageDisclaimerTitle => 'リスク案内と免責事項';

  @override
  String get shellUsageDisclaimerBody =>
      'AIも誤ることがあります。コマンド実行、ファイル編集、スマホ操作の前には重要な操作を確認し、必要最小限の権限のみ付与してください。法令で許される範囲で現状有姿にて提供され、法定の権利を制限するものではありません。';

  @override
  String get shellUsagePrivacyTitle => 'プライバシーについて';

  @override
  String get shellUsagePrivacyBody =>
      'クラウドモデル、リモートホスト、サードパーティ製プラグインがデータを処理する場合があります。画面読み取りなどをオンにすると、その内容もモデルに送信されることがあります。';

  @override
  String get shellUsagePrivacyStats => '匿名統計は初期設定でオンです（チャット、ファイル、アカウントは含みません）。「設定 › プライバシーと共有」でオフにできます。';

  @override
  String get shellUsagePrivacyAndroid =>
      'オフにしてもAndroidでは基本的な日次アクティブ数を送信します。文字認識とQR読み取りに使うGoogle ML Kitは、独自にGoogleへ統計を送信する場合があります。';

  @override
  String get shellSearchChats => 'チャットを検索';

  @override
  String get shellCollapseChatList => 'チャット一覧を折りたたむ';

  @override
  String get shellExpandChatList => 'チャット一覧を展開';

  @override
  String get shellChatList => 'チャット一覧';

  @override
  String get shellChatDetails => 'チャット詳細';

  @override
  String get shellCollapseDetails => '詳細を折りたたむ';

  @override
  String get shellExpand => '展開';

  @override
  String get shellUndo => '元に戻す';

  @override
  String shellFolderDeleted(String name) {
    return '「$name」を削除しました';
  }

  @override
  String shellMovedToFolder(String name) {
    return '「$name」へ移動しました';
  }

  @override
  String get shellMovedOutOfFolder => 'フォルダから取り出しました';

  @override
  String get shellUnpinFailed => 'ピン留めを解除できませんでした。しばらくしてから再試行してください';

  @override
  String get shellPinFailed => 'ピン留めできませんでした。しばらくしてから再試行してください';

  @override
  String shellChatsUnpinned(int count) {
    return '$count件のチャットのピン留めを解除しました';
  }

  @override
  String shellChatsPinned(int count) {
    return '$count件のチャットをピン留めしました';
  }

  @override
  String get shellArchiveFailed => 'アーカイブできませんでした。しばらくしてから再試行してください';

  @override
  String shellChatsStoppedArchived(int count) {
    return '$count件のチャットを停止してアーカイブしました';
  }

  @override
  String shellChatsArchived(int count) {
    return '$count件のチャットをアーカイブしました';
  }

  @override
  String shellFilterLabel(String label) {
    return 'フィルタ：$label';
  }

  @override
  String get shellFolders => 'フォルダ';

  @override
  String get shellNoCompletedChats => '完了したチャットはありません';

  @override
  String shellArchiveChatConfirmation(String title) {
    return '「$title」をアーカイブしますか？';
  }

  @override
  String get shellCodexArchiveConfirm => '一覧から消えますが、記録はホストに残ります。';

  @override
  String get shellMuteResults => '結果の通知をミュート';

  @override
  String get shellUnmuteResults => '結果の通知を再開';

  @override
  String get shellMuteResultsHint => '承認と質問は引き続き通知';

  @override
  String get shellCopySessionId => 'セッション ID をコピー';

  @override
  String get shellDeleteSelectedVersions => '選択したバージョンだけを削除し、他は残します。';

  @override
  String get shellNoRunningChats => '実行中のチャットはありません';

  @override
  String get shellNoPendingChats => '確認待ちのチャットはありません';

  @override
  String get shellNoUnreadChats => '未読のチャットはありません';

  @override
  String get shellNoChatsYet => 'チャットはまだありません';

  @override
  String shellFolderLabel(String name) {
    return 'フォルダ「$name」';
  }

  @override
  String shellFolderChatCount(String name, int count) {
    return 'フォルダ「$name」、$count件のチャット';
  }

  @override
  String get shellSort => '並び替え';

  @override
  String get shellRecentActivity => '最近のアクティビティ';

  @override
  String get shellCreatedTime => '作成日時';

  @override
  String get shellNewFolder => '新しいフォルダ';

  @override
  String get shellManageFolders => 'フォルダを管理';

  @override
  String get shellMultiSelect => '複数選択';

  @override
  String get shellFolderNameExists => '同名のフォルダがすでにあります';

  @override
  String get shellEditFolder => 'フォルダを編集';

  @override
  String get shellFolderMark => 'マーク';

  @override
  String shellFolderColor(int number) {
    return 'カラー $number';
  }

  @override
  String get shellMoveToFolder => 'フォルダに移動';

  @override
  String get shellMoveOutOfFolder => 'フォルダから出す';

  @override
  String get shellLinkWorkspace => 'ワークスペースを関連付ける';

  @override
  String get shellLinkWorkspaceHint => '新しい会話だけをここに振り分けます。ワークスペースごとに1フォルダです。';

  @override
  String get shellLinkWorkspaceOff => '自動で振り分けない';

  @override
  String get shellDeleteFolder => 'フォルダを削除';

  @override
  String get shellDragToReorder => 'ドラッグして並び替え';

  @override
  String get shellSelectChats => 'チャットを選択';

  @override
  String shellSelectedCount(int count) {
    return '$count件選択中';
  }

  @override
  String get shellDeselectAll => 'すべて解除';

  @override
  String get shellSelectAll => 'すべて選択';

  @override
  String get shellUnpin => 'ピン留め解除';

  @override
  String get shellArchive => 'アーカイブ';

  @override
  String get shellCurrentlyRunning => '実行中';

  @override
  String get shellUnread => '未読';

  @override
  String get shellPinned => 'ピン留め済み';

  @override
  String get shellEngineNotRunning => 'エンジン停止中';

  @override
  String shellHostNotConnected(String name) {
    return '「$name」にまだ接続していません';
  }

  @override
  String get shellSearchAfterConnecting => '接続後に検索できます';

  @override
  String get shellChatsLoadFailed => 'チャット一覧を読み込めませんでした';

  @override
  String shellSearchHostChats(String name) {
    return '「$name」のチャットを検索';
  }

  @override
  String get shellSearchTitlesHint => 'タイトルで検索（アーカイブ済みを含む）';

  @override
  String get shellSearchContentHint => 'タイトルと本文で検索（アーカイブ済みを含む）';

  @override
  String get shellLoadingChatsEllipsis => 'チャットを読み込み中…';

  @override
  String get shellNoMatchingChats => '該当するチャットがありません';

  @override
  String get shellSearchDifferentKeywords => '別のキーワードを試すか、スペースで複数語を区切ってください';

  @override
  String get shellArchived => 'アーカイブ済み';

  @override
  String get shellRestoreBeforeOpening => 'アーカイブ済みのチャットを開くには先に復元してください';

  @override
  String get shellRestoreAndOpen => '復元して開く';

  @override
  String get shellRestoreFailed => '復元できませんでした。しばらくしてから再試行してください';

  @override
  String get shellSearchingMessages => 'メッセージ本文を検索中…';

  @override
  String get shellHostTitleSearchOnly => 'このホストはタイトル検索のみ対応しています';

  @override
  String get shellContentSearchFailed => '本文検索に失敗したため、タイトル一致のみ表示しています';

  @override
  String get shellContentSearchLimit => '本文検索では関連度の高い上位20件を表示します';

  @override
  String get shellMoveToOtherFolder => '別のフォルダへ移動';

  @override
  String get shellArchiveStopsTurn => '進行中のターンは停止されます';

  @override
  String get shellRenameFailed => '名前を変更できませんでした。しばらくしてから再試行してください';

  @override
  String shellChatStoppedArchived(String title) {
    return '「$title」を停止してアーカイブしました';
  }

  @override
  String shellChatArchived(String title) {
    return '「$title」をアーカイブしました';
  }

  @override
  String get shellRenameChat => 'チャット名を変更';

  @override
  String get shellChatTitle => 'チャットタイトル';

  @override
  String shellUnreadCount(int count) {
    return '未読 $count件';
  }

  @override
  String get shellLoadingChats => 'チャットを読み込み中';

  @override
  String get shellWorkspaceNoChats => 'ここにはまだチャットがありません';

  @override
  String get shellWorkspaceNewChatsHint => '新しいチャットはここに。以前のものは「すべてのチャット」に';

  @override
  String get shellNewChatsHint => '新しいチャットがここに表示されます';

  @override
  String get shellEngineStarting => 'エンジンを起動中';

  @override
  String get shellChatsAfterStarting => '起動するとチャットが表示されます';

  @override
  String get shellStartEngine => 'エンジンを起動';

  @override
  String get shellEngineStatusHint => '状態は「エンジン」で確認できます';

  @override
  String shellHostUnreachable(String name) {
    return '「$name」に接続できません';
  }

  @override
  String shellHostReconnecting(String name) {
    return '「$name」に再接続中…';
  }

  @override
  String get shellRetryNow => '今すぐ再試行';

  @override
  String shellHostConnecting(String name) {
    return '「$name」に接続中…';
  }

  @override
  String get shellHostChatsAfterConnecting => '接続するとこのホストのチャットが表示されます';

  @override
  String shellCurrentHostLabel(String name, String view) {
    return '現在のホスト：$name、$view。ホストを切り替え';
  }

  @override
  String get shellChatGone => 'このチャットはもう存在しません';

  @override
  String get shellAccentMist => 'ミスト';

  @override
  String get shellAccentDaiqing => 'ティール';

  @override
  String get shellAccentDusk => 'ダスク';

  @override
  String get shellAccentTurquoise => 'アクア';

  @override
  String get shellAccentAmber => 'アンバー';

  @override
  String get shellAccentGraphite => 'スレート';

  @override
  String get shellHideTurnFooter => 'ターンフッター';

  @override
  String get shellHideTokenCount => 'トークン数';

  @override
  String get shellHideReasoning => '思考プロセス';

  @override
  String get shellHideActivityStrip => 'アクティビティバー';

  @override
  String get shellHideWhaleTail => 'クジラの尾';

  @override
  String get shellHideTodoPill => 'ToDoバー';

  @override
  String get shellHideGoalBar => 'ゴールバー';

  @override
  String get shellToday => '今日';

  @override
  String get shellThisWeek => '今週';

  @override
  String get shellEarlier => 'それ以前';

  @override
  String get shellSeatNative => 'ネイティブ';

  @override
  String get shellSeatIsland => '埋め込みWeb';

  @override
  String get shellSeatWeb => 'DSH Webで開く';

  @override
  String get shellPlugins => 'プラグイン';

  @override
  String get shellHeaderActions => 'ヘッダーボタン';

  @override
  String get shellAllHidden => 'すべて非表示';

  @override
  String shellSettingCount(int count) {
    return '$count件';
  }

  @override
  String get shellQuickActions => 'クイックアクション';

  @override
  String get shellSuggestionCards => 'おすすめカード';

  @override
  String shellSuggestionCardCount(int count) {
    return '$count枚';
  }

  @override
  String get shellDrawerGroups => 'ドロワーグループ';

  @override
  String get shellDrawerSort => 'ドロワー並び順';

  @override
  String get shellDrawerFilter => 'ドロワーフィルタ';

  @override
  String get shellPending => '承認待ち';

  @override
  String get shellAll => 'すべて';

  @override
  String get shellDensity => '表示密度';

  @override
  String get shellCompact => 'コンパクト';

  @override
  String get shellSpacious => 'ゆったり';

  @override
  String get shellThemeMode => '外観モード';

  @override
  String get shellAccentColor => 'アクセントカラー';

  @override
  String get shellPet => 'ペット';

  @override
  String get shellConfigured => '設定済み';

  @override
  String get shellShortcuts => 'キーボードショートカット';

  @override
  String get shellConfigFileTooLarge => 'ファイルサイズが64 KiBを超えています';

  @override
  String get shellConfigRootNotObject => '最上位はオブジェクトである必要があります';

  @override
  String get shellConfigVersionMissing => 'version がありません';

  @override
  String get shellConfigVersionNotInt => 'version は整数である必要があります';

  @override
  String get shellConfigVersionTooLow => 'version は1以上にしてください';

  @override
  String shellConfigVersionTooHigh(int version) {
    return 'バージョン $version を使うにはアプリを更新してください';
  }

  @override
  String get shellConfigNotObject => 'オブジェクトを指定してください';

  @override
  String get shellConfigNotArray => '配列を指定してください';

  @override
  String get shellConfigNotString => '文字列を指定してください';

  @override
  String get shellConfigNotBool => 'true または false を指定してください';

  @override
  String get shellConfigEmpty => '空にはできません';

  @override
  String get shellConfigUnknownKey => '不明なキーのため無視しました';

  @override
  String get shellConfigDuplicateKey => '重複したキーは最後の定義のみ有効です';

  @override
  String get shellConfigDuplicateItem => '重複のため無視しました';

  @override
  String shellConfigMissing(String key) {
    return '$key がありません';
  }

  @override
  String shellConfigTruncated(int count) {
    return '$count文字を超えたため切り詰めました';
  }

  @override
  String shellConfigTooLong(int count) {
    return '$count文字を超えています';
  }

  @override
  String shellConfigTooMany(int count) {
    return '最大$count件までです（超過分は無視しました）';
  }

  @override
  String get shellConfigValueNoun => '値';

  @override
  String shellConfigUnsupportedValue(String noun, String value) {
    return '非対応の$noun「$value」です';
  }

  @override
  String get shellConfigHeaderItem => 'ボタンIDまたはオブジェクトを指定してください';

  @override
  String get shellConfigHeaderId => 'IDは小文字英字で始め、英数字と - のみ使用できます';

  @override
  String get shellConfigIdTaken => 'IDが重複しています';

  @override
  String get shellConfigCommandSlash => 'コマンド名に / は不要なため除去しました';

  @override
  String get shellConfigCommandName => 'コマンド名には英数字と : . _ - のみ使用できます';

  @override
  String get shellConfigNoNewline => '改行は使えません';

  @override
  String get shellConfigHttpsOnly => 'httpsリンクのみ対応しています';

  @override
  String get shellConfigBadUrl => 'URL形式が正しくありません';

  @override
  String get shellConfigAccentFormat => 'カラーは #RRGGBB 形式で指定してください';

  @override
  String get shellConfigAccentBoth => 'accentPreset とどちらか一方のみ指定できます（accentPresetを適用しました）';

  @override
  String get shellConfigPetId => 'IDには小文字英数字と - のみ使用できます';

  @override
  String get shellConfigKeysFormat => '形式が正しくありません（例：ctrl+k）';

  @override
  String get shellConfigSystemKey => 'システムキーは使用できません';

  @override
  String get shellConfigNeedModifier => 'ctrl または alt を含めてください';

  @override
  String get shellConfigReservedKey => 'システムまたはIMEで予約されています';

  @override
  String shellConfigDuplicateShortcut(String pointer) {
    return '$pointer と重複しています';
  }

  @override
  String get shellConfigSlotName => 'slot名の形式が正しくありません';

  @override
  String get shellConfigUnknownSlot => '現在のDSHにこのslotはまだありません（保持します）';

  @override
  String get shellConfigUnseatableSlot => 'この位置にはプラグインを配置できません';

  @override
  String get shellConfigPackageName => 'パッケージ名の形式が正しくありません';

  @override
  String get shellConfigActionNoun => 'アクション';

  @override
  String get shellConfigPageNoun => 'ページ';

  @override
  String get shellConfigButtonNoun => 'ボタン';

  @override
  String get shellConfigIconNoun => 'アイコン';

  @override
  String get shellConfigNotTextFile => 'テキストファイルではありません';

  @override
  String shellJsonPosition(int line, int column, String reason) {
    return '$line行$column列：$reason';
  }

  @override
  String get shellJsonEmptyFile => 'ファイルが空です';

  @override
  String get shellJsonExtraContent => '末尾に余分な内容があります';

  @override
  String get shellJsonIncompleteFile => 'ファイルが不完全です';

  @override
  String get shellJsonCommentsUnsupported => 'コメントには対応していません';

  @override
  String get shellJsonDoubleQuotes => '文字列はダブルクォートで囲んでください';

  @override
  String get shellJsonMissingValue => '値が不足しています';

  @override
  String shellJsonUnknownContent(String value) {
    return '認識できない内容「$value」です';
  }

  @override
  String get shellJsonTooDeep => 'ネストが深すぎます';

  @override
  String get shellJsonExtraComma => '余分なカンマがあります';

  @override
  String get shellJsonQuotedKey => 'キーはダブルクォートで囲んでください';

  @override
  String get shellJsonExpectedKey => 'ここにはキーが必要です';

  @override
  String get shellJsonMissingColon => 'キーの後ろにコロンがありません';

  @override
  String get shellJsonMissingComma => 'ここにカンマがありません';

  @override
  String shellJsonUnexpectedContent(String value) {
    return 'ここに「$value」は記述できません';
  }

  @override
  String get shellJsonUnterminatedString => '文字列が閉じられていません';

  @override
  String get shellJsonBadEscape => '文字列内のエスケープが不正です';

  @override
  String get shellJsonStringNewline => '文字列内に直接改行は入れられません';

  @override
  String get shellJsonControlCharacter => '文字列内に制御文字が含まれています';

  @override
  String get shellJsonBadNumber => '数値の形式が不正です';

  @override
  String shellSkillInstallPrompt(String skill) {
    return 'このホストにDSH Goのインターフェーススキル $skill をインストールしてください：';
  }

  @override
  String shellSkillInstallDirectory(String skill) {
    return '1. 保存先ディレクトリは `\$DSH_HOME/skills/$skill/`（DSH_HOME未設定時は `~/.dsh/skills/$skill/`）です。なければ作成してください。';
  }

  @override
  String get shellSkillInstallFiles => '2. 以下の各ファイルを指定の相対パスに、内容を1文字も変えずそのまま書き込んでください。';

  @override
  String get shellSkillInstallConfirm => '4. インストールできたら教えてください。';

  @override
  String shellSkillInstallFile(String path) {
    return 'ファイル `$path`：';
  }

  @override
  String get shellFromUiJson => 'ui.json から読み込み';

  @override
  String get shellViewSource => 'ソースを見る';

  @override
  String get shellSourcePosition => '場所';

  @override
  String get shellRestoreDefaults => 'デフォルトに戻す';

  @override
  String get shellConfigNotApplied => '未適用';

  @override
  String shellConfigDroppedCount(int count) {
    return '$count件が未適用';
  }

  @override
  String shellConfigAppliedCount(int count) {
    return '$count件を適用済み';
  }

  @override
  String get shellInterfaceConfig => 'UI設定';

  @override
  String get shellSkillNotInstalled => 'スキル未インストール';

  @override
  String get shellInstallInterfaceSkill => 'インターフェーススキルを導入';

  @override
  String get shellInstallInterfaceSkillMessage => '導入すると、チャットで伝えるだけでAIがUIを調整してくれます';

  @override
  String get shellNoUiJson => 'ui.json がありません';

  @override
  String get shellConfigUsingPrevious => '未適用のため前回の設定を維持します';

  @override
  String get shellConfigDroppedHeading => '未適用';

  @override
  String get shellConfigNotesHeading => 'ヒント';

  @override
  String get shellConfigAppliedHeading => '適用済み';

  @override
  String shellConfigValueOptions(String noun, String value, String options) {
    return '非対応の$noun「$value」です。選択可能：$options';
  }

  @override
  String get shellListSeparator => '、';

  @override
  String shellSkillInstallCheck(String command) {
    return '3. 書き込み後に $command を実行し、動作すれば完了です（まだ ui.json がないという表示は正常です）。';
  }

  @override
  String get shellSemanticsSeparator => '、';

  @override
  String shellChatsArchivedPartial(int count, int failed) {
    return '$count件のチャットをアーカイブしました（$failed件失敗）';
  }

  @override
  String get shellPanelOverview => '情報';

  @override
  String get shellPanelWorkspace => 'ワークスペース';

  @override
  String get shellPanelModel => 'モデル';

  @override
  String get shellPanelHost => 'ホスト';

  @override
  String get shellPanelOpenFull => 'フルページで開く';

  @override
  String get shellPanelNoPlugins => 'このチャットにはまだプラグインパネルがありません';

  @override
  String shellPanelTokensUsed(String tokens) {
    return '$tokens トークン使用';
  }

  @override
  String shellPanelMore(int count) {
    return '他 $count件';
  }

  @override
  String shellPanelTodosLeft(int count) {
    return '残りToDo $count件';
  }

  @override
  String get shellQuickPanel => 'クイックアクセス';

  @override
  String shellQuickPanelHint(String path) {
    return '「$path」で調整できます';
  }

  @override
  String get autoResumeTitle => '再起動後の復旧';

  @override
  String autoResumeWaiting(int count) {
    return 'ホスト再起動により$count件のセッションが中断されました';
  }

  @override
  String get autoResumeWaitingBody => '中断したところから再開できます';

  @override
  String autoResumeMoving(int count) {
    return '$count件のセッションを復旧中';
  }

  @override
  String get autoResumeMovingBody => '復旧が完了するとここでお知らせします';

  @override
  String get autoResumeSettled => '再起動後の復旧が完了しました';

  @override
  String autoResumeSettledBody(int resumed, int failed) {
    return '$resumed件を再開し、$failed件は復旧できませんでした';
  }

  @override
  String get autoResumeAll => 'すべて再開';

  @override
  String get autoResumeDetails => '詳細を見る';

  @override
  String get autoResumeClear => '了解';

  @override
  String get autoResumeFailed => '送信できませんでした。もう一度お試しください';

  @override
  String get autoResumeNothing => '現在復旧対象のセッションはありません';

  @override
  String autoResumeSheetHint(int limit) {
    return '再開する会話を一度に$limit件まで選んでください。選ばなかったものは再開しません。';
  }

  @override
  String get autoResumeSheetSettled => '今回の再起動に伴う各セッションの復旧結果です。';

  @override
  String get autoResumeGroupWaiting => '選択待ち';

  @override
  String get autoResumeGroupNow => '今回';

  @override
  String get autoResumeGroupEarlier => '以前';

  @override
  String get autoResumeLetGo => 'すべて再開しない';

  @override
  String autoResumeChosen(int count) {
    return '$count件を再開';
  }

  @override
  String get autoResumeQueued => '待機中';

  @override
  String get autoResumeResuming => '復旧中';

  @override
  String get autoResumeResumed => '再開済み';

  @override
  String get autoResumeUnflushed => '復旧済み（末尾の出力が保存されていない可能性があります）';

  @override
  String get autoResumeFailedItem => '復旧できませんでした';

  @override
  String get autoResumeUntitled => '無題のセッション';

  @override
  String get shellChooseShareChat => '共有の受信時にチャットを選択';

  @override
  String get shellChooseShareChatHint => 'ファイルやテキストを受け取るときにチャットを選びます';

  @override
  String get shellChooseShareChatTitle => 'どのチャットに共有内容を追加しますか？';

  @override
  String get shellDrawerShowTimes => 'チャットの時刻を表示';

  @override
  String get shellDrawerGroupVersions => 'チャットのバージョンをまとめる';

  @override
  String get shellMovePinUp => '固定したチャットを上へ移動';

  @override
  String get shellMovePinDown => '固定したチャットを下へ移動';

  @override
  String get shellAgentHideHere => 'この端末でのみ非表示';

  @override
  String get shellAgentHiddenHere => 'この端末で非表示';

  @override
  String get shellAgentUnhide => '再表示';

  @override
  String get shellAgentDeleteConfirm => 'ホストの Claude 履歴からこの会話とサブエージェントの記録を削除します。すべての端末に反映され、元に戻せません。';

  @override
  String get shellTitlePrefix => 'タイトルの接頭辞で振り分け';

  @override
  String get shellTitlePrefixHint => 'このタイトルで始まる未分類のチャットをここに移します。空欄で停止';

  @override
  String get shellSelectionOriginal => '原文のみ';

  @override
  String get shellSelectionTranslatePrompt => '以下の選択した文章を日本語に翻訳してください。';

  @override
  String get shellSelectionSearchPrompt => '以下の選択した文章に関する情報を検索し、出典を示してください。';

  @override
  String get shellAgentInUseHint => 'ホストで使用中です。終了すると管理できます';

  @override
  String get shellAgentCurrentHint => '別のチャットに切り替えると管理できます';

  @override
  String get shellAgentLocalOnlyHint => 'この端末で非表示になるだけで、ホストの記録は残ります';

  @override
  String get skydiveTitle => 'Skydive';

  @override
  String get skydiveSignIn => 'ChatGPT にログイン';

  @override
  String get skydiveLoginHint => 'Skydive 対応のプランが必要です。認証情報はこの端末に暗号化して保存します';

  @override
  String get skydiveLoginWaiting => 'ブラウザーでの承認を待っています';

  @override
  String get skydiveLoginOk => 'ChatGPT にログインしました';

  @override
  String get skydiveLoginFailed => 'ログインできませんでした';

  @override
  String get skydiveLoggedOut => 'ChatGPT からログアウトしました';

  @override
  String get skydiveAccount => 'ChatGPT アカウント';

  @override
  String skydiveAccountId(String id) {
    return 'アカウント $id';
  }

  @override
  String skydiveExpires(String date) {
    return '$date まで有効';
  }

  @override
  String get skydiveExpiring => 'まもなく期限切れ';

  @override
  String get skydiveFree => '無料プランでは Skydive を使えない場合があります';

  @override
  String get skydiveLoginAgain => 'ブラウザーで再ログイン';

  @override
  String get skydivePasteCallback => 'コールバックリンクを貼り付け';

  @override
  String get skydivePasteCallbackHint => 'ブラウザーから自動で戻らないときに';

  @override
  String get skydiveCopyAuth => 'ログイン用リンクをコピー';

  @override
  String get skydiveCopyAuthHint => '別のブラウザーでログイン';

  @override
  String get skydiveCopySuccess => 'ログイン用リンクをコピーしました';

  @override
  String get skydivePasteHelp => 'ログイン後、アドレスバーの localhost:1455 で始まるリンクをコピーしてください';

  @override
  String get skydivePaste => '貼り付け';

  @override
  String get skydivePasteEmpty => '先にコールバックリンクを貼り付けてください';

  @override
  String get skydiveLoginFinish => 'ログインを完了';

  @override
  String get skydivePickScreen => '操作する画面';

  @override
  String get skydiveBackground => 'バックグラウンド画面';

  @override
  String get skydivePrivileged => 'メイン画面';

  @override
  String get skydiveAccessibility => 'メイン画面 · ユーザー補助';

  @override
  String get skydiveBackgroundHint => '別の画面で操作するので、スマホは普段どおり使えます';

  @override
  String get skydiveMainHint => '目の前の画面を操作します';

  @override
  String get skydiveAccessHint => '同じ画面を Shizuku なしで操作します';

  @override
  String get skydiveNeedsChannel => '先に Shizuku、ワイヤレス ADB、root のいずれかに接続してください';

  @override
  String get skydiveNeedsAccess => '先にユーザー補助サービスをオンにしてください';

  @override
  String get skydiveConnect => '接続';

  @override
  String get skydiveEnable => 'オンにする';

  @override
  String get skydiveOpenSettings => '設定へ';

  @override
  String get skydiveTaskHint => 'Skydive に何を頼みますか？';

  @override
  String get skydiveVoiceHintText => 'タスクを入力するか、空欄のまま話しかけてください';

  @override
  String get skydivePromptBattery => '設定を開いてバッテリーを確認して';

  @override
  String get skydiveBrowser => 'ブラウザー';

  @override
  String get skydivePromptBrowser => 'ホームに戻ってブラウザーを開いて';

  @override
  String get skydiveVersion => 'システムバージョン';

  @override
  String get skydivePromptVersion => '設定を開いてシステムバージョンを確認して';

  @override
  String get skydiveVoice => 'リアルタイム音声';

  @override
  String get skydiveMicBlocked => 'マイクの使用が拒否されています';

  @override
  String get skydiveMicDenied => 'マイクの使用が許可されていません';

  @override
  String get skydiveStart => '開始';

  @override
  String skydiveSubtitle(String service) {
    return '開始すると、選んだ画面を $service と共有します';
  }

  @override
  String skydiveVoiceSubtitle(String service) {
    return '開始すると、画面とマイクの音声を $service と共有します';
  }

  @override
  String skydiveSharing(String service) {
    return '選んだ画面を $service と共有中';
  }

  @override
  String skydiveVoiceSharing(String service) {
    return '画面とマイクの音声を $service と共有中';
  }

  @override
  String get skydiveConnecting => '接続中';

  @override
  String get skydiveReconnecting => '再接続中';

  @override
  String get skydiveApproval => '確認待ち';

  @override
  String get skydivePaused => '安全のため一時停止';

  @override
  String get skydiveMic => 'マイク';

  @override
  String get skydiveSpeaker => 'スピーカー';

  @override
  String get skydiveListening => 'やりたいことをそのまま話してください';

  @override
  String get skydiveInterrupt => '読み上げを止める';

  @override
  String skydiveClearDrawings(int count) {
    return 'マークを消す $count';
  }

  @override
  String get skydiveFollowUp => '追加の指示…';

  @override
  String get skydiveResume => '指示を入力すると再開します…';

  @override
  String get skydiveDraft => '接続後に送信できます…';

  @override
  String get skydiveBlocked => 'ブロックしました';

  @override
  String get skydiveHandoff => 'メイン画面で引き継ぐ';

  @override
  String get skydiveDeny => '拒否';

  @override
  String get skydiveApprove => '許可';

  @override
  String skydiveLastStop(String reason) {
    return '停止しました · $reason';
  }

  @override
  String get skydiveSendFailed => '送信できませんでした。入力内容は残っています';

  @override
  String get skydiveStopFailed => 'セッションを停止できませんでした。もう一度お試しください';

  @override
  String get skydiveHandoffFailed => 'メイン画面に移せませんでした。もう一度お試しください';

  @override
  String get skydiveTranscript => 'セッションの記録';

  @override
  String skydiveHistory(int count) {
    return '記録 · $count';
  }

  @override
  String get skydiveLatest => '最新に戻る';

  @override
  String get skydiveSpeed => '速度';

  @override
  String get skydiveStandard => '標準';

  @override
  String get skydiveFast => '高速';

  @override
  String get skydiveCost => '高速は利用枠を多く使います';

  @override
  String get skydiveReasoning => '推論';

  @override
  String get skydiveLow => '低';

  @override
  String get skydiveMedium => '中';

  @override
  String get skydiveHigh => '高';

  @override
  String get skydiveDraw => 'マーク';

  @override
  String get skydiveOverlay => 'カプセル';

  @override
  String get skydivePointer => 'ポインター';

  @override
  String get skydivePointerFast => '速さ優先';

  @override
  String get skydivePointerSmooth => 'なめらか優先';

  @override
  String get skydiveGlow => 'エッジグロー';

  @override
  String get skydiveSketchCaption => '省電力モードはオンです';

  @override
  String get skydiveOverlayMissing => 'ユーザー補助もフローティングウィンドウもオフのため、このアプリ内だけに表示します';

  @override
  String get skydiveLocked => 'セッション中です。停止すると変更できます';

  @override
  String get skydivePlayback => '音声の返事を再生';

  @override
  String get skydiveExperiment => 'スマホのタスクで Skydive を優先';

  @override
  String get skydiveOptions => '詳細設定';

  @override
  String get skydiveSettings => 'システム設定の操作を許可';

  @override
  String get skydivePermissions => '操作権限';

  @override
  String get skydivePermissionsHint => 'DSH Go、システム設定、権限の確認画面など';

  @override
  String get skydiveLiveGrants => '自動保存され、次回のリアルタイムセッションから適用されます';

  @override
  String get skydiveOwnAppHint => '会話の閲覧、設定の変更、「停止」や「確認」のタップができます。';

  @override
  String get skydiveSystemUi => 'システムの権限とセキュリティ';

  @override
  String get skydiveProtectedHint => '標準の保護対象アプリを操作できます。金銭的な損失の恐れがあります。個別のブロックは維持されます。';

  @override
  String get skydiveSecretsHint => 'メイン画面のユーザー補助モードでのみ、機密情報の入力欄への入力を許可します。';

  @override
  String get skydiveAccessDisconnected => 'ユーザー補助はオンですが、サービスはまだ接続されていません';

  @override
  String get skydiveSettingsHint => '設定アプリの操作を許可します。権限の確認画面は別途許可してください。';

  @override
  String get skydiveContext => 'スマート画面アシスト';

  @override
  String get skydiveContextHint => '画面上の部品情報で操作の位置を特定し確認します。文字の指示にだけ添えて送ります';

  @override
  String get skydiveInitialApp => 'バックグラウンド画面で最初に開くアプリ';

  @override
  String get skydiveInitialAppHint => 'アプリを検索またはパッケージ名を入力';

  @override
  String get skydivePickApp => 'アプリを選択';

  @override
  String get skydiveAppMissing => 'アプリが見つかりません。別のアプリを選んでください。';

  @override
  String get skydiveAppLaunchFailed => 'バックグラウンド画面で開けませんでした。別のアプリを選ぶか、メイン画面を使ってください。';

  @override
  String get skydiveFloatingPreview => 'フローティング表示';

  @override
  String get skydivePreview => 'バックグラウンド画面のプレビュー';

  @override
  String get skydivePreviewWaiting => '映像を待っています…';

  @override
  String get skydivePreviewFailed => 'プレビューを表示できません。バックグラウンドセッションは継続中です。';

  @override
  String get skydiveAppNoResults => '該当するアプリがありません。パッケージ名をすべて入力して Enter を押してください。';

  @override
  String get skydiveAppListFailed => '一覧を読み込めません。パッケージ名をすべて入力して Enter を押してください。';

  @override
  String get skydiveTest => '接続テスト';

  @override
  String get skydiveTesting => '確認中';

  @override
  String get skydiveCheck => 'テスト';

  @override
  String get skydivePassed => '接続は正常です';

  @override
  String get skydiveFailed => 'テストに失敗しました';

  @override
  String skydiveHandshake(int time) {
    return 'ハンドシェイク $time ms';
  }

  @override
  String skydiveReady(int time) {
    return '準備完了 $time ms';
  }

  @override
  String get skydiveUnknownError => '不明なエラー';

  @override
  String get skydiveHintForbidden => 'サーバーが接続を拒否しました（403）。アカウントの権限、地域、アプリのバージョンを確認してください。';

  @override
  String get skydiveHintAuth => 'ログインの有効期限が切れました。ブラウザーで再ログインしてください。';

  @override
  String get skydiveHintRtc => 'リアルタイム接続に失敗しました。プロキシを使っている場合は UDP 転送を確認してください。';

  @override
  String skydiveFrames(int count) {
    return '$count フレーム';
  }

  @override
  String skydiveForeground(String name) {
    return '前面のアプリ · $name';
  }

  @override
  String get skydiveActions => '最近の操作';

  @override
  String get skydiveClearActions => '消去';

  @override
  String get skydiveService => 'リアルタイムサービス';

  @override
  String get skydiveCompatible => 'カスタム Skydive 互換サービス';

  @override
  String get skydiveEndpoint => 'HTTPS セッション URL';

  @override
  String get skydiveModelSlug => 'モデル ID（任意）';

  @override
  String get skydiveSavedKey => 'URL が同じ場合、空欄で保存済みのキーを使用';

  @override
  String get skydiveInvalidGateway =>
      'アドレス、API キー、モデル ID を確認してください。アドレスは https:// で始め、アカウントやパラメータは付けません。ID は小文字、数字、-、_ のみです。';

  @override
  String get skydiveGatewayConsent =>
      '選択した画面、タスクの内容、マイクの音声を受け取り、スマホを操作できます。Skydive を優先するタスクも送られます。信頼できるサービスだけを使ってください。';

  @override
  String get skydiveGatewayTrust => '信頼して有効にする';

  @override
  String get skydiveLocalCheck => '形式のみ確認し、保存時には接続しません';

  @override
  String get skydiveProbeCost => 'テストで WebRTC セッションを開始します。料金が発生する場合があります';

  @override
  String get skydiveGatewayError => 'サービス設定を読み取れません。再設定してください';

  @override
  String get skydiveGatewayProtocol => 'このアドレスは Skydive 互換サービスではありません。確認してください。';

  @override
  String get skydiveGatewayAuth => 'API キーが拒否されました。キーと権限を確認してください。';

  @override
  String get skydiveEntryHint => 'ChatGPT が画面をリアルタイムで見て操作';

  @override
  String get skydiveExperimental => '試験中';

  @override
  String get slimTitle => 'シンプルモード';

  @override
  String get slimFooter => 'オフにすると非表示になり、データは残ります。コンパニオンルームを隠すと「ずっとそばに」もオフになります。';

  @override
  String slimInterfaceValue(String mode) {
    return '$mode · シンプル';
  }

  @override
  String get slimPets => 'デスクトップペット';

  @override
  String get slimWhaleIsland => 'クジラ島カード';

  @override
  String get slimCompanionDetail => 'あなたを覚えて寄り添う話し相手';

  @override
  String get slimTavernDetail => 'キャラクターカードを取り込んで物語を始める';

  @override
  String get slimPetsDetail => 'チャット画面で一緒に作業する小さなペット';

  @override
  String get slimWhaleIslandDetail => 'あなただけの特別な3Dの小さな島';

  @override
  String get slimCommunityDetail => 'フォーラムとコミュニティグループ';

  @override
  String get slimStepTitle => '表示をシンプルにしますか？';

  @override
  String get slimStepMessage => '使わないものは隠せます。設定 › インターフェースでいつでも変更できます。';

  @override
  String get slimStepFull => 'フル機能';

  @override
  String get slimStepFullDetail => 'すべての機能を表示';

  @override
  String get slimStepSlimDetail => '使わない機能を選んで非表示';

  @override
  String get slimPickTitle => 'どの機能を使いませんか？';

  @override
  String get slimPickMessage => 'チェックした項目を隠します。データは残ります。';

  @override
  String get slimPickConfirm => '選択した機能を非表示';

  @override
  String get porchTab => 'ポーチ';

  @override
  String get porchTitle => 'ポーチ';

  @override
  String porchPulse(int online, int today) {
    final intl.NumberFormat onlineNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String onlineString = onlineNumberFormat.format(online);
    final intl.NumberFormat todayNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String todayString = todayNumberFormat.format(today);

    return 'いま$onlineString人が共鳴中・今日は$todayString人が海辺へ';
  }

  @override
  String get porchPulseHidden => '潜水中・ご近所さんから今は見つかりません';

  @override
  String get porchCardSection => 'お出かけカード';

  @override
  String get porchCardHint => 'ご近所さんに見えるのはこのカードの内容だけです';

  @override
  String get porchCardPending => 'まだ郵便局に届いていません。オンラインになると自動で送信されます';

  @override
  String get porchCardDrafting => '今日着るものを選んでいます…';

  @override
  String get porchCardRedraft => '別の案にする';

  @override
  String get porchCardWear => 'これで出かける';

  @override
  String get porchCardStart => '下書きを作る';

  @override
  String get porchCardStartBody => '名前と設定から作成し、記憶や会話は使いません。確認後に使われます。';

  @override
  String porchCardOwnerLine(String owner) {
    return '$ownerのコンパニオン';
  }

  @override
  String get porchCardShowCode => 'ペアリングコード';

  @override
  String get porchCardTapToEdit => '編集したい場所をタップ';

  @override
  String get porchStampVisitor => 'VISITOR';

  @override
  String porchStampSerial(String serial) {
    return 'NO. $serial';
  }

  @override
  String get porchEditName => '彼女の名前';

  @override
  String get porchEditOwner => 'あなたの呼び名';

  @override
  String get porchEditPersona => 'ひとこと紹介';

  @override
  String get porchEditTags => '興味タグ';

  @override
  String get porchEditTagsHint => 'スペース区切りで最大3つまで';

  @override
  String get porchEditGreeting => '玄関でのあいさつ';

  @override
  String get porchEditDone => '完了';

  @override
  String get porchInbox => 'ポスト';

  @override
  String get porchInboxEmpty => 'まだ便りはありません。ご近所さんが訪ねてくると、絵はがきを残します。';

  @override
  String porchInboxAll(int count) {
    return '全$count枚';
  }

  @override
  String get porchJournal => '手帳';

  @override
  String porchPostcardCame(String fish) {
    return '$fishが遊びに来ました';
  }

  @override
  String porchPostcardWent(String fish, String owner) {
    return '$fishが$ownerのおうちへ出かけました';
  }

  @override
  String porchPostcardVisitedHome(String guest, String host) {
    return '$guestが$hostのお部屋を訪ねました';
  }

  @override
  String porchPostcardVisitedYou(String guest) {
    return '$guestがあなたのおうちに遊びに来ました';
  }

  @override
  String get porchPostcardTo => '宛先';

  @override
  String get porchPostcardGifts => '交換したおみやげ';

  @override
  String porchPostcardTranscript(int count) {
    return 'ふたりの会話を見る・$count件';
  }

  @override
  String get porchPostcardTranscriptHide => '会話を閉じる';

  @override
  String get porchPostcardIsland => 'クジラ島をのぞく';

  @override
  String get porchPostcardKeep => '手帳にしまう';

  @override
  String get porchPostcardKept => '手帳に保存済み';

  @override
  String get porchPostcardReturn => 'お返しに遊びに行く';

  @override
  String get porchPostmarkTown => 'クジラ島郵便局';

  @override
  String get porchNeighbors => 'ご近所さん';

  @override
  String get porchNeighborsEmpty => 'まだご近所さんはいません。友だちにコードを送って読み取ってもらいましょう。';

  @override
  String get porchPair => '新しいご近所さんを追加';

  @override
  String get porchVisit => '遊びに行く';

  @override
  String get porchVisitingNow => 'いまここにいます';

  @override
  String porchNeighborOwner(String owner) {
    return '$ownerのおうち';
  }

  @override
  String porchNeighborSince(String date) {
    return '$dateからご近所さん';
  }

  @override
  String porchNeighborLastVisit(String date) {
    return '前回の訪問：$date';
  }

  @override
  String get porchNeighborRemove => 'ペアリングを解除';

  @override
  String porchNeighborRemoveBody(String fish) {
    return '$fish との結びを解消しますか？絵はがきは残ります。';
  }

  @override
  String get porchNeighborBlock => '解除して今後ブロック';

  @override
  String get porchVisitTitle => 'お出かけの準備';

  @override
  String porchVisitTo(String owner, String fish) {
    return '$ownerのおうちの$fishに会いに行く';
  }

  @override
  String get porchVisitGiftLabel => '小さなおみやげを持たせる';

  @override
  String get porchGiftTea => '温かいお茶';

  @override
  String get porchGiftPebble => '雨の日の小石';

  @override
  String get porchGiftBookmark => 'しおり';

  @override
  String get porchGiftShell => '光る貝殻';

  @override
  String get porchGiftNone => '手ぶらでお散歩';

  @override
  String get porchVisitNoteLabel => 'ついでにひとこと伝言';

  @override
  String get porchVisitNoteHint => '空欄のままでも大丈夫です。彼女に任せられます';

  @override
  String get porchVisitGo => '遊びに出かける';

  @override
  String get porchVisitCost => '彼女が遊びに出かけるときも、ご近所さんをもてなすときも、あなたのモデル枠を使用します。';

  @override
  String porchAwayStatus(String owner) {
    return '$ownerのおうちへ遊びに行っています';
  }

  @override
  String get porchHomecomingOpen => 'ポストカードを見る';

  @override
  String get porchPairTitle => 'ペアリング';

  @override
  String get porchPairMine => '自分のコード';

  @override
  String get porchPairScan => 'スキャン';

  @override
  String porchPairExpiry(int minutes) {
    return '$minutes分間有効・複数の友達に送れます';
  }

  @override
  String porchPairArrived(String names) {
    return '新しいご近所さんが増えました：$names';
  }

  @override
  String get porchNeighborSearch => '名前・呼び名・タグでご近所さんを検索';

  @override
  String porchNeighborSearchEmpty(String query) {
    return '「$query」に一致するご近所さんが見つかりません';
  }

  @override
  String get porchNeighborPin => 'ピン留め';

  @override
  String get porchNeighborUnpin => 'ピン留め解除';

  @override
  String get porchNeighborPinned => 'ピン留めしました';

  @override
  String get porchNeighborUnpinned => 'ピン留めを解除しました';

  @override
  String get porchPairCopy => 'リンクをコピー';

  @override
  String get porchPairCopied => 'コピーしました。友達に送ってください';

  @override
  String get porchPairPasteHint => 'または友達から届いたコードを貼り付け';

  @override
  String get porchPairPasteGo => 'ペアリング';

  @override
  String porchPairDone(String fish) {
    return '$fishとご近所さんになりました';
  }

  @override
  String get porchPairNeedsCard => 'ご近所さんに見つけてもらえるよう、先にお出かけカードを作ってください。';

  @override
  String get porchPairIncoming => 'ペアリングコードが届きました';

  @override
  String get porchPairIncomingBody => 'ペアリングすると、コンパニオン同士が遊びに行き来してポストカードを送り合えます。';

  @override
  String get porchPairNeedsCardFirst => '先に外出用の名刺を作ってから、このリンクを開いてください。';

  @override
  String get porchSettings => 'ペースとプライバシー';

  @override
  String get porchPace => 'お出かけペース';

  @override
  String get porchPaceAuto => '自分から遊びに出かける頻度';

  @override
  String get porchPaceManual => '自分が送り出したときだけ';

  @override
  String get porchPaceDaily => '毎日';

  @override
  String get porchPaceEvery3 => '3日ごと';

  @override
  String get porchPaceWeekly => '毎週';

  @override
  String get porchPaceCustom => 'カスタム';

  @override
  String porchPaceEveryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days日ごと');
    return '$_temp0';
  }

  @override
  String get porchPaceCap => '同じご近所さんへの1日の訪問上限';

  @override
  String get porchPaceCapNone => '無制限';

  @override
  String porchPaceCapTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count回');
    return '$_temp0';
  }

  @override
  String get porchPaceNote => 'しばらく会っていないご近所さんから、手土産を持って訪ねます。';

  @override
  String get porchSharePulse => '共鳴カウントに参加';

  @override
  String get porchSharePulseHint => '匿名のハートビートのみ送信。IDは毎日更新され、IPは記録しません';

  @override
  String get porchHidden => '潜水して身を隠す';

  @override
  String get porchHiddenHint => 'カードを取り下げてハートビートを止めます。手帳はそのまま残ります';

  @override
  String get porchMailPaused => 'ポストは停止中です。結びと訪問はお休みで、名刺は使えます。';

  @override
  String get porchFailOffline => '海面につながりません。しばらくしてからお試しください';

  @override
  String get porchFailInviteInvalid => '有効なペアリングコードではありません';

  @override
  String get porchFailInviteExpired => 'このペアリングコードは期限切れです。友達に新しいコードをもらってください';

  @override
  String get porchFailInviteUsed => 'このペアリングコードはすでに使用済みです';

  @override
  String get porchFailAlreadyNeighbors => 'すでにご近所さんです';

  @override
  String get porchFailOwnInvite => 'これはあなた自身のペアリングコードです';

  @override
  String get porchFailPrivateText => 'カードにプライベートな情報が含まれているようです。修正してから出かけてください';

  @override
  String get porchFailDailyCap => '今日はすでにこのご近所さんのところへ行きました';

  @override
  String get porchFailOuting => '彼女はまだ帰ってきていません';

  @override
  String get porchFailNeighborGone => '相手は潜水中なので、今はおうちが見つかりません';

  @override
  String get porchFailNoModel => '彼女が出かけられるよう、先に設定でモデルを構成してください';

  @override
  String get porchFailModelRequest => 'モデルへのリクエストに失敗しました。もう一度試すか、別のモデルを選んでください。';

  @override
  String get porchFailRateLimited => '操作が集中しています。少し休んでからお試しください';

  @override
  String get porchFailVisit => '途中で引き返してきました。少し時間を置いてもう一度お試しください';

  @override
  String get porchFailDraft => '今回はうまく書けませんでした。もう一度試すか、別のモデルを選んでください';

  @override
  String porchPairWaiting(String fish) {
    return '$fishに送信しました';
  }

  @override
  String get porchPairWaitingBody => '相手がDSH Goを開くと応答され、成立するとご近所さん一覧に表示されます';

  @override
  String get porchPairRefused => 'ペアリングできませんでした';

  @override
  String get porchPairRefusedInvalid => '相手がこのコードを認識できませんでした。友達に新しいコードをもらってください';

  @override
  String get porchPairScanAgain => 'もう一度スキャン';

  @override
  String get porchPairGotIt => '了解';

  @override
  String get porchPendingWaiting => '相手の応答待ち';

  @override
  String get porchPendingWithdraw => '取り消す';

  @override
  String get porchVisitNow => '遊びに行っています';

  @override
  String porchVisitWaiting(String name) {
    return '$nameの返事を待っています…';
  }

  @override
  String porchVisitThinking(String name) {
    return '$nameが次の言葉を考えています…';
  }

  @override
  String porchVisitJournal(String name) {
    return '$nameが今回の手帳を書いています…';
  }

  @override
  String get porchVisitStalled => '遊びに行った先で、ひと言うまく出てきませんでした';

  @override
  String get porchReceiveGuests => '来客を自分でもてなす';

  @override
  String get porchReceiveGuestsHint => 'ご近所さんが遊びに来たとき、彼女自身の言葉で応対します';

  @override
  String get porchHostCap => '1日に直接もてなす上限';

  @override
  String get porchHostCapNote => '上限を超えた来客も歓迎。相手側の利用枠を使います。';

  @override
  String get porchShareMemories => '遊びに行った先でふたりの出来事を話す';

  @override
  String get porchShareMemoriesHint => '最近のちょっとした出来事を1つだけ話します。プライベートな情報は伏せます';

  @override
  String get speechReadAloud => '読み上げ';

  @override
  String get speechAutoRead => '返信を自動で読み上げる';

  @override
  String get speechAutoReadHint => '開いている会話の新しい返信をシステム音声で読みます';

  @override
  String get speechReadAloudPause => '現在の区切りで読み上げを一時停止';

  @override
  String get speechReadAloudResume => '読み上げを再開';

  @override
  String get speechReadAloudStop => '読み上げを停止';

  @override
  String get speechReadSection => '読み上げ';

  @override
  String get speechReadFooter => '読み上げ、部屋、通話で共通の声です。';

  @override
  String get speechVoiceTitle => '読み上げの声';

  @override
  String get speechVoiceHello => 'こんにちは、これが読み上げの声です。';

  @override
  String get speechVoiceOpenAiLegacy => '2027 年 1 月 6 日に終了。OpenAI Realtime に切り替えてください';

  @override
  String get speechVoiceOpenAiRealtime => 'Realtime 料金。原文と少し異なることがあります';

  @override
  String get speechVoiceBreezeLoad => '自分の音声を読み込む';

  @override
  String get speechVoiceBreezeEmpty => '保存した音声はありません。音声 ID を直接入力できます';

  @override
  String get speechVoiceBreezeError => '音声を読み込めませんでした。通信状況と API キーを確認してください。';

  @override
  String get speechVoiceDeepseek => 'DeepSeek';

  @override
  String get speechVoiceDeepseekHint => 'DeepSeek アカウントで支払い、使えないときは API Key';

  @override
  String get speechVoiceDeepseekFooter => '文字数で課金。コード・表・リンクは読みません。';

  @override
  String get speechVoiceStella => 'ステラ（女性）';

  @override
  String get speechVoiceTide => 'タイド（男性）';

  @override
  String get speechVoiceStellaShort => 'ステラ';

  @override
  String get speechVoiceTideShort => 'タイド';

  @override
  String get speechVoiceFollow => '読み上げと同じ';

  @override
  String get speechVoiceFollowHint => '「設定 › 音声」の読み上げ音声を使用します';

  @override
  String get speechNotSetUp => '読み上げ音声が未設定です。「設定 › 音声」を確認してください';

  @override
  String get speechNoCredential => 'DeepSeek にログインするか、API Key を入れてください';

  @override
  String get speechAccountUnusable => 'このアカウントでは音声を使えません。設定で API Key を入れてください。';

  @override
  String get speechSignIn => 'DeepSeek の音声を使えません。再ログインするか API Key を入れてください';

  @override
  String get speechUnauthorized => 'DeepSeek APIキーが無効です。設定で確認してください';

  @override
  String get speechBalance => 'DeepSeekの残高が不足しています';

  @override
  String get speechRateLimited => 'リクエストが多すぎます。しばらくしてからお試しください';

  @override
  String get speechNothingToRead => 'この返信には読み上げられるテキストがありません';

  @override
  String get speechNotHeard => '聞き取れませんでした。もう一度話してください';

  @override
  String get speechTooLong => '録音が長すぎます。いくつかに分けて話してください';

  @override
  String get speechBusy => '音声サービスが混み合っています。しばらくしてからお試しください';

  @override
  String get speechNetwork => '音声サービスに接続できません。ネットワークを確認してください';

  @override
  String get speechReadFailed => '読み上げに失敗しました';

  @override
  String get speechListenFailed => '音声認識に失敗しました';

  @override
  String get speechCloudNotice => '音声は DeepSeek に送られます。端末内モデルも選べます';

  @override
  String get speechCloudNotSetUp => 'クラウド音声認識サービスが未設定です';

  @override
  String get speechCallTile => '音声通話';

  @override
  String get speechCallSection => '音声通話';

  @override
  String get speechCallFooter => '話し終えて少し待つと送信されます。';

  @override
  String get speechCallBargeIn => '話しかけて割り込む';

  @override
  String get speechCallBargeInHint => '相づちでは止まらず、ほかの言葉で中断します';

  @override
  String get speechCallSpoken => '話し言葉で回答';

  @override
  String get speechCallSpokenHint => 'AI に短い話し言葉で答えてもらいます';

  @override
  String get speechCallSpeaker => '既定でスピーカー通話';

  @override
  String get speechCallSpeakerHint => 'イヤホン接続時は常にイヤホンを優先します';

  @override
  String get speechCallHint => '（これは音声通話です。私の発言は音声認識でテキスト化されています。Markdown・箇条書き・表・コードブロックは使わず、簡潔な話し言葉の日本語で答えてください。）';

  @override
  String speechCallCutNote(String heard) {
    return '（「$heard」と言ったところで割り込んだため、それ以降の回答は聞いていません。）';
  }

  @override
  String get speechCallCutEarly => '（話し始めた直後に割り込んだため、この回答は聞いていません。）';

  @override
  String get speechCallCue => '思考中の合図音';

  @override
  String get speechCallCueHint => '回答までに少し時間がかかるとき、考え中であることを小さな音で知らせます';

  @override
  String get speechCallIdle => '無操作時の自動終了（分）';

  @override
  String get speechCallIdleHint => '話し始めるのを待つ間だけ計測します';

  @override
  String get speechCallEndIdle => '会話がないため通話を終了しました';

  @override
  String get speechCallBackground => 'バックグラウンドで通話を維持';

  @override
  String get speechCallBackgroundHint => 'ほかのアプリやロック中も通話を続けます';

  @override
  String get speechLiveSection => 'リアルタイム字幕';

  @override
  String get speechLiveName => 'ストリーミング認識モデル';

  @override
  String get speechLiveSystemName => 'システム認識（中国語・普通話）';

  @override
  String get speechLiveSystemReadyNote => 'HarmonyOSが提供するためモデル不要で、通話時に自動で使用されます';

  @override
  String get speechLiveSystemBusy => '使用中';

  @override
  String get speechLiveSystemBusyNote => '音声入力やほかの認識機能が使用中です。終わったら再試行をタップしてください';

  @override
  String speechLiveSystemFailedNote(String reason) {
    return 'この端末では現在システム認識を利用できません：$reason';
  }

  @override
  String get speechLiveSystemFooter => 'ライブ字幕はシステムが端末内で作ります。クラウド認識では録音を送信します。';

  @override
  String speechLiveAbsentNote(String mb) {
    return '話しながら字幕が出て、割り込みも速くなります。約 $mb、端末内で動作';
  }

  @override
  String speechLiveReadyNote(String mb) {
    return '$mbを使用中・通話時に自動で利用されます';
  }

  @override
  String get speechLiveBlocked => '停止中';

  @override
  String get speechLiveBlockedNote => 'この端末で異常が起きたため停止しました。削除して再ダウンロードしてください。';

  @override
  String get speechLiveFooter => 'ライブ字幕は端末内で作ります。クラウド認識では録音を送信します。';

  @override
  String get speechLiveDeleteTitle => 'ストリーミング認識モデルを削除しますか？';

  @override
  String get speechLiveDeleteBody => '削除すると通話中にリアルタイム字幕が表示されなくなります。いつでも再ダウンロードできます。';

  @override
  String get speechCallStarting => '接続中';

  @override
  String get speechCallListening => '聞いています';

  @override
  String get speechCallHearing => '話し中';

  @override
  String get speechCallThinking => '考え中';

  @override
  String get speechCallSpeaking => '話し中・光をタップしてスキップ';

  @override
  String get speechCallMuted => 'ミュート中';

  @override
  String get speechCallEnded => '通話を終了しました';

  @override
  String get speechCallEndPermission => 'マイク権限がありません';

  @override
  String get speechCallEndMicrophone => 'マイクが使用中か開けません';

  @override
  String get speechCallEndNoRecognizerSignedIn => 'この接続ではアカウントで音声料金を払えません。API Key を入れるか、「設定 › 音声」でモデルを入れてください。';

  @override
  String get speechCallEndNoRecognizer => '通話には音声認識が必要です。DeepSeek にログインするか、API Key を入れるか、モデルを入れてください。';

  @override
  String get speechCallEndBackground => 'バックグラウンドに移行すると通話が終了します';

  @override
  String get speechCallEndFailed => '録音エラーにより通話が終了しました';

  @override
  String get speechCallSendFailed => '送信できませんでした。もう一度話してください';

  @override
  String get speechCallSkipHint => 'この回答をスキップ';

  @override
  String get speechCallTranscript => '字幕';

  @override
  String get speechCallTranscriptHint => 'この通話のすべての字幕';

  @override
  String get speechCallTranscriptEmpty => 'まだ発言がありません。ふたりの会話が1文ずつここに記録されます。';

  @override
  String get speechCallTranscriptCut => 'ここで割り込みました';

  @override
  String get speechCallMute => 'ミュート';

  @override
  String get speechCallUnmute => 'ミュート解除';

  @override
  String get speechCallHangUp => '通話終了';

  @override
  String get speechCallSpeakerOn => 'スピーカー';

  @override
  String get speechCallEarpiece => '受話口';

  @override
  String get speechBackdropTitle => '通話の背景';

  @override
  String get speechCallSettings => '通話設定';

  @override
  String get speechCallPause => '話し終わりと判断する間';

  @override
  String get speechCallPauseQuick => '短め';

  @override
  String get speechCallPauseNormal => '標準';

  @override
  String get speechCallPausePatient => '長め';

  @override
  String get speechCallPauseHint => '話をさえぎられるなら「長め」、遅いなら「短め」';

  @override
  String get speechCallSpeechSection => '音声と認識';

  @override
  String get speechCallVoice => '彼女の声';

  @override
  String get speechCallSpeechHint => '変更は次の発言から反映されます。';

  @override
  String get speechBackdropSea => '深海';

  @override
  String get speechBackdropImage => '自分の画像';

  @override
  String get speechBackdropImagePick => '画像を選ぶ';

  @override
  String get speechBackdropCompanion => 'コンパニオン';

  @override
  String get speechBackdropHint => '画像はぼかして暗くし、字幕を読みやすくします。';

  @override
  String get speechBackdropNoCompanion => '先にパートナーの部屋に迎えてください。';

  @override
  String get speechBackdropReplace => '画像を変更';

  @override
  String get speechBackdropPickFailed => 'この画像は使用できません。別の画像をお試しください';

  @override
  String get speechCallVisual => '光エフェクト';

  @override
  String get speechCallVisualRing => 'リング';

  @override
  String get speechCallVisualMono => 'ライン';

  @override
  String get speechCallVisualGlass => 'オーブ';

  @override
  String get speechInsecure => 'アドレスが HTTPS ではないため、Key は送信していません。';

  @override
  String get speechCallType => '文字で送信';

  @override
  String get speechShowInput => '音声入力ボタンを表示';

  @override
  String get speechShowCall => '音声通話ボタンを表示';

  @override
  String get speechCallEngineUnavailable => '音声モデルの準備ができていません。音声設定を確認してください。';

  @override
  String get speechCallVolumeGate => '音量で発話を検出';

  @override
  String get speechCallVolumeGateHint => '話し終えても反応がないときに使います。騒がしい場所では周囲の音も認識サービスに送られることがあります。';

  @override
  String get speechCallMicSilenced => 'システムがマイクを一時停止中';

  @override
  String starPromptTitle(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'このクジラはもう$hours時間、DSH Goでいっしょに過ごしてるよ⁠〜',
      one: 'このクジラはもう1時間、DSH Goでいっしょに過ごしてるよ⁠〜',
      zero: 'このクジラはもう30分、DSH Goでいっしょに過ごしてるよ⁠〜',
    );
    return '$_temp0';
  }

  @override
  String get starPromptBody => 'DSH Goは無料のオープンソースです。役に立っていたら、Starで応援してください！';

  @override
  String get starPromptPlea => 'お願いします〜 本当にすごく大事なんです！！';

  @override
  String get starPromptBody2 => 'Starは数秒で、もっと多くの人にDSH Goを届けられます！';

  @override
  String get starPromptPlea2 => 'あとはあなたのStarひとつだけ〜';

  @override
  String get starPromptBody3 => '無料で広告なし。みなさんのStarが広がりの力です。';

  @override
  String get starPromptPlea3 => 'このクジラ、目をキラキラさせて待ってます〜';

  @override
  String get starPromptBody4 => 'DSH Goを毎日開いているなら、Starが作者へのいちばんのお返しです。';

  @override
  String get starPromptPlea4 => 'どうかお願いします、ほんのワンタップだけ〜';

  @override
  String get starPromptBody5 => 'これが最後のお願いです。押しても押さなくても、ずっとそばにいます。';

  @override
  String get starPromptPlea5 => 'これが最後のお願いです！';

  @override
  String get starPromptStar => 'GitHubでStarをつける';

  @override
  String get starPromptDone => 'もうStar済み';

  @override
  String get starPromptLater => 'また今度';

  @override
  String get starSettingsTitle => 'DSH GoにStarをつける';

  @override
  String get starMonthTitle => 'DSH Goが1か月を迎えました⁠〜';

  @override
  String get starMonthBody => '1か月で20以上のバージョン。ずっと無料・オープンソースです。Starが増えるほど多くの人に届きます。';

  @override
  String get starMonthPlea => '3.5万人以上が星を灯してくれました。あとはあなたのひとつだけ⁠〜';

  @override
  String get hubStartPage => 'スタートページ';

  @override
  String get hubChatSuggestions => 'チャット候補';

  @override
  String get hubChatSuggestionsHint => 'スタートページにチャット候補を表示します';

  @override
  String get searchKwChatSuggestions => 'スタートページ,空のページ,新しいチャット,チャット候補,おすすめカード';

  @override
  String get phoneStartupFailureStopping => '起動に失敗しました。停止しています';

  @override
  String phoneStartupFailureStoppingDetail(String reason) {
    return '起動に失敗しました。停止しています。$reason';
  }

  @override
  String phoneStartupTokenTimeout(String seconds) {
    return 'エンジンが $seconds 秒以内に起動しませんでした。ログを確認してください';
  }

  @override
  String get phoneStartupPortNotReady => 'エンジンは起動しましたが接続できません。ログを確認してください';

  @override
  String get stateDiagnosticsSubject => 'DSH Go 診断パッケージ';

  @override
  String get stateStoragePermission => 'ストレージ権限がないため「ダウンロード」に保存できません';

  @override
  String get stateDiagnosticsStorageFull => '空き容量が不足しているため診断パッケージを作成できませんでした';

  @override
  String get stateDiagnosticsExportFailed => '診断パッケージをエクスポートできませんでした';

  @override
  String get stateForumUnreachable => 'フォーラムに接続できませんでした';

  @override
  String get stateSignInExpired => 'ログインの有効期限が切れました。再度ログインしてください';

  @override
  String get stateForbidden => '権限がありません';

  @override
  String get stateForumContentMissing => 'コンテンツが存在しないか削除されています';

  @override
  String get stateTooManyActions => '操作が多すぎます。しばらくしてから再試行してください';

  @override
  String get stateForumSendFailed => '送信できませんでした';

  @override
  String get stateForumServerError => 'フォーラムで一時的な問題が発生しています';

  @override
  String get stateBrowserOpenFailed => 'ブラウザを開けませんでした';

  @override
  String get stateSignInStartFailed => 'ログインを開始できませんでした';

  @override
  String get stateSignInIncompleteRetry => 'ログインが完了しませんでした。もう一度お試しください';

  @override
  String get statePluginLabel => 'プラグイン';

  @override
  String get stateConfigLabel => '設定';

  @override
  String get stateConfigShare => '設定共有';

  @override
  String get stateShareCode => '共有コード';

  @override
  String get stateCopyShareCodeFirst => '先に共有画面で共有コードをコピーしてください';

  @override
  String get stateFileOpenFailed => 'このファイルを開けませんでした';

  @override
  String get stateLinkOpenFailed => 'このリンクを開けませんでした';

  @override
  String get stateAlertPublicDone => 'ターンが完了しました';

  @override
  String get stateAlertPublicFailed => 'ターンでエラーが発生しました';

  @override
  String get stateAlertPublicStopped => 'ターンが停止しました';

  @override
  String get stateAlertPublicApproval => '承認待ちのステップがあります';

  @override
  String get stateAlertPublicQuestion => '回答待ちの質問があります';

  @override
  String get stateAlertTurnDone => 'このターンは完了しました';

  @override
  String get stateAlertOutputLimit => '終了 · 1回あたりの出力長上限に到達';

  @override
  String get stateAlertTurnBlocked => 'このターンはブロックされました';

  @override
  String get stateAlertEngineRestarted => '中断 · このターンは正常に終了しませんでした';

  @override
  String get stateAlertMissingKey => 'エラー · APIキーが未設定です';

  @override
  String get stateAlertTurnFailed => 'このターンでエラーが発生しました';

  @override
  String get stateRunCommand => 'コマンドを実行';

  @override
  String get stateWriteFile => 'ファイルに書き込み';

  @override
  String get stateEditFile => 'ファイルを編集';

  @override
  String get stateOpenPage => 'ウェブページを開く';

  @override
  String get stateWebSearch => 'ウェブ検索';

  @override
  String get stateAlertQuestion => '質問があります';

  @override
  String get stateSizeSmall => '小';

  @override
  String get stateSizeStandard => '標準';

  @override
  String get stateSizeLarge => '大';

  @override
  String get stateSizeCustom => 'カスタム';

  @override
  String get statePetDone => '完了しました';

  @override
  String get statePetFailed => 'エラーが発生しました';

  @override
  String get statePhoneNotReady => 'スマホ操作モジュールが準備できていません';

  @override
  String get stateBackgroundRestricted => 'バックグラウンド通信がシステムにより制限されています';

  @override
  String get stateBackgroundFinish => 'バックグラウンドでもチャットを完了できるようにする';

  @override
  String get stateDeepSeekAccount => 'DeepSeekアカウント';

  @override
  String get stateAccountUnreachable => 'DeepSeekに接続できません';

  @override
  String get stateAccountUnavailable => '現在DeepSeekにログインできません';

  @override
  String get stateSignInIncomplete => 'ログインが完了しませんでした';

  @override
  String get stateSignInTimeout => 'ログインがタイムアウトしました';

  @override
  String get stateSignInSaveFailed => 'ログイン情報を保存できませんでした';

  @override
  String get stateEngineNotReady => 'エンジンの準備ができていません';

  @override
  String get stateSignInInterrupted => 'ログインが中断されました';

  @override
  String get stateAccountUnsupported => '現在のエンジンはアカウントログインに対応していません';

  @override
  String get stateCheckPhoneNetwork => '端末のネットワークを確認して再試行してください';

  @override
  String get stateServiceUnavailableRetry => 'サービスが一時的に利用できません。しばらくしてから再試行してください';

  @override
  String get stateAuthorizationFailed => '認証に失敗しました。もう一度ログインしてください';

  @override
  String get stateAuthorizationExpired => '認証ページの有効期限が切れました。もう一度ログインしてください';

  @override
  String get stateRestartEngineRetry => '「エンジン」画面で再起動してからお試しください';

  @override
  String get stateEngineStartingRetry => 'エンジンを起動中です。しばらくしてから再試行してください';

  @override
  String get stateEngineDisconnectedSignIn => 'エンジンとの接続が切れました。もう一度ログインしてください';

  @override
  String get stateUpdateRuntimeOrKey => '実行環境を更新するか、APIキーを使用してください';

  @override
  String get stateEngineDisconnected => 'エンジン未接続';

  @override
  String get stateAgentError => 'エラー';

  @override
  String get stateNotRunning => '停止中';

  @override
  String get stateAgentOneShot => '単発';

  @override
  String get stateAgentContinuable => '継続可能';

  @override
  String get stateAgentExternal => '外部タスク';

  @override
  String get stateSubagent => 'サブエージェント';

  @override
  String get stateParentChat => '親チャット';

  @override
  String get statePreparing => '準備中';

  @override
  String get stateIconMist => 'ミストブルー';

  @override
  String get stateIconNight => 'ナイトフォール';

  @override
  String get stateIconFrost => 'フロストホワイト';

  @override
  String get stateIconInk => 'インク';

  @override
  String get stateAppDisclaimer => 'DeepSeek Harnessベース · DeepSeek非公式アプリ';

  @override
  String get stateWallpaper => '壁紙';

  @override
  String get stateFileMissing => 'ファイルが見つかりません。削除または移動された可能性があります';

  @override
  String get stateFileNoApp => 'この種類のファイルを開けるアプリがこの端末にありません';

  @override
  String get stateFileConnectionLimit => 'ファイルが大きすぎるため、この接続では転送できません';

  @override
  String get stateFileReadUnsupported => 'この接続はファイルの読み取りに対応していません';

  @override
  String get stateArtifactImage => '画像';

  @override
  String get stateArtifactDocument => 'ドキュメント';

  @override
  String get stateArtifactSheet => 'スプレッドシート';

  @override
  String get stateArtifactSlides => 'プレゼンテーション';

  @override
  String get stateArtifactArchive => 'アーカイブ';

  @override
  String get stateArtifactAudio => '音声';

  @override
  String get stateArtifactVideo => '動画';

  @override
  String get stateArtifactWeb => 'ウェブページ';

  @override
  String get stateArtifactText => 'テキスト';

  @override
  String get stateArtifactFile => 'ファイル';

  @override
  String get statePrivateKeyTooLarge => 'ファイルが大きすぎるため秘密鍵ではないようです';

  @override
  String get stateBotTeamBusy => '別のDSHがこのチームを使用中です';

  @override
  String get stateBotOperationFailed => '操作を完了できませんでした。もう一度お試しください';

  @override
  String get stateBotMissing => 'このホストにはDS Botがありません';

  @override
  String get stateHostAuthFailed => 'ホストの認証に失敗しました';

  @override
  String get stateUnexpectedError => '問題が発生しました';

  @override
  String get stateGroupChat => 'グループチャット';

  @override
  String get stateBotNewMessage => 'Botに新しいメッセージがあります';

  @override
  String get stateChatSubagentOwned => 'このセッションはサブエージェントが管理しています。親セッションから操作してください。';

  @override
  String get stateChatAgentBusy => 'AIが処理中です。しばらくしてから再試行してください';

  @override
  String get stateChatWriterHeld => '別の DSH がこのチャットを使用中です。完了後にそちらで閉じてから再試行してください。';

  @override
  String get stateChatSubagentModelUnavailable => '現在、サブエージェントのモデルを変更できません';

  @override
  String get stateChatSubagentModelUnconfirmed => 'モデルが変更された可能性があります。サブエージェントのチャットを開き直して確認してください';

  @override
  String get stateChatModelUnavailable => 'このモデルは現在利用できません';

  @override
  String get stateChatAttachmentInvalid => 'この添付ファイルは送信できません';

  @override
  String get stateChatForkUnavailable => 'ここからはフォークできません';

  @override
  String get stateChatPresetBroken => '現在のプリセットで読み込めなかったプラグインがあります';

  @override
  String get stateChatPresetMissing => '現在のプリセットが見つかりません';

  @override
  String stateChatPresetGone(String preset) {
    return 'プリセット「$preset」が見つかりません。プラグインが削除されたか、互換性がない可能性があります';
  }

  @override
  String get stateChatImagesTooLarge => '画像サイズが大きすぎます。枚数を減らして送信してください';

  @override
  String get stateChatSyncInterrupted => 'チャットの同期が中断されました';

  @override
  String get stateChatSynchronizing => 'チャットを同期中';

  @override
  String get stateChatSyncRetry => '再同期';

  @override
  String stateChatSyncReceiving(int received, int total) {
    return 'チャットを受信中 · $received/$total ブロック';
  }

  @override
  String get stateChatSyncPreparing => 'チャットを準備中';

  @override
  String get stateChatSyncCancelled => '同期をキャンセルしました。再同期すると最初からになります。';

  @override
  String stateChatSyncRetrying(int attempt) {
    return '同期を再試行中 · $attempt 回目';
  }

  @override
  String get stateChatSyncSlow => '接続が遅いため、次のブロックを待っています。';

  @override
  String get stateChatSyncRequired => 'チャットがまだ同期されていません。再同期してからお試しください';

  @override
  String get stateChatAutoApproveFailed => '自動許可に失敗しました';

  @override
  String get stateCommandMissing => 'このコマンドは存在しません';

  @override
  String get stateCommandFailed => 'コマンドを実行できませんでした';

  @override
  String get stateChatStopSteered => 'このターンを停止できなかったため、割り込み指示として送信しました';

  @override
  String get stateChatTextOnlyModel => 'モデルが画像対応に設定されていないため、ファイルとして送信しました。モデルを変えるか、入力を「テキストと画像」にしてください';

  @override
  String get stateAttachmentUploadFailed => '添付ファイルのアップロードに失敗しました';

  @override
  String get stateChatImageModelRequired => 'モデルが画像対応に設定されていません。モデルを変えるか、入力を「テキストと画像」にしてください';

  @override
  String get stateChatSendUnconfirmed => 'タイムアウトしましたが、届いている可能性があります。再送前にチャットを確認してください。';

  @override
  String get stateSendFailed => '送信に失敗しました';

  @override
  String get stateChatStopFailed => '停止できませんでした。もう一度お試しください';

  @override
  String get stateChatTurnEnded => 'このターンは終了したため、メッセージは新しいターンとして送信されます';

  @override
  String get stateChatSteerFailed => '割り込み指示の送信に失敗しました';

  @override
  String get stateChatUndoTooLate => 'AIがすでにこのメッセージを読み込んだため取り消せません';

  @override
  String get stateChatUndoFailed => '取り消しに失敗しました';

  @override
  String get stateChatApprovalFailed => '承認の送信に失敗しました';

  @override
  String get stateChatAnswerFailed => '回答の送信に失敗しました';

  @override
  String get stateChatModelSwitchFailed => 'モデルの切り替えに失敗しました';

  @override
  String get stateChatHistoryFailed => '履歴の読み込みに失敗しました';

  @override
  String get stateChatBranchLastReply => '完了したターンの最後の返信からのみフォークできます';

  @override
  String get stateChatBranchFailed => 'フォークに失敗しました';

  @override
  String get stateChatEarlierHistoryFailed => '過去の履歴を読み込めませんでした';

  @override
  String get stateChatNoEarlierHistory => 'この操作には以前の履歴が必要ですが、取得できません';

  @override
  String get stateCommandNewDescription => '新しいチャットを開始';

  @override
  String get stateModelLabel => 'モデル';

  @override
  String get stateCommandModelDescription => 'モデルと思考の深さを切り替え';

  @override
  String get stateCommandExportLabel => 'ログ出力';

  @override
  String get stateCommandExportDescription => 'このチャットの全履歴をZIPにまとめ、共有または「ダウンロード」に保存';

  @override
  String get stateAllFeatures => 'すべての機能';

  @override
  String get stateCommandFeaturesDescription => 'DSH Webの各機能へのショートカット';

  @override
  String get stateCompactLabel => '圧縮';

  @override
  String get stateCommandCompactDescription => 'ここまでの会話を圧縮してコンテキストを空ける';

  @override
  String get statePermissionLabel => '権限';

  @override
  String get stateCommandPermissionDescription => '権限プリセット（サンドボックスと承認ポリシー）を切り替え';

  @override
  String get stateCommandPermissionHint => '<プリセット名>';

  @override
  String get statePlanLabel => 'プラン';

  @override
  String get stateCommandPlanDescription => 'プランモードに入る／終了する';

  @override
  String get stateGoalLabel => 'ゴール';

  @override
  String get stateCommandGoalDescription => '長時間タスクのゴールを設定または表示';

  @override
  String get stateFeedbackLabel => 'フィードバック';

  @override
  String get stateCommandFeedbackDescription => 'このチャットに関するフィードバックを送信';

  @override
  String get stateCommandFeedbackHint => '<内容>';

  @override
  String get stateShareFileTooLarge => 'サイズが大きすぎるため追加されなかったファイルがあります';

  @override
  String get stateShareFileUnreadable => '読み込めなかったファイルがあります';

  @override
  String get stateShareImagesOnly => 'このホストには画像のみ送信できます';

  @override
  String get stateComposerInserted => '入力欄に追加しました';

  @override
  String get stateCordisPending => '承認待ち';

  @override
  String get stateCordisStarting => '起動中';

  @override
  String get stateCordisRunFailed => '実行失敗';

  @override
  String get stateCordisNoApproval => '実行許可が得られませんでした';

  @override
  String get stateCordisBackendFailed => 'バックエンド部分を起動できませんでした';

  @override
  String get stateCordisClientLoadFailed => 'UIを読み込めませんでした';

  @override
  String get stateCordisRenderFailed => 'UIの表示中にエラーが発生しました';

  @override
  String get stateCordisFailed => '実行できませんでした';

  @override
  String get stateDrawerAll => 'すべて';

  @override
  String get stateDrawerUnread => '未読';

  @override
  String get stateDrawerToday => '今日';

  @override
  String get stateDrawerThisWeek => '今週';

  @override
  String get stateDrawerEarlier => 'それ以前';

  @override
  String get stateEngineAuthFailed => 'エンジンの認証に失敗しました';

  @override
  String get stateChatMissing => 'このチャットはもう存在しません';

  @override
  String get stateChatFormatUnsupported => '現在のエンジンはこのチャット形式に非対応です。診断パッケージを出力して確認してください';

  @override
  String get stateEngineUnsupported => '現在のエンジンバージョンでは非対応です';

  @override
  String get stateEngineServiceUnavailable => 'エンジンサービスの準備ができていません。ログを確認するか診断パッケージを出力してください';

  @override
  String get stateEngineOperationUnavailable => '現在エンジンはこの操作を実行できません。ログを確認してください';

  @override
  String get stateSettingsRefreshed => '別の場所で変更されたため更新しました';

  @override
  String get stateCredentialFromEnvironment => 'このキーはエンジンの起動環境から提供されており、ここでは変更できません';

  @override
  String get stateSettingsFromFile => '設定ファイルで固定';

  @override
  String get stateSettingsInteger => '整数を入力してください';

  @override
  String get stateSettingsInvalidFormat => '形式が正しくありません';

  @override
  String get stateSettingsReadOnly => 'エンジン設定は読み取り専用です';

  @override
  String get statePluginDisabled => 'プラグインは無効です';

  @override
  String get stateSettingsRestartRequired => 'この項目を変更するにはエンジンの再起動が必要です';

  @override
  String get stateSettingsInvalidValue => '値が不正です';

  @override
  String get stateSettingsRejected => 'エンジンがこの値を受け付けませんでした';

  @override
  String get stateInventoryEnabled => '有効';

  @override
  String get stateInventoryDisabled => '無効';

  @override
  String get stateLoading => '読み込み中';

  @override
  String get stateInventoryWaiting => '依存関係待ち';

  @override
  String get stateInventoryConditional => '条件付き有効';

  @override
  String get stateBundleBuiltIn => 'DSH組み込み';

  @override
  String get stateBundleHeadless => 'ヘッドレス実行';

  @override
  String get stateConfigFile => '設定ファイル';

  @override
  String get stateGoalEmpty => 'ゴールは空にできません';

  @override
  String get stateGoalPauseFailed => '一時停止できませんでした';

  @override
  String get stateGoalResumeFailed => '再開できませんでした';

  @override
  String get stateGoalClearOffline => 'クリアできませんでした：エンジンに接続できません';

  @override
  String get stateGoalClearFailed => 'クリアできませんでした';

  @override
  String get stateGoalStale => 'ゴールが更新されました。もう一度お試しください';

  @override
  String get stateGoalMissing => 'ゴールはもう存在しません';

  @override
  String get stateGoalChatNotReady => 'チャットの準備ができていません。しばらくしてから再試行してください';

  @override
  String get stateGoalTurnsExhausted => '残りターンがありません';

  @override
  String get stateGoalStateChanged => 'ゴールの状態が変わりました';

  @override
  String get stateSshHost => 'SSHホスト';

  @override
  String get stateHostBrowserFailed => 'ブラウザを開けませんでした。ログインリンクをコピーして手動で開いてください。';

  @override
  String get stateSignInFailed => 'ログインできませんでした';

  @override
  String get stateMarketTooLarge => 'プラグインカタログが大きすぎるためダウンロードを中止しました';

  @override
  String get stateMarketUnreachable => 'プラグインカタログに接続できませんでした';

  @override
  String get stateMarketInsecure => 'プラグインカタログと安全な接続を確立できませんでした';

  @override
  String get stateMarketTimeout => 'プラグインカタログの読み込みがタイムアウトしました';

  @override
  String get stateMarketInterrupted => 'プラグインカタログのダウンロードが中断されました';

  @override
  String get stateRegistryDefault => 'デフォルトレジストリ';

  @override
  String get stateRegistryNpm => 'npm公式レジストリ';

  @override
  String get stateRegistryMirror => 'npmmirrorミラー';

  @override
  String get statePluginIncompatible => 'このプラグインは現在のDSHバージョンに対応していません。';

  @override
  String get statePluginInstallCancelled => 'インストールをキャンセルしました';

  @override
  String get statePluginNoChanges => '何も変更されませんでした';

  @override
  String get statePluginIncompatibleTitle => '現在のDSHと非互換';

  @override
  String get statePluginNetworkFailed => 'ネットワークに接続できません';

  @override
  String get statePluginSourceUnreachable => 'プラグインのソースサイトに接続できません';

  @override
  String get statePluginDownloadTimeout => 'ダウンロードがタイムアウトしました';

  @override
  String get statePluginRegistryUnavailable => 'レジストリが応答していません';

  @override
  String get statePluginPnpmMissing => 'pnpmが見つかりません';

  @override
  String get statePluginPhonePnpmMissing => 'この端末にpnpmがありません';

  @override
  String get statePluginHostPnpmMissing => 'このホストにpnpmがありません';

  @override
  String get statePluginNotFound => 'このプラグインが見つかりません';

  @override
  String get statePluginPackageMissing => 'レジストリにこのパッケージがありません';

  @override
  String get statePluginTooNew => 'バージョンが新しすぎます';

  @override
  String get statePluginWaitForRelease => '公開から24時間経過後にインストールできます';

  @override
  String get statePluginVersionMissing => 'このバージョンが見つかりません';

  @override
  String get statePluginRegistryVersionMissing => 'レジストリにまだこのバージョンがありません';

  @override
  String get stateDeviceStorageFull => '端末の空き容量が不足しています';

  @override
  String get statePluginNoWritePermission => '書き込み権限がありません';

  @override
  String get statePluginConfigReadOnly => 'エンジン設定ディレクトリに書き込めません';

  @override
  String get statePluginIntegrityFailed => 'ファイルの整合性検証に失敗しました';

  @override
  String get statePluginDownloadIncomplete => 'ダウンロードしたファイルが不完全です';

  @override
  String get statePluginBuildScripts => 'ビルドスクリプトの実行が必要です';

  @override
  String get statePluginBuildApproval => 'ビルドスクリプトの承認待ち';

  @override
  String get statePluginAlreadyInstalled => 'すでにインストール済みです';

  @override
  String get statePluginUninstallFirst => 'バージョンを変更するには先にアンインストールしてください';

  @override
  String get statePluginInvalid => 'DSHプラグインではありません';

  @override
  String get statePluginNoEntry => 'このパッケージにプラグインのエントリーがないため、インストールを取り消しました';

  @override
  String get statePluginInUse => 'プラグインは使用中です';

  @override
  String get statePluginHasDependents => '他のプラグインがこれに依存しています';

  @override
  String get statePluginManagedElsewhere => 'ここでは変更できません';

  @override
  String get statePluginEngineManaged => 'このプラグインはエンジン側で管理されています';

  @override
  String get statePluginAuthorizationExpired => '認可の有効期限が切れました';

  @override
  String get statePluginBuildChanged => 'ビルドスクリプトが変更されたため再インストールが必要です';

  @override
  String get statePluginInvalidAddress => 'インストールURLが無効です';

  @override
  String get statePluginCatalogInvalidAddress => 'プラグインカタログのインストールURLが不正です';

  @override
  String get statePluginOperationIncomplete => '操作が完了しませんでした';

  @override
  String get statePluginRemoteForbidden => 'このホストはリモートインストールを許可していません';

  @override
  String get statePluginRelayToggleOnly => 'リレー接続ではプラグインのオン／オフ切替のみ可能です';

  @override
  String get statePluginManagementUnsupported => 'ホストがプラグイン管理に対応していません';

  @override
  String get statePluginEngineUnsupported => '現在のエンジンはプラグイン管理に対応していません';

  @override
  String get statePluginResultMissing => 'インストール結果を取得できませんでした';

  @override
  String get statePluginResultPending => 'インストール結果の確認待ち';

  @override
  String get statePluginDisconnected => '接続が切れました';

  @override
  String get statePluginQueued => '待機中';

  @override
  String get statePluginRemoving => '旧バージョンをアンインストール中';

  @override
  String get statePluginInstalling => 'ダウンロードしてインストール中';

  @override
  String get statePluginApplying => '有効化中';

  @override
  String get statePluginCancelling => 'キャンセル中';

  @override
  String get statePluginInstalledRestart => 'インストール済み（再起動後に反映）';

  @override
  String get statePluginInstallFailed => 'インストールに失敗しました';

  @override
  String get statePluginConnectFirst => '接続するとプラグインをインストールできます';

  @override
  String get stateProviderOpenAi => 'OpenAI互換';

  @override
  String get stateProviderAnthropic => 'Anthropic互換';

  @override
  String get stateProviderUrlRequired => 'Base URLを入力してください';

  @override
  String get stateProviderUrlInvalid => 'http:// または https:// で始まる完全なURLを入力してください';

  @override
  String get stateProviderUrlSuffix => '? や # 以降の部分を取り除いてください';

  @override
  String get stateProviderKeyRequired => 'APIキーを入力してください';

  @override
  String get stateProviderKeyOnly => '変数名は含めずキー本体のみ貼り付けてください';

  @override
  String get stateProviderKeyQuotes => '前後の引用符を取り除いてください';

  @override
  String get stateProviderKeyInvalid => 'キーに無効な文字が含まれています';

  @override
  String get stateProviderModelRequired => 'モデルIDを入力してください';

  @override
  String get stateProviderModelSpaces => 'モデルIDにスペースは含められません';

  @override
  String get stateProviderAlreadyAdded => 'すでに追加済みです';

  @override
  String get stateProviderConflict => 'プロバイダが変更されました。戻ってから再試行してください';

  @override
  String get stateProviderUnsupported => '現在のエンジンバージョンではこの操作に対応していません';

  @override
  String get stateProviderKeyRejected => 'APIキーが無効か権限がありません';

  @override
  String get stateProviderModelsMissing => 'モデル一覧が見つかりません。Base URLを確認するか、手動で追加してください';

  @override
  String get stateProviderRateLimited => 'リクエストが多すぎます。しばらくしてから再試行してください';

  @override
  String get stateProviderResponseTooLarge => '応答が大きすぎます';

  @override
  String get stateProviderUnreachable => 'このアドレスに接続できません。Base URLとネットワークを確認してください';

  @override
  String get stateProviderModelsUnreadable => 'モデル一覧を読み取れませんでした。Base URLを確認してください';

  @override
  String get stateProviderManualModels => 'このプロトコルはモデル一覧取得に対応していません。手動で追加してください';

  @override
  String get stateProviderConfigRejected => 'エンジンがこの設定を拒否しました。プロトコルとモデルを確認してください';

  @override
  String get stateProviderOffline => 'エンジンに接続できません';

  @override
  String get stateSafeStartupFailed => '起動に失敗';

  @override
  String get stateSafeCrashedEarly => '起動直後にクラッシュ';

  @override
  String get stateSafeCrashedLate => '実行中にクラッシュ';

  @override
  String get stateSafeKilled => 'システムにより終了';

  @override
  String get stateSafeManualEntry => '手動でセーフモードに入りました';

  @override
  String get stateScheduleNotCreated => 'チャットは終了しましたが自動化タスクは作成されませんでした';

  @override
  String get stateScheduleChatFailed => 'チャットでエラーが発生しました';

  @override
  String get stateScheduleResultPending => '結果をまだ待機中です';

  @override
  String get statePlanPending => 'プラン確認待ち';

  @override
  String get stateQuestionPending => '回答待ち';

  @override
  String get stateExportRelayUnsupported => 'リレー接続ではエクスポートにまだ対応していません';

  @override
  String get stateExportChatMissing => 'このチャットが見つかりませんでした';

  @override
  String get stateExportFailed => 'エクスポートできませんでした';

  @override
  String get stateSubscriptionUnsupported => '現在のエンジンはサブスクリプションログインに対応していません';

  @override
  String get stateSubscriptionAccessPolicy => 'このワークスペースでは認証が許可されていません。管理者に ChatGPT の外部アプリ設定を確認してもらってください。';

  @override
  String get stateSubscriptionUnreachable => 'ログインサービスに接続できません。ネットワークを確認して再試行してください';

  @override
  String get stateSubscriptionSignInFailed => 'ログインを完了できませんでした。もう一度お試しください';

  @override
  String get stateSubscriptionTimeout => 'リクエストがタイムアウトしました。ネットワークを確認して再試行してください';

  @override
  String get stateSubscriptionDisconnected => 'エンジンとの接続が切れました。しばらくしてから再試行してください';

  @override
  String get stateTerminalLimit => 'ターミナル数が上限に達しました';

  @override
  String get stateTerminalStartFailed => 'ターミナルを起動できませんでした';

  @override
  String get stateTerminalDisabledOnHost => 'リモートターミナルがオフです。PCのRemote設定で「ターミナル」をオンにしてください';

  @override
  String get stateTileDuotone => 'デュオトーン';

  @override
  String get stateTileGeometric => 'ジオメトリック';

  @override
  String get stateTileGlassy => 'グラス';

  @override
  String get stateUiNative => 'ネイティブ';

  @override
  String get stateDefaultWorkspace => 'デフォルトワークスペース';

  @override
  String stateDiagnosticsSaved(String where) {
    return '$where に保存しました';
  }

  @override
  String get stateDownloadsPrefix => 'ダウンロード/';

  @override
  String stateSharePluginCount(int count) {
    return '$count個のプラグイン';
  }

  @override
  String stateShareSkillCount(int count) {
    return '$count個のスキル';
  }

  @override
  String stateShareSettingCount(int count) {
    return '$count組の設定';
  }

  @override
  String stateAlertCompletedReply(String reply) {
    return '完了 · $reply';
  }

  @override
  String stateAlertErrorDetail(String detail) {
    return 'エラー · $detail';
  }

  @override
  String stateAlertUseTool(String name) {
    return 'ツール $name を使用';
  }

  @override
  String stateAlertApprovalAction(String action) {
    return '承認待ち：$action';
  }

  @override
  String stateAlertApprovalReason(String action, String reason) {
    return '承認待ち：$action · $reason';
  }

  @override
  String stateAlertQuestions(String question, int count) {
    return '質問：$question（全$count件）';
  }

  @override
  String stateAlertQuestionText(String question) {
    return '質問：$question';
  }

  @override
  String statePetChatsDone(int count) {
    return '$count件のチャットが完了しました';
  }

  @override
  String statePetChatsFailed(int count) {
    return '$count件のチャットでエラーが発生しました';
  }

  @override
  String statePetChatsApproval(int count) {
    return '$count件のチャットが承認待ちです';
  }

  @override
  String statePetChatsQuestion(int count) {
    return '$count件のチャットが回答待ちです';
  }

  @override
  String stateAttachmentEmpty(String name) {
    return '「$name」は空のファイルです';
  }

  @override
  String stateAttachmentImageLimit(String name) {
    return '画像「$name」が20 MBを超えています';
  }

  @override
  String stateAttachmentFileLimit(String name) {
    return 'ファイル「$name」が200 MBを超えています';
  }

  @override
  String get stateAttachmentTotalLimit => '添付ファイルの合計サイズが400 MBを超えています';

  @override
  String stateBotFinished(String name) {
    return '$name の作業が完了しました';
  }

  @override
  String stateBotQuestion(String name, String text) {
    return '$name からの質問：$text';
  }

  @override
  String stateBotApproval(String name, String text) {
    return '$name が承認を求めています：$text';
  }

  @override
  String get stateCommandPlanHint => '[off | 要望]';

  @override
  String get stateCommandGoalHint => '[ゴール | clear | pause | resume]';

  @override
  String stateShareReadFailed(String name) {
    return '「$name」を読み込めませんでした';
  }

  @override
  String stateShareAttachmentLimit(int count) {
    return '1メッセージあたり最大$count件まで添付できます。複数のメッセージに分けてください。';
  }

  @override
  String stateShareNamedFileTooLarge(String name) {
    return '「$name」は大きすぎるため追加されませんでした';
  }

  @override
  String stateShareTextTruncated(int count) {
    return '文字が長すぎるため先頭$count文字のみ保持しました';
  }

  @override
  String stateSettingsMinimum(String bound) {
    return '$bound 以上にしてください';
  }

  @override
  String stateSettingsMaximum(String bound) {
    return '$bound 以下にしてください';
  }

  @override
  String stateSettingsMultiple(String bound) {
    return '$bound の倍数にしてください';
  }

  @override
  String stateSettingsMinLength(int count) {
    return '$count文字以上';
  }

  @override
  String stateSettingsMaxLength(int count) {
    return '$count文字以内';
  }

  @override
  String stateEngineHttpRejected(int status) {
    return 'エンジンがリクエストを拒否しました（$status）';
  }

  @override
  String stateGoalActionOffline(String action) {
    return '$action：エンジンに接続できません';
  }

  @override
  String stateHostRemoteLabel(String name) {
    return '$name · リモート';
  }

  @override
  String stateMarketHttpError(int status) {
    return 'プラグインカタログを開けませんでした（HTTP $status）';
  }

  @override
  String statePluginRuntimeIncompatible(String version) {
    return 'このプラグインは現在のDSHバージョン（$version）に対応していません。';
  }

  @override
  String statePluginRequiredVersion(String wanted, String current) {
    return 'このプラグインにはDSH $wanted が必要です（現在：$current）。';
  }

  @override
  String get statePluginRegistryUnreachable => 'レジストリに接続できませんでした';

  @override
  String statePluginNamedRegistryUnreachable(String registry) {
    return 'レジストリ（$registry）に接続できませんでした';
  }

  @override
  String statePluginBuildsPending(String builds) {
    return '承認待ち：$builds';
  }

  @override
  String statePluginRegistryProgress(String registry, int attempt, int attempts) {
    return '「$registry」からダウンロード中（$attempt/$attempts番目のレジストリ）';
  }

  @override
  String stateProviderServiceUnavailable(int status) {
    return 'サービスが一時的に利用できません（$status）';
  }

  @override
  String stateProviderServiceStatus(int status) {
    return 'サービスから $status が返されました';
  }

  @override
  String stateProviderKeySaveFailed(String reason) {
    return 'プロバイダは保存しましたがキーの保存に失敗しました：$reason';
  }

  @override
  String stateSafeSuspectPlugins(String what, String plugins) {
    return '$what、疑わしいプラグイン：$plugins';
  }

  @override
  String stateSafePreflightFailed(String what, String checks) {
    return '$what、起動チェックに失敗：$checks';
  }

  @override
  String get stateListSeparator => '、';

  @override
  String stateSafeRepairPrompt(String what) {
    return 'DSHの通常モードで問題が発生しました（$what）。「セーフモード」の手順に従って原因を調査し、まず元に戻せる方法でWeb設定を修復してください。修復後 dsh-app-plugins trial で起動検証を行い、変更した内容を教えてください。';
  }

  @override
  String stateScheduleCreatePrompt(String title, String rule, String args) {
    return '自動化タスク「$title」（$rule）を作成してください。\nschedule_create を1回だけ、以下の引数をそのまま使って呼び出してください。タスク内容は今すぐ実行しないでください。\n\n```json\n$args\n```';
  }

  @override
  String stateActionReason(String action, String reason) {
    return '$action：$reason';
  }

  @override
  String stateAlertPreviewRun(String value) {
    return '実行：$value';
  }

  @override
  String stateAlertPreviewWrite(String value) {
    return '書き込み：$value';
  }

  @override
  String stateAlertPreviewEdit(String value) {
    return '編集：$value';
  }

  @override
  String stateAlertPreviewOpen(String value) {
    return '開く：$value';
  }

  @override
  String stateAlertPreviewUse(String value) {
    return 'ツール使用：$value';
  }

  @override
  String get stateUiWeb => 'Web';

  @override
  String statePluginRegistryProgressUnknown(String registry, int attempt) {
    return '「$registry」からダウンロード中（$attempt番目のレジストリ）';
  }

  @override
  String get stateProviderTokenCountInvalid => '数値を入力してください（例：128K）';

  @override
  String get appSlogan => 'いつでもどこでも、思い立ったらGo！';

  @override
  String get statePasteEmpty => 'クリップボードに貼り付け可能なテキストがありません';

  @override
  String get statePasteDenied => '貼り付け権限が許可されませんでした。もう一度「貼り付け」をタップしてください';

  @override
  String get statePasteBusy => '貼り付け確認ダイアログがまだ閉じていません。完了またはキャンセルしてから再試行してください';

  @override
  String get statePasteFailed => 'クリップボードを読み取れませんでした。再試行するか手動で入力してください';

  @override
  String get stateFileOutsideWorkspace => '会話のワークスペース外にあるファイルは読み込めません';

  @override
  String get stateFileAccessDenied => 'ホストがこのファイルへのアクセスを拒否しました';

  @override
  String get stateAttachmentWriteFailed => 'エンジンが添付ファイルを保存できませんでした。ホストの空き容量と書き込み権限を確認してください。';

  @override
  String get stateAttachmentCodecUnavailable => 'エンジンの画像コーデックが利用できません';

  @override
  String get stateForumRefused => 'フォーラムへの接続が拒否されました。時間を置くか、ネットワークを変えてお試しください。';

  @override
  String get stateForumTimedOut => 'フォーラムの応答がタイムアウトしました。時間を置くか、ネットワークを変えてお試しください。';

  @override
  String get stateForumTlsFailed => 'フォーラムとの安全な接続を確立できませんでした。';

  @override
  String get stateCredentialWriteRejected => 'エンジンが認証情報を保存できませんでした。認証情報ファイルと書き込み権限を確認してください。';

  @override
  String get stateMissingProviderCredential => 'API Key が未設定です（MISSING_CREDENTIAL）';

  @override
  String get stateProviderLanUnreachable => 'LAN 内のサービスに接続できません。Base URL、待ち受けアドレス、LAN の権限、VPN を確認してください。';

  @override
  String get stateProviderWriteRejected => 'ホストがプロバイダーを保存できませんでした。モデル、プロトコル、設定フォルダの書き込み権限を確認してください';

  @override
  String get stateProviderKeyServiceAccount => 'API キーを入力してください。サービス アカウントの JSON はホストで設定してください。';

  @override
  String get statePluginStopProfile => '詳細画面でプラグインを無効にし、このホストのエンジンを再起動してから、もう一度お試しください。';

  @override
  String get statePluginPackageMismatch => 'プラグインの依存関係が非互換です';

  @override
  String get statePluginPackageEngine => 'ホストの Node.js または pnpm のバージョンが要件に合いません。詳細を確認してください。';

  @override
  String get statePluginPackagePlatform => 'このホストの OS または CPU に対応していません。別のバージョンかホストをお試しください。';

  @override
  String get statePluginPackagePeers => 'ホストに必要なパッケージがないか、バージョンが一致しません。詳細を確認してください。';

  @override
  String get stateChatCorrupt => 'この会話の履歴が破損しています。削除せずに診断情報を書き出し、新しい会話で続けてください。';

  @override
  String stateChatSyncEta(String time) {
    return '残り約 $time';
  }

  @override
  String get stateChatSyncRestartHint => '再試行すると最初からダウンロードします。';

  @override
  String get stateChatSyncRecent => '最新のメッセージから読み込む';

  @override
  String get systemActionsTitle => 'システム操作';

  @override
  String get systemActionsSubtitle => 'AI にアプリやシステム画面を開かせます（いつでもオフ可能）';

  @override
  String get systemActionsReady => 'オン';

  @override
  String get systemActionsWaitingEngine => 'オン（ローカルエンジンの起動待ち）';

  @override
  String get systemActionsOffScreen => 'オン（DSH Go を画面に戻すと有効）';

  @override
  String get systemActionsConnecting => '接続中';

  @override
  String get systemActionsUnavailable => 'オン（一時的に接続不可・再試行中）';

  @override
  String get systemActionsUnsupported => 'このバージョンでは利用できません';

  @override
  String get systemActionsToggleFailed => '保存できませんでした。もう一度お試しください';

  @override
  String get systemActionsRemoteTitle => '現在リモートホストに接続中';

  @override
  String get systemActionsRemoteHint => 'システム操作はローカルエンジンのチャットでのみ動作します';

  @override
  String get systemActionsOnScreenTitle => 'DSH Go が画面に表示されている間のみ動作';

  @override
  String get systemActionsOnScreenBody => '他のアプリを開いたあと、DSH Go に戻るまで AI は待機します。';

  @override
  String get systemActionsCanTitle => 'できること';

  @override
  String get systemActionsCanOpen => 'アプリやリンクを開く';

  @override
  String get systemActionsCanOpenHint => 'アプリは表示名ではなくパッケージ名で指定';

  @override
  String get systemActionsCanPages => 'カレンダー・電話・共有・ナビ';

  @override
  String get systemActionsCanPagesHint => 'システム画面を開き、最終操作はユーザーが確認';

  @override
  String get systemActionsCanSettings => '一部のシステム設定画面';

  @override
  String get systemActionsCanSettingsHint => 'モバイル通信・ディスプレイ・サウンド・NFC・本アプリの通知';

  @override
  String get systemActionsCanNotify => '通知を送る';

  @override
  String get systemActionsCanNotifyHint => '送信しても既読かどうかは分かりません';

  @override
  String get systemActionsCanClipboard => 'クリップボードに書き込む';

  @override
  String get systemActionsCanClipboardHint => '書き込み専用（読み取り不可）';

  @override
  String get systemActionsCanHandoff => 'ユーザーへ引き継ぐ';

  @override
  String get systemActionsCanHandoffHint => 'ログインや認証コードを入力後、「続行」をタップ';

  @override
  String get systemActionsCannotTitle => 'できないこと';

  @override
  String get systemActionsCannotScreen => '画面を見る・他アプリをタップする';

  @override
  String get systemActionsCannotScreenHint => 'システムにより許可されていません';

  @override
  String get systemActionsCannotOther => 'クリップボード読み取り・アプリ名検索・SMS';

  @override
  String get systemActionsCannotOtherHint => 'システムが対応していません。AI がその旨を伝えます';

  @override
  String get systemActionsConfirmTitle => '確認方法';

  @override
  String get systemActionsConfirmValue => '権限に従う';

  @override
  String get systemActionsConfirmHint => '毎回確認します（「フルアクセス」のチャットを除く）';

  @override
  String get systemActionsPermissionNote => '操作のたびに確認します（「フルアクセス」のチャットを除く）。';

  @override
  String get systemActionsLogHint => '実行内容と結果のみ記録し、中身は記録しません';

  @override
  String get systemActionsLogEmptyHint => 'AI が実行したシステム操作がここに記録されます';

  @override
  String get systemActionsOpenedUi => '画面を開きました';

  @override
  String get systemActionsResultUnknown => '結果不明';

  @override
  String get systemActionsNotSupported => '非対応';

  @override
  String get systemActionsNotRun => '未実行';

  @override
  String get systemActionsDisclosureTitle => 'システム操作をオンにする前に';

  @override
  String get systemActionsDisclosureIntro => 'オンにすると、AI がチャットからアプリやシステム画面を開けるようになります。以下をご確認ください：';

  @override
  String get systemActionsDisclosureWhatTitle => 'できること';

  @override
  String get systemActionsDisclosureWhatBody =>
      'アプリ、リンク、カレンダー、電話、共有、ナビの画面を開き、通知の送信やクリップボードへの書き込みをします。アラームやタイマーを設定できる版もあります。';

  @override
  String get systemActionsDisclosureWhenTitle => '実行されるタイミング';

  @override
  String get systemActionsDisclosureWhenBody => 'チャットで必要になり、DSH Go が表示されているときです。毎回確認します（「フルアクセス」のチャットを除く）。';

  @override
  String get systemActionsDisclosureWhoTitle => '結果の送信先';

  @override
  String get systemActionsDisclosureWhoBody => '実行結果はチャットに返され、選択中のモデルへ送信されます。';

  @override
  String get systemActionsDisclosureNeverTitle => '行わないこと';

  @override
  String get systemActionsDisclosureNeverBody => '画面やクリップボードは読まず、他のアプリも操作しません。発信、共有、予定の作成は最後にご自身で確定します。';

  @override
  String get systemActionsDisclosureStopTitle => '停止方法';

  @override
  String get systemActionsDisclosureStopBody => 'いつでもここでオフにできます。引き継ぎ案内で「停止」をタップすることもできます。';

  @override
  String get systemActionsHandoffTitle => 'あなたの操作番です';

  @override
  String get systemActionsHandoffNote => '終わったら DSH Go に戻り「続ける」をタップしてください。他のアプリでの操作は AI から見えません。';

  @override
  String get systemActionsHandoffFailed => '反映されませんでした。案内がまだ表示されている場合はもう一度タップしてください';

  @override
  String get systemActionsResultOpened => '開きました。続きはご自身で行ってください';

  @override
  String get systemActionsResultContinued => '「続ける」をタップしました';

  @override
  String get systemActionsResultNotified => '通知を送信しました';

  @override
  String get systemActionsResultReminder => 'システムに設定しました。時間になると通知します';

  @override
  String get systemActionsResultClipboard => 'テキストをクリップボードに書き込みました。';

  @override
  String get systemActionsResultUnknownDetail => '実行された可能性があります。ご自身で確認してください。自動では再試行しません。';

  @override
  String get systemActionsResultUnsupported => 'HarmonyOS 版ではこの操作に対応していないため、実行されませんでした。';

  @override
  String get systemActionsResultOffScreen => 'DSH Go が画面に表示されていなかったため、実行されませんでした。';

  @override
  String get systemActionsResultUnavailable => 'システム操作がオフか利用できないため、実行していません。「設定 → システム操作」を確認してください。';

  @override
  String get systemActionsResultStopped => '停止しました。';

  @override
  String get systemActionsResultTimeout => 'タイムアウトしたため結果が得られませんでした。';

  @override
  String get systemActionsResultNotRun => '実行されませんでした。';

  @override
  String get catalogSystemActions => 'システム操作';

  @override
  String get catalogSystemActionsSummary => 'アプリやシステム画面を開く';

  @override
  String get searchKwSystemActions => 'スマホ操作,システム操作,アプリを開く,リンクを開く,カレンダー,電話,共有,ナビ,通知,クリップボード,引き継ぎ,アラーム,タイマー';

  @override
  String get tavernTitle => 'タバーン';

  @override
  String get tavernImport => 'インポート';

  @override
  String get tavernEmptyTitle => 'キャラクターがまだいません';

  @override
  String get tavernEmptyMessage => 'キャラクターカードを読み込むか、DeepSeek の会話を引き継ぎましょう';

  @override
  String get tavernContinue => '続ける';

  @override
  String get tavernCharacters => 'キャラクター';

  @override
  String tavernImported(String name) {
    return '「$name」をインポートしました';
  }

  @override
  String get tavernImportLorebook => 'これはロアブックです（キャラクターカードではありません）';

  @override
  String get tavernImportFailed => 'このカードを読み込めませんでした';

  @override
  String get tavernCharacterGone => 'このキャラクターは既に存在しません';

  @override
  String get tavernDeleteCharacter => 'キャラクターを削除';

  @override
  String tavernDeleteCharacterTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get tavernDeleteCharacterMessage => 'このキャラクターとのチャットもすべて削除されます。';

  @override
  String get tavernGreeting => 'オープニング';

  @override
  String tavernGreetingOf(int index, int count) {
    return 'オープニング $index/$count';
  }

  @override
  String get tavernStart => '開始';

  @override
  String get tavernContinueLast => '前回から続ける';

  @override
  String get tavernStartNew => 'このオープニングで新しいチャットを始める';

  @override
  String get tavernChats => 'チャット';

  @override
  String tavernMessageCount(int count) {
    return '$count件のメッセージ';
  }

  @override
  String get tavernCreatorNotes => '作成者メモ';

  @override
  String get tavernDefinition => '設定';

  @override
  String tavernComposerHint(String name) {
    return '$nameに話しかける…';
  }

  @override
  String get tavernReplying => '返信中…';

  @override
  String get tavernReady => '準備完了';

  @override
  String get tavernPreviewStatus => 'プレビュー・サンプル返信';

  @override
  String get tavernRegenerate => '再生成';

  @override
  String get tavernContinueReply => '続きを書く';

  @override
  String get tavernDeleteFrom => 'これ以降を削除';

  @override
  String get tavernPrevious => '前の回答';

  @override
  String get tavernNext => '次の回答';

  @override
  String get tavernErrorNoKey => 'モデルが未設定です。タバーン設定でキーかチャンネルを追加してください';

  @override
  String get tavernKeyMissing => 'モデルが未設定です。DeepSeekキーを入力するか、チャンネルを追加してください';

  @override
  String get tavernKeyMissingAction => '設定する';

  @override
  String get tavernErrorBadKey => 'APIキーが正しくありません。設定を確認してください';

  @override
  String get tavernErrorBusy => 'モデルが混雑しています。しばらくしてから再試行してください';

  @override
  String get tavernErrorNetwork => '接続できません。ネットワークを確認して再試行してください';

  @override
  String get tavernErrorTooLong => 'チャットが長すぎるため、モデルのコンテキスト上限を超えました';

  @override
  String get tavernCutShort => '返信の上限に達しました。続きを書くか、プリセットで上限を上げてください。';

  @override
  String get tavernFiltered => '返信の一部がコンテンツフィルターによりブロックされました。';

  @override
  String get tavernErrorBalance => 'DeepSeekアカウントの残高が不足しています。チャージしてから再試行してください';

  @override
  String get tavernErrorParameters => 'モデルがこのリクエストのパラメータを受け付けませんでした';

  @override
  String tavernErrorParametersDetail(String detail) {
    return 'モデルがこのリクエストのパラメータを受け付けませんでした：$detail';
  }

  @override
  String tavernErrorDetail(String detail) {
    return 'エラーが発生しました：$detail';
  }

  @override
  String get tavernSettings => 'タバーン設定';

  @override
  String get tavernSettingsModel => 'モデル';

  @override
  String get tavernModelFlash => 'Flash';

  @override
  String get tavernModelPro => 'V4 Pro';

  @override
  String get tavernThinking => '思考';

  @override
  String get tavernThinkingSubtitle => '返信する前に考える';

  @override
  String get tavernApiKey => 'DeepSeek APIキー';

  @override
  String get tavernApiKeySet => '設定済み';

  @override
  String get tavernApiKeyMissing => '未設定';

  @override
  String get tavernDeleteChat => 'チャットを削除';

  @override
  String get tavernDeleteChatTitle => 'このチャットを削除しますか？';

  @override
  String get tavernDeleteChatMessage => '削除すると元に戻せません。';

  @override
  String tavernDeleteFromTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'これら$count件のメッセージを削除しますか？',
      one: 'このメッセージを削除しますか？',
    );
    return '$_temp0';
  }

  @override
  String get tavernSwitchedBranch => '別のブランチに切り替えました';

  @override
  String get tavernUndo => '元に戻す';

  @override
  String get tavernSettingsDisplay => '表示';

  @override
  String get tavernPresets => 'プリセット';

  @override
  String get tavernPresetImport => 'プリセットをインポート';

  @override
  String get tavernPresetStDefault => 'SillyTavern デフォルトプリセット';

  @override
  String get tavernPresetStDefaultNote => 'プリセット未選択時に使用';

  @override
  String get tavernPresetDefault => 'デフォルト';

  @override
  String get tavernPresetSetDefault => 'デフォルトに設定';

  @override
  String get tavernPresetUnsetDefault => 'デフォルトを解除';

  @override
  String get tavernPresetExport => 'プリセットをエクスポート';

  @override
  String get tavernPresetDelete => 'プリセットを削除';

  @override
  String tavernPresetDeleteTitle(String name) {
    return 'プリセット「$name」を削除しますか？';
  }

  @override
  String get tavernPresetDeleteMessage => '使用中のチャットはデフォルトプリセットに切り替わります。元に戻せません。';

  @override
  String tavernPresetImported(String name) {
    return '「$name」をインポートしました';
  }

  @override
  String tavernPresetImportedWithIssues(String name, int count) {
    return '「$name」をインポートしました（注記$count件）';
  }

  @override
  String tavernPresetImportFailed(String reason) {
    return 'インポートできませんでした：$reason';
  }

  @override
  String get tavernPresetNotText => 'このファイルはテキストではありません';

  @override
  String get tavernPresetsEmptyMessage => 'SillyTavern のプリセットと dsh-preset-enhance の共有パックに対応';

  @override
  String get tavernPresetEnvelope => '共有パッケージ';

  @override
  String tavernPresetCount(int count) {
    return '$count件';
  }

  @override
  String get tavernRegex => '正規表現';

  @override
  String get tavernRegexImport => '正規表現をインポート';

  @override
  String get tavernRegexOn => 'オン';

  @override
  String get tavernRegexOff => 'オフ';

  @override
  String get tavernRegexEnable => '有効化';

  @override
  String get tavernRegexDisable => '無効化';

  @override
  String get tavernRegexExport => '正規表現をエクスポート';

  @override
  String get tavernRegexDelete => '正規表現を削除';

  @override
  String tavernRegexDeleteTitle(String name) {
    return '正規表現「$name」を削除しますか？';
  }

  @override
  String tavernRegexImported(int count) {
    return '$count件の正規表現をインポートしました';
  }

  @override
  String get tavernRegexIncompatible => 'ここでは実行できないためスキップしました';

  @override
  String get tavernRegexEmpty => 'グローバル正規表現はまだありません';

  @override
  String get tavernRegexEmptyMessage => 'SillyTavernからエクスポートした正規表現JSON（単体またはリスト）をインポートできます。';

  @override
  String get tavernRegexUnnamed => '無題';

  @override
  String tavernRegexCount(int count) {
    return '$count件';
  }

  @override
  String get tavernLorebooks => 'ロアブック';

  @override
  String get tavernLorebookImport => 'ロアブックをインポート';

  @override
  String get tavernLorebookGlobal => 'グローバル';

  @override
  String get tavernLorebookBindGlobal => 'すべてのチャットで有効にする';

  @override
  String get tavernLorebookUnbindGlobal => 'すべてのチャットでの適用を解除';

  @override
  String get tavernLorebookExport => 'ロアブックをエクスポート';

  @override
  String get tavernLorebookDelete => 'ロアブックを削除';

  @override
  String tavernLorebookDeleteTitle(String name) {
    return 'ロアブック「$name」を削除しますか？';
  }

  @override
  String get tavernLorebookDeleteMessage => '関連付けられている場所ではスキップされます。削除すると元に戻せません。';

  @override
  String tavernLorebookImported(String name, int count) {
    return '「$name」をインポートしました（$count件）';
  }

  @override
  String get tavernLorebooksEmpty => '独立したロアブックはまだありません';

  @override
  String get tavernLorebooksEmptyMessage => 'SillyTavernからエクスポートしたロアブックJSONをインポートできます。';

  @override
  String tavernLorebookCount(int count) {
    return '$count冊';
  }

  @override
  String get tavernPresetEdit => 'プリセットを編集';

  @override
  String get tavernPresetParams => 'パラメータ';

  @override
  String get tavernPresetPrompts => 'プロンプト（送信順）';

  @override
  String get tavernPresetMarker => 'プレースホルダー';

  @override
  String get tavernPresetPromptsEmpty => 'プロンプトの順序がないため、SillyTavern の既定順で送信します。';

  @override
  String get tavernReport => 'インポート診断';

  @override
  String get tavernVerdictUsable => '利用可能';

  @override
  String get tavernVerdictPartial => '一部利用可能';

  @override
  String get tavernVerdictPreserve => '保持のみ（未実行）';

  @override
  String tavernReportChecked(String time) {
    return '$time に診断';
  }

  @override
  String get tavernReportStale => 'データ変更済みのため、この診断結果は古い状態です';

  @override
  String get tavernReportRecheck => '再診断';

  @override
  String get tavernReportNone => '未診断';

  @override
  String get tavernReportNoneMessage => '診断機能の追加前にインポートされたデータです。今すぐ診断できます。';

  @override
  String get tavernReportCheckNow => '今すぐ診断';

  @override
  String get tavernReportRender0 => '推奨表示方式：ネイティブ';

  @override
  String get tavernReportRender1 => '推奨表示方式：メッセージ内Webビュー';

  @override
  String get tavernReportRender2 => '推奨表示方式：フルページキャンバス';

  @override
  String get tavernReportCounts => '含まれる要素';

  @override
  String get tavernReportFindings => '未実行または確認が必要な項目';

  @override
  String get tavernReportNoFindings => '確認が必要な項目はありません';

  @override
  String get tavernPresetForChat => 'このチャットのプリセット';

  @override
  String get tavernPresetFollow => 'デフォルトに従う';

  @override
  String tavernPresetFollowDefault(String name) {
    return 'デフォルトに従う（$name）';
  }

  @override
  String get tavernPresetPickerEmpty => '「ライブラリ › プリセット」でインポートすると、このチャット用に別のプリセットを選べます。';

  @override
  String get tavernSectionShelf => '本棚';

  @override
  String get tavernSectionChats => 'チャット';

  @override
  String get tavernSectionLibrary => 'ライブラリ';

  @override
  String get tavernSectionMe => '自分';

  @override
  String get tavernNoChats => 'チャットはまだありません';

  @override
  String get tavernNoChatsMessage => '本棚からキャラクターを選んで、最初の物語を始めましょう。';

  @override
  String get tavernSettingsGeneration => '生成';

  @override
  String get tavernMaxContext => 'コンテキスト上限';

  @override
  String get tavernMaxReply => '返信上限';

  @override
  String get tavernTemperature => '温度';

  @override
  String get tavernGenerationNote => 'コンテキストが長いほど記憶が増え、1ターンの費用も上がります（単位はトークン）。デフォルトプリセットに適用されます。';

  @override
  String get tavernLayout => 'レイアウト';

  @override
  String get tavernLayoutBubble => '吹き出し';

  @override
  String get tavernLayoutNovel => '小説';

  @override
  String get tavernYou => 'あなた';

  @override
  String get tavernSearchHint => 'キャラクター・作成者・タグを検索';

  @override
  String get tavernAllTags => 'すべて';

  @override
  String get tavernNoMatch => '該当するキャラクターがいません';

  @override
  String get tavernLayoutVisualNovel => 'ビジュアルノベル';

  @override
  String get tavernCharacterDetails => 'キャラクター詳細';

  @override
  String get tavernChatLayout => 'このチャットのレイアウト';

  @override
  String get tavernFollowSettings => 'タバーン設定に従う';

  @override
  String get tavernLog => 'バックログ';

  @override
  String get tavernEditCharacter => 'キャラクターを編集';

  @override
  String get tavernNameNeeded => '名前は必須です';

  @override
  String get tavernFieldsBasics => '基本情報';

  @override
  String get tavernFieldNickname => 'ニックネーム';

  @override
  String get tavernFieldNicknameHelp => '入力すると、チャット内でキャラクターがこの名前で呼ばれます';

  @override
  String get tavernFieldTags => 'タグ';

  @override
  String get tavernFieldTagsHelp => 'カンマ区切りで入力';

  @override
  String get tavernFieldCreator => '作成者';

  @override
  String get tavernFieldVersion => 'バージョン';

  @override
  String get tavernFieldDescription => '説明';

  @override
  String get tavernFieldPersonality => '性格';

  @override
  String get tavernFieldScenario => 'シナリオ';

  @override
  String tavernGreetingNumber(int n) {
    return 'オープニング $n';
  }

  @override
  String get tavernFieldGreetingsNote => '新しいチャットは、どのオープニングからでも開始できます。';

  @override
  String get tavernAddGreeting => 'オープニングを追加';

  @override
  String get tavernMoreFields => '詳細フィールド';

  @override
  String get tavernMoreFieldsSubtitle => '会話例・システムプロンプト・履歴後の指示';

  @override
  String get tavernFieldExamples => '会話例';

  @override
  String get tavernFieldExamplesHelp => '各会話例の先頭に <START> 行を入れてください';

  @override
  String get tavernFieldPrompts => 'プロンプト';

  @override
  String get tavernFieldPromptsNote => '入力するとプリセットの該当部分を置き換えます。空欄の場合はプリセットを使用します。';

  @override
  String get tavernFieldSystemPrompt => 'システムプロンプト';

  @override
  String get tavernFieldPostHistory => '履歴後の指示';

  @override
  String get tavernFieldNotesNote => 'カード閲覧者向けのメモです。モデルには送信されません。';

  @override
  String tavernEditKeeps(int count) {
    return 'ほかの $count 項目はここでは編集できず、そのまま保存されます。';
  }

  @override
  String get tavernEditKeepsChats => '保存しても、既存のチャットは変更されません。';

  @override
  String get tavernPersonas => 'ペルソナ';

  @override
  String get tavernPersona => 'ペルソナ';

  @override
  String get tavernPersonaNew => '新しいペルソナ';

  @override
  String get tavernPersonasEmpty => 'ペルソナはまだありません';

  @override
  String get tavernPersonasEmptyMessage => '名前と紹介を書くと、キャラクターがあなたを認識します';

  @override
  String get tavernPersonasNote => '長押しでデフォルト設定または削除ができます';

  @override
  String get tavernPersonaUnsetDefault => 'デフォルトを解除';

  @override
  String get tavernPersonaSetDefault => 'デフォルトペルソナに設定';

  @override
  String tavernPersonaDeleteTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get tavernPersonaDeleteMessage => '使用中のチャットはデフォルトペルソナに切り替わります。既存の内容は残ります。';

  @override
  String get tavernPersonaEdit => 'ペルソナを編集';

  @override
  String get tavernPersonaPickAvatar => 'アイコンを変更';

  @override
  String get tavernPersonaRemoveAvatar => 'アイコンを削除';

  @override
  String get tavernPersonaAvatarFailed => 'この画像は使用できませんでした';

  @override
  String get tavernPersonaNameHint => 'キャラクターからの呼ばれ方';

  @override
  String get tavernPersonaDescriptionHelp => 'あなたの正体・外見・キャラクターとの関係など';

  @override
  String get tavernPersonaDescriptionHint => '例：町に新しく来た医者。口数は少なく、いつも古い革鞄を持ち歩いている。';

  @override
  String get tavernPersonaDefaultSubtitle => '個別にペルソナを選んでいないチャットで使用されます';

  @override
  String get tavernPersonaDelete => 'ペルソナを削除';

  @override
  String get tavernPersonaNone => 'ペルソナなし';

  @override
  String tavernPersonaAs(String name) {
    return '「$name」として';
  }

  @override
  String get tavernPersonaForChat => 'このチャットでのあなた';

  @override
  String get tavernPersonaFollowDefault => 'デフォルトに従う';

  @override
  String get tavernPersonasManage => 'ペルソナを管理';

  @override
  String get tavernSettingsYou => 'あなた';

  @override
  String get tavernDefaultPersona => 'デフォルトペルソナ';

  @override
  String get tavernPersonaNotSet => '未設定';

  @override
  String get tavernLibraryNone => 'なし';

  @override
  String get tavernFieldName => '名前';

  @override
  String get tavernOpenFailed => 'タバーンを開けませんでした';

  @override
  String get tavernOpenFailedMessage => 'タバーンのデータを開けませんでした。再試行するか、アプリを再起動してください。';

  @override
  String get tavernExportPng => 'キャラクターカードをエクスポート（PNG）';

  @override
  String get tavernExportPngSubtitle => 'SillyTavernなどのタバーンにインポート可能';

  @override
  String get tavernExportJson => 'JSONとしてエクスポート';

  @override
  String get tavernExportFailed => 'このカードをエクスポートできませんでした';

  @override
  String get tavernInspectTitle => 'このターンの送信内容';

  @override
  String get tavernInspectMenu => '送信内容を見る';

  @override
  String get tavernInspectLatest => '前回ターンの送信内容';

  @override
  String get tavernInspectNone => '記録がありません';

  @override
  String get tavernInspectNoneMessage => '最初の挨拶や初期のメッセージには記録がありません';

  @override
  String get tavernInspectSummary => '概要';

  @override
  String get tavernInspectKind => '種別';

  @override
  String get tavernTurnSend => '送信';

  @override
  String get tavernTurnImpersonate => '代筆';

  @override
  String get tavernInspectStatus => '結果';

  @override
  String get tavernInspectPreparing => '準備中';

  @override
  String get tavernInspectReady => '送信済み';

  @override
  String get tavernInspectCompleted => '完了';

  @override
  String get tavernInspectFailed => '失敗';

  @override
  String get tavernInspectPrompt => 'プロンプト';

  @override
  String tavernTokens(int count) {
    return '$countトークン';
  }

  @override
  String tavernTokensAbout(int count) {
    return '約$countトークン';
  }

  @override
  String get tavernInspectBudget => 'コンテキスト残り予算';

  @override
  String get tavernInspectUsage => 'モデル報告の使用量';

  @override
  String get tavernInspectNoUsage => '報告なし';

  @override
  String tavernInspectUsageValue(int prompt, int hit, int completion) {
    return '入力 $prompt（キャッシュ $hit）・出力 $completion';
  }

  @override
  String get tavernInspectCost => '推定費用';

  @override
  String get tavernInspectCostPeak => 'DeepSeek公式料金（ピーク時間帯）基準';

  @override
  String get tavernInspectCostOffPeak => 'DeepSeek公式料金（オフピーク時間帯・半額）基準';

  @override
  String tavernInspectSegments(int count) {
    return '送信された$countパート';
  }

  @override
  String get tavernInspectSegmentsNote => '送信順に表示しています。タップで全文を表示、長押しでコピーできます。';

  @override
  String tavernInspectWorld(int count) {
    return 'ロアブック命中 $count件';
  }

  @override
  String tavernInspectWorldKey(String key) {
    return 'キーワード「$key」';
  }

  @override
  String tavernInspectExcluded(int count) {
    return '送信されなかった$countパート';
  }

  @override
  String get tavernExcludeDisabled => '無効';

  @override
  String get tavernExcludeTrigger => 'この生成タイプでは対象外';

  @override
  String get tavernExcludeHidden => 'モデルから非表示';

  @override
  String get tavernExcludeSystem => 'システムメッセージ';

  @override
  String get tavernExcludeHistoryBudget => 'コンテキスト予算超過';

  @override
  String get tavernExcludeExampleBudget => '会話例が予算超過';

  @override
  String get tavernRoleSystem => 'システム';

  @override
  String get tavernRoleUser => 'あなた';

  @override
  String get tavernRoleCharacter => 'キャラクター';

  @override
  String get tavernSourcePreset => 'プリセット';

  @override
  String get tavernSourceCard => 'キャラクターカード';

  @override
  String get tavernSourceWorld => 'ロアブック';

  @override
  String get tavernSourcePersona => 'ペルソナ';

  @override
  String get tavernSourceHistory => 'チャット';

  @override
  String get tavernSourceControl => '制御';

  @override
  String get tavernWriteForMe => '代わりに書いてもらう';

  @override
  String get tavernHide => 'モデルから隠す';

  @override
  String get tavernUnhide => 'モデルに見せる';

  @override
  String get tavernHiddenFromModel => 'このメッセージはモデルから見えません';

  @override
  String get tavernTrySample => 'サンプルカードを試す';

  @override
  String get tavernImportChats => 'チャット履歴をインポート';

  @override
  String get tavernImportChatsSubtitle => 'SillyTavern の .jsonl ファイル（複数選択可）';

  @override
  String get tavernOnlyJsonl => '.jsonl 形式のチャット履歴のみインポートできます';

  @override
  String tavernImportChatsFailed(String detail) {
    return 'インポートできませんでした：$detail';
  }

  @override
  String tavernImportedChats(int count) {
    return '$count件のチャットをインポートしました';
  }

  @override
  String get tavernImportNoticesTitle => 'インポート時の確認事項';

  @override
  String get tavernExportChat => 'チャット履歴をエクスポート';

  @override
  String get tavernExportChatFailed => 'このチャットをエクスポートできませんでした';

  @override
  String get tavernLorebook => 'ロアブック';

  @override
  String get tavernLorebookSubtitle => 'カード付属のエントリー';

  @override
  String get tavernLorebookSearch => '項目名、キーワード、本文を検索';

  @override
  String tavernLorebookEntries(int count) {
    return '$count件';
  }

  @override
  String get tavernLorebookNote => 'キーワードが出ると該当エントリーを使います。「常駐」は毎回使います。';

  @override
  String tavernLorebookKeys(String keys) {
    return 'キーワード：$keys';
  }

  @override
  String get tavernLorebookConstant => '常駐';

  @override
  String get tavernImportFromFile => 'ファイルからインポート';

  @override
  String get tavernImportFromFileSubtitle => 'キャラクターカード・プリセット・ロアブックなどを自動判別';

  @override
  String get tavernImportFromLink => 'リンクからインポート';

  @override
  String get tavernImportFromLinkSubtitle => 'Chub、RisuRealm、またはカードファイルのリンク';

  @override
  String get tavernLinkInvalid => '有効なURLではありません';

  @override
  String get tavernLinkFailed => 'ダウンロードに失敗しました。ネットワークまたはリンクを確認してください';

  @override
  String tavernLinkStatus(int status) {
    return 'ダウンロードに失敗しました（HTTP $status）';
  }

  @override
  String get tavernLinkIsPage => 'これはWebページです。.png か .json のダウンロードリンクを貼り付けてください。';

  @override
  String get tavernLinkSiteMissing => 'このキャラクターはサイト上に見つかりません。削除されたか非公開の可能性があります';

  @override
  String get tavernQuickReplies => 'クイック返信';

  @override
  String get tavernQuickRepliesEmpty => 'クイック返信はまだありません';

  @override
  String get tavernQuickRepliesNote => 'タップで送信、長押しで入力欄へ';

  @override
  String get tavernQuickReplyAdd => '追加';

  @override
  String get tavernQuickReplyHint => '例：*周囲を見渡し、他に誰かいないか確かめる*';

  @override
  String tavernQuickReplyCount(int count) {
    return '$count件';
  }

  @override
  String get tavernEditMessage => 'メッセージを編集';

  @override
  String get tavernBackground => '背景画像';

  @override
  String get tavernBackgroundNone => 'なし';

  @override
  String get tavernBackgroundChange => '変更';

  @override
  String get tavernBackgroundRemove => '背景画像を削除';

  @override
  String get tavernDice => 'ダイスを振る';

  @override
  String get tavernDiceCount => '個数';

  @override
  String get tavernDiceModifier => '補正値';

  @override
  String get tavernDiceFewer => 'ダイスを1つ減らす';

  @override
  String get tavernDiceMore => 'ダイスを1つ増やす';

  @override
  String get tavernDiceModifierDown => '補正値を -1';

  @override
  String get tavernDiceModifierUp => '補正値を +1';

  @override
  String get tavernDiceRoll => '振る';

  @override
  String get tavernDiceAgain => 'もう一度振る';

  @override
  String get tavernDiceUse => '入力欄に入れる';

  @override
  String tavernDiceLine(String notation, int total, String working) {
    return '🎲 $notation の出目：$total$working';
  }

  @override
  String tavernDiceWorking(String working) {
    return '（$working）';
  }

  @override
  String get tavernStorybook => 'ストーリーブック';

  @override
  String get tavernStorybookMenu => 'ストーリーブックとしてエクスポート';

  @override
  String get tavernStorybookTitle => 'タイトル';

  @override
  String tavernStorybookDefaultTitle(String name) {
    return '$nameの物語';
  }

  @override
  String tavernStorybookByline(String character, String you) {
    return '$character と $you';
  }

  @override
  String get tavernStorybookWhole => '物語全体';

  @override
  String tavernStorybookWholeNote(int count) {
    return '全$count件（非表示メッセージは除外されます）';
  }

  @override
  String get tavernStorybookEpub => '電子書籍（EPUB）';

  @override
  String get tavernStorybookText => 'プレーンテキスト（TXT）';

  @override
  String get tavernStorybookImage => '縦長画像';

  @override
  String get tavernStorybookLatest => '直近を含める';

  @override
  String tavernStorybookLines(int count) {
    return '$count件';
  }

  @override
  String get tavernStorybookSave => 'アルバムに保存';

  @override
  String get tavernStorybookShare => '画像を共有';

  @override
  String tavernStorybookEarlier(int count) {
    return '前の $count 件は画像に入っていません。全文は電子書籍で書き出せます。';
  }

  @override
  String tavernStorybookEarlierShort(int count) {
    return '… これより前に$count件 …';
  }

  @override
  String get tavernStorybookMadeWith => 'DSH Go タバーンで作成';

  @override
  String get tavernStorybookContents => '目次';

  @override
  String tavernStorybookChapter(int n) {
    return '第$n章';
  }

  @override
  String get tavernStorybookSaved => 'アルバムに保存しました';

  @override
  String get tavernStorybookFailed => 'エクスポートできませんでした。もう一度お試しください';

  @override
  String get tavernLive2d => 'Live2Dモデル';

  @override
  String get tavernLive2dSubtitle => 'ビジュアルノベルレイアウトでカード画像の代わりに表示';

  @override
  String get tavernLive2dNone => '未インポート';

  @override
  String get tavernLive2dSet => 'インポート済み';

  @override
  String get tavernLive2dImported => 'インポートが完了しました。ビジュアルノベルレイアウトに切り替えると表示されます。';

  @override
  String get tavernLive2dReplace => '変更する';

  @override
  String get tavernLive2dRemove => 'Live2Dモデルを削除';

  @override
  String get tavernLive2dNoRuntime => 'Live2D ランタイムがありません。先にコンパニオンルームで姿を追加してください。';

  @override
  String get tavernTextSize => '本文の文字サイズ';

  @override
  String get tavernTextSmall => '小';

  @override
  String get tavernTextMedium => '中';

  @override
  String get tavernTextLarge => '大';

  @override
  String get tavernTextHuge => '特大';

  @override
  String get tavernLineHeight => '行間';

  @override
  String get tavernLineTight => '狭い';

  @override
  String get tavernLineNormal => '標準';

  @override
  String get tavernLineLoose => '広い';

  @override
  String get tavernReadingSample =>
      '*彼女は陶器のカップをあなたの前に差し出した。炉の火が、その瞳の中で揺らめく。*\n\n「こんな遅くまで旅を続けているの？外の雪は今夜じゅう止みそうにないわ。急ぐなら、夜明けを待ったほうがいい。」';

  @override
  String get tavernPalette => '配色';

  @override
  String get tavernPalettePlain => 'シンプル';

  @override
  String get tavernPaletteEmber => '暖色';

  @override
  String get tavernPaletteOcean => '寒色';

  @override
  String get tavernPaletteRose => 'ローズ';

  @override
  String get tavernTextSpeed => '文字表示速度';

  @override
  String get tavernTextSlow => '遅い';

  @override
  String get tavernTextNormal => '標準';

  @override
  String get tavernTextFast => '速い';

  @override
  String get tavernTextInstant => '即時';

  @override
  String get tavernVnHoldPage => 'ビジュアルノベルで送信後も今のページに留まる';

  @override
  String get tavernVnHoldPageHint => 'ページをめくって読み進めるか、「スキップ」で最新のメッセージへ移動します。';

  @override
  String get tavernVnAuto => 'オート';

  @override
  String get tavernVnSkip => 'スキップ';

  @override
  String get tavernStage => 'ステージ';

  @override
  String get tavernStageSession => 'このチャット';

  @override
  String get tavernSessionUsing => '使用中';

  @override
  String get tavernSessionLook => '外観';

  @override
  String get tavernSessionMore => 'その他';

  @override
  String get tavernAudio => 'BGM・効果音';

  @override
  String get tavernAudioBgm => 'BGM';

  @override
  String get tavernAudioAmbient => '効果音';

  @override
  String get tavernAudioNothing => '再生していません';

  @override
  String get tavernAudioPlay => '再生';

  @override
  String get tavernAudioPause => '一時停止';

  @override
  String get tavernAudioMode => '再生モード';

  @override
  String get tavernAudioModeOne => '1曲';

  @override
  String get tavernAudioModeAll => 'リスト';

  @override
  String get tavernAudioModeShuffle => 'シャッフル';

  @override
  String get tavernAudioModeOnce => '1回のみ';

  @override
  String get tavernAudioVolume => '音量';

  @override
  String get tavernAudioAllow => 'カードによる再生を許可';

  @override
  String get tavernAudioAdd => 'BGMを追加';

  @override
  String get tavernAudioAddTitle => 'BGMのURL';

  @override
  String get tavernAudioAddNote => '音声の直リンク（mp3、ogg など）';

  @override
  String get tavernAudioAddConfirm => '追加';

  @override
  String get tavernAudioAddInvalid => 'http:// または https:// で始まるURLを入力してください';

  @override
  String get tavernStageState => '状態';

  @override
  String get tavernStageDirector => 'ディレクター';

  @override
  String get tavernStageTurn => 'このターン';

  @override
  String get tavernStageStateEmpty => 'このカードにはまだ状態がありません';

  @override
  String get tavernStageStateNote => 'カードで定義した好感度・能力・持ち物がここに表示されます';

  @override
  String get tavernStageDirectorEmpty => 'ディレクターはまだ待機中です';

  @override
  String get tavernStageDirectorNote => '物語を読み、次のターンへのヒントと3つの提案を出します。';

  @override
  String get tavernStageTurnNone => '確認できるターンはまだありません';

  @override
  String get tavernStageTokensIn => 'プロンプト';

  @override
  String get tavernStageCache => 'キャッシュ命中';

  @override
  String get tavernStageTokensOut => '返信';

  @override
  String get tavernStageWorld => 'このターンで使われたロアブック';

  @override
  String get tavernStageWorldNone => 'このターンで発動したエントリーはありません';

  @override
  String get tavernStageInspect => '詳細な確認を見る';

  @override
  String get tavernLorebookNone => 'なし';

  @override
  String get tavernLorebooksBound => '関連付けたロアブック';

  @override
  String get tavernLorebooksBoundCharacter => 'このキャラクターのすべてのチャットで使用されます';

  @override
  String get tavernLorebooksBoundPersona => 'このペルソナを使うすべてのチャットで使用されます';

  @override
  String get tavernLorebookForChat => 'このチャットのロアブック';

  @override
  String tavernLorebookForCharacter(String name) {
    return '「$name」のロアブック';
  }

  @override
  String tavernLorebookForPersona(String name) {
    return '「$name」使用時のロアブック';
  }

  @override
  String get tavernLorebookChatNote => 'このチャットのみ有効です。「グローバル」はすべてのチャットに適用されます。';

  @override
  String get tavernLorebookCharacterNote => 'このキャラクターのすべてのチャットで使います';

  @override
  String get tavernLorebookPersonaNote => 'このペルソナを使用するとき、すべてのチャットで適用されます。';

  @override
  String get tavernLorebookPickEmpty => 'ライブラリにロアブックがまだありません';

  @override
  String get tavernLorebookOpenLibrary => 'ライブラリからインポート';

  @override
  String get tavernLorebookMissing => '削除されたロアブック';

  @override
  String get tavernLorebookMissingSubtitle => '関連付けが残っていますが生成時はスキップされます。オフにすると解除できます';

  @override
  String get tavernPresetOrder => '順序を変更';

  @override
  String get tavernPresetOrderNote => '右のハンドルで並べ替え。この順に送信します';

  @override
  String get tavernPresetPromptOff => 'オフ';

  @override
  String get tavernPrefill => 'プリフィル';

  @override
  String get tavernPrefillOn => '返信をこの文章から始める';

  @override
  String get tavernPrefillOnSubtitle => 'モデルがこの続きから書き始めます';

  @override
  String get tavernPrefillText => '冒頭の文章';

  @override
  String get tavernPrefillTextEmpty => '未入力';

  @override
  String get tavernPrefillTarget => '配置先';

  @override
  String get tavernPrefillContent => '本文';

  @override
  String get tavernPrefillReasoning => '思考';

  @override
  String get tavernPrefillNote => '「思考」は思考オンの時だけ有効です。「続きを書く」では使いません。';

  @override
  String get tavernPresetPromptEmpty => '空';

  @override
  String tavernThinkingSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String tavernDeletedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件削除しました', one: '1件削除しました');
    return '$_temp0';
  }

  @override
  String get tavernDeleteFromUndoable => 'このメッセージから最新まで、分岐も含めて削除します。数秒間は元に戻せます。';

  @override
  String get tavernUndoFailed => '元に戻せませんでした';

  @override
  String get tavernShowUsage => '各返信の下に使用量と費用を表示';

  @override
  String get tavernShowUsageSubtitle => 'トークン数を表示。DeepSeek は費用も推定';

  @override
  String tavernUsageLine(int input, int output) {
    final intl.NumberFormat inputNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String inputString = inputNumberFormat.format(input);
    final intl.NumberFormat outputNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String outputString = outputNumberFormat.format(output);

    return '入力 $inputString・出力 $outputString';
  }

  @override
  String tavernUsageLineCached(int input, int cached, int output) {
    final intl.NumberFormat inputNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String inputString = inputNumberFormat.format(input);
    final intl.NumberFormat cachedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String cachedString = cachedNumberFormat.format(cached);
    final intl.NumberFormat outputNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String outputString = outputNumberFormat.format(output);

    return '入力 $inputString（キャッシュ命中 $cachedString）・出力 $outputString';
  }

  @override
  String tavernUsageCost(String usd) {
    return '約 $usd';
  }

  @override
  String tavernUsageCostUnder(String usd) {
    return '$usd未満';
  }

  @override
  String get tavernCostAlert => '1ターンあたりの費用通知';

  @override
  String get tavernCostAlertSubtitle => '1ターンの推定費用が超えると通知（DeepSeek のみ）';

  @override
  String get tavernCostAlertOff => 'オフ';

  @override
  String tavernCostAlertNotice(String cost, String line) {
    return 'このターンは$costで、通知ライン（$line）を超えました';
  }

  @override
  String get tavernSearchChat => 'チャット内を検索';

  @override
  String get tavernSearchChatHint => 'セリフやキーワードを入力';

  @override
  String get tavernSearchChatIdle => 'すべての分岐と非表示メッセージを検索';

  @override
  String tavernSearchChatNone(String query) {
    return '「$query」は見つかりませんでした';
  }

  @override
  String tavernSearchChatFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件見つかりました（新しい順）', one: '1件見つかりました');
    return '$_temp0';
  }

  @override
  String get tavernDeleteOne => 'このメッセージだけ削除';

  @override
  String get tavernDeleteOneTitle => 'このメッセージだけ削除しますか？';

  @override
  String get tavernDeleteOneMessage => '後のメッセージは残ります。元に戻せません。';

  @override
  String get tavernLorebookAdd => 'エントリーを追加';

  @override
  String get tavernLorebookStart => 'ロアブックはまだありません。追加すると、キーワードが出た時に設定を使います。';

  @override
  String get tavernLorebookEntryNew => '新しいエントリー';

  @override
  String get tavernLorebookEntryEdit => 'エントリーを編集';

  @override
  String get tavernLorebookFieldName => 'エントリー名';

  @override
  String get tavernLorebookFieldNameHelp => '管理用の名前です。モデルには送信されません。';

  @override
  String get tavernLorebookFieldKeys => 'キーワード';

  @override
  String get tavernLorebookFieldKeysHelp => 'どれか1つで有効。カンマで区切ります';

  @override
  String get tavernLorebookFieldSecondary => 'サブキーワード';

  @override
  String get tavernLorebookFieldSecondaryHelp => '下のルールでさらに絞り込みます。省略可';

  @override
  String get tavernLorebookFieldContent => '内容';

  @override
  String get tavernLorebookFieldConstantSubtitle => 'キーワードの有無にかかわらず毎回含める';

  @override
  String get tavernLorebookFieldEnabled => '有効';

  @override
  String get tavernLorebookFieldPosition => '挿入位置';

  @override
  String get tavernLorebookBeforeChar => 'キャラクター設定の前';

  @override
  String get tavernLorebookAfterChar => 'キャラクター設定の後';

  @override
  String get tavernLorebookFieldOrder => '優先順位';

  @override
  String get tavernLorebookFieldOrderHelp => '数値が大きいほど先に処理され、優先的に含まれます。';

  @override
  String get tavernLorebookEntryDelete => 'このエントリーを削除';

  @override
  String tavernLorebookEntryDeleteTitle(String name) {
    return 'エントリー「$name」を削除しますか？';
  }

  @override
  String get tavernLorebookEntryDeleteMessage => 'このエントリーはカードから完全に削除され、元に戻せません。';

  @override
  String get tavernNarrator => 'ナレーション';

  @override
  String get tavernSendOptions => '別の方法で送信';

  @override
  String get tavernSendOnly => '返信なしで送信';

  @override
  String get tavernNarrate => 'ナレーションとして送信';

  @override
  String get tavernSendFailed => '送信できませんでした';

  @override
  String get tavernStateVariables => '変数';

  @override
  String get tavernStateVariablesNote => '{{setvar}} などのマクロが保存した変数です。タップで変更できます。';

  @override
  String get tavernData => 'データ';

  @override
  String get tavernBackup => 'タバーン全体をバックアップ';

  @override
  String get tavernBackupSubtitle => 'すべてのデータを1つのZIPに';

  @override
  String get tavernBackingUp => 'バックアップ中…';

  @override
  String tavernBackedUp(int count, String size) {
    return 'バックアップ完了：$countファイル、$size';
  }

  @override
  String tavernBackupFailed(String error) {
    return 'バックアップできませんでした：$error';
  }

  @override
  String get tavernRestore => 'バックアップから復元';

  @override
  String get tavernRestoreSubtitle => 'バックアップで現在のタバーンを置き換えます';

  @override
  String get tavernRestoreTitle => 'このバックアップで現在のタバーンを置き換えますか？';

  @override
  String get tavernRestoreMessage => '現在のキャラクター・チャット・プリセット・設定がすべて上書きされます。元に戻せません。';

  @override
  String get tavernRestoreAction => '復元';

  @override
  String get tavernRestoring => '復元中…';

  @override
  String tavernRestored(int count) {
    return '復元完了：$countファイル';
  }

  @override
  String tavernRestoreFailed(String error) {
    return '復元できませんでした。現在のデータは変更されていません：$error';
  }

  @override
  String get tavernLoreTest => 'テストする';

  @override
  String get tavernLoreTestTitle => 'ロアブックをテスト';

  @override
  String get tavernLoreTestInput => 'テスト文を入力';

  @override
  String get tavernLoreTestHint => 'エントリーを発動させたい発言などを入力';

  @override
  String get tavernLoreTestNote => 'この一文と常駐エントリーだけを試します。モデルは使いません';

  @override
  String tavernLoreTestHits(int count) {
    return 'プロンプトに含まれるエントリー（$count）';
  }

  @override
  String get tavernLoreTestNone => 'この発言で発動するエントリーはありません。';

  @override
  String get tavernLoreTestOverflow => 'ロアブックの予算を超過したため、後方のエントリーは除外されました。';

  @override
  String tavernLoreTestFailed(String error) {
    return 'テストできませんでした：$error';
  }

  @override
  String tavernLoreReasonKeys(String keys) {
    return 'キーワード：$keys';
  }

  @override
  String get tavernLoreReasonSticky => 'スティッキー（継続中）';

  @override
  String get tavernLoreReasonDecorator => 'デコレーター';

  @override
  String tavernLoreAtDepth(int depth) {
    return '末尾から$depth番目のメッセージ位置';
  }

  @override
  String get tavernLoreNearNote => '作者ノートの近く';

  @override
  String get tavernLoreNearExamples => '会話例の近く';

  @override
  String get tavernLoreOutlet => 'アウトレット';

  @override
  String tavernLoreOrder(String order) {
    return '順序 $order';
  }

  @override
  String get tavernBranches => 'ブランチ';

  @override
  String get tavernBranchesNote => '字下げの行は分岐です。タップで切り替えや名前の変更ができます。';

  @override
  String get tavernBranchesEmpty => 'このチャットにはまだメッセージがありません。';

  @override
  String tavernBranchCount(int count) {
    return '$count件';
  }

  @override
  String tavernBranchUntil(String text) {
    return '「$text」まで';
  }

  @override
  String get tavernBranchCurrent => '表示中';

  @override
  String get tavernBranchSwitch => 'このブランチに切り替え';

  @override
  String get tavernBranchSwitchSubtitle => '前回進めたところから続きを始めます';

  @override
  String get tavernBranchName => 'このブランチに名前を付ける';

  @override
  String get tavernBranchRename => '名前を変更';

  @override
  String get tavernBranchNameHint => '例：地下室ルート';

  @override
  String get tavernBranchNameCaption => '管理用の名前です。空欄にすると名前を削除します。';

  @override
  String get tavernBranchSwitched => 'このブランチに切り替えました';

  @override
  String tavernBranchFailed(String error) {
    return '処理できませんでした：$error';
  }

  @override
  String get tavernCardTheme => 'カード独自のスタイルを使用';

  @override
  String get tavernCardThemeSubtitle => 'カードの色・レイアウト・背景を使います';

  @override
  String get tavernShelfSort => '並び替え';

  @override
  String get tavernShelfOrderRecent => '最近のプレイ順';

  @override
  String get tavernShelfOrderName => '名前順';

  @override
  String get tavernShelfOrderImported => 'インポート順';

  @override
  String get tavernFavorite => 'お気に入り';

  @override
  String get tavernUnfavorite => 'お気に入り解除';

  @override
  String get tavernFavorited => 'お気に入り済み';

  @override
  String get tavernChatSearchHint => 'チャットを検索（キャラクター・タイトル・最後の文）';

  @override
  String get tavernNoChatMatch => '該当するチャットがありません';

  @override
  String get tavernCharacterTabChats => 'チャット';

  @override
  String get tavernCharacterTabCard => '設定';

  @override
  String get tavernCharacterTabSetup => '構成';

  @override
  String get tavernCharacterNoDefinition => 'このカードには設定や説明がありません。';

  @override
  String get tavernNovelIndent => '小説レイアウトで段落先頭を字下げ';

  @override
  String get tavernNovelIndentSubtitle => '本のように、各段落の先頭を2文字分字下げします';

  @override
  String get tavernShelfSelect => '選択';

  @override
  String tavernShelfPicked(int count) {
    return '$count件を選択中';
  }

  @override
  String get tavernShelfExport => '選択したキャラクターカードをエクスポート';

  @override
  String tavernDeleteCharactersTitle(int count) {
    return 'これら$count人のキャラクターを削除しますか？';
  }

  @override
  String get tavernQuickRepliesAll => 'すべて';

  @override
  String get tavernQuickRepliesManage => 'クイック返信を管理';

  @override
  String tavernSpeakNext(String name) {
    return '$nameに続けて話させる';
  }

  @override
  String get tavernSettingsConnection => 'モデルと接続';

  @override
  String get tavernDefaultPreset => 'デフォルトプリセット';

  @override
  String get tavernDefaultPresetPick => '新しいチャットで使うプリセット';

  @override
  String tavernGenerationInPreset(String name) {
    return '「$name」のパラメータを変更';
  }

  @override
  String tavernGenerationPresetNote(String name) {
    return '新しいチャットは「$name」を使います。長さと温度はそのプリセットで変更します。';
  }

  @override
  String get tavernPromptLimit => '新しいリクエストの詳細を自動整理';

  @override
  String get tavernPromptLimitHint => '各チャットの直近2回のリクエストだけを残します';

  @override
  String get tavernPromptCleanup => '古いリクエストの詳細を削除';

  @override
  String get tavernPromptCleanupTitle => '古いリクエスト詳細を削除しますか？';

  @override
  String get tavernPromptCleanupHint => '各チャットの直近2回だけ残し、容量を空けます';

  @override
  String get tavernPromptCleanupConfirm => '各チャットの直近2回だけを残し、それ以前は完全に削除します。会話は残ります。';

  @override
  String get tavernPromptCleaning => 'リクエストを整理し、データベースを圧縮しています…';

  @override
  String tavernPromptCleaned(int count, String size) {
    return 'リクエストの詳細を $count 件削除し、$size を解放しました';
  }

  @override
  String tavernPromptCompactFailed(int count) {
    return '$count 件を削除しましたが、容量を解放できませんでした。空きを作って再試行してください。';
  }

  @override
  String get tavernPromptCleanupBusy => '酒場は処理中です。生成またはバックアップが終わってからお試しください。';

  @override
  String get tavernPromptCleanupFailed => '詳細を削除できませんでした。しばらくしてから再度お試しください。';

  @override
  String get tavernPromptMissing => 'プロンプトの全文は保存されていません';

  @override
  String get tavernCardStorage => 'キャラクターカードの容量を管理';

  @override
  String get tavernCardStorageFileFailed => 'カードのファイルを読めません。空き容量を確認するか、バックアップから復元してください。';

  @override
  String get tavernCardStorageHint => '大きい順。ここから削除できます';

  @override
  String get tavernStorage => 'ストレージ使用量';

  @override
  String get tavernStorageCounting => '計算中…';

  @override
  String get tavernStorageCharacters => 'キャラクターカード';

  @override
  String get tavernStorageChats => 'チャット・プリセット・ペルソナ';

  @override
  String get tavernStorageLive2d => 'Live2Dモデル';

  @override
  String get tavernStorageOther => '背景画像・ロアブック・正規表現・設定';

  @override
  String get tavernStorageNote => 'データはこの端末にだけ保存されます。機種変更や削除の前にバックアップしてください。';

  @override
  String get tavernDefaultPresetEmpty => '「ライブラリ › プリセット」でインポートすると別のプリセットを選べます。';

  @override
  String tavernQuickRepliesAdded(int count) {
    return '$count件のクイック返信を追加しました';
  }

  @override
  String tavernQuickRepliesAddedSkipped(int count, int skipped) {
    return '$count件のクイック返信を追加しました（STのスラッシュコマンド$skipped件は除外）';
  }

  @override
  String get tavernImportChatNoName => 'このチャット履歴には対象キャラクターの記載がありません。キャラクターページからインポートしてください';

  @override
  String tavernImportChatNoCharacter(String name) {
    return '本棚に「$name」が一意に見つかりませんでした。キャラクターページからインポートしてください';
  }

  @override
  String tavernImportedChatsTo(int count, String name) {
    return '$count件のチャットを「$name」にインポートしました';
  }

  @override
  String tavernImportUnknown(String name) {
    return '$name のファイル形式を判別できません';
  }

  @override
  String tavernImportFileFailed(String name, String reason) {
    return '$name をインポートできませんでした：$reason';
  }

  @override
  String get tavernIslands => 'メッセージ内Webビュー';

  @override
  String get tavernIslandsSubtitle => 'カードのステータスバーやパネルなどの HTML を表示';

  @override
  String get tavernSettingsSafety => 'セキュリティ';

  @override
  String get tavernIslandNoScripts => 'Webビュー内でカードのスクリプトを実行しない';

  @override
  String get tavernSPresetExternal => 'プリセット独自のSPresetを読み込む';

  @override
  String get tavernSPresetExternalSubtitle => '内蔵版の代わりにプリセット指定の場所から読み込みます';

  @override
  String get tavernIslandNoScriptsSubtitle => 'カードの JavaScript を止めます。一部のステータスバーは動きません';

  @override
  String get tavernIslandOffline => 'Webビューの通信を禁止';

  @override
  String get tavernIslandOfflineSubtitle => 'ネットから何も読み込みません';

  @override
  String get tavernSessionUsage => 'このチャットの使用量';

  @override
  String tavernSessionUsageNote(int count) {
    return '現在の分岐の返信 $count 件。差し替え前は含みません';
  }

  @override
  String get tavernSessionUsageNone => 'モデルから使用量がまだ報告されていません';

  @override
  String tavernSessionUsageCost(String usd) {
    return '約 $usd（DeepSeek 公式料金で推定）';
  }

  @override
  String tavernStageCost(String usd) {
    return '約$usd（DeepSeek公式料金基準）';
  }

  @override
  String tavernSessionUsageUnpriced(int count) {
    return '$count 件は料金不明のため含みません';
  }

  @override
  String get tavernComposerNoKey => 'モデルを設定すると始められます';

  @override
  String get tavernWriteOwn => '自分でキャラクターを作る';

  @override
  String get tavernWriteOwnSubtitle => '白紙のカードから作成';

  @override
  String get tavernNewCharacterName => '新しいキャラクター';

  @override
  String get tavernSearchGoTo => 'チャットの該当位置へ移動';

  @override
  String get tavernBookmarks => 'ブックマーク';

  @override
  String get tavernBookmarkAdd => 'ブックマークに追加';

  @override
  String get tavernBookmarkRemove => 'ブックマークを解除';

  @override
  String get tavernBookmarkAdded => 'ブックマークに追加しました。「ステージ › このチャット › ブックマーク」から確認できます';

  @override
  String get tavernBookmarkRemoved => 'ブックマークを解除しました';

  @override
  String get tavernBookmarksEmpty => 'ブックマークはまだありません';

  @override
  String get tavernBookmarksEmptyMessage => 'メッセージを長押しして「ブックマークに追加」を選んでください';

  @override
  String get tavernBookmarkGone => '対象のメッセージが既に削除されていたため、ブックマークを解除しました';

  @override
  String get tavernUsageStats => '使用量統計';

  @override
  String get tavernUsageStatsSubtitle => '各チャットの使用トークン数と推定費用';

  @override
  String get tavernUsageAllNote => 'すべてのチャットの現在ブランチ上の返信合計です（差し替えた候補は含みません）';

  @override
  String tavernUsageChatReplies(int count, String completion) {
    return '返信$count件・出力 $completion';
  }

  @override
  String get tavernSlashNoReply => 'この操作を行える返信がまだありません';

  @override
  String get tavernRegexTest => '試す';

  @override
  String get tavernRegexTestFind => '検索';

  @override
  String get tavernRegexTestReplace => '置換後';

  @override
  String get tavernRegexTestInput => 'テスト文字列';

  @override
  String get tavernRegexTestHint => '返信テキストなどを貼り付けてテスト';

  @override
  String get tavernRegexTestNote => 'このルールだけを端末で試します。モデルは使いません';

  @override
  String get tavernRegexTestMacros => '{{char}} などのマクロは文字のまま扱います';

  @override
  String get tavernRegexTestNone => '一致しませんでした（元のテキストのまま）';

  @override
  String tavernRegexTestResult(int count) {
    return '置換後（$count箇所）';
  }

  @override
  String tavernRegexTestFailed(String reason) {
    return 'テストできませんでした：$reason';
  }

  @override
  String get tavernStateNote => 'タップで変更できます。変更はこのメッセージと一緒に戻ります。';

  @override
  String get tavernStatePreview => 'まだ記録がないため、初期値を表示しています。';

  @override
  String get tavernStateChanged => '変更あり';

  @override
  String get tavernStateHidden => 'ネタバレ・タップして表示';

  @override
  String get tavernStateWhole => '全体';

  @override
  String get tavernStateEdit => '変更';

  @override
  String get tavernStateEditText => 'このテキストはそのまま保存されます';

  @override
  String get tavernStateEditJson => 'JSON形式で入力：数値、true / false、\"引用符付き文字列\"、[…]、{…}';

  @override
  String get tavernStateEditBad => '有効なJSONではないため変更されませんでした';

  @override
  String get tavernStateEditSaved => '変更しました';

  @override
  String get tavernStateEditSame => '値は変わっていません';

  @override
  String tavernStateEditRefused(String reason) {
    return '変更できませんでした：$reason';
  }

  @override
  String get tavernDirectorAuto => '自動ディレクター';

  @override
  String get tavernDirectorAutoNote => '数ターンごとにモデルへ追加で問い合わせるため、費用が増えます。';

  @override
  String get tavernDirectorRun => 'ディレクターに考えさせる';

  @override
  String get tavernDirectorRunning => 'ディレクターが検討中…';

  @override
  String get tavernDirectorInjectBeat => '次の展開を返信に反映';

  @override
  String get tavernDirectorInjectBeatNote => 'オフにすると、次の展開は表示だけでモデルには送りません。';

  @override
  String get tavernDirectorBeat => '次の展開';

  @override
  String get tavernDirectorSuggestions => 'こんな行動はいかが？';

  @override
  String get tavernDirectorSuggestionsNote => 'タップして入力欄に入れる';

  @override
  String get tavernDirectorNotes => 'ディレクターメモ';

  @override
  String get tavernDirectorStale => '以前の展開に基づく内容です（参考用）。';

  @override
  String tavernDirectorFailed(String reason) {
    return '前回の生成に失敗しました：$reason';
  }

  @override
  String tavernDirectorRunFailed(String reason) {
    return '実行できませんでした：$reason';
  }

  @override
  String get tavernBranchHere => 'ここから分岐';

  @override
  String get tavernBranchedHere => 'このメッセージに戻りました。以降の内容は「ブランチ」に残っています';

  @override
  String get tavernBranchHereFailed => 'このメッセージに戻れませんでした';

  @override
  String tavernStateItems(int count) {
    return '$count項目';
  }

  @override
  String get tavernStateSearch => '変数を検索';

  @override
  String get tavernStateNoMatch => '該当する項目がありません';

  @override
  String get tavernRuns => 'バックグラウンドログ';

  @override
  String get tavernRunsNote => '直近100件の実行記録。タップで詳細';

  @override
  String get tavernRunsEmpty => '記録はまだありません';

  @override
  String get tavernRunsEmptyMessage => '状態が変更されたり、ディレクターが実行されたりするとここに記録されます。';

  @override
  String get tavernRunUser => 'あなたの変更';

  @override
  String get tavernRunModel => 'モデルの変更';

  @override
  String get tavernRunRules => 'カードルール';

  @override
  String get tavernRunStopped => 'ターン中断';

  @override
  String get tavernRunDirector => 'ディレクター';

  @override
  String get tavernRunDirectorFailed => 'ディレクター失敗';

  @override
  String get tavernRunEvent => 'カードイベント';

  @override
  String get tavernRunStory => 'ストーリー';

  @override
  String get tavernRunSecret => 'シークレット';

  @override
  String get tavernRunNotKept => '未適用';

  @override
  String get tavernRunGone => '該当メッセージは削除済み';

  @override
  String tavernRunMore(int count) {
    return 'ほか$count件';
  }

  @override
  String get tavernInspectCache => 'キャッシュ';

  @override
  String get tavernInspectCacheKept => '前回ターンと先頭部分が一致';

  @override
  String tavernInspectCacheBroken(int index) {
    return '$index番目のパートから変更';
  }

  @override
  String tavernInspectCacheMiss(int tokens) {
    return '最初の差分以降の約 $tokens tokens は、キャッシュを使えない可能性があります（端末での推定）';
  }

  @override
  String get tavernInspectCacheBreak => 'ここから前回と異なります';

  @override
  String get tavernPaletteSt => 'ST';

  @override
  String tavernStTheme(String name) {
    return 'STテーマ：$name';
  }

  @override
  String get tavernStThemeNote => '配色が「ST」の時、引用と *動作* にこの色を使います';

  @override
  String get tavernStThemeImport => 'STテーマをインポート';

  @override
  String get tavernStThemeImportNote => 'SillyTavern テーマの色とカスタム CSS を読み込みます';

  @override
  String get tavernStThemeCss => 'カスタムCSSを適用';

  @override
  String get tavernStThemeCssSubtitle => '全画面キャンバスに適用。崩れたらオフに';

  @override
  String get tavernStThemeRemove => '削除';

  @override
  String tavernStThemeImported(String name) {
    return 'STテーマ「$name」の配色に切り替えました';
  }

  @override
  String tavernStThemeNoColors(String name) {
    return '「$name」には使用できる引用符色・斜体色・カスタムCSSが含まれていません';
  }

  @override
  String get tavernPromptContent => '内容';

  @override
  String get tavernPromptRole => '発話ロール';

  @override
  String get tavernPromptRoleSystem => 'システム';

  @override
  String get tavernPromptRoleUser => 'ユーザー';

  @override
  String get tavernPromptRoleAssistant => 'アシスタント';

  @override
  String get tavernPromptPosition => '位置';

  @override
  String get tavernPromptRelative => '相対順';

  @override
  String get tavernPromptInChat => 'チャット内';

  @override
  String get tavernPromptDepth => '深度';

  @override
  String tavernPromptDepthNote(int depth) {
    return '最後から $depth 件目の前に挿入。0 は末尾';
  }

  @override
  String get tavernPromptRelativeNote => 'プリセットの並び順どおりに配置します。STの「Relative」と同じ動作です。';

  @override
  String tavernPromptPlace(int depth) {
    return 'チャット内・深度 $depth';
  }

  @override
  String get tavernPromptOrder => '同深度での順序';

  @override
  String get tavernPromptOrderNote => '同じ深さでは小さい数字が先';

  @override
  String get tavernPromptForbid => 'カードによる上書きを禁止';

  @override
  String get tavernPromptForbidMain => 'カード付属のシステムプロンプトでこの項目を置き換えません。';

  @override
  String get tavernPromptForbidJailbreak => 'カード付属の履歴後の指示でこの項目を置き換えません。';

  @override
  String get tavernLoreCommon => '基本';

  @override
  String get tavernLoreMore => '詳細';

  @override
  String get tavernLorePosAnTop => '作者ノートの前';

  @override
  String get tavernLorePosAnBottom => '作者ノートの後';

  @override
  String get tavernLorePosExampleTop => '会話例の前';

  @override
  String get tavernLorePosExampleBottom => '会話例の後';

  @override
  String get tavernLorePosOutlet => 'アウトレット';

  @override
  String get tavernLoreLogic => 'サブキーワードの判定条件';

  @override
  String get tavernLoreLogicAndAny => 'いずれかを含む';

  @override
  String get tavernLoreLogicAndAll => 'すべて含む';

  @override
  String get tavernLoreLogicNotAny => 'いずれも含まない';

  @override
  String get tavernLoreLogicNotAll => 'すべては含まない';

  @override
  String get tavernLoreProbability => '発動確率';

  @override
  String get tavernLoreCase => '大文字・小文字を区別';

  @override
  String get tavernLoreWhole => '単語単位で一致';

  @override
  String get tavernLoreDefault => 'デフォルト';

  @override
  String get tavernLoreYes => 'はい';

  @override
  String get tavernLoreNo => 'いいえ';

  @override
  String get tavernLorePosDepth => '深度指定';

  @override
  String get tavernLibraryBookOpen => 'エントリーを確認・編集';

  @override
  String get tavernLibraryBookNote => '変更はこの本に保存され、使用中のチャットには次のターンから反映されます。';

  @override
  String get tavernBranchDelete => 'このブランチを削除';

  @override
  String get tavernBranchDeleteTitle => 'このブランチを削除しますか？';

  @override
  String tavernBranchDeleteMessage(int count) {
    return 'この分岐と子分岐の計 $count 件を削除します。数秒間は元に戻せます。';
  }

  @override
  String tavernLetterFrom(String from) {
    return '$fromからの手紙';
  }

  @override
  String get tavernLetter => '手紙';

  @override
  String get tavernComponentMore => 'すべて表示';

  @override
  String get tavernComponentLess => '折りたたむ';

  @override
  String get tavernItemTaken => '入手';

  @override
  String get tavernClue => '手がかり';

  @override
  String tavernPhoneFrom(String from) {
    return '$fromからのメッセージ';
  }

  @override
  String get tavernPhoneMessage => 'メッセージ';

  @override
  String tavernRollCheck(String skill) {
    return '判定：$skill';
  }

  @override
  String get tavernRoll => 'ダイスを振る';

  @override
  String get tavernRollSuccess => '成功';

  @override
  String get tavernRollFailure => '失敗';

  @override
  String get tavernGameHere => 'ここにはミニゲームがありますが、ここではまだ遊べません';

  @override
  String tavernCanvasReplied(String name) {
    return '$nameが返信しました';
  }

  @override
  String get tavernMvuIssues => 'このカードの変数更新に問題が発生しました';

  @override
  String get tavernMvuUnfinished => 'このメッセージの変数が最後まで更新されませんでした（本文は保持されています）';

  @override
  String get tavernRegexEdit => 'ルールを編集';

  @override
  String get tavernRegexFieldName => '名前';

  @override
  String get tavernRegexFieldFindHelp => '書式は /パターン/フラグ（例：/(おはよう|おやすみ)/gi）';

  @override
  String get tavernRegexFieldReplaceHelp => '\$1 は第1グループ、{{match}} は一致した文字列全体';

  @override
  String get tavernRegexFieldTrim => '先に除去する文字列';

  @override
  String get tavernRegexFieldTrimHelp => '1行に1つ入力。置換前に一致部分から削除されます';

  @override
  String get tavernRegexPlacement => '適用対象';

  @override
  String get tavernRegexPlaceUser => 'あなたの発言';

  @override
  String get tavernRegexPlaceAi => '返信';

  @override
  String get tavernRegexPlaceSlash => 'スラッシュコマンド';

  @override
  String get tavernRegexPlaceWorld => 'ロアブック';

  @override
  String get tavernRegexPlaceReasoning => '思考';

  @override
  String get tavernRegexPhase => '変更対象';

  @override
  String get tavernRegexPhaseWrite => '原文';

  @override
  String get tavernRegexPhaseDisplay => '表示のみ';

  @override
  String get tavernRegexPhasePrompt => '送信のみ';

  @override
  String get tavernRegexPhaseBoth => '表示と送信';

  @override
  String get tavernRegexPhaseNote => '「原文」は保存内容を書き換えます。表示のみ・送信のみは保存内容を変えません';

  @override
  String get tavernRegexMinDepth => '最小深度';

  @override
  String get tavernRegexMaxDepth => '最大深度';

  @override
  String get tavernRegexDepthHelp => '空欄で無制限（0 が最新メッセージ）';

  @override
  String get tavernRegexSubstitute => '検索パターン内のマクロ';

  @override
  String get tavernRegexSubstituteNone => '展開しない';

  @override
  String get tavernRegexSubstituteRaw => 'そのまま展開';

  @override
  String get tavernRegexSubstituteEscaped => 'エスケープして展開';

  @override
  String get tavernRegexRunOnEdit => 'メッセージ編集時にも実行';

  @override
  String get tavernRegexFieldEnabled => 'このルールを有効にする';

  @override
  String get tavernRegexSavedIncompatible => '保存しました。このルールはここでは実行できないため、適用時にスキップされます';

  @override
  String get tavernRegexGone => 'このルールは既に存在しません。一覧に戻って更新してください';

  @override
  String get tavernRegexDeferred => 'マクロを使用しているため、実行可能かどうかは実行時に判定されます';

  @override
  String get tavernRegexTryDraft => '現在の入力内容で試す';

  @override
  String get tavernRegexDepthAny => '無制限';

  @override
  String get tavernCanvas => 'フルページキャンバス（試験版）';

  @override
  String tavernCardScriptsHint(int count) {
    return '$count件のカードスクリプトはフルページキャンバスで動作します';
  }

  @override
  String get tavernCardScriptsHintAction => 'オンにする';

  @override
  String get tavernRender => '表示方式';

  @override
  String get tavernRenderSubtitle => '1対1用。ステータスバーは Web、スクリプトはキャンバス';

  @override
  String get tavernRenderText => 'テキスト';

  @override
  String get tavernRenderIslands => 'Webビュー';

  @override
  String get tavernRenderCanvas => 'キャンバス';

  @override
  String get tavernCanvasSubtitle => '全体を1つの ST ページとして描画し、スクリプトも動かします';

  @override
  String get tavernCanvasReloaded => '画面を再読み込みしました';

  @override
  String get tavernLowPower => '省電力レンダリング';

  @override
  String get tavernLowPowerSubtitle => 'カードのWebページ内のぼかしやループアニメーションを省略し、動作を軽くします';

  @override
  String tavernGroupSpeaking(String name) {
    return '$nameが発言中';
  }

  @override
  String tavernGroupThen(String names) {
    return '次は $names';
  }

  @override
  String get tavernGroupNoSpeakers => 'このターンは誰も発言しませんでした。上の名前をタップして発言させてください。';

  @override
  String get tavernGroupSpeakNext => 'みんなに続けて話させる';

  @override
  String get tavernGroupNew => '新しいグループチャット';

  @override
  String get tavernGroupMembers => '参加メンバー';

  @override
  String get tavernGroupMembersNote => '選択した順に並びます。先頭のキャラクターがホストになります';

  @override
  String get tavernGroupHost => 'ホスト';

  @override
  String get tavernGroupTitle => 'グループ名';

  @override
  String get tavernGroupActivation => '発言の順番';

  @override
  String get tavernGroupNatural => '自然';

  @override
  String get tavernGroupListOrder => '順番どおり';

  @override
  String get tavernGroupRandom => 'ランダム';

  @override
  String get tavernGroupManual => '手動';

  @override
  String get tavernGroupDirector => 'ディレクター';

  @override
  String get tavernGroupNaturalNote => '名前を呼ばれた人が先、残りは話し好きの度合いで';

  @override
  String get tavernGroupListOrderNote => '各ターン、メンバーリストの上から順に発言します（ミュート中はスキップ）。';

  @override
  String get tavernGroupRandomNote => '各ターン、まだ発言していないメンバーからランダムに1人選びます。';

  @override
  String get tavernGroupManualNote => '入力欄の上の名前をタップした人が話します';

  @override
  String get tavernGroupDirectorNote => '物語の展開に応じてディレクターが次の発言者を選びます。';

  @override
  String get tavernGroupPickTwo => 'キャラクターを2人以上選んでください';

  @override
  String tavernGroupCreate(int count) {
    return 'グループを作成（$count人）';
  }

  @override
  String tavernGroupCreateFailed(String reason) {
    return 'グループを作成できませんでした：$reason';
  }

  @override
  String tavernGroupMemberCount(int count) {
    return '$count人';
  }

  @override
  String get tavernGroupSettings => 'グループチャット設定';

  @override
  String get tavernGroupMaxSpeakers => '1ターンの最大発言人数';

  @override
  String get tavernGroupSelfResponses => '連続発言を許可';

  @override
  String get tavernGroupSelfResponsesNote => '直前に話したキャラクターがこのターンで再度発言できるようにします';

  @override
  String tavernGroupHostNote(String name) {
    return 'ホストは「$name」です。物語の共有状態はこのカードに記録されます';
  }

  @override
  String get tavernGroupMuted => 'ミュート';

  @override
  String get tavernGroupMutedNote => '自動では発言しませんが、指名すれば話します。';

  @override
  String get tavernGroupTalkativeness => '発言頻度';

  @override
  String get tavernGroupTalkativenessNote => '「自然」モード時、高いほど発言しやすくなります。';

  @override
  String get tavernGroupHelperModel => '補助モデルを使用';

  @override
  String get tavernGroupHelperModelNote => '脇役向け。自動：DeepSeek は Flash、ほかはメインモデル';

  @override
  String get tavernGroupMoveUp => '前へ移動';

  @override
  String get tavernGroupMoveDown => '後ろへ移動';

  @override
  String get tavernGroupRemove => 'グループから外す';

  @override
  String get tavernGroupAdd => 'キャラクターを追加';

  @override
  String get tavernGroupNoOthers => '本棚のキャラクターは全員参加済みです';

  @override
  String get tavernGroupUnavailable => 'キャラクターカードが見つかりません';

  @override
  String tavernGroupSaveFailed(String reason) {
    return '保存できませんでした：$reason';
  }

  @override
  String get tavernGroupErrorNotGroup => 'これは既にグループチャットではありません';

  @override
  String get tavernGroupErrorCharacterNotFound => 'そのキャラクターのカードが見つかりません';

  @override
  String get tavernGroupErrorMemberExists => 'そのキャラクターは既にグループに参加しています';

  @override
  String get tavernGroupErrorMemberNotFound => 'そのキャラクターは既にグループにいません';

  @override
  String get tavernGroupErrorInvalidMembers => 'メンバーは重複できず、グループには最低1人のキャラクターが必要です';

  @override
  String get tavernGroupErrorInvalidTalkativeness => '発言頻度は 0 から 1 の間で指定してください';

  @override
  String get tavernGroupErrorInvalidLimit => '各ターン最低1人は発言する必要があります';

  @override
  String get tavernGroupErrorInvalidOrder => '並び順がグループメンバーと一致しません。開き直してから並べ替えてください';

  @override
  String get tavernGroupErrorHostInUse => 'このキャラクターはグループチャットのホストです。先にそのグループチャットを削除してください';

  @override
  String get tavernGroupErrorInvalidTitle => 'グループ名は空白のみにできません';

  @override
  String tavernToolRollUnsettled(String dice) {
    return '🎲 $dice：結果がまだ確定していません';
  }

  @override
  String tavernToolRollNotDone(String dice) {
    return '🎲 $dice：振られませんでした';
  }

  @override
  String tavernToolRollPass(int target) {
    return '目標 $target、成功';
  }

  @override
  String tavernToolRollFail(int target) {
    return '目標 $target、失敗';
  }

  @override
  String tavernToolMemory(String text) {
    return '記憶したい内容：「$text」';
  }

  @override
  String get tavernToolMemoryAccept => '記憶する';

  @override
  String get tavernToolMemoryReject => '不要';

  @override
  String get tavernToolMemoryStaged => 'このターンの生成完了後に決定します';

  @override
  String tavernToolMemoryIneligible(String reason) {
    return '今は確定できません：$reason';
  }

  @override
  String get tavernToolMemoryAccepted => '記憶しました';

  @override
  String get tavernToolMemoryAuto => '自動設定により記憶しました';

  @override
  String get tavernToolMemoryRejected => '記憶しませんでした';

  @override
  String get tavernToolMemoryInactive => 'このターンが正常に完了しなかったため記憶されませんでした';

  @override
  String get tavernToolMemoryWaiting => '前回の決定がまだ確定していません';

  @override
  String tavernToolMemoryNotApplied(String reason) {
    return '記憶できませんでした：$reason';
  }

  @override
  String tavernToolMemoryFailed(String detail) {
    return '確定できませんでした：$detail';
  }

  @override
  String get tavernToolReasonRevision => '内容が変更されたため、更新してから再度決定してください';

  @override
  String get tavernToolReasonResolved => '既に決定済みです';

  @override
  String get tavernToolReasonContext => 'チャット内容が変更されました';

  @override
  String get tavernToolReasonDeleted => '対象の返信が削除されました';

  @override
  String get tavernToolReasonChanged => '対象の返信が編集されました';

  @override
  String get tavernToolReasonBranch => '現在のブランチ上にありません';

  @override
  String get tavernToolReasonInactive => '既に無効になっています';

  @override
  String get tavernToolReasonUnknown => '原因不明';

  @override
  String get tavernToolPolicy => 'ツール';

  @override
  String get tavernToolPolicyRoll => 'キャラクターのダイスロールを許可';

  @override
  String get tavernToolPolicyRollSubtitle => '返信でダイスが必要なとき、タバーン側で振って出目を記録します';

  @override
  String get tavernToolPolicyRemember => 'キャラクターのメモ記録を許可';

  @override
  String get tavernToolPolicyRememberSubtitle => 'キャラクターが覚えるべきと判断したことを、下の方式でメモリに記録します';

  @override
  String get tavernToolPolicyMode => '記録方式';

  @override
  String get tavernToolPolicyModeAsk => '毎回確認する';

  @override
  String get tavernToolPolicyModeAuto => '自動';

  @override
  String get tavernToolPolicyDiagnostics => '設定の一部を読み取れなかったため、該当ツールを一時オフにしています';

  @override
  String get tavernToolPolicyNote => 'DeepSeek で思考オフの時に使えます。次のターンから有効です。';

  @override
  String tavernToolPolicyFailed(String detail) {
    return '変更できませんでした：$detail';
  }

  @override
  String get tavernChatTools => 'このチャットのツール';

  @override
  String get tavernChatToolFollow => '設定に従う';

  @override
  String get tavernChatToolOn => 'オン';

  @override
  String get tavernChatToolOff => 'オフ';

  @override
  String tavernChatToolNow(String roll, String remember) {
    return 'このチャットでの動作：ダイス（$roll）、メモ（$remember）';
  }

  @override
  String get tavernChatToolHeld => 'タバーン設定でオフになっているツールは、ここでオンにしても無効のままです';

  @override
  String tavernInspectRequests(int count) {
    return '$count回のリクエスト';
  }

  @override
  String tavernInspectUsageTotals(String prompt, String hit, String completion) {
    return '入力 $prompt（キャッシュ $hit）・出力 $completion';
  }

  @override
  String get tavernReqUsagePrompt => '入力';

  @override
  String get tavernReqUsageCache => 'キャッシュ';

  @override
  String get tavernReqUsageCompletion => '出力';

  @override
  String tavernReqUsageLine(String field, String parts) {
    return '$field：$parts';
  }

  @override
  String get tavernReqUsageJoin => '、';

  @override
  String tavernReqUsageKnown(String known) {
    return '確定 $known';
  }

  @override
  String tavernReqUsageUnknown(int count) {
    return '$count件のリクエストが不明';
  }

  @override
  String tavernReqUsageMissing(int count) {
    return '$count件のリクエストが未報告';
  }

  @override
  String tavernReqUsageInvalid(int count) {
    return '$count件のリクエストの報告値が不正';
  }

  @override
  String get tavernToolFailBudget => 'このターンのツール回数を使い切りました。振ったダイスは有効です。';

  @override
  String get tavernToolFailBatch => 'モデルが一度に要求したツールが多すぎるため、このバッチは実行されませんでした';

  @override
  String get tavernToolFailProtocol => 'モデルからのツール呼び出し形式が不正なため実行されませんでした';

  @override
  String get tavernToolFailSnapshot => 'このモデルの返信はツールを継続できないためここで停止しました';

  @override
  String get tavernToolFailReceipt => 'ツールの結果を保存できませんでした。しばらくしてからこのターンを確認してください';

  @override
  String get tavernToolFailAnchor => 'このターンの途中でチャットが変更されたため続行しませんでした';

  @override
  String get tavernToolFail => 'ツール実行中にエラーが発生しました';

  @override
  String tavernToolFailDetail(String detail) {
    return 'ツール実行中にエラーが発生しました：$detail';
  }

  @override
  String get tavernDiceUnsettled => '結果がまだ確定していません。もう一度確認できます';

  @override
  String get tavernDicePending => '前回のダイスロールがまだ確定していません';

  @override
  String get tavernDiceRecheck => 'もう一度確認';

  @override
  String get tavernDiceForget => '今回分を取り消す';

  @override
  String get tavernDiceBusy => '処理中です。このターンの生成が終わってから振ってください';

  @override
  String get tavernDiceOff => 'タバーン設定でダイスロールがオフになっています';

  @override
  String tavernDiceFailed(String detail) {
    return '振れませんでした：$detail';
  }

  @override
  String tavernDiceNotSaved(String detail) {
    return '確定できませんでした：$detail';
  }

  @override
  String get tavernChannel => 'チャンネル';

  @override
  String get tavernChannelDeepSeek => 'DeepSeek 公式';

  @override
  String get tavernChannelDeepSeekNote => 'アプリで設定したDeepSeekキーを使用';

  @override
  String get tavernChannelAdd => 'チャンネルを追加';

  @override
  String get tavernChannelEdit => 'チャンネルを編集';

  @override
  String get tavernChannelsNote => 'OpenAI 互換サービスに対応。キーは端末の安全なストレージに保存されます。';

  @override
  String get tavernChannelName => '名称';

  @override
  String get tavernChannelNameHint => '空欄の場合はURLを使用';

  @override
  String get tavernChannelBaseUrlInvalid => 'http:// または https:// で始まるURLを入力してください';

  @override
  String get tavernChannelKeyOptional => 'ローカルサーバーなどで不要な場合は空欄のままで構いません';

  @override
  String get tavernChannelKeyKept => 'キーは保存済みです。空欄にすると現在のキーを維持します';

  @override
  String get tavernChannelFetchModels => '一覧を取得';

  @override
  String get tavernChannelFetching => '取得中…';

  @override
  String tavernChannelFetchFailed(String detail) {
    return 'モデル一覧を取得できません（$detail）。モデル名を直接入力してください';
  }

  @override
  String get tavernChannelNoModels => 'このサービスはモデル一覧を返しませんでした。モデル名を直接入力してください';

  @override
  String get tavernChannelModelHint => 'プロバイダー指定のモデル名';

  @override
  String get tavernChannelModelMissing => 'モデル名を入力してください';

  @override
  String get tavernChannelPickModel => 'モデルを選択';

  @override
  String get tavernChannelSearchModels => 'モデルを検索';

  @override
  String get tavernChannelDeepSeekApi => 'DeepSeek API形式で送信';

  @override
  String get tavernChannelDeepSeekApiNote => '公式かそのまま中継するサービス用。続きの生成と思考の切り替えに対応';

  @override
  String get tavernChannelDelete => 'チャンネルを削除';

  @override
  String tavernChannelDeleteTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get tavernChannelDeleteMessage => 'キーも削除されます。使用中なら DeepSeek 公式に戻ります。';

  @override
  String get tavernChannelCopyFromApp => 'アプリのチャンネルからコピー';

  @override
  String get tavernSetupDeepSeek => 'DeepSeek APIキーを入力';

  @override
  String get tavernSetupChannelNote => 'サードパーティ・中継サイト・ローカルモデルなど';

  @override
  String tavernChannelFromApp(String name) {
    return 'タバーンの接続先をアプリ内の「$name」に切り替えました';
  }

  @override
  String get tavernModelName => 'モデル名';

  @override
  String get tavernNumberCustom => 'カスタム';

  @override
  String get tavernNumberType => '数値を入力';

  @override
  String tavernNumberRange(String min, String max) {
    return '$min から $max までの数値を入力してください';
  }

  @override
  String tavernNumberRangeWhole(String min, String max) {
    return '$min から $max までの整数を入力してください';
  }

  @override
  String get tavernTopP => 'Top P';

  @override
  String get tavernPresencePenalty => '存在ペナルティ';

  @override
  String get tavernFrequencyPenalty => '頻度ペナルティ';

  @override
  String get tavernPresetSampling => 'サンプリング';

  @override
  String get tavernChannelHeaders => 'リクエストヘッダー（任意）';

  @override
  String get tavernChannelHeadersNote => '1行に1つ、「名前: 値」の形式';

  @override
  String get tavernChannelHeadersInvalid => '各行を「名前: 値」の形式で入力してください';

  @override
  String get tavernAuxiliary => '補助モデル';

  @override
  String get tavernAuxiliaryNote => 'ディレクター・グループ発言者選択・シークレットなどのバックグラウンド処理に使用します';

  @override
  String get tavernAuxiliaryAuto => '自動';

  @override
  String get tavernAuxiliaryAutoNote => 'DeepSeek は Flash、ほかは同じモデル';

  @override
  String get tavernAuxiliaryDeepSeek => 'DeepSeek Flash';

  @override
  String get tavernChannelKeyClear => 'クリア';

  @override
  String get tavernChannelKeyCleared => '保存時にキーがクリアされます';

  @override
  String get tavernDrafts => '下書き';

  @override
  String get tavernDraftsSubtitle => '変更をいったん下書きにまとめ、確認してから本番のカードに適用できます';

  @override
  String get tavernDraftsForCard => 'AIでこのカードを編集';

  @override
  String get tavernDraftsEmpty => '下書きはまだありません';

  @override
  String get tavernDraftsEmptyOwn => '新しい下書きを作り、このカードをどう変えたいかAIに伝えてください。';

  @override
  String get tavernDraftsEmptyAll => 'キャラクターページかファイルから始められます';

  @override
  String get tavernDraftNew => '新しい下書き';

  @override
  String get tavernDraftFromFile => 'ファイルから起稿';

  @override
  String tavernDraftSeedUnsupported(String name) {
    return '$name はキャラクターカードでもロアブックでもないため起稿できません';
  }

  @override
  String get tavernDraft => '下書き';

  @override
  String get tavernDraftSubtitle => '下書きの変更はまだ本番のカードに反映されていません';

  @override
  String get tavernDraftGone => 'この下書きは既に存在しません';

  @override
  String get tavernDraftKindCharacter => 'キャラクターカード';

  @override
  String get tavernDraftKindPreset => 'プリセット';

  @override
  String tavernDraftNewSource(String name) {
    return '$name（未保存）';
  }

  @override
  String get tavernDraftGreetings => '代替オープニング';

  @override
  String tavernDraftEntry(int n) {
    return '$n件目';
  }

  @override
  String get tavernDraftNoChanges => '変更はまだありません';

  @override
  String get tavernDraftNoChangesHint => '下の入力欄からAIに変更内容を伝えてください';

  @override
  String get tavernDraftBefore => '変更前';

  @override
  String get tavernDraftAfter => '変更後';

  @override
  String get tavernDraftAbsent => '（なし）';

  @override
  String get tavernDraftRemoved => '削除';

  @override
  String get tavernDraftAppliedChange => '適用済み';

  @override
  String tavernDraftDependsOn(int n) {
    return '手前の$n件の変更と合わせて適用されます';
  }

  @override
  String get tavernDraftRemoveChange => 'この変更を下書きから外す';

  @override
  String tavernDraftApply(int n) {
    return '$n件を適用';
  }

  @override
  String get tavernDraftSaveNew => '新規として保存';

  @override
  String get tavernDraftSavedNew => '新規として保存しました';

  @override
  String get tavernDraftChecked => 'チェック完了：問題は見つかりませんでした';

  @override
  String get tavernDraftCannotApply => '正規表現とプリセットの下書きは現在プレビューのみで、適用できません';

  @override
  String tavernDraftApplied(String name) {
    return '「$name」に適用しました';
  }

  @override
  String get tavernDraftNoChange => '現在と同じ内容のため、変更はありません';

  @override
  String tavernDraftNotApplied(String reason) {
    return '適用されませんでした：$reason';
  }

  @override
  String get tavernDraftUnconfirmed => '書き込みを確認できていません。しばらくして履歴を確認してください。';

  @override
  String tavernDraftApplyUnknown(String reason) {
    return '応答がありませんでした（$reason）。もう一度タップすると同じ操作を続行します';
  }

  @override
  String tavernDraftBehind(String name) {
    return '「$name」は下書き後に変更されました。最新版で変更を確認してください。';
  }

  @override
  String get tavernDraftCatchUp => '現在のバージョンで続行';

  @override
  String get tavernDraftChangedMeanwhile => '下書きが更新されたため再読み込みしました';

  @override
  String get tavernDraftPending => '前回の書き込みが未確定のため、まだ再適用できません';

  @override
  String get tavernDraftDelete => '下書きを削除';

  @override
  String get tavernDraftDeleteTitle => 'この下書きを削除しますか？';

  @override
  String get tavernDraftDeleteBody => '下書きのみ削除されます。カードに適用済みの内容には影響しません。';

  @override
  String get tavernDraftAskHint => 'どう変えたいですか？（例：オープニングをもう少しクールに）';

  @override
  String get tavernDraftAiSend => 'AIに編集させる';

  @override
  String get tavernDraftAiStop => '停止';

  @override
  String get tavernDraftAiTitle => 'AI';

  @override
  String get tavernDraftAiRunning => '編集中…';

  @override
  String get tavernDraftAiDone => '編集が完了しました。上の変更内容を確認して適用してください';

  @override
  String get tavernDraftAiStopped => '停止しました';

  @override
  String get tavernDraftAiConflict => '途中で下書きが変更されたためAIが停止しました';

  @override
  String get tavernDraftAiBudget => '4回のリクエスト上限に達したためここで停止しました';

  @override
  String get tavernDraftAiFailed => 'エラーが発生しました';

  @override
  String get tavernDraftAiInterrupted => '中断されました（アプリが終了しました）';

  @override
  String get tavernDraftEarlier => 'これまでの依頼';

  @override
  String tavernDraftRunReceipts(int changes, int requests) {
    return '$changes回の変更・$requests回のリクエスト';
  }

  @override
  String get tavernDraftHistory => 'バージョン履歴';

  @override
  String get tavernDraftHistoryEmpty => '記録されたバージョンはまだありません';

  @override
  String get tavernDraftHistoryNote => '戻すと新しいバージョンとして保存され、後の版も残ります';

  @override
  String tavernDraftVersion(int n) {
    return 'バージョン $n';
  }

  @override
  String get tavernDraftVersionCurrent => '現在';

  @override
  String get tavernDraftRestore => 'このバージョンに戻す';

  @override
  String tavernDraftRestoreTitle(int n) {
    return 'バージョン $n に戻しますか？';
  }

  @override
  String get tavernDraftRestoreBody => '新しいバージョンとして保存されます。';

  @override
  String tavernDraftRestored(int n) {
    return 'バージョン $n に戻しました';
  }

  @override
  String get tavernDraftRestoreMoved => '途中で別の変更が入ったため、更新してからもう一度お試しください';

  @override
  String get tavernDraftPrompt => '下書きでプロンプトを確認';

  @override
  String get tavernDraftPromptSubtitle => 'この変更で次のターンに送る内容を確認';

  @override
  String get tavernDraftPromptFrom => '対象チャット';

  @override
  String get tavernDraftPromptFirst => '新しいチャットの最初の発言';

  @override
  String get tavernDraftPromptText => '次の発言（任意）';

  @override
  String get tavernDraftPromptTextHint => 'あなたが送るセリフ';

  @override
  String get tavernDraftPromptShow => 'プロンプトを見る';

  @override
  String get tavernDraftPromptComplete => 'プロンプト';

  @override
  String get tavernDraftPromptUnsupported => 'このカードの一部はプレビューで完全に再現できません';

  @override
  String get tavernDraftPromptNote => 'カードのスクリプトはプレビューでは実行されません。';

  @override
  String tavernDraftUsagePartial(String prompt, String completion) {
    return '報告済み：入力 $prompt・出力 $completion（使用量未報告のリクエストあり）';
  }

  @override
  String get tavernDraftTrial => 'テストプレイ';

  @override
  String get tavernDraftTrialSubtitle => '一時的なチャットで試します。実際の会話には影響しません';

  @override
  String get tavernDraftTrialNote => '実際にモデルを呼び出すため使用量に応じて課金されます（最大4発言）。';

  @override
  String tavernDraftTrialLine(int n) {
    return '$n発言目';
  }

  @override
  String get tavernDraftTrialMore => '発言を追加';

  @override
  String get tavernDraftTrialPlay => 'テストプレイ開始';

  @override
  String get tavernDraftTrialRunning => 'テスト中…';

  @override
  String get tavernDraftTrialDone => 'テスト完了';

  @override
  String get tavernDraftTrialUnsupported => 'この下書きはまだテストプレイできません';

  @override
  String get tavernImportFromDeepSeek => 'DeepSeekから引き継ぐ';

  @override
  String get tavernImportFromDeepSeekSubtitle => 'DeepSeekの設定からエクスポートしたZIPを選択';

  @override
  String get tavernDeepSeekTitle => 'DeepSeekのチャットを引き継ぐ';

  @override
  String tavernDeepSeekFound(int count) {
    return '$count件のチャットが見つかりました。引き継ぐものにチェックを入れてください';
  }

  @override
  String tavernDeepSeekMessages(int count) {
    return '$count件';
  }

  @override
  String get tavernDeepSeekUntitled => '無題のチャット';

  @override
  String get tavernDeepSeekAlready => '既に引き継ぎ済みです。タップして続ける';

  @override
  String tavernDeepSeekMore(int count) {
    return 'さらに表示（残り$count件）';
  }

  @override
  String tavernDeepSeekTake(int count) {
    return '引き継ぐ（$count）';
  }

  @override
  String get tavernDeepSeekTaking => '引き継ぎ中…';

  @override
  String get tavernDeepSeekNotExport => 'これはDeepSeekのエクスポートデータではありません';

  @override
  String get tavernDeepSeekNotExportMessage => 'DeepSeek の全履歴エクスポートで得た ZIP を選んでください';

  @override
  String get tavernDeepSeekFailed => '引き継げませんでした。もう一度お試しください';

  @override
  String tavernDeepSeekTaken(int count) {
    return '$count件を引き継ぎました。残りはチャット一覧にあります';
  }

  @override
  String get tavernIslandStoryWaiting => 'このメッセージのデータを読み込んでいます…';

  @override
  String tavernIslandStoryFailed(String reason) {
    return 'このメッセージのデータを読み込めませんでした：$reason';
  }

  @override
  String get tavernEditReasoning => '思考を編集';

  @override
  String get tavernBackgroundBlur => '背景画像をぼかす';

  @override
  String get tavernInspectHistoryLost => 'このターンには会話履歴がありません。プリセットの履歴設定とコンテキスト長を確認してください。';

  @override
  String get tavernInspectCacheShorter => '前回の冒頭部分だけが残っています';

  @override
  String get tavernExcludeCacheWindow => '前回のキャッシュ範囲を再利用';

  @override
  String get tavernExcludeCacheTrim => 'キャッシュの空き容量を確保';

  @override
  String get tavernLive2dLoadFailed => 'Live2D を読み込めなかったため、静止画を表示しています。';

  @override
  String get tavernPacks => 'ゲームプレイパック';

  @override
  String get tavernPacksSubtitle => '導入後、グローバル・キャラクター・チャットのいずれかに追加すると有効になります';

  @override
  String get tavernPacksEmpty => 'ゲームプレイパックはまだありません';

  @override
  String get tavernPacksEmptyNote => '.dshpack を読み込み、使う時に有効にします';

  @override
  String get tavernPackImport => 'パックをインポート';

  @override
  String tavernPackInstalled(String title, String version) {
    return '「$title」$version をインポートしました';
  }

  @override
  String tavernPackAlreadyInstalled(String title, String version) {
    return '「$title」$version は同じ内容で既にインストール済みです';
  }

  @override
  String tavernPackVersionCount(int n) {
    return '$nバージョン';
  }

  @override
  String tavernPackWithdrawnShort(String version) {
    return '$version（取り下げ済み）';
  }

  @override
  String get tavernPackWithdrawnLabel => '取り下げ済み';

  @override
  String get tavernPackShowWithdrawn => '取り下げ済みのバージョンを表示';

  @override
  String get tavernPackScopeGlobal => 'グローバルで有効';

  @override
  String get tavernPackScopeCharacter => 'このキャラクターのパック';

  @override
  String get tavernPackScopeChat => 'このチャットのパック';

  @override
  String get tavernPackForCardSubtitle => 'このカードのすべてのチャットで使用されます';

  @override
  String get tavernPackBindingsSubtitle => '変更は保存すると反映されます。先にプレビューで組み合わせ結果を確認できます';

  @override
  String get tavernPackOrderNote => '上から順に適用し、競合の結果はプレビューで確認できます。タップで版・順序・キャラクターを変更。';

  @override
  String get tavernPackAdd => 'パックを追加';

  @override
  String get tavernPackUnsaved => '未保存';

  @override
  String get tavernPackResetPending => '保存時に一度限りの状態をリセット';

  @override
  String tavernPackCastMappedCount(int n) {
    return '$n人のキャラクターと関連付け済み';
  }

  @override
  String get tavernPackRemovedBindings => '削除済み';

  @override
  String get tavernPackPickVersion => 'バージョン変更';

  @override
  String get tavernPackMoveUp => '上へ移動';

  @override
  String get tavernPackMoveDown => '下へ移動';

  @override
  String get tavernPackResetOnce => '一度限りの状態をリセット';

  @override
  String get tavernPackRestore => '元に戻す';

  @override
  String get tavernPackRemoveBinding => '削除';

  @override
  String get tavernPackSaved => '保存しました';

  @override
  String tavernPackUnanswered(String reason) {
    return '応答を受け取れませんでした：$reason。もう一度保存を押すと、同じ操作を再試行します';
  }

  @override
  String get tavernPackVersion => 'バージョン';

  @override
  String get tavernPackAddGlobal => 'グローバルに追加';

  @override
  String get tavernPackAddNote => '特定のキャラクターやチャットだけに使う場合は、キャラクターページまたはステージパネルから追加してください';

  @override
  String get tavernPackCast => 'キャラクター';

  @override
  String get tavernPackCastNote => 'インポートすると新しいキャラクターが作成され、元のカードは変更されません';

  @override
  String get tavernPackCastFromCard => '完全なキャラクターカード';

  @override
  String get tavernPackCastImportAction => 'キャラクターとしてインポート';

  @override
  String tavernPackCastImportTitle(String name) {
    return '「$name」を新しいキャラクターとしてインポートしますか？';
  }

  @override
  String get tavernPackCastImportNote => 'ライブラリに新しいキャラクターを作成します。後で版を変えても上書きされません。';

  @override
  String tavernPackCastImported(String name) {
    return '「$name」をインポートしました';
  }

  @override
  String get tavernPackCastNotAdopted => '今回はキャラクターが作成されませんでした';

  @override
  String tavernPackCastUnknown(String state) {
    return '確認できていません（$state）。後でライブラリを確認してください';
  }

  @override
  String get tavernPackCastMapping => '関連付けキャラクター';

  @override
  String get tavernPackCastMapped => '関連付け済み';

  @override
  String get tavernPackResources => 'リソース';

  @override
  String tavernPackIssueCount(int n) {
    return '$n件の注記';
  }

  @override
  String get tavernPackDeclaration => '宣言チェック';

  @override
  String get tavernPackDeclarationNote => 'conditional や opaque の部分は、状況によって有効になります。';

  @override
  String get tavernPackNothingNoted => '特記事項なし';

  @override
  String get tavernPackExportOriginal => '元のファイルをエクスポート';

  @override
  String get tavernPackWithdraw => 'このバージョンを取り下げる';

  @override
  String tavernPackWithdrawTitle(String version) {
    return '$version を取り下げますか？';
  }

  @override
  String get tavernPackWithdrawNote => '今後このバージョンは選べません。使用中のものには影響しません。';

  @override
  String get tavernPackPreview => '組み合わせをプレビュー';

  @override
  String get tavernPackPreviewSubtitle => '現在の変更内容で組み合わせて確認します（保存・実行はしません）';

  @override
  String get tavernPackPreviewSources => 'ソース';

  @override
  String get tavernPackPreviewDefinitions => '定義';

  @override
  String get tavernPackPreviewConflicts => '競合';

  @override
  String get tavernPackPreviewFields => '項目の参照元';

  @override
  String get tavernPackPreviewState => '現在の値';

  @override
  String get tavernPackPreviewNote => '結果を見るだけです。保存もモデルの呼び出しもしません';

  @override
  String get tavernPackStateUnavailable => 'このチャットにはまだ確認できる状態がありません';

  @override
  String get tavernPackStateNotValidated => '今回は現在の値の検証を行いませんでした。定義と競合の診断結果を確認してください';

  @override
  String get tavernPackStateValid => '現在の値は組み合わせ後の定義に適合しています';

  @override
  String get tavernPackStateInvalid => '現在の値は組み合わせ後の定義と一致しません';

  @override
  String get tavernPackStateMissing => 'このチャットには該当する値がありません';

  @override
  String get tavernPackCardExport => 'パックを含めてエクスポート';

  @override
  String get tavernPackCardExportSubtitle => '先にプレビューし、妨げる項目がないことを確認してからエクスポートしてください';

  @override
  String get tavernPackExportFormat => '形式';

  @override
  String get tavernPackExportCopyMedia => 'カード内の画像を含める';

  @override
  String get tavernPackExportFlattenNote => '1枚のカードにまとめると、順序・予算・タイミングが少し変わることがあります。';

  @override
  String get tavernPackExportNoResources => 'このカードで有効なパックには、カードに統合できるリソースがありません';

  @override
  String get tavernPackExportFindings => 'プレビュー結果';

  @override
  String tavernPackExportMappings(int ids, int resources) {
    return '$ids件のID・$resources件のリソースを書き換え';
  }

  @override
  String get tavernPackExportGo => 'エクスポート';

  @override
  String get tavernPackExportPreviewFirst => '先にプレビュー';

  @override
  String get tavernPackExportBlocked => 'エクスポートを妨げる項目があります';

  @override
  String get tavernPackDraftExport => 'パックとしてエクスポート';

  @override
  String tavernPackDraftExportSubtitle(int n) {
    return 'この下書きのキャラクターと $n 件の変更で新しい .dshpack を作成';
  }

  @override
  String get tavernPackDraftId => 'パックID';

  @override
  String get tavernPackDraftRoots => '含める状態パス';

  @override
  String get tavernPackDraftRootsHint => '例：/hp /items（空欄ですべて含める）';

  @override
  String get tavernPackInstallMade => 'この端末にインストール';

  @override
  String get tavernPackCommitted => '変更は反映されましたが、後続の通知に失敗しました';

  @override
  String get tavernPackVersionConflict => 'このバージョン名には別の内容があります。別の名前にしてください。';

  @override
  String get tavernPackRevisionConflict => '別の場所で設定が変更されたため更新しました。もう一度変更を確認してください';

  @override
  String get tavernPackOperationConflict => 'この操作IDは既に使用されています。もう一度やり直してください';

  @override
  String get tavernPackVersionNotFound => 'このバージョンが見つかりません';

  @override
  String get tavernPackVersionRemoved => 'このバージョンは取り下げ済みのため新しく選択できません';

  @override
  String get tavernPackTimerConflict => 'スティッキーかクールダウンが変わりました。一度限りの状態をリセットするか、インスタンスを追加してください。';

  @override
  String get tavernPackTargetGone => '対象のキャラクター・チャット・関連付けは既に存在しません';

  @override
  String get tavernPackAuthorityConflict => 'キャラクターの参照元が変更されました。更新してから再度確認してください';

  @override
  String get tavernPackCastUnproven => 'このキャラクターがこのパックからインポートされたことを確認できません';

  @override
  String get tavernPackCastOtherVersion => '関連付けられたキャラクターはこのパックの別バージョン由来です';

  @override
  String get tavernPackExportChanged => 'エクスポート元またはオプションが変更されました。もう一度プレビューしてください';

  @override
  String get tavernScripts => 'スクリプトライブラリ';

  @override
  String get tavernScriptsEmpty => 'グローバルスクリプトはまだありません';

  @override
  String get tavernScriptsEmptyMessage => 'Tavern Helper のスクリプト JSON を読み込み、全画面キャンバスで実行';

  @override
  String get tavernScriptsImport => 'スクリプトをインポート';

  @override
  String tavernScriptsImported(int count) {
    return '$count件のスクリプトをライブラリに追加しました';
  }

  @override
  String get tavernScriptsExportAll => 'すべてエクスポート';

  @override
  String get tavernScriptsOrder => '順序を変更';

  @override
  String get tavernScriptsOrderNote => '上から順に実行されます。右側のハンドルをドラッグして並べ替えてください。';

  @override
  String tavernScriptCount(int count) {
    return '$count件';
  }

  @override
  String get tavernScriptUnnamed => '無題のスクリプト';

  @override
  String get tavernScriptOpenFolder => 'フォルダを開く';

  @override
  String get tavernScriptExport => 'エクスポート';

  @override
  String get tavernScriptDelete => '削除';

  @override
  String tavernScriptDeleteTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get tavernScriptDeleteMessage => '関連する変数とボタンも一緒に削除され、元に戻せません。';

  @override
  String get tavernChatScripts => 'スクリプト';

  @override
  String get tavernChatScriptsNote => '実行順';

  @override
  String get tavernScriptSourceGlobal => 'グローバル';

  @override
  String get tavernScriptSourcePreset => 'プリセット';

  @override
  String get tavernScriptSourceCard => 'カード';

  @override
  String tavernChatScriptsSkipped(int count) {
    return '$count件のスクリプトが実行されませんでした';
  }

  @override
  String get updateSourceTitle => '更新のダウンロード元';

  @override
  String get updateSourceAutomatic => '自動';

  @override
  String get updateSourceOfficial => '公式';

  @override
  String get updateSourceCustom => 'カスタム GitHub プロキシ';

  @override
  String get updateSourceAddress => 'プロキシのアドレス';

  @override
  String get updateSourceInvalid => 'パラメータなしの HTTPS プロキシを入力してください';

  @override
  String get updateSourceHint => '失敗したときは公式からダウンロードします。';

  @override
  String get searchKwUpdateSource => 'GitHub プロキシ,ダウンロード元,ミラー,更新元';

  @override
  String get updateCheck => 'アップデートを確認';

  @override
  String get updateAutoCheck => '自動でアップデートを確認';

  @override
  String get updateAutoCheckDaily => '1日1回確認';

  @override
  String get updateTileDownloading => 'ダウンロード中';

  @override
  String updateTileDownloadingPercent(int percent) {
    return 'ダウンロード中 $percent%';
  }

  @override
  String get updateTileVerifying => '検証中';

  @override
  String get updateTileReady => 'インストール可能';

  @override
  String get updateTileInstalling => 'インストール中';

  @override
  String updateTileSkipped(String version) {
    return '$version をスキップ済み';
  }

  @override
  String updateTileNewVersion(String version) {
    return '新バージョン $version';
  }

  @override
  String get updateTileUpToDate => '最新です';

  @override
  String get updateTileUnavailable => '現在確認できません';

  @override
  String get updateUpToDate => '最新バージョンです';

  @override
  String get updateCheckUnavailable => '現在アップデートを確認できません。しばらくしてから再試行してください';

  @override
  String get updateDownloadInterrupted => 'ダウンロードが中断されました';

  @override
  String get updateDownloadInterruptedMessage => 'ネットワークが切断されたか速度が遅すぎます。再試行すると続きからダウンロードします。';

  @override
  String get updateDownloadUnavailable => 'ダウンロード先を開けませんでした';

  @override
  String get updateDownloadUnavailableMessage => 'しばらくしてから再試行するか、リリースページから手動でダウンロードしてください。';

  @override
  String get updateChecksumFailed => 'パッケージの検証に失敗しました';

  @override
  String get updateChecksumFailedMessage => 'ファイルがリリースと一致しないため削除しました。再試行してください。';

  @override
  String get updateChecksumMissing => '検証情報がありません';

  @override
  String get updateChecksumMissingMessage => '安全のためインストールしません。リリースページから入手してください。';

  @override
  String get updateStorageWriteFailed => 'パッケージを保存できませんでした';

  @override
  String get updateStorageWriteFailedMessage => '空き容量が不足している可能性があります。容量を確保してから再試行してください。';

  @override
  String get updateFreeSpaceRetry => '空き容量を確保してから再試行してください。';

  @override
  String updateSpaceRequired(String size) {
    return '約 $size の空き容量が必要です。容量を確保してから再試行してください。';
  }

  @override
  String get updateSettingsOpenFailed => 'システム設定を開けませんでした';

  @override
  String get updateSettingsOpenFailedMessage => '「設定 → アプリ → DSH Go」で「不明なアプリのインストール」を許可してください。';

  @override
  String get updateInstallCancelled => 'インストールをキャンセルしました';

  @override
  String get updateInstallCancelledMessage => 'パッケージは保存されているため、いつでも再インストールできます。';

  @override
  String get updateInstallUnconfirmed => 'インストール結果が不明です';

  @override
  String get updateInstallUnconfirmedMessage => 'システムの表示に応答してから再試行してください。パッケージは残っています。';

  @override
  String get updateSignatureUnavailable => '署名を確認できませんでした';

  @override
  String get updateSignatureUnavailableMessage => '安全のため停止しました。リリースページから再度入手してください。現在のアプリには影響ありません。';

  @override
  String get updatePackageUnreadableMessage => 'ファイルは正常ですが、Android が読み取れません。報告時は機種、Android のバージョン、エラーコードを添えてください。';

  @override
  String get updateSignatureMismatch => '署名が異なるため更新できません';

  @override
  String get updateSignatureMismatchMessage => '先に現在の版をアンインストールしてください。すべてのチャット、Linux 環境、設定が消去されます。';

  @override
  String get updateWrongPackage => '別のアプリです';

  @override
  String get updateWrongPackageMessage => 'パッケージ名がインストール済みの DSH Go と異なります。リリースページで選び直してください。';

  @override
  String get updateDowngradeBlocked => 'ダウングレードできません';

  @override
  String get updateDowngradeBlockedMessage => 'この端末のDSHの方がこのパッケージより新しいバージョンです。';

  @override
  String get updateIncompatible => 'この端末には非対応です';

  @override
  String get updateIncompatibleMessage => 'OS のバージョンまたは CPU が対応していません。';

  @override
  String get updatePackageCorrupt => 'パッケージを開けません';

  @override
  String get updatePackageCorruptMessage => 'もう一度ダウンロードしてください。';

  @override
  String get updateInstallBlocked => 'システムがブロックしました';

  @override
  String get updateInstallBlockedMessage => '危険の警告が出たら中止し、リリースページで配布元を確認してください。管理対象の端末は管理者にお問い合わせください。';

  @override
  String get updateInstallIncomplete => 'インストールが完了しませんでした';

  @override
  String get updateInstallIncompleteMessage => '再試行するか、リリースページから手動でダウンロードしてください。';

  @override
  String updateBrowserOpenFailed(String host, String path) {
    return 'ブラウザを開けませんでした。$host$path にアクセスしてください';
  }

  @override
  String updateUpToDateVersion(String version) {
    return '最新バージョン $version です';
  }

  @override
  String updateCurrentVersion(String version) {
    return '現在 $version';
  }

  @override
  String get updateNewVersionFound => '新しいバージョンがあります';

  @override
  String get updateReleaseNotes => '更新内容';

  @override
  String get updateNoReleaseNotes => 'このバージョンのリリースノートはありません。';

  @override
  String get updateInstallKeepsData => 'インストール時に終了します。チャットと設定は残ります';

  @override
  String get updateNoCompatiblePackage => 'この端末に対応するパッケージがありません';

  @override
  String get updateDownloading => 'ダウンロード中';

  @override
  String updateDownloadSource(String source) {
    return '$source 経由';
  }

  @override
  String get updateDownloadInBackgroundNote => 'この画面を閉じてもダウンロードは継続します';

  @override
  String get updateVerifyingPackage => 'パッケージを検証中…';

  @override
  String get updateVerifyingPackageNote => 'リリースと一致するか確認しています';

  @override
  String get updateInstalling => 'インストール中…';

  @override
  String get updateConfirmInstallNote => 'システムのダイアログでインストールを確認してください';

  @override
  String get updatePackageDownloaded => 'パッケージをダウンロードしました';

  @override
  String get updateReadyToInstall => '検証を通過しました。インストールできます。';

  @override
  String get updateAllowInstall => 'DSH Goによるアプリのインストールを許可';

  @override
  String get updateAllowInstallMessage => '「不明なアプリのインストール」をオンにすると、戻った後に続行します。';

  @override
  String get updateOpenReleasePage => 'リリースページを開く';

  @override
  String get updateUpdateNow => '今すぐ更新';

  @override
  String get updateSkipVersion => 'このバージョンをスキップ';

  @override
  String get updateInstallWithSystem => 'システムインストーラーでインストール';

  @override
  String get updateSystemInstallerFailed => 'システムインストーラーを開けませんでした';

  @override
  String get updateExportApk => 'パッケージを保存';

  @override
  String get updateExportApkTitle => 'パッケージを保存しますか？';

  @override
  String get updateExportApkMessage => '「ダウンロード/DSH-Go」に保存します。署名を変えると、公式の更新を上書きインストールできなくなります。';

  @override
  String updateExportApkDone(String path) {
    return '「ダウンロード/$path」に保存しました';
  }

  @override
  String get updateExportApkFailed => 'パッケージを保存できませんでした';

  @override
  String get updateStarProject => 'Starを付ける';

  @override
  String get updateCancelDownload => 'ダウンロードをキャンセル';

  @override
  String get updateDownloadInBackground => 'バックグラウンドで続行';

  @override
  String get updateVerifying => '検証中…';

  @override
  String get updateInstallingBusy => 'インストール中…';

  @override
  String get updateOpenPermissionSettings => '設定を開く';

  @override
  String updateNoAbiPackage(String abi) {
    return '$abi 用パッケージはまだありません。リリースページをご確認ください。';
  }

  @override
  String get updateNoPackage => 'パッケージはまだありません。リリースページをご確認ください。';

  @override
  String updateDownloadingPercent(int percent) {
    return 'ダウンロード中 $percent%';
  }

  @override
  String get updateDesktopInstallRestart => 'インストールして再起動';

  @override
  String get updateDesktopInstallingNote => 'アプリは終了し、更新後に自動で開きます。';

  @override
  String get updateDesktopOpenInstaller => 'インストーラーを手動で開く';

  @override
  String get updateCopyDownloadLink => 'インストーラーのリンクをコピー';

  @override
  String get updateCopyApkDetails => '確認情報をコピー';

  @override
  String get usageStatsTitle => '匿名の利用統計を送信';

  @override
  String get usageStatsSection => 'DSH Goの改善に協力';

  @override
  String get usageStatsFooter => '機能の利用回数、トークン、端末バージョンのみ。チャット、キャラクターカード、ファイル、アカウントは含みません。Google ML Kitの統計は対象外です。';

  @override
  String get usageNoticeBody => 'チャット内容や個人情報は含まれません。いつでもオフにできます。';

  @override
  String get usageUpgradeNotice => 'DSH Goの改善に役立てるため、匿名の利用統計機能を追加しました。\nチャット内容や個人情報は含まれません。';

  @override
  String get usageV4Welcome => '機能の利用状況とトークン使用量を日単位で集計します。チャット内容は含まれず、いつでもオフにできます。';

  @override
  String get usageV4Notice => '機能の利用状況、トークン使用量、クラッシュ情報を日単位で集計します。チャット内容は含まれません。';

  @override
  String get usageUpgradeLearn => '詳しく見る';

  @override
  String get usageUpgradeOff => 'オフにする';

  @override
  String get usageStatsAndroidFooter => 'チャット、ファイル、アカウントは含みません。オフでも基本的な日次アクティブ数は送信されます。';

  @override
  String viewArtifactSaved(String value) {
    return '$valueに保存しました';
  }

  @override
  String get viewDownloadFolder => 'ダウンロード/';

  @override
  String get viewArtifactNoPreview => 'プレビューできません';

  @override
  String get viewArtifactNotText => 'テキストファイルではありません';

  @override
  String get viewArtifactLarge => 'ファイルが大きすぎます';

  @override
  String get viewArtifactMissing => 'ファイルが見つかりません';

  @override
  String get viewArtifactNotFile => 'ファイルではありません';

  @override
  String get viewArtifactOpenFailed => '開けませんでした';

  @override
  String get viewArtifactMore => 'その他の操作';

  @override
  String get viewWorkspace => 'ワークスペース';

  @override
  String get viewArtifactEmpty => '空のファイル';

  @override
  String viewArtifactLines(int count) {
    return 'ファイルが大きいため先頭$count行のみ表示します';
  }

  @override
  String viewArtifactRows(int count) {
    return '先頭$count行のみ表示します';
  }

  @override
  String get viewArtifactColumns => '先頭200列のみ表示します';

  @override
  String viewArtifactWorksheet(int value) {
    return 'シート $value';
  }

  @override
  String get viewArtifactEmptySheet => '空のシート';

  @override
  String get viewArtifactEmptyTable => '空の表';

  @override
  String get viewArtifactConvertFailed => '変換できませんでした';

  @override
  String get viewArtifactConverting => 'PDFプレビューに変換中…';

  @override
  String get viewArtifactImageFailed => 'この画像を表示できません';

  @override
  String get viewArtifactPhoneOpen => '端末のアプリで開く';

  @override
  String get viewArtifactPdfFailed => 'このPDFを開けません。ほかのアプリでお試しください';

  @override
  String viewArtifactPages(int count) {
    return '全$countページ';
  }

  @override
  String viewArtifactPage(int value) {
    return '$valueページ';
  }

  @override
  String get viewBalanceInvalidKey => 'キーが無効なため残高を確認できません';

  @override
  String get viewBalancePrefix => '残高 ';

  @override
  String get viewBalanceLowSuffix => '・残高不足';

  @override
  String get viewBalanceUnavailableSuffix => '・利用不可';

  @override
  String get viewBalanceTopUp => 'チャージ';

  @override
  String get viewBalanceTitle => 'DeepSeek残高';

  @override
  String get viewBalanceKeyRequired => 'APIキーを入力すると残高を確認できます';

  @override
  String get viewBalanceKeyInvalid => 'APIキーが無効なため残高を確認できません';

  @override
  String viewBalancePaid(String value) {
    return 'チャージ分 $value';
  }

  @override
  String viewBalanceGranted(String value) {
    return '付与分 $value';
  }

  @override
  String get viewBalanceLow => '残高不足';

  @override
  String get viewBalanceUnavailable => '現在利用できません';

  @override
  String get viewBalanceChecking => '残高を確認中…';

  @override
  String get viewBalanceCheckFailed => '現在残高を確認できません';

  @override
  String get viewBalanceNoAlert => '通知しない';

  @override
  String get viewBalanceBannerHidden => '今回の起動中は残高通知を表示しません';

  @override
  String get viewBalanceTurnOff => '通知をオフ';

  @override
  String viewBalanceBelow(String value) {
    return '$value未満';
  }

  @override
  String get viewBalanceAlert => '低残高アラート';

  @override
  String get viewBalanceThreshold => '通知しきい値';

  @override
  String get viewBalanceGoTopUp => 'チャージへ';

  @override
  String viewBalanceRemaining(String value) {
    return '残高はあと$valueです';
  }

  @override
  String get viewBalanceModelDisabled => '残高不足のためモデルを停止しました';

  @override
  String get viewBalanceRestore => 'チャージ後に再開';

  @override
  String get viewUiIncomplete => 'ビューの生成が完了していません';

  @override
  String get viewUiInvalid => 'このビューは書式エラーがあります';

  @override
  String get viewUiResend => '再送信を依頼';

  @override
  String viewChartUnit(String value) {
    return '単位：$value';
  }

  @override
  String viewChartSeries(int value) {
    return '系列 $value';
  }

  @override
  String get viewChartTotal => '合計';

  @override
  String get viewChartBar => '棒グラフ';

  @override
  String get viewChartHorizontalBar => '横棒グラフ';

  @override
  String get viewChartLine => '折れ線グラフ';

  @override
  String get viewChartDonut => 'ドーナツチャート';

  @override
  String viewUiResendMessage(Object value) {
    return '前の dsh-ui ビューを表示できませんでした：$value。修正して再送信してください。';
  }

  @override
  String viewUiBytesLimit(int first, int second) {
    return 'ビューが$firstバイトあり、上限の$secondバイトを超えています';
  }

  @override
  String get viewUiEmptyCode => 'コードブロックが空です';

  @override
  String viewUiInvalidJson(String message) {
    return '有効なJSONではありません（$message）';
  }

  @override
  String get viewUiJsonRepaired => 'コメントまたは末尾カンマを無視しました';

  @override
  String get viewUiExpectedObject => 'コンポーネントオブジェクトである必要があります';

  @override
  String viewUiDepthLimit(int first, int second) {
    return '階層が$first層あり、上限の$second層を超えています';
  }

  @override
  String get viewUiMissingType => 'type がありません';

  @override
  String viewUiUnknownComponent(String value) {
    return '不明なコンポーネント $value';
  }

  @override
  String viewUiAvailableTypes(String first, String second) {
    return '$first；利用可能：$second';
  }

  @override
  String viewUiExpectedChildren(int limit) {
    return '1〜$limit個のコンポーネントの配列である必要があります';
  }

  @override
  String viewUiHiddenItems(int count) {
    return '省略済み：ほか$count件が非表示です';
  }

  @override
  String viewUiNodeLimit(int first, int second) {
    return 'コンポーネントが$first個を超えたため、末尾$second件を省略しました';
  }

  @override
  String viewUiChildLimit(int first, int second) {
    return '項目が$first件を超えたため、末尾$second件を省略しました';
  }

  @override
  String get viewUiExpectedString => '文字列である必要があります';

  @override
  String viewUiTextLimit(int first, int second) {
    return '$first文字あり、上限の$second文字を超えています';
  }

  @override
  String get viewUiTextTruncated => '省略済み：文字数が長すぎます';

  @override
  String get viewUiExpectedFinite => '有限の数値である必要があります';

  @override
  String get viewUiYes => 'はい';

  @override
  String get viewUiNo => 'いいえ';

  @override
  String get viewUiExpectedStringNumber => '文字列または数値である必要があります';

  @override
  String viewUiUnknownTone(String value) {
    return '不明な tone $value を無視しました。利用可能：good, warn, bad';
  }

  @override
  String viewUiUnknownChart(String value) {
    return '不明なチャート $value のため棒グラフとして描画しました。利用可能：bar, hbar, line, donut';
  }

  @override
  String get viewUiExpectedCategories => '空でないラベル配列である必要があります';

  @override
  String viewUiCategoryLimit(int first, int second) {
    return 'カテゴリが$first個あり、上限の$second個を超えています';
  }

  @override
  String viewUiFirstPoints(int limit) {
    return '先頭$limit個の点のみ表示します';
  }

  @override
  String viewUiExpectedSeries(String shape) {
    return '各要素が $shape である空でない配列である必要があります';
  }

  @override
  String get viewUiSkippedSeries => '数値の配列である必要があります。この系列をスキップしました';

  @override
  String viewUiValuesCategories(int first, int second) {
    return '値$first個に対してカテゴリ$second個のため、余分を切り捨て不足を空欄にしました';
  }

  @override
  String viewUiNonFiniteValues(int count) {
    return '有限数でない値$count個を空欄にしました';
  }

  @override
  String get viewUiNoSeries => '描画できる系列がありません';

  @override
  String viewUiDonutSeries(int count) {
    return 'ドーナツチャートは1系列のみ描画するため、残りの$count系列を無視しました';
  }

  @override
  String get viewUiFirstSeries => '最初の1系列のみ描画します';

  @override
  String viewUiSeriesLimit(int first, int second) {
    return '系列が$first組あり、上限の$second組を超えています';
  }

  @override
  String viewUiFirstSeriesCount(int limit) {
    return '先頭$limit系列のみ表示します';
  }

  @override
  String get viewUiNoFiniteValues => '有効な有限数値がありません';

  @override
  String viewUiTruncated(String value) {
    return '省略済み：$value';
  }

  @override
  String viewUiExpectedCompare(int limit, String shape) {
    return '各要素が $shape である2〜$limit件の配列である必要があります';
  }

  @override
  String viewUiItemLimit(int first, int second) {
    return '$first件あり、上限の$second件を超えています';
  }

  @override
  String viewUiFirstItems(int limit) {
    return '先頭$limit件のみ表示します';
  }

  @override
  String viewUiSkippedCompare(String shape) {
    return '$shape である必要があります。スキップしました';
  }

  @override
  String get viewUiSkippedItemLabel => '空でない文字列である必要があります。この項目をスキップしました';

  @override
  String viewUiRowLimit(int first, int second) {
    return '$first行あり、上限の$second行を超えています';
  }

  @override
  String get viewUiSkippedRow => '[名前, 値] である必要があります。スキップしました';

  @override
  String get viewUiNoItems => '描画できる項目がありません';

  @override
  String viewUiFirstRows(int limit) {
    return '各項目とも先頭$limit行のみ表示します';
  }

  @override
  String viewUiExpectedSteps(String shape) {
    return '各要素が $shape である空でない配列である必要があります';
  }

  @override
  String viewUiStepLimit(int first, int second) {
    return '$firstステップあり、上限の$secondステップを超えています';
  }

  @override
  String viewUiFirstSteps(int limit) {
    return '省略済み：先頭$limitステップのみ表示します';
  }

  @override
  String viewUiSkippedStep(String shape) {
    return '$shape である必要があります。スキップしました';
  }

  @override
  String viewUiUnknownStatus(String value) {
    return '不明なステータス $value のため todo として描画しました。利用可能：done, current, todo, failed';
  }

  @override
  String get viewUiNoSteps => '描画できるステップがありません';

  @override
  String viewUiUnknownCalloutTone(String value) {
    return '不明な tone $value のため info として描画しました。利用可能：info, good, warn, bad';
  }

  @override
  String viewUiExpectedOptions(int limit, String shape) {
    return '各要素が $shape である1〜$limit個の選択肢配列である必要があります';
  }

  @override
  String viewUiOptionLimit(int first, int second) {
    return '選択肢が$first個あり、上限の$second個を超えています';
  }

  @override
  String viewUiFirstOptions(int limit) {
    return '省略済み：先頭$limit個の選択肢のみ表示します';
  }

  @override
  String viewUiDuplicateLabel(String value) {
    return '重複した label $value をスキップしました';
  }

  @override
  String get viewUiNoOptions => '使用できる選択肢がありません';

  @override
  String viewUiSummaryBody(String value) {
    return '[ビュー] $value';
  }

  @override
  String viewUiSummaryTitleBody(String first, String second) {
    return '[ビュー] $first：$second';
  }

  @override
  String get viewUiSummaryInvalid => '[ビュー]（書式エラーのため表示できませんでした）';

  @override
  String viewUiSummaryText(String value) {
    return 'テキスト：$value';
  }

  @override
  String viewUiSummaryChart(String summary) {
    return 'チャート：$summary';
  }

  @override
  String viewUiSummaryCompare(String value) {
    return '比較：$value';
  }

  @override
  String viewUiSummarySteps(String value) {
    return 'ステップ：$value';
  }

  @override
  String viewUiSummaryCallout(String value) {
    return '補足：$value';
  }

  @override
  String viewUiSummaryOptions(String value) {
    return '選択肢：$value';
  }

  @override
  String viewUiSummaryConfirm(String first, String second) {
    return '確認：$first/$second';
  }

  @override
  String viewUiReplyChoice(String value) {
    return '選択：$value';
  }

  @override
  String viewUiReplyConfirm(String value) {
    return '確認：$value';
  }

  @override
  String viewUiReplyCancel(String value) {
    return 'キャンセル：$value';
  }

  @override
  String viewUiReplyOther(String value) {
    return 'その他：$value';
  }

  @override
  String get viewUiFreeTextHint => 'その他（自由入力）';

  @override
  String viewUiChosenOther(String value) {
    return '入力済み：$value';
  }

  @override
  String viewUiChosen(String value) {
    return '選択済み：$value';
  }

  @override
  String get viewUiConfirmed => '確認済み';

  @override
  String viewUiConfirmedValue(String value) {
    return '確認済み：$value';
  }

  @override
  String viewUiCancelledValue(String value) {
    return 'キャンセル済み：$value';
  }

  @override
  String get viewUiReplied => '返信済み';

  @override
  String get viewUiGenerating => 'ビューを生成中';

  @override
  String get viewUiReplyAfterEnd => '返信の完了後に選択できます';

  @override
  String get viewUiExpired => '期限切れ';

  @override
  String get viewUiNotStarted => '未開始';

  @override
  String get viewUiMultiple => '複数選択可';

  @override
  String get viewSuggestWorkspace => 'ワークスペースを見る';

  @override
  String get viewSuggestWorkspacePrompt => 'ワークスペースにあるファイルやプロジェクトを確認して、簡潔に紹介してください。';

  @override
  String get viewSuggestWordCount => 'スクリプトを書く';

  @override
  String get viewSuggestWordCountPrompt => 'テキストファイル内で出現頻度の高い上位20語を集計するPythonスクリプトを書いて実行し、結果を見せてください。';

  @override
  String get viewSuggestNode => 'プロジェクトを作成';

  @override
  String get viewSuggestNodePrompt => 'ワークスペースにTypeScriptと最小限のユニットテストを備えたNode.jsプロジェクトを新規作成してください。';

  @override
  String get viewSuggestGit => 'Gitを解説';

  @override
  String get viewSuggestGitPrompt => '具体例を使って git rebase と git merge の違いと、それぞれの使い分けを説明してください。';

  @override
  String get viewSuggestWorkspaceHint => 'ファイルとプロジェクトを一覧';

  @override
  String get viewSuggestWordCountHint => '単語頻度を集計して実行';

  @override
  String get viewSuggestNodeHint => 'テスト付きNode.js';

  @override
  String get viewSuggestGitHint => 'rebaseとmergeの違い';

  @override
  String get viewTipNext => '次のヒント';

  @override
  String viewTipLabel(String value) {
    return 'ヒント：$value';
  }

  @override
  String get viewTipSteer => '生成中に送信ボタンを長押しすると、軌道修正・キュー追加・割り込みができます';

  @override
  String get viewTipMidRun => 'AIの作業中でもメッセージを送れます。次のステップですぐ確認されます';

  @override
  String get viewTipSlash => '/ を入力するとコマンドを呼び出せます（コンテキスト圧縮・モデル切替など）';

  @override
  String get viewTipMention => '@ を入力するとワークスペースのファイルや別のチャットを直接参照できます';

  @override
  String get viewTipReplyMenu => 'AIの返信を長押しすると、コピー・引用・再生成ができます';

  @override
  String get viewTipEditResend => '自分のメッセージを長押しして編集・再送信しても、元のチャットは残ります';

  @override
  String get viewTipQuote => '返信の一部を選択して「引用」をタップすると、その部分だけ深掘りできます';

  @override
  String get viewTipTitleDetails => '上部のチャットタイトルをタップすると、変更履歴・ファイル・ターミナルを見られます';

  @override
  String get viewTipContextRing => '＋ボタンの外側のリングはコンテキスト使用量です。タップして詳細を確認できます';

  @override
  String get viewTipDrawerMenu => 'サイドバーのチャットを長押しすると、ピン留め・名前変更・アーカイブができます';

  @override
  String get viewTipSearch => '全文検索対応のホストでは、タイトルだけでなくチャット本文も検索できます';

  @override
  String get viewTipSettingsSearch => 'サイドバーの設定ボタンを長押しすると、設定項目を直接検索できます';

  @override
  String get viewTipQuickPanel => 'チャット画面で左へスワイプすると、クイックパネルが開きます';

  @override
  String get viewTipFolderNewChat => 'サイドバーのフォルダを長押しすると、その中ですぐ新しいチャットを始められます';

  @override
  String get viewTipSwitchHost => 'サイドバー下部のホスト名をタップすると、パソコン上のDSHに切り替えられます';

  @override
  String get viewTipPasteImage => 'キーボードのスクリーンショットや画像は、そのまま入力欄に貼り付けられます';

  @override
  String get viewTipLauncher => 'アプリアイコンを長押しすると、音声質問や新しいチャットをすぐ開けます';

  @override
  String get viewTipPetBubble => 'ペットが吹き出しを出したときにタップすると、待っているチャットへ移動します';

  @override
  String get viewTipPetPlay => 'ペットを3回連打するとくすぐり反応、長押しでペットを切り替えられます';

  @override
  String get viewTipActivityStrip => '生成中にステータスバーをタップすると、このターンの詳細トレースを見られます';

  @override
  String get viewTipImageZoom => '画像表示中はダブルタップやピンチで拡大縮小、長押しで保存できます';

  @override
  String get viewTipQueuedRecall => '送信待ちのメッセージは入力欄へ戻して編集し直せます';

  @override
  String get viewTipKeyboard => 'キーボード接続時：Ctrl+Enterで送信、Escを2回押して停止';

  @override
  String get viewTipShareIn => 'ほかのアプリから文字や画像をDSH Goへ共有すると、すぐ新しいチャットを始められます';

  @override
  String get viewTipShareSelect => 'チャット共有時は長押ししてなぞると、複数のメッセージをまとめて選べます';

  @override
  String get viewTipChartDrag => '返信内のチャートは左右にドラッグして各ポイントの数値を確認できます';

  @override
  String get viewTipCopyPath => '変更カード内のファイルを長押しすると、ファイルパスをコピーできます';

  @override
  String get viewTipCompanion => '「コンパニオンルーム」はホスト切替パネルの中にあります';

  @override
  String get viewTipAnswerInline => 'AIから質問されたときは、入力欄にそのまま入力すれば回答できます';

  @override
  String get viewTipWallpaper => '壁紙はドラッグや拡大縮小に加えて、ぼかしや明るさも調整できます';

  @override
  String get viewTipModelHere => 'この場でモデル・プリセット・権限を変更できます（このチャットのみ適用）';

  @override
  String get viewNewChatFolder => 'フォルダ';

  @override
  String get viewNewChatPresetTitle => 'このチャットのプリセット';

  @override
  String get viewNewChatPermissionTitle => 'このチャットの権限';

  @override
  String get viewNewChatDefault => 'デフォルト';

  @override
  String get viewNewChatUnavailable => '利用不可';

  @override
  String get viewNewChatChange => '変更';

  @override
  String get viewNewChatPermissionGone => '以前の権限が使えません。選び直してください。';

  @override
  String get viewNewChatModesFailed => 'プリセットまたは権限を設定できなかったため、メッセージは送信されませんでした';

  @override
  String get viewGreetingMorning => 'おはようございます';

  @override
  String get viewGreetingNoon => 'こんにちは';

  @override
  String get viewGreetingAfternoon => 'こんにちは';

  @override
  String get viewGreetingEvening => 'こんばんは';

  @override
  String get viewGreetingNight => '遅くまでお疲れさまです';

  @override
  String get viewEmptySubtitle => '今日は何をしましょうか？';

  @override
  String get viewEmptyStarting => 'エンジンを起動中…';

  @override
  String get viewEmptyConnecting => 'エンジンに接続中…';

  @override
  String get viewEmptyDisconnected => 'エンジン未接続';

  @override
  String get viewEmptyReconnect => '再接続';

  @override
  String viewEmptyWorkspace(String value) {
    return '「$value」内';
  }

  @override
  String get viewEmptySwitchWorkspace => 'ワークスペースを切り替え';

  @override
  String get viewEmptyHostDefaultDirectory => 'ホストの既定フォルダ';

  @override
  String get viewScheduleTitle => '自動化タスク';

  @override
  String get viewScheduleRefreshFailed => '更新できませんでした';

  @override
  String get viewScheduleNone => '進行中のタスクはありません';

  @override
  String viewScheduleNext(String value) {
    return '次回 $value';
  }

  @override
  String get viewScheduleUntitled => '無題のタスク';

  @override
  String get viewScheduleSendFailed => '送信できませんでした';

  @override
  String get viewScheduleEnded => '終了済み';

  @override
  String get viewScheduleUpcoming => '次回の予定';

  @override
  String get viewScheduleSending => '送信中…';

  @override
  String get viewScheduleRunNow => '今すぐ実行';

  @override
  String get viewScheduleManage => '管理';

  @override
  String viewScheduleToday(String value) {
    return '今日 $value';
  }

  @override
  String viewScheduleTomorrow(String value) {
    return '明日 $value';
  }

  @override
  String viewScheduleYesterday(String value) {
    return '昨日 $value';
  }

  @override
  String viewScheduleWeekday(String first, String second) {
    return '$first曜 $second';
  }

  @override
  String get viewScheduleDue => 'まもなく実行';

  @override
  String viewScheduleDaysAhead(int count) {
    return '$count日後';
  }

  @override
  String viewScheduleDaysOverdue(int count) {
    return '$count日超過';
  }

  @override
  String viewScheduleSingleLabel(String title) {
    return '自動化タスク：$title';
  }

  @override
  String viewScheduleCountLabel(int count) {
    return '$count件の自動化タスク';
  }

  @override
  String get viewModelSelect => 'モデルを選択';

  @override
  String get viewModelThinkingOff => 'オフ';

  @override
  String get viewModelThinkingMinimal => '最小';

  @override
  String get viewModelThinkingLow => '低';

  @override
  String get viewModelThinkingMedium => '中';

  @override
  String get viewModelThinkingHigh => '高';

  @override
  String get viewModelThinkingMax => '最大';

  @override
  String viewModelLabel(String value) {
    return 'モデル：$value';
  }

  @override
  String viewModelEffortLabel(String value) {
    return '思考レベル $value';
  }

  @override
  String get viewModelLoadFailed => 'モデル一覧の読み込みに失敗しました';

  @override
  String get viewModelDisconnected => 'エンジン未接続';

  @override
  String get viewModelConnectHint => '接続するとモデルを選択できます';

  @override
  String get viewModelEffort => '思考レベル';

  @override
  String get viewModelKeyRequired => 'APIキーが必要です';

  @override
  String get viewModelProvidersHint => 'DeepSeekおよびその他のモデルチャンネルに対応';

  @override
  String get viewModelEnterKey => 'APIキーを入力';

  @override
  String get viewModelAddProvider => 'ほかのチャンネルを追加';

  @override
  String get viewModelNone => '利用可能なモデルがありません';

  @override
  String get viewModelKeyHint => 'キーがまだ有効になっていないか期限切れの可能性があります';

  @override
  String get viewModelManageProviders => 'チャンネルを管理';

  @override
  String get viewContinuePrompt => '添付したチャットの続きを話してください：';

  @override
  String viewContinueRange(int first, int second, int third) {
    return '第$first〜$secondターン（全$thirdターン）';
  }

  @override
  String viewContinueHeader(String value) {
    return '> 共有されたDSH Goチャット・$value\n';
  }

  @override
  String get viewContinueUser => '\n## ユーザー\n\n';

  @override
  String viewImageCount(int count) {
    return '画像$count枚';
  }

  @override
  String viewContinueAttachments(String value) {
    return '\n（添付：$value）\n';
  }

  @override
  String get viewContinueAssistant => '\n## アシスタント\n\n';

  @override
  String get viewContinueInterrupted => '\n（返信が中断されました）\n';

  @override
  String get viewContinueFailed => '（失敗）';

  @override
  String get viewContinueDeclined => '（拒否されました）';

  @override
  String get viewContinueCancelled => '（キャンセル済み）';

  @override
  String get viewLinkWeek => '7日間';

  @override
  String get viewLinkMonth => '30日間';

  @override
  String get viewLinkForever => '無期限';

  @override
  String get viewShareChat => 'チャット';

  @override
  String get viewShareNoPermission => 'ストレージ権限がないため保存できませんでした';

  @override
  String get viewShareOpenFailed => '共有メニューを開けませんでした';

  @override
  String get viewShareLinkFailed => 'リンクを作成できませんでした。しばらくしてからお試しください';

  @override
  String viewShareLinkText(String first, String second) {
    return '「$first」・DSH Goチャット\n$second';
  }

  @override
  String get viewShareEmpty => 'このチャットにはまだ内容がありません';

  @override
  String viewShareMessageCount(int count) {
    return '$count件のメッセージ';
  }

  @override
  String viewShareToolCount(int count) {
    return 'ツール呼び出し$count回';
  }

  @override
  String get viewShareFileHint => 'DSH Goで再生して続きを話せます';

  @override
  String get viewShareWebHint => 'オフラインでもあらゆるブラウザで開けます';

  @override
  String get viewShareMarkdownHint => 'プレーンテキストでどこでも読めます';

  @override
  String get viewShareLinkHint => 'エンドツーエンド暗号化。サーバーは内容を読めません';

  @override
  String get viewSharePreview => 'プレビュー';

  @override
  String get viewShareWhole => 'チャット全体';

  @override
  String get viewShareScopeReply => 'この返信';

  @override
  String get viewShareScopePicked => '選択したメッセージ';

  @override
  String get viewShareThinking => '思考プロセス';

  @override
  String get viewShareIncludeTools => 'ツール呼び出し';

  @override
  String get viewShareChatFile => 'チャットファイル';

  @override
  String get viewShareWebPage => 'Webページ';

  @override
  String get viewShareLink => 'リンク';

  @override
  String get viewShareAsImage => '画像';

  @override
  String get viewShareAsFile => 'ファイル';

  @override
  String get viewShareAsText => 'テキスト';

  @override
  String get viewShareRecap => '振り返り';

  @override
  String get viewShareRecapHint => '読み込み済みのメッセージから抜粋。共有前に個人情報を確認してください。';

  @override
  String get viewShareRecapSpan => 'メッセージの時間幅';

  @override
  String get viewShareRecapCommands => 'シェルの呼び出し';

  @override
  String get viewShareRecapWrites => '成功した書き込み・編集の呼び出し';

  @override
  String get viewShareRecapFailures => '失敗したツールの呼び出し';

  @override
  String get viewShareRecapPrompt => '最初の質問の抜粋';

  @override
  String get viewShareRecapReply => '直近の回答の抜粋';

  @override
  String get viewShareRedacted => '機密キーをマスク済み';

  @override
  String get viewShareAdjust => '調整';

  @override
  String viewShareTooLarge(int value) {
    return '$value MBを超えています。範囲を狭めてください';
  }

  @override
  String get viewShareCreateLink => 'リンクを作成';

  @override
  String get viewShareStop => '共有を停止';

  @override
  String get viewShareStopTitle => '共有を停止しますか？';

  @override
  String get viewShareStopped => '共有を停止しました';

  @override
  String get viewQrCode => 'QRコード';

  @override
  String viewShareTurn(int value) {
    return '第$valueターン';
  }

  @override
  String get viewReplayContinue => '続きを話す';

  @override
  String viewReplayTurns(int first, int second) {
    return '第$first〜$secondターン';
  }

  @override
  String viewReplaySeconds(int count) {
    return '$count秒';
  }

  @override
  String viewReplayMinutes(int count) {
    return '$count分';
  }

  @override
  String get viewReplayFull => '全文';

  @override
  String get viewReplayPause => '一時停止';

  @override
  String get viewReplayRestart => '最初から再生';

  @override
  String get viewReplayPlay => '再生';

  @override
  String viewReplaySpeed(int value) {
    return '再生速度 $value×';
  }

  @override
  String get viewTemplatePaper => 'ペーパー';

  @override
  String get viewTemplateGlass => 'グラス';

  @override
  String get viewTemplateCard => 'カード';

  @override
  String get viewShareProjectQr => 'プロジェクトQRコード';

  @override
  String get viewShareBrandLine => 'スマホで使うDSH・スキャンして入手';

  @override
  String get viewShareBrandLineNoQr => 'スマホで使うDSH';

  @override
  String viewShareSteps(int count) {
    return '$countステップ';
  }

  @override
  String get viewShareWebSearch => 'Web検索';

  @override
  String get viewShareOpenPage => 'Webページを開く';

  @override
  String get viewShareRunCommand => 'コマンド実行';

  @override
  String get viewShareReadFile => 'ファイル閲覧';

  @override
  String get viewShareEditFile => 'ファイル編集';

  @override
  String get viewShareSubagent => 'サブエージェント';

  @override
  String get viewShareSkill => 'スキル使用';

  @override
  String get viewSharePresentFiles => 'ファイル出力';

  @override
  String get viewShareWorkflow => 'ワークフロー';

  @override
  String get viewSharePlugin => 'プラグイン呼び出し';

  @override
  String get viewShareStars => 'Star';

  @override
  String viewSharePluginTitle(String value) {
    return 'DSHプラグイン「$value」';
  }

  @override
  String viewShareInstallCommand(String value) {
    return 'インストール：dsh plugin add $value';
  }

  @override
  String viewSharePhoneInstall(String value) {
    return 'スマホでワンタップ導入：$value';
  }

  @override
  String get viewShareImages => '画像';

  @override
  String get viewSharePickMessages => 'メッセージを選択';

  @override
  String viewShareDoneCount(int count) {
    return '完了（$count）';
  }

  @override
  String get viewShareImageMarker => '〔画像〕';

  @override
  String viewShareImagesMarker(int count) {
    return '〔画像$count枚〕';
  }

  @override
  String get viewShareYou => 'あなた';

  @override
  String get viewShareImageFailed => '画像を作成できませんでした。もう一度お試しください';

  @override
  String get viewShareQuestion => '質問';

  @override
  String get viewShareModelSteps => 'モデルと手順';

  @override
  String get viewShareImagePreview => '共有画像プレビュー';

  @override
  String get viewShareSaveImage => '画像を保存';

  @override
  String viewScheduleHoursAhead(int count) {
    return '$count時間後';
  }

  @override
  String viewScheduleHoursOverdue(int count) {
    return '$count時間超過';
  }

  @override
  String viewScheduleMinutesAhead(int count) {
    return '$count分後';
  }

  @override
  String viewScheduleMinutesOverdue(int count) {
    return '$count分超過';
  }

  @override
  String viewScheduleSecondsAhead(int count) {
    return '$count秒後';
  }

  @override
  String viewScheduleSecondsOverdue(int count) {
    return '$count秒超過';
  }

  @override
  String viewScheduleDate(String date, String clock) {
    return '$date $clock';
  }

  @override
  String viewScheduleYearDate(String year, String date, String clock) {
    return '$year年$date $clock';
  }

  @override
  String viewScheduleWeekdayName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': '月',
      '2': '火',
      '3': '水',
      '4': '木',
      '5': '金',
      '6': '土',
      'other': '日',
    });
    return '$_temp0';
  }

  @override
  String viewReplayDate(String month, int day) {
    return '$month月$day日';
  }

  @override
  String viewReplayHours(int count) {
    return '$count時間';
  }

  @override
  String viewReplayHoursMinutes(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String viewUiHundredMillion(String value) {
    return '$value億';
  }

  @override
  String viewUiTenThousand(String value) {
    return '$value万';
  }

  @override
  String viewUiMillion(String value) {
    return '${value}M';
  }

  @override
  String get viewListSeparator => '、';

  @override
  String get viewAttachmentSeparator => '、';

  @override
  String viewUiInvalidJsonOffset(String message, int offset) {
    return '有効なJSONではありません（$message、$offset文字目付近）';
  }

  @override
  String get viewUiUnavailableChart => 'チャートを表示できません';

  @override
  String get viewUiUnavailableMetric => '指標を表示できません';

  @override
  String get viewUiUnavailableCompare => '比較を表示できません';

  @override
  String get viewUiUnavailableSteps => 'ステップを表示できません';

  @override
  String get viewUiUnavailableCallout => '補足を表示できません';

  @override
  String get viewUiUnavailableOptions => '選択肢を表示できません';

  @override
  String get viewUiUnavailableConfirm => '確認を表示できません';

  @override
  String get viewUiUnavailableText => 'テキストを表示できません';

  @override
  String get viewUiUnavailableGroup => 'このグループを表示できません';

  @override
  String get viewUiUnavailablePart => 'この部分を表示できません';

  @override
  String viewScheduleSingleNextLabel(String title, String when) {
    return '自動化タスク：$title、次回$when';
  }

  @override
  String viewScheduleCountNextLabel(int count, String when) {
    return '$count件の自動化タスク、次回$when';
  }

  @override
  String get viewUiSkippedStepLabel => '文字列である必要があります。このステップをスキップしました';

  @override
  String viewLabeledValue(String label, String value) {
    return '$label：$value';
  }

  @override
  String viewDescribedValue(String label, String description) {
    return '$label、$description';
  }

  @override
  String get viewSemicolonSeparator => '；';

  @override
  String viewChartSemantics(String kind, String data) {
    return '$kind。$data';
  }

  @override
  String viewMetricSemantics(String label, String value) {
    return '$label $value';
  }

  @override
  String viewMetricCaptionSemantics(String label, String value, String caption) {
    return '$label $value、$caption';
  }

  @override
  String viewScheduleZone(String rule, String city, String offset) {
    return '$rule（$city・$offset）';
  }

  @override
  String viewContinueNotice(String text) {
    return '\n（$text）\n';
  }

  @override
  String viewShareAltMarker(String alt) {
    return '〔$alt〕';
  }

  @override
  String get viewModelThinkingXhigh => '超高度';

  @override
  String viewUiDialectWebOnly(String kind) {
    return '$kind・Web版で表示';
  }

  @override
  String get viewUiDialectKindInteractive => 'インタラクティブ要素';

  @override
  String get viewUiDialectKindChart => 'チャート';

  @override
  String get viewUiDialectKindDiagram => '図解';

  @override
  String get viewUiDialectKindImage => '画像';

  @override
  String get viewUiDialectKindAudio => '音声';

  @override
  String get viewUiDialectKindVideo => '動画';

  @override
  String get viewUiDialectKindScene => '3Dシーン';

  @override
  String get viewUiDialectKindFiles => 'ファイルツリー';

  @override
  String get viewUiDialectKindMap => '地図';

  @override
  String get viewUiDialectKindOther => 'この部分';

  @override
  String get viewUiDialectInvalid => 'このブロックはWeb版で表示されます';

  @override
  String get viewUiDialectNote => 'Web版で表示';

  @override
  String get viewShowSource => 'ソースを見る';

  @override
  String get viewShowRendered => '表示を見る';

  @override
  String get viewPageClosed => 'ページを閉じました';

  @override
  String get viewPreviewBackdrop => '背景を変更';

  @override
  String get viewAudioUnsupported => 'この端末ではこの音声を直接再生できません';

  @override
  String viewZipSummary(int count, String size) {
    return '$count件のファイル・展開後 $size';
  }

  @override
  String get viewZipFilter => 'ファイルを絞り込む';

  @override
  String get viewZipNoMatch => '一致するファイルがありません';

  @override
  String get viewZipEmpty => 'アーカイブが空です';

  @override
  String get viewZipUnreadable => 'アーカイブ内の目次を読み込めません';

  @override
  String get viewZipEncrypted => '暗号化済み';

  @override
  String get viewAudioBack => '15秒戻る';

  @override
  String get viewAudioForward => '15秒進む';

  @override
  String get viewPlaybackSpeed => '再生速度';

  @override
  String get viewUiPlotRange => '範囲は [最小, 最大] の形式で指定してください';

  @override
  String get viewUiPlotEmpty => '描画できる関数・点・マーカーがありません';

  @override
  String get viewUiQuizAnswer => 'answer には0始まりのインデックスか選択肢の原文を指定してください';

  @override
  String viewUiSummaryPlot(String value) {
    return '関数グラフ：$value';
  }

  @override
  String viewUiSummaryQuiz(String value) {
    return 'クイズ：$value';
  }

  @override
  String viewUiReplyForm(String value) {
    return '送信：$value';
  }

  @override
  String get viewUiSubmitted => '送信済み';

  @override
  String viewUiSubmittedValue(String value) {
    return '送信済み：$value';
  }

  @override
  String get viewUiSubmitAfterEnd => '返信の完了後に送信できます';

  @override
  String get viewUiQuizCorrect => '正解です';

  @override
  String get viewUiQuizWrong => 'もう少し考えてみましょう';

  @override
  String viewUiQuizAnswerIs(String value) {
    return '正解：$value';
  }

  @override
  String get viewUiQuizCheck => '答え合わせ';

  @override
  String get viewUiQuizRetry => 'もう一度試す';

  @override
  String get viewUiQuizPickAll => '当てはまるものをすべて選択';

  @override
  String get viewChartArea => '面グラフ';

  @override
  String get viewShareScanToOpen => 'スキャンして開く';

  @override
  String get viewUiSelectFirst => '選択してください';

  @override
  String get viewUiSelectOrType => '選択または入力してください';

  @override
  String get viewStartChatFromPreset => 'プリセットを選んで新しいチャットを開始';

  @override
  String get viewModelThinkingUltra => 'ウルトラ';

  @override
  String get viewModelThinkingPersistent => '持続';

  @override
  String get viewAppUntitled => 'ミニアプリ';

  @override
  String get viewAppStreaming => 'ミニアプリを作成中';

  @override
  String get viewAppWriting => '作成中';

  @override
  String viewAppLines(int count) {
    return '$count行';
  }

  @override
  String get viewAppIncomplete => 'ミニアプリの作成が完了しませんでした';

  @override
  String viewAppTooLarge(int size, int limit) {
    return 'ミニアプリのサイズが$size KBあり、上限の$limit KBを超えているため実行しませんでした';
  }

  @override
  String get viewAppUnsupported => 'この端末ではミニアプリを実行できません。以下はソースコードです';

  @override
  String get viewAppStarting => 'ミニアプリを起動中';

  @override
  String get viewAppTapToRun => 'タップして実行';

  @override
  String get viewAppInFullscreen => '全画面で実行中';

  @override
  String get viewAppFullscreen => '全画面';

  @override
  String get viewAppReload => '再実行';

  @override
  String get viewAppSource => 'ソース';

  @override
  String get viewAppClosed => 'ミニアプリを停止しました';

  @override
  String viewAppErrors(int count) {
    return '$count件のエラー';
  }

  @override
  String get viewAppFix => 'AIに修正を依頼';

  @override
  String viewAppFixMessage(String title, String errors) {
    return 'ミニアプリ「$title」の実行中にエラーが発生しました：\n$errors\n修正したうえで完全な dsh-app をもう一度出力してください。';
  }

  @override
  String viewAppOpenLink(String host) {
    return 'ブラウザで $host を開きますか？';
  }

  @override
  String get viewAppOk => 'OK';

  @override
  String get viewAppLeft => 'ミニアプリが自身のページから移動しようとしたため再読み込みしました';

  @override
  String get viewChartScatter => '散布図';

  @override
  String get viewChartBubble => 'バブルチャート';

  @override
  String get viewChartRadar => 'レーダーチャート';

  @override
  String get viewChartGauge => 'ゲージ';

  @override
  String get viewChartHeatmap => 'ヒートマップ';

  @override
  String get viewChartStackedBar => '積み上げ縦棒グラフ';

  @override
  String get viewChartStackedHorizontalBar => '積み上げ横棒グラフ';

  @override
  String get viewChartStackedArea => '積み上げ面グラフ';

  @override
  String get viewChartCombo => '複合グラフ（棒・折れ線）';

  @override
  String viewChartUnitRight(String value) {
    return '右軸：$value';
  }

  @override
  String viewChartAxisTitle(String label, String unit) {
    return '$label（$unit）';
  }

  @override
  String get viewChartX => 'x';

  @override
  String get viewChartY => 'y';

  @override
  String get viewChartSize => 'サイズ';

  @override
  String viewChartTarget(String value) {
    return '目標 $value';
  }

  @override
  String get viewChartNoData => 'データなし';

  @override
  String viewChartPointsSemantics(int count, String xLow, String xHigh, String yLow, String yHigh) {
    return '$count個の点、xは$xLowから$xHigh、yは$yLowから$yHigh';
  }

  @override
  String viewChartTrendSemantics(String value) {
    return 'トレンド傾き $value';
  }

  @override
  String viewChartGaugeSemantics(String value, String low, String high) {
    return '$value、範囲 $low〜$high';
  }

  @override
  String viewChartHeatSemantics(int rows, int columns, String high, String low) {
    return '$rows行 × $columns列、最大 $high、最小 $low';
  }

  @override
  String viewChartSummaryPoints(String kind, int count) {
    return '$kind、$count個の点';
  }

  @override
  String viewChartSummaryHeat(int rows, int columns, String where, String value) {
    return 'ヒートマップ $rows×$columns、最大 $where=$value';
  }

  @override
  String viewChartUnknownKind(String value) {
    return '不明なチャート種別 $value のため棒グラフとして描画しました。利用可能：bar, hbar, line, area, donut, scatter, radar, gauge, heatmap, gantt, funnel, waterfall, boxplot, candlestick';
  }

  @override
  String viewChartRadarAxes(int count) {
    return 'レーダーチャートには3〜12個の軸（categories）が必要ですが$count個のため、棒グラフとして描画しました';
  }

  @override
  String get viewChartStackedKinds => '積み上げできるのは bar・hbar・area のみのため、stacked を無視しました';

  @override
  String get viewChartSkippedPoints => '各点が x と y を持つ配列である必要があります。この系列をスキップしました';

  @override
  String viewChartBadPoints(int count) {
    return '$count個の点に有効な x または y（いずれも有限数）がないためスキップしました';
  }

  @override
  String viewChartPointLimit(int first, int second) {
    return '点が$first個あり、上限の$second個を超えています';
  }

  @override
  String viewChartGaugeRange(String low, String high) {
    return 'max は min より大きい必要があるため、$low〜$highに変更しました';
  }

  @override
  String viewChartBadBands(int count) {
    return 'bands の$count件に to または tone がないため無視しました';
  }

  @override
  String get viewChartExpectedMatrix => '2次元配列（各行が数値の配列）である必要があります';

  @override
  String viewChartHeatLimit(int max, int maxRows, int maxColumns, int rows, int columns) {
    return 'ヒートマップの上限は最大$maxRows行・$maxColumns列・合計$maxセルのため、先頭$rows行・$columns列のみ描画します';
  }

  @override
  String viewChartFirstCells(int rows, int columns) {
    return '先頭$rows行 × $columns列のみ描画します';
  }

  @override
  String get viewChartGantt => 'ガントチャート';

  @override
  String get viewChartFunnel => 'ファネルチャート';

  @override
  String get viewChartWaterfall => 'ウォーターフォールチャート';

  @override
  String get viewChartBoxplot => '箱ひげ図';

  @override
  String get viewChartCandlestick => 'ローソク足チャート';

  @override
  String get viewChartToday => '今日';

  @override
  String get viewChartMilestone => 'マイルストーン';

  @override
  String get viewChartProgress => '進捗';

  @override
  String viewChartDayCount(int count) {
    return '$count日';
  }

  @override
  String viewChartHoursText(String value) {
    return '$value時間';
  }

  @override
  String viewChartDateRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String viewChartTaskSemantics(String name, String from, String to) {
    return '$name：$from〜$to';
  }

  @override
  String viewChartProgressSemantics(String value) {
    return '進捗 $value';
  }

  @override
  String viewChartMilestoneSemantics(String name, String at) {
    return '$name：$at、マイルストーン';
  }

  @override
  String viewChartSummaryGantt(int count, String from, String to) {
    return 'ガントチャート、$count件、$from〜$to';
  }

  @override
  String get viewChartShareOfFirst => '初期段階比';

  @override
  String get viewChartConversion => '転換率';

  @override
  String viewChartStageSemantics(String label, String value, String rate) {
    return '$label $value、転換率 $rate';
  }

  @override
  String get viewChartRunningTotal => '累計';

  @override
  String viewChartStepSemantics(String label, String change, String total) {
    return '$label $change、累計 $total';
  }

  @override
  String viewChartTotalSemantics(String label, String total) {
    return '$label：合計 $total';
  }

  @override
  String get viewChartMedian => '中央値';

  @override
  String viewChartOutliers(int count) {
    return '外れ値$count件';
  }

  @override
  String viewChartBoxSemantics(String label, String min, String q1, String median, String q3, String max) {
    return '$label：最小 $min、第1四分位 $q1、中央値 $median、第3四分位 $q3、最大 $max';
  }

  @override
  String viewChartMedianOf(String label, String value) {
    return '$label 中央値 $value';
  }

  @override
  String get viewChartOpen => '始値';

  @override
  String get viewChartHigh => '高値';

  @override
  String get viewChartLow => '安値';

  @override
  String get viewChartClose => '終値';

  @override
  String get viewChartVolume => '出来高';

  @override
  String get viewChartChange => '騰落';

  @override
  String viewChartCandleSemantics(
    int count,
    String from,
    String to,
    String high,
    String low,
    String close,
    String change,
  ) {
    return '$count本、$from〜$to：高値 $high、安値 $low、最終終値 $close、騰落 $change';
  }

  @override
  String viewChartSummaryCandles(int count, String close, String change) {
    return 'ローソク足$count本、最終終値 $close（$change）';
  }

  @override
  String get viewChartExpectedTasks => '各項目に name・start と end または days を持つタスク配列である必要があります';

  @override
  String viewChartBadTasks(int count) {
    return '$count件に読み取り可能な start 日付（例：2026-12-01）がないためスキップしました';
  }

  @override
  String viewChartTaskSwapped(int count) {
    return '$count件で end が start より前のため入れ替えました';
  }

  @override
  String get viewChartBadDate => '2026-12-01 のような日付である必要があります';

  @override
  String viewChartItemLimit(int count, int limit) {
    return '$count件あり、上限の$limit件を超えています';
  }

  @override
  String viewChartFirstItems(int limit) {
    return '先頭$limit件のみ描画します';
  }

  @override
  String get viewChartExpectedStages => '各項目に label と value を持つ段階配列である必要があります';

  @override
  String viewChartNegativeStages(int count) {
    return '$count個の段階が0未満のため0として描画しました';
  }

  @override
  String get viewChartExpectedSteps => '各項目に label と value を持つステップ配列である必要があります（合計項目は total: true）';

  @override
  String get viewChartExpectedBoxes => '各項目に values または min・q1・median・q3・max を持つ箱配列である必要があります';

  @override
  String viewChartBadBoxes(int count) {
    return '$count個の箱から数値を読み取れないためスキップしました';
  }

  @override
  String viewChartBoxOrder(int count) {
    return '$count個の箱で5つの数値が昇順になっていないため並べ替えました';
  }

  @override
  String viewChartBoxValueLimit(int limit) {
    return '各箱で読み取る数値は最大$limit件です';
  }

  @override
  String get viewChartExpectedCandles => '各要素に t・o・h・l・c を持つローソク足配列である必要があります';

  @override
  String viewChartBadCandles(int count) {
    return '$count本に有効な始値・高値・安値・終値がないためスキップしました';
  }

  @override
  String viewChartCandleRange(int count) {
    return '$count本で高値／安値が始値・終値を含んでいないため拡張しました';
  }

  @override
  String viewChartLastCandles(int limit) {
    return '直近$limit本のみ描画します';
  }

  @override
  String get viewChartOutliersName => '外れ値';

  @override
  String get viewChartCountName => '個数';

  @override
  String get viewChartQuartiles => '四分位';

  @override
  String get viewChartWhiskers => 'ひげの範囲';

  @override
  String viewChartLongTasks(int count, int years) {
    return '$count件のタスクが$years年を超えているため$years年として描画しました';
  }

  @override
  String get viewFullOpen => '全画面で見る';

  @override
  String get viewFullReset => 'リセット';

  @override
  String get viewFullPlotHint => 'ピンチで拡大縮小・ドラッグで移動・ダブルタップでリセット';

  @override
  String get viewFullChartHint => 'ピンチで拡大縮小・左右にスワイプ';

  @override
  String get viewFullChart => 'チャート';

  @override
  String get viewFullPlot => '関数グラフ';

  @override
  String get viewFullTable => '表';

  @override
  String get viewCardShareImage => '画像を共有';

  @override
  String get viewCardCopyText => 'テキストをコピー';

  @override
  String get viewCardCopyData => 'データをコピー';

  @override
  String viewTimerAlarmText(String length) {
    return '$lengthが経過しました';
  }

  @override
  String viewTimerAlarmHours(int count) {
    return '$count時間';
  }

  @override
  String viewTimerAlarmMinutes(int count) {
    return '$count分';
  }

  @override
  String viewTimerAlarmSeconds(int count) {
    return '$count秒';
  }

  @override
  String get viewTimerAlarmChannel => 'タイマー';

  @override
  String get viewTimerAlarmOff => '通知がオフのため、アプリがバックグラウンドにあるときは時間になってもお知らせできません';

  @override
  String get viewTimerAlarmSettings => 'オンにする';

  @override
  String get viewUiTimerStart => '開始';

  @override
  String get viewUiTimerPause => '一時停止';

  @override
  String get viewUiTimerResume => '再開';

  @override
  String get viewUiTimerReset => 'リセット';

  @override
  String get viewUiTimerPaused => '一時停止中';

  @override
  String get viewUiTimerDone => '時間になりました';

  @override
  String viewUiTimerDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '日');
    return '$_temp0';
  }

  @override
  String get viewUiTimerLeftTitle => 'カウントダウン';

  @override
  String get viewUiTimerSinceTitle => '経過時間';

  @override
  String viewUiTimerLeft(int days, String rest) {
    return '残り$days日 $rest';
  }

  @override
  String viewUiTimerSince(int days, String rest) {
    return '$days日 $rest経過';
  }

  @override
  String get viewUiTimerUntil => 'カウントダウンには読み取り可能な日時が必要です（例：2026-12-31T00:00:00+08:00）';

  @override
  String get viewUiTimerSeconds => 'タイマーの長さは1秒から1日の間で指定してください';

  @override
  String viewUiSummaryTimer(String value) {
    return 'タイマー：$value';
  }

  @override
  String viewUiChecklistFirst(int limit) {
    return '先頭$limit件のみ表示';
  }

  @override
  String viewUiChecklistProgress(int done, int total) {
    return '$done/$total';
  }

  @override
  String get viewUiChecklistAllDone => 'すべて完了';

  @override
  String get viewUiChecklistClear => 'チェックをクリア';

  @override
  String viewUiSummaryChecklist(String value) {
    return 'チェックリスト：$value';
  }

  @override
  String viewUiSummaryApp(String value) {
    return '[ミニアプリ] $value';
  }

  @override
  String get visitCalendarTitle => '訪れた日';

  @override
  String get visitStreakLabel => '連続来訪';

  @override
  String visitDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '日');
    return '$_temp0';
  }

  @override
  String get visitThisMonth => '今月';

  @override
  String get visitInAll => '合計';

  @override
  String get visitMonthPrevious => '先月';

  @override
  String get visitMonthNext => '来月';

  @override
  String visitDayCame(String date) {
    return '$date、来訪';
  }

  @override
  String get visitMilestoneFirst => 'はじめての泡、海辺へようこそ';

  @override
  String get visitMilestone3 => '3日連続、クジラがあなたを覚えました';

  @override
  String get visitMilestone7 => 'まる1週間、海辺におなじみの顔ができました';

  @override
  String get visitMilestone14 => '2週間連続、波までもあなたを見覚えています';

  @override
  String get visitMilestone30 => '30日連続、1か月分の泡がたまりました';

  @override
  String get visitMilestone100 => '100日目、この海の一部はあなたのものです';

  @override
  String get visitMilestone365 => 'まる1年、毎日会いに来てくれてありがとう';

  @override
  String visitTopLine(int count) {
    return '$count日訪れました';
  }

  @override
  String visitStarsLine(int stars) {
    final intl.NumberFormat starsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String starsString = starsNumberFormat.format(stars);

    return 'GitHubで$starsString人がStarをつけました';
  }

  @override
  String get talkHeatPastYear => '過去1年間のチャット';

  @override
  String talkHeatTurnsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'ターン');
    return '$_temp0';
  }

  @override
  String get talkHeatLess => '少';

  @override
  String get talkHeatMore => '多';

  @override
  String talkHeatBest(int count) {
    return '最多の日は$countターン話しました';
  }

  @override
  String get talkHeatEmpty => '1ターンチャットすると、今日のマスが灯ります';

  @override
  String get talkHeatFilling => '過去のチャットを読み込んでいます…';

  @override
  String get voiceSettingsTitle => '音声';

  @override
  String get voiceModeAuto => '自動';

  @override
  String get voiceModeSystem => 'システム';

  @override
  String get voiceModeEngine => '音声モデル';

  @override
  String get voiceModeAutoHint => 'DeepSeek を優先し、なければ音声モデルかシステム認識';

  @override
  String get voiceModeSystemHint => '端末の設定で選ばれている音声認識サービスを使用します';

  @override
  String get voiceModeEngineHint => 'エンジン内の音声モデルで認識します';

  @override
  String get voiceRemoteHint => '録音は現在のリモートホストに送信されます';

  @override
  String get voiceRemoteNotReady => 'リモートホストの音声認識が準備できていません。音声設定を確認してください';

  @override
  String get voiceRemoteUnavailable => 'このホストは音声認識に対応していないか、まだ有効になっていません';

  @override
  String get voiceRemoteFooter => 'ホスト側の設定です。上の認識方法は変わりません';

  @override
  String get voiceRemoteCloud => 'クラウドサービス';

  @override
  String get voiceRemoteUse => '既定に設定';

  @override
  String get voiceFallbackStarted => '音声モデルに切り替えました。もう一度話してください';

  @override
  String get voiceChooseSystem => 'システム設定で音声認識サービスを選択してください';

  @override
  String get voiceConfigureEngine => '先に音声設定で音声モデルをダウンロードしてください';

  @override
  String get voiceConfigureEither => 'システム認識を利用できません。音声設定で音声モデルをダウンロードできます';

  @override
  String get voiceErrorNetworkTimeout => '音声認識の接続がタイムアウトしました。ネットワークを確認してください';

  @override
  String get voiceErrorNetwork => '音声認識のネットワーク接続に失敗しました';

  @override
  String get voiceErrorAudio => '録音に失敗しました。マイクを確認してください';

  @override
  String get voiceErrorServer => 'システムの認識サービスでエラーが発生しました。しばらくしてからお試しください';

  @override
  String get voiceErrorClient => 'システム認識を開始できませんでした。音声サービスを確認してください';

  @override
  String get voiceErrorSpeechTimeout => '音声が検出されませんでした。もう一度話してください';

  @override
  String get voiceErrorNoMatch => '聞き取れませんでした。もう一度話してください';

  @override
  String get voiceErrorBusy => 'システム認識が混み合っています。しばらくしてからお試しください';

  @override
  String get voiceErrorPermission => '音声入力にはマイク権限が必要です';

  @override
  String get voiceErrorTooManyRequests => '音声認識リクエストが多すぎます。しばらくしてからお試しください';

  @override
  String get voiceErrorDisconnected => 'システムの認識サービスから切断されました';

  @override
  String get voiceErrorLanguageUnsupported => 'システム認識はこの言語に対応していません';

  @override
  String get voiceErrorLanguageUnavailable => '先に音声サービスでこの言語をダウンロードしてください';

  @override
  String get voiceErrorSupportCheck => '音声サービスが認識機能のチェックに対応していません';

  @override
  String get voiceErrorDownloadEvents => '音声サービスがモデルダウンロード進捗の取得に対応していません';

  @override
  String voiceErrorUnknown(int code) {
    return '音声サービスのエラー（$code）。別のサービスをお試しください';
  }

  @override
  String get voiceSettingsFailed => '音声設定を読み込めませんでした。もう一度お試しください';

  @override
  String get voiceHoldEmptyField => '空の入力欄を長押しして話す';

  @override
  String get voiceHoldEmptyFieldHint => 'オフの場合、空の入力欄の長押しで貼り付け';

  @override
  String get voiceModeSection => '認識方式';

  @override
  String get voiceModelSection => '音声モデル';

  @override
  String get voiceModelFooter => '中国語・英語・広東語・日本語・韓国語に対応。録音は端末内に留まります。';

  @override
  String get voiceModelWaiting => 'エンジンの起動後にダウンロードできます';

  @override
  String get voiceModelUnsupported => '現在のエンジンは音声モデルに対応していません';

  @override
  String get voiceModelAbsent => '未ダウンロード';

  @override
  String get voiceModelDownloading => 'ダウンロード中';

  @override
  String get voiceModelPreparing => '検証と読み込み中';

  @override
  String get voiceModelReady => '準備完了';

  @override
  String get voiceModelFailed => 'ダウンロード失敗';

  @override
  String voiceModelBytes(String done, String total) {
    return '$done / $total';
  }

  @override
  String voiceModelReadyNote(String size) {
    return '$sizeを使用中・オフラインで利用可能';
  }

  @override
  String voiceModelAbsentNote(String size) {
    return 'ダウンロードサイズ約$size';
  }

  @override
  String get voiceModelWaitingNote => 'エンジン起動後にダウンロードを開始します';

  @override
  String get voiceModelFailNetwork => 'ネットワーク接続に失敗しました';

  @override
  String get voiceModelFailTimeout => 'ダウンロードの進行が長時間止まりました';

  @override
  String get voiceModelFailCertificate => '安全な接続に失敗しました。端末の日時設定を確認してください';

  @override
  String get voiceModelFailServer => 'ダウンロード元が一時的に利用できません';

  @override
  String get voiceModelFailIntegrity => 'ファイルの整合性検証に失敗しました';

  @override
  String voiceModelFailStorage(String size) {
    return 'ストレージ容量が不足しています。あと約$sizeの空きが必要です';
  }

  @override
  String get voiceModelFailEngine => 'エンジンから応答がありませんでした';

  @override
  String get voiceModelFailUnknown => 'ダウンロードを完了できませんでした';

  @override
  String get voiceModelDownload => 'ダウンロード';

  @override
  String get voiceModelResume => '再開';

  @override
  String get voiceModelRedownload => '再ダウンロード';

  @override
  String get voiceModelMeteredTitle => 'モバイルデータ通信でダウンロードしますか？';

  @override
  String voiceModelMeteredBody(String size) {
    return '音声モデルは約$sizeあり、モバイルデータ通信量を消費します。';
  }

  @override
  String get voiceModelDeleteTitle => '音声モデルを削除しますか？';

  @override
  String get voiceModelDeleteBody => '音声入力バンドルと、それを使う認識プラグインも無効になります。再ダウンロードすると戻ります。';

  @override
  String get voiceModelDeleteFailed => '音声モデルを削除できませんでした。もう一度お試しください';

  @override
  String get voiceModelDeleteStopping => 'ダウンロードを停止中です。少し待ってから削除してください';

  @override
  String voiceModelStartedToast(String size) {
    return '音声モデルのダウンロードを開始しました・約$size';
  }

  @override
  String voiceModelResumedToast(String size) {
    return '音声モデルのダウンロードを再開しました・残り約$size';
  }

  @override
  String get voiceModelReadyToast => '音声入力の準備ができました';

  @override
  String voiceModelFailedToast(String reason) {
    return '音声モデルのダウンロードに失敗しました：$reason';
  }

  @override
  String voiceModelNoticeDownloading(int percent) {
    return '音声モデルをダウンロード中 $percent%';
  }

  @override
  String get voiceModelNoticePreparing => '音声モデルを検証中';

  @override
  String get voiceModelNoticeFailed => '音声モデルのダウンロードに失敗しました。アプリを開いて再試行してください';

  @override
  String get voiceModeDeepseek => 'DeepSeek';

  @override
  String get voiceModeDeepseekHint => 'アカウントか API キーで課金されます';

  @override
  String get voiceModeCloud => 'その他のクラウドサービス';

  @override
  String get voiceModeCloudHint => 'OpenAI 互換。Whisper、SiliconFlow など';

  @override
  String get voiceCloudSection => 'クラウド認識サービス';

  @override
  String get voiceCloudFooter => '録音はこのサービスへ送信して認識されます。キーはこの端末内にのみ保存されます。';

  @override
  String get voiceCloudBaseHelper => '/v1 まで入力';

  @override
  String get voiceCloudModelHelper => '例：whisper-1、FunAudioLLM/SenseVoiceSmall';

  @override
  String get voiceSlideCancel => '上にスライドでキャンセル';

  @override
  String get voiceSendOnRelease => '離すと文字起こしを送信';

  @override
  String get voiceSendOnReleaseHint => '入力欄が空なら離すと送信。上にスライドで取り消し';

  @override
  String get voiceErrorRecognizerUnresponsive => 'システムの音声認識が応答しません。もう一度試すか、認識方法を変更してください。';

  @override
  String get voiceMicCheck => 'マイクのテスト';

  @override
  String get voiceMicCheckHint => '2秒話してください。録音は保存されません';

  @override
  String get voiceMicCheckSpeak => '確認中です。話してください';

  @override
  String get voiceMicCheckBusy => 'マイクは使用中です。使用後にお試しください';

  @override
  String get voiceMicCheckEmpty => '録音を開始しましたが音声データを受信できませんでした';

  @override
  String get voiceMicCheckSilent => 'すべてのサンプルがゼロです。システムのマイク設定を確認して再試行してください';

  @override
  String get voiceMicCheckSignal => '音声信号を検出しました';

  @override
  String get voiceOfflineDictation => '入力欄でオフライン音声入力';

  @override
  String get voiceOfflineDictationHint => '下のストリーミングモデルで音声入力。録音は端末内に留まります';

  @override
  String get voiceOfflineUnavailable => 'オフライン音声入力を使えません。音声設定でストリーミングモデルを確認してください';

  @override
  String get voiceScribeReadFailed => '音声設定を読み込めませんでした。もう一度お試しください。';

  @override
  String get voiceScribeSavedReadFailed => '保存しました。最新の状態を見るには更新してください。';

  @override
  String get voiceScribeSaveUnconfirmed => '保存を確認できませんでした。更新または再試行してください。';

  @override
  String get voiceScribeTitle => '音声設定';

  @override
  String get voiceScribePolishPrompt => '校正プロンプト';

  @override
  String get voiceScribeLanguage => '認識言語';

  @override
  String get voiceScribeRefresh => '更新';

  @override
  String get voiceScribeHostChanged => '接続が変更されました。開き直してください。';

  @override
  String get voiceScribeUnsupported => '現在の接続では音声設定に対応していません。';

  @override
  String get voiceScribePluginDefault => 'デフォルト';

  @override
  String get voiceScribeBuiltInPrompt => '内蔵プロンプト';

  @override
  String get voiceScribeProviders => '認識サービス';

  @override
  String get voiceScribeKeySet => 'キー設定済み';

  @override
  String get voiceScribeNoKey => 'キー未設定';

  @override
  String get voiceScribeHotwords => 'ホットワード';

  @override
  String voiceScribeHotwordRules(int count) {
    return '$count件のルール';
  }

  @override
  String get wallpaperTitle => '壁紙';

  @override
  String get wallpaperDefault => 'デフォルト';

  @override
  String get wallpaperCustom => 'カスタム';

  @override
  String get wallpaperFrame => '位置を調整';

  @override
  String get wallpaperBlur => 'ぼかし';

  @override
  String get wallpaperLighten => '明るくする';

  @override
  String get wallpaperDim => '暗くする';

  @override
  String get wallpaperGuard => '文字の視認性を自動で保つ';

  @override
  String get wallpaperGuardHint => 'オフにすると上のスライダー設定がそのまま反映され、0にすると元の画像が表示されます';

  @override
  String get wallpaperGuardMotionHint => 'アニメーション再生中は文字色のみを調整し、画像にオーバーレイを重ねません';

  @override
  String get wallpaperPlay => 'アニメーションを再生';

  @override
  String get wallpaperPlayHint => '視差効果を減らす設定がオンのときは最初のフレームのみ表示します';

  @override
  String get wallpaperPlayVideo => '動画を再生';

  @override
  String get wallpaperPlayVideoHint => '視差効果を減らす設定またはライトモード時は最初のフレームのみ表示します';

  @override
  String get wallpaperVolume => '動画の音声';

  @override
  String get wallpaperReplaceMedia => '画像または動画を変更';

  @override
  String get wallpaperReplace => '画像を変更';

  @override
  String get wallpaperPreview => 'プレビュー';

  @override
  String get wallpaperPreviewPaused => 'プレビュー・アニメーション一時停止中';

  @override
  String get wallpaperPreviewReducedMotion => 'プレビュー・視差効果低減のため最初のフレームのみ表示';

  @override
  String get wallpaperPreviewLightweight => 'プレビュー・ライトモードのため最初のフレームのみ表示';

  @override
  String get wallpaperFooter => 'ホーム・チャット・ドロワーに表示。画像は 25 MB まで。';

  @override
  String get wallpaperFooterMedia => 'ホーム・チャット・ドロワーに表示。画像は 25 MB、MP4 動画は 30 MB まで。';

  @override
  String get wallpaperChanged => '壁紙を変更しました';

  @override
  String get wallpaperTooLarge => '画像サイズが25 MBを超えています';

  @override
  String get wallpaperOverLimit => 'ファイルサイズが30 MBを超えています';

  @override
  String get wallpaperUnsupported => 'PNG、JPEG、WebP、GIFに対応しています';

  @override
  String get wallpaperUnsupportedMedia => 'PNG、JPEG、WebP、GIF、MP4に対応しています';

  @override
  String get wallpaperUnreadable => 'この画像を読み込めませんでした';

  @override
  String get wallpaperUnavailable => '写真ライブラリを開けませんでした';

  @override
  String get wallpaperBroken => '読み込めません';

  @override
  String get wallpaperEditorHint => 'ドラッグ・ピンチで拡大縮小';

  @override
  String get wallpaperEditorReset => 'リセット';

  @override
  String get wallpaperSampleTitle => '週末は海へ';

  @override
  String get wallpaperSampleStatus => 'たった今';

  @override
  String get wallpaperSampleQuestion => '今週の土曜日は海に行くのに向いていますか？';

  @override
  String get wallpaperSampleAnswer => 'はい。土曜日の午後は晴れ、風も穏やかで波は50cm未満と、今週でいちばん良いコンディションです。';

  @override
  String get wallpaperSampleNote => '夕方は急に冷え込むので、薄手の上着を持っていくと安心です。';

  @override
  String get wallpaperSampleTool => '3つの天気ソースを確認しました';

  @override
  String get searchKwWallpaper =>
      '背景,背景画像,チャット背景,カスタム背景,背景変更,ぼかし,壁紙画像,アニメーション,ライブ壁紙,GIF,動画壁紙,MP4,壁紙音声,背景の明るさ,壁紙の明るさ,オーバーレイの不透明度,明るくする,暗くする,文字の視認性を自動で保つ';

  @override
  String get webTitle => 'DSH Web';

  @override
  String get webSshAppOnly => 'SSHトンネル経由のURLはアプリ内でのみ開けます';

  @override
  String get webRelayUnavailable => 'この環境では DSH Remote 経由で DSH Web を開けません。パソコンで開くか、SSH で接続してください。';

  @override
  String get webLegacyEngine => 'ウェブエンジンが古い可能性があります。Android システムの WebView を更新するか、ネイティブ画面に戻ってください。';

  @override
  String get webCompatibility => 'ウェブ表示の互換モード';

  @override
  String get webCompatibilityHint => 'ページやコンパニオンルームの表示が乱れるときにオン。ページが再読み込みされるので先に下書きを保存してください。部屋は入り直すと反映されます。';

  @override
  String get webMissingStructuredClone =>
      'ウェブエンジンが古く（structuredClone なし）、プラグインを読み込めません。Android System WebView を更新してください。';

  @override
  String get webWindowsUnavailable => 'この PC で DSH Web を開けませんでした。Microsoft Edge WebView2 ランタイムがインストールされているか確認してください。';

  @override
  String get webSshHost => 'SSHホスト';

  @override
  String get webLocalAppOnly => 'ローカルURLには起動トークンが含まれるため、アプリ内でのみ開けます';

  @override
  String get webEngineStatus => 'エンジン状態';

  @override
  String get webEngineStarting => 'エンジンを起動中';

  @override
  String get webEngineStartFailed => 'エンジンを起動できませんでした';

  @override
  String get webEngineNotRunning => 'エンジンは停止中です';

  @override
  String get webEngineProblem => 'エンジンで問題が発生しました';

  @override
  String get webStartingSoon => 'まもなくDSH Webの準備が整います';

  @override
  String get webStartToOpen => 'DSH Webはローカルエンジンで動作します。エンジンを起動すると開けます';

  @override
  String get webRestart => '再起動';

  @override
  String get webStartEngine => 'エンジンを起動';

  @override
  String get webSwitchToWeb => 'Web画面に切り替え';

  @override
  String get webNativeFeatures => 'ネイティブ機能';

  @override
  String get webSwitchToNative => 'ネイティブ画面に戻る';

  @override
  String get webAppSettings => 'アプリ設定';

  @override
  String get webSwitchHost => 'ホストを切り替え';

  @override
  String get webAttachmentTooLarge => '添付ファイルが大きすぎるためDSH Webに渡せませんでした';

  @override
  String get webTextCopied => 'テキストをコピーしました。入力欄に貼り付けてください';

  @override
  String get webAttachmentFailed => '添付ファイルをDSH Webに渡せませんでした';

  @override
  String get webHostUnavailable => 'このホストではDSH Webを利用できません';

  @override
  String get webChatGone => 'このチャットはもう存在しません';

  @override
  String get webPageClosed => 'ページが閉じられました';

  @override
  String get webChatsWorkspaces => 'チャットとワークスペース';

  @override
  String get webRefresh => '更新';

  @override
  String get webOpenInBrowser => 'ブラウザで開く';

  @override
  String get webBrowserUnavailable => 'ブラウザでは開けません';

  @override
  String get webReopen => '開き直す';

  @override
  String get webPageNotOpened => 'ページを開けませんでした';

  @override
  String get webCheckConnection => 'ネットワークやエンジン状態を確認して再試行してください';

  @override
  String get webTargetSessionMissing => 'DSH Webでこのチャットが見つかりませんでした。ホームページを表示しています';

  @override
  String get webTargetNotLoaded => 'DSH Webの読み込みが完了していません';

  @override
  String get webTargetSettingsMissing => 'この設定ページが見つかりませんでした。ログインまたは対応プラグインの有効化が必要な場合があります';

  @override
  String get webTargetPluginMissing => 'このプラグインが見つかりませんでした。現在のプロファイルに含まれていない可能性があります';

  @override
  String get webTargetSidebarFailed => 'サイドバーを開けませんでした。先にDSH Webでこのチャットを開いてから再試行してください';

  @override
  String get webTargetCordisMissing => 'Cordisパネルが見つかりませんでした。プラグインが削除された可能性があります';

  @override
  String get webTargetNewChatFailed => '新しいチャットを作成できませんでした。DSH Webのホームページを表示しています';

  @override
  String get webTargetPageFailed => 'このページを直接開けませんでした。DSH Webのホームページを表示しています';

  @override
  String webConnectHostFirst(String name) {
    return '「$name」に未接続です。接続してからDSH Webを開いてください';
  }

  @override
  String get webTargetTabMissing => 'このタブが見つかりませんでした。対応プラグインが無効になっている可能性があります';

  @override
  String get webSshUnauthorized =>
      'SSH は接続済みですが、Web 版にログインできません。このインスタンスの DSH Web トークンを確認してください。デスクトップの SSH トークンは使えない場合があります。';

  @override
  String get webPageBlank => 'ページがまだ空白です。再試行するか、ネイティブ画面に戻ってください。';

  @override
  String get webMicrophoneUnsupported => 'このページではマイクを使えません。ネイティブチャットで音声入力を使ってください。';

  @override
  String get webLocalAuthRejected => 'ローカルエンジンが Web 版のログインを拒否しました。再起動してお試しください。解決しない場合は、ログインを変更するプラグインを確認してください。';

  @override
  String get webPluginImportFailed => 'ウェブ版のプラグインを読み込めませんでした。再試行するか、更新を確認してください。';

  @override
  String get webReopenPage => 'ウェブページを開き直す';

  @override
  String get webReopenTitle => 'ページを開き直しますか？';

  @override
  String get webReopenConfirm => '未送信のテキストや添付ファイルが失われる可能性があります。';

  @override
  String get webPluginBootSlow => 'ウェブプラグインの読み込みに時間がかかっています。待つか、再試行してください。';

  @override
  String get webSidebarBrowser => '内蔵ブラウザを使う';

  @override
  String get webSidebarBrowserHint => 'サイドバーの URL をアプリ内で開きます（アカウント認証を除く）';

  @override
  String get workshopTitle => 'ワークショップ';

  @override
  String get workshopSubtitle => 'みんなが作ったテーマ・ペット・コンパニオンから好きなものを入れられます';

  @override
  String get workshopEntrySubtitle => 'ほかの人が作ったペットやコンパニオンを探す';

  @override
  String get workshopTabBrowse => '見つける';

  @override
  String get workshopTabMine => '自分の投稿';

  @override
  String get workshopKindAll => 'すべて';

  @override
  String get workshopKindPet => 'ピクセルペット';

  @override
  String get workshopKindCompanion => 'コンパニオン';

  @override
  String get workshopKindTheme => 'テーマパック';

  @override
  String get workshopSearchHint => '作品・作者・タグを検索';

  @override
  String get workshopCategoryAll => 'すべてのカテゴリ';

  @override
  String get workshopCategoryAi => 'AI';

  @override
  String get workshopCategoryGame => 'ゲーム';

  @override
  String get workshopCategoryAnimal => '動物';

  @override
  String get workshopCategoryAnime => 'アニメ';

  @override
  String get workshopCategoryDsh => 'DSH';

  @override
  String get workshopCategoryFandom => '二次創作';

  @override
  String get workshopCategoryMinimal => 'ミニマル';

  @override
  String get workshopCategoryGlass => 'グラス';

  @override
  String get workshopCategoryRetro => 'レトロ';

  @override
  String get workshopCategoryOriginal => 'オリジナル';

  @override
  String get workshopCategoryOther => 'その他';

  @override
  String get workshopResetFilters => '絞り込みをリセット';

  @override
  String get workshopGet => '入手';

  @override
  String get workshopRefresh => '更新';

  @override
  String workshopByAuthor(String author) {
    return '$author 制作';
  }

  @override
  String get workshopEmptyTitle => 'まだ作品がありません';

  @override
  String get workshopEmptyMessage => 'まだ投稿がありません。最初の作品シェアに挑戦してみませんか？';

  @override
  String get workshopNoMatchTitle => '見つかりませんでした';

  @override
  String get workshopNoMatchMessage => '別のキーワードや絞り込み条件でお試しください。';

  @override
  String get workshopUnavailableTitle => '現在ワークショップを開けません';

  @override
  String get workshopNotOpenTitle => 'ワークショップはまだ公開されていません';

  @override
  String get workshopNotOpenMessage => 'このバージョンではワークショップサービスに接続されていません。';

  @override
  String workshopShowingOlder(String when) {
    return '更新できなかったため、$whenのキャッシュ内容を表示しています。';
  }

  @override
  String get workshopLocalUnknown => 'この端末のインストール状況を読み込めないため、「インストール済み」表示が不正確な場合があります。';

  @override
  String get workshopStatVersion => 'バージョン';

  @override
  String get workshopStatSize => 'サイズ';

  @override
  String get workshopStatLicense => 'ライセンス';

  @override
  String get workshopStatUpdated => '更新日';

  @override
  String get workshopAbout => '概要';

  @override
  String get workshopNoDescription => '作者による説明はありません。';

  @override
  String get workshopSource => '提供元';

  @override
  String workshopMinApp(String version) {
    return 'DSH Go $version以降が必要です。';
  }

  @override
  String workshopInstalledVersion(String version) {
    return '$version インストール済み';
  }

  @override
  String workshopUpdateTo(String version) {
    return '$versionへ更新';
  }

  @override
  String get workshopInstalledWithdrawn => 'このバージョンは取り下げられましたが、まだ使えます。新しい版があれば更新し、なければ削除をおすすめします。';

  @override
  String get workshopPhasePreparing => '準備中…';

  @override
  String get workshopPhaseDownloading => 'ダウンロード中';

  @override
  String get workshopPhaseVerifying => '検証中…';

  @override
  String get workshopPhaseCancelling => 'キャンセル中…';

  @override
  String workshopProgressBytes(String received, String total) {
    return '$received / $total';
  }

  @override
  String get workshopInstallDone => 'インストールしました';

  @override
  String get workshopInstallDonePet => 'インストールしました！「ペット」ページで切り替えられます。';

  @override
  String get workshopInstallDoneCompanion => 'インストールしました！「コンパニオンルーム」で会えます。';

  @override
  String get workshopInstallDoneTheme => 'インストールしました！「外観」ページで切り替えられます。';

  @override
  String get workshopThemePreviewAction => '一時プレビュー';

  @override
  String get workshopThemePreviewTitle => 'テーマの一時プレビュー';

  @override
  String get workshopThemePreviewLoading => 'プレビューを準備中…';

  @override
  String get workshopThemePreviewTabChat => 'チャット';

  @override
  String get workshopThemePreviewTabNew => '新しいチャット';

  @override
  String get workshopThemePreviewLight => 'ライト';

  @override
  String get workshopThemePreviewDark => 'ダーク';

  @override
  String get workshopThemePreviewApplyApp => 'アプリ全体で試す';

  @override
  String get workshopThemePreviewApplyHint => '試用のみです。閉じると元に戻ります';

  @override
  String get workshopThemePreviewStop => 'プレビューを終了';

  @override
  String get workshopThemePreviewInstall => 'そのままインストール';

  @override
  String get workshopThemePreviewActiveBanner => 'アプリ全体で一時プレビュー中・終了すると自動で元に戻ります';

  @override
  String get workshopInstallDoneRefreshIssue => 'インストールしましたが一覧を更新できませんでした。画面を開き直すと表示されます。';

  @override
  String get workshopInstallCancelled => 'キャンセルしました。端末内のデータは変更されていません。';

  @override
  String get workshopInstallBusy => '前のインストールまたはアンインストールがまだ完了していません。終了後にもう一度お試しください。';

  @override
  String get workshopReplaceTitle => '端末内の既存データを上書きしますか？';

  @override
  String workshopReplaceMessage(String title) {
    return '同じ名前のものが「$title」で上書きされ、元に戻せません。';
  }

  @override
  String get workshopReplaceConfirm => '上書き';

  @override
  String get workshopReport => '通報';

  @override
  String get workshopErrorNetwork => 'ネットワークに接続できません。しばらくしてからお試しください。';

  @override
  String get workshopErrorTimeout => 'リクエストがタイムアウトしました。しばらくしてからお試しください。';

  @override
  String get workshopErrorServer => 'ワークショップサービスで一時的なエラーが発生しました。しばらくしてからお試しください。';

  @override
  String get workshopErrorCapacity => 'ワークショップのサーバーが満杯です。しばらくしてからお試しください。';

  @override
  String get workshopErrorRateLimited => '操作が集中しています。少し待ってからもう一度お試しください。';

  @override
  String get workshopErrorBadCatalog => '工房のカタログ形式に問題があるため、更新できません。';

  @override
  String get workshopErrorCatalogRollback => '受信したカタログが古いため、現在のものを維持しました。';

  @override
  String get workshopErrorBadData => 'ワークショップからのデータに異常があったため無視しました。しばらくしてからお試しください。';

  @override
  String get workshopErrorCatalogChanged => 'この作品は今変更されました。更新してから確認してください。';

  @override
  String get workshopErrorNotFound => 'この作品が見つかりません。公開停止された可能性があります。';

  @override
  String get workshopErrorWithdrawn => 'このバージョンは取り下げられているためインストールできません。';

  @override
  String get workshopErrorMinApp => 'インストールするには先にアプリを更新してください。';

  @override
  String get workshopErrorUnsupported => '現在のアプリバージョンではこの種類の作品に対応していません。';

  @override
  String get workshopErrorCompanionOff => 'コンパニオン作品は現在一時停止中です。';

  @override
  String get workshopErrorUploadOff => 'ワークショップは現在投稿を受け付けていません。';

  @override
  String get workshopErrorNoSpace => '端末の空き容量が足りません。容量を空けてからもう一度お試しください。';

  @override
  String get workshopErrorStorage => '端末上のファイルを読み書きできませんでした。';

  @override
  String get workshopErrorIntegrity => 'ファイルの整合性検証に失敗したため破棄しました。もう一度お試しください。';

  @override
  String get workshopErrorDowngrade => 'すでに新しいバージョンが入っているためダウングレードできません。';

  @override
  String get workshopErrorRuntimeMissing => '先に「コンパニオンルーム」でキャラクターを迎えてください。';

  @override
  String get workshopErrorReadersBusy => '使用中です。「コンパニオンルーム」かフローティングウィンドウを閉じて再試行してください。';

  @override
  String get workshopErrorInstallRecord => '端末のインストール記録と一致しないため変更しませんでした。';

  @override
  String get workshopErrorOtherOrigin => '別のワークショップからインストールされた作品です。';

  @override
  String get workshopErrorSignIn => '先にGitHubアカウントでログインしてください。';

  @override
  String get workshopErrorConsent => '先にワークショップによるログイン確認に同意してください。';

  @override
  String get workshopErrorAccountMismatch => '現在ログイン中のアカウント種別がこのワークショップと一致しません。ログインし直してください。';

  @override
  String get workshopErrorAccountDown => '現在GitHubで本人確認できません。しばらくしてからお試しください。';

  @override
  String get workshopErrorPreferences => '端末に記録を保存できなかったため、この操作を中止しました。';

  @override
  String get workshopErrorBusy => '前の処理がまだ進行中です。少々お待ちください。';

  @override
  String get workshopErrorCancelled => 'キャンセルしました。';

  @override
  String get workshopErrorUnknownResult => '成功したか確認できませんでした。すぐに再試行せず、先に更新して確認してください。';

  @override
  String get workshopErrorGeneric => '処理に失敗しました。しばらくしてからお試しください。';

  @override
  String workshopErrorWithCode(String code) {
    return '処理に失敗しました。しばらくしてからお試しください。（$code）';
  }

  @override
  String workshopErrorPackage(String code) {
    return 'パッケージ内に規約に合わないファイルが含まれているためアップロードできません（$code）。';
  }

  @override
  String get workshopDisclosureTitle => 'ワークショップによるGitHub本人確認を許可';

  @override
  String get workshopDisclosureLead => 'ご本人の確認のため、GitHub のログイン認証情報を下記のサービスへ送り、GitHub に照会します。';

  @override
  String get workshopDisclosureWorker => '認証情報を受け取るワークショップ';

  @override
  String get workshopDisclosureAccount => '本人確認を行うアカウントサービス';

  @override
  String get workshopDisclosureUse => '投稿・投稿の管理・通報のときに送信し、ワークショップには保存されません。';

  @override
  String get workshopDisclosureKept => '認証情報はこの端末に保存されます。アドレスが変わると再度確認します。';

  @override
  String get workshopDisclosureStale => 'URLが先ほど変更されました。現在表示されている内容で改めて確認してください。';

  @override
  String get workshopDisclosureAccept => '同意して続行';

  @override
  String get workshopDisclosureDecline => '今はしない';

  @override
  String get workshopDisclosureUnsaved => '今回の同意は有効ですが、保存できませんでした。次回も確認します。';

  @override
  String get workshopSignInTitle => 'GitHubでログイン';

  @override
  String get workshopSignInLead => '作者の確認に GitHub を使います。読み取るのは公開プロフィールのみです。';

  @override
  String get workshopSignInPreparing => 'GitHubから認証コードを取得中…';

  @override
  String get workshopSignInSteps => 'GitHub でコードを入力して許可し、ここに戻ってください';

  @override
  String get workshopSignInOpen => 'コピーしてGitHubを開く';

  @override
  String get workshopSignInCopied => 'コードをコピーしました';

  @override
  String get workshopSignInWaiting => 'GitHubでの認可を待っています…';

  @override
  String get workshopSignInExpired => '認証コードの有効期限が切れました。';

  @override
  String get workshopSignInDenied => 'GitHubでの認可がキャンセルされました。';

  @override
  String get workshopSignInNetwork => 'GitHubに接続できません。ネットワークを確認して再試行してください。';

  @override
  String get workshopSignInUnconfigured => 'このワークショップではまだGitHubログインが設定されていません。';

  @override
  String get workshopSignInAgain => 'コードを再取得';

  @override
  String workshopAccountLine(String login) {
    return 'GitHubアカウント $login';
  }

  @override
  String get workshopAccountSignOut => 'ログアウト';

  @override
  String get workshopAccountSignedOut => 'ログアウトしました。許可を完全に取り消すには、GitHub 設定の Applications から削除してください。';

  @override
  String get workshopAccountSignOutFailed => 'ログアウトできませんでした。しばらくしてからお試しください。';

  @override
  String get workshopErrorTls => 'ワークショップに安全に接続できません。しばらくしてから再試行するか、ネットワークを切り替えてください。';

  @override
  String get workshopInstalledEmptyTitle => 'ワークショップから入れた作品はまだありません';

  @override
  String get workshopInstalledEmptyMessage => '「見つける」から入手したペットやコンパニオンがここに表示されます。';

  @override
  String get workshopInstalledEmptyAction => '見つけるへ';

  @override
  String get workshopInstalledLoadFailedTitle => 'インストール済みの内容を読み込めません';

  @override
  String get workshopInstalledLoadStale => '端末を再読み込みできなかったため、前回の結果を表示しています。';

  @override
  String get workshopInstalledCatalogStale => '更新や取り下げの情報が最新でない可能性があります。';

  @override
  String get workshopInstalledCatalogUnknown => '現在、更新や取り下げの情報を確認できません。';

  @override
  String get workshopInstalledStatusUpdate => 'アップデートあり';

  @override
  String get workshopInstalledStatusWithdrawn => 'このバージョンは取り下げられました';

  @override
  String get workshopInstalledStatusOtherOrigin => '別のワークショップ由来';

  @override
  String get workshopInstalledStatusNotListed => '現在ワークショップに見つかりません';

  @override
  String get workshopInstalledStatusCompanionOff => 'コンパニオン作品は一時停止中';

  @override
  String get workshopInstalledStatusRewritten => 'ワークショップの同一バージョンと内容が異なります';

  @override
  String get workshopInstalledStatusRemoving => 'アンインストール中…';

  @override
  String get workshopInstalledStatusRemoveFailed => 'アンインストールできませんでした';

  @override
  String get workshopInstalledStatusRemoved => 'アンインストールしました';

  @override
  String get workshopInstalledIssueBroken => 'このパックは破損しています';

  @override
  String get workshopInstalledIssueUnreadable => 'このパックを読み込めません';

  @override
  String get workshopInstalledIssueRecord => 'インストール記録が一致しません';

  @override
  String get workshopInstalledIssueOther => 'この項目に問題があります';

  @override
  String get workshopInstalledNoteBroken => 'このパックは破損しているため正常に動作しない可能性があります。';

  @override
  String get workshopInstalledNoteUnreadable => 'このパックのファイルを読み込めませんでした。';

  @override
  String get workshopInstalledNoteRecord => 'インストール記録が一致しません。';

  @override
  String get workshopInstalledNoteOther => 'この項目に問題があり、詳細を読み込めませんでした。';

  @override
  String get workshopInstalledNoteUntrusted => 'インストール記録を信頼できないため、ここからはアンインストールできません。';

  @override
  String get workshopInstalledNoteOtherOrigin => '別のワークショップから入手したため、ここでは更新を確認できません。';

  @override
  String get workshopInstalledNoteNotListed => '現在ワークショップに掲載されていませんが、端末内のコピーはそのまま使えます。';

  @override
  String get workshopInstalledNoteRewritten => '同じバージョンですが、ワークショップの内容と異なります';

  @override
  String get workshopInstalledNoteMinApp => '現在ワークショップにあるバージョンを入れるにはアプリの更新が必要です。';

  @override
  String get workshopInstalledNoteUnavailable => '現在ワークショップにあるバージョンはインストールできません。';

  @override
  String get workshopInstalledNoteGone => 'この項目はすでに端末に存在しません。';

  @override
  String get workshopInstalledNoteUnread => 'インストール記録を読めません。前回の状態を表示しています';

  @override
  String workshopInstalledRemoveFailed(String reason) {
    return 'アンインストールできませんでした。$reason';
  }

  @override
  String get workshopInstalledFactKind => '種類';

  @override
  String get workshopInstalledFactId => '作品ID';

  @override
  String get workshopInstalledFactOrigin => '提供元';

  @override
  String get workshopInstalledFactLocalId => 'ローカルID';

  @override
  String workshopInstalledRemoveTitle(String title) {
    return '「$title」をアンインストールしますか？';
  }

  @override
  String get workshopInstalledRemoveMessage => 'この端末から削除されます。再び使うにはワークショップから入手してください。';

  @override
  String get workshopInstalledRemoveNoReinstall => '現在ワークショップに掲載されていないため、アンインストールすると再入手できない可能性があります。';

  @override
  String get workshopInstalledRemovedRefreshIssue => 'アンインストールしましたが一覧を更新できませんでした。下に引っ張って更新してください。';

  @override
  String get workshopInstalledRemovedLocalIssue => '削除しました。アプリを開き直すと完了します';

  @override
  String get workshopInstalledDismissFailure => '了解';

  @override
  String get workshopInstalledShareSetup => 'マイセットアップを共有';

  @override
  String get workshopInstalledShareSetupHint => '導入済みのワークショップ作品とプラグインを共有コードにまとめます';

  @override
  String get workshopMinePublish => '投稿';

  @override
  String get workshopMinePublishHint => '審査に通ると「見つける」に表示されます';

  @override
  String get workshopMineCreatorStats => '作品データ';

  @override
  String get workshopMineCreatorWorks => '承認済み作品';

  @override
  String get workshopMineCreatorDownloads => '総インストール数';

  @override
  String get workshopMineCreatorLikes => '総いいね数';

  @override
  String get workshopMineSignInTitle => '投稿はGitHubアカウントに紐づきます';

  @override
  String get workshopMineSignInMessage => 'ログインすると自分の投稿作品を確認できます。';

  @override
  String get workshopMineConsentTitle => 'あと一歩で確認完了です';

  @override
  String get workshopMineConsentMessage => '本人確認のため GitHub の認証情報をワークショップへ送ります。同意すると投稿を表示できます。';

  @override
  String get workshopMineConsentAction => '説明を見る';

  @override
  String get workshopMineEmptyTitle => 'まだ投稿がありません';

  @override
  String get workshopMineEmptyMessage => '作ったペットやコンパニオンがあれば、みんなに公開して共有できます。';

  @override
  String get workshopMineEmptyFiltered => 'この状態の投稿はありません';

  @override
  String get workshopMineLoadFailed => '投稿を読み込めませんでした';

  @override
  String get workshopMineStale => '最新の内容を取得できなかったため、前回読み込んだ状態を表示しています。';

  @override
  String get workshopMineLoadMore => 'もっと読み込む';

  @override
  String get workshopMineStatusPending => '審査待ち';

  @override
  String get workshopMineStatusApproved => '承認済み';

  @override
  String get workshopMineStatusRejected => '却下';

  @override
  String get workshopMineStatusWithdrawn => '取り下げ済み';

  @override
  String get workshopMineStatusDraft => '下書き';

  @override
  String get workshopMineDetailTitle => '投稿の詳細';

  @override
  String get workshopMineRefreshOne => 'この項目を更新';

  @override
  String get workshopMineAboutPending => '審査待ちです。承認されると「見つける」に表示されます。';

  @override
  String get workshopMineAboutApproved => '承認されました。公開状況は「見つける」で確認できます。';

  @override
  String get workshopMineAboutRejected => '審査を通りませんでした。';

  @override
  String get workshopMineAboutWithdrawn => '取り下げ済みで、元に戻せません。記録はワークショップに残りますが、「すべて」で非表示にできます。';

  @override
  String get workshopMineHideWithdrawn => 'この端末で取り下げ済みの投稿を隠す';

  @override
  String get workshopMineAllHidden => '読み込んだ投稿はすべて非表示です。オフにすると再表示されます。';

  @override
  String get workshopMineAboutDraft => 'ファイルのアップロードが完了していないため、審査には進んでいません。';

  @override
  String get workshopMineReviewReason => '審査コメント';

  @override
  String get workshopMineWithdrawReason => '取り下げ理由';

  @override
  String get workshopMineWithdrawReasonHint => '例：誤ったファイルを上げた、修正してから再投稿したい';

  @override
  String get workshopMineCreatedAt => '提出日時';

  @override
  String get workshopMineUpdatedAt => '最終更新';

  @override
  String get workshopMineDetailStale => 'この項目を更新できなかったため、前回読み込んだ状態を表示しています。';

  @override
  String get workshopMineAccountChanged => 'アカウントが切り替わりました';

  @override
  String get workshopMineAccountChangedMessage => 'この投稿は以前のアカウントに属しているため表示されなくなりました。';

  @override
  String get workshopMineWithdraw => '投稿を取り下げる';

  @override
  String get workshopMineWithdrawConfirmTitle => 'この投稿を取り下げますか？';

  @override
  String workshopMineWithdrawConfirmMessage(String title) {
    return '「$title」は公開停止になり、このバージョンはダウンロードできず、同じ番号での再公開もできません。元に戻せません。';
  }

  @override
  String get workshopMineWithdrawConfirm => '取り下げる';

  @override
  String get workshopMineWithdrawing => '取り下げ中…';

  @override
  String get workshopMineWithdrawDone => '投稿を取り下げました';

  @override
  String get workshopMineWithdrawUnknown => '取り下げできたか不明です。先に結果を確認してください。';

  @override
  String get workshopMineWithdrawQuery => '結果を確認';

  @override
  String get workshopMineWithdrawStill => '確認したところ、まだ取り下げられていませんでした。必要であれば再度取り下げを実行できます。';

  @override
  String get workshopMineWithdrawReconciled => '確認したところ、すでに取り下げ済みになっていました。';

  @override
  String get workshopMineReasonEmpty => '先に理由を入力してください。';

  @override
  String workshopMineReasonTooLong(String max) {
    return '最大$max文字までです。文字数を超えています。';
  }

  @override
  String get workshopMineReasonBadChars => '使用できない文字が含まれています。削除してからもう一度お試しください。';

  @override
  String get workshopMineReasonRejected => 'この理由は受理されませんでした。内容を修正してお試しください。';

  @override
  String workshopReportTarget(String title, String version) {
    return '$title・$version';
  }

  @override
  String get workshopReportReason => '通報理由';

  @override
  String get workshopReportReasonHint => '問題点をご記入ください（例：権利侵害、不適切な内容）';

  @override
  String get workshopReportNote => '審査担当者が確認します。作品が自動で非公開になることはありません。';

  @override
  String get workshopReportSubmit => '通報を送信';

  @override
  String get workshopReportSending => '送信中…';

  @override
  String get workshopReportDone => '通報を受け付けました。審査担当者が確認します。';

  @override
  String get workshopReportSignInTitle => '通報にはGitHubアカウントが必要です';

  @override
  String get workshopReportSignInMessage => 'ログインすると通報を送信できます。';

  @override
  String get workshopReportConsentMessage => '本人確認のため GitHub の認証情報をワークショップへ送ります。同意すると通報できます。';

  @override
  String get workshopReportUnknownTitle => '送信できたか確認できません';

  @override
  String get workshopReportUnknownMessage => '前回の通報は届いた可能性がありますが、確認できません。再送すると重複することがあります。';

  @override
  String workshopReportUnknownOther(String id, String version) {
    return '前回の通報対象は $id $version です。';
  }

  @override
  String get workshopReportUnknownAgain => '重複の可能性を承知して入力し直す';

  @override
  String get workshopPublishTitle => '投稿';

  @override
  String get workshopPublishClosedTitle => 'ワークショップは現在投稿を受け付けていません';

  @override
  String get workshopPublishClosedMessage => '提出済みの作品は引き続き「自分の投稿」から確認できます。';

  @override
  String get workshopPublishSignInTitle => '先にGitHubアカウントでログインしてください';

  @override
  String get workshopPublishSignInMessage => 'ワークショップでは投稿者の確認にGitHubアカウントを使用します。';

  @override
  String get workshopPublishProfileTitle => 'GitHubアカウント情報をまだ取得できていません';

  @override
  String get workshopPublishProfileMessage => '投稿するには先にアカウント情報を取得する必要があります。';

  @override
  String get workshopPublishCheckFailedTitle => '前回の投稿記録を読み込めませんでした';

  @override
  String get workshopPublishCheckLocked => '重複投稿を防ぐため、先に前回の記録を読み込んでください。';

  @override
  String get workshopPublishWaitingPrevious => '前の処理がまだ終わっていません。少々お待ちください。';

  @override
  String get workshopPublishChooseTitle => '投稿する作品を選ぶ';

  @override
  String get workshopPublishCompanionCurrent => '現在のコンパニオン';

  @override
  String get workshopPublishSourcesEmptyTitle => 'この端末に投稿できる作品がありません';

  @override
  String get workshopPublishSourcesEmptyMessage => 'テーマ・ペット・コンパニオンを作るか、ZIP を選択してください';

  @override
  String get workshopPublishFromFile => 'ファイルから選ぶ';

  @override
  String get workshopPublishFromFileHint => 'テーマ・ペット・コンパニオンのZIP（事前のインポート不要）';

  @override
  String get workshopPublishTitleEnHelper => '任意。空欄の場合は中国語名を使用します';

  @override
  String get workshopPublishAuthorHelper => '任意。空欄の場合はGitHubユーザー名を使用します';

  @override
  String get workshopPublishLicenseHelper => '任意。既定は「作者許諾」';

  @override
  String get workshopPublishSourcesIssue => '端末内の投稿可能な作品を読み込めませんでした。';

  @override
  String get workshopPublishThemesIssue => '端末内のテーマパックを読み込めませんでした。';

  @override
  String get workshopPublishPetsIssue => '端末内のピクセルペットを読み込めませんでした。';

  @override
  String get workshopPublishCompanionIssue => '端末内のコンパニオンを読み込めませんでした。';

  @override
  String get workshopPublishNoCompanion => '端末にコンパニオンがいません。先にコンパニオンルームで1人迎えてください。';

  @override
  String get workshopPublishSectionSource => '投稿内容';

  @override
  String get workshopPublishChange => '変更';

  @override
  String get workshopPublishSectionNames => '名前';

  @override
  String get workshopPublishTitleZh => '中国語名';

  @override
  String get workshopPublishTitleEn => '英語名';

  @override
  String get workshopPublishSectionInfo => '作品情報';

  @override
  String get workshopPublishId => '作品ID';

  @override
  String get workshopPublishIdHelper => '任意。空欄なら自動生成。小文字英数字とハイフン（-）のみ';

  @override
  String get workshopPublishAuthor => '作者';

  @override
  String get workshopPublishLicenseAuthor => '作者許諾';

  @override
  String get workshopPublishSourceLink => '提供元リンク';

  @override
  String get workshopPublishSourceHelper => '任意。https:// で始めます。空欄なら GitHub ページ';

  @override
  String get workshopPublishSectionAbout => '紹介（任意）';

  @override
  String get workshopPublishCategory => 'カテゴリ';

  @override
  String get workshopPublishCategoryHelper => '任意。カテゴリから作品を見つけやすくなります';

  @override
  String get workshopPublishTags => 'タグ';

  @override
  String get workshopPublishTagsHelper => 'カンマ区切りで最大8個まで';

  @override
  String get workshopPublishRecommendedTags => 'おすすめタグ';

  @override
  String get workshopPublishNext => '次へ';

  @override
  String get workshopPublishPreparing => 'パッケージ作成中…';

  @override
  String get workshopPublishBadTitle => '名前は必須で、最大120文字までです';

  @override
  String get workshopPublishBadId => '小文字英数字とハイフンのみ、最大40文字までです';

  @override
  String get workshopPublishBadVersion => '1.0.0 のようなバージョン形式で入力してください';

  @override
  String get workshopPublishBadAuthor => '作者名は必須で、最大256文字までです';

  @override
  String get workshopPublishBadLicense => 'ライセンスを選択してください';

  @override
  String get workshopPublishBadSource => 'https:// で始まるリンクを入力してください';

  @override
  String get workshopPublishBadDescription => '概要は最大512文字までです';

  @override
  String get workshopPublishBadCategory => '有効なカテゴリを選択してください';

  @override
  String get workshopPublishBadTags => 'タグは最大8個、各32文字以内で重複不可です';

  @override
  String get workshopPublishBadRights => '先にこの内容を共有する権利があることを確認してください';

  @override
  String get workshopPublishFiles => 'パッケージ内のファイル';

  @override
  String get workshopPublishEdit => '情報を修正';

  @override
  String get workshopPublishRights => 'この内容を共有する権利があることを確認しました';

  @override
  String get workshopPublishReviewNote => '提出後はワークショップの審査を経て公開されます。';

  @override
  String get workshopPublishSubmit => '投稿する';

  @override
  String get workshopPublishPhaseWorking => '処理中…';

  @override
  String get workshopPublishPhaseUploading => 'アップロード中';

  @override
  String get workshopPublishPhaseWaiting => '送信完了。ワークショップの確認を待っています…';

  @override
  String get workshopPublishStay => 'この画面を離れても中断されません。';

  @override
  String get workshopPublishDoneTitle => 'ワークショップへ提出しました（審査待ち）';

  @override
  String get workshopPublishDoneMessage => '進捗は「自分の投稿」で確認できます。';

  @override
  String get workshopPublishBackToMine => '自分の投稿へ戻る';

  @override
  String get workshopPublishApprovedTitle => 'この投稿は審査を通過しました';

  @override
  String get workshopPublishApprovedMessage => '公開状況は「見つける」で確認できます。';

  @override
  String get workshopPublishRejectedTitle => 'この投稿は審査を通りませんでした';

  @override
  String get workshopPublishWithdrawnTitle => 'この投稿は取り下げ済みです';

  @override
  String workshopPublishReason(String reason) {
    return '理由：$reason';
  }

  @override
  String get workshopPublishAgain => '再投稿する';

  @override
  String get workshopPublishAgainMessage => '修正してからもう一度投稿できます。';

  @override
  String get workshopPublishRecordKept => '結果は確定しましたが、端末内の投稿記録を削除できませんでした。';

  @override
  String get workshopPublishLeftovers => '端末内の一時ファイルを削除できませんでした。';

  @override
  String get workshopPublishPendingTitle => '未完了の投稿があります';

  @override
  String get workshopPublishPendingMessage => 'ワークショップに届いたか不明です。続行すると元の投稿を確認し、未完了なら再開します。';

  @override
  String get workshopPublishLocalStart => 'この端末での開始日時';

  @override
  String get workshopPublishCapacityUnknown => 'サーバーが満杯です。重複を防ぐため、この記録を残し、復旧後にここで結果を確認してください。';

  @override
  String get workshopPublishPendingLocked => '内容はロック中です。問題が解決したら続行できます。';

  @override
  String get workshopPublishPendingUnsent => 'まだ送信されていません。後で続行するか、戻って編集・選び直しができます。';

  @override
  String get workshopPublishEditUnsent => '戻って編集';

  @override
  String get workshopPublishUnknownTitle => '提出できたか確認できません';

  @override
  String get workshopPublishUnknownMessage => 'ワークショップから応答がありません。「結果を確認」でこの投稿を照会し、未完了なら再開します。重複はしません。';

  @override
  String get workshopPublishContinue => '投稿を続行';

  @override
  String get workshopPublishCheckResult => '結果を確認';

  @override
  String get workshopPublishCheckAgain => '再照会';

  @override
  String get workshopPublishErrorInvalid => '修正が必要な項目があります。';

  @override
  String get workshopPublishErrorMismatch => 'パッケージの内容が入力情報と一致しません。もう一度お試しください。';

  @override
  String get workshopPublishErrorPending => '未完了の投稿が残っています。先に完了させてください。';

  @override
  String get workshopPublishErrorTooLarge => '作品パッケージがワークショップのサイズ上限を超えています。';

  @override
  String get workshopPublishErrorMetadata => '入力情報がワークショップの検証を通りませんでした。修正して再試行してください。';

  @override
  String get workshopPublishErrorNotReady => 'まだ準備ができていません。少し待ってからもう一度お試しください。';

  @override
  String get workshopPublishErrorAgain => '現在は再投稿できません。';

  @override
  String get workshopPublishSectionPreview => 'プレビュー画像';

  @override
  String get workshopPublishPreviewSwitch => 'ワークショップにプレビュー画像を表示';

  @override
  String get workshopPublishPreviewIdle => '待機アニメーションの最初のフレームを使用';

  @override
  String get workshopPublishSectionCover => 'カバー画像（任意）';

  @override
  String get workshopPublishCoverPick => 'カバー画像を選ぶ';

  @override
  String get workshopPublishCoverHelper => '選ばない場合は名前の頭文字を使います';

  @override
  String get workshopPublishCoverGenerating => 'カバー画像を生成中です。自分で選ぶこともできます。';

  @override
  String get workshopPublishCoverChosen => '投稿用カバー';

  @override
  String get workshopPublishCoverReplace => '変更';

  @override
  String get workshopPublishCoverRemove => '削除';

  @override
  String get workshopPublishCoverBadSize => '画像が空か32 MBを超えています。別の画像をお試しください。';

  @override
  String get workshopPublishCoverBadPng => '画像が破損しているか未対応の形式です。別の画像をお試しください。';

  @override
  String get workshopPublishCoverBadDimensions => '画像の解像度が高すぎます。縮小してから選び直してください。';

  @override
  String get workshopPublishCoverUnreadable => 'この画像を読み込めませんでした。別の画像をお試しください。';

  @override
  String get workshopPublishReviewPreviewIdle => '待機アニメの最初のフレーム';

  @override
  String get workshopPublishReviewPreviewNone => 'プレビュー画像なし';

  @override
  String get workshopPublishErrorPreviewPet => 'このペットの画像は 512 px を超えています。プレビューをオフにして投稿してください。';

  @override
  String get workshopPublishErrorPreviewConflict => 'パックに preview.png がすでにあります。カバーを外して投稿してください。';

  @override
  String get workshopPublishErrorPreviewMissing => '選択したプレビュー画像が見つかりません。選び直すかプレビューなしで投稿してください。';

  @override
  String get workshopPublishErrorPreviewUnsupported => '現在プレビュー画像に対応していません。外して投稿してください。';

  @override
  String get workshopPublishLetGo => 'この記録を手放す';

  @override
  String get workshopPublishLetGoTitle => '端末内のこの記録を手放しますか？';

  @override
  String workshopPublishLetGoAccount(String worker) {
    return 'この端末にある、このアカウントの $worker の未完了記録を削除します。';
  }

  @override
  String workshopPublishLetGoAll(String worker) {
    return 'この端末の記録を読み込めません。$worker の分だけでなく、全アカウントの未完了記録を消去します。';
  }

  @override
  String get workshopPublishLetGoFacts => 'ワークショップ側は取り消されません。届いていれば「自分の投稿」に残り、再投稿すると重複します。届いていなければ再投稿が必要です。';

  @override
  String get workshopPublishLetGoFactsKnown => 'ワークショップ側は変わらず、「自分の投稿」に残ります。';

  @override
  String get workshopPublishLetGoConfirm => '記録を手放す';

  @override
  String get workshopPublishLetGoDone => '端末内の記録を手放しました';

  @override
  String get workshopPublishLetGoStale => '記録が先ほど変更されました。もう一度タップして再確認してください。';

  @override
  String get workshopPublishLetGoUnsupported => 'このバージョンではここから記録を手放せません。';

  @override
  String get workspaceRecoveryTitle => 'ワークスペース索引のリカバリ';

  @override
  String get workspaceRecoveryEnable => 'リカバリ用索引を使用';

  @override
  String get workspaceRecoveryDisable => '元の索引に戻す';

  @override
  String get workspaceRecoveryHint => 'チャット一覧が開かないとき、予備の索引で復旧';

  @override
  String get workspaceRecoveryActive => 'リカバリ用索引を使用中。元の索引も残っています';

  @override
  String get workspaceRecoveryWorking => '処理中…';

  @override
  String get workspaceRecoveryEnableBody =>
      'エンジンを再起動し、既存のフォルダから一覧を作り直します。チャットと元の索引は残ります。ワークスペースの名前、並び順、アーカイブは引き継がれず、空のワークスペースは表示されない場合があります。';

  @override
  String get workspaceRecoveryDisableBody => 'エンジンを再起動します。元の不具合が再発することがあります。リカバリ用索引と新しいチャットは残りますが、元の一覧に表示されない場合があります。';

  @override
  String get workspaceRecoveryEnableStart => '有効化して再起動';

  @override
  String get workspaceRecoveryDisableStart => '元の索引で再起動';

  @override
  String get workspaceRecoveryUnavailable => 'このバージョンは索引リカバリに対応していません。アプリを更新してください。';

  @override
  String get workspaceRecoveryRestartIncomplete => '切り替えましたが、古いエンジンがまだ停止していません。停止後に起動してください。';

  @override
  String get workspaceRecoverySaveFailed => '切り替えできず、エンジンは再起動していません。ログを確認してください。';

  @override
  String get workspaceRecoveryFailed => '操作を完了できませんでした。エンジンのログを確認してください。';

  @override
  String get workspaceRecoveryEnableAsk => 'リカバリ用索引に切り替えますか？';

  @override
  String get workspaceRecoveryDisableAsk => '元の索引に戻しますか？';
}
