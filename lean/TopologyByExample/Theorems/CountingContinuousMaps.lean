/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenSetCount
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.SparseTwin042

/-!
# Countability via continuous maps

A nontrivial specialization in the target lets continuous maps encode
all opens of their domain. At the other extreme, countable subsets
closed in a σ-relatively compact space force its underlying set to be
countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A nontrivial specialization in the target encodes all opens of the domain. -/
theorem opens_embed_continuousMap (X : Type*) [TopologicalSpace X] (hn : ¬T1Space Y) :
    Nonempty (Opens X ↪ C(X, Y)) := by
  classical
  rw [t1Space_iff_specializes_imp_eq] at hn
  push Not at hn
  obtain ⟨b, a, hba, hne⟩ := hn
  let f (U : Opens X) (x : X) := if x ∈ U then b else a
  have hc (U : Opens X) : Continuous (f U) := by
    rw [continuous_def]
    intro V hV
    by_cases ha : a ∈ V
    · have e : f U ⁻¹' V = univ := eq_univ_of_forall fun x ↦ by
        change (if x ∈ U then b else a) ∈ V
        split
        · exact hba.mem_open hV ha
        · exact ha
      exact e.symm ▸ isOpen_univ
    by_cases hb : b ∈ V
    · have e : f U ⁻¹' V = (U : Set X) := by
        ext x
        by_cases h : x ∈ U <;> simp [f, h, ha, hb]
      exact e.symm ▸ U.isOpen
    · have e : f U ⁻¹' V = ∅ := by
        ext x
        by_cases h : x ∈ U <;> simp [f, h, ha, hb]
      exact e.symm ▸ isOpen_empty
  refine ⟨⟨fun U ↦ ⟨f U, hc U⟩, ?_⟩⟩
  intro U V e
  ext x
  have hx : f U x = f V x := DFunLike.congr_fun e x
  have ht (W : Opens X) : x ∈ W ↔ f W x = b := by
    by_cases hw : x ∈ W <;> simp [f, hw, Ne.symm hne]
  exact (ht U).trans (hx.symm ▸ (ht V).symm)

/-- If the continuous self-maps are countable, then failure of T₁ makes the
topology countable. -/
theorem countablyManyOpenSets_of_countableEndomorphisms [h : CountableEndomorphisms X]
    (hn : ¬T1Space X) : CountablyManyOpenSets X := by
  obtain ⟨f⟩ := opens_embed_continuousMap X hn
  have := h.out
  exact f.injective.countable

/-- A σ-relatively compact space with countable subsets closed is countable. -/
theorem countable_of_sigmaRelative_countableSetsClosed [CoverGames.SigmaRelative X]
    [CountableSetsClosed X] : Countable X := by
  have h := CoverGames.countable_image (X := X) continuous_id CountableSetsClosed.out
  rwa [range_id, countable_univ_iff] at h

end TopologyByExample
