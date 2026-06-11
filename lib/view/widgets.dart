import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_theme.dart';

/// Large decorative quotation mark used as a visual accent.
class QuotationMark extends StatelessWidget {
  const QuotationMark({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      '\u201C',
      style: GoogleFonts.playfairDisplay(
        fontSize: 80,
        color: AppTheme.accent.withOpacity(0.35),
        height: 1,
      ),
    );
  }
}

/// Animated loading indicator with a pulsing label.
class QuoteLoadingIndicator extends StatelessWidget {
  const QuoteLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          width: 40,
          height: 40,
          child: CircularProgressIndicator(
            color: AppTheme.accent,
            strokeWidth: 3,
          ),
        ),
        const SizedBox(height: AppTheme.spacingMD),
        Text(
          'Fetching wisdom…',
          style: GoogleFonts.inter(
            color: AppTheme.textSecondary,
            fontSize: 14,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}

/// Displays a user-friendly error state with an optional retry callback.
class QuoteErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const QuoteErrorWidget({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.wifi_off_rounded,
          color: AppTheme.accent,
          size: 48,
        ),
        const SizedBox(height: AppTheme.spacingMD),
        Text(
          'Oops!',
          style: GoogleFonts.playfairDisplay(
            color: AppTheme.textPrimary,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppTheme.spacingSM),
        Text(
          message,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: AppTheme.textSecondary,
            fontSize: 14,
            height: 1.6,
          ),
        ),
        const SizedBox(height: AppTheme.spacingLG),
        _RetryButton(onRetry: onRetry),
      ],
    );
  }
}

class _RetryButton extends StatelessWidget {
  final VoidCallback onRetry;
  const _RetryButton({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onRetry,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.spacingLG,
          vertical: AppTheme.spacingMD,
        ),
        decoration: BoxDecoration(
          gradient: AppTheme.buttonGradient,
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
          boxShadow: AppTheme.buttonShadow,
        ),
        child: Text(
          'Try Again',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 15,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}

/// The primary "New Quote" call-to-action button.
class NewQuoteButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;

  const NewQuoteButton({
    super.key,
    required this.onPressed,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: AnimatedOpacity(
        opacity: isLoading ? 0.6 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.spacingXXL,
            vertical: AppTheme.spacingMD,
          ),
          decoration: BoxDecoration(
            gradient: AppTheme.buttonGradient,
            borderRadius: BorderRadius.circular(AppTheme.radiusFull),
            boxShadow: AppTheme.buttonShadow,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.auto_awesome_rounded,
                color: Colors.white,
                size: 18,
              ),
              const SizedBox(width: AppTheme.spacingSM),
              Text(
                'New Quote',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Displays the quote content and attribution.
class QuoteContentWidget extends StatelessWidget {
  final String content;
  final String author;
  final List<String> tags;

  const QuoteContentWidget({
    super.key,
    required this.content,
    required this.author,
    required this.tags,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const QuotationMark(),
        const SizedBox(height: AppTheme.spacingSM),
        Text(
          content,
          style: GoogleFonts.playfairDisplay(
            color: AppTheme.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w500,
            height: 1.65,
          ),
        ),
        const SizedBox(height: AppTheme.spacingLG),
        Divider(
          color: AppTheme.dividerColor,
          thickness: 1,
        ),
        const SizedBox(height: AppTheme.spacingMD),
        Row(
          children: [
            Container(
              width: 3,
              height: 20,
              decoration: BoxDecoration(
                gradient: AppTheme.buttonGradient,
                borderRadius: BorderRadius.circular(AppTheme.radiusFull),
              ),
            ),
            const SizedBox(width: AppTheme.spacingMD),
            Expanded(
              child: Text(
                '— $author',
                style: GoogleFonts.inter(
                  color: AppTheme.accentLight,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ],
        ),
        if (tags.isNotEmpty) ...[
          const SizedBox(height: AppTheme.spacingMD),
          Wrap(
            spacing: AppTheme.spacingSM,
            runSpacing: AppTheme.spacingSM,
            children: tags
                .take(3)
                .map((tag) => _TagChip(label: tag))
                .toList(),
          ),
        ],
      ],
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  const _TagChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacingMD,
        vertical: AppTheme.spacingXS + 2,
      ),
      decoration: BoxDecoration(
        color: AppTheme.accent.withOpacity(0.12),
        borderRadius: BorderRadius.circular(AppTheme.radiusFull),
        border: Border.all(
          color: AppTheme.accent.withOpacity(0.25),
        ),
      ),
      child: Text(
        '#$label',
        style: GoogleFonts.inter(
          color: AppTheme.accentLight,
          fontSize: 11,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
