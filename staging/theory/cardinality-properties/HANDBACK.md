# Cardinality theory parcel

Implemented in `lean/TopologyByExample/Wip/ChartCardinality.lean`:
three predicates and seven proved theorems (four implications and three invariance results).
The invariance results allow different universes, using cardinal lifts.

Validation: `lake build TopologyByExample.Wip.ChartCardinality` passes without warnings.
Seven independent `example` declarations using the raw crosswalk expressions and arbitrary
universes also pass (`work/cardinality-properties/Check.lean`, ignored scratch).
Source mappings agree with the pinned book property inventory and book–π-Base crosswalk:
P000058 (< continuum), P000065 (= continuum), P000059 (at most two to continuum).
No source layers were edited. No full content generator or prose-independent review yet:
these are staged main properties whose existing-space rows still need settlement.

Integration: move module to Theorems/ChartCardinality, import in library root, add README entry;
copy staged records when grid values are ready, promote countable separately, regenerate checks.
The property predicates are definitionally the Mathlib crosswalk expressions, as the scratch
checks verify. No Mathlib pin changes or new axioms.

Useful next theory: completely regular plus cardinality less than continuum implies
zero-dimensional (Mathlib already has the theorem, recorded in the crosswalk);
cardinality bounds for separable Hausdorff spaces, second-countable T0 spaces, sums/products,
and cardinal computations for existing constructed spaces.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
