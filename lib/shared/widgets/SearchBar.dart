import 'package:flutter/material.dart';

class ModernSearchBar extends StatefulWidget {
  final String hintText;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final VoidCallback? onFilterTap;
  final bool showFilter;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;

  const ModernSearchBar({
    super.key,
    this.hintText = 'Search dishes, restaurants',
    this.onChanged,
    this.onSubmitted,
    this.onFilterTap,
    this.showFilter = true,
    this.margin,
    this.padding,
  });

  @override
  State<ModernSearchBar> createState() => _ModernSearchBarState();
}

class _ModernSearchBarState extends State<ModernSearchBar>
    with SingleTickerProviderStateMixin {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.98,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: widget.margin ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSecondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),

              ),
              child: Row(
                children: [
                  // Search Icon
                  Padding(
                    padding: const EdgeInsets.only(left: 16, right: 12),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        Icons.search_rounded,
                        color: _isFocused
                            ? Theme.of(context).colorScheme.onSecondary
                            : Theme.of(context).colorScheme.onSecondary.withOpacity(0.5),
                        size: 24,
                      ),
                    ),
                  ),

                  // Search TextField
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      onChanged: widget.onChanged,
                      onSubmitted: widget.onSubmitted,
                      cursorColor: Theme.of(context).colorScheme.onSecondary,
                      onTap: () {
                        _animationController.forward().then((_) {
                          _animationController.reverse();
                        });
                      },
                      style: TextStyle(
                        fontSize: 16,
                        color: Theme.of(context).colorScheme.onSecondary,
                        fontWeight: FontWeight.w400,
                      ),
                      decoration: InputDecoration(
                        hintText: widget.hintText,
                        hintStyle: TextStyle(
                          color: Theme.of(context).colorScheme.onSecondary,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),

                  // Clear Button (appears when text is entered)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: _controller.text.isNotEmpty ? 40 : 0,
                    child: _controller.text.isNotEmpty
                        ? IconButton(
                      icon: Icon(
                        Icons.close_rounded,
                        color: Theme.of(context).colorScheme.onSecondary.withOpacity(0.5),
                        size: 20,
                      ),
                      onPressed: () {
                        _controller.clear();
                        widget.onChanged?.call('');
                        setState(() {});
                      },
                    )
                        : const SizedBox.shrink(),
                  ),

                  // Filter Button (optional)
                  if (widget.showFilter)
                    Container(
                      margin: const EdgeInsets.only(right: 8),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: widget.onFilterTap,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            child: Icon(
                              Icons.tune_rounded,
                              color: Theme.of(context).colorScheme.onSecondary.withOpacity(0.7),
                              size: 24,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Usage Example Widget
class SearchBarExample extends StatefulWidget {
  const SearchBarExample({super.key});

  @override
  State<SearchBarExample> createState() => _SearchBarExampleState();
}

class _SearchBarExampleState extends State<SearchBarExample> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Modern Search Bar
            ModernSearchBar(
              hintText: 'Search dishes, restaurants',
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              onSubmitted: (value) {
                // Handle search submission
                print('Search submitted: $value');
              },
              onFilterTap: () {
                // Handle filter tap
                print('Filter tapped');
              },
            ),

            // Search Results or Content
            Expanded(
              child: Center(
                child: _searchQuery.isEmpty
                    ? Text(
                  'Start typing to search...',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    fontSize: 16,
                  ),
                )
                    : Text(
                  'Searching for: "$_searchQuery"',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}