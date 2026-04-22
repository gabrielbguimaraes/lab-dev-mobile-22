import 'package:ex2/screens/template_screen.dart';
import 'package:flutter/material.dart';

class Produto {
  final String nome;
  final double preco;
  final String descricao;
  final IconData icone;

  const Produto({
    required this.nome,
    required this.preco,
    required this.descricao,
    required this.icone,
  });
}

class Categoria {
  final String nome;
  final IconData icone;
  final List<Produto> produtos;

  const Categoria({
    required this.nome,
    required this.icone,
    required this.produtos,
  });
}

class CatalogoProdutosScreen extends StatefulWidget {
  const CatalogoProdutosScreen({super.key});

  @override
  State<CatalogoProdutosScreen> createState() => _CatalogoProdutosScreenState();
}

class _CatalogoProdutosScreenState extends State<CatalogoProdutosScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Categoria> _categorias = const [
    Categoria(
      nome: 'Eletrônicos',
      icone: Icons.devices,
      produtos: [
        Produto(
          nome: 'Smartphone Pro Max',
          preco: 4999.90,
          descricao: '6.7", 256GB, câmera tripla 108MP',
          icone: Icons.smartphone,
        ),
        Produto(
          nome: 'Notebook Gamer',
          preco: 7499.00,
          descricao: 'Intel i7, RTX 4060, 16GB RAM, 512GB SSD',
          icone: Icons.laptop,
        ),
        Produto(
          nome: 'Fone Bluetooth',
          preco: 599.90,
          descricao: 'Cancelamento de ruído ativo, 30h de bateria',
          icone: Icons.headphones,
        ),
        Produto(
          nome: 'Smart TV 55"',
          preco: 3199.00,
          descricao: '4K OLED, HDR10+, Android TV',
          icone: Icons.tv,
        ),
        Produto(
          nome: 'Tablet Ultra',
          preco: 2349.90,
          descricao: '10.9", 128GB, suporte a caneta digital',
          icone: Icons.tablet,
        ),
        Produto(
          nome: 'Smartwatch Series 9',
          preco: 1899.00,
          descricao: 'GPS, monitor cardíaco, 18h de bateria',
          icone: Icons.watch,
        ),
      ],
    ),
    Categoria(
      nome: 'Roupas',
      icone: Icons.checkroom,
      produtos: [
        Produto(
          nome: 'Jaqueta Corta-vento',
          preco: 249.90,
          descricao: 'Impermeável, capuz removível, tam. P ao GG',
          icone: Icons.dry_cleaning,
        ),
        Produto(
          nome: 'Camiseta Básica',
          preco: 59.90,
          descricao: '100% algodão, cores variadas, tam. PP ao XGG',
          icone: Icons.checkroom,
        ),
        Produto(
          nome: 'Calça Jeans Slim',
          preco: 189.90,
          descricao: 'Stretch, lavagem escura, tam. 36 ao 46',
          icone: Icons.straighten,
        ),
        Produto(
          nome: 'Tênis Esportivo',
          preco: 349.00,
          descricao: 'Solado em EVA, respirável, tam. 37 ao 44',
          icone: Icons.sports,
        ),
        Produto(
          nome: 'Vestido Floral',
          preco: 129.90,
          descricao: 'Tecido leve, estampa exclusiva, tam. P ao GG',
          icone: Icons.woman,
        ),
        Produto(
          nome: 'Moletom Comfort',
          preco: 179.90,
          descricao: 'Fleece interno, capuz, tam. P ao GGG',
          icone: Icons.dry_cleaning,
        ),
      ],
    ),
    Categoria(
      nome: 'Livros',
      icone: Icons.menu_book,
      produtos: [
        Produto(
          nome: 'O Poder do Hábito',
          preco: 49.90,
          descricao: 'Charles Duhigg — Autoajuda e comportamento',
          icone: Icons.auto_stories,
        ),
        Produto(
          nome: 'Clean Code',
          preco: 89.90,
          descricao: 'Robert C. Martin — Programação e boas práticas',
          icone: Icons.code,
        ),
        Produto(
          nome: 'Sapiens',
          preco: 54.90,
          descricao: 'Yuval Noah Harari — História da humanidade',
          icone: Icons.history_edu,
        ),
        Produto(
          nome: 'Dom Casmurro',
          preco: 29.90,
          descricao: 'Machado de Assis — Literatura brasileira clássica',
          icone: Icons.book,
        ),
        Produto(
          nome: 'O Senhor dos Anéis',
          preco: 119.90,
          descricao: 'J.R.R. Tolkien — Fantasia épica, edição box',
          icone: Icons.auto_stories,
        ),
        Produto(
          nome: 'Mindset',
          preco: 44.90,
          descricao: 'Carol S. Dweck — Psicologia do sucesso',
          icone: Icons.psychology,
        ),
      ],
    ),
    Categoria(
      nome: 'Esportes',
      icone: Icons.sports_soccer,
      produtos: [
        Produto(
          nome: 'Bicicleta MTB 29"',
          preco: 2799.00,
          descricao: '21 marchas, freio a disco, quadro alumínio',
          icone: Icons.directions_bike,
        ),
        Produto(
          nome: 'Raquete de Tênis',
          preco: 399.90,
          descricao: 'Grafite, 300g, encordoamento sintético',
          icone: Icons.sports_tennis,
        ),
        Produto(
          nome: 'Bola de Futebol',
          preco: 129.90,
          descricao: 'Couro sintético, tamanho 5, oficial',
          icone: Icons.sports_soccer,
        ),
        Produto(
          nome: 'Halteres 10kg (par)',
          preco: 189.00,
          descricao: 'Emborrachado, pegada anatômica',
          icone: Icons.fitness_center,
        ),
        Produto(
          nome: 'Tapete de Yoga',
          preco: 89.90,
          descricao: 'Antiderrapante, 6mm, alça para transporte',
          icone: Icons.self_improvement,
        ),
        Produto(
          nome: 'Mochila Trail 30L',
          preco: 299.00,
          descricao: 'Impermeável, frame interno, bolso hidratação',
          icone: Icons.backpack,
        ),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categorias.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _formatarPreco(double preco) {
    final partes = preco.toStringAsFixed(2).split('.');
    final inteiro = partes[0].replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]}.',
    );
    return 'R\$ $inteiro,${partes[1]}';
  }

  @override
  Widget build(BuildContext context) {
    return TemplateScreen(
      title: 'Catálogo de Produtos',
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: _categorias
                .map(
                  (c) => Tab(
                    icon: Icon(c.icone, size: 20),
                    text: c.nome,
                  ),
                )
                .toList(),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: _categorias.map((categoria) {
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: categoria.produtos.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final produto = categoria.produtos[index];

                    return Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(color: Colors.grey.shade200),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        leading: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            produto.icone,
                            color: Colors.blue.shade700,
                          ),
                        ),
                        title: Text(
                          produto.nome,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            produto.descricao,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                        trailing: Text(
                          _formatarPreco(produto.preco),
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}