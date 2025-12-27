import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/user_controller.dart';
import '../controllers/chat_history_controller.dart';
import 'chat_screen.dart';
import '../widgets/chat_history_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final userCtrl = Get.put(UsersController());
    final chatHistoryCtrl = Get.put(ChatHistoryController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            elevation: 0,
            floating: true,
            snap: true,
            centerTitle: true,
            title: _buildRoundedTabs(),
            backgroundColor: Colors.white,
            automaticallyImplyLeading: false,
            bottom: const PreferredSize(
              preferredSize: Size.fromHeight(1),
              child: Divider(height: 1, color: Colors.blueGrey),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildUsersList(userCtrl),
            _buildChatHistory(chatHistoryCtrl),
          ],
        ),
      ),
      floatingActionButton: AnimatedBuilder(
        animation: _tabController,
        builder: (_,__) => _tabController.index == 0
            ? FloatingActionButton(
          shape: const CircleBorder(),
          onPressed: () => _showAddDialog(context),
          backgroundColor: Colors.deepPurple,
          child: const Icon(Icons.add, color: Colors.white),
        )
            : const SizedBox(),
      ),
    );
  }

  Widget _buildRoundedTabs() {
    return Container(
      height: 42,
      width: 230,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(22),
      ),
      child: TabBar(
        controller: _tabController,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        labelColor: Colors.black,
        unselectedLabelColor: Colors.grey,
        dividerColor: Colors.transparent,
        tabs: const [
          Tab(text: 'Users'),
          Tab(text: 'Chat History'),
        ],
      ),
    );
  }

  Widget _buildUsersList(UsersController userCtrl) {
    return Obx(() => ListView.builder(
      itemCount: userCtrl.users.length,
      itemBuilder: (_, i) {
        final user = userCtrl.users[i];
        return ListTile(
          onTap: () => Get.to(() => ChatScreen(user: user)),
          leading: Stack(
            children: [
              CircleAvatar(
                backgroundColor: Colors.deepPurple,
                child: Text(user.initial,
                    style: const TextStyle(color: Colors.white)),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          title: Text(user.name),
        );
      },
    ));
  }

  Widget _buildChatHistory(ChatHistoryController chatHistoryCtrl) {
    return Obx(() => ListView.builder(
      itemCount: chatHistoryCtrl.chatHistory.length,
      itemBuilder: (_, i) => ChatHistoryTile(
        chatHistory: chatHistoryCtrl.chatHistory[i],
        onTap: () => Get.to(() => ChatScreen(
          user: chatHistoryCtrl.chatHistory[i].user,
        )),
      ),
    ));
  }

  void _showAddDialog(BuildContext context) {
    final userCtrl = Get.find<UsersController>();
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add user'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Enter user name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                userCtrl.addUser(controller.text.trim());
              }
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

