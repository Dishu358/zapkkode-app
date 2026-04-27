import 'package:flutter/material.dart';
import '../services/tech_service.dart';
import 'tech_detail_screen.dart';

class TechListScreen extends StatefulWidget {
  const TechListScreen({super.key});

  @override
  State<TechListScreen> createState() => _TechListState();
}

class _TechListState extends State<TechListScreen> {
  final service = TechService();
  List techs = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    try {
      final data = await service.getTechnologies();
      if (mounted) {
        setState(() {
          techs = data;
          isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error loading technologies: $e")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Technologies")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : techs.isEmpty
              ? const Center(child: Text("No technologies found."))
              : ListView.builder(
                  itemCount: techs.length,
                  itemBuilder: (context, index) {
                    final tech = techs[index];

                    return ListTile(
                      title: Text(tech['name'] ?? 'No Name'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TechDetailScreen(tech: tech),
                          ),
                        );
                      },
                    );
                  },
                ),
    );
  }
}
