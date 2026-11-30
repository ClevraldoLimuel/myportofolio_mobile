import 'package:material_ui/material_ui.dart';
// Sesuaikan path import di bawah ini dengan lokasi model experience Anda
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  final Experience experience;

  const ExperienceDetailScreen({super.key, required this.experience});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(experience.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul Experience
            Text(
              experience.title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Bagian Tech Stack
            Text(
              'Tech Stack',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            _buildTechStack(context),
            const SizedBox(height: 24),

            // Bagian Deskripsi
            Text(
              'Description',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              experience.description,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  // Menampilkan techStack dalam bentuk Chip.
  // Mendukung tipe data String (dipisahkan koma) maupun List<String>.
  Widget _buildTechStack(BuildContext context) {
    final List<String> items = experience.category is List
        ? List<String>.from(experience.category as Iterable)
        : experience.category
              .toString()
              .split(',')
              .map((e) => e.trim())
              .where((e) => e.isNotEmpty)
              .toList();

    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: items
          .map(
            (tech) => Chip(
              label: Text(tech),
              backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
            ),
          )
          .toList(),
    );
  }
}
