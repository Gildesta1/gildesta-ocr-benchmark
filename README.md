# GILDESTA isolated handwriting benchmark

This repository contains only a standalone Apple Vision comparison script and
public sample references. It does not contain the GILDESTA application, private
recipes, user data, credentials, or model weights.

The manually dispatched workflow runs one standard macOS runner with a five-minute
job timeout. It downloads two public recipe-card scans and prints its JSON report
to the Actions log. It does not upload artifacts, create caches, deploy software,
or use paid OCR or cloud AI inference.

## Sample attribution

Handwritten cards by **SJW**, scans uploaded by Wikimedia Commons contributor
**Jengod**, licensed **CC BY-SA 4.0**:

- [Apple cake](https://commons.wikimedia.org/wiki/File:Apple_cake_recipe_card_-_Michigan_circa_1950.jpg)
- [Orange cake](https://commons.wikimedia.org/wiki/File:Orange_cake_-_Handwritten_2024-05-21_103943_page_1.jpg)
- [License](https://creativecommons.org/licenses/by-sa/4.0/)

The sample manifest's manual transcription is a derivative under CC BY-SA 4.0.
The Apple Cake reference is deliberately absent because its handwriting is
ambiguous. The Orange Cake reference has only one manual transcription and is
not independently adjudicated ground truth.

## Limits

These are scanned handwritten cards, not representative phone photographs.
macOS Vision results do not establish iPhone accuracy, performance, memory use,
or native app acceptance. Memory is cumulative whole-process peak RSS.
Vision scores are uncalibrated, not accuracy probabilities.

The script uses Apple's installed Vision framework under Apple's platform/SDK
terms. No license grant for GILDESTA application source is implied.
