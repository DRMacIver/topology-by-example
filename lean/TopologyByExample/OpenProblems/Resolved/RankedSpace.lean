/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.JakovlevSystem
public import TopologyByExample.OpenProblems.Resolved.NbhdSystem

/-!
# The topology of a ranked neighbourhood system

A ranked neighbourhood system gives a locally compact Hausdorff space. Compact sets have bounded
rank, and closed sets of bounded rank are compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RankedSystem

open OpenProblems.Resolved

variable {I : Type} [LinearOrder I] {S : I → Set I} {N : I → (ℕ → Set I) × ℕ}

/-- The neighbourhood system of a ranked system. -/
@[expose] def sys (hN : ∀ x, Good S N x) : NbhdSystem I where
  g m x := (N x).1 m
  self m x := (hN x).self m
  anti x := (hN x).anti
  nbhd _ x _ hy := (hN x).exists_subset hy

/-- Countable infinite sets of bounded rank have accumulation points. -/
theorem exists_acc (hN : ∀ x, Good S N x)
    (hS : ∀ T : Set I, T.Countable → T.Infinite → ∃ x, S x = T ∧ T ⊆ Iio x) {T : Set I}
    (hTc : T.Countable) (hTi : T.Infinite) {n : ℕ} (hn : ∀ y ∈ T, (N y).2 ≤ n) :
    ∃ y, ∀ j, ((N y).1 j ∩ T).Infinite := by
  obtain ⟨x, hxT, hTx⟩ := hS T hTc hTi
  have h2 := (hN x).acc
  rw [hxT] at h2
  rcases h2 hTx hTi ⟨n, fun y hy ↦ hn y hy⟩ with ⟨y, hy⟩ | h3
  exacts [⟨y, hy⟩, ⟨x, h3⟩]

section

variable [TopologicalSpace I] (hN : ∀ x, Good S N x) [(sys hN).Compatible]

include hN

/-- The basic neighbourhoods are closed. -/
theorem isClosed_nbhd (x : I) (m : ℕ) : IsClosed ((N x).1 m) :=
  (sys hN).isClosed fun y hy ↦ (hN x).exists_disjoint (hN y) hy

/-- The space is Hausdorff. -/
theorem t2Space : T2Space I := by
  have h1 : T1Space I := (sys hN).t1Space fun x y hxy ↦ by
    by_cases hy : y ∈ (N x).1 0
    · have h2 : x ∉ (N y).1 0 := fun hx ↦
        ((hN x).lt hy hxy.symm).1.asymm ((hN y).lt hx hxy).1
      obtain ⟨m, hm⟩ := (hN y).exists_disjoint (hN x) h2
      exact ⟨m, fun h ↦ disjoint_left.mp hm h ((hN y).self 0)⟩
    · exact ⟨0, hy⟩
  have h2 : RegularSpace I := (sys hN).regularSpace fun m x y hy ↦
    (hN x).exists_disjoint (hN y) hy
  have h3 : T3Space I := {}
  exact @T25Space.t2Space I _ (@T3Space.t25Space I _ h3)

/-- The first neighbourhoods are compact. -/
theorem isCompact_nbhd [WellFoundedLT I] (x : I) : IsCompact ((N x).1 0) := by
  classical
  induction x using WellFoundedLT.induction with | ind x ih =>
  refine isCompact_of_finite_subcover fun {ι} U hU hxU ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hxU ((hN x).self 0))
  obtain ⟨m, hm⟩ := (sys hN).isOpen_iff.mp (hU i) x hi
  obtain ⟨F, hF, hFN⟩ := (hN x).comp m
  have h1 : IsCompact ((⋃ y ∈ F, (N y.val).1 0) ∩ (N x).1 0) :=
    (hF.isCompact_biUnion fun y _ ↦ ih y.val y.property).inter_right (isClosed_nbhd hN x 0)
  obtain ⟨t, ht⟩ := h1.elim_finite_subcover U hU (inter_subset_right.trans hxU)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  rcases hFN hy with h | h
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hm h⟩
  · obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht ⟨h, hy⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

/-- Compact sets have bounded rank. -/
theorem exists_rank_le {K : Set I} (hK : IsCompact K) : ∃ n, ∀ x ∈ K, (N x).2 ≤ n := by
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x ↦ (N x).1 0) (fun x ↦ (sys hN).isOpen 0 x)
    fun x _ ↦ mem_iUnion.mpr ⟨x, (hN x).self 0⟩
  refine ⟨t.sup fun x ↦ (N x).2, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (ht hx)
  refine le_trans ?_ (Finset.le_sup (f := fun x ↦ (N x).2) hy)
  by_cases h : x = y
  · rw [h]
  · exact ((hN y).lt hxy h).2.le

/-- Closed sets of bounded rank are compact. -/
theorem isCompact_of_rank [WellFoundedLT I]
    (hS : ∀ T : Set I, T.Countable → T.Infinite → ∃ x, S x = T ∧ T ⊆ Iio x) (n : ℕ) :
    ∀ F : Set I, IsClosed F → (∀ x ∈ F, (N x).2 < n) → IsCompact F := by
  induction n with
  | zero =>
    intro F _ hF
    rw [show F = ∅ from eq_empty_of_forall_notMem fun x hx ↦ Nat.not_lt_zero _ (hF x hx)]
    exact isCompact_empty
  | succ n ih =>
    intro F hFc hF
    have hE : {x ∈ F | (N x).2 = n}.Finite := by
      by_contra hinf
      let e := (show {x ∈ F | (N x).2 = n}.Infinite from hinf).natEmbedding
      let T : Set I := range fun k ↦ (e k).val
      have hTE : T ⊆ {x ∈ F | (N x).2 = n} := range_subset_iff.mpr fun k ↦ (e k).property
      have hTi : T.Infinite := infinite_range_of_injective (Subtype.val_injective.comp e.injective)
      have hTc : T.Countable := countable_range _
      obtain ⟨y, hy⟩ := exists_acc hN hS hTc hTi fun y hy ↦ (hTE hy).2.le
      have hyF : y ∈ F := by
        by_contra h
        obtain ⟨j, hj⟩ := (sys hN).isOpen_iff.mp hFc.isOpen_compl y h
        obtain ⟨z, hz, hzT⟩ := (hy j).nonempty
        exact hj hz (hTE hzT).1
      refine hy 0 ((finite_singleton y).subset fun z hz ↦ ?_)
      by_contra hzy
      have h2 := ((hN y).lt hz.1 hzy).2
      rw [(hTE hz.2).2] at h2
      exact (hF y hyF).not_ge h2
    have hU : IsOpen (⋃ x ∈ {x ∈ F | (N x).2 = n}, (N x).1 0) :=
      isOpen_biUnion fun x _ ↦ (sys hN).isOpen 0 x
    have hK := hE.isCompact_biUnion fun x _ ↦ isCompact_nbhd hN x
    refine (hK.union (ih (F \ ⋃ x ∈ {x ∈ F | (N x).2 = n}, (N x).1 0) (hFc.sdiff hU)
      fun x hx ↦ ?_)).of_isClosed_subset hFc fun x hx ↦ ?_
    · exact lt_of_le_of_ne (Nat.le_of_lt_succ (hF x hx.1)) fun h ↦
        hx.2 (mem_iUnion₂.mpr ⟨x, ⟨hx.1, h⟩, (hN x).self 0⟩)
    · by_cases h : x ∈ ⋃ x ∈ {x ∈ F | (N x).2 = n}, (N x).1 0
      exacts [.inl h, .inr ⟨hx, h⟩]

end

end TopologyByExample.RankedSystem
