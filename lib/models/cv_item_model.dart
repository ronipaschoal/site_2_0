import 'package:ronip/models/localized_map.dart';

/// A résumé job entry. `role` and `description` carry one value per
/// language code (e.g. `{'pt': ..., 'en': ...}`), matching the shape a real
/// content source (CMS/database) would return per locale — this data is
/// per-record content, not fixed UI copy, so it stays out of the app's
/// ARB-based `AppLocalizations`.
///
/// Deliberately Flutter-free (plain `String` language codes, not `Locale`)
/// so this model — and anything built only from it, like the PDF export —
/// stays usable outside a running Flutter engine.
class CvExperienceItem with CvPeriod {
  final String company;
  @override
  final String period;
  final Map<String, String> role;

  /// Optional overview of the whole role, shown as prose above the
  /// [highlightsFor] bullets, which then read as its main points.
  final Map<String, String>? summary;
  final Map<String, String> description;

  const CvExperienceItem({
    required this.company,
    required this.period,
    required this.role,
    this.summary,
    required this.description,
  });

  String roleFor(String languageCode) => role.resolve(languageCode);

  String? summaryFor(String languageCode) => summary?.resolve(languageCode);

  String descriptionFor(String languageCode) =>
      description.resolve(languageCode);

  /// [descriptionFor] split into its sentences — one bullet point each.
  List<String> highlightsFor(String languageCode) =>
      sentencesOf(descriptionFor(languageCode));

  /// Splits prose into sentences on a period followed by whitespace.
  static List<String> sentencesOf(String text) => text
      .split(RegExp(r'(?<=\.)\s+'))
      .map((sentence) => sentence.trim())
      .where((sentence) => sentence.isNotEmpty)
      .toList();
}

/// A résumé's consecutive entries at the same company, shown as one
/// block: the company over the whole span, then each role held there.
class CvCompanyGroup with CvPeriod {
  final String company;

  /// Newest first, as in the list the group was built from.
  final List<CvExperienceItem> roles;

  const CvCompanyGroup(this.company, this.roles);

  /// Merges consecutive entries at the same company, keeping list order.
  /// Entries at the same company separated by another employer stay apart.
  static List<CvCompanyGroup> groupByCompany(List<CvExperienceItem> items) {
    final groups = <CvCompanyGroup>[];
    for (final item in items) {
      if (groups.isNotEmpty && groups.last.company == item.company) {
        groups.last.roles.add(item);
      } else {
        groups.add(CvCompanyGroup(item.company, [item]));
      }
    }
    return groups;
  }

  bool get hasMultipleRoles => roles.length > 1;

  /// From the oldest role's start to the newest role's end.
  @override
  String get period {
    final start = roles.last.period.split('-').first.trim();
    final end = roles.first.period.split('-').last.trim();
    return '$start - $end';
  }
}

/// Tenure helpers for anything with a `'Mmm/yyyy - Mmm/yyyy'` [period] — a
/// single role or a whole [CvCompanyGroup].
mixin CvPeriod {
  String get period;

  /// How an ongoing role's [period] ends, e.g. `'Out/2026 - atual'`.
  static const _ongoing = 'atual';

  /// [period] with the ongoing marker in the given language.
  String periodFor(String languageCode) => _localizeOngoing(
        period,
        languageCode,
      );

  static String _localizeOngoing(String value, String languageCode) =>
      languageCode == 'en' && value.endsWith(_ongoing)
          ? value.replaceFirst(RegExp('$_ongoing\$'), 'present')
          : value;

  static const _ptMonths = 'jan fev mar abr mai jun jul ago set out nov dez';
  static const _enMonths = 'jan feb mar apr may jun jul aug sep oct nov dec';

  /// Months covered by [period] (`'Mmm/yyyy - Mmm/yyyy'`), counting both
  /// the start and end months — so `'Jul/2025 - Jun/2026'` is 12 months,
  /// matching how LinkedIn reports tenure. Null when [period] isn't in that
  /// shape, so a free-form period simply renders without a duration.
  int? get durationInMonths {
    final bounds = period.split('-').map(_parseMonth).toList();
    if (bounds.length != 2 || bounds.contains(null)) return null;

    final months = bounds[1]! - bounds[0]! + 1;
    return months > 0 ? months : null;
  }

  static int? _parseMonth(String value) {
    final parts = value.trim().split('/');
    if (parts.length != 2) return null;

    final name = parts[0].toLowerCase();
    var index = _ptMonths.split(' ').indexOf(name);
    if (index < 0) index = _enMonths.split(' ').indexOf(name);
    final year = int.tryParse(parts[1]);
    if (index < 0 || year == null) return null;

    return year * 12 + index;
  }

  /// [durationInMonths] as readable text, e.g. `'2 anos e 3 meses'` /
  /// `'2 yrs 3 mos'`. Null when the duration can't be computed.
  String? durationFor(String languageCode) {
    final total = durationInMonths;
    if (total == null) return null;

    final years = total ~/ 12;
    final months = total % 12;
    final isPt = languageCode != 'en';

    final parts = [
      if (years > 0)
        isPt
            ? '$years ${years == 1 ? 'ano' : 'anos'}'
            : '$years ${years == 1 ? 'yr' : 'yrs'}',
      if (months > 0)
        isPt
            ? '$months ${months == 1 ? 'mês' : 'meses'}'
            : '$months ${months == 1 ? 'mo' : 'mos'}',
    ];

    return parts.join(isPt ? ' e ' : ' ');
  }

  /// [period] followed by its duration, e.g.
  /// `'Jul/2025 - Jun/2026 · 1 ano'`.
  String periodWithDurationFor(String languageCode) {
    final duration = durationFor(languageCode);
    final text = periodFor(languageCode);
    return duration == null ? text : '$text · $duration';
  }

  /// [period] with each month as a two-digit number, e.g.
  /// `'07/2025 - 06/2026'`, or `'10/2026 - atual'` while ongoing. A free-form
  /// period comes back unchanged.
  String get numericPeriod {
    final parts = period.split('-').map((part) => part.trim()).toList();
    if (parts.length != 2) return period;

    final numeric = [
      for (final part in parts)
        part == _ongoing ? part : _numericMonth(_parseMonth(part)),
    ];
    return numeric.contains(null) ? period : numeric.join(' - ');
  }

  static String? _numericMonth(int? month) {
    if (month == null) return null;
    final number = (month % 12 + 1).toString().padLeft(2, '0');
    return '$number/${month ~/ 12}';
  }

  /// [numericPeriod] followed by its duration in parentheses, e.g.
  /// `'07/2025 - 06/2026 (1 ano)'`.
  String numericPeriodWithDurationFor(String languageCode) {
    final duration = durationFor(languageCode);
    final text = _localizeOngoing(numericPeriod, languageCode);
    return duration == null ? text : '$text ($duration)';
  }
}

/// A personal/study project entry. `description` carries one value per
/// language code, same shape as [CvExperienceItem.description]; `tech` is a
/// plain stack list (proper nouns, not localized).
class CvProjectItem {
  final String title;
  final List<String> tech;
  final Map<String, String> description;

  /// Up to two lines (what it is, main technologies) for the classic PDF,
  /// which keeps each project short; [description] is the full take.
  final Map<String, String> shortDescription;

  /// Year the project was finished; null while it's still in progress.
  final String? completedYear;
  final String url;

  const CvProjectItem({
    required this.title,
    required this.tech,
    required this.description,
    required this.shortDescription,
    this.completedYear,
    required this.url,
  });

  String descriptionFor(String languageCode) =>
      description.resolve(languageCode);

  String shortDescriptionFor(String languageCode) =>
      shortDescription.resolve(languageCode);
}

/// A course/certificate entry. Titles and issuers are proper names handed
/// out in Portuguese regardless of site language, so — unlike experience
/// entries — they aren't localized.
class CvCertificationItem {
  final String title;
  final String issuer;
  final String date;

  const CvCertificationItem({
    required this.title,
    required this.issuer,
    required this.date,
  });
}

/// A school/degree entry.
class CvEducationItem {
  final String institution;
  final String course;
  final String period;

  const CvEducationItem({
    required this.institution,
    required this.course,
    required this.period,
  });
}

/// A spoken language entry. `language` and `level` carry one value per
/// language code, same shape as [CvExperienceItem.role]/`description`.
/// `usage` optionally spells out what the level covers in practice; only
/// the PDF exports print it — on screen the level chip stays short.
class CvLanguageItem {
  final Map<String, String> language;
  final Map<String, String> level;
  final Map<String, String>? usage;

  const CvLanguageItem({
    required this.language,
    required this.level,
    this.usage,
  });

  String languageFor(String languageCode) => language.resolve(languageCode);

  String levelFor(String languageCode) => level.resolve(languageCode);

  String? usageFor(String languageCode) => usage?.resolve(languageCode);
}

/// What a [CvContactItem] links to — lets each renderer (on-screen icon,
/// PDF export) pick its own presentation without the data itself knowing
/// about icons or fonts.
enum CvContactType { email, phone, linkedin, github, website }

/// A contact entry (email, social profile, personal site).
class CvContactItem {
  final CvContactType type;
  final String text;
  final String url;

  const CvContactItem({
    required this.type,
    required this.text,
    required this.url,
  });
}
