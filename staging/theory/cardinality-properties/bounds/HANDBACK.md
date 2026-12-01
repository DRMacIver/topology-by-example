# Cardinality bounds

Wip/CardinalityBounds.lean builds without warnings. It proves second countable T0
spaces have cardinality at most continuum, by injecting points into the power set
of a countable base; and separable Hausdorff spaces have cardinality at most two
to continuum, by injecting points into collections of subsets of a countable
dense set whose closure contains the point. Both arguments work across arbitrary
universes with same-universe cardinal comparison, no additional axioms.

Three staged implication pages use these results. The finer at-most-continuum
bound is also exposed as a Lean theorem; no new property column is introduced.
On a scratch copy of current content, adding the three implications newly settles
74 at-most-two-to-continuum cells and no continuum-equality cells yet. No derived
space values are stored. The equality implication is available for later lower
bounds. No existing cardinality facts or shared files were modified.

Integration destination: Theorems/CardinalityBounds.lean. Add root import and
README entry; copy theorem pages; regenerate checks. Full generator and independent
prose verification remain for integration.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
