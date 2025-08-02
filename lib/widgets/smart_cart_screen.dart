// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';

class SmartCartScreen extends StatefulWidget {
  const SmartCartScreen({super.key});

  @override
  _SmartCartScreenState createState() => _SmartCartScreenState();
}

class _SmartCartScreenState extends State<SmartCartScreen> {
  final List<String> _items = [];
  final TextEditingController _controller = TextEditingController();

  void _addItem() {
    final String text = _controller.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _items.add(text);
        _controller.clear();
      });
    }
  }

  void _deleteItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Smart Cart')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      labelText: 'Add item',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.add),
                  onPressed: _addItem,
                )
              ]
            ),
          ),
          Expanded(
            child: _items.isEmpty
                ? Center(child: Text('No items in the cart'))
            : ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(_items[index]),
                onTap: () async {
                  final TextEditingController editController =
                  TextEditingController(text: _items[index]);
                  final edited = await showDialog<String>(
                    context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Edit Item'),
                          content: TextField(
                          controller: editController,
                          autofocus: true,
                          decoration: InputDecoration(labelText: 'Item name'),
                        ),
                           actions: [
                            TextButton(
                              child: Text('Cancel'),
                              onPressed: () => Navigator.of(context).pop(null),
                            ),
                            TextButton(
                              child: Text('Save'),
                              onPressed: () =>
                              Navigator.of(context).pop(editController.text.trim()),
                            ),
                          ],
                        ),
                      );
                      if (edited != null && edited.isNotEmpty) {
                        setState(() {
                        _items[index] = edited;
                    });
                  }
                },
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                       context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Delete Item'),
                            content: Text('Are you sure you want to delete "${_items[index]}"?'),
                              actions: [
                                TextButton(
                                 child: Text('Cancel'),
                                  onPressed: () => Navigator.of(context).pop(false),
                                ),
                                TextButton(
                                  child: Text('Delete'),
                                    onPressed: () => Navigator.of(context).pop(true),
                                ),
                              ],
                            ),
                        );
                        if (confirm == true) {
                           _deleteItem(index);
                        }
                    },
                ),
              ),
            ),
          ),
        ]    
      )
    );
  }
}