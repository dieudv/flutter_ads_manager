import 'ad_format.dart';

/// All ad display rules. Pure Dart, no SDK dependency.
class AdRules {
  const AdRules({
    this.minActiveDays = 1,
    this.minActiveDaysFullscreen,
    this.minSessionTime = Duration.zero,
    this.fullscreenCooldown = const Duration(seconds: 60),
    this.cooldownOverrides = const {},
    this.rewardedBypassRules = true,
    this.disableBlocksPassiveAds = true,
    this.appOpenMaxAge = const Duration(hours: 4),
    this.sessionResetAfterBackground = const Duration(minutes: 30),
    this.appOpenResumeMinBackground = const Duration(seconds: 30),
    this.maxLoadRetries = 5,
  });

  final Duration appOpenResumeMinBackground;

  /// Ads are shown only when the number of active days is >= this value.
  /// The first day the app is opened counts as day 1, so `3` means ads start on the 3rd active day.
  final int minActiveDays;

  /// Minimum active days required specifically for full-screen ads. If `null`, [minActiveDays] is used.
  final int? minActiveDaysFullscreen;

  /// Minimum time spent in a session before full-screen ads may be shown
  /// (does not apply to App Open, banner, or native).
  final Duration minSessionTime;

  /// Minimum gap between any two full-screen ads
  /// (measured from when the previous ad was CLOSED).
  final Duration fullscreenCooldown;

  /// Per-format cooldown that overrides [fullscreenCooldown].
  /// The reference timestamp is still shared; only the required gap differs.
  final Map<AdFormat, Duration> cooldownOverrides;

  /// Rewarded ads (user-initiated) skip: active days, session time, cooldown
  /// and the disabled state. Only blocked for premium users.
  final bool rewardedBypassRules;

  /// `true`: disableAdsFor also hides banner/native. `false`: only blocks full-screen ads.
  final bool disableBlocksPassiveAds;

  /// An App Open ad older than this is considered expired and must be reloaded.
  final Duration appOpenMaxAge;

  /// Staying in the background longer than this starts a new session (resets [minSessionTime]).
  final Duration sessionResetAfterBackground;

  /// Number of automatic retries after a load failure (exponential backoff 2s, 4s, 8s... up to 60s).
  final int maxLoadRetries;

  Duration cooldownFor(AdFormat f) => cooldownOverrides[f] ?? fullscreenCooldown;

  int minActiveDaysFor(AdFormat f) => f.isFullscreen ? (minActiveDaysFullscreen ?? minActiveDays) : minActiveDays;

  AdRules copyWith({
    int? minActiveDays,
    int? minActiveDaysFullscreen,
    Duration? minSessionTime,
    Duration? fullscreenCooldown,
    Map<AdFormat, Duration>? cooldownOverrides,
    bool? rewardedBypassRules,
    bool? disableBlocksPassiveAds,
    Duration? appOpenMaxAge,
    Duration? sessionResetAfterBackground,
    int? maxLoadRetries,
  }) =>
      AdRules(
        minActiveDays: minActiveDays ?? this.minActiveDays,
        minActiveDaysFullscreen: minActiveDaysFullscreen ?? this.minActiveDaysFullscreen,
        minSessionTime: minSessionTime ?? this.minSessionTime,
        fullscreenCooldown: fullscreenCooldown ?? this.fullscreenCooldown,
        cooldownOverrides: cooldownOverrides ?? this.cooldownOverrides,
        rewardedBypassRules: rewardedBypassRules ?? this.rewardedBypassRules,
        disableBlocksPassiveAds: disableBlocksPassiveAds ?? this.disableBlocksPassiveAds,
        appOpenMaxAge: appOpenMaxAge ?? this.appOpenMaxAge,
        sessionResetAfterBackground: sessionResetAfterBackground ?? this.sessionResetAfterBackground,
        maxLoadRetries: maxLoadRetries ?? this.maxLoadRetries,
      );
}
