import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
void main() {
  runApp(const MiApp());
}

// Lista global para guardar personas registradas
List<Map<String, String>> personasRegistradas = [
  {
    'nombre': 'Juan',
    'apellido': 'Pérez',
    'edad': '22',
    'dni': '12345678',
    'correo': 'juan@gmail.com',
  },
  {
    'nombre': 'María',
    'apellido': 'López',
    'edad': '25',
    'dni': '87654321',
    'correo': 'maria@gmail.com',
  },
];

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: CupertinoColors.systemBlue,
        scaffoldBackgroundColor:
            CupertinoColors.systemGroupedBackground,
      ),
      home: LoginPage(),
    );
  }
}

// ================= LOGIN =================

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final usuarioController = TextEditingController();
    final passwordController = TextEditingController();

    return CupertinoPageScaffold(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                CupertinoIcons.person_crop_circle_fill,
                size: 100,
                color: CupertinoColors.systemBlue,
              ),
              const SizedBox(height: 20),

              const Text(
                'LOGIN',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              CupertinoTextField(
                controller: usuarioController,
                placeholder: 'Usuario',
                padding: const EdgeInsets.all(15),
              ),

              const SizedBox(height: 15),

              CupertinoTextField(
                controller: passwordController,
                placeholder: 'Contraseña',
                obscureText: true,
                padding: const EdgeInsets.all(15),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: CupertinoButton.filled(
                  child: const Text('INGRESAR'),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      CupertinoPageRoute(
                        builder: (_) => const MenuPage(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= MENU =================

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  Widget opcion({
    required IconData icono,
    required String titulo,
    required String subtitulo,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: CupertinoButton(
        padding: const EdgeInsets.all(15),
        onPressed: onTap,
        child: Row(
          children: [
            Icon(
              icono,
              color: CupertinoColors.activeBlue,
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      color: CupertinoColors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitulo,
                    style: const TextStyle(
                      color: CupertinoColors.systemGrey,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              CupertinoIcons.chevron_right,
              color: CupertinoColors.systemGrey,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Menú Principal'),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Opciones',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            opcion(
              icono: CupertinoIcons.person_add,
              titulo: 'Registrar personas',
              subtitulo: 'Formulario con 5 campos',
              onTap: () {
                Navigator.push(
                  context,
                  CupertinoPageRoute(
                    builder: (_) =>
                        const RegistroPersonasPage(),
                  ),
                );
              },
            ),

            opcion(
              icono: CupertinoIcons.list_bullet,
              titulo: 'Listado de personas',
              subtitulo: 'Ver registros',
              onTap: () {
                Navigator.push(
                  context,
                  CupertinoPageRoute(
                    builder: (_) =>
                        const ListadoPersonasPage(),
                  ),
                );
              },
            ),

            opcion(
              icono: CupertinoIcons.person_circle,
              titulo: 'Perfil',
              subtitulo: 'Información del usuario',
              onTap: () {
                Navigator.push(
                  context,
                  CupertinoPageRoute(
                    builder: (_) => const ProfilePage(),
                  ),
                );
              },
            ),

            opcion(
              icono: CupertinoIcons.square_arrow_right,
              titulo: 'Cerrar sesión',
              subtitulo: 'Volver al login',
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  CupertinoPageRoute(
                    builder: (_) => const LoginPage(),
                  ),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ================= REGISTRO =================

class RegistroPersonasPage extends StatefulWidget {
  const RegistroPersonasPage({super.key});

  @override
  State<RegistroPersonasPage> createState() =>
      _RegistroPersonasPageState();
}

class _RegistroPersonasPageState
    extends State<RegistroPersonasPage> {
  final nombreController = TextEditingController();
  final apellidoController = TextEditingController();
  final edadController = TextEditingController();
  final dniController = TextEditingController();
  final correoController = TextEditingController();

  void guardarPersona() {
    if (nombreController.text.isEmpty ||
        apellidoController.text.isEmpty ||
        edadController.text.isEmpty ||
        dniController.text.isEmpty ||
        correoController.text.isEmpty) {
      showCupertinoDialog(
        context: context,
        builder: (_) => CupertinoAlertDialog(
          title: const Text('Error'),
          content:
              const Text('Completa todos los campos'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      );
      return;
    }

    setState(() {
      personasRegistradas.add({
        'nombre': nombreController.text,
        'apellido': apellidoController.text,
        'edad': edadController.text,
        'dni': dniController.text,
        'correo': correoController.text,
      });
    });

    nombreController.clear();
    apellidoController.clear();
    edadController.clear();
    dniController.clear();
    correoController.clear();

    showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text('Correcto'),
        content: const Text(
          'Persona registrada correctamente',
        ),
        actions: [
          CupertinoDialogAction(
            child: const Text('OK'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget campo(
    TextEditingController controller,
    String placeholder,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: CupertinoTextField(
        controller: controller,
        placeholder: placeholder,
        padding: const EdgeInsets.all(15),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Registrar Persona'),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Icon(
                CupertinoIcons.person_add_solid,
                size: 90,
                color: CupertinoColors.systemBlue,
              ),

              const SizedBox(height: 20),

              campo(nombreController, 'Nombre'),
              campo(apellidoController, 'Apellido'),
              campo(edadController, 'Edad'),
              campo(dniController, 'DNI'),
              campo(correoController, 'Correo'),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: CupertinoButton.filled(
                  onPressed: guardarPersona,
                  child: const Text('GUARDAR'),
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (_) =>
                            const ListadoPersonasPage(),
                      ),
                    );
                  },
                  child: const Text('VER LISTADO'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= LISTADO =================

class ListadoPersonasPage extends StatefulWidget {
  const ListadoPersonasPage({super.key});

  @override
  State<ListadoPersonasPage> createState() =>
      _ListadoPersonasPageState();
}

class _ListadoPersonasPageState
    extends State<ListadoPersonasPage> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Listado de Personas'),
      ),
      child: SafeArea(
        child: personasRegistradas.isEmpty
            ? const Center(
                child: Text(
                  'No hay personas registradas',
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(15),
                itemCount:
                    personasRegistradas.length,
                itemBuilder: (context, index) {
                  final persona =
                      personasRegistradas[index];

                  return Container(
                    margin:
                        const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: CupertinoColors.white,
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          child: Text(
                            persona['nombre']![0],
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${persona['nombre']} ${persona['apellido']}',
                                style: const TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Edad: ${persona['edad']}',
                              ),
                              Text(
                                'DNI: ${persona['dni']}',
                              ),
                              Text(
                                persona['correo']!,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}

// ================= PROFILE =================

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget item(
    IconData icono,
    String titulo,
    String valor,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icono,
            color: CupertinoColors.systemBlue,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  valor,
                  style: const TextStyle(
                    color: CupertinoColors.systemGrey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Mi Perfil'),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const CircleAvatar(
              radius: 60,
              child: Icon(
                CupertinoIcons.person_fill,
                size: 70,
              ),
            ),

            const SizedBox(height: 20),

            item(
              CupertinoIcons.person,
              'Nombre',
              'Yashira',
            ),

            item(
              CupertinoIcons.calendar,
              'Edad',
              '20 años',
            ),

            item(
              CupertinoIcons.person_crop_circle,
              'Usuario',
              'yashira692',
            ),

            item(
              CupertinoIcons.mail,
              'Correo',
              'yashira@gmail.com',
            ),

            const SizedBox(height: 20),

            CupertinoButton.filled(
              child: const Text('VOLVER'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}