import 'package:flutter/material.dart';

import '../../../core/base/base_view.dart';
import '../../../core/base/view_state.dart';
import '../../../core/constants/app_strings.dart';
import '../../../widgets/loading_widget.dart';
import '../viewmodel/users_viewmodel.dart';
import '../model/user_list_model.dart';

class UsersView extends StatelessWidget {
  const UsersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<UsersViewModel>(
      viewModel: UsersViewModel(),
      onModelReady: (vm) => vm.init(),
      builder: (context, vm, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(AppStrings.users),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed:
                vm.state == ViewState.loading ? null : vm.fetchUsers,
              ),
            ],
          ),

          // 🔒 GAME CHANGER — blocks all taps during loading
          body: AbsorbPointer(
            absorbing: vm.state == ViewState.loading,
            child: _buildBody(context, vm),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, UsersViewModel vm) {
    if (vm.state == ViewState.loading) {
      return const LoadingWidget();
    }

    if (vm.users.isEmpty) {
      return const Center(
        child: Text(AppStrings.noDataFound),
      );
    }

    return ListView.separated(
      itemCount: vm.users.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final user = vm.users[index];

        return _UserTile(
          user: user,
          onTap: () async {
            final conversationId = await vm.startChat(user);

            if (conversationId == null) return;

            if (context.mounted) {
              await Navigator.pushNamed(
                context,
                "/chat",
                arguments: {
                  "conversationId": conversationId,
                  "otherUserId": user.id,
                },
              );

              vm.unlockNavigation();
            }
          },
        );
      },
    );
  }
}

class _UserTile extends StatelessWidget {
  final UserListModel user;
  final VoidCallback onTap;

  const _UserTile({
    required this.user,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        child: Text(
          user.name.isNotEmpty
              ? user.name[0].toUpperCase()
              : "?",
        ),
      ),
      title: Text(user.name),
      subtitle: Text(user.email),
      trailing: _OnlineDot(isOnline: user.isOnline),
    );
  }
}

class _OnlineDot extends StatelessWidget {
  final bool isOnline;

  const _OnlineDot({required this.isOnline});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: isOnline ? Colors.green : Colors.grey,
        shape: BoxShape.circle,
      ),
    );
  }
}