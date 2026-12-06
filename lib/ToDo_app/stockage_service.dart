import 'package:shared_preferences/shared_preferences.dart';

class StockageService {

  static const String _tasksKey = 'tasks';

  // Enregistre la liste complète dans la mémoire locale
  Future<void> saveTasks(List<String> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_tasksKey, tasks);
  }

  // Lit la liste enregistrée (liste vide si rien n'a encore été sauvegardé)
  Future<List<String>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_tasksKey) ?? [];
  }

}