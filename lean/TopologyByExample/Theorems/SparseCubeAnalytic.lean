/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeGreedy
public import TopologyByExample.Theorems.CompactlyAnalyticGroupable

/-!
# Closed discrete kernels in K-analytic spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.SparseCube

namespace Greedy

variable {X : Type*} [TopologicalSpace X] {N : X → Set X}

/-- A compact set can be covered by centres from some finite stage and finitely
many additional centres that are never covered. -/
theorem supplement (hn : ∀ x, x ∈ N x ∧ IsOpen (N x)) {E : ℕ → Set X}
    (hm : Monotone E) {K : Set X} (hk : IsCompact K) :
    ∃ (m : ℕ) (F : Set X), F.Finite ∧ (∀ n, F ⊆ (covered N (E n))ᶜ) ∧
      K ⊆ covered N (E m ∪ F) := by
  classical
  let S := (⋃ n, covered N (E n))ᶜ
  let U := fun i : ℕ × Finset X ↦ covered N (E i.1 ∪ (↑i.2 ∩ S))
  have ho : ∀ i, IsOpen (U i) := fun _ ↦ opened N (fun x ↦ (hn x).2) _
  have hsub : K ⊆ ⋃ i, U i := by
    intro x _
    by_cases h : x ∈ ⋃ n, covered N (E n)
    · obtain ⟨n, hx⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨(n, ∅), mono N subset_union_left hx⟩
    exact mem_iUnion.mpr ⟨(0, {x}), mem_iUnion₂.mpr
      ⟨x, .inr ⟨Finset.mem_singleton_self _, h⟩, (hn x).1⟩⟩
  have hmono : Monotone U := by
    intro i j hij
    apply mono
    exact union_subset_union (hm hij.1)
      (inter_subset_inter (Finset.coe_subset.mpr hij.2) Subset.rfl)
  obtain ⟨i, hi⟩ := hk.elim_directed_cover U ho hsub hmono.directed_le
  exact ⟨i.1, ↑i.2 ∩ S, i.2.finite_toSet.inter_of_left _,
    fun n x hx hx' ↦ hx.2 (mem_iUnion.mpr ⟨n, hx'⟩), hi⟩

/-- A countable family refining neighbourhoods of a compact cover suffices
to produce closed discrete kernels for all open neighbourhood assignments. -/
theorem of_network [T1Space X] (A : ℕ → Set X)
    (ha : ∀ x : X, ∃ K, x ∈ K ∧ IsCompact K ∧
      ∀ U, IsOpen U → K ⊆ U → ∃ j, x ∈ A j ∧ A j ⊆ U) : VanDouwenDSpace X := by
  intro N hn
  let B := fun n : ℕ ↦ A n.unpair.1
  obtain ⟨E, hm, hf, hs, ht⟩ := build N B
  have h : ∀ x, ∃ n, x ∈ covered N (E n) := by
    intro x
    obtain ⟨K, -, hk, ha'⟩ := ha x
    obtain ⟨m, F, hfin, hsub, hK⟩ := supplement hn hm hk
    obtain ⟨j, hx, hj⟩ := ha' _ (opened N (fun x ↦ (hn x).2) _) hK
    let n := Nat.pair j m
    have he : B n = A j := by simp [B, n]
    rw [← he] at hx hj
    exact ⟨n + 1, ht n F hfin (hsub n) (hj.trans <| mono N
      (union_subset_union (hm (Nat.right_le_pair _ _)) Subset.rfl)) hx⟩
  have hd : IsClosed (⋃ n, E n) ∧ IsDiscrete (⋃ n, E n) := by
    refine isClosed_and_discrete_iff.mpr fun x ↦ disjoint_principal_right.mpr ?_
    obtain ⟨n, hn'⟩ := h x
    have ha' : (E n \ {x}).Finite := (hf n).subset sdiff_subset
    refine mem_nhdsWithin.mpr ⟨covered N (E n) ∩ (E n \ {x})ᶜ,
      (opened N (fun x ↦ (hn x).2) _).inter ha'.isClosed.isOpen_compl,
      ⟨hn', fun hh ↦ hh.2 rfl⟩, ?_⟩
    rintro y ⟨⟨hy, hy'⟩, hyx⟩ hmem
    exact hy' ⟨early N hm hs n ⟨hmem, hy⟩, hyx⟩
  refine ⟨_, hd.1, hd.2, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨n, hx⟩ := h x
  exact mono N (subset_iUnion E n) hx

/-- Every T₁ K-analytic space has van Douwen's D property. -/
theorem of_analytic [T1Space X] (h : CompactlyAnalytic X) : VanDouwenDSpace X := by
  obtain ⟨K, hk, hu, hc⟩ := h
  obtain ⟨b, hb, -, hbase⟩ := exists_countable_basis (ℕ → ℕ)
  obtain ⟨a, he⟩ := (hb.insert ∅).exists_eq_range (insert_nonempty _ _)
  apply of_network (fun n ↦ ⋃ y ∈ a n, K y)
  intro x
  obtain ⟨y, hy⟩ := hc x
  refine ⟨K y, hy, hk y, fun U ho hU ↦ ?_⟩
  obtain ⟨s, hs, hy', hs'⟩ := hbase.mem_nhds_iff.mp (hu y U ho hU)
  obtain ⟨n, rfl⟩ := (show s ∈ range a by rw [← he]; exact .inr hs)
  exact ⟨n, mem_iUnion₂.mpr ⟨y, hy', hy⟩, iUnion₂_subset fun _ h' ↦ hs' h'⟩

end Greedy

end TopologyByExample.SparseCube
