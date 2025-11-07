import 'package:flutter/material.dart';
import 'fashion_item_model.dart';

class ClothingInputScreen extends StatefulWidget {
  const ClothingInputScreen({super.key});

  @override
  State<ClothingInputScreen> createState() => _ClothingInputScreenState();
}

class _ClothingInputScreenState extends State<ClothingInputScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _sizeController = TextEditingController();
  final _descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        title: const Text("Clothing Size Selector"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField(_nameController, "Clothing Name"),
              const SizedBox(height: 15),
              _buildTextField(_categoryController, "Category (e.g. Dress, Jacket, Jeans)"),
              const SizedBox(height: 15),
              _buildTextField(_sizeController, "Available Sizes (e.g. S, M, L, XL)"),
              const SizedBox(height: 15),
              _buildTextField(_descController, "Description", maxLines: 3),
              const SizedBox(height: 25),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final item = ClothingItem(
                      name: _nameController.text,
                      category: _categoryController.text,
                      sizes: _sizeController.text,
                      description: _descController.text,
                    );
                    Navigator.pushNamed(context, '/details', arguments: item);
                  }
                },
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.text,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return "Enter $label";
        return null;
      },
    );
  }
}
