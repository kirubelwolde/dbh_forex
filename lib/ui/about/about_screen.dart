import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About Us'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Center(
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppTheme.secondaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.currency_exchange,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'DbhForex',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: AppTheme.primaryColor,
                        ),
                  ),
                  Text(
                    'Bureau de Change',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),

            // About Content
            Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'About Our Service',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'DbhForex is a trusted bureau de change service providing reliable currency exchange rates and seamless foreign exchange transactions.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'We offer competitive rates for major currencies including USD, EUR, GBP, and many more. Our service is designed to make currency exchange simple, transparent, and convenient.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // Features
            Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Why Choose Us?',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    SizedBox(height: 16),
                    _buildFeatureItem('Real-time exchange rates'),
                    _buildFeatureItem('Competitive pricing'),
                    _buildFeatureItem('Secure transactions'),
                    _buildFeatureItem('Multiple currency support'),
                    _buildFeatureItem('User-friendly interface'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // Contact Info
            Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Contact Information',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    SizedBox(height: 16),
                    _buildContactItem(Icons.phone, '+251-XXX-XXXXXX'),
                    _buildContactItem(Icons.email, 'info@kadooforex.com'),
                    _buildContactItem(Icons.location_on, 'Addis Ababa, Ethiopia'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            Icons.check_circle,
            color: AppTheme.secondaryColor,
            size: 20,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppTheme.primaryColor,
            size: 20,
          ),
          SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}