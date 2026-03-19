import 'package:flutter/material.dart';

class ContactPage extends StatefulWidget {
  @override
  _ContactPageState createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Contact Us"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            Text(
              "Get in Touch 🌱",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text(
              "We would love to hear from you!",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 30),

            _buildContactCards(),

            SizedBox(height: 30),

            _buildContactForm(),

            SizedBox(height: 30),

            _buildOfficeAddress(),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCards() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [

        _contactCard(Icons.email, "Email", "ecoswap@email.com"),

        _contactCard(Icons.phone, "Phone", "+91 9876543210"),

        _contactCard(Icons.help_outline, "Help", "Support Center"),
      ],
    );
  }

  Widget _contactCard(IconData icon, String title, String subtitle) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("$title: $subtitle")),
        );
      },
      child: Card(
        elevation: 4,
        child: Container(
          padding: EdgeInsets.all(16),
          width: 100,
          child: Column(
            children: [
              Icon(icon, color: Colors.green, size: 30),
              SizedBox(height: 10),
              Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [

          Text(
            "Send a Message",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 20),

          TextFormField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: "Name",
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value!.isEmpty) {
                return "Enter your name";
              }
              return null;
            },
          ),

          SizedBox(height: 15),

          TextFormField(
            controller: _emailController,
            decoration: InputDecoration(
              labelText: "Email",
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value!.isEmpty) {
                return "Enter your email";
              }
              return null;
            },
          ),

          SizedBox(height: 15),

          TextFormField(
            controller: _messageController,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: "Message",
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value!.isEmpty) {
                return "Enter message";
              }
              return null;
            },
          ),

          SizedBox(height: 20),

          ElevatedButton(
            onPressed: _isSubmitting ? null : _submitForm,
            child: Text("Send Message"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildOfficeAddress() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.location_on, color: Colors.green, size: 30),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                "EcoSwap Office\n123 Green Street\nChennai, India",
              ),
            )
          ],
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {

      setState(() {
        _isSubmitting = true;
      });

      Future.delayed(Duration(seconds: 2), () {

        setState(() {
          _isSubmitting = false;
        });

        _nameController.clear();
        _emailController.clear();
        _messageController.clear();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Message sent successfully!"),
            backgroundColor: Colors.green,
          ),
        );
      });
    }
  }
}