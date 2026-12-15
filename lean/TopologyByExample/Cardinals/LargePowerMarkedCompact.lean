/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerMarked
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compact layers of marked finite subsets

The points with singleton support form a compact subspace. Open sets covering
the unmarked points yield a cover of the binary cube by cylinders. A finite
selection of these covers all but finitely many of the marked points as well.
Continuity of union now gives a countable compact cover of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.MarkedCube

variable {I : Type}

private def plain (x : I → Bool) : Point I := ⟨{x}, ∅, Finset.empty_subset _⟩

private def flagged (x : I → Bool) : Point I := ⟨{x}, {x}, Finset.Subset.refl _⟩

private def singles (I : Type) : Set (Point I) := range plain ∪ range flagged

private theorem isCompact_singles (I : Type) : IsCompact (singles I) := by
  classical
  refine isCompact_iff_finite_subcover.mpr ?_
  intro ι U hU hcov
  have hplain (x : I → Bool) : ∃ i, plain x ∈ U i :=
    mem_iUnion.mp (hcov (Or.inl (mem_range_self x)))
  have hflag (x : I → Bool) : ∃ i, flagged x ∈ U i :=
    mem_iUnion.mp (hcov (Or.inr (mem_range_self x)))
  choose u hu using hplain
  choose v hv using hflag
  choose t F htest using fun x ↦ isOpen_iff.mp (hU (u x)) (plain x) (hu x)
  let C (x : I → Bool) := {y | restrict (t x) x = restrict (t x) y}
  have hopen (x : I → Bool) : IsOpen (C x) := by
    have hc : Continuous (restrict (t x)) := continuous_pi fun i ↦ continuous_apply i.val
    have heq : C x = restrict (t x) ⁻¹' {restrict (t x) x} := by
      ext y
      simp [C, eq_comm]
    rw [heq]
    exact (isOpen_discrete _).preimage hc
  have hcover : (univ : Set (I → Bool)) ⊆ ⋃ x, C x := fun y _ ↦ mem_iUnion.mpr ⟨y, rfl⟩
  obtain ⟨A, hA⟩ := isCompact_univ.elim_finite_subcover C hopen hcover
  let B := A.biUnion F
  refine ⟨A.image u ∪ B.image v, ?_⟩
  rintro _ (⟨y, rfl⟩ | ⟨y, rfl⟩)
  · obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hA (mem_univ y))
    refine mem_iUnion₂.mpr ⟨u x, Finset.mem_union_left _ (Finset.mem_image_of_mem u hx),
      htest x ?_⟩
    exact ⟨by simpa [plain, trace] using (show restrict (t x) x = restrict (t x) y from hxy),
      fun _ _ ↦ Iff.rfl⟩
  · by_cases hy : y ∈ B
    · exact mem_iUnion₂.mpr ⟨v y, Finset.mem_union_right _ (Finset.mem_image_of_mem v hy), hv y⟩
    obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hA (mem_univ y))
    refine mem_iUnion₂.mpr ⟨u x, Finset.mem_union_left _ (Finset.mem_image_of_mem u hx),
      htest x ?_⟩
    refine ⟨by simpa [plain, flagged, trace] using
      (show restrict (t x) x = restrict (t x) y from hxy), fun z hz ↦ ?_⟩
    have hne : z ≠ y := fun h ↦ hy (Finset.mem_biUnion.mpr ⟨x, hx, h ▸ hz⟩)
    simp [plain, flagged, hne]

private def stages (I : Type) : ℕ → Set (Point I)
  | 0 => {⟨∅, ∅, Finset.empty_subset _⟩}
  | n + 1 => (fun p : Point I × Point I ↦ join p.1 p.2) '' (stages I n ×ˢ singles I)

private theorem isCompact_stages (I : Type) (n : ℕ) : IsCompact (stages I n) := by
  induction n with
  | zero => exact isCompact_singleton
  | succ n ih => exact (ih.prod (isCompact_singles I)).image continuous_join

private theorem mem_stages (S R : Finset (I → Bool)) (h : R ⊆ S) :
    ∃ n, (⟨S, R, h⟩ : Point I) ∈ stages I n := by
  classical
  induction S using Finset.induction_on generalizing R with
  | empty =>
    obtain rfl := Finset.subset_empty.mp h
    exact ⟨0, rfl⟩
  | @insert x S hx ih =>
    have hsub : R.erase x ⊆ S := by
      intro y hy
      obtain ⟨hne, hyR⟩ := Finset.mem_erase.mp hy
      exact (Finset.mem_insert.mp (h hyR)).resolve_left hne
    obtain ⟨n, hn⟩ := ih (R.erase x) hsub
    let p : Point I := ⟨S, R.erase x, hsub⟩
    by_cases hR : x ∈ R
    · refine ⟨n + 1, (p, flagged x), ⟨hn, Or.inr (mem_range_self x)⟩, ?_⟩
      apply Point.ext <;> simp [p, flagged, Finset.insert_erase hR]
    · refine ⟨n + 1, (p, plain x), ⟨hn, Or.inl (mem_range_self x)⟩, ?_⟩
      apply Point.ext <;> simp [p, plain, Finset.erase_eq_of_notMem hR]

/-- Each point is a finite union of marked or unmarked singletons. -/
theorem sigmaCompactSpace (I : Type) : SigmaCompactSpace (Point I) := by
  refine ⟨⟨stages I, isCompact_stages I, eq_univ_of_forall ?_⟩⟩
  rintro ⟨S, R, h⟩
  exact mem_iUnion.mpr (mem_stages S R h)

/-- The space of marked finite sets is Lindelöf. -/
theorem lindelof_eq (I : Type) : lindelofDegree (Point I) = ℵ₀ := by
  let _ := sigmaCompactSpace I
  exact lindelofDegree_eq_aleph0_iff.mpr inferInstance

assert_standard_axioms lindelof_eq

end TopologyByExample.Cardinals.MarkedCube
