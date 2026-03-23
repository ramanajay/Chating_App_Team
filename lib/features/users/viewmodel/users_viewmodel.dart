import '../../../core/base/base_viewmodel.dart';
import '../../../core/utils/logger.dart';
import '../model/user_list_model.dart';
import '../service/users_service.dart';

class UsersViewModel extends BaseViewModel {
  List<UserListModel> users = [];
  bool _isCreatingConversation = false;
  bool _hasNavigated = false;

  /// Init called from BaseView
  Future<void> init() async {
    await fetchUsers();
  }

  /// 👥 Load users
  Future<void> fetchUsers() async {
    try {
      setLoading();
      users = await UsersService.getUsers();
      AppLogger.info("Users loaded: ${users.length}", tag: "USERS_VM");
      setIdle();
    } catch (e) {
      setError("Failed to load users");
    }
  }

  /// 💬 Start chat (returns conversationId)

  bool _navigationLocked = false;

  Future<int?> startChat(UserListModel user) async {
    if (_isCreatingConversation || _navigationLocked) return null;

    try {
      _isCreatingConversation = true;

      final id =
      await UsersService.createOneToOneConversation(user.id);

      _navigationLocked = true;
      return id;
    } finally {
      _isCreatingConversation = false;
    }
  }

  void unlockNavigation() {
    _navigationLocked = false;
  }

}