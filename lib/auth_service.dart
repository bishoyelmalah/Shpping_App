class AuthService {
  // Simulate a user database
  static final Map<String, String> _users = {
    'test@test.com': 'password123',
  };

  Future<bool> signIn(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    if (_users.containsKey(email) && _users[email] == password) {
      return true;
    }
    return false;
  }

  Future<bool> signUp(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    if (_users.containsKey(email)) {
      return false; // User already exists
    }
    _users[email] = password;
    return true;
  }

  Future<void> signOut() async {
    // In a real app, this would clear the user's session
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
