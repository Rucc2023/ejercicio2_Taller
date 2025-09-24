import 'dart:io';

void main() {
  List<Map<String, dynamic>> productos = [];
  int numeroProductos = 3;

  for (int i = 0; i < numeroProductos; i++) {
    print('\n--- Producto ${i + 1} ---');
    stdout.write('Ingrese el nombre del producto: ');
    String nombre = stdin.readLineSync()!;
    
    stdout.write('Ingrese la existencia del producto: ');
    int existencia = int.parse(stdin.readLineSync()!);
    
    stdout.write('Ingrese el precio del producto: ');
    double precio = double.parse(stdin.readLineSync()!);
    
    Map<String, dynamic> producto = {
      'nombre': nombre,
      'existencia': existencia,
      'precio': precio,
    };
    
    productos.add(producto);
  }

  print('\n--- Lista de Productos ---');
  for (int i = 0; i < productos.length; i++) {
    print('Producto ${i + 1}:');
    print('  Nombre: ${productos[i]['nombre']}');
    print('  Existencia: ${productos[i]['existencia']}');
    print('  Precio: \$${productos[i]['precio'].toStringAsFixed(2)}');
  }
  double sumaPrecios = 0;
  int contador = 0;
  while (contador < productos.length) {
    sumaPrecios += productos[contador]['precio'];
    contador++;
  }
  
  double precioPromedio = sumaPrecios / productos.length;
  print('\nEl precio promedio de todos los productos es: \$${precioPromedio.toStringAsFixed(2)}');
  
  Map<String, dynamic> productoMasCaro = productos[0];
  for (var producto in productos) {
    if (producto['precio'] > productoMasCaro['precio']) {
      productoMasCaro = producto;
    }
  }
  
  print('\nEl producto más caro es:');
  print('  Nombre: ${productoMasCaro['nombre']}');
  print('  Precio: \$${productoMasCaro['precio'].toStringAsFixed(2)}');
}