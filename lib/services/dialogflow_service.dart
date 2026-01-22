import 'package:uuid/uuid.dart';
import '../models/message.dart';

class DialogFlowService {
  // Context-aware response mapping
  final Map<String, List<String>> _contextResponses = {
    'requirements': [
      'Requirements analysis is essential for project success. We typically gather requirements through user interviews, stakeholder meetings, and domain research. Would you like to know more about specific techniques?',
      'Key aspects of requirements include: Functional requirements (what the system does), Non-functional requirements (performance, security), and Constraints. What aspect interests you?',
      'A good requirement should be SMART: Specific, Measurable, Achievable, Relevant, and Time-bound. Are you working on a specific project?',
    ],
    'dialogflow': [
      'DialogFlow is Google\'s natural language understanding platform. It uses machine learning to identify user intents and extract entities. It\'s excellent for building conversational interfaces.',
      'DialogFlow key components include: Intents (user goals), Entities (parameters), Fulfillment (responses), and Context (conversation flow). Which would you like to explore?',
      'You can integrate DialogFlow with your Flutter app using REST APIs or Firebase. Would you like implementation details?',
    ],
    'features': [
      'This chatbot features: Real-time message processing, Intent detection, Confidence scoring, Message history, and a user-friendly Flutter interface. What features interest you?',
      'Current capabilities include natural language understanding, multi-turn conversations, and context awareness. What would you like to enhance?',
    ],
    'hello': [
      'Welcome! I\'m your intelligent chatbot assistant. I can help you with requirements analysis, DialogFlow integration, chatbot development, and system design. What would you like to discuss?',
      'Hi there! 👋 I\'m here to assist with your questions. Feel free to ask about chatbot development, requirements, or DialogFlow.',
    ],
    'help': [
      'I\'m here to help! I can answer questions about: Requirements Analysis, DialogFlow Setup, Chatbot Features, Flutter Development, and System Design. What do you need?',
      'Happy to assist! You can ask me about project requirements, chatbot implementation, or design patterns. What\'s on your mind?',
    ],
    'default': [
      'That\'s an interesting point! Could you provide more context? Are you asking about requirements, implementation, or system design?',
      'I understand. To give you a better answer, could you clarify if this relates to chatbot development, requirements analysis, or something else?',
      'Thanks for that input. Can you elaborate a bit more so I can provide a more accurate response?',
      'I appreciate the question. To better assist you, could you provide more details about what you\'re looking for?',
    ],
  };

  Future<Message> sendMessage(String userMessage) async {
    try {
      await Future.delayed(const Duration(milliseconds: 800));
      
      final mockResponse = _getMockResponse(userMessage);
      final intent = _detectIntent(userMessage);
      final confidence = _calculateConfidence(userMessage);
      
      return Message(
        id: const Uuid().v4(),
        text: mockResponse,
        isUser: false,
        timestamp: DateTime.now(),
        intent: intent,
        confidence: confidence,
      );
    } catch (e) {
      return Message(
        id: const Uuid().v4(),
        text: 'Error processing your message. Please try again.',
        isUser: false,
        timestamp: DateTime.now(),
      );
    }
  }

  String _getMockResponse(String userMessage) {
    final lowerMessage = userMessage.toLowerCase().trim();
    
    // Check for exact keyword matches first
    if (lowerMessage.contains('requirement')) {
      return _getRandomResponse('requirements', userMessage);
    } else if (lowerMessage.contains('dialogflow')) {
      return _getRandomResponse('dialogflow', userMessage);
    } else if (lowerMessage.contains('feature')) {
      return _getRandomResponse('features', userMessage);
    } else if (lowerMessage.contains('hello') || lowerMessage.contains('hi') || lowerMessage.contains('hey')) {
      return _getRandomResponse('hello', userMessage);
    } else if (lowerMessage.contains('help') || lowerMessage.contains('assist')) {
      return _getRandomResponse('help', userMessage);
    }
    
    // Return contextual default response
    return _getRandomResponse('default', userMessage);
  }

  String _getRandomResponse(String category, String userMessage) {
    final responses = _contextResponses[category] ?? _contextResponses['default']!;
    return responses[userMessage.length % responses.length];
  }

  String _detectIntent(String userMessage) {
    final lowerMessage = userMessage.toLowerCase();
    
    if (lowerMessage.contains('requirement') || lowerMessage.contains('analysis') || lowerMessage.contains('gather')) {
      return 'Requirements.Analysis';
    } else if (lowerMessage.contains('dialogflow') || lowerMessage.contains('intent') || lowerMessage.contains('entity')) {
      return 'DialogFlow.Setup';
    } else if (lowerMessage.contains('feature') || lowerMessage.contains('capability') || lowerMessage.contains('function')) {
      return 'Features.Inquiry';
    } else if (lowerMessage.contains('hello') || lowerMessage.contains('hi') || lowerMessage.contains('hey') || lowerMessage.contains('greet')) {
      return 'Greeting.Welcome';
    } else if (lowerMessage.contains('help') || lowerMessage.contains('assist') || lowerMessage.contains('support')) {
      return 'Help.Requested';
    } else if (lowerMessage.contains('flutter') || lowerMessage.contains('dart') || lowerMessage.contains('code')) {
      return 'Development.Query';
    } else if (lowerMessage.contains('thank') || lowerMessage.contains('thanks') || lowerMessage.contains('appreciate')) {
      return 'Sentiment.Positive';
    }
    
    return 'General.Information';
  }

  String _calculateConfidence(String userMessage) {
    // Simple confidence calculation based on message clarity
    final words = userMessage.trim().split(' ');
    
    // More detailed messages get higher confidence
    if (words.length > 10) {
      return '0.95';
    } else if (words.length > 5) {
      return '0.85';
    } else if (words.length > 2) {
      return '0.75';
    } else {
      return '0.60';
    }
  }

  Future<void> disconnect() async {
    // Cleanup code
  }
}
