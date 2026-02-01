import '../models/excuse.dart';

// Toate scuzele posibile pe care jocul le poate debloca
List<Excuse> allPossibleExcuses = [
  // --- SCUZELE NOI INTERACTIVE ---
  Excuse(
    text: "Sunt plecat pe o altă planetă până joi. Nu am semnal la interfon.",
    imagePath: "assets/images/alien.png",
    actionText: "Vezi condiții de călătorie NASA",
    url: "https://www.nasa.gov",
  ),
  Excuse(
    text: "Am decis să devin degustător profesionist de pizza. E o vocație.",
    imagePath: "assets/images/pizza.png",
    actionText: "Comandă consolare (Glovo)",
    url: "https://www.glovoapp.com",
  ),
  Excuse(
    text: "Trebuie să fug în lume imediat, am fost descoperit că lenevesc.",
    imagePath: "assets/images/vacation.png",
    actionText: "Caută bilet de evadare (eTrip)",
    url: "https://www.etrip.ro",
  ),
  
  // --- SCUZELE CLASICE (Adaptate) ---
  Excuse(
    text: "Pisica mea scrie un roman și are nevoie de laptop pentru editare.",
    imagePath: "assets/images/cat.png",
    actionText: "Cumpără jucării pentru pisici",
    url: "https://www.emag.ro/search/jucarii+pisici",
  ),
  Excuse(
    text: "Sunt blocat într-o buclă temporală unde e mereu duminică dimineața.",
    imagePath: "assets/images/dream.png",
    actionText: "Vezi cât e ceasul în lume",
    url: "https://www.timeanddate.com",
  ),
  Excuse(
    text: "Gravitația este inexplicabil de mare în zona canapelei mele astăzi.",
    imagePath: "assets/images/gravity.png",
    actionText: "Citește despre gravitație",
    url: "https://ro.wikipedia.org/wiki/Gravitație",
  ),
];

// Această listă va fi populată pe parcurs ce utilizatorul "prinde" butonul în HomeScreen
List<Excuse> unlockedExcuses = [];