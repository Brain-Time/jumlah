// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle =>
      'Jumlah — Application d’apprentissage de l’arabe classique';

  @override
  String get cancel => 'Annuler';

  @override
  String get restart => 'Recommencer';

  @override
  String get next => 'Suivant';

  @override
  String get back => 'Retour';

  @override
  String get done => 'Terminé';

  @override
  String get retry => 'Réessayer';

  @override
  String loadError(String message) {
    return 'Erreur de chargement : $message';
  }

  @override
  String get tabLearn => 'Apprendre';

  @override
  String get tabQuiz => 'Quiz';

  @override
  String get tabStats => 'Statistiques';

  @override
  String get tabInfo => 'Infos';

  @override
  String get dictionaryTooltip => 'Dictionnaire';

  @override
  String get examTitle => 'Examen';

  @override
  String get examSubtitle => 'Teste tes connaissances, niveau après niveau.';

  @override
  String get levelsHeading => 'Niveaux';

  @override
  String levelPlannedSnack(String group) {
    return 'Le niveau $group est en préparation — bientôt disponible.';
  }

  @override
  String levelLockedSnack(String group) {
    return 'Termine d’abord le niveau précédent pour débloquer $group.';
  }

  @override
  String levelTitle(String group, String label) {
    return 'Niveau $group · $label';
  }

  @override
  String get levelLabelA1 => 'Débutant';

  @override
  String get levelLabelA2 => 'Très courant';

  @override
  String get levelLabelB1 => 'Courant';

  @override
  String get levelLabelB2 => 'Intermédiaire';

  @override
  String get levelLabelC1 => 'Rare / classique';

  @override
  String wordsRange(int start, int end) {
    return 'Mots $start–$end';
  }

  @override
  String percentValue(int percent) {
    return '$percent %';
  }

  @override
  String get previousLevelLocked => 'Terminer le niveau précédent';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String get levelComplete => 'Niveau terminé ✅';

  @override
  String get startFirstLesson => 'Commencer la première leçon';

  @override
  String lessonsOfLevel(int done, int total) {
    return 'Leçon $done sur $total dans le niveau';
  }

  @override
  String get heroWelcome => 'Bienvenue sur Jumlah';

  @override
  String get heroSubtitle =>
      'Apprends l’arabe classique — hors ligne et gratuit.';

  @override
  String get statWords => 'Mots';

  @override
  String get statLessons => 'Leçons';

  @override
  String get statProgress => 'Progression';

  @override
  String get continueLearning => 'Continuer à apprendre';

  @override
  String get startLearning => 'Commencer à apprendre';

  @override
  String continueSubtitleResume(int lesson, int word, String group) {
    return 'Leçon $lesson · Mot $word sur 10 · $group';
  }

  @override
  String continueSubtitleStart(String group) {
    return 'Leçon 1 · Mots 1–10 · $group';
  }

  @override
  String reviewDueOne(int count) {
    return '$count mot à revoir — c’est le moment de réviser.';
  }

  @override
  String reviewDueMany(int count) {
    return '$count mots à revoir — c’est le moment de réviser.';
  }

  @override
  String get reviewEmptyHint => 'Réussis des leçons pour réviser des mots ici.';

  @override
  String get reviewCardTitle => 'Réviser';

  @override
  String get batchListNoWords => 'Aucun mot trouvé dans ce groupe.';

  @override
  String get finalExam => 'Examen final';

  @override
  String lessonRange(int lesson, int start, int end) {
    return 'Leçon $lesson · Mots $start–$end';
  }

  @override
  String get lessonLockedHint =>
      'Réussis d’abord la leçon précédente sans erreur pour débloquer celle-ci.';

  @override
  String get lessonNotLearnedHint =>
      'Apprends d’abord cette leçon avant de faire le quiz.';

  @override
  String get levelLockedHint =>
      'Termine d’abord le niveau précédent pour débloquer celui-ci.';

  @override
  String learnTitle(String group) {
    return 'Apprendre · $group';
  }

  @override
  String get transliterationTooltip => 'Explication de la translittération';

  @override
  String get restartTitle => 'Recommencer depuis le début ?';

  @override
  String get restartLearnBody =>
      'La progression enregistrée de cette leçon sera perdue.';

  @override
  String get restartQuizBody =>
      'La progression actuelle de ce quiz sera perdue.';

  @override
  String get restartTooltip => 'Recommencer depuis le début';

  @override
  String get learnNoWords =>
      'Aucun mot trouvé dans ce groupe.\n(words.json doit d’abord être importé — tâche D1)';

  @override
  String lessonTitle(int lesson) {
    return 'Leçon $lesson';
  }

  @override
  String get noContextSentence =>
      'Aucune phrase d’exemple n’est encore disponible pour ce mot.';

  @override
  String sentenceCounter(int index, int total) {
    return 'Phrase $index/$total';
  }

  @override
  String get rootSection => 'Racine';

  @override
  String get masdarSection => 'Masdar (nom verbal)';

  @override
  String get toQuiz => 'Vers le quiz';

  @override
  String get stageArabicToGerman => 'Étape 1/6 · Arabe → Français';

  @override
  String get stageGermanToArabic => 'Étape 2/6 · Français → Arabe';

  @override
  String get stageMixed => 'Étape 3/6 · En alternance';

  @override
  String get stageSentences => 'Étape 4/6 · Phrases';

  @override
  String get stageAudio => 'Étape 5/6 · Audio';

  @override
  String get stageStory => 'Étape 6/6 · Histoire';

  @override
  String get readStory => 'Lis l’histoire :';

  @override
  String get continueToMatching => 'Continuer vers l’association';

  @override
  String get audioPrompt => 'Écoute et choisis le sens en français :';

  @override
  String get listenSentence => 'Écouter la phrase';

  @override
  String get sentencePrompt => 'Quel sens correspond à cette phrase ?';

  @override
  String get sharePassed => 'Réussi ✅';

  @override
  String get shareFailed => 'Échoué';

  @override
  String get shareCompleted => 'Terminé';

  @override
  String shareResultLine(String status) {
    return 'Résultat : $status';
  }

  @override
  String shareCorrectLine(int score, int total) {
    return 'Bonnes réponses : $score sur $total';
  }

  @override
  String shareErrorsLine(int wrong, int allowed) {
    return 'Erreurs : $wrong sur $allowed autorisées';
  }

  @override
  String get copiedToClipboard => 'Résultat copié dans le presse-papiers.';

  @override
  String get passedTitle => 'Réussi !';

  @override
  String get failedTitle => 'Échoué';

  @override
  String get resultTitle => 'Résultat';

  @override
  String errorsSummary(int wrong, int allowed) {
    return '$wrong erreurs sur $allowed autorisées';
  }

  @override
  String scoreCorrectAnswers(int score) {
    return '$score bonnes réponses';
  }

  @override
  String get lessonPassedUnlock =>
      'Leçon réussie — la leçon suivante est débloquée !';

  @override
  String get lessonFailedRetry =>
      'Leçon non réussie — recommence pour débloquer la leçon suivante.';

  @override
  String get practiceAgain => 'À retravailler :';

  @override
  String get shareResult => 'Partager le résultat';

  @override
  String get continueButton => 'Continuer';

  @override
  String groupCompletedTitle(String group) {
    return '$group terminé';
  }

  @override
  String get allLessonsDone => 'Toutes les leçons sont terminées !';

  @override
  String get finalExamFailed =>
      'L’examen final n’était pas encore sans faute — réessaie.';

  @override
  String get finalExamIntro =>
      'Pour finir, un examen final porte sur tous les mots de ce groupe.';

  @override
  String get startFinalExam => 'Commencer l’examen final';

  @override
  String get finalExamPassedTitle => 'Examen final réussi !';

  @override
  String get levelUnlockedText =>
      'Le niveau est terminé — le niveau suivant est débloqué. D’autres niveaux suivront dès que leur contenu sera disponible.';

  @override
  String get backToLessons => 'Retour à la liste des leçons';

  @override
  String get reviewAppBarTitle => 'Révision';

  @override
  String get revealAnswer => 'Afficher la réponse';

  @override
  String get quality0 => 'Oublié';

  @override
  String get quality1 => 'Presque';

  @override
  String get quality2 => 'Difficile';

  @override
  String get quality3 => 'De justesse';

  @override
  String get quality4 => 'Bien';

  @override
  String get quality5 => 'Parfait';

  @override
  String get howWellQuestion => 'À quel point le savais-tu ?';

  @override
  String get reviewAllDone => 'Tout est fait';

  @override
  String get reviewNoDue =>
      'Aucun mot n’est à revoir pour le moment. Réussis des leçons dans le quiz pour ajouter leurs mots à la révision — et reviens demain.';

  @override
  String get sessionComplete => 'Session terminée';

  @override
  String rememberedSummary(int correct, int total) {
    return '$correct mots sur $total retenus.';
  }

  @override
  String get forgottenHint =>
      'Pas de souci — les mots oubliés reviendront automatiquement demain.';

  @override
  String get noActivityTitle => 'Pas encore d’activité d’apprentissage';

  @override
  String get noActivityBody =>
      'Dès que tu feuillettes une leçon ou réponds à une question du quiz, Jumlah calcule ta série et cette carte d’activité — automatiquement et entièrement hors ligne.';

  @override
  String get currentStreak => 'Jours de série';

  @override
  String get bestStreak => 'Meilleure série';

  @override
  String get activeDays => 'Jours actifs';

  @override
  String get today => 'Aujourd’hui';

  @override
  String get wordsViewed => 'Mots consultés';

  @override
  String get quizAnswers => 'Réponses au quiz';

  @override
  String get lessonsCompleted => 'Leçons réussies';

  @override
  String get heatmapTitle => 'Ton activité d’apprentissage';

  @override
  String heatmapSubtitle(int weeks) {
    return '$weeks dernières semaines — une case par jour';
  }

  @override
  String get weekdayMo => 'Lu';

  @override
  String get weekdayDi => 'Ma';

  @override
  String get weekdayMi => 'Me';

  @override
  String get weekdayDo => 'Je';

  @override
  String get weekdayFr => 'Ve';

  @override
  String get weekdaySa => 'Sa';

  @override
  String get weekdaySo => 'Di';

  @override
  String heatmapTooltip(String date, int count) {
    return '$date · $count activités';
  }

  @override
  String get legendLittle => 'peu';

  @override
  String get legendMuch => 'beaucoup';

  @override
  String get dictionaryTitle => 'Dictionnaire';

  @override
  String get dictionaryHint =>
      'Chercher un mot (arabe, français, translittération)…';

  @override
  String get dictionaryEmptyHint =>
      'Cherche un mot arabe, son sens en français ou sa translittération scientifique.';

  @override
  String get noResults => 'Aucun résultat.';

  @override
  String rootTitle(String root) {
    return 'Racine $root';
  }

  @override
  String get contextSentences => 'Phrases d’exemple';

  @override
  String get supportLegalHeading => 'Soutien et mentions légales';

  @override
  String get supportLegalBody =>
      'Soutiens le développement ou consulte les mentions légales obligatoires.';

  @override
  String get supportTitle => 'Soutenir le développeur ☕';

  @override
  String get supportSubtitle =>
      'Soutien volontaire — l’application reste gratuite et sans publicité.';

  @override
  String get privacyTitle => 'Confidentialité';

  @override
  String get privacySubtitle => 'Comment Jumlah traite tes données.';

  @override
  String get imprintTitle => 'Mentions légales';

  @override
  String get imprintSubtitle => 'Identification de l’éditeur et contact.';

  @override
  String get languageHeading => 'Langue';

  @override
  String get languageBody =>
      'Choisis la langue de l’interface et du contenu — l’apprentissage se fait arabe ↔ français.';

  @override
  String get themeHeading => 'Thème';

  @override
  String get themeBody => 'Choisis un thème clair ou sombre.';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeLight => 'Clair';

  @override
  String get languageDe => 'Deutsch';

  @override
  String get languageEn => 'English';

  @override
  String get languageAr => 'العربية';

  @override
  String get languageFr => 'Français';

  @override
  String get welcomeTitle => 'Bienvenue sur Jumlah';

  @override
  String get welcomeSubtitle =>
      'Apprends l’arabe classique (fusha / coranique) — pas à pas, hors ligne et gratuit, à ton rythme.';

  @override
  String get motivationTitle => 'Reste motivé 🔥';

  @override
  String get motivationBody =>
      'La régularité l’emporte sur le talent : dix minutes par jour te font avancer semaine après semaine — des premiers verbes jusqu’aux expressions coraniques rares.';

  @override
  String get whatToExpect => 'Ce qui t’attend :';

  @override
  String get featureClassicalTitle => 'Arabe classique';

  @override
  String get featureClassicalBody =>
      'Les 500 mots les plus fréquents de l’arabe classique — chacun avec 3 vraies phrases d’exemple, sa famille de racine, son masdar et sa translittération DIN 31635.';

  @override
  String get featureAudioTitle => 'Prononciation audio';

  @override
  String get featureAudioBody =>
      'Chaque phrase d’exemple est lue à voix haute — audios intégrés à l’application, sans aucune connexion.';

  @override
  String get featureLessonsTitle => 'Leçon après leçon, avec examen';

  @override
  String get featureLessonsBody =>
      '100 leçons de 10 mots. Chaque leçon est suivie d’un examen en 6 étapes (mot, phrases, audio, histoire) avec 3 erreurs au maximum — qui réussit débloque la suite.';

  @override
  String get featureDictTitle => 'Dictionnaire hors ligne';

  @override
  String get featureDictBody =>
      'Cherche des mots et des phrases arabes — sans tenir compte des voyelles brèves ni de la translittération, pour trouver même sans signes diacritiques.';

  @override
  String get featureStatsTitle => 'Statistiques d’apprentissage';

  @override
  String get featureStatsBody =>
      'Garde un œil sur ta série 🔥, tes jours actifs et une carte d’activité sur 16 semaines.';

  @override
  String get featureReviewTitle => 'Révisions';

  @override
  String get featureReviewBody =>
      'Les mots à revoir te sont proposés à intervalles espacés selon SM-2 — pour un vocabulaire durable.';

  @override
  String get featureOfflineTitle => 'Hors ligne et gratuit';

  @override
  String get featureOfflineBody =>
      'Tout fonctionne sans internet, ta progression reste sur ton appareil — et l’application est entièrement gratuite.';

  @override
  String get devNoteTitle => 'Jumlah continue d’évoluer';

  @override
  String get devNoteBody =>
      'De nouvelles leçons, niveaux et fonctions arrivent régulièrement — reste à bord et progresse avec l’application.';

  @override
  String get supportHeading => 'Soutenir le développement';

  @override
  String get supportBody =>
      'Jumlah est gratuite. Si l’application te plaît, tu peux soutenir son développement de façon volontaire :';

  @override
  String get letsGo => 'C’est parti';

  @override
  String get transliterationTitle => 'Translittération (DIN 31635)';

  @override
  String get transliterationIntro =>
      'La translittération de l’arabe dans cette application suit la norme DIN 31635, le standard scientifique de l’arabisme. Elle montre exactement comment un mot s’écrit et se prononce — y compris les sons qui n’existent pas en français. À partir du niveau B1, la translittération n’est volontairement plus affichée, car tu dois alors lire directement l’écriture arabe.';

  @override
  String get lettersHeading => 'Lettres';

  @override
  String get diacriticsHeading => 'Voyelles brèves et signes';

  @override
  String get tlHamza =>
      'Occlusive glottale (hamza) — le coup de glotte avant une voyelle, comme dans « uh-oh » en anglais';

  @override
  String get tlAlef => '« ā » long, comme dans « pâte »';

  @override
  String get tlBa => 'comme le « b » français';

  @override
  String get tlTa => 'comme le « t » français';

  @override
  String get tlTha => '« th » sourd, comme dans l’anglais « think »';

  @override
  String get tlJim => 'comme « dj » dans « djihad »';

  @override
  String get tlHa => '« h » pharyngal appuyé, plus âpre qu’un simple « h »';

  @override
  String get tlKha =>
      'comme « ch » dans l’allemand « Bach » ou la « jota » espagnole';

  @override
  String get tlDal => 'comme le « d » français';

  @override
  String get tlDhal => '« th » sonore, comme dans l’anglais « this »';

  @override
  String get tlRa => '« r » roulé';

  @override
  String get tlZay => 'comme « z » dans « zèbre »';

  @override
  String get tlSin => '« s » sourd, comme dans « soleil »';

  @override
  String get tlShin => 'comme « ch » dans « chat »';

  @override
  String get tlSad => '« s » emphatique (vélarisé)';

  @override
  String get tlDad => '« d » emphatique';

  @override
  String get tlTaEmph => '« t » emphatique';

  @override
  String get tlZa => '« th » emphatique (comme ذ, mais vélarisé)';

  @override
  String get tlAyn =>
      'consonne pharyngale sonore sans équivalent en français (ʿayn)';

  @override
  String get tlGhayn => 'proche du « r » français (fricative gutturale)';

  @override
  String get tlFa => 'comme le « f » français';

  @override
  String get tlQaf =>
      'comme « k », mais articulé tout au fond de la gorge (uvulaire)';

  @override
  String get tlKaf => 'comme le « k » français';

  @override
  String get tlLam => 'comme le « l » français';

  @override
  String get tlMim => 'comme le « m » français';

  @override
  String get tlNun => 'comme le « n » français';

  @override
  String get tlHeh => '« h » aspiré, comme dans l’anglais « hat »';

  @override
  String get tlWaw =>
      'semi-voyelle « w » (comme dans « oui ») ou « ū » long (« ou » long)';

  @override
  String get tlYa => 'semi-voyelle « y » (comme dans « yeux ») ou « ī » long';

  @override
  String get tlTaMarbuta =>
      'Tāʾ marbūṭa : « a » en fin de mot, souvent « -at » devant un mot suivant';

  @override
  String get tlAlifMaqsura => 'Alif maqṣūra : « ā » long en fin de mot';

  @override
  String get tdFatha => 'Fatha — « a » bref';

  @override
  String get tdKasra => 'Kasra — « i » bref';

  @override
  String get tdDamma => 'Damma — « ou » bref (« u »)';

  @override
  String get tdSukun => 'Sukun — la consonne ne porte pas de voyelle';

  @override
  String get tdShadda => 'Shadda — la consonne est doublée';

  @override
  String get tdSukunSymbol => '(sans voyelle)';

  @override
  String get tdShaddaSymbol => '(doublement)';
}
