import 'dart:io';
class convertisseurRomain{
  valeur =[
    MapEntry(1000, "M")
    MapEntry(900, "CM")
    MapEntry(500, "D")
    MapEntry(400, "CD")
    MapEntry(100, "C")
    MapEntry(90, "XC")
    MapEntry(50, "L")
    MapEntry(40, "XL")
    MapEntry(10, "X")
    MapEntry(9, "IX")
    MapEntry(5, "V")
    MapEntry(4, "IV")
    MapEntry(1, "I")
  ];
  {
    if(nobre<=0||nombre>=5000){
      return"Erreur :Le nombre doit etre entre 1 et 4999.";
    }
    String resultat ="";
    for(var entry in valeurs){
      while(nombre>= entry.key){
        resultat+=entry.value;
        nombre-=entry.key;
      }
    }
    return resultat
  }
  {
    Map<string, int ={
      'I': 1;
      'V': 5;
      'X': 10;
      'L': 50;
      'C': 100;
      'D': 500;
      'M': 1000;
    }
    romain=romain.toUpperCase().trim();
    int total =0;
    int precedent =0;
    try{
      for(int i = romain.lenght-1;i>=0;i--){
        String char= romain[i];
        int actuel= dico[char]!;
        if(actuel<precedent){
          total-= actuel;
        }else{
          total+=actuel;
        }
        precedent=actuel;
      }
      return total;
    }catch(e){
      return-1;//caractere invalide
    }
  }
}
void main() {
  while(true){
    print("\nChoisissez une option: ");
    print("1. Arabe->Romain");
    print("2. Romain->Arabe");
    stdout.write("\nVotre choix : ");
    String? choix = stdin.readLineSync();
    if(choix=='1'){
      stdout.write("Entrez un nombre arabe : ");
      String? input = stdin.readLineSync();
      int? num = int.tryParse(input??"");
      if(num != null){
        print("Resultat : $
        {convertisseur Romain.arabeVersRomain(num)}");
      }else{
        print("Erreur : Veuillez entrer un nombre entier valide.");
      }
    }
    else if(choix== '2'){
       stdout.write("Entrez un nombre romain : ");
       String chaine = stdin.readLineSync();
       int res = convertisseurRomain.romainVersArabe(chaine?? " ");
       if(res != -1){
        print("Erreur : caracteres romains invalides.");
       } 
    }
  }
}
