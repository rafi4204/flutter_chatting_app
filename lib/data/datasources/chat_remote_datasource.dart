import 'package:cloud_firestore/cloud_firestore.dart';

class ChatRemoteDatasource {
  final FirebaseFirestore firestore;

  ChatRemoteDatasource(this.firestore);

  Stream<List<Map<String, dynamic>>> getMessages(String chatId) {
    return firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  Future<void> sendMessage(String chatId,
      Map<String, dynamic> message,) async {
    await firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .add(message);
  }
}
