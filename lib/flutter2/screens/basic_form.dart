import 'package:flutter/material.dart';

class BasicForm extends StatefulWidget {
  const BasicForm({super.key});

  @override
  State<BasicForm> createState() => _BasicFormState();
}

class _BasicFormState extends State<BasicForm> {
  final _formKey = GlobalKey<FormState>();

  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final cedulaController = TextEditingController();
  final contrasenaController = TextEditingController();
  final emailController = TextEditingController();
  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    cedulaController.dispose();
    contrasenaController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro FinanceSecure")),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text("LLENE TODOS LOS CAMPOS"),
              TextFormField(
                controller: fullNameController,
                decoration: const InputDecoration(labelText: "Nombre Completo"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio";
                  }

                  if (value.length < 6) {
                    return "Mínimo 6 caracteres";
                  }
                  if (value.length > 50) {
                    return "Máximo 50 caracteres";
                  }

                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: phoneController,
                decoration: const InputDecoration(labelText: "Teléfono"),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio";
                  }
                  if (int.tryParse(value) == null) {
                    return "Solo números permitidos";
                  }
                  if (value.length < 10) {
                    return "Mínimo 10 caracteres";
                  }
                  if (value.length > 15) {
                    return "Maximo 15 caracteres";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: cedulaController,
                decoration: const InputDecoration(labelText: "Cedula"),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio, ingrese su numero de cédula";
                  }
                  if (int.tryParse(value) == null) {
                    return "Solo se permiten números";
                  }
                  if (value.length < 9) {
                    return "Mínimo 9 caracteres";
                  }
                  if (value.length > 12) {
                    return "Maximo 12 números";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: contrasenaController,
                decoration: const InputDecoration(labelText: "Contraseña"),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio, ingrese su contraseña";
                  }

                  if (value.length < 8) {
                    return "Mínimo 8 caracteres";
                  }
                  if (value.length > 20) {
                    return "Maximo 20 Caracteres";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "Email"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio, ingrese su Email";
                  }

                  if (value.length < 8) {
                    return "Mínimo 8 caracteres";
                  }
                  if (value.length > 20) {
                    return "Maximo 20 Caracteres";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    print(fullNameController.text);
                    print(phoneController.text);
                    print(cedulaController.text);
                    print(contrasenaController.text);
                    print(emailController.text);
                  }
                },
                child: const Text("Enviar Datos"),
              ),
              ElevatedButton(
                onPressed: () {
                  fullNameController.clear();
                  phoneController.clear();
                  cedulaController.clear();
                  contrasenaController.clear();
                  emailController.clear();
                },
                child: const Text("Limpiar Campos"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
