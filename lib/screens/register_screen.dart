import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:reports/services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _phoheCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  final _auth = AuthService();
  String? _errorMessage;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              TextFormField(
                controller: _nameCtrl,
                validator: (v) =>
                    v == null  || v.isNotEmpty ? null : 'Debe ingresar un nombre',
                decoration: const InputDecoration(
                  labelText: 'Nombres',
                ),
              ),
              TextFormField(
                controller: _phoheCtrl,
                validator: (v) =>
                    v == null  || v.isNotEmpty ? null : 'Debe ingresar un telefono',
                decoration: const InputDecoration(
                  labelText: 'Teléfono',
                ),
              ),
              TextFormField(
                controller: _emailCtrl,
                validator: (v) => v!.contains('@') ? null : 'Email inválido',
                decoration: const InputDecoration(
                  labelText: 'Correo electrónico',
                ),
              ),
              TextFormField(
                controller: _passCtrl,
                obscureText: true,
                validator: (v) => v!.length >= 6 ? null : 'Mínimo 6 caracteres',
                decoration: const InputDecoration(labelText: 'Contraseña'),
              ),
              TextFormField(
                controller: _confirmCtrl,
                obscureText: true,
                validator: (v) =>
                    v == _passCtrl.text ? null : 'Las contraseñas no coinciden',
                decoration: const InputDecoration(
                  labelText: 'Confirmar contraseña',
                ),
              ),
              
 if (_errorMessage != null)

                Text(
                  _errorMessage!,

                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 14,
                  ),
                ),

              ElevatedButton(
                onPressed: _register,
                child: const Text('Crear cuenta'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Future<void> _register() async {
  //   if (!_formKey.currentState!.validate()) return;
  //   try {
  //     await _auth.register(_emailCtrl.text.trim(), _passCtrl.text.trim(),
  //     _nameCtrl.text.trim(),_phoheCtrl.text.trim(),'user'
  //     );
  //      Navigator.pop(context);
  //   } on FirebaseAuthException catch (e) {
  //     // _showError(e.message ?? 'Error al registrar');
  //     print(e.message);
  //   }
  // }

  


Future<void> _register() async {

    if (!_formKey.currentState!
        .validate()) return;

    // LIMPIAR ERROR ANTERIOR
    setState(() {
      _errorMessage = null;
    });

    try {

      await _auth.register(

        _emailCtrl.text.trim(),

        _passCtrl.text.trim(),

        _nameCtrl.text.trim(),

         _phoheCtrl.text.trim(),

        'user',
      );

      Navigator.pop(context);

    } on FirebaseAuthException
    catch (e) {

      setState(() {

        _errorMessage =
            _getFirebaseErrorMessage(e);
      });
    }
  }

  String _getFirebaseErrorMessage(
      FirebaseAuthException e) {

    switch (e.code) {

      case 'email-already-in-use':
        return
        'El correo ya está registrado';

      case 'invalid-email':
        return
        'Correo electrónico inválido';

      case 'weak-password':
        return
        'La contraseña es muy débil';

      case 'network-request-failed':
        return
        'Error de conexión';

      default:
        return
        e.message ??
        'Error al registrar usuario';
    }
  }
  
  
}
