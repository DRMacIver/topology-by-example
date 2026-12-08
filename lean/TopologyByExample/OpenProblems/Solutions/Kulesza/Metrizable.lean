/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Uniformity
public import TopologyByExample.OpenProblems.Solutions.Kulesza.Defs

/-!
# Kulesza's space is metrizable and zero-dimensional

The basic neighbourhoods `nbhd m z` are clopen and form a base, so Kulesza's space is
zero-dimensional. The sets `V_m = ⋃_z N_m(z) × N_m(z)` form a basis of a uniformity inducing the
topology: the key point is the pairwise star refinement `V_{m+1} ○ V_{m+1} ⊆ V_m`, which uses
exactly the two coding conditions of the space (the code `a (k+1) = α + k` of a limit coordinate
and the `L + k` tails). A countably generated uniformity on a Hausdorff space is metrizable.

## Main results

* `metrizableSpace`: Kulesza's space is metrizable.
* `zeroDimensionalSpace`: Kulesza's space has a clopen base.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

open TopologyByExample

/-- Pairwise star refinement (the key combinatorial lemma; uses `a (k+1) = α + k` and the
`L + k` tails). -/
theorem nbhd_union_subset {m : ℕ} {z₁ z₂ : KuleszaSpace}
    (h : (nbhd (m + 1) z₁ ∩ nbhd (m + 1) z₂).Nonempty) :
    ∃ z₃ : KuleszaSpace, nbhd (m + 1) z₁ ∪ nbhd (m + 1) z₂ ⊆ nbhd m z₃ := by
  sorry

/-- Small stars: the union of the `N_{m'}(z')` containing `z` shrinks into `N_m(z)`. -/
theorem exists_star_subset (z : KuleszaSpace) (m : ℕ) :
    ∃ m', ∀ z' : KuleszaSpace, z ∈ nbhd m' z' → nbhd m' z' ⊆ nbhd m z := by
  sorry

/-- The entourages `V_m = ⋃_z N_m(z) × N_m(z)`. -/
def entourage (m : ℕ) : Set (KuleszaSpace × KuleszaSpace) :=
  {p | ∃ z, p.1 ∈ nbhd m z ∧ p.2 ∈ nbhd m z}

/-- Kulesza's space is metrizable. -/
theorem metrizableSpace : TopologicalSpace.MetrizableSpace KuleszaSpace := by
  sorry

/-- Kulesza's space is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace KuleszaSpace := by
  sorry

end TopologyByExample.OpenProblems.Solutions.Kulesza
