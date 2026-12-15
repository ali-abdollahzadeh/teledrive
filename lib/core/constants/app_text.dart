import 'package:flutter/widgets.dart';

/// Centralized UI text constants for TeleDrive.
///
/// Use these constants for all user-visible strings: button labels, page
/// titles, form labels, validation messages, error messages, empty-state
/// messages, and dialog texts.
///
/// Internal/technical values (route names, API paths, database keys, debug
/// messages) live separately in [AppConstants].
class AppText {
  AppText._();

  static const supportedLocales = [Locale('en'), Locale('pt', 'BR')];

  static AppStrings of(BuildContext context) => AppStrings._(
        Localizations.maybeLocaleOf(context)?.languageCode == 'pt',
      );

  // ---------------------------------------------------------------------------
  // Welcome screen
  // ---------------------------------------------------------------------------
  static const getStarted = 'Get Started';
  static const dataStaysOnDevice =
      'Your files are stored in your Telegram account.';

  static const welcomeHeadline = 'TeleDrive';
  static const welcomeSubtitlePart1 = 'Your ';
  static const welcomeSubtitlePart2 = 'Telegram';
  static const welcomeSubtitlePart3 = ', your ';
  static const welcomeSubtitlePart4 = 'cloud';
  static const welcomeSubtitlePart5 = '.';

  static const featurePrivacyTitle = 'Privacy';
  static const featurePrivacySubtitle =
      'No ad trackers or TeleDrive servers for your files.';

  static const featureSpaceTitle = 'Telegram Storage';
  static const featureSpaceSubtitle =
      'Store files in your account, subject to Telegram limits.';

  static const featureFastTitle = 'Blazing Fast';
  static const featureFastSubtitle = 'Optimized transfers to save you time.';

  static const featureFoldersTitle = 'Smart Folders';
  static const featureFoldersSubtitle =
      'Easily sort and structure your digital life.';

  static const welcomeFooter = 'Your files are stored in Telegram.';

  // Feature pills
  static const pillPrivate = 'Private';
  static const pillUpload = 'Upload';
  static const pillOrganize = 'Organize';
  static const pillPreview = 'Preview';

  // Theme toggle tooltips
  static const tooltipDarkMode = 'Dark mode';
  static const tooltipLightMode = 'Light mode';
  static const tooltipSystemTheme = 'System theme';

  // ---------------------------------------------------------------------------
  // Auth — API credentials screen
  // ---------------------------------------------------------------------------
  static const connectAccount = 'Connect Account';

  // login page
  static const signInWithTelegram = 'Sign In With Telegram';
  static const enterYourPhone =
      'Enter the phone number \n linked to your Telegram account.';

  // Form labels & hints
  static const phoneNumber = 'Phone Number';
  static const phoneNumberHint = '+1 234 567 8900';
  static const enterPhoneNumber = 'Enter your phone number';

  static const phoneLoginDescription =
      'We use your phone number only to log in to your Telegram account.';

  // Validation messages
  static const phoneNumberRequired =
      'Phone number connected to Telegram is required';
  static const phoneNumberInvalid =
      'Enter a valid phone number connected to Telegram';

  // Info card
  static const telegramSessionStoredOnDevice =
      'Your telegram session is stored only on your device. It never leaves your phone.';

  // Button
  static const continueButton = 'Continue';

  // ---------------------------------------------------------------------------
  // Auth — Code verification screen
  // ---------------------------------------------------------------------------
  static const verifyCode = 'Verify Code';
  static const enterVerificationCode = 'Enter verification code';
  static const codeSentTo =
      'Enter the verification code for'; // append phone number
  static const verificationCode = 'Verification Code';
  static const verificationCodeHint = '12345';
  static const pleaseEnterFullCode = 'Please enter the full verification code';
  static const didntReceiveCode = "Didn’t get the code?";
  static const resendIn = 'Resend in '; // append countdown string, e.g. "60s"
  static const resend = 'Resend';
  static const verify = 'Verify';

  // ---------------------------------------------------------------------------
  // Auth — Password / 2-step verification screen
  // ---------------------------------------------------------------------------
  static const twoStepVerification = 'Two-Step Verification';
  static const twoStepEnabled = '2-Step verification enabled';
  static const enterTwoStepPassword =
      'Enter your Telegram two-step verification password to continue.';
  static const password = 'Password';
  static const passwordHint = '••••••••';
  static const verifyPassword = 'Verify Password';

  // ---------------------------------------------------------------------------
  // Drive — home screen
  // ---------------------------------------------------------------------------
  static const appTitle = 'TeleDrive';
  static const upload = 'Upload';
  static const uploadFiles = 'Upload Files';
  static const uploadFilesSubtitle = 'Select individual files to upload';
  static const uploadFolder = 'Upload Folder (.zip)';
  static const uploadFolderSubtitle =
      'Automatically compress a folder into .zip';
  static const compressingFolder = 'Compressing folder...';
  static const compressingFolderSubtitle = 'Preparing archive for upload';
  static const folderEmpty = 'The selected folder is empty.';
  static const folderEmptyDetails =
      'No files were found in the selected folder.';
  static const folderTooLarge =
      'The compressed folder exceeds Telegram\'s 2.0 GB limit.';
  static const cancelCompression = 'Cancel';
  static const uploadingFiles = 'Uploading'; // append " N file(s)..."
  static const uploadingFilesSuffix = 'file(s)...';

  // Tooltip labels (app bar)
  static const tooltipSearch = 'Search';
  static const tooltipToggleView = 'Toggle view';
  static const tooltipCreateFolder = 'Create folder';
  static const createFolderTelegramNote =
      'A private Telegram channel will be created in your account to store these files.';
  static const tooltipSettings = 'Settings';
  static const tooltipDeleteSelected = 'Delete selected';

  // Create-folder dialog
  static const createFolder = 'Create Folder';
  static const folderNameHint = 'Folder name';
  static const cancel = 'Cancel';
  static const create = 'Create';

  // Upload destination sheet
  // "Upload N file(s) to..." is built dynamically in the screen.

  // Empty state
  static const noFilesYet = 'No files yet';
  static const uploadFirstFile = 'Send a file to Saved Messages or a folder.';

  // Loading
  static const loadingFiles = 'Loading files...';

  // Selected count suffix (built dynamically: "$n selected")
  static const selected = 'selected';

  // Deletion snack-bar
  static const undo = 'UNDO';
  static const willBeDeleted =
      'will be deleted'; // for single file: '"name" will be deleted'
  static const filesWillBeDeleted =
      'files will be deleted'; // for multiple files

  // Filter chip labels
  static const filterAll = 'All';
  static const filterImages = 'Images';
  static const filterVideos = 'Videos';
  static const filterAudio = 'Audio';
  static const filterPdf = 'PDF';
  static const filterDocs = 'Docs';
  static const filterArchives = 'Archives';
  static const filterOther = 'Other';

  // Sort menu items
  static const sortNewest = 'Newest first';
  static const sortOldest = 'Oldest first';
  static const sortNameAZ = 'Name A\u2013Z';
  static const sortNameZA = 'Name Z\u2013A';
  static const sortLargest = 'Largest first';
  static const sortSmallest = 'Smallest first';

  // File count in folder list
  static const fileCountSuffix = 'files'; // e.g. "3 files"

  // ---------------------------------------------------------------------------
  // Drive — file details screen
  // ---------------------------------------------------------------------------
  static const fileDetails = 'File Details';
  static const fileNotFound = 'File not found';
  static const infoLabelSize = 'Size';
  static const infoLabelUploaded = 'Uploaded';
  static const infoLabelType = 'Type';
  static const infoLabelMessageId = 'Message ID';
  static const startingDownload = 'Starting download...';
  static const downloadingPercent = 'Downloading'; // append " N%"
  static const open = 'Open';
  static const download = 'Download';
  static const share = 'Share';
  static const downloading = 'Downloading...';
  static const delete = 'Delete';
  static const downloadFailed = 'Download failed: '; // append error
  static const fileDownloadedTo = 'File downloaded to: '; // append path
  static const noPreviewAvailable =
      'File downloaded. In-app preview is not available for this file type.';

  // ---------------------------------------------------------------------------
  // Drive — folder screen
  // ---------------------------------------------------------------------------
  static const folderIsEmpty = 'Folder is empty';
  static const uploadFilesToFolder = 'Upload files to '; // append folder name
  static const downloadedSnack = 'downloaded'; // e.g. "file.jpg downloaded"
  static const shareFailed = 'Share failed: '; // append error

  // ---------------------------------------------------------------------------
  // Search screen
  // ---------------------------------------------------------------------------
  static const searchHint = 'Search files...';
  static const searchYourFiles = 'Search your files';
  static const searchSubtitle =
      'Type to search across all your Telegram Drive files';
  static const noResultsFound = 'No results found';
  static const noResultsSubtitle = 'Try a different search term or filter';

  // ---------------------------------------------------------------------------
  // Settings screen
  // ---------------------------------------------------------------------------
  static const settingsTitleTheme = 'Theme';
  static const settingsSubtitleTheme = 'Choose your theme';
  static const themeSystem = 'System';
  static const themeDark = 'Dark';
  static const themeLight = 'Light';

  static const settingsTitlePrivacy = 'Privacy & Security';
  static const settingsSubtitlePrivacy = 'Session, Devices, Local Data';

  static const settingsTitleDataStorage = 'Data and Storage';
  static const settingsSubtitleDataStorage = 'Clear TDLib cache';
  static const cacheCleared = 'Cache cleared successfully';

  static const settingsTitleDownloadLocation = 'Download Location';

  static const settingsTitlePrivacyPolicy = 'Privacy Policy';
  static const settingsSubtitlePrivacyPolicy =
      'Rules for using TeleDrive responsibly';

  static const settingsTitleTermsOfUse = 'Terms of Use';
  static const settingsSubtitleTermsOfUse =
      'Legal terms for using TeleDrive services';

  static const settingsTitleLicenses = 'Open Source Licenses';
  static const settingsSubtitleLicenses = 'Flutter and package licenses';

  static const settingsTitleLogOut = 'Log Out';
  static const settingsSubtitleLogOut = 'Remove session from this device';

  static const telegramUser = 'Telegram User';
  static const errorLoadingProfile = 'Error loading profile';

  // Logout dialog
  static const logOutDialogTitle = 'Log Out';
  static const logOutDialogContent =
      'Are you sure you want to log out? Your session will be removed from this device.';
  static const logOutConfirm = 'Log Out';

  // Clear session dialog
  static const clearSessionDialogTitle = 'Clear Local Session';
  static const clearSessionDialogContent =
      'This will remove your local session data. You will need to log in again.';
  static const clearSessionConfirm = 'Clear';

// ---------------------------------------------------------------------------
// Privacy Policy screen
// ---------------------------------------------------------------------------
  static const privacyPolicyTitle = 'Privacy Policy';

  static const privacyCommitmentHeading = 'Our Commitment to Privacy';
  static const privacyCommitmentBody =
      'TeleDrive is built to respect your privacy. The app is designed to help you access and manage files from your own Telegram account without using our own servers.';

  static const privacySection1Title = 'No Personal Data Sold or Shared';
  static const privacySection1Body =
      'We do not sell your personal data, share it with advertisers, or use it for tracking. TeleDrive does not include ads or advertising trackers.';

  static const privacySection2Title = 'Telegram Account Access';
  static const privacySection2Body =
      'TeleDrive connects to your Telegram account only to provide app features such as file browsing, previewing, uploading, downloading, and opening your files. Authentication and Telegram data access are handled through Telegram/TDLib. You are responsible for using your Telegram account in accordance with Telegram’s Terms of Service.';

  static const privacySection3Title = 'Local Storage';
  static const privacySection3Body =
      'Some app data, such as session information, cached files, and downloaded files, may be stored locally on your device so the app can work correctly. You can remove this data by clearing the app data or uninstalling the app.';

  static const privacySection4Title = 'No TeleDrive Servers';
  static const privacySection4Body =
      'TeleDrive does not operate its own servers to store your Telegram files, messages, phone number, or account data. Your files remain on your device and within the Telegram account storage spaces you choose to use, such as Saved Messages or private channels.';

  static const privacySection5Title = 'Free and Open Source';
  static const privacySection5Body =
      'TeleDrive is a free and open-source project. There are no hidden fees, no ads, and no advertising trackers.';

  static const privacySection6Title = 'Independent Project';
  static const privacySection6Body =
      'TeleDrive is an independent project and is not affiliated with, endorsed by, or sponsored by Telegram.';

  static const privacyLastUpdated = 'Last updated: May 2026';

  // ---------------------------------------------------------------------------
  // Terms of Use screen
  // ---------------------------------------------------------------------------
  static const termsOfUseTitle = 'Terms of Use';

  static const termsIntroHeading = 'Using TeleDrive Responsibly';
  static const termsIntroBody =
      'By using TeleDrive, you agree to use the app responsibly and in accordance with Telegram’s Terms of Service and any applicable laws. TeleDrive is an independent tool that helps you manage files in your own Telegram account.';

  static const termsSection1Title = 'Independent Project';
  static const termsSection1Body =
      'TeleDrive is not affiliated with, endorsed by, or sponsored by Telegram. Telegram names, services, and infrastructure belong to Telegram and are governed by Telegram’s own rules and policies.';

  static const termsSection2Title = 'Your Telegram Account';
  static const termsSection2Body =
      'You are responsible for your own Telegram account and for all activity performed through it. TeleDrive only acts as a client interface to help you access and manage files using your account.';

  static const termsSection3Title = 'Acceptable Use';
  static const termsSection3Body =
      'You must not use TeleDrive to upload, store, share, or manage illegal, harmful, abusive, copyrighted, or otherwise unauthorized content. You must also avoid spam, automated abuse, mass account activity, or any behavior that may violate Telegram’s Terms of Service.';

  static const termsSection4Title = 'Telegram Limits and Availability';
  static const termsSection4Body =
      'TeleDrive depends on Telegram/TDLib and Telegram’s services. Features may stop working, become limited, or behave differently if Telegram changes its API, applies account limits, restricts activity, or changes its policies.';

  static const termsSection5Title = 'Private Channels and Folders';
  static const termsSection5Body =
      'Some TeleDrive folders may be created as private Telegram channels or use spaces such as Saved Messages. You should create and use these folders reasonably and avoid excessive automated creation, uploading, or other activity that may look abusive to Telegram.';

  static const termsSection6Title = 'No Guarantee of Service';
  static const termsSection6Body =
      'TeleDrive is provided as is, without warranties or guarantees. We do not guarantee that files, previews, downloads, uploads, sessions, or Telegram access will always work without errors or interruptions.';

  static const termsSection7Title = 'No Responsibility for User Content';
  static const termsSection7Body =
      'You are fully responsible for the files and content you access, upload, download, store, or manage through TeleDrive. TeleDrive does not review or control your personal Telegram content.';

  static const termsSection8Title = 'Open Source Project';
  static const termsSection8Body =
      'TeleDrive is a free and open-source project. You may review the source code to understand how the app works. Future versions may change features, limitations, or supported platforms.';

  static const termsLastUpdated = 'Last updated: May 2026';

  // ---------------------------------------------------------------------------
  // Preview screens (shared)
  // ---------------------------------------------------------------------------
  static const downloadFirst = 'Download first, then share.';
  static const audioDownloaded = 'Audio downloaded.';
  static const imageDownloaded = 'Image downloaded.';
  static const pdfDownloaded = 'PDF downloaded.';
  static const videoDownloaded = 'Video downloaded.';

  // Audio player
  static const audioPlayer = 'Audio Player';
  static const audioFile = 'Audio File';
  static const downloadingLabel = 'Downloading...';

  // Image preview
  static const imagePreview = 'Image Preview';
  static const imageNotFound = 'Image not found';
  static const downloadImageFirst =
      'Download this image first, then tap Open in App.';

  // PDF preview
  static const pdfViewer = 'PDF Viewer';
  static const pdfNotFound = 'PDF file not found';
  static const downloadPdfFirst =
      'Download this PDF first, then tap Open in App.';

  // Video preview
  static const videoPreview = 'Video Preview';
  static const downloadToPlayVideo = 'Download the file to play video';
  static const downloadToPlay = 'Download to Play';

  // ---------------------------------------------------------------------------
  // Common widgets
  // ---------------------------------------------------------------------------
  static const somethingWentWrong = 'Something went wrong';
  static const tryAgain = 'Try Again';

  // Upload progress card
  static const uploadingN = 'Uploading'; // append " N file(s)..."

  // ---------------------------------------------------------------------------
  // Auth & Platform Failures
  // ---------------------------------------------------------------------------
  static const registrationRequired = 'REGISTRATION_REQUIRED';
  static const registrationRequiredMessage =
      'An active Telegram account is required to proceed. Please create a Telegram account first.';
  static const phoneNumberInvalidKey = 'PHONE_NUMBER_INVALID';
  static const phoneNumberInvalidMessage = 'Invalid phone number format.';
  static const phoneCodeInvalid = 'PHONE_CODE_INVALID';
  static const phoneCodeInvalidMessage = 'The verification code is incorrect.';
  static const phoneCodeExpired = 'PHONE_CODE_EXPIRED';
  static const phoneCodeExpiredMessage =
      'The code has expired. Please try again.';
  static const passwordHashInvalid = 'PASSWORD_HASH_INVALID';
  static const passwordHashInvalidMessage = 'Wrong password. Please try again.';
  static const connectionTimedOut =
      'Connection timed out. Check your internet.';

  // ---------------------------------------------------------------------------
  // Upload Limitations (Size & Count Constraints)
  // ---------------------------------------------------------------------------
  static const tooManySharedFilesTitle = 'Too Many Shared Files';
  static const tooManySharedFilesContent =
      'You can only import up to 10 shared files at a time to prevent overwhelming the client.';
  static const tooManyFilesSelectedTitle = 'Too Many Files Selected';
  static const tooManyFilesSelectedContent =
      'You can only select and upload up to 10 files at a time to prevent overwhelming the client.';
  static const fileSizeExceededTitle = 'File Size Exceeded';
  static const fileExceedsTelegramLimit =
      'File size exceeds the 2.0 GB Telegram limit.';
  static const ok = 'OK';

  static String sharedFileSizeExceededSingle(String filename) =>
      'The shared file "$filename" exceeds the 2.0 GB Telegram size limit. Import blocked.';

  static String sharedFileSizeExceededMultiple(String filenames) =>
      'The following shared files exceed the 2.0 GB Telegram size limit and have been blocked: $filenames.';

  static String fileSizeExceededSingle(String filename) =>
      'The file "$filename" exceeds the 2.0 GB Telegram size limit. Upload blocked.';

  static String fileSizeExceededMultiple(String filenames) =>
      'The following files exceed the 2.0 GB Telegram size limit and have been blocked: $filenames.';
}

/// Locale-aware text resolved from the nearest MaterialApp.
class AppStrings {
  const AppStrings._(this.isPortuguese);

  final bool isPortuguese;

  String tr(String english, String portuguese) =>
      isPortuguese ? portuguese : english;

  String get getStarted => tr(AppText.getStarted, "Começar");
  String get dataStaysOnDevice => tr(AppText.dataStaysOnDevice,
      "Seus arquivos ficam na sua conta do Telegram.");
  String get welcomeHeadline => tr(AppText.welcomeHeadline, "TeleDrive");
  String get welcomeSubtitlePart1 => tr(AppText.welcomeSubtitlePart1, "Seu ");
  String get welcomeSubtitlePart2 =>
      tr(AppText.welcomeSubtitlePart2, "Telegram");
  String get welcomeSubtitlePart3 => tr(AppText.welcomeSubtitlePart3, ", sua ");
  String get welcomeSubtitlePart4 => tr(AppText.welcomeSubtitlePart4, "nuvem");
  String get welcomeSubtitlePart5 => tr(AppText.welcomeSubtitlePart5, ".");
  String get featurePrivacyTitle =>
      tr(AppText.featurePrivacyTitle, "Privacidade");
  String get featurePrivacySubtitle => tr(AppText.featurePrivacySubtitle,
      "Sem rastreadores de anúncios ou servidores próprios para seus arquivos.");
  String get featureSpaceTitle =>
      tr(AppText.featureSpaceTitle, "Espaço no Telegram");
  String get featureSpaceSubtitle => tr(AppText.featureSpaceSubtitle,
      "Guarde seus arquivos na sua conta, conforme os limites do Telegram.");
  String get featureFastTitle =>
      tr(AppText.featureFastTitle, "Transferências otimizadas");
  String get featureFastSubtitle =>
      tr(AppText.featureFastSubtitle, "Envie e baixe arquivos com facilidade.");
  String get featureFoldersTitle =>
      tr(AppText.featureFoldersTitle, "Pastas inteligentes");
  String get featureFoldersSubtitle => tr(
      AppText.featureFoldersSubtitle, "Organize seus arquivos do seu jeito.");
  String get welcomeFooter =>
      tr(AppText.welcomeFooter, "Seus arquivos são armazenados no Telegram.");
  String get pillPrivate => tr(AppText.pillPrivate, "Privado");
  String get pillUpload => tr(AppText.pillUpload, "Enviar");
  String get pillOrganize => tr(AppText.pillOrganize, "Organizar");
  String get pillPreview => tr(AppText.pillPreview, "Visualizar");
  String get tooltipDarkMode => tr(AppText.tooltipDarkMode, "Modo escuro");
  String get tooltipLightMode => tr(AppText.tooltipLightMode, "Modo claro");
  String get tooltipSystemTheme =>
      tr(AppText.tooltipSystemTheme, "Tema do sistema");
  String get connectAccount => tr(AppText.connectAccount, "Conectar conta");
  String get signInWithTelegram =>
      tr(AppText.signInWithTelegram, "Entrar com o Telegram");
  String get enterYourPhone => tr(AppText.enterYourPhone,
      "Digite o número de telefone vinculado à sua conta do Telegram.");
  String get phoneNumber => tr(AppText.phoneNumber, "Número de telefone");
  String get phoneNumberHint =>
      tr(AppText.phoneNumberHint, "+55 11 91234-5678");
  String get enterPhoneNumber =>
      tr(AppText.enterPhoneNumber, "Digite seu número de telefone");
  String get phoneLoginDescription => tr(AppText.phoneLoginDescription,
      "Usamos seu número apenas para entrar na sua conta do Telegram.");
  String get phoneNumberRequired => tr(AppText.phoneNumberRequired,
      "Informe o número de telefone vinculado ao Telegram.");
  String get phoneNumberInvalid => tr(AppText.phoneNumberInvalid,
      "Digite um número de telefone válido vinculado ao Telegram.");
  String get telegramSessionStoredOnDevice => tr(
      AppText.telegramSessionStoredOnDevice,
      "Sua sessão do Telegram fica armazenada apenas neste dispositivo.");
  String get continueButton => tr(AppText.continueButton, "Continuar");
  String get verifyCode => tr(AppText.verifyCode, "Verificar código");
  String get enterVerificationCode =>
      tr(AppText.enterVerificationCode, "Digite o código de verificação");
  String get codeSentTo =>
      tr(AppText.codeSentTo, "Digite o código de verificação para");
  String get verificationCode =>
      tr(AppText.verificationCode, "Código de verificação");
  String get verificationCodeHint => tr(AppText.verificationCodeHint, "12345");
  String get pleaseEnterFullCode => tr(
      AppText.pleaseEnterFullCode, "Digite o código de verificação completo.");
  String get didntReceiveCode =>
      tr(AppText.didntReceiveCode, "Não recebeu o código?");
  String get verificationDeliveryHint => tr(
      "Follow Telegram’s instructions to find your code.",
      "Siga as instruções do Telegram para encontrar o código.");

  String get resendIn => tr(AppText.resendIn, "Reenviar em ");
  String get resend => tr(AppText.resend, "Reenviar");
  String get verify => tr(AppText.verify, "Verificar");
  String get twoStepVerification =>
      tr(AppText.twoStepVerification, "Verificação em duas etapas");
  String get twoStepEnabled =>
      tr(AppText.twoStepEnabled, "Verificação em duas etapas ativada");
  String get enterTwoStepPassword => tr(AppText.enterTwoStepPassword,
      "Digite a senha da verificação em duas etapas do Telegram para continuar.");
  String get password => tr(AppText.password, "Senha");
  String get passwordHint => tr(AppText.passwordHint, "••••••••");
  String get verifyPassword => tr(AppText.verifyPassword, "Verificar senha");
  String get appTitle => tr(AppText.appTitle, "TeleDrive");
  String get upload => tr(AppText.upload, "Enviar");
  String get uploadFiles => tr(AppText.uploadFiles, "Enviar arquivos");
  String get uploadFilesSubtitle => tr(
      AppText.uploadFilesSubtitle, "Selecione os arquivos que deseja enviar");
  String get uploadFolder => tr(AppText.uploadFolder, "Enviar pasta (.zip)");
  String get uploadFolderSubtitle => tr(AppText.uploadFolderSubtitle,
      "Compacta automaticamente a pasta em um arquivo .zip");
  String get compressingFolder =>
      tr(AppText.compressingFolder, "Compactando pasta…");
  String get compressingFolderSubtitle =>
      tr(AppText.compressingFolderSubtitle, "Preparando o arquivo para envio");
  String get folderEmpty =>
      tr(AppText.folderEmpty, "A pasta selecionada está vazia.");
  String get folderEmptyDetails => tr(AppText.folderEmptyDetails,
      "Nenhum arquivo foi encontrado na pasta selecionada.");
  String get folderTooLarge => tr(AppText.folderTooLarge,
      "A pasta compactada excede o limite de 2 GB do Telegram.");
  String get cancelCompression => tr(AppText.cancelCompression, "Cancelar");
  String get uploadingFiles => tr(AppText.uploadingFiles, "Enviando");
  String get uploadingFilesSuffix =>
      tr(AppText.uploadingFilesSuffix, "arquivo(s)…");
  String get tooltipSearch => tr(AppText.tooltipSearch, "Pesquisar");
  String get tooltipToggleView =>
      tr(AppText.tooltipToggleView, "Alterar visualização");
  String get tooltipCreateFolder =>
      tr(AppText.tooltipCreateFolder, "Criar pasta");
  String get createFolderTelegramNote => tr(AppText.createFolderTelegramNote,
      "Um canal privado será criado na sua conta do Telegram para armazenar esses arquivos.");
  String get tooltipSettings => tr(AppText.tooltipSettings, "Configurações");
  String get tooltipDeleteSelected =>
      tr(AppText.tooltipDeleteSelected, "Excluir selecionados");
  String get createFolder => tr(AppText.createFolder, "Criar pasta");
  String get folderNameHint => tr(AppText.folderNameHint, "Nome da pasta");
  String get cancel => tr(AppText.cancel, "Cancelar");
  String get create => tr(AppText.create, "Criar");
  String get noFilesYet => tr(AppText.noFilesYet, "Nenhum arquivo ainda");
  String get uploadFirstFile =>
      tr(AppText.uploadFirstFile, "Envie um arquivo para Mensagens Salvas ou para uma pasta.");
  String get loadingFiles => tr(AppText.loadingFiles, "Carregando arquivos…");
  String get selected => tr(AppText.selected, "selecionado(s)");
  String get undo => tr(AppText.undo, "DESFAZER");
  String get willBeDeleted => tr(AppText.willBeDeleted, "será excluído");
  String get filesWillBeDeleted =>
      tr(AppText.filesWillBeDeleted, "arquivos serão excluídos");
  String get filterAll => tr(AppText.filterAll, "Todos");
  String get filterImages => tr(AppText.filterImages, "Imagens");
  String get filterVideos => tr(AppText.filterVideos, "Vídeos");
  String get filterAudio => tr(AppText.filterAudio, "Áudio");
  String get filterPdf => tr(AppText.filterPdf, "PDF");
  String get filterDocs => tr(AppText.filterDocs, "Documentos");
  String get filterArchives => tr(AppText.filterArchives, "Compactados");
  String get filterOther => tr(AppText.filterOther, "Outros");
  String get sortNewest => tr(AppText.sortNewest, "Mais recentes primeiro");
  String get sortOldest => tr(AppText.sortOldest, "Mais antigos primeiro");
  String get sortNameAZ => tr(AppText.sortNameAZ, "Nome A–Z");
  String get sortNameZA => tr(AppText.sortNameZA, "Nome Z–A");
  String get sortLargest => tr(AppText.sortLargest, "Maiores primeiro");
  String get sortSmallest => tr(AppText.sortSmallest, "Menores primeiro");
  String get fileCountSuffix => tr(AppText.fileCountSuffix, "arquivo(s)");
  String get fileDetails => tr(AppText.fileDetails, "Detalhes do arquivo");
  String get fileNotFound => tr(AppText.fileNotFound, "Arquivo não encontrado");
  String get infoLabelSize => tr(AppText.infoLabelSize, "Tamanho");
  String get infoLabelUploaded => tr(AppText.infoLabelUploaded, "Enviado em");
  String get infoLabelType => tr(AppText.infoLabelType, "Tipo");
  String get infoLabelMessageId =>
      tr(AppText.infoLabelMessageId, "ID da mensagem");
  String get startingDownload =>
      tr(AppText.startingDownload, "Iniciando download…");
  String get downloadingPercent => tr(AppText.downloadingPercent, "Baixando");
  String get open => tr(AppText.open, "Abrir");
  String get download => tr(AppText.download, "Baixar");
  String get share => tr(AppText.share, "Compartilhar");
  String get downloading => tr(AppText.downloading, "Baixando…");
  String get delete => tr(AppText.delete, "Excluir");
  String get downloadFailed =>
      tr(AppText.downloadFailed, "Falha no download: ");
  String get fileDownloadedTo =>
      tr(AppText.fileDownloadedTo, "Arquivo baixado em: ");
  String get noPreviewAvailable => tr(AppText.noPreviewAvailable,
      "Arquivo baixado. Este tipo de arquivo não pode ser visualizado no app.");
  String get folderIsEmpty => tr(AppText.folderIsEmpty, "A pasta está vazia");
  String get uploadFilesToFolder =>
      tr(AppText.uploadFilesToFolder, "Enviar arquivos para ");
  String get downloadedSnack => tr(AppText.downloadedSnack, "baixado");
  String get shareFailed => tr(AppText.shareFailed, "Falha ao compartilhar: ");
  String get searchHint => tr(AppText.searchHint, "Pesquisar arquivos…");
  String get searchYourFiles =>
      tr(AppText.searchYourFiles, "Pesquise seus arquivos");
  String get searchSubtitle => tr(AppText.searchSubtitle,
      "Digite para pesquisar em todos os seus arquivos do TeleDrive");
  String get noResultsFound =>
      tr(AppText.noResultsFound, "Nenhum resultado encontrado");
  String get noResultsSubtitle =>
      tr(AppText.noResultsSubtitle, "Tente outro termo de busca ou filtro");
  String get settingsTitleTheme => tr(AppText.settingsTitleTheme, "Tema");
  String get settingsSubtitleTheme =>
      tr(AppText.settingsSubtitleTheme, "Escolha seu tema");
  String get themeSystem => tr(AppText.themeSystem, "Sistema");
  String get themeDark => tr(AppText.themeDark, "Escuro");
  String get themeLight => tr(AppText.themeLight, "Claro");
  String get settingsTitlePrivacy =>
      tr(AppText.settingsTitlePrivacy, "Privacidade e segurança");
  String get settingsSubtitlePrivacy => tr(
      AppText.settingsSubtitlePrivacy, "Sessão, dispositivos e dados locais");
  String get settingsTitleDataStorage =>
      tr(AppText.settingsTitleDataStorage, "Dados e armazenamento");
  String get settingsSubtitleDataStorage =>
      tr(AppText.settingsSubtitleDataStorage, "Limpar cache do TDLib");
  String get cacheCleared =>
      tr(AppText.cacheCleared, "Cache limpo com sucesso");
  String get settingsTitleDownloadLocation =>
      tr(AppText.settingsTitleDownloadLocation, "Local dos downloads");
  String get settingsTitlePrivacyPolicy =>
      tr(AppText.settingsTitlePrivacyPolicy, "Política de Privacidade");
  String get settingsSubtitlePrivacyPolicy => tr(
      AppText.settingsSubtitlePrivacyPolicy,
      "Saiba como o TeleDrive trata seus dados");
  String get settingsTitleTermsOfUse =>
      tr(AppText.settingsTitleTermsOfUse, "Termos de Uso");
  String get settingsSubtitleTermsOfUse =>
      tr(AppText.settingsSubtitleTermsOfUse, "Condições para usar o TeleDrive");
  String get settingsTitleLicenses =>
      tr(AppText.settingsTitleLicenses, "Licenças de código aberto");
  String get settingsSubtitleLicenses =>
      tr(AppText.settingsSubtitleLicenses, "Licenças do Flutter e dos pacotes");
  String get settingsTitleLogOut => tr(AppText.settingsTitleLogOut, "Sair");
  String get settingsSubtitleLogOut =>
      tr(AppText.settingsSubtitleLogOut, "Remover a sessão deste dispositivo");
  String get telegramUser => tr(AppText.telegramUser, "Usuário do Telegram");
  String get errorLoadingProfile =>
      tr(AppText.errorLoadingProfile, "Erro ao carregar o perfil");
  String get logOutDialogTitle => tr(AppText.logOutDialogTitle, "Sair");
  String get logOutDialogContent => tr(AppText.logOutDialogContent,
      "Quer sair? Sua sessão será removida deste dispositivo.");
  String get logOutConfirm => tr(AppText.logOutConfirm, "Sair");
  String get clearSessionDialogTitle =>
      tr(AppText.clearSessionDialogTitle, "Limpar sessão local");
  String get clearSessionDialogContent => tr(AppText.clearSessionDialogContent,
      "Os dados da sessão local serão removidos. Você precisará entrar novamente.");
  String get clearSessionConfirm => tr(AppText.clearSessionConfirm, "Limpar");
  String get privacyPolicyTitle =>
      tr(AppText.privacyPolicyTitle, "Política de Privacidade");
  String get privacyCommitmentHeading => tr(
      AppText.privacyCommitmentHeading, "Nosso compromisso com a privacidade");
  String get privacyCommitmentBody => tr(AppText.privacyCommitmentBody,
      "O TeleDrive ajuda você a acessar e gerenciar arquivos da sua conta do Telegram sem usar servidores próprios.");
  String get privacySection1Title => tr(AppText.privacySection1Title,
      "Não vendemos nem compartilhamos dados pessoais");
  String get privacySection1Body => tr(AppText.privacySection1Body,
      "Não vendemos seus dados pessoais, não os compartilhamos com anunciantes e não os usamos para rastreamento. O TeleDrive não inclui anúncios nem rastreadores publicitários.");
  String get privacySection2Title =>
      tr(AppText.privacySection2Title, "Acesso à conta do Telegram");
  String get privacySection2Body => tr(AppText.privacySection2Body,
      "O TeleDrive se conecta ao Telegram para navegar pelos arquivos, visualizá-los, enviá-los, baixá-los e abri-los. O login e o acesso aos dados são feitos pelo Telegram/TDLib. Use sua conta de acordo com os Termos de Serviço do Telegram.");
  String get privacySection3Title =>
      tr(AppText.privacySection3Title, "Armazenamento local");
  String get privacySection3Body => tr(AppText.privacySection3Body,
      "A sessão, o cache e os downloads podem ficar no seu dispositivo. Para remover os dados locais do app, limpe o armazenamento do app ou desinstale-o. Arquivos exportados para outras pastas podem precisar ser apagados separadamente.");
  String get privacySection4Title =>
      tr(AppText.privacySection4Title, "Sem servidores do TeleDrive");
  String get privacySection4Body => tr(AppText.privacySection4Body,
      "O TeleDrive não mantém servidores para guardar seus arquivos, mensagens, número de telefone ou dados da conta. Seus arquivos ficam no dispositivo e nas áreas escolhidas da sua conta do Telegram, como Mensagens Salvas ou canais privados.");
  String get privacySection5Title =>
      tr(AppText.privacySection5Title, "Gratuito e de código aberto");
  String get privacySection5Body => tr(AppText.privacySection5Body,
      "O TeleDrive é gratuito e de código aberto, sem taxas ocultas, anúncios ou rastreadores publicitários.");
  String get privacySection6Title =>
      tr(AppText.privacySection6Title, "Projeto independente");
  String get privacySection6Body => tr(AppText.privacySection6Body,
      "O TeleDrive não tem vínculo com o Telegram e não é endossado nem patrocinado por ele.");
  String get privacyLastUpdated =>
      tr(AppText.privacyLastUpdated, "Última atualização: maio de 2026");
  String get termsOfUseTitle => tr(AppText.termsOfUseTitle, "Termos de Uso");
  String get termsIntroHeading =>
      tr(AppText.termsIntroHeading, "Uso responsável do TeleDrive");
  String get termsIntroBody => tr(AppText.termsIntroBody,
      "Use o TeleDrive com responsabilidade, respeitando as leis e os Termos de Serviço do Telegram. O TeleDrive é uma ferramenta independente para gerenciar arquivos da sua conta.");
  String get termsSection1Title =>
      tr(AppText.termsSection1Title, "Projeto independente");
  String get termsSection1Body => tr(AppText.termsSection1Body,
      "O TeleDrive não tem vínculo com o Telegram e não é endossado nem patrocinado por ele. Os nomes, serviços e a infraestrutura do Telegram seguem as regras e políticas do próprio Telegram.");
  String get termsSection2Title =>
      tr(AppText.termsSection2Title, "Sua conta do Telegram");
  String get termsSection2Body => tr(AppText.termsSection2Body,
      "Você é responsável pela sua conta do Telegram e pelas atividades realizadas nela. O TeleDrive é uma interface para acessar e gerenciar esses arquivos.");
  String get termsSection3Title =>
      tr(AppText.termsSection3Title, "Uso aceitável");
  String get termsSection3Body => tr(AppText.termsSection3Body,
      "Não use o TeleDrive para enviar, armazenar, compartilhar ou gerenciar conteúdo ilegal, prejudicial, abusivo, protegido por direitos autorais ou não autorizado. Não use para spam, abuso automatizado, atividade em massa ou outras violações dos Termos de Serviço do Telegram.");
  String get termsSection4Title =>
      tr(AppText.termsSection4Title, "Limites e disponibilidade do Telegram");
  String get termsSection4Body => tr(AppText.termsSection4Body,
      "O TeleDrive depende do Telegram/TDLib e dos serviços do Telegram. Os recursos podem mudar ou deixar de funcionar se o Telegram alterar a API, aplicar limites à conta, restringir atividades ou mudar suas políticas.");
  String get termsSection5Title =>
      tr(AppText.termsSection5Title, "Canais privados e pastas");
  String get termsSection5Body => tr(AppText.termsSection5Body,
      "Algumas pastas correspondem a canais privados do Telegram; outras usam espaços como Mensagens Salvas. Use as pastas com moderação e evite automação em excesso ou outras atividades abusivas.");
  String get termsSection6Title =>
      tr(AppText.termsSection6Title, "Sem garantia de serviço");
  String get termsSection6Body => tr(AppText.termsSection6Body,
      "O TeleDrive é fornecido como está, sem garantias de funcionamento contínuo e sem erros para arquivos, visualizações, downloads, uploads, sessões ou acesso ao Telegram.");
  String get termsSection7Title =>
      tr(AppText.termsSection7Title, "Responsabilidade pelo conteúdo");
  String get termsSection7Body => tr(AppText.termsSection7Body,
      "Você é responsável pelo conteúdo que acessa, envia, baixa, armazena ou gerencia. O TeleDrive não revisa nem controla seu conteúdo pessoal no Telegram.");
  String get termsSection8Title =>
      tr(AppText.termsSection8Title, "Projeto de código aberto");
  String get termsSection8Body => tr(AppText.termsSection8Body,
      "O TeleDrive é gratuito e de código aberto. Você pode consultar o código-fonte. Versões futuras podem mudar recursos, limitações ou plataformas compatíveis.");
  String get termsLastUpdated =>
      tr(AppText.termsLastUpdated, "Última atualização: maio de 2026");
  String get downloadFirst =>
      tr(AppText.downloadFirst, "Baixe o arquivo antes de compartilhar.");
  String get audioDownloaded => tr(AppText.audioDownloaded, "Áudio baixado.");
  String get imageDownloaded => tr(AppText.imageDownloaded, "Imagem baixada.");
  String get pdfDownloaded => tr(AppText.pdfDownloaded, "PDF baixado.");
  String get videoDownloaded => tr(AppText.videoDownloaded, "Vídeo baixado.");
  String get audioPlayer => tr(AppText.audioPlayer, "Reprodutor de áudio");
  String get audioFile => tr(AppText.audioFile, "Arquivo de áudio");
  String get downloadingLabel => tr(AppText.downloadingLabel, "Baixando…");
  String get imagePreview => tr(AppText.imagePreview, "Visualização de imagem");
  String get imageNotFound =>
      tr(AppText.imageNotFound, "Imagem não encontrada");
  String get downloadImageFirst =>
      tr(AppText.downloadImageFirst, "Baixe a imagem e toque em Abrir no app.");
  String get pdfViewer => tr(AppText.pdfViewer, "Visualizador de PDF");
  String get pdfNotFound =>
      tr(AppText.pdfNotFound, "Arquivo PDF não encontrado");
  String get downloadPdfFirst =>
      tr(AppText.downloadPdfFirst, "Baixe o PDF e toque em Abrir no app.");
  String get videoPreview => tr(AppText.videoPreview, "Visualização de vídeo");
  String get downloadToPlayVideo => tr(
      AppText.downloadToPlayVideo, "Baixe o arquivo para reproduzir o vídeo");
  String get downloadToPlay =>
      tr(AppText.downloadToPlay, "Baixar para reproduzir");
  String get somethingWentWrong =>
      tr(AppText.somethingWentWrong, "Algo deu errado");
  String get tryAgain => tr(AppText.tryAgain, "Tentar novamente");
  String get uploadingN => tr(AppText.uploadingN, "Enviando");
  String get registrationRequiredMessage => tr(
      AppText.registrationRequiredMessage,
      "Use uma conta ativa do Telegram para continuar. Se ainda não tiver uma, crie-a primeiro no Telegram.");
  String get phoneNumberInvalidMessage =>
      tr(AppText.phoneNumberInvalidMessage, "Formato de telefone inválido.");
  String get phoneCodeInvalidMessage => tr(AppText.phoneCodeInvalidMessage,
      "O código de verificação está incorreto.");
  String get phoneCodeExpiredMessage =>
      tr(AppText.phoneCodeExpiredMessage, "O código expirou. Tente novamente.");
  String get passwordHashInvalidMessage => tr(
      AppText.passwordHashInvalidMessage, "Senha incorreta. Tente novamente.");
  String get connectionTimedOut => tr(AppText.connectionTimedOut,
      "A conexão demorou demais. Verifique sua internet.");
  String get tooManySharedFilesTitle =>
      tr(AppText.tooManySharedFilesTitle, "Muitos arquivos compartilhados");
  String get tooManySharedFilesContent => tr(AppText.tooManySharedFilesContent,
      "Você só pode importar até 10 arquivos compartilhados por vez.");
  String get tooManyFilesSelectedTitle =>
      tr(AppText.tooManyFilesSelectedTitle, "Muitos arquivos selecionados");
  String get tooManyFilesSelectedContent => tr(
      AppText.tooManyFilesSelectedContent,
      "Você só pode selecionar e enviar até 10 arquivos por vez.");
  String get fileSizeExceededTitle =>
      tr(AppText.fileSizeExceededTitle, "Tamanho máximo excedido");
  String get fileExceedsTelegramLimit => tr(AppText.fileExceedsTelegramLimit,
      "O arquivo excede o limite de 2 GB do Telegram.");
  String get ok => tr(AppText.ok, "OK");

  String authError(String error) {
    if (error.contains('RESEND_UNAVAILABLE')) {
      return tr('Telegram isn’t offering another code right now.',
          'O Telegram não permite reenviar o código no momento.');
    }
    if (error.contains('RESEND_TOO_EARLY')) {
      return tr('Wait for the timer before requesting another code.',
          'Aguarde a contagem terminar antes de pedir outro código.');
    }
    if (error.contains('FLOOD_WAIT')) {
      return tr('Too many attempts. Wait and try again.',
          'Muitas tentativas. Aguarde e tente novamente.');
    }
    return switch (error) {
      AppText.registrationRequiredMessage => registrationRequiredMessage,
      AppText.phoneNumberInvalidMessage => phoneNumberInvalidMessage,
      AppText.phoneCodeInvalidMessage => phoneCodeInvalidMessage,
      AppText.phoneCodeExpiredMessage => phoneCodeExpiredMessage,
      AppText.passwordHashInvalidMessage => passwordHashInvalidMessage,
      AppText.connectionTimedOut => connectionTimedOut,
      _ => tr(error, 'Não foi possível entrar no Telegram. Tente novamente.'),
    };
  }

  String sharedFileSizeExceededSingle(String filename) => tr(
        AppText.sharedFileSizeExceededSingle(filename),
        'O arquivo compartilhado "$filename" excede o limite de 2 GB do Telegram e não será importado.',
      );

  String sharedFileSizeExceededMultiple(String filenames) => tr(
        AppText.sharedFileSizeExceededMultiple(filenames),
        'Estes arquivos compartilhados excedem o limite de 2 GB do Telegram e não serão importados: $filenames.',
      );

  String fileSizeExceededSingle(String filename) => tr(
        AppText.fileSizeExceededSingle(filename),
        'O arquivo "$filename" excede o limite de 2 GB do Telegram e não será enviado.',
      );

  String fileSizeExceededMultiple(String filenames) => tr(
        AppText.fileSizeExceededMultiple(filenames),
        'Estes arquivos excedem o limite de 2 GB do Telegram e não serão enviados: $filenames.',
      );

  String uploadingCount(int count) => tr(
        'Uploading $count file${count == 1 ? '' : 's'}…',
        'Enviando $count arquivo${count == 1 ? '' : 's'}…',
      );
}
