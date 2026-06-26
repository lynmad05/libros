import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../models/book.dart';
import '../providers/book_provider.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/rating_bar.dart';

class BookFormScreen extends StatefulWidget {
  final Book? book;
  const BookFormScreen({super.key, this.book});

  @override
  State<BookFormScreen> createState() => _BookFormScreenState();
}

class _BookFormScreenState extends State<BookFormScreen> {
  final _formKey  = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _authorCtrl;
  late final TextEditingController _genreCtrl;
  late final TextEditingController _coverCtrl;
  double _rating  = 3.0;
  bool   _saving  = false;

  bool get _isEditing => widget.book != null;

  @override
  void initState() {
    super.initState();
    final b = widget.book;
    _titleCtrl  = TextEditingController(text: b?.title    ?? '');
    _authorCtrl = TextEditingController(text: b?.author   ?? '');
    _genreCtrl  = TextEditingController(text: b?.genre    ?? '');
    _coverCtrl  = TextEditingController(text: b?.coverUrl ?? '');
    _rating     = b?.rating ?? 3.0;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();  _authorCtrl.dispose();
    _genreCtrl.dispose();  _coverCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final book = Book(
      id:       widget.book?.id,
      title:    _titleCtrl.text.trim(),
      author:   _authorCtrl.text.trim(),
      genre:    _genreCtrl.text.trim(),
      rating:   _rating,
      coverUrl: _coverCtrl.text.trim().isEmpty ? null : _coverCtrl.text.trim(),
    );

    final provider = context.read<BookProvider>();
    if (_isEditing) {
      await provider.updateBook(book);
    } else {
      await provider.addBook(book);
    }

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar libro' : 'Nuevo libro'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryDark],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(children: [
                  const Icon(Icons.auto_stories, color: Colors.white, size: 48),
                  const SizedBox(height: 8),
                  Text(_isEditing ? 'Editar información' : 'Agregar nuevo libro',
                      style: const TextStyle(color: Colors.white,
                          fontSize: 16, fontWeight: FontWeight.w600)),
                ]),
              ),

              const SizedBox(height: 24),

              // Campos
              CustomTextField(controller: _titleCtrl,  label: 'Título',  icon: Icons.title,
                  validator: (v) => v!.trim().isEmpty ? 'Campo requerido' : null),
              CustomTextField(controller: _authorCtrl, label: 'Autor',   icon: Icons.person_outline,
                  validator: (v) => v!.trim().isEmpty ? 'Campo requerido' : null),
              CustomTextField(controller: _genreCtrl,  label: 'Género',  icon: Icons.category_outlined,
                  validator: (v) => v!.trim().isEmpty ? 'Campo requerido' : null),
              CustomTextField(controller: _coverCtrl,  label: 'URL de portada (opcional)',
                  icon: Icons.image_outlined, validator: (_) => null),

              // Rating
              const SizedBox(height: 8),
              const Text('Calificación',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,
                      color: AppColors.textDark)),
              const SizedBox(height: 10),
              Center(
                child: RatingBarInput(
                  value: _rating,
                  onChanged: (v) => setState(() => _rating = v),
                ),
              ),

              const SizedBox(height: 32),

              // Botón guardar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saving ? null : _save,
                  child: _saving
                      ? const SizedBox(height: 20, width: 20,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2))
                      : Text(_isEditing ? 'Actualizar libro' : 'Guardar libro'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}