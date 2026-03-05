// ===========================================
// IMPORT: Bring in Flutter's Material Design widgets
// Like borrowing tools from a friend
// ===========================================
import 'package:flutter/material.dart';
// ===========================================
// MAIN FUNCTION - Where the app starts
// Like the power button on your TV
// ===========================================
void main() {
// runApp = Flutter command to start the app
// MyApp() = Create our main widgetg
// const = This widget never changes
runApp(const MyApp());
}
// ===========================================
// MYAPP WIDGET - The root of our app
// StatelessWidget = This widget never changes (like your ID photo)
// ===========================================
class MyApp extends StatelessWidget {
// Constructor - creates the widget
const MyApp({super.key});
// build = This method creates the user interface
@override
Widget build(BuildContext context) {
// MaterialApp = Google-style wrapper for our entire app
return MaterialApp(
debugShowCheckedModeBanner: false,
// title = Name shown when switching between apps
title: 'With no scarfold',
// theme = Visual styling for the whole app
theme: ThemeData(
// primarySwatch = Main color scheme (like school uniform)
primarySwatch: Colors.blue,
),
// home = First screen users see when app opens
home: const MyHomePage(),
);
}
}
// ===========================================
// MYHOMEPAGE WIDGET - The main screen
// For now, it's a placeholder
// ===========================================
class MyHomePage extends StatelessWidget {
const MyHomePage({super.key});
@override
Widget build(BuildContext context) {
// Placeholder = Temporary widget that shows nothing
return const Placeholder();
}
}