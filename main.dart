import 'dart:math';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const PokemonApp());
}

class PokemonApp extends StatelessWidget {
  const PokemonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const PokemonHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PokemonHomePage extends StatefulWidget {
  const PokemonHomePage({super.key});

  @override
  State<PokemonHomePage> createState() => _PokemonHomePageState();
}

class _PokemonHomePageState extends State<PokemonHomePage> {
  String pokemonName = "";
  String pokemonImage = "";

  @override
  void initState() {
    super.initState();
    fetchPokemon();
  }

  Future<void> fetchPokemon() async {
    int id = Random().nextInt(150) + 1;
    final url = Uri.parse("https://pokeapi.co/api/v2/pokemon/$id");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        pokemonName = data['name'];
        pokemonImage = data['sprites']['front_default'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pokémon Aleatório"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (pokemonImage.isNotEmpty)
              Image.network(
                pokemonImage,
                height: 150,
              ),
            const SizedBox(height: 20),
            Text(
              pokemonName.isNotEmpty ? pokemonName.toUpperCase() : "Carregando...",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: fetchPokemon,
              child: const Text("Gerar Pokémon"),
            ),
          ],
        ),
      ),
    );
  }
}
