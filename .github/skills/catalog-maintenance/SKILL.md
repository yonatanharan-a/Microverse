---
name: catalog-maintenance
description: "Maintain the Microverse catalog species data, visual orange dot marker, Hebrew summary text, previews, and validation. Use whenever species or catalog entries/images are added, changed, removed, or marked unavailable or coming soon."
---

# Catalog Maintenance

Use this skill for every species catalog update in this workspace.

## Required workflow

1. Inspect the current `species.json` and preserve all existing entries and fields.
2. Change only the requested species, image, status marker, description, care text, or guide fields.
3. When the user says a species is unavailable, not currently available, coming soon, or out of stock, set `availability` to `"Not Available"` or `"Coming Soon"` as appropriate.
4. Never add visible availability wording, status labels, badges, tooltips, or store/commercial language. The renderer displays only a small orange dot for `Not Available` and `Coming Soon` entries.
5. Never replace the orange dot or convert it into text.
6. Remove any requested status-related wording from `description`, `care`, and `notes` instead of rewriting it into an item description.
7. In the final summary, list only the Hebrew `description` and/or `care` text added or changed. Prefix it clearly so the user can review or revise it.
8. Validate JSON and every local image/manual path.
9. Open or refresh the website preview at `http://localhost:8000` after finishing. Restart the local server if it is unavailable.
10. Do not commit or push unless explicitly requested.

## Prohibited user-facing wording

Do not introduce or retain wording such as availability, available, unavailable, in stock, out of stock, store, shop, buy, purchase, sell, price, order, or Hebrew equivalents including זמינות, זמין, זמינה, זמינים, מכירה, לקנייה, חנות, מלאי, and מחיר.

## Safety rules

- Do not rewrite unrelated species objects.
- Do not remove entries unless explicitly requested.
- Keep the first image in a species `images` array as the main/card image.
- Preserve valid JSON encoding and Hebrew text.
- If an image is missing, report it instead of guessing or deleting the reference.
