import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/transaction_model.dart';

class ApiService {
  static const String baseUrl = 'http://192.168.18.7:5000/api'; // CHANGE THIS

  // Get all transactions
  Future<List<TransactionModel>> getTransactions() async {
    final response = await http.get(Uri.parse('$baseUrl/transactions'));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => TransactionModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load transactions');
    }
  }

  // Create transaction
  Future<TransactionModel> createTransaction(
    TransactionModel transaction,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/transactions'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(transaction.toJson()),
    );

    final body = jsonDecode(response.body);

    if (response.statusCode == 201) {
      return TransactionModel.fromJson(body);
    } else {
      // Show backend error message if available
      final errorMsg = body['error'] ?? 'Failed to create transaction';
      throw Exception(errorMsg);
    }
  }

  // Update transaction
  Future<TransactionModel> updateTransaction(
    String id,
    Map<String, dynamic> updates,
  ) async {
    final response = await http.patch(
      Uri.parse('$baseUrl/transactions/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(updates),
    );

    if (response.statusCode == 200) {
      return TransactionModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to update transaction');
    }
  }

  // Delete transaction
  Future<void> deleteTransaction(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/transactions/$id'));

    if (response.statusCode != 204) {
      throw Exception('Failed to delete transaction');
    }
  }

  // Get summary
  Future<Map<String, dynamic>> getSummary() async {
    final response = await http.get(Uri.parse('$baseUrl/summary'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to fetch summary');
    }
  }
}
