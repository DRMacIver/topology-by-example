/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.Metacompactness

/-!
# Countably paracompact spaces with a σ-locally finite base are metacompact (TBE-OP-10165)

Let `B = ⋃ n, B n` be a base with every `B n` locally finite, and let `𝒰` be an open cover. Let
`R n` be the members of `B n` contained in some member of `𝒰`, and `G n` the union of all members
of `R k` for `k ≤ n`. The sets `G n` form a countable open cover, so they have a locally finite
open refinement `𝒱`; for each `V ∈ 𝒱` choose `N V` with `V ⊆ G (N V)`. The sets `V ∩ b` with
`V ∈ 𝒱` and `b ∈ R k` for some `k ≤ N V` form an open cover refining `𝒰`, and each point lies in
only finitely many of them, because it lies in only finitely many `V ∈ 𝒱` and in only finitely
many members of each `B k`. No separation axiom is assumed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10165

variable {X : Type*} [TopologicalSpace X]

/-- A locally finite family of sets, indexed by itself, has only finitely many members containing
a given point. -/
theorem finite_mem_of_locallyFinite {s : Set (Set X)} (hs : LocallyFinite fun b : s ↦ (b : Set X))
    (x : X) : {b ∈ s | x ∈ b}.Finite := by
  refine ((hs.point_finite x).image Subtype.val).subset ?_
  rintro b ⟨hb, hxb⟩
  exact ⟨⟨b, hb⟩, hxb, rfl⟩

/-- A countably paracompact space with a σ-locally finite base is metacompact. -/
theorem metacompactSpace [CountablyParacompactSpace X] [SigmaLocallyFiniteBase X] :
    MetacompactSpace X := by
  obtain ⟨B, hB, hBlf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  refine ⟨fun U hUo hUcov ↦ ?_⟩
  let R : ℕ → Set (Set X) := fun n ↦ {b ∈ B n | ∃ u ∈ U, b ⊆ u}
  let G : ℕ → Set X := fun n ↦ ⋃ k ∈ Iic n, ⋃₀ R k
  have hRo : ∀ k, ∀ b ∈ R k, IsOpen b := fun k b hb ↦ hB.isOpen (mem_iUnion.2 ⟨k, hb.1⟩)
  have hGo : ∀ n, IsOpen (G n) := fun n ↦
    isOpen_biUnion fun k _ ↦ isOpen_sUnion fun b hb ↦ hRo k b hb
  have hGcov : ⋃₀ range G = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hUcov.symm ▸ mem_univ x : x ∈ ⋃₀ U)
    obtain ⟨b, hb, hxb, hbu⟩ := hB.exists_subset_of_mem_open hxu (hUo u hu)
    obtain ⟨k, hbk⟩ := mem_iUnion.1 hb
    exact mem_sUnion.2 ⟨G k, mem_range_self k,
      mem_biUnion self_mem_Iic (mem_sUnion.2 ⟨b, ⟨hbk, u, hu, hbu⟩, hxb⟩)⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range G) (countable_range G) (by rintro _ ⟨n, rfl⟩; exact hGo n) hGcov
  have hN : ∀ v ∈ V, ∃ n, v ⊆ G n := by
    intro v hv
    obtain ⟨_, ⟨n, rfl⟩, hvg⟩ := hVref v hv
    exact ⟨n, hvg⟩
  choose! N hN using hN
  let W : Set (Set X) := {w | ∃ v ∈ V, ∃ k ∈ Iic (N v), ∃ b ∈ R k, w = v ∩ b}
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · rintro w ⟨v, hv, k, -, b, hb, rfl⟩
    exact (hVo v hv).inter (hRo k b hb)
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov.symm ▸ mem_univ x : x ∈ ⋃₀ V)
    obtain ⟨k, hk, b, hb, hxb⟩ : ∃ k ∈ Iic (N v), ∃ b ∈ R k, x ∈ b := by
      simpa [G] using hN v hv hxv
    exact mem_sUnion.2 ⟨v ∩ b, ⟨v, hv, k, hk, b, hb, rfl⟩, hxv, hxb⟩
  · intro x
    have hVx := finite_mem_of_locallyFinite hVlf x
    have hS : (⋃ v ∈ {v ∈ V | x ∈ v}, ⋃ k ∈ Iic (N v),
        (fun b ↦ v ∩ b) '' {b ∈ B k | x ∈ b}).Finite :=
      hVx.biUnion fun v _ ↦ (finite_Iic _).biUnion fun k _ ↦
        (finite_mem_of_locallyFinite (hBlf k) x).image _
    refine (hS.preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨w, v, hv, k, hk, b, hb, rfl⟩ hx
    simp only [mem_ofPred_eq] at hx
    simp only [mem_preimage, mem_iUnion, mem_image, mem_ofPred_eq, exists_prop]
    exact ⟨v, ⟨hv, hx.1⟩, k, hk, b, ⟨hb.1, hx.2⟩, rfl⟩
  · rintro w ⟨v, -, k, -, b, ⟨-, u, hu, hbu⟩, rfl⟩
    exact ⟨u, hu, inter_subset_right.trans hbu⟩

/-- `TBE-OP-10165` has a negative answer: every countably paracompact space with a σ-locally
finite base is metacompact. -/
theorem not_curated100Frontier10165 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10165 := by
  rintro ⟨X, _, hc, hb, hm⟩
  exact hm metacompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10165
