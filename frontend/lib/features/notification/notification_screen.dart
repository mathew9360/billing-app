import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/app_providers.dart';

class NotificationScreen extends ConsumerStatefulWidget {
  const NotificationScreen({super.key});
  @override
  ConsumerState<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ConsumerState<NotificationScreen> {
  bool loading = false;
  Object? payload;
  String? error;
  Future<void> load() async {
    setState(() { loading = true; error = null; });
    try {
      payload = await ref.read(apiClientProvider).get('/notifications');
    } catch (e) { error = e.toString(); }
    if (mounted) setState(() => loading = false);
  }
  @override void initState() { super.initState(); Future.microtask(load); }
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications'), actions: [IconButton(onPressed: load, icon: const Icon(Icons.refresh_rounded))]),
      body: RefreshIndicator(
        onRefresh: load,
        child: ListView(padding: const EdgeInsets.all(20), children: [
          Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(borderRadius: BorderRadius.circular(32), gradient: LinearGradient(colors: [colors.primaryContainer, colors.secondaryContainer])), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Notifications', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text('Connected to PixelFlow API endpoint /notifications. Every action executes a real network request.'),
            const SizedBox(height: 16),
            FilledButton.icon(onPressed: loading ? null : load, icon: const Icon(Icons.bolt_rounded), label: const Text('Refresh alerts')),
          ])),
          const SizedBox(height: 20),
          if (loading) const LinearProgressIndicator(),
          if (error != null) Card(child: ListTile(leading: const Icon(Icons.error_outline), title: Text(error!))),
          if (payload != null) Card(child: Padding(padding: const EdgeInsets.all(16), child: Text(payload.toString()))),
        ]),
      ),
      bottomNavigationBar: NavigationBar(destinations: const [NavigationDestination(icon: Icon(Icons.auto_awesome), label: 'Feed'),NavigationDestination(icon: Icon(Icons.travel_explore), label: 'Explore'),NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile')]),
    );
  }
}
