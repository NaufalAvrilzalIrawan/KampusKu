// lib/screens/beranda_screen.dart 
import 'package:flutter/material.dart'; 
import '../data/dummy_jadwal.dart'; 
import '../widgets/kartu_mata_kuliah.dart'; 
  
class BerandaScreen extends StatelessWidget { 
  const BerandaScreen({super.key}); 
  
  @override 
  Widget build(BuildContext context) { 
    final scheme = Theme.of(context).colorScheme; 
    final text = Theme.of(context).textTheme; 
  
    return Scaffold( 
      appBar: AppBar( 
        leading: Padding( 
          padding: const EdgeInsets.all(8), 
          child: Image.asset('assets/images/logo_utb.png'), 
        ), 
        title: const Text('KampusKu'), 
        actions: [ 
          IconButton( 
            onPressed: () {}, 
            icon: const Icon(Icons.notifications_outlined), 
            tooltip: 'Pengumuman', 
          ), 
        ], 
      ), 
      body: ListView( 
        padding: const EdgeInsets.symmetric(vertical: 8), 
        children: [ 
          Padding( 
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0), 
            child: Text.rich( 
              TextSpan( 
                text: 'Halo, ', 
                style: text.headlineSmall, 
                children: const [ 
                  TextSpan(text: 'Rina', style: TextStyle(fontWeight: 
FontWeight.bold)), 
                ], 
              ), 
            ), 
          ), 
          Container( 
            margin: const EdgeInsets.all(16), 
            padding: const EdgeInsets.all(16), 
            decoration: BoxDecoration( 
              color: scheme.tertiaryContainer,
              borderRadius: BorderRadius.circular(16), 
            ), 
            child: Row( 
              children: [ 
                Icon(Icons.campaign_outlined, color: scheme.onTertiaryContainer), 
                const SizedBox(width: 12), 
                Expanded( 
                  child: Text( 
                    'Kuis Dart dilaksanakan minggu depan. Pelajari kisi-kisi di modul.', 
                    style: TextStyle(color: scheme.onTertiaryContainer), 
                  ), 
                ), 
              ], 
            ), 
          ), 
          Padding( 
            padding: const EdgeInsets.symmetric(horizontal: 16), 
            child: Row( 
              mainAxisAlignment: MainAxisAlignment.spaceBetween, 
              children: [ 
                Text('Jadwal minggu ini', style: text.titleMedium), 
                TextButton(onPressed: () {}, child: const Text('Lihat semua')), 
              ], 
            ), 
          ), 
          for (final mk in jadwalDummy) KartuMataKuliah(mk: mk, onTap: () {}), 
        ], 
      ), 
    ); 
  } 
} 
