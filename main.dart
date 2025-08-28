import 'dart:ffi';
import 'dart:io';


void main(){
    adicionarNota(10.0);
    removerNota(5.0);
    medianota();
    menornota();
    maiornumero();
}

List<double> Notas = [8.5, 9.0, 7.2, 6.8, 5.0];


adicionarNota(double valor){
    print("Notas iniciais: $Notas");
    print("Valor está sendo inserido: $valor");
    Notas.add(valor);
    print("Notas após adição: $Notas");

}

removerNota(double valor1){

    if(Notas.contains(valor1)){
      Notas.remove(valor1);
      int v = Notas.length;
      print("Removido com sucesso o numero $valor1");
      print("Notas Finais dos Alunos: $Notas");
      print("Quantidade de Alunos:$v");
    }else{
      print("Não contém esse numero na lista!");
    }
  
}

medianota(){
    int x =0;
    double total = 0;

    while(x < Notas.length){
      total = total + Notas[x]; 
      x++;
    }
    double med = total / Notas.length; 

    print("Média da Turma:$med");
}

menornota(){
    int x =0;
    double menor = 0;
    
    List<double> lista2 = Notas;

    lista2.sort();
    menor = lista2[0];
    print("Menor Nota: $menor");

}

maiornumero(){
    double maior = 0;
    
    List<double> lista3 = Notas;

    lista3.sort();
    maior = lista3[lista3.length - 1];
    print('Maior Nota: $maior');

}
