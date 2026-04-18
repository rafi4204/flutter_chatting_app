import 'package:equatable/equatable.dart';

class MessageEntity extends Equatable {
  final String senderId;
  final String text;
  final DateTime timestamp;

  const MessageEntity({
    required this.senderId,
    required this.text,
    required this.timestamp,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [senderId, text, timestamp];
}
