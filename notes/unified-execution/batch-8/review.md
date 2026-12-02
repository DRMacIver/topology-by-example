# Eighth-batch verification

The four independent mathematics/source/exposition reviews pass. Canonical
validation, prose lint, links and generated checks pass. The full Python suite
includes source/content checks, generators and strict/draft site publishing.

- clean-build: 247.611 seconds, exit 0.
- lint: 21.568 seconds, exit 0.

The original full Python run had 725 passes and two presentation failures.
The theorem count is now formatted with a thousands separator, and joint
consistency citations are in a References section. The affected site-data rerun passed 38 tests; its remaining navigation
assertion expected the old count formatting. After updating that assertion,
the focused navigation rerun passes too. Unchanged mathematical
inputs retain the clean Lean verification; the full suite was not repeated.

These timings include concurrent Lean/Python work and are not isolated
benchmarks. Mathlib caches were preserved; only this library was cleaned.
The study projection remains unchanged, so no large certificate rebuild was
performed. CI is checked asynchronously after publication.

This note was written by Codex (OpenAI's AI model), working under the direction
of David R. MacIver, who reviews it and is responsible for it.
