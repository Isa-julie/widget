import 'package:flutter/material.dart';

void main() {
  runApp(const OverlayDemoApp());
}

class OverlayDemoApp extends StatelessWidget {
  const OverlayDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Overlay Widget Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const OverlayHomePage(),
    );
  }
}

class OverlayHomePage extends StatefulWidget {
  const OverlayHomePage({super.key});

  @override
  State<OverlayHomePage> createState() => _OverlayHomePageState();
}

class _OverlayHomePageState extends State<OverlayHomePage> {
  OverlayEntry? _currentOverlay;

  // Show an animated overlay with a dimmed backdrop
  void _showOverlay({
    required Widget Function(VoidCallback dismiss) contentBuilder,
  }) {
    _removeOverlay();

    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) => _AnimatedOverlayWrapper(
        onDismiss: () => _removeOverlay(),
        contentBuilder: contentBuilder,
      ),
    );

    Overlay.of(context).insert(entry);
    _currentOverlay = entry;
  }

  void _removeOverlay() {
    _currentOverlay?.remove();
    _currentOverlay = null;
  }

  // Info Card overlay
  void _showInfoOverlay() {
    _showOverlay(
      contentBuilder: (dismiss) => _OverlayCard(
        title: 'What is an Overlay?',
        body:
            'An Overlay is a stack of visual elements that float on top of other '
            'widgets. Flutter uses OverlayEntry objects to insert widgets into '
            'the overlay, making them appear above everything else on screen.\n\n'
            'This popup is itself an Overlay widget!',
        actions: [
          _OverlayAction(label: 'Got it!', onTap: dismiss, isPrimary: true),
        ],
      ),
    );
  }

  // Confirmation Popup overlay
  void _showConfirmationOverlay() {
    _showOverlay(
      contentBuilder: (dismiss) => _OverlayCard(
        title: 'Confirm Action',
        body:
            'Overlays are great for confirmation dialogs. They appear on top of '
            'all other content and can block interaction until the user responds.',
        actions: [
          _OverlayAction(label: 'Cancel', onTap: dismiss, isPrimary: false),
          _OverlayAction(label: 'Confirm', onTap: dismiss, isPrimary: true),
        ],
      ),
    );
  }

  // Success Card overlay
  void _showSuccessOverlay() {
    _showOverlay(
      contentBuilder: (dismiss) => _OverlayCard(
        title: 'Success!',
        body:
            'Overlays can also be used for success messages, toasts, and notifications. '
            'They layer on top of your app without navigating away from the current page.',
        actions: [
          _OverlayAction(label: 'Awesome!', onTap: dismiss, isPrimary: true),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        color: const Color(0xFFF5F5F5),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 48),
              const Text(
                'Overlay Widget',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Tap a button to see an overlay in action',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF777777),
                ),
              ),

              const Spacer(),


              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    _OverlayTriggerButton(
                      label: 'Info Overlay',
                      subtitle: 'Shows an informational popup',
                      onTap: _showInfoOverlay,
                    ),
                    const SizedBox(height: 16),
                    _OverlayTriggerButton(
                      label: 'Confirmation Overlay',
                      subtitle: 'Shows a confirm / cancel dialog',
                      onTap: _showConfirmationOverlay,
                    ),
                    const SizedBox(height: 16),
                    _OverlayTriggerButton(
                      label: 'Success Overlay',
                      subtitle: 'Shows a success notification',
                      onTap: _showSuccessOverlay,
                    ),
                  ],
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

// Animated Overlay Wrapper (backdrop + animation)

class _AnimatedOverlayWrapper extends StatefulWidget {
  final VoidCallback onDismiss;
  final Widget Function(VoidCallback dismiss) contentBuilder;

  const _AnimatedOverlayWrapper({
    required this.onDismiss,
    required this.contentBuilder,
  });

  @override
  State<_AnimatedOverlayWrapper> createState() =>
      _AnimatedOverlayWrapperState();
}

class _AnimatedOverlayWrapperState extends State<_AnimatedOverlayWrapper>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();
  }

  Future<void> _dismiss() async {
    await _controller.reverse();
    widget.onDismiss();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Material(
        color: Colors.transparent,
        child: Stack(
          children: [

            GestureDetector(
              onTap: _dismiss,
              child: Container(
                color: Colors.black.withValues(alpha: 0.5),
              ),
            ),


            Center(
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: widget.contentBuilder(_dismiss),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Overlay Card widget

class _OverlayAction {
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;
  const _OverlayAction({
    required this.label,
    required this.onTap,
    this.isPrimary = false,
  });
}

class _OverlayCard extends StatelessWidget {
  final String title;
  final String body;
  final List<_OverlayAction> actions;

  const _OverlayCard({
    required this.title,
    required this.body,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 32),
      constraints: const BoxConstraints(maxWidth: 400),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 40,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [



            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A40),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),


            Text(
              body,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Colors.grey.shade700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),


            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: actions.map((action) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: action.isPrimary
                      ? ElevatedButton(
                          onPressed: action.onTap,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6C63FF),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            action.label,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        )
                      : OutlinedButton(
                          onPressed: action.onTap,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.grey.shade700,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: BorderSide(color: Colors.grey.shade300),
                          ),
                          child: Text(
                            action.label,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// Trigger Button widget

class _OverlayTriggerButton extends StatelessWidget {
  final String label;
  final String subtitle;
  final VoidCallback onTap;

  const _OverlayTriggerButton({
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        splashColor: Colors.grey.withValues(alpha: 0.2),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF333333),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF999999),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
