/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparationMore
public import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Order.Disjointed
import Mathlib.Order.Interval.Finset.Nat

/-!
# Separation along a slice of a product

Disjointifying countably many clopen sets lets one choose neighbourhoods
in the second coordinate independently over each piece.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PseudonormalSpace

/-- If `v` has a base of closed neighbourhoods, a countable closed subset of a
zero-dimensional pseudonormal space at level `v` can be separated from the
complement of any open neighbourhood of the slice. -/
theorem separatedNhds_slice {X V : Type*} [TopologicalSpace X] [TopologicalSpace V]
    [PseudonormalSpace X] [ZeroDimensionalSpace X] {v : V}
    (hv : ∀ U : Set V, IsOpen U → v ∈ U →
      ∃ W : Set V, IsOpen W ∧ v ∈ W ∧ closure W ⊆ U)
    {C : Set X} (hC : C.Countable) (hc : IsClosed C)
    {U : Set (X × V)} (hu : IsOpen U) (h : C ×ˢ {v} ⊆ U) :
    SeparatedNhds (C ×ˢ {v}) Uᶜ := by
  rcases C.eq_empty_or_nonempty with rfl | hne
  · rw [empty_prod]
    exact SeparatedNhds.empty_left _
  obtain ⟨x, hx⟩ := hC.exists_eq_range hne
  have boxes (n : ℕ) : ∃ (P : Set X) (W : Set V), IsClopen P ∧ x n ∈ P ∧
      IsOpen W ∧ v ∈ W ∧ P ×ˢ closure W ⊆ U := by
    have hn : x n ∈ C := hx.symm ▸ mem_range_self n
    obtain ⟨A, B, ha, hb, hxa, hvb, hab⟩ :=
      isOpen_prod_iff.mp hu (x n) v (h ⟨hn, rfl⟩)
    obtain ⟨P, hp, hxp, hpa⟩ :=
      (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp ‹_›).exists_subset_of_mem_open
        hxa ha
    obtain ⟨W, hw, hvw, hwb⟩ := hv B hb hvb
    exact ⟨P, W, hp, hxp, hw, hvw, (prod_mono hpa hwb).trans hab⟩
  choose P W hp hxp hw hvw hsub using boxes
  have ho (n : ℕ) : IsOpen (disjointed P n) :=
    (disjointedRec (p := IsClopen) (f := P) (fun _ i ht ↦ ht.diff (hp i)) (hp n)).isOpen
  have cover : C ⊆ ⋃ n, disjointed P n := by
    rw [iUnion_disjointed, hx]
    exact range_subset_iff.mpr fun n ↦ mem_iUnion.mpr ⟨n, hxp n⟩
  obtain ⟨G, H, hg, hh, hcg, hdh, hgh⟩ :=
    out hC hc (isOpen_iUnion ho).isClosed_compl (disjoint_compl_right.mono_left cover)
  refine ⟨⋃ n, (G ∩ disjointed P n) ×ˢ W n,
    H ×ˢ univ ∪ ⋃ n, disjointed P n ×ˢ (closure (W n))ᶜ,
    isOpen_iUnion fun n ↦ (hg.inter (ho n)).prod (hw n),
    (hh.prod isOpen_univ).union (isOpen_iUnion fun n ↦ (ho n).prod isClosed_closure.isOpen_compl),
    ?_, ?_, ?_⟩
  · rintro ⟨a, b⟩ ⟨ha, hb⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (cover ha)
    exact mem_iUnion.mpr ⟨n, ⟨hcg ha, hn⟩, (show b = v from hb).symm ▸ hvw n⟩
  · rintro ⟨a, b⟩ hab
    by_cases ha : a ∈ ⋃ n, disjointed P n
    · obtain ⟨n, hn⟩ := mem_iUnion.mp ha
      exact Or.inr (mem_iUnion.mpr ⟨n, hn,
        fun hb ↦ hab (hsub n ⟨disjointed_subset P n hn, hb⟩)⟩)
    exact Or.inl ⟨hdh ha, mem_univ b⟩
  apply disjoint_left.mpr
  intro z hz hz'
  obtain ⟨n, ⟨hg', hn⟩, hw'⟩ := mem_iUnion.mp hz
  rcases hz' with hz' | hz'
  · exact disjoint_left.mp hgh hg' hz'.1
  obtain ⟨m, hm, hm'⟩ := mem_iUnion.mp hz'
  obtain rfl | hnm := eq_or_ne n m
  · exact hm' (subset_closure hw')
  exact disjoint_left.mp (disjoint_disjointed P hnm) hn hm

end TopologyByExample.PseudonormalSpace
