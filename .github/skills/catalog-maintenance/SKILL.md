---
name: catalog-maintenance
description: "Maintain the Microverse catalog species data, availability dots, Hebrew summary text, previews, and validation. Use whenever species or catalog entries/images are added, changed, removed, or availability is updated."
---

# Catalog Maintenance

Use this skill for every species catalog update in this workspace.

## Required workflow

1. Inspect the current `species.json` and preserve all existing entries and fields.
2. Add or change only the requested species, image, availability, description, care text, or guide fields.
3. If marking any entry unavailable, set `availability` to `"Not Available"`. The existing renderer automatically adds the orange dot for unavailable species, so do not replace or remove that behavior.
4. In the final summary, list the Hebrew `description` and/or `care` text added or changed. Prefix it clearly so the user can review or revise it.
5. Validate JSON and every local image/manual path.
6. Open or refresh the website preview at `http://localhost:8000` after finishing. Restart the local server if it is unavailable.
7. Do not commit or push unless explicitly requested.

## Safety rules

- Do not rewrite unrelated species objects.
- Do not remove entries unless explicitly requested.
- Keep the first image in a species `images` array as the main/card image.
- Preserve valid JSON encoding and Hebrew text.
- If an image is missing, report it instead of guessing or deleting the reference.
