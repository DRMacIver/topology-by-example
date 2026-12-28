/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Spaces.LeafBundle011

/-!
# Covering dimension for a retract with isolated complement

After extending a shrinking over the retract, add each uncovered isolated
point to just one of the shrunken members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A retract with isolated complement has exactly the covering dimension
bounds of the ambient space. -/
theorem CoveringDimLe.iff_isolated_retract (i : C(X, Y)) (r : C(Y, X)) (hi : LeftInverse r i)
    (ho : ∀ y ∉ range i, IsOpen ({y} : Set Y)) (n : ℕ) :
    CoveringDimLe Y n ↔ CoveringDimLe X n := by
  classical
  refine ⟨fun h ↦ h.of_retract i r hi, fun h m U hu hc ↦ ?_⟩
  obtain ⟨V, hv, hs, he, hn⟩ := h m (fun j ↦ i ⁻¹' U j)
    (fun j ↦ (hu j).preimage i.continuous) (by rw [← preimage_iUnion, hc, preimage_univ])
  let W (j) := U j ∩ r ⁻¹' V j
  have hw (x : X) : i x ∈ ⋃ j, W j := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (he.ge (mem_univ x))
    exact mem_iUnion.mpr ⟨j, hs j hj, show r (i x) ∈ V j from (hi x).symm ▸ hj⟩
  choose a ha using fun y : Y ↦ mem_iUnion.mp (hc.ge (mem_univ y))
  let D (j) := {y | y ∉ ⋃ k, W k ∧ a y = j}
  refine ⟨fun j ↦ W j ∪ D j, ?_, ?_, eq_univ_of_forall ?_, ?_⟩
  · intro j
    apply ((hu j).inter ((hv j).preimage r.continuous)).union
    refine isOpen_iff_forall_mem_open.mpr fun y hy ↦
      ⟨{y}, singleton_subset_iff.mpr hy, ho y ?_, rfl⟩
    rintro ⟨x, rfl⟩
    exact hy.1 (hw x)
  · intro j y hy
    exact hy.elim And.left fun hd ↦ hd.2 ▸ ha y
  · intro y
    by_cases hy : y ∈ ⋃ k, W k
    · obtain ⟨j, hj⟩ := mem_iUnion.mp hy
      exact mem_iUnion.mpr ⟨j, Or.inl hj⟩
    exact mem_iUnion.mpr ⟨a y, Or.inr ⟨hy, rfl⟩⟩
  intro y
  by_cases hy : y ∈ ⋃ k, W k
  · refine (ncard_le_ncard ?_).trans (hn (r y))
    rintro j (hj | hj)
    · exact hj.2
    exact (hj.1 hy).elim
  refine (ncard_le_ncard (t := {a y}) ?_).trans (by simp)
  rintro j (hj | hj)
  · exact (hy (mem_iUnion.mpr ⟨j, hj⟩)).elim
  exact hj.2.symm

end TopologyByExample
