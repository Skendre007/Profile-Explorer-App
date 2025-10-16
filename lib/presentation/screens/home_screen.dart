import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';

import '../../presentation/providers/user_provider.dart';
import '../widgets/user_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Random Users'),
        actions: [
          if (provider.countries.isNotEmpty)
            PopupMenuButton<String>(
              icon: const Icon(Icons.filter_list),
              onSelected: (country) => provider.setCountryFilter(country),
              itemBuilder: (_) => provider.countries
                  .map((c) => PopupMenuItem(
                value: c,
                child: Text(c),
              ))
                  .toList(),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => provider.refresh(),
        child: Builder(builder: (context) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.hasError) {
            return ListView(
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.2),
                const Center(child: Text('Failed to fetch users')),
                const SizedBox(height: 12),
                Center(
                  child: ElevatedButton(
                    onPressed: () => provider.fetchUsers(),
                    child: const Text('Retry'),
                  ),
                ),
              ],
            );
          }

          final users = provider.users;
          if (users.isEmpty) {
            return ListView(
              children: const [
                SizedBox(height: 100),
                Center(child: Text('No users found')),
              ],
            );
          }

          final crossAxisCount =
          MediaQuery.of(context).size.width < 600 ? 2 : 4;

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: MasonryGridView.count(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              itemCount: users.length,
              itemBuilder: (ctx, i) {
                final user = users[i];
                // Wrap each card in SizedBox to provide fixed height
                return SizedBox(
                  height: 260,
                  child: UserCard(user: user),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}
