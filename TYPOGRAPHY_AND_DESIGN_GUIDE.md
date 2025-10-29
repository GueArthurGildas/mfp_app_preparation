# Typography & Design Guide - Modern Beautiful Styling

## 🎨 Overview

The app has been completely redesigned with modern, professional typography and a beautiful color scheme featuring:
- **Poppins** font for headlines and titles (modern, bold, friendly)
- **Inter** font for body text (clean, readable, professional)
- **Côte d'Ivoire color theme** with orange (#F77F00) and green (#0B7A3B)
- **Professional spacing** and consistent design system

---

## 📝 Typography Hierarchy

### Display Styles (Largest)
Used for main titles and attention-grabbing content.

```dart
// Display Large (32pt, Bold)
Text('Main Title', style: AppTypography.displayLarge)

// Display Medium (28pt, Bold)
Text('Section Title', style: AppTypography.displayMedium)

// Display Small (24pt, Bold)
Text('Subsection', style: AppTypography.displaySmall)
```

**Font:** Poppins
**Font Weight:** Bold (700)
**Line Height:** 1.2-1.3
**Letter Spacing:** -0.5 to 0

---

### Headline Styles (Large)
For section headers and important text.

```dart
// Headline Large (22pt, Bold)
Text('Section Header', style: AppTypography.headlineLarge)

// Headline Medium (20pt, Semi-bold)
Text('Card Title', style: AppTypography.headlineMedium)

// Headline Small (18pt, Semi-bold)
Text('Item Title', style: AppTypography.headlineSmall)
```

**Font:** Poppins
**Font Weight:** Semi-bold (600) or Bold (700)
**Line Height:** 1.4
**Letter Spacing:** 0.1 to 0

---

### Title Styles
For smaller titles and labels.

```dart
// Title Large (18pt, Semi-bold)
Text('Card Title', style: AppTypography.titleLarge)

// Title Medium (16pt, Semi-bold)
Text('List Item Title', style: AppTypography.titleMedium)

// Title Small (14pt, Semi-bold)
Text('Small Title', style: AppTypography.titleSmall)
```

**Font:** Inter
**Font Weight:** Semi-bold (600)
**Line Height:** 1.4-1.5
**Letter Spacing:** 0 to 0.15

---

### Body Styles (Main Text)
For paragraphs, descriptions, and body content.

```dart
// Body Large (16pt, Regular)
Text('Main paragraph text', style: AppTypography.bodyLarge)

// Body Medium (14pt, Regular)
Text('Description text', style: AppTypography.bodyMedium)

// Body Small (12pt, Regular)
Text('Helper text', style: AppTypography.bodySmall)
```

**Font:** Inter
**Font Weight:** Regular (400)
**Line Height:** 1.5
**Letter Spacing:** 0.25 to 0.5
**Color:** Text Secondary (#757575) or lighter

---

### Label Styles (Buttons, Tags, Badges)
For interactive elements and small labels.

```dart
// Label Large (14pt, Semi-bold)
Text('Button Label', style: AppTypography.labelLarge)

// Label Medium (12pt, Semi-bold)
Text('Badge', style: AppTypography.labelMedium)

// Label Small (11pt, Semi-bold)
Text('Tag', style: AppTypography.labelSmall)
```

**Font:** Inter
**Font Weight:** Semi-bold (600)
**Letter Spacing:** 0.1 to 0.5
**Color:** Often paired with colored backgrounds

---

## 🎨 Color System

### Primary Colors (Main Brand)

```dart
// Primary Orange - Main action color
AppColors.primaryOrange       // #F77F00 (Main)
AppColors.primaryOrangeDark   // #D46C00 (Dark variant)
AppColors.primaryOrangeLight  // #FFE8CC (Light tint)
```

**Usage:**
- Primary action buttons
- Active states
- Links and highlights
- Key metrics display (Success Rate)

### Secondary Colors

```dart
// Secondary Green - Supporting color
AppColors.secondaryGreen      // #0B7A3B (Main)
AppColors.secondaryGreenDark  // #065A2B (Dark variant)
AppColors.secondaryGreenLight // #E8F5E9 (Light tint)
```

**Usage:**
- Secondary buttons
- Supporting information
- Secondary metrics (Documents)
- Success states

### Neutral Colors

```dart
AppColors.white         // #FFFFFF (Backgrounds, cards)
AppColors.nearWhite     // #FAFAFA (Subtle backgrounds)
AppColors.lightGrey     // #F5F5F5 (Input backgrounds)
AppColors.grey200       // #EEEEEE (Dividers)
AppColors.grey300       // #E0E0E0 (Borders)
AppColors.grey400       // #BDBDBD (Disabled text)
AppColors.grey500       // #9E9E9E (Secondary text)
AppColors.grey600       // #757575 (Secondary text - darker)
AppColors.grey700       // #616161 (Dark text)
AppColors.grey800       // #424242 (Very dark)
AppColors.grey900       // #212121 (Darkest - primary text)
```

### Text Colors

```dart
AppColors.textPrimary    // #212121 (Main text)
AppColors.textSecondary  // #757575 (Secondary text)
AppColors.textTertiary   // #9E9E9E (Tertiary text)
```

### Accent Colors

```dart
AppColors.successGreen   // #4CAF50 (Success states)
AppColors.warningAmber   // #FFC107 (Warning states)
AppColors.errorRed       // #E53935 (Error states)
AppColors.infoBlue       // #2196F3 (Info states)
```

---

## 🎯 Using the Theme System

### Global Theme (main.dart)

```dart
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

MaterialApp(
  title: 'My App',
  theme: AppTheme.lightTheme,  // ← Use the theme
  home: const MyScreen(),
)
```

### In Widgets

```dart
import '../theme/app_theme.dart';

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Use typography
        Text('Title', style: AppTypography.headlineMedium),

        // Use colors
        Container(
          color: AppColors.primaryOrange,
          child: Text('Content', style: AppTypography.bodyMedium),
        ),

        // Use spacing
        SizedBox(height: AppTheme.spacing16),

        // Use shadow
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            boxShadow: AppTheme.shadowMedium,
          ),
        ),

        // Use border radius
        ClipRRect(
          borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
          child: Image.asset('image.png'),
        ),
      ],
    );
  }
}
```

---

## 🎨 Component Styling Examples

### Buttons

**Primary Button (Orange)**
```dart
ElevatedButton(
  onPressed: () {},
  child: Text('Action', style: AppTypography.labelLarge),
)
// Automatically styled with AppTheme.lightTheme
```

**Outlined Button**
```dart
OutlinedButton(
  onPressed: () {},
  child: Text('Secondary', style: AppTypography.labelLarge),
)
```

**Text Button**
```dart
TextButton(
  onPressed: () {},
  child: Text('Link', style: AppTypography.labelLarge),
)
```

### Cards

```dart
Container(
  decoration: BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
    boxShadow: AppTheme.shadowMedium,
    border: Border.all(color: AppColors.grey200),
  ),
  padding: const EdgeInsets.all(AppTheme.spacing16),
  child: Text('Content', style: AppTypography.bodyMedium),
)
```

### Input Fields

```dart
TextField(
  decoration: InputDecoration(
    labelText: 'Input',
    hintText: 'Placeholder',
  ),
  // Automatically styled with AppTheme.lightTheme
)
```

### Chips/Tags

```dart
Chip(
  label: Text('Tag', style: AppTypography.labelSmall),
  backgroundColor: AppColors.primaryOrangeLight,
)
```

---

## 📏 Spacing System

All spacing uses consistent constants:

```dart
AppTheme.spacing2    // 2pt - Tiny gaps
AppTheme.spacing4    // 4pt - Extra small
AppTheme.spacing8    // 8pt - Small
AppTheme.spacing12   // 12pt - Medium small
AppTheme.spacing14   // 14pt - Custom
AppTheme.spacing16   // 16pt - Medium (most common)
AppTheme.spacing20   // 20pt - Large
AppTheme.spacing24   // 24pt - Extra large
AppTheme.spacing32   // 32pt - Very large
AppTheme.spacing40   // 40pt - Huge
```

**Usage:**
```dart
// Padding
Padding(padding: const EdgeInsets.all(AppTheme.spacing16), child: widget)

// Gaps
SizedBox(height: AppTheme.spacing12)
SizedBox(width: AppTheme.spacing16)

// In constants
const EdgeInsets.symmetric(
  horizontal: AppTheme.spacing16,
  vertical: AppTheme.spacing12,
)
```

---

## 📐 Border Radius System

Rounded corners for modern appearance:

```dart
AppTheme.radiusSmall   // 8pt - Small
AppTheme.radiusMedium  // 12pt - Medium (buttons, inputs)
AppTheme.radiusLarge   // 16pt - Large (cards)
AppTheme.radiusXL      // 20pt - Extra large
AppTheme.radiusXXL     // 24pt - Huge
```

**Usage:**
```dart
BorderRadius.circular(AppTheme.radiusLarge)

BorderRadius.only(
  topLeft: Radius.circular(AppTheme.radiusLarge),
  topRight: Radius.circular(AppTheme.radiusLarge),
)
```

---

## 🌙 Shadow System

Professional shadows for depth:

```dart
AppTheme.shadowSmall   // Subtle (elevation 1)
AppTheme.shadowMedium  // Normal (elevation 4)
AppTheme.shadowLarge   // Strong (elevation 8)
```

**Usage:**
```dart
BoxDecoration(
  boxShadow: AppTheme.shadowMedium,
)
```

---

## 📱 Responsive Typography

Typography automatically scales with text size settings:

```dart
// All text is automatically responsive
Text('Hello', style: AppTypography.headlineLarge)

// Respects user text scaling preferences
// Accessible on all device sizes
```

---

## 🎯 Best Practices

### DO ✅

```dart
// Use typography system consistently
Text('Title', style: AppTypography.headlineMedium)

// Use color constants
Container(color: AppColors.primaryOrange)

// Use spacing constants
SizedBox(height: AppTheme.spacing16)

// Use theme for all components
Theme.of(context).textTheme.bodyMedium

// Combine styles for variations
Text('Text', style: AppTypography.bodyMedium.copyWith(
  color: AppColors.primaryOrange,
  fontWeight: FontWeight.bold,
))
```

### DON'T ❌

```dart
// Don't hardcode sizes
Text('Title', style: TextStyle(fontSize: 20)) // ❌

// Don't hardcode colors
Container(color: Color(0xFFFF9800)) // ❌

// Don't use magic numbers for spacing
SizedBox(height: 16) // ❌

// Don't mix font families
Text('Text', style: TextStyle(fontFamily: 'RandomFont')) // ❌
```

---

## 🎨 Design Tokens Summary

| Type | Value | Usage |
|------|-------|-------|
| **Primary Font** | Poppins | Headlines, titles |
| **Body Font** | Inter | Body text, labels |
| **Primary Color** | #F77F00 | Actions, highlights |
| **Secondary Color** | #0B7A3B | Supporting elements |
| **Text Primary** | #212121 | Main text |
| **Text Secondary** | #757575 | Secondary text |
| **Background** | #FFFFFF | Surfaces |
| **Border Radius** | 16pt | Cards (main) |
| **Spacing** | 16pt | Horizontal padding |
| **Shadow** | shadowMedium | Card elevation |

---

## 🚀 Quick Start Example

```dart
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

class BeautifulCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      // Colors
      color: AppColors.white,
      // Radius
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
        boxShadow: AppTheme.shadowMedium,
      ),
      // Spacing
      padding: const EdgeInsets.all(AppTheme.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'Beautiful Title',
            style: AppTypography.headlineMedium.copyWith(
              color: AppColors.primaryOrange,
            ),
          ),
          // Spacing
          SizedBox(height: AppTheme.spacing12),
          // Body text
          Text(
            'This is beautiful body text using modern typography.',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          // Spacing
          SizedBox(height: AppTheme.spacing16),
          // Button
          ElevatedButton(
            onPressed: () {},
            child: Text('Action', style: AppTypography.labelLarge),
          ),
        ],
      ),
    );
  }
}
```

---

## 📚 Files Reference

- **`lib/theme/app_theme.dart`** - Complete theme configuration
- **`lib/main.dart`** - Uses AppTheme.lightTheme
- **`lib/widgets/dashboard_widgets.dart`** - Example widget implementations
- **`lib/screens/dashboard_screen.dart`** - Screen using typography

---

## ✨ Summary

The app now has:

✅ **Modern typography** - Poppins + Inter
✅ **Professional colors** - Orange & Green theme
✅ **Consistent spacing** - 16pt based system
✅ **Beautiful shadows** - For depth and hierarchy
✅ **Responsive design** - Scales on all devices
✅ **Accessible** - High contrast, readable text
✅ **Maintainable** - Centralized design tokens

Simply use `AppTypography`, `AppColors`, and `AppTheme` constants throughout your app for consistency!
