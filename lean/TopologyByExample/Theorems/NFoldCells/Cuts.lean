/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NFoldCells.Minimal
public import Mathlib.Data.Fin.Tuple.Basic

/-!
# Passing to a relative frontier

If a compact set fails the partition test with d + 1 pairs, there are two
points such that every cut between them has a remainder failing the test
with d pairs. In completely normal spaces this applies to relative frontiers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NFoldCells

variable {P : Type*} [TopologicalSpace P] {d : ℕ} {K A B C : Set P}

/-- Disjoint open neighborhoods leaving only a thin part of the compact set. -/
def Cut (K : Set P) (d : ℕ) (A B : Set P) : Prop :=
  ∃ U V : Set P, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V ∧ Thin (K \ (U ∪ V)) d

/-- Either of the two sides may be taken first. -/
theorem Cut.symm (h : Cut K d A B) : Cut K d B A := by
  obtain ⟨U, V, hu, hv, ha, hb, hd, ht⟩ := h
  exact ⟨V, U, hv, hu, hb, ha, hd.symm, union_comm U V ▸ ht⟩

section Normal

variable [NormalSpace P]

/-- Combining cuts on one side keeps the remainder thin. -/
theorem Cut.union (hk : IsClosed K) (h : Cut K d A C) (h' : Cut K d B C) :
    Cut K d (A ∪ B) C := by
  obtain ⟨U, V, hu, hv, ha, hc, hd, ht⟩ := h
  obtain ⟨U', V', hu', hv', hb, hc', hd', ht'⟩ := h'
  refine ⟨U ∪ U', V ∩ V', hu.union hu', hv.inter hv', union_subset_union ha hb,
    subset_inter hc hc', disjoint_union_left.mpr
      ⟨hd.mono_right inter_subset_left, hd'.mono_right inter_subset_right⟩,
    (ht.union ht' (hk.sdiff (hu.union hv))).mono ?_⟩
  intro x hx
  by_cases h : x ∈ V
  · exact Or.inr ⟨hx.1, fun hv ↦ hx.2
      (hv.elim (fun e ↦ Or.inl (Or.inr e)) (fun e ↦ Or.inr ⟨h, e⟩))⟩
  · exact Or.inl ⟨hx.1, fun hv ↦ hv.elim (fun e ↦ hx.2 (Or.inl (Or.inl e))) h⟩

/-- Compactness converts cuts from points into a cut from a compact set. -/
theorem cut_compact (hk : IsClosed K) (ha : IsCompact A)
    (h : ∀ x ∈ A, Cut K d {x} B) : Cut K d A B := by
  refine ha.induction_on (p := fun S ↦ Cut K d S B) ?_ ?_
    (fun _ _ h h' ↦ Cut.union hk h h') ?_
  · refine ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _, by simp,
      thin_empty.mono ?_⟩
    exact fun x hx ↦ (hx.2 (Or.inr (mem_univ x))).elim
  · intro S T hs ht
    obtain ⟨U, V, hu, hv, ha, hb, hd, hw⟩ := ht
    exact ⟨U, V, hu, hv, hs.trans ha, hb, hd, hw⟩
  · intro x hx
    obtain ⟨U, V, hu, hv, ha, hb, hd, hw⟩ := h x hx
    exact ⟨U, mem_nhdsWithin_of_mem_nhds (hu.mem_nhds (ha rfl)),
      U, V, hu, hv, subset_rfl, hb, hd, hw⟩

omit [NormalSpace P] in
/-- A cut for the first pair and solutions on its remainder solve all tests. -/
theorem Avoids.of_cut {A B : Fin (d + 1) → Set P} (ht : Tests A B)
    (h : Cut K d (A 0) (B 0)) : Avoids K A B := by
  obtain ⟨U, V, hu, hv, ha, hb, hd, hw⟩ := h
  obtain ⟨U', V', he, hc⟩ := hw (fun i ↦ A i.succ) (fun i ↦ B i.succ) (fun i ↦ ht i.succ)
  let W : Fin (d + 1) → Set P := Fin.cons U U'
  let Z : Fin (d + 1) → Set P := Fin.cons V V'
  refine ⟨W, Z, ?_, ?_⟩
  · intro i
    cases i using Fin.cases with
    | zero => exact ⟨hu, hv, ha, hb, hd⟩
    | succ j => simpa only [W, Z, Fin.cons_succ] using he j
  · intro x hx
    by_cases h : x ∈ U ∪ V
    · exact mem_iUnion.mpr ⟨0, h⟩
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (hc ⟨hx, h⟩)
      exact mem_iUnion.mpr ⟨j.succ, by simpa only [W, Z, Fin.cons_succ] using hj⟩

end Normal

section Compact

variable [CompactSpace P] [T2Space P]

/-- If one point is outside the compact set we can cover that set with a
single side of the separation. -/
theorem cut_outside (hk : IsClosed K) {x y : P} (hxy : x ≠ y) (hx : x ∉ K) :
    Cut K d {x} {y} := by
  have hd : Disjoint {x} (insert y K) := disjoint_singleton_left.mpr
    (fun h ↦ h.elim hxy hx)
  have hc : IsClosed (insert y K) := by
    rw [← singleton_union]
    exact isClosed_singleton.union hk
  obtain ⟨U, V, hu, hv, ha, hb, hd'⟩ := normal_separation isClosed_singleton hc hd
  exact ⟨U, V, hu, hv, ha, (singleton_subset_iff.mpr (hb (mem_insert y K))), hd',
    thin_empty.mono (fun _ hz ↦ (hz.2 (Or.inr (hb (Or.inr hz.1)))).elim)⟩

/-- Some pair of points cannot be cut with a thin remainder. -/
theorem exists_no_cut (hk : IsClosed K) (hn : ¬ Thin K (d + 1)) :
    ∃ x ∈ K, ∃ y ∈ K, x ≠ y ∧ ¬ Cut K d {x} {y} := by
  by_contra! h
  apply hn
  intro A B ht
  obtain ⟨ha, hb, hd⟩ := ht 0
  apply Avoids.of_cut ht
  refine cut_compact hk ha.isCompact fun x hx ↦ Cut.symm ?_
  refine cut_compact hk hb.isCompact fun y hy ↦ ?_
  have hxy : x ≠ y := fun e ↦ disjoint_left.mp hd hx (e.symm ▸ hy)
  by_cases h₁ : x ∈ K
  · by_cases h₂ : y ∈ K
    · exact (h x h₁ y h₂ hxy).symm
    · exact cut_outside hk hxy.symm h₂
  · exact (cut_outside hk hxy h₁).symm

end Compact

/-- The boundary within K of a test given by an open subset of the ambient space. -/
def boundary (K U : Set P) := closure (K ∩ U) \ U

/-- A separating relative frontier cannot be thin when the points admit no thin cut. -/
theorem not_thin_boundary [CompletelyNormalSpace P] {x y : P} (hx : x ∈ K) (hy : y ∈ K)
    (hn : ¬ Cut K d {x} {y}) {U : Set P} (hu : IsOpen U) (hux : x ∈ U)
    (huy : y ∉ closure U) : ¬ Thin (boundary K U) d := by
  intro ht
  let A := K ∩ U
  let B := K \ closure A
  have hd : Disjoint (closure A) B := disjoint_left.mpr (fun _ h hb ↦ hb.2 h)
  have hd' : Disjoint A (closure B) := by
    have hs : closure B ⊆ Uᶜ := closure_minimal
      (fun _ h hu ↦ h.2 (subset_closure ⟨h.1, hu⟩)) hu.isClosed_compl
    exact disjoint_left.mpr (fun _ h hb ↦ hs hb h.2)
  obtain ⟨S, T, hs, ht', ha, hb, hd''⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal hd hd')
  apply hn
  refine ⟨S, T, hs, ht', singleton_subset_iff.mpr (ha ⟨hx, hux⟩),
    singleton_subset_iff.mpr (hb ⟨hy, fun h ↦ huy (closure_mono inter_subset_right h)⟩),
    hd'', ht.mono ?_⟩
  intro z hz
  exact ⟨by_contra fun h ↦ hz.2 (Or.inr (hb ⟨hz.1, h⟩)),
    fun h ↦ hz.2 (Or.inl (ha ⟨hz.1, h⟩))⟩

end TopologyByExample.NFoldCells
