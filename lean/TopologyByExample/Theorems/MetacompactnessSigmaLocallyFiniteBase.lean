/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import Mathlib.Tactic.TypeStar

/-!
# Countable metacompactness with a σ-locally finite base

A countably metacompact space with a σ-locally finite base is metacompact
(`TopologyByExample.metacompactSpace_of_countablyMetacompactSpace_of_sigmaLocallyFiniteBase`).
Given an open cover `U` and the layers `B n` of the base, let `C n` be the members of `B n` lying
in some member of `U`, and `W n` the union of the `C k` with `k ≤ n`. The increasing open sets
`W n` cover the space; a point-finite open refinement `V` of them gives the point-finite open
refinement `{v ∩ b : v ∈ V, b ∈ C k, k ≤ n(v)}` of `U`, where `v ⊆ W (n v)`. Only the point
finiteness of each layer is used. This is the classical argument and is not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countably metacompact space with a σ-locally finite base is metacompact. -/
theorem metacompactSpace_of_countablyMetacompactSpace_of_sigmaLocallyFiniteBase
    [CountablyMetacompactSpace X] [SigmaLocallyFiniteBase X] : MetacompactSpace X := by
  obtain ⟨B, hB, hBf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  refine ⟨fun U hUo hU ↦ ?_⟩
  let C : ℕ → Set (Set X) := fun n ↦ {b | b ∈ B n ∧ ∃ u ∈ U, b ⊆ u}
  let W : ℕ → Set X := fun n ↦ ⋃ k ∈ Iic n, ⋃₀ C k
  have hBo : ∀ n, ∀ b ∈ B n, IsOpen b := fun n b hb ↦ hB.isOpen (mem_iUnion.2 ⟨n, hb⟩)
  have hWo : ∀ n, IsOpen (W n) := fun n ↦
    isOpen_biUnion fun k _ ↦ isOpen_sUnion fun b hb ↦ hBo k b hb.1
  have hWcov : ⋃₀ range W = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hU ▸ mem_univ x : x ∈ ⋃₀ U)
    obtain ⟨b, hb, hxb, hbu⟩ := hB.exists_subset_of_mem_open hxu (hUo u hu)
    obtain ⟨k, hk⟩ := mem_iUnion.1 hb
    exact mem_sUnion.2 ⟨W k, mem_range_self k,
      mem_biUnion (x := k) (mem_Iic.2 le_rfl) (mem_sUnion.2 ⟨b, ⟨hk, u, hu, hbu⟩, hxb⟩)⟩
  obtain ⟨V, hVo, hVcov, hVfin, hVW⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (range W) (countable_range W) (forall_mem_range.2 hWo) hWcov
  have hVW' : ∀ v ∈ V, ∃ m, v ⊆ W m := fun v hv ↦ by
    obtain ⟨_, ⟨m, rfl⟩, hm⟩ := hVW v hv
    exact ⟨m, hm⟩
  choose! n hn using hVW'
  let V' : Set (Set X) :=
    {s | ∃ v ∈ V, ∃ k ∈ Iic (n v), ∃ b ∈ C k, s = v ∩ b}
  refine ⟨V', ?_, ?_, fun x ↦ ?_, ?_⟩
  · rintro _ ⟨v, hv, k, -, b, hb, rfl⟩
    exact (hVo v hv).inter (hBo k b hb.1)
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ x : x ∈ ⋃₀ V)
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 (hn v hv hxv)
    obtain ⟨b, hb, hxb⟩ := mem_sUnion.1 hxk
    exact mem_sUnion.2 ⟨v ∩ b, ⟨v, hv, k, hk, b, hb, rfl⟩, hxv, hxb⟩
  · -- The members of `V'` through `x` come from finitely many `v` and finitely many `b`.
    have hVx : {v | v ∈ V ∧ x ∈ v}.Finite := by
      refine ((hVfin x).image Subtype.val).subset ?_
      rintro v ⟨hv, hxv⟩
      exact ⟨⟨v, hv⟩, hxv, rfl⟩
    have hBx : ∀ k, {b | b ∈ B k ∧ x ∈ b}.Finite := fun k ↦ by
      refine (((hBf k).point_finite x).image Subtype.val).subset ?_
      rintro b ⟨hb, hxb⟩
      exact ⟨⟨b, hb⟩, hxb, rfl⟩
    have hfin : {s | s ∈ V' ∧ x ∈ s}.Finite := by
      refine (hVx.biUnion fun v _ ↦ (finite_Iic (n v)).biUnion fun k _ ↦
        (hBx k).image fun b ↦ v ∩ b).subset ?_
      rintro _ ⟨⟨v, hv, k, hk, b, hb, rfl⟩, hxv, hxb⟩
      exact mem_biUnion (x := v) ⟨hv, hxv⟩ <| mem_biUnion (x := k) hk ⟨b, ⟨hb.1, hxb⟩, rfl⟩
    exact (hfin.preimage Subtype.val_injective.injOn).subset fun v hv ↦ ⟨v.property, hv⟩
  · rintro _ ⟨v, -, k, -, b, ⟨-, u, hu, hbu⟩, rfl⟩
    exact ⟨u, hu, inter_subset_right.trans hbu⟩

end TopologyByExample
