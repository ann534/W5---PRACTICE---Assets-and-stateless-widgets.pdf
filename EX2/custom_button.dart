// import 'package:flutter/material.dart';

// // Enum for button types
// enum ButtonType {
//   primary,
//   secondary,
//   disabled,
// }

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
//           title: const Text('Custom Buttons'),
//           centerTitle: true,
//         ),
//         body: const Center(
//           child: Padding(
//             padding: EdgeInsets.all(16.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 CustomButton(
//                   label: 'Submit',
//                   icon: Icons.send,
//                   type: ButtonType.primary,
//                 ),
//                 SizedBox(height: 16),
//                 CustomButton(
//                   label: 'Time',
//                   icon: Icons.access_time,
//                   type: ButtonType.secondary,
//                   isIconRight: true,
//                 ),
//                 SizedBox(height: 16),
//                 CustomButton(
//                   label: 'Account',
//                   icon: Icons.dashboard,
//                   type: ButtonType.disabled,
//                   isIconRight: true,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class CustomButton extends StatelessWidget {
//   final String label;
//   final IconData icon;
//   final bool isIconRight;
//   final ButtonType type;

//   const CustomButton({
//     super.key,
//     required this.label,
//     required this.icon,
//     this.isIconRight = false,
//     this.type = ButtonType.primary,
//   });

//   Color _getButtonColor() {
//     switch (type) {
//       case ButtonType.primary:
//         return Colors.blue;
//       case ButtonType.secondary:
//         return Colors.green;
//       case ButtonType.disabled:
//         return Colors.grey;
//     }
//   }

//   Widget _buildButtonContent() {
//     final iconWidget = Icon(
//       icon,
//       color: Colors.white,
//       size: 24,
//     );

//     final labelWidget = Text(
//       label,
//       style: const TextStyle(
//         color: Colors.white,
//         fontSize: 16,
//         fontWeight: FontWeight.w500,
//       ),
//     );

//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       mainAxisSize: MainAxisSize.min,
//       children: isIconRight
//           ? [labelWidget, const SizedBox(width: 8), iconWidget]
//           : [iconWidget, const SizedBox(width: 8), labelWidget],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: double.infinity,
//       height: 48,
//       child: ElevatedButton(
//         onPressed: type == ButtonType.disabled ? null : () {},
//         style: ElevatedButton.styleFrom(
//           backgroundColor: _getButtonColor(),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(24),
//           ),
//           elevation: 2,
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//         ),
//         child: _buildButtonContent(),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[300],
        body: Column(),
      ),
    ),
  );
}
