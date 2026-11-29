import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart'; // Importez intl pour la fonction initializeDateFormatting
import 'package:intl/date_symbol_data_local.dart'; // Importez pour la fonction initializeDateFormatting

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('fr_FR', null); // Initialisez la localisation
  runApp(const AbsenceTrackerApp());
}

class AbsenceTrackerApp extends StatelessWidget {
  const AbsenceTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Suivi des absences',
      theme: ThemeData(
        primaryColor: Colors.blue[900],
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Colors.grey),
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.robotoTextTheme(),
      ),
      debugShowCheckedModeBanner: false,
      home: const AbsencePage(),
    );
  }
}

class AbsencePage extends StatefulWidget {
  const AbsencePage({super.key});

  @override
  _AbsencePageState createState() => _AbsencePageState();
}

class _AbsencePageState extends State<AbsencePage> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();
  List<DateTime> _absences = [];

  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  String _startPeriod = 'Matin';
  String _endPeriod = 'Après-midi';
  String? _selectedType; // Variable pour stocker le type d'absence sélectionné

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes absences'),
        centerTitle: true,
        backgroundColor: Colors.blue[900],
      ),
      body: Column(
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TableCalendar(
                    locale: 'fr_FR',
                    firstDay: DateTime.utc(2022, 1, 1),
                    lastDay: DateTime.utc(2030, 12, 31),
                    focusedDay: _focusedDay,
                    calendarFormat: _calendarFormat,
                    selectedDayPredicate: (day) {
                      return isSameDay(_selectedDay, day);
                    },
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        _selectedDay = selectedDay;
                        _focusedDay = focusedDay;
                      });
                    },
                    onFormatChanged: (format) {
                      if (_calendarFormat != format) {
                        setState(() {
                          _calendarFormat = format;
                        });
                      }
                    },
                    calendarBuilders: CalendarBuilders(
                      defaultBuilder: (context, day, focusedDay) {
                        for (DateTime d in _absences) {
                          if (isSameDay(day, d)) {
                            return Container(
                              margin: const EdgeInsets.all(4.0),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.red[300],
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Text(
                                '${day.day}',
                                style: const TextStyle(color: Colors.white),
                              ),
                            );
                          }
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Demander un congé'),
                          backgroundColor: Colors
                              .white, // Changer la couleur de fond en blanc
                          content: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Menu déroulant pour le type d'absence
                                DropdownButtonFormField<String>(
                                  value: _selectedType,
                                  hint: const Text("Type d'absence"),
                                  items: const [
                                    DropdownMenuItem(
                                      value: 'Congé payé',
                                      child: Text('Congé payé'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'Congé non payé',
                                      child: Text('Congé non payé'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'Maladie',
                                      child: Text('Maladie'),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedType = value;
                                    });
                                  },
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                // Conteneur avec bordure pour le champ de texte de la date de début
                                Container(
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: Colors.blue[900]!),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: TextField(
                                    controller: _startDateController,
                                    decoration: const InputDecoration(
                                      labelText: 'Date de début (jj/mm/aaaa)',
                                      border: InputBorder.none,
                                    ),
                                    keyboardType: TextInputType.datetime,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    const Text('Matin'),
                                    Radio<String>(
                                      value: 'Matin',
                                      groupValue: _startPeriod,
                                      onChanged: (value) {
                                        setState(() {
                                          _startPeriod = value!;
                                        });
                                      },
                                    ),
                                    const Text('Après-midi'),
                                    Radio<String>(
                                      value: 'Après-midi',
                                      groupValue: _startPeriod,
                                      onChanged: (value) {
                                        setState(() {
                                          _startPeriod = value!;
                                        });
                                      },
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                // Conteneur avec bordure pour le champ de texte de la date de fin
                                Container(
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: Colors.blue[900]!),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: TextField(
                                    controller: _endDateController,
                                    decoration: const InputDecoration(
                                      labelText: 'Date de fin (jj/mm/aaaa)',
                                      border: InputBorder.none,
                                    ),
                                    keyboardType: TextInputType.datetime,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    const Text('Matin'),
                                    Radio<String>(
                                      value: 'Matin',
                                      groupValue: _endPeriod,
                                      onChanged: (value) {
                                        setState(() {
                                          _endPeriod = value!;
                                        });
                                      },
                                    ),
                                    const Text('Après-midi'),
                                    Radio<String>(
                                      value: 'Après-midi',
                                      groupValue: _endPeriod,
                                      onChanged: (value) {
                                        setState(() {
                                          _endPeriod = value!;
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          actions: [
                            ElevatedButton(
                              onPressed: () {
                                // Ajouter la logique pour soumettre la demande de congé
                                setState(() {
                                  _absences.add(DateTime.parse(
                                      _startDateController.text
                                          .split('/')
                                          .reversed
                                          .join('-')));
                                  // Ajoutez la logique pour gérer les absences multiples jours
                                });
                                Navigator.of(context).pop();
                              },
                              child: const Text('Envoyer la demande'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: const Text('Demander un congé'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[900],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
