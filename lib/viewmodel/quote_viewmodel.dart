import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../model/quote.dart';

/// Represents the distinct UI states for quote fetching.
enum QuoteState { initial, loading, success, error }

/// ViewModel for the Quote screen.
///
/// Handles all business logic: API calls, state transitions, and error
/// messaging. The View observes this class via [ChangeNotifier] and rebuilds
/// only when [notifyListeners] is called.
class QuoteViewModel extends ChangeNotifier {
  static const _endpoint = 'https://zenquotes.io/api/random';
  static const _timeout = Duration(seconds: 10);

  // ── Public state ──────────────────────────────────────────────────────────

  QuoteState _state = QuoteState.initial;
  Quote? _quote;
  String _errorMessage = '';

  QuoteState get state => _state;
  Quote? get quote => _quote;
  String get errorMessage => _errorMessage;

  bool get isLoading => _state == QuoteState.loading;
  bool get hasError => _state == QuoteState.error;
  bool get hasQuote => _state == QuoteState.success && _quote != null;

  // ── Public API ────────────────────────────────────────────────────────────

  /// Fetches a new random quote. Safe to call multiple times; guards against
  /// duplicate in-flight requests.
  Future<void> fetchQuote() async {
  if (_state == QuoteState.loading) return;

  _setState(QuoteState.loading);

  try {
    final uri = Uri.parse('https://zenquotes.io/api/random');

    final response = await http.get(uri).timeout(
      const Duration(seconds: 20),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      if (data.isNotEmpty) {
        final quoteData = data[0];

        _quote = Quote(
          id: '',
          content: quoteData['q'] ?? 'No quote found',
          author: quoteData['a'] ?? 'Unknown',
          tags: [],
        );

        _setState(QuoteState.success);
      } else {
        _setError('Empty response from server.');
      }
    } else {
      _setError(_serverErrorMessage(response.statusCode));
    }
  } on SocketException {
    _setError(
      'No internet connection. Please check your network and try again.',
    );
  } on TimeoutException {
    _setError('Request timed out. Please try again.');
  } on FormatException {
    _setError('Invalid response format from server.');
  } catch (e) {
    debugPrint('fetchQuote error: $e');
    _setError('Something went wrong. Please try again.');
  }
}

  // ── Private helpers ───────────────────────────────────────────────────────

  void _setState(QuoteState newState) {
    _state = newState;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    _setState(QuoteState.error);
  }

  String _serverErrorMessage(int statusCode) {
    return switch (statusCode) {
      429 => 'Too many requests. Please wait a moment and try again.',
      >= 500 => 'The quote service is temporarily unavailable. Try again later.',
      _ => 'Unexpected error (HTTP $statusCode). Please try again.',
    };
  }
}
