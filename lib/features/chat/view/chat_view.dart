import 'package:flutter/material.dart';

import '../../../core/base/base_view.dart';
import '../../../core/base/view_state.dart';
import '../../../core/constants/app_strings.dart';
import '../../../widgets/chat_bubble.dart';
import '../../../widgets/loading_widget.dart';
import '../../../widgets/app_textfield.dart';
import '../viewmodel/chat_viewmodel.dart';

class ChatView extends StatefulWidget {
  final int conversationId;
  final int myUserId;
  final int otherUserId;

  const ChatView({
    super.key,
    required this.conversationId,
    required this.myUserId,
    required this.otherUserId,
  });

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  final TextEditingController _messageController =
  TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return BaseView<ChatViewModel>(
      viewModel: ChatViewModel(
        conversationId: widget.conversationId,
        myUserId: widget.myUserId,
        otherUserId: widget.otherUserId,
      ),
      onModelReady: (vm) => vm.init(),
      builder: (context, vm, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(AppStrings.chats),
          ),
          body: Column(
            children: [
              // 💬 Messages list
              Expanded(
                child: _buildMessages(vm),
              ),

              // ✍️ Input bar
              _buildInputBar(vm),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMessages(ChatViewModel vm) {
    if (vm.state == ViewState.loading) {
      return const LoadingWidget();
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (scroll) {
        if (scroll.metrics.pixels ==
            scroll.metrics.minScrollExtent) {
          vm.loadMore();
        }
        return false;
      },
      child: ListView.builder(
        controller: _scrollController,
        reverse: true,
        padding: const EdgeInsets.all(8),
        itemCount: vm.messages.length,
        itemBuilder: (context, index) {
          final msg = vm.messages[vm.messages.length - 1 - index];

          return ChatBubble(
            message: msg.message,
            createdAt: msg.createdAt,
            isMe: msg.senderId == widget.myUserId,
            isSeen: msg.seen,
            isDelivered: msg.delivered,
          );
        },
      ),
    );
  }

  Widget _buildInputBar(ChatViewModel vm) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            Expanded(
              child: AppTextField(
                controller: _messageController,
                hintText: AppStrings.typeMessage,
                maxLines: 1,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.send),
              onPressed: () {
                final text = _messageController.text.trim();
                if (text.isEmpty) return;

                vm.sendMessage(text);
                _messageController.clear();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}