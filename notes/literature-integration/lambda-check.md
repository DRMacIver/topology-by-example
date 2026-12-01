# Λ: separate exposition and declaration audit

The staged entry has 12 direct value pages, 13 result pages and four supporting general theorem pages. This audit was performed after drafting the prose, separately from the implementation and writing pass. It does not certify promotion or the full integration gates.

## Definition and direct profile

The displayed deletion uses the closure of the natural-number image in βℝ, exactly as the subtype defining `GillmanJerisonLambda`. The real inclusion preserves the usual topology and its range is dense. The description links to proofs of each claimed property. Its stronger cardinality wording is supported by `two_power_continuum_le_mk`, not inferred solely from the false continuum-equality value.

The 12 direct records have the correct polarity and declaration or instance. The countable-paracompactness proof uses complete regularity and pseudocompactness, and refutes countable compactness through the closed discrete naturals. The countable-metacompactness proof instead uses the closed retained remainder and compact intervals; it does not infer countable paracompactness. The path proof uses sequential closedness only after pulling back to the sequential interval. The local-connectedness proof uses compact interval images and excludes both endpoints before applying connectedness.

The pseudocompactness argument chooses nonnatural real points by density and continuity. Its sequence-range closedness follows from absence of convergent subsequences with increasing indices. The disjoint-hulls theorem is applied to closed subsets of the normal real line. The first-countability obstruction uses an embedding, not merely an injection, and compactness of βℕ. The nonconstant real interval path directly refutes total path disconnectedness.

## Result statements

- `natural-hull`: the homeomorphism has domain the ultrafilter model of βℕ and codomain the closed natural hull.
- `compactification`: the declaration is an actual homeomorphism βΛ to βℝ. Compatibility with the ambient inclusion is stated separately and names the equation proving it.
- `closed-naturals`: the closed embedding uses the discrete topology on ℕ.
- `bounded-extension`: arbitrary bounded real functions on the discrete ℕ are continuous; the stated bound is the supremum norm appearing in the declaration.
- `interval-extension`: the codomain is exactly [0,1], needed for the positivity argument on the non-zero-set page.
- `unbounded-extension-obstruction`: the only specified function is n ↦ n, matching the theorem; general failure of C-embeddedness follows from this witness.
- `natural-gdelta` and `natural-not-zero-set`: the claims concern the natural-number image in Λ. The reciprocal denominator is positive both off that image and on it.
- `remainder-zero-set`: the zero-set equality is in Λ. The preliminary compact Gδ argument is in βℝ.
- `remainder-density`: the closure is in βℝ, not in Λ. The proof's smaller neighbourhood is chosen before taking the compact hull.
- `retained-beta-n`: reflection sends n to −n−1. Its extension is injective because it is an involution; compactness yields the closed embedding.
- `remainder-countable-compactness`: compact closures containing sequences provide cluster points; no convergent-subsequence claim is made.

## General theorem statements

The locally finite family result counts nonempty indices, including multiplicities, exactly as its Lean statement. Its completely regular and pseudocompact hypotheses are retained. The countable-paracompactness consequence has all three required hypotheses. The closed-cover theorem needs neither separation assumptions nor an increasing cover, and neither is added in the statement. The disjoint-hulls theorem uses normality alone and calls the canonical map a map, avoiding an unsupported embedding assertion for a general normal space.

All prose is original. Checked Gillman–Jerison locators are retained in record metadata. The separate research note identifies Nyikos's preliminary draft as a source for the closed-cover observation; its bibliographic treatment can be settled before promotion. No claim of novelty is made. The staged result links and generated declaration checks must be rechecked after promotion and module relocation.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.

## Completed Λ integration

Gillman–Jerison’s Λ is integrated in the task worktree with all 57 main properties settled from 12 direct values, 13 result pages and four supporting theorem pages. Its signature differs from all 222 preceding spaces under CH and under its negation. Twenty Lean modules were promoted. The separate exposition audit passed. The clean warning-free Lean build, full lint, content validation, both generator checks, all 658 Python tests and strict site build passed. The site has 1,597 pages; all 515 local links across the new space and four theorem pages resolve, including 30 Lean proof links. The database has 223 spaces and 820 theorem records, with the same seven open cells and 72 pinned source differences. No merge, push or deployment was performed.

The bibliography now cites Nyikos’s author-hosted preliminary draft for the closed-cover observation. Historical staged paths and pending steps above describe earlier checkpoints. The full 34-space/family and 27-theorem-package objective remains active.
