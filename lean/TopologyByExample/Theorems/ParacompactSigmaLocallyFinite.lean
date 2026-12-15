/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# Countable paracompactness and a σ-locally finite base give paracompactness

No separation axiom is needed. Let `𝓑 = ⋃ₙ 𝓑ₙ` be a base with each `𝓑ₙ` locally finite, and let
`𝓤` be an open cover. Let `𝓡ₙ ⊆ 𝓑ₙ` be the members of `𝓑ₙ` lying inside some member of `𝓤`,
and `Wₙ = ⋃ 𝓡ₙ`. The sets `Wₙ` form a countable open cover, so they have a locally finite open
refinement `𝓥`. Choosing for each `V ∈ 𝓥` an index `n(V)` with `V ⊆ W_{n(V)}`, the sets `V ∩ B`
with `V ∈ 𝓥` and `B ∈ 𝓡_{n(V)}` form a locally finite open refinement of `𝓤`: near a point only
finitely many `V` occur, and for each of them only finitely many `B ∈ 𝓑_{n(V)}`.

Hence no space is countably paracompact, has a σ-locally finite base, and fails to be
paracompact.

The declarations are in the namespace `TopologyByExample.ParacompactSigmaLocallyFinite`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ParacompactSigmaLocallyFinite

universe u

/-- A countably paracompact space with a σ-locally finite base is paracompact. -/
theorem paracompactSpace_of_sigmaLocallyFiniteBase {X : Type u} [TopologicalSpace X]
    [CountablyParacompactSpace X] [SigmaLocallyFiniteBase X] : ParacompactSpace X := by
  obtain ⟨B, hB, hLF⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  refine ⟨fun α s hso hsU ↦ ?_⟩
  let R : ℕ → Set (Set X) := fun k ↦ {b | b ∈ B k ∧ ∃ a, b ⊆ s a}
  let W : ℕ → Set X := fun k ↦ ⋃₀ R k
  have hBo : ∀ k, ∀ b ∈ B k, IsOpen b := fun k b hb ↦ hB.isOpen (mem_iUnion.2 ⟨k, hb⟩)
  have hWo : ∀ k, IsOpen (W k) := fun k ↦ isOpen_sUnion fun b hb ↦ hBo k b hb.1
  have hWU : ⋃₀ range W = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨a, hxa⟩ := mem_iUnion.1 (hsU.symm ▸ mem_univ x : x ∈ ⋃ a, s a)
    obtain ⟨b, hb, hxb, hba⟩ := hB.exists_subset_of_mem_open hxa (hso a)
    obtain ⟨k, hk⟩ := mem_iUnion.1 hb
    exact ⟨W k, mem_range_self k, b, ⟨hk, a, hba⟩, hxb⟩
  obtain ⟨V, hVo, hVU, hVlf, hVref⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range W) (countable_range W) (by rintro _ ⟨k, rfl⟩; exact hWo k) hWU
  have hn : ∀ v ∈ V, ∃ k, v ⊆ W k := fun v hv ↦ by
    obtain ⟨_, ⟨k, rfl⟩, h⟩ := hVref v hv
    exact ⟨k, h⟩
  choose! n hn using hn
  let β := {p : Set X × Set X // p.1 ∈ V ∧ p.2 ∈ R (n p.1)}
  refine ⟨β, fun p ↦ p.val.1 ∩ p.val.2,
    fun p ↦ (hVo _ p.property.1).inter (hBo _ _ p.property.2.1), ?_, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := (hVU.symm ▸ mem_univ x : x ∈ ⋃₀ V)
    obtain ⟨b, hb, hxb⟩ := hn v hv hxv
    exact mem_iUnion.2 ⟨⟨(v, b), hv, hb⟩, hxv, hxb⟩
  · intro x
    obtain ⟨N₁, hN₁, hF₁⟩ := hVlf x
    have hloc : ∀ k, ∃ N ∈ 𝓝 x, {b | b ∈ B k ∧ (b ∩ N).Nonempty}.Finite := fun k ↦ by
      obtain ⟨N, hN, hfin⟩ := hLF k x
      refine ⟨N, hN, (hfin.image Subtype.val).subset ?_⟩
      rintro b ⟨hb, hbN⟩
      exact ⟨⟨b, hb⟩, hbN, rfl⟩
    choose N hN hNfin using hloc
    let F₁ : Set (Set X) := {v | v ∈ V ∧ (v ∩ N₁).Nonempty}
    have hF₁ : F₁.Finite := (hF₁.image Subtype.val).subset (by
      rintro v ⟨hv, h⟩
      exact ⟨⟨v, hv⟩, h, rfl⟩)
    have hK : (n '' F₁).Finite := hF₁.image n
    refine ⟨N₁ ∩ ⋂ k ∈ n '' F₁, N k,
      inter_mem hN₁ ((biInter_mem hK).2 fun k _ ↦ hN k), ?_⟩
    have hG : (⋃ k ∈ n '' F₁, {b | b ∈ B k ∧ (b ∩ N k).Nonempty}).Finite :=
      hK.biUnion fun k _ ↦ hNfin k
    refine ((hF₁.prod hG).preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨⟨v, b⟩, hv, hb⟩ ⟨y, ⟨hyv, hyb⟩, hyN₁, hyN⟩
    have hvF : v ∈ F₁ := ⟨hv, y, hyv, hyN₁⟩
    refine ⟨hvF, mem_iUnion₂.2 ⟨n v, mem_image_of_mem n hvF, hb.1, y, hyb, ?_⟩⟩
    exact mem_iInter₂.1 hyN (n v) (mem_image_of_mem n hvF)
  · rintro ⟨⟨v, b⟩, hv, hb, a, hba⟩
    exact ⟨a, inter_subset_right.trans hba⟩

end TopologyByExample.ParacompactSigmaLocallyFinite
