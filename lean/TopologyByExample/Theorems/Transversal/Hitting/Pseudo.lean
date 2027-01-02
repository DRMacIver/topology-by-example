/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PseudoIntersectionAlephOne
public import TopologyByExample.Theorems.Transversal.Hitting.Closed

/-!
# Double orthogonals and the pseudointersection number

Every ideal on the naturals containing the finite sets contains the double
orthogonal of each of its subfamilies of size below 𝔭. The bound is sharp
since a proper ideal can have a hitting subfamily of size 𝔭. Thus all these
ideals are closed below 𝔟 precisely when 𝔭 = 𝔟.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha.RowPseudo

open CardinalCharacteristics Transversal.Separation

variable {B F G : Set (Set ℕ)}

/-- Sets covering a fixed positive set modulo the ideal have the strong
finite intersection property. -/
private theorem relative_sfip (hb : Triple.WeakLaw B) {J : Set ℕ} (hj : J ∉ B)
    (hf : ∀ A ∈ F, J \ A ∈ B) : HasSFIP F := by
  classical
  intro K hk
  have hs : J \ (⋂ A ∈ K, A) ∈ B := by
    induction K using Finset.induction_on with
    | empty =>
      rw [← Finset.set_biInter_coe, Finset.coe_empty, biInter_empty, sdiff_univ]
      exact hb.finite finite_empty
    | insert A K _ ih =>
      rw [Finset.coe_insert, insert_subset_iff] at hk
      rw [Finset.set_biInter_insert, sdiff_inter]
      exact hb.union (hf A hk.1) (ih hk.2)
  intro h
  apply hj
  simpa only [sdiff_union_inter] using hb.union hs (hb.finite (h.inter_of_right J))

/-- Each ideal containing all finite sets contains the double orthogonal
of any subfamily of size below 𝔭. -/
theorem closed_of_lt_p (hb : Triple.WeakLaw B) (hg : G ⊆ B)
    (hc : #G < pseudoIntersectionNumber) : orth (orth G) ⊆ B := by
  intro J hj
  by_contra hn
  have hf : HasSFIP (insert J (compl '' G)) := by
    apply relative_sfip hb hn
    rintro A (rfl | ⟨X, hx, rfl⟩)
    · rw [sdiff_self]
      exact hb.finite finite_empty
    rw [sdiff_compl]
    exact hb.lower inter_subset_right (hg hx)
  have hp := aleph0_lt_aleph_one.le.trans aleph_one_le_pseudoIntersectionNumber
  obtain ⟨S, hs, hsub⟩ := hasPseudoIntersection_of_mk_lt hf
    (mk_insert_le.trans_lt (add_one_lt_of_lt hp (mk_image_le.trans_lt hc)))
  have ho : S ∈ orth G := by
    intro A ha
    have h := hsub Aᶜ (mem_insert_of_mem _ (mem_image_of_mem _ ha))
    rwa [almostSubset_iff, sdiff_compl] at h
  have he := (almostSubset_iff.mp (hsub J (mem_insert _ _))).union (hj S ho)
  rw [inter_comm J S, sdiff_union_inter] at he
  exact hs he

/-- The complements generate a proper ideal together with the finite sets. -/
private theorem exists_proper (hf : HasSFIP F) :
    ∃ B : Set (Set ℕ), Triple.WeakLaw B ∧ B ≠ Set.univ ∧ compl '' F ⊆ B := by
  classical
  let B := {A : Set ℕ | ∃ H : Finset (Set ℕ), (H : Set (Set ℕ)) ⊆ F ∧
    (A ∩ ⋂ X ∈ H, X).Finite}
  refine ⟨B, ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · rintro A C h ⟨H, hh, hc⟩
    exact ⟨H, hh, hc.subset (inter_subset_inter h Subset.rfl)⟩
  · rintro A C ⟨H, hh, ha⟩ ⟨K, hk, hc⟩
    refine ⟨H ∪ K, ?_, ?_⟩
    · rw [Finset.coe_union]
      exact union_subset hh hk
    rw [← Finset.set_biInter_coe, Finset.coe_union, biInter_union, Finset.set_biInter_coe,
      Finset.set_biInter_coe, union_inter_distrib_right]
    exact (ha.subset (inter_subset_inter Subset.rfl inter_subset_left)).union
      (hc.subset (inter_subset_inter Subset.rfl inter_subset_right))
  · intro A ha
    refine ⟨∅, ?_, ha.inter_of_left _⟩
    rw [Finset.coe_empty]
    exact empty_subset _
  · intro he
    obtain ⟨H, hh, h⟩ := show (Set.univ : Set ℕ) ∈ B from he.symm ▸ mem_univ _
    rw [univ_inter] at h
    exact hf H hh h
  rintro _ ⟨A, ha, rfl⟩
  refine ⟨{A}, ?_, ?_⟩
  · rwa [Finset.coe_singleton, singleton_subset_iff]
  rw [Finset.set_biInter_singleton, compl_inter_self]
  exact finite_empty

/-- A proper ideal can have a hitting subfamily of size exactly 𝔭. -/
theorem exists_hitting :
    ∃ B : Set (Set ℕ), Triple.WeakLaw B ∧ B ≠ Set.univ ∧
      ∃ G ⊆ B, #G = pseudoIntersectionNumber ∧ Hitting G := by
  obtain ⟨F, hf, hn, hc⟩ := pseudoIntersectionNumber_exists_witness
  obtain ⟨B, hb, hp, hg⟩ := exists_proper hf
  refine ⟨B, hb, hp, _, hg, (mk_image_eq compl_injective).trans hc, ?_⟩
  intro S hs
  by_contra h
  refine hn ⟨S, hs, fun A ha ↦ ?_⟩
  rw [almostSubset_iff, Set.sdiff_eq]
  by_contra he
  exact h ⟨Aᶜ, mem_image_of_mem _ ha, he⟩

/-- Closure below the bounding number holds for all ideals containing
the finite sets exactly when 𝔭 = 𝔟. -/
theorem all_iff :
    (∀ B : Set (Set ℕ), Triple.WeakLaw B → ClosedBelowBounding B) ↔
      pseudoIntersectionNumber = boundingNumber := by
  constructor
  · intro h
    refine le_antisymm pseudoIntersectionNumber_le_boundingNumber (le_of_not_gt ?_)
    intro hlt
    obtain ⟨B, hb, hp, G, hg, hc, hh⟩ := exists_hitting
    exact hp ((h B hb).full hg (hc.le.trans_lt hlt) hh)
  intro he B hb G hg hc
  exact closed_of_lt_p hb hg (hc.trans_le he.ge)

end TopologyByExample.Alpha.RowPseudo
