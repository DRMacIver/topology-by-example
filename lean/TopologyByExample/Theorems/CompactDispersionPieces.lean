/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesCompactDim
import all TopologyByExample.Theorems.PolishSpacesCompactDim

/-!
# Dispersion by compact totally disconnected sets

For a finite open cover, extend a disjoint closed refinement successively
across the compact pieces. The interiors give one disjoint family. Its
closed complement is totally disconnected and admits a second disjoint family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X] {m : ℕ}

/-- Disjoint closed sets refining a fixed finite cover, without requiring full coverage. -/
private structure Pieces (U : Fin m → Set X) where
  part : Fin m → Set X
  closed : ∀ i, IsClosed (part i)
  disj : Pairwise (Disjoint on part)
  sub : ∀ i, part i ⊆ U i

private theorem extendPieces [NormalSpace X] [T2Space X] {U : Fin m → Set X}
    (ho : ∀ i, IsOpen (U i)) (hu : ⋃ i, U i = univ) (P : Pieces U)
    {K : Set X} (hc : IsCompact K) (ht : IsTotallyDisconnected K) :
    ∃ Q : Pieces U, (∀ i, P.part i ⊆ interior (Q.part i)) ∧ K ⊆ ⋃ i, interior (Q.part i) := by
  classical
  have := isCompact_iff_compactSpace.mp hc
  have := totallyDisconnectedSpace_subtype_iff.mpr ht
  have : PunctiformSpace K := totallyDisconnected_punctiform
  have : ZeroDimensionalSpace K := sigmaCompact_regular_t1_punctiform_zeroDimensional
  let V (i : Fin m) := U i \ ⋃ j, ⋃ (_ : j ≠ i), P.part j
  have hv (i) : IsOpen (V i) := (ho i).sdiff
    (isClosed_iUnion_of_finite fun j ↦ isClosed_iUnion_of_finite fun _ ↦ P.closed j)
  have hp (i) : P.part i ⊆ V i := by
    intro x hx
    refine ⟨P.sub i hx, fun h ↦ ?_⟩
    obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp h
    exact Set.disjoint_left.mp (P.disj hj) h' hx
  have hkv : K ⊆ ⋃ i, V i := by
    intro x _
    by_cases h : ∃ j, x ∈ P.part j
    · obtain ⟨j, hj⟩ := h
      exact mem_iUnion.mpr ⟨j, hp j hj⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hu]; trivial)
    refine mem_iUnion.mpr ⟨i, hi, fun hh ↦ ?_⟩
    obtain ⟨j, _, hj⟩ := mem_iUnion₂.mp hh
    exact h ⟨j, hj⟩
  obtain ⟨G, hg, hd, hgv, hkg⟩ :=
    normal_open_disjoint_cover_of_closed_zd_lindelof hc.isClosed V hv hkv
  let C (i : Fin m) := P.part i ∪ (K \ ⋃ j, ⋃ (_ : j ≠ i), G j)
  have hcc (i) : IsClosed (C i) := (P.closed i).union
    (hc.isClosed.sdiff (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hg j))
  have hsub (i) : C i ⊆ P.part i ∪ G i := by
    refine union_subset_union_right _ fun x hx ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hkg hx.1)
    by_cases he : j = i
    · exact he ▸ hj
    exact (hx.2 (mem_iUnion₂.mpr ⟨j, he, hj⟩)).elim
  have hd' : Pairwise (Disjoint on C) := by
    intro i j hij
    refine Set.disjoint_left.mpr fun x hi hj ↦ ?_
    rcases hsub i hi with a | a <;> rcases hsub j hj with b | b
    · exact Set.disjoint_left.mp (P.disj hij) a b
    · exact (hgv j b).2 (mem_iUnion₂.mpr ⟨i, hij, a⟩)
    · exact (hgv i a).2 (mem_iUnion₂.mpr ⟨j, hij.symm, b⟩)
    · exact Set.disjoint_left.mp (hd hij) a b
  obtain ⟨W, hw, hwd, hcw, hwu⟩ := normal_disjoint_open_thickening C U hcc hd' ho
    (fun i ↦ (hsub i).trans (union_subset (P.sub i) ((hgv i).trans sdiff_subset)))
  choose A ha hca haw using fun i ↦ normal_exists_closure_subset (hcc i) (hw i) (hcw i)
  have hci (i) := (hca i).trans (ha i).subset_interior_closure
  refine ⟨⟨fun i ↦ closure (A i), fun _ ↦ isClosed_closure,
    fun i j h ↦ (hwd h).mono (haw i) (haw j), fun i ↦ (haw i).trans (hwu i)⟩,
    fun i ↦ subset_union_left.trans (hci i), fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hkg hx)
  refine mem_iUnion.mpr ⟨i, hci i (Or.inr ⟨hx, fun h ↦ ?_⟩)⟩
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp h
  exact Set.disjoint_left.mp (hd hj) hj' hi

private theorem coverPieces [NormalSpace X] [T2Space X] {U : Fin m → Set X}
    (ho : ∀ i, IsOpen (U i)) (hu : ⋃ i, U i = univ)
    {ι : Type*} [Countable ι] (K : ι → Set X) (hc : ∀ i, IsCompact (K i))
    (ht : ∀ i, IsTotallyDisconnected (K i)) :
    ∃ H : Fin m → Set X, (∀ i, IsOpen (H i)) ∧ Pairwise (Disjoint on H) ∧
      (∀ i, H i ⊆ U i) ∧ (⋃ i, K i) ⊆ ⋃ i, H i := by
  classical
  obtain ⟨F, hF⟩ := ((countable_range K).insert ∅).exists_eq_range (insert_nonempty _ _)
  have hf : ∀ n, IsCompact (F n) ∧ IsTotallyDisconnected (F n) := by
    intro n
    have hn : F n ∈ insert ∅ (range K) := hF.symm ▸ mem_range_self n
    rcases hn with hn | ⟨i, hi⟩
    · rw [hn]
      exact ⟨isCompact_empty, isTotallyDisconnected_empty⟩
    · rw [← hi]
      exact ⟨hc i, ht i⟩
  let start : Pieces U :=
    ⟨fun _ ↦ ∅, fun _ ↦ isClosed_empty, fun _ _ _ ↦ disjoint_empty _, fun _ ↦ empty_subset _⟩
  choose step hstep using fun n (P : Pieces U) ↦ extendPieces ho hu P (hf n).1 (hf n).2
  let P : ℕ → Pieces U := Nat.rec start step
  have hm (i) : Monotone (fun n ↦ (P n).part i) :=
    monotone_nat_of_le_succ fun n ↦ ((hstep n (P n)).1 i).trans interior_subset
  let H (i) := ⋃ n, interior ((P n).part i)
  refine ⟨H, fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_interior, ?_,
    fun i ↦ iUnion_subset fun n ↦ interior_subset.trans ((P n).sub i), ?_⟩
  · intro i j hij
    refine Set.disjoint_left.mpr fun x hi hj ↦ ?_
    obtain ⟨a, ha⟩ := mem_iUnion.mp hi
    obtain ⟨b, hb⟩ := mem_iUnion.mp hj
    exact Set.disjoint_left.mp ((P (max a b)).disj hij)
      (hm i (le_max_left _ _) (interior_subset ha)) (hm j (le_max_right _ _) (interior_subset hb))
  · refine iUnion_subset fun i ↦ ?_
    have hi : K i ∈ range F := by rw [← hF]; exact Or.inr (mem_range_self i)
    obtain ⟨n, hn⟩ := hi
    rw [← hn]
    exact (hstep n (P n)).2.trans (iUnion_mono fun j ↦
      subset_iUnion (fun k ↦ interior ((P k).part j)) (n + 1))

/-- If deleting countably many compact totally disconnected sets from a σ-compact regular
T₁ space leaves a totally disconnected space then its dimension is at most one. -/
theorem dimAtMostOne_of_compact_pieces [SigmaCompactSpace X] [RegularSpace X] [T1Space X]
    {ι : Type*} [Countable ι] (K : ι → Set X) (hc : ∀ i, IsCompact (K i))
    (ht : ∀ i, IsTotallyDisconnected (K i)) (hDtd : IsTotallyDisconnected (⋃ i, K i)ᶜ) :
    DimAtMostOneSpace X := by
  have _ : LindelofSpace X := inferInstance
  have _ : NormalSpace X := inferInstance
  refine ⟨fun m U ho hu ↦ ?_⟩
  obtain ⟨H, hho, hhd, hhu, hkh⟩ := coverPieces ho hu K hc ht
  let L := (⋃ i, H i)ᶜ
  have hl : IsClosed L := (isOpen_iUnion hho).isClosed_compl
  have := sigmaCompact_of_isClosed hl
  have : TotallyDisconnectedSpace L := totallyDisconnectedSpace_subtype_iff.mpr
    (fun s hs ↦ hDtd s (hs.trans (compl_subset_compl.mpr hkh)))
  have : PunctiformSpace L := totallyDisconnected_punctiform
  have : ZeroDimensionalSpace L := sigmaCompact_regular_t1_punctiform_zeroDimensional
  obtain ⟨G, hgo, hgd, hgu, hlg⟩ :=
    normal_open_disjoint_cover_of_closed_zd_lindelof hl U ho (hu ▸ subset_univ _)
  refine ⟨fun i ↦ G i ∪ H i, fun i ↦ (hgo i).union (hho i), fun i ↦
    union_subset (hgu i) (hhu i), eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · by_cases hx : x ∈ ⋃ i, H i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i, Or.inr hi⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hlg hx)
    exact mem_iUnion.mpr ⟨i, Or.inl hi⟩
  · have one (V : Fin m → Set X) (hd : Pairwise (Disjoint on V)) :
        {i | x ∈ V i}.ncard ≤ 1 := by
      apply ncard_le_one_iff_subsingleton.mpr
      exact fun i hi j hj ↦ Classical.byContradiction fun h ↦ Set.disjoint_left.mp (hd h) hi hj
    exact (ncard_union_le {i | x ∈ G i} {i | x ∈ H i}).trans
      (Nat.add_le_add (one G hgd) (one H hhd))

end TopologyByExample.PolishSpaces
