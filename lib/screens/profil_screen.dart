// lib/screens/profil_screen.dart 
import 'package:flutter/material.dart'; 
  
class ProfilScreen extends StatelessWidget { 
  const ProfilScreen({super.key}); 
  
  @override 
  Widget build(BuildContext context) { 
    final text = Theme.of(context).textTheme; 
  
    return Scaffold( 
      appBar: AppBar(title: const Text('Profil')), 
      body: ListView( 
        padding: const EdgeInsets.all(16), 
        children: [ 
          const Center( 
            child: CircleAvatar( 
              radius: 48, 
              backgroundImage: AssetImage('assets/images/avatar.png'), 
            ), 
          ), 
          const SizedBox(height: 12), 
          Text('Rina Sari', style: text.headlineSmall, textAlign: TextAlign.center), 
          Text('2401001 · Teknik Informatika', style: text.bodyMedium, textAlign: 
TextAlign.center), 
          const SizedBox(height: 16), 
          const Row( 
            children: [ 
              Expanded(child: _Statistik(label: 'IPK', nilai: '3.62')), 
              Expanded(child: _Statistik(label: 'SKS', nilai: '62')), 
              Expanded(child: _Statistik(label: 'Semester', nilai: '3')), 
            ], 
          ), 
          const SizedBox(height: 16),
          const Card( 
            child: Column( 
              children: [ 
                ListTile(leading: Icon(Icons.email_outlined), title: 
Text('rina@student.utb.ac.id')), 
                Divider(height: 1), 
                ListTile(leading: Icon(Icons.person_outline), title: Text('Dosen wali: Sutani, S.T., M.T.')), 
              ], 
            ), 
          ), 
          const SizedBox(height: 24), 
          OutlinedButton.icon( 
            onPressed: () {}, 
            icon: const Icon(Icons.logout), 
            label: const Text('Keluar'), 
          ), 
        ], 
      ), 
    ); 
  } 
} 
  
class _Statistik extends StatelessWidget { 
  const _Statistik({required this.label, required this.nilai}); 
  
  final String label; 
  final String nilai; 
  
  @override 
  Widget build(BuildContext context) { 
    final text = Theme.of(context).textTheme; 
    return Column( 
      children: [ 
        Text(nilai, style: text.titleLarge), 
        Text(label, style: text.bodySmall), 
      ], 
    ); 
  } 
}