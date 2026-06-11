import 'package:flutter/material.dart';

import '../viewmodel/quote_viewmodel.dart';
import 'app_theme.dart';
import 'widgets.dart';
import 'package:google_fonts/google_fonts.dart';

/// The primary screen of the app.
///
/// This is a pure [View] — it holds zero business logic. All state
/// is read from the [QuoteViewModel] via [ListenableBuilder], and
/// user actions are forwarded back to the ViewModel.
class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen>
    with SingleTickerProviderStateMixin {
  late final QuoteViewModel _viewModel;
  late final AnimationController _animController;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _fadeAnim = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOut,
    );

    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOut,
    ));

    _viewModel = QuoteViewModel()..fetchQuote();
    _viewModel.addListener(_onStateChanged);
  }

  void _onStateChanged() {
    if (_viewModel.state == QuoteState.success) {
      _animController
        ..reset()
        ..forward();
    }
  }

  @override
  void dispose() {
    _viewModel.removeListener(_onStateChanged);
    _viewModel.dispose();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: _buildBody(),
              ),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppTheme.spacingLG,
        AppTheme.spacingXL,
        AppTheme.spacingLG,
        AppTheme.spacingMD,
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: AppTheme.buttonGradient,
              borderRadius: BorderRadius.circular(AppTheme.radiusMD),
              boxShadow: AppTheme.buttonShadow,
            ),
            child: const Icon(
              Icons.format_quote_rounded,
              color: Colors.white,
              size: 26,
            ),
          ),
          const SizedBox(height: AppTheme.spacingMD),
          Text(
            'Daily Wisdom',
            style: GoogleFonts.playfairDisplay(
              color: AppTheme.textPrimary,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: AppTheme.spacingXS),
          Text(
            'Inspiration, one quote at a time',
            style: GoogleFonts.inter(
              color: AppTheme.textSecondary,
              fontSize: 13,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLG),
          child: Center(
            child: SingleChildScrollView(
              child: _buildCard(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.spacingXL),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(AppTheme.radiusXL),
        boxShadow: AppTheme.cardShadow,
        border: Border.all(
          color: AppTheme.dividerColor,
          width: 1,
        ),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _buildCardContent(),
      ),
    );
  }

  Widget _buildCardContent() {
    if (_viewModel.isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: AppTheme.spacingXXL),
        child: QuoteLoadingIndicator(),
      );
    }

    if (_viewModel.hasError) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppTheme.spacingLG),
        child: QuoteErrorWidget(
          message: _viewModel.errorMessage,
          onRetry: _viewModel.fetchQuote,
        ),
      );
    }

    if (_viewModel.hasQuote) {
      final quote = _viewModel.quote!;
      return FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: QuoteContentWidget(
            content: quote.content,
            author: quote.author,
            tags: quote.tags,
          ),
        ),
      );
    }

    // Initial / fallback state
    return const SizedBox.shrink();
  }

  Widget _buildFooter() {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppTheme.spacingLG,
            AppTheme.spacingLG,
            AppTheme.spacingLG,
            AppTheme.spacingXL,
          ),
          child: NewQuoteButton(
            isLoading: _viewModel.isLoading,
            onPressed: _viewModel.fetchQuote,
          ),
        );
      },
    );
  }
}
