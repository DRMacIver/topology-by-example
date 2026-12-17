/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteKernels
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SparseTwin013

/-!
# Closed discrete kernels in countable submetacompact spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The finitely many refinement members at a point cover its closure. -/
theorem isCompact_closure_singleton_of_submeta [h : SubmetacompactSpace X] (x : X) :
    IsCompact (closure ({x} : Set X)) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_
  let A := closure ({x} : Set X)
  have hcov : ⋃₀ insert Aᶜ (range U) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ A
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hy)
      exact mem_sUnion.mpr ⟨U i, .inr ⟨i, rfl⟩, hi⟩
    exact mem_sUnion.mpr ⟨_, .inl rfl, hy⟩
  obtain ⟨V, hv, hf⟩ := h.refineCover _ (by
    rintro _ (rfl | ⟨i, rfl⟩)
    · exact isClosed_closure.isOpen_compl
    · exact ho i) hcov
  obtain ⟨n, hn⟩ := hf x
  let S := {v ∈ V n | x ∈ v}
  have : Fintype S := hn.fintype
  have hs : ∀ v : S, ∃ i, v.val ⊆ U i := by
    intro v
    obtain ⟨_, hmem, hsub⟩ := (hv n).refines _ v.property.1
    rcases hmem with rfl | ⟨i, rfl⟩
    · exact (hsub v.property.2 (subset_closure (mem_singleton x))).elim
    exact ⟨i, hsub⟩
  choose f hsub using hs
  refine ⟨Finset.univ.image f, fun y hy ↦ ?_⟩
  obtain ⟨v, hvn, hyv⟩ := mem_sUnion.mp ((hv n).cover.symm ▸ mem_univ y : y ∈ ⋃₀ V n)
  have hx := (specializes_iff_mem_closure.mpr hy).mem_open ((hv n).isOpen v hvn) hyv
  let w : S := ⟨v, hvn, hx⟩
  exact mem_iUnion₂.mpr ⟨f w, Finset.mem_image_of_mem f (Finset.mem_univ w), hsub w hyv⟩

/-- Select closed points below uncovered points in enumeration order. -/
theorem VanDouwenDSpace.of_countable_t0_submeta [Countable X] [T0Space X]
    [SubmetacompactSpace X] : VanDouwenDSpace X := by
  classical
  intro N hn
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨∅, isClosed_empty, subsingleton_empty.isDiscrete,
      eq_univ_of_forall fun x ↦ isEmptyElim x⟩
  obtain ⟨e, he'⟩ := exists_surjective_nat X
  have hp : ∀ n, ∃ p : X, IsClosed ({p} : Set X) ∧ p ∈ closure ({e n} : Set X) := by
    intro n
    let A := closure ({e n} : Set X)
    have : Nonempty A := ⟨⟨e n, subset_closure (mem_singleton _)⟩⟩
    have : CompactSpace A := isCompact_iff_compactSpace.mp
      (isCompact_closure_singleton_of_submeta _)
    obtain ⟨p, h⟩ := (hasClosedPoint_of_compactSpace_t0Space (X := A)).exists_isClosed
    refine ⟨p, ?_, p.property⟩
    simpa using (show IsClosed A from isClosed_closure).isClosedEmbedding_subtypeVal.isClosedMap _ h
  choose p hpc hpe using hp
  let S : ℕ → Set X := Nat.rec (motive := fun _ ↦ Set X) ∅ fun n s ↦
    if ∃ d ∈ s, p n ∈ N d then s else insert (p n) s
  have step (n : ℕ) : S (n + 1) =
      @ite (Set X) (∃ d ∈ S n, p n ∈ N d) (Classical.propDecidable _) (S n)
        (insert (p n) (S n)) := rfl
  have mono : Monotone S := monotone_nat_of_le_succ fun n ↦ by
    rw [step]
    split
    · exact le_rfl
    · exact subset_insert _ _
  have fin (n : ℕ) : (S n).Finite ∧ ∀ y ∈ S n, IsClosed ({y} : Set X) := by
    induction n with
    | zero => exact ⟨finite_empty, fun _ h ↦ False.elim h⟩
    | succ n ih =>
      rw [step]
      split
      · exact ih
      exact ⟨ih.1.insert _, forall_mem_insert.mpr ⟨hpc n, ih.2⟩⟩
  let D := ⋃ n, S n
  have cov : ⋃ d ∈ D, N d = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, rfl⟩ := he' x
    have ha : ∃ d ∈ S (n + 1), p n ∈ N d := by
      rw [step]
      split
      · assumption
      exact ⟨_, mem_insert _ _, (hn _).1⟩
    obtain ⟨d, hd, hp'⟩ := ha
    exact mem_iUnion₂.mpr ⟨d, mem_iUnion.mpr ⟨n + 1, hd⟩,
      (specializes_iff_mem_closure.mpr (hpe n)).mem_open (hn d).2 hp'⟩
  have closed (A : Set X) (ha : A ⊆ D) : IsClosed A := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.mp (cov.symm ▸ mem_univ x : x ∈ ⋃ d ∈ D, N d)
    obtain ⟨n, hdn⟩ := mem_iUnion.mp hd
    have sub : N d ∩ A ⊆ S n := by
      rintro y ⟨hy, hya⟩
      obtain ⟨m, hm⟩ := mem_iUnion.mp (ha hya)
      induction m with
      | zero => exact False.elim hm
      | succ m ih =>
        by_cases h : m < n
        · exact mono h hm
        rw [step] at hm
        split at hm
        · exact ih hm
        next hno =>
          rcases hm with rfl | hm
          · exact (hno ⟨d, mono (le_of_not_gt h) hdn, hy⟩).elim
          exact ih hm
    have hc : IsClosed (N d ∩ A) := by
      rw [← biUnion_of_singleton (N d ∩ A)]
      exact ((fin n).1.subset sub).isClosed_biUnion fun y hy ↦ (fin n).2 y (sub hy)
    exact (hc.closure_subset_iff.mpr Subset.rfl
      ((hn d).2.inter_closure ⟨hxd, hx⟩)).2
  exact ⟨D, closed D Subset.rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun A ha ↦ ⟨A, closed A ha, inter_eq_left.mpr ha⟩, cov⟩

open Filter

/-- Limit point compactness makes every closed discrete kernel finite. -/
theorem VanDouwenDSpace.compact_of_limitPointCompact (h : VanDouwenDSpace X)
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_⟩
  choose f hf using fun x : X ↦ mem_iUnion.mp (hc (mem_univ x))
  obtain ⟨D, hd, he, hu⟩ := h (fun x ↦ U (f x)) fun x ↦ ⟨hf x, ho _⟩
  have hfin : D.Finite := by
    by_contra hi
    obtain ⟨x, hx⟩ := hl D hi
    exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hd, he⟩ x hx
  refine ⟨hfin.toFinset.image f, fun x hx ↦ ?_⟩
  rw [← hu] at hx
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨f y, Finset.mem_image_of_mem f (hfin.mem_toFinset.mpr hy), hxy⟩

end TopologyByExample
