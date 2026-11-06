// lib/widgets/kartu_mata_kuliah.dart 
import 'package:flutter/material.dart'; 
import '../models/mata_kuliah.dart'; 
  
class KartuMataKuliah extends StatelessWidget { 
  const KartuMataKuliah({super.key, required this.mk, this.onTap});
  final MataKuliah mk; 
  final VoidCallback? onTap; 
  
  @override 
  Widget build(BuildContext context) { 
    final scheme = Theme.of(context).colorScheme; 
    final text = Theme.of(context).textTheme; 
  
    return Card( 
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6), 
      clipBehavior: Clip.antiAlias, 
      child: InkWell( 
        onTap: onTap, 
        child: Padding( 
          padding: const EdgeInsets.all(16), 
          child: Row( 
            children: [ 
              Container( 
                width: 48, 
                height: 48, 
                alignment: Alignment.center, 
                decoration: BoxDecoration( 
                  color: scheme.primaryContainer, 
                  borderRadius: BorderRadius.circular(12), 
                ), 
                child: Text( 
                  '${mk.sks}', 
                  style: text.titleLarge?.copyWith(color: scheme.onPrimaryContainer), 
                ), 
              ), 
              const SizedBox(width: 16), 
              Expanded( 
                child: Column( 
                  crossAxisAlignment: CrossAxisAlignment.start, 
                  spacing: 4, 
                  children: [ 
                    Text(mk.nama, style: text.titleMedium, maxLines: 1, overflow: 
TextOverflow.ellipsis), 
                    Text(mk.kode, style: text.bodySmall), 
                    Row( 
                      children: [ 
                        Icon(Icons.schedule, size: 16, color: scheme.primary), 
                        const SizedBox(width: 4), 
                        Text('${mk.hari}, ${mk.jam}', style: text.bodySmall), 
                        const SizedBox(width: 12), 
                        Icon(Icons.room_outlined, size: 16, color: scheme.primary), 
                        const SizedBox(width: 4), 
                        Text(mk.ruang, style: text.bodySmall), 
                      ], 
                    ), 
                  ], 
                ), 
              ), 
              const Icon(Icons.chevron_right), 
            ], 
          ), 
        ), 
      ), 
    ); 
  } 
}