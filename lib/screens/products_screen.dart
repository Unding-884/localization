import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';
import '../models/product.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  List<Product> getProducts() {
    return [
      Product(
        key: 'shirt',
        price: 250,
        addedDate: DateTime(2026, 2, 13),
      ),
      Product(
        key: 'shoes',
        price: 1500,
        addedDate: DateTime(2026, 2, 12),
      ),
    ];
  }

  String formatPrice(
      BuildContext context,
      double price,
      ) {
    final locale =
    Localizations.localeOf(context);

    String symbol;

    switch (locale.languageCode) {
      case 'uk':
        symbol = '₴';
        break;

      case 'pl':
        symbol = 'zł';
        break;

      case 'th':
        symbol = '฿';
        break;

      case 'nl':
        symbol = '€';
        break;

      default:
        symbol = '\$';
    }

    return NumberFormat.currency(
      locale: locale.toString(),
      symbol: symbol,
    ).format(price);
  }

  @override
  Widget build(BuildContext context) {
    final l10n =
    AppLocalizations.of(context)!;

    final products = getProducts();

    final locale =
    Localizations.localeOf(context)
        .toString();

    final totalPrice = products.fold(
      0.0,
          (sum, item) => sum + item.price,
    );

    return Scaffold(
      appBar: AppBar(
        title: AnimatedSwitcher(
          duration:
          const Duration(milliseconds: 500),

          child: Text(
            l10n.appTitle,
            key: ValueKey(locale),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: products.length,

                itemBuilder:
                    (context, index) {
                  final product =
                  products[index];

                  String title;

                  if (product.key ==
                      'shirt') {
                    title = l10n.shirt;
                  } else {
                    title = l10n.shoes;
                  }

                  return Card(
                    child: ListTile(
                      title: Text(title),

                      subtitle: Text(
                        l10n.addedDate(
                          DateFormat.yMMMMd(
                            locale,
                          ).format(
                            product.addedDate,
                          ),
                        ),
                      ),

                      trailing: Text(
                        formatPrice(
                          context,
                          product.price,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            Text(
              l10n.itemsCount(
                products.length,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "${l10n.sum}: ${formatPrice(context, totalPrice)}",
            ),
          ],
        ),
      ),
    );
  }
}