// import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/material.dart';

// BannerAdWidget and RewardedAdService are commented out for web/CI or missing keys/setup. To re-enable, uncomment code below and ensure proper ad setup.

/*
class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({Key? key}) : super(key: key);
  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isLoaded = false;
  @override
  void initState() {
    super.initState();
    _bannerAd = BannerAd(
      adUnitId: BannerAd.testAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => setState(() => _isLoaded = true),
        onAdFailedToLoad: (_, __) => setState(() => _isLoaded = false),
      ),
    )..load();
  }
  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (_isLoaded && _bannerAd != null) {
      return Container(
        height: _bannerAd!.size.height.toDouble(),
        width: _bannerAd!.size.width.toDouble(),
        child: AdWidget(ad: _bannerAd!),
      );
    }
    return SizedBox.shrink();
  }
}

/// Rewarded Ad logic
typedef RewardCallback = void Function();
class RewardedAdService {
  RewardedAd? _rewardedAd;
  bool _isLoaded = false;
  void load(RewardCallback onRewardEarned) {
    RewardedAd.load(
      adUnitId: RewardedAd.testAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _isLoaded = true;
        },
        onAdFailedToLoad: (_) {
          _isLoaded = false;
        },
      ),
    );
    _rewardedAd?.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
      },
    );
    _rewardedAd?.show(onUserEarnedReward: (_, __) => onRewardEarned());
  }
  bool get isLoaded => _isLoaded;
}
*/

// Placeholder widget (no ads)
class BannerAdWidget extends StatelessWidget {
  const BannerAdWidget({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => SizedBox.shrink();
}

class RewardedAdService {
  void load(void Function() onRewardEarned) => onRewardEarned();
  bool get isLoaded => true;
}
