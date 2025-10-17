import 'package:flutter/material.dart';

void main() {
  runApp(
      const Tarea2()); // con mi runapp arranca los widgets aca se ejecuta mi clase tareaa2 y el const es que mi widget no cambia es constante
}

class Tarea2 extends StatelessWidget {
  // staless no guarda estado solo muestra la pantala, mi material app es el contenedor principal que da estilo, botones, texto etc
  const Tarea2({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner:
          false, // esto saca mi cartel de debug de arriba
      home: PaginaViaje(), // mi pantalla principal es la clase pagina viaje
    );
  }
}

class PaginaViaje extends StatefulWidget {
  // esto representa la pantalla de calculos, con el statefulwidget indica que va a cambiar ya q los calculos van a estar actualizandose
  const PaginaViaje({super.key});

  @override
  State<PaginaViaje> createState() => _PaginaViajeState();
}

class _PaginaViajeState extends State<PaginaViaje> {
  final TextEditingController distanciaCtrl =
      TextEditingController(); // aca son controladores de texto uno por cada campo q se va tener q escribir los valores
  final TextEditingController precioCtrl = TextEditingController();
  final TextEditingController consumoCtrl = TextEditingController();
  final TextEditingController velocidadCtrl = TextEditingController();

  double? custo; // estas dos variables guardan los resultados dps del calculo
  double? tempo;

  void calcular() {
    // aca se hacen los calculos
    double distancia = double.tryParse(distanciaCtrl.text) ??
        0; // el doubletrypase convierte lo que el usuario escribio en los textfield en numeros
    double precio = double.tryParse(precioCtrl.text) ??
        0; // si el texto no se puede pasar a num el valor por defecto es 0
    double consumo = double.tryParse(consumoCtrl.text) ?? 0;
    double velocidad = double.tryParse(velocidadCtrl.text) ?? 0;

    if (distancia > 0 && precio > 0 && consumo > 0 && velocidad > 0) {
      setState(() {
        // mi setstate actualiza la pantalla
        custo = (distancia / consumo) *
            precio; // si todos los valores son positivos calcula, esto seria costo estimado
        tempo = distancia / velocidad; // tiempo estimado
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // scaffold hace la estructura basica de una app. app bar barra superior con titulo cuerpo body es el contenido
      appBar: AppBar(
        title: const Text("Costo y Tiempo de Viaje"),
        backgroundColor: const Color.fromARGB(255, 245, 143, 202),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        // padding agrega espacio alrededor la column los pone uno abajo del otro
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              // estos textfield permiten poner numeros
              controller:
                  distanciaCtrl, // controller guarda loq el usuario escribe
              keyboardType: TextInputType.number, // muestra teclado numerico
              decoration: const InputDecoration(
                // pone una etiqueta arriba del campo con labeltext
                labelText: "Distancia (km)",
              ),
            ),
            TextField(
              controller: precioCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Precio del combustible (R\$ / L)",
              ),
            ),
            TextField(
              controller: consumoCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Consumo del veiculo (km/L)",
              ),
            ),
            TextField(
              controller: velocidadCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Velocidad media (km/h)",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calcular,
              child: const Text("Calcular",
                  style: TextStyle(
                      fontSize: 20,
                      backgroundColor: Color.fromARGB(255, 230, 163, 207))),
            ),
            const SizedBox(height: 20),
            if (custo != null &&
                tempo != null) // solo muestra si ya hay resultados calculados
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Costo estimado: R\$ ${custo!.toStringAsFixed(2)}", // tostringasfixed muestra solo dos decimales ej r$45.67
                    style: const TextStyle(fontSize: 20),
                  ),
                  Text(
                    "Tiempo estimado: ${tempo!.toStringAsFixed(2)} h",
                    style: const TextStyle(
                        fontSize:
                            20), // se muestran esos resultados uno abajo del otro
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
