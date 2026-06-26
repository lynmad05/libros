import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../providers/book_provider.dart';
import '../widgets/book_card.dart';
import '../widgets/book_hero_card.dart';
import '../widgets/empty_state.dart';
import 'book_form_screen.dart';

class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  @override
  void initState() {
    super.initState();
    // Carga inicial
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => context.read<BookProvider>().loadBooks());
  }

  void _goToForm({book}) => Navigator.push(context,
      MaterialPageRoute(builder: (_) => BookFormScreen(book: book)));

  Future<void> _confirmDelete(int id) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('¿Eliminar libro?'),
        content: const Text('Esta acción no se puede deshacer.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      context.read<BookProvider>().deleteBook(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📚 BookShelf'),
        actions: [
          IconButton(icon: const Icon(Icons.add_circle_outline,
              color: AppColors.primary, size: 28),
            onPressed: () => _goToForm(),
          ),
        ],
      ),
      body: Consumer<BookProvider>(
        builder: (_, provider, __) {
          if (provider.loading) {
            return const Center(
                child: CircularProgressIndicator(color: AppColors.primary));
          }
          if (provider.books.isEmpty) return const EmptyState();

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: provider.loadBooks,
            child: CustomScrollView(
              slivers: [
                // Tarjeta destacada
                if (provider.featured != null)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: BookHeroCard(book: provider.featured!),
                    ),
                  ),

                // Encabezado lista
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
                    child: Text('Todos los libros',
                        style: TextStyle(fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark)),
                  ),
                ),

                // Lista
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => BookCard(
                      book: provider.books[i],
                      onEdit:   () => _goToForm(book: provider.books[i]),
                      onDelete: () => _confirmDelete(provider.books[i].id!),
                    ),
                    childCount: provider.books.length,
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 80)),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _goToForm(),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Nuevo libro',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
      ),
    );
  }
}