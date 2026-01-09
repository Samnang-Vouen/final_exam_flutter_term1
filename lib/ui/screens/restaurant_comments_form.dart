import 'package:flutter/material.dart';
import '../../models/restaurant_comment.dart';

class RestaurantCommentForm extends StatefulWidget {
  const RestaurantCommentForm({super.key, required this.onSubmit});

  final Function(RestaurantComment) onSubmit;

  @override
  State<RestaurantCommentForm> createState() => _RestaurantCommentFormState();
}

class _RestaurantCommentFormState extends State<RestaurantCommentForm> {
  final TextEditingController _feedbackController = TextEditingController();
  int? _selectedStars;
  String? _errorMessage;

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _submitComment() {
    if (_feedbackController.text.trim().isEmpty) {
      setState(() {
        _errorMessage = 'Enter your feedback';
      });
      return;
    }

    widget.onSubmit(
      RestaurantComment(
        stars: _selectedStars ?? 0,
        feedback: _feedbackController.text.trim(),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.grey[100],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'How was your dinner?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 24),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: DropdownButtonFormField<int>(
                value: _selectedStars,
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: InputBorder.none,
                ),
                hint: const Text('0'),
                items: List.generate(6, (index) {
                  return DropdownMenuItem(
                    value: index,
                    child: Text(
                      index.toString(),
                      style: const TextStyle(fontSize: 16),
                    ),
                  );
                }),
                onChanged: (value) {
                  setState(() {
                    _selectedStars = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 16),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _errorMessage ?? 'Any feedback?',
                  style: TextStyle(
                    fontSize: 14,
                    color: _errorMessage != null
                        ? Colors.red
                        : Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: _errorMessage != null
                          ? Colors.red
                          : Colors.grey[300]!,
                    ),
                  ),
                  child: TextField(
                    controller: _feedbackController,
                    maxLines: 4,
                    maxLength: 50,
                    decoration: InputDecoration(
                      hintText: _errorMessage != null
                          ? 'Enter your feedback'
                          : '',
                      hintStyle: TextStyle(
                        color: _errorMessage != null
                            ? Colors.red[300]
                            : Colors.grey[400],
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.all(12),
                      counterStyle: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                    onChanged: (value) {
                      if (_errorMessage != null && value.isNotEmpty) {
                        setState(() {
                          _errorMessage = null;
                        });
                      }
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Center(
              child: SizedBox(
                width: 120,
                child: ElevatedButton(
                  onPressed: _submitComment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.grey[600],
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Comment',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
