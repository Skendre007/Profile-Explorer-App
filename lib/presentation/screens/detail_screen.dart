import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../../data/models/user_model.dart';
import '../providers/user_provider.dart';
import '../widgets/heart_button.dart';

class DetailScreen extends StatelessWidget {
  final UserModel user;
  const DetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserProvider>();
    final liked = provider.isLiked(user.uuid);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Hero(
              tag: 'avatar_${user.uuid}',
              child: CachedNetworkImage(
                imageUrl: user.pictureLarge,
                height: 360,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (c, s) => Container(
                  height: 360,
                  color: Colors.grey[300],
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (c, s, e) => Container(
                  height: 360,
                  color: Colors.grey[300],
                  child: const Center(child: Icon(Icons.error)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.fullName,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${user.age} years old • ${user.city}, ${user.country}',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                  HeartButton(
                    isLiked: liked,
                    onTap: () => provider.toggleLike(user.uuid),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
