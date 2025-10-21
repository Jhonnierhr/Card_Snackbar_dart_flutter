import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
	const MyApp({super.key});

	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			title: 'Card & SnackBar Demo',
			theme: ThemeData(useMaterial3: true),
			home: const HomePage(),
		);
	}
}

class HomePage extends StatelessWidget {
	const HomePage({super.key});

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Card y SnackBar')),
			body: Center(
				child: Card(
					elevation: 6,
					margin: const EdgeInsets.all(16),
					shape: RoundedRectangleBorder(
						borderRadius: BorderRadius.circular(12),
					),
					child: Padding(
						padding: const EdgeInsets.all(16),
						child: Column(
							mainAxisSize: MainAxisSize.min,
							children: [
								ClipRRect(
									borderRadius: BorderRadius.circular(8),
									child: Image.network(
										'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&h=300&fit=crop',
										width: 300,
										height: 200,
										fit: BoxFit.cover,
										errorBuilder: (context, error, stackTrace) {
											return Container(
												width: 300,
												height: 200,
												color: Colors.grey[300],
												child: const Center(
													child: Text('No se pudo cargar la imagen'),
												),
											);
										},
									),
								),
								const SizedBox(height: 12),
								const ListTile(
									leading: Icon(Icons.info, size: 40),
									title: Text('Card + imagen + snackback'),
									subtitle: Text('Pulsa el botón para mostrar un SnackBar'),
								),
								const SizedBox(height: 8),
								Row(
									mainAxisAlignment: MainAxisAlignment.end,
									children: [
										ElevatedButton(
											onPressed: () {
												// Usamos ScaffoldMessenger para mostrar el SnackBar
												ScaffoldMessenger.of(context).hideCurrentSnackBar();
												ScaffoldMessenger.of(context).showSnackBar(
													SnackBar(
														content: const Text('Botón pulsado: SnackBar mostrado'),
														action: SnackBarAction(
															label: 'Deshacer',
															onPressed: () {
																// Acción opcional al pulsar "Deshacer"
															},
														),
													),
												);
											},
											child: const Text('Mostrar SnackBar'),
										),
									],
								),
							],
						),
					),
				),
			),
		);
	}
}

