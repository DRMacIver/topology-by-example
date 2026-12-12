/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import Mathlib.Topology.ShrinkingLemma

/-!
# Finite selections in sequences of open covers

A selection assigns one open set to each cover member. Sets assigned in the same
row must be disjoint, and the sets in a finite number of rows must cover the space.

On compact Hausdorff spaces the binary tests characterize weak infinite-dimensionality.
To characterize property C one allows the number of members in each row to be any
finite number. In both tests the number of rows used may depend on the whole sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u

variable {X : Type u} [TopologicalSpace X] {ι : ℕ → Type}

/-- Each row is an indexed open cover of the same space. -/
def Covers (U : ∀ n, ι n → Set X) : Prop :=
  ∀ n, (∀ i, IsOpen (U n i)) ∧ ∀ x, ∃ i, x ∈ U n i

/-- Disjoint open selections subordinate to the rows cover the space by a finite stage. -/
def Selects (U : ∀ n, ι n → Set X) : Prop :=
  ∃ (V : ∀ n, ι n → Set X) (N : ℕ),
    (∀ n i, IsOpen (V n i) ∧ V n i ⊆ U n i) ∧
    (∀ n, Pairwise (fun i j ↦ Disjoint (V n i) (V n j))) ∧
    ∀ x, ∃ n < N, ∃ i, x ∈ V n i

/-- The test of all sequences of two-member covers. -/
def BinaryTest (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Bool → Set X, Covers U → Selects U

/-- The test allowing the finite arity of a cover to vary with its index. -/
def FiniteTest (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (m : ℕ → ℕ) (U : ∀ n, Fin (m n) → Set X), Covers U → Selects U

private theorem finite_stage [CompactSpace X] (V : ∀ n, ι n → Set X)
    (ho : ∀ n i, IsOpen (V n i)) (hc : ∀ x, ∃ n i, x ∈ V n i) :
    ∃ N : ℕ, ∀ x, ∃ n < N, ∃ i, x ∈ V n i := by
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun n ↦ ⋃ i, V n i)
    (fun n ↦ isOpen_iUnion (ho n)) (fun x _ ↦ by simpa using hc x)
  obtain ⟨b, hb⟩ := s.finite_toSet.bddAbove
  refine ⟨b + 1, fun x ↦ ?_⟩
  obtain ⟨n, hn, h⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact ⟨n, Nat.lt_succ_of_le (hb hn), mem_iUnion.mp h⟩

/-- A disjoint refinement can be grouped by the cover members it refines. -/
theorem selects_of_propertyC [CompactSpace X] (hc : IsCSpace X)
    {U : ∀ n, ι n → Set X} (hu : Covers U) : Selects U := by
  obtain ⟨W, hw, hcov⟩ := hc (fun n ↦ range (U n)) (fun n ↦ by
    refine ⟨?_, eq_univ_of_forall fun x ↦ ?_⟩
    · rintro _ ⟨i, rfl⟩
      exact (hu n).1 i
    · obtain ⟨i, hi⟩ := (hu n).2 x
      exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩)
  have key (n : ℕ) (w : W n) : ∃ i, w.val ⊆ U n i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := ((hw n).1 _ w.property).2
    exact ⟨i, hi⟩
  choose label hl using key
  let V (n : ℕ) (i : ι n) := ⋃ w : W n, ⋃ _ : label n w = i, w.val
  have ho (n : ℕ) (i : ι n) : IsOpen (V n i) :=
    isOpen_iUnion fun w ↦ isOpen_iUnion fun _ ↦ ((hw n).1 _ w.property).1
  have hfull (x : X) : ∃ n i, x ∈ V n i := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃ n, ⋃₀ W n)
    obtain ⟨w, hwm, hxw⟩ := mem_sUnion.mp hn
    exact ⟨n, label n ⟨w, hwm⟩, mem_iUnion₂.mpr ⟨⟨w, hwm⟩, rfl, hxw⟩⟩
  obtain ⟨N, hN⟩ := finite_stage V ho hfull
  refine ⟨V, N, fun n i ↦ ⟨ho n i, ?_⟩, ?_, hN⟩
  · intro x hx
    obtain ⟨w, rfl, hwx⟩ := mem_iUnion₂.mp hx
    exact hl n w hwx
  · intro n i j hij
    apply Set.disjoint_left.mpr
    intro x hxi hxj
    obtain ⟨v, rfl, hv⟩ := mem_iUnion₂.mp hxi
    obtain ⟨w, rfl, hw'⟩ := mem_iUnion₂.mp hxj
    exact Set.disjoint_left.mp ((hw n).2 v.property w.property
      (fun he ↦ hij (congrArg (label n) (Subtype.ext he)))) hv hw'

private theorem finite_cover [CompactSpace X] (W : Set (Set X))
    (ho : ∀ w ∈ W, IsOpen w) (hc : ⋃₀ W = univ) :
    ∃ (m : ℕ) (U : Fin m → Set X), (∀ i, U i ∈ W) ∧ ∀ x, ∃ i, x ∈ U i := by
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun w : W ↦ w.val)
    (fun w ↦ ho _ w.property) (by simpa [sUnion_eq_iUnion] using hc.ge)
  refine ⟨s.card, fun i ↦ (s.equivFin.symm i).val.val,
    fun i ↦ (s.equivFin.symm i).val.property, fun x ↦ ?_⟩
  obtain ⟨w, hw, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact ⟨s.equivFin ⟨w, hw⟩, by simpa using hx⟩

/-- On compact spaces a sequence of finite covers suffices to test property C. -/
theorem propertyC_iff_finiteTest [CompactSpace X] : IsCSpace X ↔ FiniteTest X := by
  refine ⟨fun h _ _ hu ↦ selects_of_propertyC h hu, ?_⟩
  intro h W hw
  choose m U hU hcov using fun n ↦ finite_cover (W n) (hw n).1 (hw n).2
  obtain ⟨V, N, hv, hd, hc⟩ := h m U fun n ↦
    ⟨fun i ↦ (hw n).1 _ (hU n i), hcov n⟩
  refine ⟨fun n ↦ range (V n), fun n ↦ ⟨?_, ?_⟩, eq_univ_of_forall fun x ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨(hv n i).1, U n i, hU n i, (hv n i).2⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    exact hd n (fun he ↦ hij (congrArg (V n) he))
  · obtain ⟨n, _, i, hi⟩ := hc x
    exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩⟩

/-- For binary covers the two disjoint neighborhoods of the opposite complements
supply the two selections in each row. -/
theorem binaryTest_of_weak [CompactSpace X] (hw : IsWeaklyInfiniteDimensional X) :
    BinaryTest X := by
  intro U hu
  obtain ⟨A, B, h, hc⟩ := hw (fun n ↦ (U n true)ᶜ) (fun n ↦ (U n false)ᶜ) (fun n ↦ by
    refine ⟨((hu n).1 true).isClosed_compl, ((hu n).1 false).isClosed_compl,
      Set.disjoint_left.mpr fun x ha hb ↦ ?_⟩
    obtain ⟨b, hxb⟩ := (hu n).2 x
    cases b
    · exact hb hxb
    · exact ha hxb)
  let V (n : ℕ) (b : Bool) := if b then B n else A n
  have ho (n : ℕ) (b : Bool) : IsOpen (V n b) ∧ V n b ⊆ U n b := by
    obtain ⟨ha, hb, hd, hta, hfb⟩ := h n
    cases b
    · exact ⟨ha, disjoint_compl_right_iff_subset.mp (hd.mono_right hfb)⟩
    · exact ⟨hb, disjoint_compl_right_iff_subset.mp (hd.symm.mono_right hta)⟩
  have hfull (x : X) : ∃ n b, x ∈ V n b := by
    by_contra! hn
    apply Set.eq_empty_iff_forall_notMem.mp hc x
    exact mem_iInter.mpr fun n hx ↦ hx.elim (hn n false) (hn n true)
  obtain ⟨N, hN⟩ := finite_stage V (fun n i ↦ (ho n i).1) hfull
  refine ⟨V, N, ho, ?_, hN⟩
  intro n i j hij
  cases i <;> cases j
  · exact (hij rfl).elim
  · exact (h n).2.2.1
  · exact (h n).2.2.1.symm
  · exact (hij rfl).elim

/-- Shrink the selected open sets to a closed cover. In each row adjoin the original
closed pair to the two shrunk sets, then separate by normality. -/
theorem weak_of_binaryTest [NormalSpace X] (h : BinaryTest X) :
    IsWeaklyInfiniteDimensional X := by
  intro A B hab
  let U (n : ℕ) (b : Bool) := if b then (A n)ᶜ else (B n)ᶜ
  have hu : Covers U := by
    intro n
    obtain ⟨ha, hb, hd⟩ := hab n
    constructor
    · rintro (_ | _)
      · exact hb.isOpen_compl
      · exact ha.isOpen_compl
    · intro x
      by_cases hx : x ∈ A n
      · exact ⟨false, Set.disjoint_left.mp hd hx⟩
      · exact ⟨true, hx⟩
  obtain ⟨V, N, hv, hd, hc⟩ := h U hu
  let W (p : Fin N × Bool) := V p.1 p.2
  have hfull : ⋃ p, W p = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn, b, hb⟩ := hc x
    exact mem_iUnion.mpr ⟨(⟨n, hn⟩, b), hb⟩
  obtain ⟨C, hcU, hcl, hsub⟩ := exists_iUnion_eq_closed_subset (u := W)
    (fun p ↦ (hv p.1 p.2).1) (fun _ ↦ toFinite _) hfull
  have sep (n : ℕ) : ∃ S T : Set X,
      (IsOpen S ∧ IsOpen T ∧ Disjoint S T ∧ A n ⊆ S ∧ B n ⊆ T) ∧
      ∀ h : n < N, ∀ b, C (⟨n, h⟩, b) ⊆ S ∪ T := by
    obtain ⟨ha, hb, hd'⟩ := hab n
    by_cases hn : n < N
    · let i : Fin N := ⟨n, hn⟩
      have hdis : Disjoint (A n ∪ C (i, false)) (B n ∪ C (i, true)) := by
        rw [Set.disjoint_union_left, Set.disjoint_union_right, Set.disjoint_union_right]
        refine ⟨⟨hd', ?_⟩, ?_, ?_⟩
        · exact Set.disjoint_left.mpr fun _ hx hy ↦ (hv n true).2 (hsub (i, true) hy) hx
        · exact Set.disjoint_left.mpr fun _ hx hy ↦ (hv n false).2 (hsub (i, false) hx) hy
        · exact (hd n (show false ≠ true by decide)).mono (hsub _) (hsub _)
      obtain ⟨S, T, hs, ht, has, hbt, hst⟩ :=
        normal_separation (ha.union (hcl _)) (hb.union (hcl _)) hdis
      refine ⟨S, T, ⟨hs, ht, hst, subset_union_left.trans has, subset_union_left.trans hbt⟩, ?_⟩
      rintro _ (_ | _) x hx
      · exact Or.inl (has (Or.inr hx))
      · exact Or.inr (hbt (Or.inr hx))
    · obtain ⟨S, T, hs, ht, has, hbt, hst⟩ := normal_separation ha hb hd'
      exact ⟨S, T, ⟨hs, ht, hst, has, hbt⟩, fun h ↦ (hn h).elim⟩
  choose S T hst hcover using sep
  refine ⟨S, T, hst, Set.eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  obtain ⟨⟨i, b⟩, hb⟩ := mem_iUnion.mp (hcU.symm ▸ mem_univ x : x ∈ ⋃ p, C p)
  exact mem_iInter.mp hx i (hcover i i.isLt b hb)

/-- Weak infinite-dimensionality is the binary version of the finite-cover test. -/
theorem weak_iff_binaryTest [CompactSpace X] [NormalSpace X] :
    IsWeaklyInfiniteDimensional X ↔ BinaryTest X :=
  ⟨binaryTest_of_weak, weak_of_binaryTest⟩

/-- Property C implies weak infinite-dimensionality for compact normal spaces. -/
theorem weak_of_propertyC [CompactSpace X] [NormalSpace X] (h : IsCSpace X) :
    IsWeaklyInfiniteDimensional X :=
  weak_of_binaryTest fun _ hu ↦ selects_of_propertyC h hu

end TopologyByExample.OpenProblems.CoverTests
