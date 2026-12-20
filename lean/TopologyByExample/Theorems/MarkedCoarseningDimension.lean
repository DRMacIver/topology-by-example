/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedCoarsening
public import TopologyByExample.Theorems.MarkedCoarseningLower
import TopologyByExample.Theorems.CoarseningDimension

/-!
# The dimension of a marked coarsening

Retain one member of a finite open cover per mark, then cover the countable
remainder by pairwise disjoint open sets. In the absence of nonempty countable
opens the resulting multiplicity bound is sharp.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.MarkedCoarsening

variable {X : Type*} [TopologicalSpace X] [T1Space X] {A : Set X} {n : ℕ}

/-- A nonempty finite set of marks bounds the covering dimension from above. -/
theorem coveringDimLe [RegularSpace X] (ha : A.Nonempty) (hf : A.Finite) :
    CoveringDimLe (MarkedCoarsening A) A.ncard := by
  classical
  intro m U ho hc
  have hex (x : X) : ∃ i, mk x ∈ U i := iUnion_eq_univ_iff.mp hc _
  choose f hmem using hex
  let L := (⋃ a ∈ A, mk ⁻¹' U (f a))ᶜ
  have hl : L.Countable := by
    obtain ⟨a, ha⟩ := ha
    exact ((ho _).2 a ha (hmem a)).mono
      (compl_subset_compl.mpr (fun _ h ↦ mem_iUnion₂.mpr ⟨a, ha, h⟩))
  have hcov : L ⊆ ⋃ i, (mk ⁻¹' U i) \ A := by
    intro x hx
    exact mem_iUnion.mpr ⟨f x, hmem x, fun h ↦ hx (mem_iUnion₂.mpr ⟨x, h, hmem x⟩)⟩
  obtain ⟨G, hGo, hGs, hpair, hcover⟩ :=
    disjoint_open_refinement_of_countable hl (fun i ↦ (mk ⁻¹' U i) \ A)
      (fun i ↦ (ho i).1.sdiff hf.isClosed) hcov
  let V (i : Fin m) : Set (MarkedCoarsening A) :=
    (if i ∈ f '' A then U i else ∅) ∪ val ⁻¹' G i
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · have h : IsOpen (val ⁻¹' G i : Set (MarkedCoarsening A)) :=
      ⟨hGo i, fun _ ha h ↦ ((hGs i h).2 ha).elim⟩
    apply IsOpen.union _ h
    split
    · exact ho i
    · exact isOpen_empty
  · refine union_subset ?_ (fun _ hx ↦ (hGs i hx).1)
    split
    · exact Subset.rfl
    · exact empty_subset _
  · apply mem_iUnion.mpr
    by_cases hx : x.val ∈ L
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover hx)
      exact ⟨i, Or.inr hi⟩
    obtain ⟨a, ha, hu⟩ := mem_iUnion₂.mp (not_not.mp hx)
    exact ⟨f a, Or.inl (by rw [ite_eq_left (mem_image_of_mem f ha)]; exact hu)⟩
  · have sub : {i | x ∈ V i} ⊆ (f '' A) ∪ {i | x.val ∈ G i} := by
      intro i hi
      rcases hi with h | h
      · by_cases he : i ∈ f '' A
        · exact Or.inl he
        rw [ite_eq_right he] at h
        exact h.elim
      exact Or.inr h
    have hdis : {i | x.val ∈ G i}.Subsingleton :=
      fun _ hi _ hj ↦ by_contra fun h ↦ disjoint_left.mp (hpair h) hi hj
    exact (ncard_le_ncard sub).trans ((ncard_union_le _ _).trans
      (Nat.add_le_add (ncard_image_le hf) (ncard_le_one_iff_subsingleton.mpr hdis)))

/-- In the absence of nonempty countable opens, every finite dimension bound
already bounds the number of marks. Regularity is unnecessary here. -/
theorem encard_le (large : ∀ U : Set X, IsOpen U → U.Nonempty → ¬ U.Countable)
    (hd : CoveringDimLe (MarkedCoarsening A) n) : A.encard ≤ n := by
  rw [← (of A).injective.encard_image A]
  refine hd.encard_le_of_cocountable ?_ ?_
  · rintro _ ⟨a, ha, rfl⟩ U ho hu
    exact ((ho.2 a ha hu).preimage (of A).symm.injective)
  · rintro U ho ⟨x, hx⟩ hc
    exact large _ ho.1 ⟨x.val, hx⟩ (hc.preimage (of A).injective)

/-- Exact dimension formula, including infinitely many marks. -/
theorem coveringDimLe_iff [RegularSpace X] (ha : A.Nonempty)
    (large : ∀ U : Set X, IsOpen U → U.Nonempty → ¬ U.Countable) :
    CoveringDimLe (MarkedCoarsening A) n ↔ A.encard ≤ n := by
  refine ⟨encard_le large, fun h ↦ ?_⟩
  obtain ⟨hf, hn⟩ := encard_le_coe_iff_finite_ncard_le.mp h
  exact (coveringDimLe ha hf).mono hn

end TopologyByExample.MarkedCoarsening
