import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';

class CustomSelectionDialog extends StatefulWidget {
  final List<CountryCode> elements;
  final List<CountryCode> favoriteElements;
  final bool? showCountryOnly;
  final WidgetBuilder? emptySearchBuilder;
  final InputDecoration? searchDecoration;
  final TextStyle? searchStyle;
  final TextStyle? textStyle;
  final BoxDecoration? boxDecoration;
  final bool? showFlag;
  final double? flagWidth;
  final Size? size;
  final Color? backgroundColor;
  final Color? barrierColor;
  final bool? hideSearch;
  final Icon? closeIcon;
  final Decoration? flagDecoration;
  final bool? hideHeaderText;

  const CustomSelectionDialog(
    this.elements,
    this.favoriteElements, {
    super.key,
    this.showCountryOnly,
    this.emptySearchBuilder,
    this.searchDecoration,
    this.searchStyle,
    this.textStyle,
    this.boxDecoration,
    this.showFlag,
    this.flagWidth,
    this.size,
    this.backgroundColor,
    this.barrierColor,
    this.hideSearch,
    this.closeIcon,
    this.flagDecoration,
    this.hideHeaderText = false,
  });

  @override
  State<CustomSelectionDialog> createState() => _CustomSelectionDialogState();
}

class _CustomSelectionDialogState extends State<CustomSelectionDialog> {
  List<CountryCode> filteredElements = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredElements = widget.elements;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _filterElements(String query) {
    setState(() {
      filteredElements = widget.elements.where((element) {
        final name = element.name?.toLowerCase() ?? '';
        final code = element.code?.toLowerCase() ?? '';
        final dialCode = element.dialCode?.toLowerCase() ?? '';
        final searchQuery = query.toLowerCase();
        
        return name.contains(searchQuery) || 
               code.contains(searchQuery) || 
               dialCode.contains(searchQuery);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.size?.width ?? 400,
      height: widget.size?.height ?? 500,
      decoration: widget.boxDecoration ?? BoxDecoration(
        color: widget.backgroundColor ?? Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Header
          if (!widget.hideHeaderText!)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withOpacity(0.1),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Select Country',
                      style: widget.textStyle ?? Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  IconButton(
                    icon: widget.closeIcon ?? const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),

          // Search field
          if (!widget.hideSearch!)
            Container(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: searchController,
                decoration: widget.searchDecoration ?? InputDecoration(
                  hintText: 'Search country...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                style: widget.searchStyle,
                onChanged: _filterElements,
              ),
            ),

          // Country list
          Expanded(
            child: ListView.builder(
              itemCount: filteredElements.length,
              itemBuilder: (context, index) {
                final country = filteredElements[index];
                return ListTile(
                  leading: widget.showFlag!
                      ? Container(
                          width: widget.flagWidth ?? 32,
                          height: widget.flagWidth ?? 32,
                          decoration: widget.flagDecoration,
                          child: Image.asset(
                            country.flagUri!,
                            package: 'country_code_picker',
                            width: widget.flagWidth,
                            height: widget.flagWidth,
                          ),
                        )
                      : null,
                  title: Text(
                    widget.showCountryOnly!
                        ? country.toCountryStringOnly()
                        : country.toString(),
                    style: widget.textStyle ?? Theme.of(context).textTheme.bodyLarge,
                  ),
                  onTap: () => Navigator.of(context).pop(country),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
