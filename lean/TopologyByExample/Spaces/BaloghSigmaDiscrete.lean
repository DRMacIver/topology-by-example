/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BaloghLayers
public import TopologyByExample.Theorems.DiscreteCovers
import Mathlib.Tactic.TypeStar

/-!
# The discrete levels of Balogh's construction

Each point can be isolated in its own level by including all lower levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.Balogh

/-- Every layered space in Balogh's construction is σ-discrete. -/
theorem sigmaDiscrete {ι : Type*} {d : Set ι → Set ι} : SigmaDiscreteSpace (Layers d) := by
  let D (n : ℕ) := {x : Layers d | x.height = n}
  refine ⟨D, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x.height, rfl⟩,
    fun n ↦ isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_⟩
  refine ⟨{y | y = x ∨ y.height < n}, (isOpen_iff d _).mpr ?_,
    Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨Or.inl rfl, hx⟩)⟩
  · intro a k h
    have hk : k + 1 ≤ n := h.elim
      (fun e ↦ (congrArg Layers.height e).le.trans (Eq.le hx)) (fun h' ↦ le_of_lt h')
    exact Eventually.of_forall fun _ ↦ Or.inr hk
  rintro y ⟨h, he⟩
  exact h.resolve_right (not_lt.mpr (Eq.ge he))

end TopologyByExample.Balogh
