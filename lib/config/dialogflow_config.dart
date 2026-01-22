class DialogFlowConfig {
  static const String projectId = 'your-dialogflow-project-id';
  static const String serviceAccountJson = '''
  {
    "type": "service_account",
    "project_id": "your-project-id",
    "private_key_id": "your-private-key-id",
    "private_key": "your-private-key",
    "client_email": "your-service-account-email",
    "client_id": "your-client-id",
    "auth_uri": "https://accounts.google.com/o/oauth2/auth",
    "token_uri": "https://oauth2.googleapis.com/token"
  }
  ''';
  
  static const String sessionId = 'flutter-chatbot-session';
  static const String languageCode = 'en-US';
}
