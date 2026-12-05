/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.hausdorff_no_invariant_measure: no invariant measure on the sphere

The item records a consequence of Hausdorff's decomposition of the sphere `S₂`: there is no
non-vanishing measure defined on all subsets of `S₂` that gives congruent sets the same measure.
The Lean statement says that no function `μ : Set R3 → ℝ` satisfies the glossary predicate
`IsInvariantSphereMeasure μ`. That predicate reads only the values of `μ` on subsets of `S₂`, asks for
non-negativity and finite additivity there, requires `μ(S₂) > 0` as the non-vanishing clause, and asks
for equal values on congruent subsets of `S₂`. Since `μ` is non-negative and additive, `μ(S₂) > 0` is
the same as `μ` not vanishing on every subset of `S₂`.

The statement does not mention the labelling of the Cayley graph of `H`, so the dropped lightface clause
of the labelling is not relevant to it. The derivation from the decomposition, which uses the earlier
items 7.S.hausdorff_images and 7.S.hausdorff_fixed_countable, belongs to the proof stage.

Claims of the item that are not formalized: none. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 7.S.hausdorff_no_invariant_measure. There is no function on subsets of the sphere `S₂`
that is non-negative and finitely additive there, is positive on `S₂`, and takes equal values on
congruent subsets of `S₂`. -/
theorem hausdorff_no_invariant_sphere_measure : ¬ ∃ μ : Set R3 → ℝ, IsInvariantSphereMeasure μ := by
  sorry

end Halbeisen
