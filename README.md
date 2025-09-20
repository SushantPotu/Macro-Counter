# Macro Counter (CDS Data)

Macro Counter is an iOS app built in SwiftUI that lets you:

* Browse **UNC Dining menu recipes** dynamically.
* View detailed **nutritional information** for each recipe.
* Add items to a **temporary storage macro tracker**.
* Track **Calories, Protein, Carbs, Fat** with progress bars against daily recommended values.
* See a breakdown of **all nutrients** (vitamins, minerals, sodium, fiber, etc.) with daily totals.

---

## Features

* **Dynamic menu fetch**: Recipes & IDs are pulled daily from the UNC Dining website.
* **Nutrient parser**: Scrapes HTML nutrition tables using [`SwiftSoup`](https://github.com/scinfu/SwiftSoup).
* **Tracker tab**: Select recipes, view nutrients, and add them to your daily intake.
* **Totals tab**: Progress bars for key macros + a scrollable list of all nutrients.
* **Daily Values**: Uses FDA-recommended daily nutrient targets (2,000 kcal diet).

---

## Requirements

* Xcode 14+ (Swift 5.7+)
* iOS 15.0+ target
* Internet connection (fetches live menu data)

---

## Dependencies

This app uses [Swift Package Manager (SPM)](https://swift.org/package-manager).

### External Libraries

* [`SwiftSoup`](https://github.com/scinfu/SwiftSoup) → HTML parsing

Make sure `SwiftSoup` is added to your **iOS app target** (`Macro Counter`) under:

* **General → Frameworks, Libraries & Embedded Content**
* **Build Phases → Link Binary With Libraries**

If you see **“No such module 'SwiftSoup'”**, remove and re-add the package:
`File → Add Packages… → https://github.com/scinfu/SwiftSoup`

---

## Getting Started

1. Clone this repo:

   ```bash
   git clone https://github.com/YOUR_USERNAME/macro-counter.git
   cd macro-counter
   ```
2. Open the project in Xcode:

   ```bash
   open "Macro Counter.xcodeproj"
   ```
3. Ensure SwiftSoup is resolved:

   * `File → Packages → Reset Package Caches`
   * `File → Packages → Update to Latest Package Versions`
4. Build & run on iOS Simulator or device.

---

## Recommended Daily Values

The app compares totals against the FDA Daily Reccomended Values (2000 kcal diet):

* Calories: 2000 kcal
* Protein: 50 g
* Total Carbohydrate: 275 g
* Total Fat: 78 g
* Saturated Fat: 20 g
* Cholesterol: 300 mg
* Sodium: 2300 mg
* Dietary Fiber: 28 g
* Sugars (added): 50 g
* Vitamin D: 20 mcg (800 IU)
* Calcium: 1300 mg
* Iron: 18 mg
* Potassium: 4700 mg
* Vitamin A: 900 mcg RAE
* Vitamin C: 90 mg

---

## Navigation

* **Tracker Tab** → Pick recipes, view nutrients, and add to daily totals.
* **Totals Tab** → See all nutrients + progress bars for major macros.

---

## Troubleshooting

* **`No such module 'SwiftSoup'`** → Make sure the package is linked to your **iOS app target**, not just tests.
* **`_AtomicsShims` error** → Reset package caches and clean build folder.
