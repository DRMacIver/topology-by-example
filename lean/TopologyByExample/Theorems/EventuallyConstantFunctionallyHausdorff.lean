/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import Mathlib.Data.ENat.Lattice
public import TopologyByExample.Spaces.EventuallyConstantOmegaOneENat
public import TopologyByExample.Theorems.SeparationVariants

/-!
# Eventually constant functions `ω₁ → ℕ∞` form a functionally Hausdorff space

The space `TopologyByExample.EventuallyConstantOmegaOneENat.Pt` of eventually constant functions
`ω₁ → ℕ∞` is functionally Hausdorff, since the identity onto the topology of pointwise
convergence, a subspace of a product of copies of the completely regular space `ℕ∞`, is a
continuous injection.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.EventuallyConstantOmegaOneENat

/-- The space of eventually constant functions `ω₁ → ℕ∞` is functionally Hausdorff. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace Pt :=
  FunctionallyHausdorffSpace.of_injective_continuous (Y := OmegaOne → ℕ∞)
    (fun _ _ h ↦ Pt.ext h) continuous_val

end TopologyByExample.EventuallyConstantOmegaOneENat
