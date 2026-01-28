import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SharedPreferences Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: UserDataScreen(),
    );
  }
}

class UserDataScreen extends StatefulWidget {
  @override
  _UserDataScreenState createState() => _UserDataScreenState();
}

class _UserDataScreenState extends State<UserDataScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  String _savedName = '';
  String _savedNumber = '';
  String _savedPass = '';

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  // Load saved data when the app starts
  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    
    setState(() {
      _savedName = prefs.getString('name') ?? 'No name saved';
      _savedNumber = prefs.getString('number') ?? 'No number saved';
      _savedPass = prefs.getString('pass') ?? 'No password saved';
    });
  }

  // Save data to SharedPreferences
  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    
    await prefs.setString('name', _nameController.text);
    await prefs.setString('number', _numberController.text);
    await prefs.setString('pass', _passController.text);
    
    // Show confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Data saved successfully!')),
    );
    
    // Clear text fields
    _nameController.clear();
    _numberController.clear();
    _passController.clear();
    
    // Reload saved data
    _loadSavedData();
  }

  // Clear all saved data
  Future<void> _clearData() async {
    final prefs = await SharedPreferences.getInstance();
    
    await prefs.remove('name');
    await prefs.remove('number');
    await prefs.remove('pass');
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('All data cleared!')),
    );
    
    _loadSavedData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Save User Data'),
        actions: [
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: _clearData,
            tooltip: 'Clear all data',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Input Section
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text(
                        'Enter User Details',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 20),
                      TextField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: 'Name',
                          prefixIcon: Icon(Icons.person),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      SizedBox(height: 15),
                      TextField(
                        controller: _numberController,
                        decoration: InputDecoration(
                          labelText: 'Phone Number',
                          prefixIcon: Icon(Icons.phone),
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.phone,
                      ),
                      SizedBox(height: 15),
                      TextField(
                        controller: _passController,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: Icon(Icons.lock),
                          border: OutlineInputBorder(),
                        ),
                        obscureText: true,
                      ),
                      SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _saveData,
                        icon: Icon(Icons.save),
                        label: Text('Save Data'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              SizedBox(height: 30),
              
              // Display Saved Data Section
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text(
                        'Saved Data',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      SizedBox(height: 20),
                      _buildInfoRow('Name:', _savedName),
                      _buildInfoRow('Number:', _savedNumber),
                      _buildInfoRow('Password:', _savedPass),
                      SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _loadSavedData,
                        icon: Icon(Icons.refresh),
                        label: Text('Refresh Data'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 16,
                color: Colors.blueGrey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    _passController.dispose();
    super.dispose();
  }
}