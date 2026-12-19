/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableCoarsening
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Covering a countable subset by disjoint open sets

In a regular space we can deal with one more point at each finite stage by keeping
the closures of pieces with distinct indices disjoint. This gives the dimension bound
for cocountable coarsenings without compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X] [RegularSpace X] [Finite ι]

private def SeparatedPieces (U V : ι → Set X) : Prop :=
  (∀ i, IsOpen (V i)) ∧ (∀ i, closure (V i) ⊆ U i) ∧
    ∀ i j, i ≠ j → Disjoint (closure (V i)) (closure (V j))

private theorem SeparatedPieces.extend {U V : ι → Set X}
    (h : SeparatedPieces U V) (ho : ∀ i, IsOpen (U i)) {x : X} (hx : x ∈ ⋃ i, U i) :
    ∃ W, SeparatedPieces U W ∧ V ≤ W ∧ x ∈ ⋃ i, W i := by
  classical
  obtain ⟨i, hi, hm⟩ : ∃ i, x ∈ U i ∧ ∀ j, j ≠ i → x ∉ closure (V j) := by
    by_cases he : ∃ i, x ∈ closure (V i)
    · obtain ⟨i, hi⟩ := he
      exact ⟨i, h.2.1 i hi, fun j hj hy ↦ disjoint_left.mp (h.2.2 j i hj) hy hi⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact ⟨i, hi, fun j _ hy ↦ he ⟨j, hy⟩⟩
  let F := ⋃ j, ⋃ _ : j ≠ i, closure (V j)
  have hf : IsClosed F :=
    isClosed_iUnion_of_finite fun _ ↦ isClosed_iUnion_of_finite fun _ ↦ isClosed_closure
  have hxf : x ∉ F := fun hx ↦ by
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hx
    exact hm j hj hy
  obtain ⟨B, hb, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    (((ho i).sdiff hf).mem_nhds (show x ∈ U i \ F from ⟨hi, hxf⟩))
  let W (j : ι) := if j = i then V j ∪ interior B else V j
  have hw : W i = V i ∪ interior B := ite_eq_left rfl
  have hb' : closure (interior B) ⊆ B := closure_minimal interior_subset hc
  have hd (j) (hj : j ≠ i) : Disjoint (closure (W i)) (closure (V j)) := by
    rw [hw, closure_union, disjoint_union_left]
    exact ⟨h.2.2 _ _ (Ne.symm hj), disjoint_left.mpr fun _ hy hz ↦
      (hs (hb' hy)).2 (mem_iUnion₂.mpr ⟨j, hj, hz⟩)⟩
  refine ⟨W, ⟨fun j ↦ ?_, fun j ↦ ?_, fun j k hjk ↦ ?_⟩, fun j ↦ ?_, ?_⟩
  · dsimp [W]
    split
    · exact (h.1 _).union isOpen_interior
    · exact h.1 _
  · by_cases he : j = i
    · subst j
      rw [hw, closure_union]
      exact union_subset (h.2.1 _) fun _ hy ↦ (hs (hb' hy)).1
    rw [show W j = V j from ite_eq_right he]
    exact h.2.1 _
  · by_cases he : j = i
    · subst j
      rw [show W k = V k from ite_eq_right (Ne.symm hjk)]
      exact hd k (Ne.symm hjk)
    rw [show W j = V j from ite_eq_right he]
    by_cases he' : k = i
    · subst k
      exact (hd j he).symm
    rw [show W k = V k from ite_eq_right he']
    exact h.2.2 _ _ hjk
  · dsimp [W]
    split
    · exact subset_union_left
    · exact Subset.rfl
  · exact mem_iUnion.mpr ⟨i, hw.symm ▸ Or.inr (mem_interior_iff_mem_nhds.mpr hb)⟩

/-- In a regular space, a finite open cover of a countable subset admits a disjoint
open refinement indexed by the same finite set. The subset need not be closed. -/
theorem disjoint_open_refinement_of_countable {L : Set X} (hc : L.Countable)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hu : L ⊆ ⋃ i, U i) :
    ∃ V : ι → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧ L ⊆ ⋃ i, V i := by
  classical
  rcases L.eq_empty_or_nonempty with rfl | hn
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ ↦ empty_subset _, fun _ _ _ ↦
      by simp, empty_subset _⟩
  obtain ⟨e, rfl⟩ := hc.exists_eq_range hn
  let State := {V : ι → Set X // SeparatedPieces U V}
  have hs (n : ℕ) (V : State) : ∃ W : State, V.val ≤ W.val ∧ e n ∈ ⋃ i, W.val i := by
    obtain ⟨W, hw, hle, he⟩ := V.property.extend ho (hu (mem_range_self n))
    exact ⟨⟨W, hw⟩, hle, he⟩
  choose step hle hit using hs
  let zero : State := ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, by simp⟩
  let V : ℕ → State := Nat.rec zero step
  have hmono : Monotone fun n ↦ (V n).val := monotone_nat_of_le_succ fun n ↦ hle n (V n)
  refine ⟨fun i ↦ ⋃ n, (V n).val i, fun i ↦ isOpen_iUnion fun n ↦ (V n).property.1 i,
    fun i ↦ iUnion_subset fun n ↦ subset_closure.trans ((V n).property.2.1 i), ?_, ?_⟩
  · intro i j hij
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨m, hm⟩ := mem_iUnion.mp hy
    exact disjoint_left.mp ((V (max n m)).property.2.2 i j hij)
      (subset_closure (hmono (le_max_left n m) i hn))
      (subset_closure (hmono (le_max_right n m) j hm))
  · rintro _ ⟨n, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hit n (V n))
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨n + 1, hi⟩⟩

/-- The cocountable coarsening of any regular T₁ space has covering dimension at most one. -/
theorem CocountableAt.dimAtMostOne_of_regular [T1Space X] {p : Nonempty X → X} :
    DimAtMostOneSpace (CocountableAt X p) := by
  constructor
  intro m U ho hc
  rcases isEmpty_or_nonempty X with h | a
  · exact ⟨U, ho, fun _ ↦ Subset.rfl, hc, fun x ↦ isEmptyElim x.val⟩
  have hex (x : X) : ∃ i, mk x ∈ U i := mem_iUnion.mp (hc.symm ▸ mem_univ _)
  obtain ⟨j, hj⟩ := hex (p a)
  let L := (mk ⁻¹' U j)ᶜ
  have hcov : L ⊆ ⋃ i, (mk ⁻¹' U i) \ {p a} := by
    intro x hx
    obtain ⟨i, hi⟩ := hex x
    exact mem_iUnion.mpr ⟨i, hi, fun he ↦ hx (by rw [show x = p a from he]; exact hj)⟩
  obtain ⟨G, hGo, hGs, hpair, hcover⟩ :=
    disjoint_open_refinement_of_countable ((ho j).2 a hj)
      (fun i ↦ (mk ⁻¹' U i) \ {p a}) (fun i ↦ (ho i).1.sdiff isClosed_singleton) hcov
  let W (i : Fin m) : Set (CocountableAt X p) := (val ⁻¹' G i) ∪ if i = j then U j else ∅
  refine ⟨W, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · have h : IsOpen (val ⁻¹' G i : Set (CocountableAt X p)) :=
      ⟨hGo i, fun _ hm ↦ ((hGs i hm).2 rfl).elim⟩
    apply h.union
    split
    · exact ho j
    · exact isOpen_empty
  · refine union_subset (fun _ hx ↦ (hGs i hx).1) ?_
    split
    · subst i
      exact Subset.rfl
    · exact empty_subset _
  · apply mem_iUnion.mpr
    by_cases hx : x ∈ U j
    · exact ⟨j, Or.inr (by simpa using hx)⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (show x.val ∈ L from hx))
    exact ⟨i, Or.inl hi⟩
  · have sub : {i | x ∈ W i} ⊆ insert j {i | x.val ∈ G i} := by
      intro i hi
      rcases hi with hi | hi
      · exact Or.inr hi
      · by_cases hij : i = j
        · exact Or.inl hij
        · simp [hij] at hi
    have h1 : {i | x.val ∈ G i}.ncard ≤ 1 :=
      ncard_le_one_iff_subsingleton.mpr fun _ hi _ hj ↦
        by_contra fun h ↦ disjoint_left.mp (hpair h) hi hj
    exact (ncard_le_ncard sub).trans ((ncard_insert_le _ _).trans (Nat.add_le_add_right h1 1))

end TopologyByExample
