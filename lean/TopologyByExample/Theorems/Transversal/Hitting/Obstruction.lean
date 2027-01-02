/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.InCohen
public import TopologyByExample.Theorems.Transversal.Hitting.Occupancy
import Mathlib.Tactic.TypeStar

/-!
# A fixed tall Fσ ideal whose occurrence depends on the model

The finite blocks have sizes 1, 2, 3, …. A set belongs to the ideal
if its intersections with these blocks have uniformly bounded size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

namespace RowGraphs

open TopologyByExample.Alpha.Matrix Triple

open SetTheory.CohenRowTraces TallIdeal

/-- No bounded restriction representation is possible in the Cohen case. -/
theorem occupancy_no_bound (h : Hypothesis) (F : Set (ℕ → ℕ)) :
    occupancy ≠ bounded F := by
  intro he
  have hn : Set.univ ∉ occupancy :=
    fun hm ↦ occupancy_ne_univ (eq_univ_of_forall fun _ ↦
      occupancy_weakLaw.lower (subset_univ _) hm)
  rw [he] at hn
  obtain ⟨A, -, ha, hi⟩ := positive_selector h hn blockIndex fun i ↦
    (finite_block i).subset fun _ h ↦ h.2
  rw [← he] at hi
  exact hi (mem_occupancy_of_injOn ha)

/-- No array in any space need realise this particular ideal, even though
the closure condition is satisfied. -/
theorem occupancy_no_rows (h : Hypothesis) :
    ClosedBelowBounding occupancy ∧
      ∀ (X : Type*) [TopologicalSpace X] (x : X) (s : ℕ → Set X), Rows x s →
        rowIdeal .cofinite x s ≠ occupancy := by
  refine ⟨cohen_closed h _ occupancy_weakLaw, fun _ _ _ _ hs he ↦ ?_⟩
  obtain ⟨F, hf⟩ := of_rows hs
  exact occupancy_no_bound h F (he.symm.trans hf)

/-- The same tall Fσ ideal occurs with every compatible pair of later
coordinates when 𝔭 = 𝔠. -/
theorem occupancy_display (hp : pseudoIntersectionNumber = 𝔠)
    {H T : Set (Set ℕ)} (hn : Nested occupancy H T) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
      Ground x ∧ Optimal x occupancy H T :=
  realize hp hn

/-- Even the smallest compatible choice for both later coordinates
distinguishes the two cases. -/
theorem occupancy_equal (hp : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧
      Displays x occupancy occupancy occupancy := by
  have hw := occupancy_weakLaw
  obtain ⟨X, t, x, hg, ho⟩ := occupancy_display hp
    (H := occupancy) (T := occupancy) ⟨hw, hw, hw, Subset.rfl, Subset.rfl⟩
  exact ⟨X, t, x, hg, ho.displays⟩

end RowGraphs

end TopologyByExample.Alpha
