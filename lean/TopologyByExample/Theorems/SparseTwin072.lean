/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Topology.Connected.TotallyDisconnected
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# `TopologyByExample.Theorems.SparseTwin072`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.LocalBaseBounds
section _Consolidated_001

/-!
# Local bases from components and common specializations

In the locally connected zero-dimensional case, the components themselves form a
locally finite basis. In the ultraconnected case, look at the basic neighbourhoods
of a single point. Among these, the ones meeting only finitely many members of
a given locally finite family already cover the space.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.LocalBaseBounds

variable {X : Type*} [TopologicalSpace X]

section Components

variable [LocallyConnectedSpace X] [ZeroDimensionalSpace X]

omit [LocallyConnectedSpace X] in
private theorem component_subset {x : X} {U : Set X} (hx : x ∈ U) (hu : IsOpen U) :
    connectedComponent x ⊆ U := by
  obtain ⟨V, hv, hxv, hs⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx hu
  exact (hv.connectedComponent_subset hxv).trans hs

/-- The distinct connected components form a locally finite basis. -/
theorem sigmaLocallyFiniteBase : SigmaLocallyFiniteBase X := by
  let B := range (connectedComponent (α := X))
  refine ⟨fun _ ↦ B, ?_, fun _ x ↦ ?_⟩
  · rw [iUnion_const]
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hu ↦
      ⟨connectedComponent x, mem_range_self x, mem_connectedComponent, component_subset hx hu⟩
    rintro _ ⟨x, rfl⟩
    exact isOpen_connectedComponent
  · refine ⟨connectedComponent x, isOpen_connectedComponent.mem_nhds mem_connectedComponent, ?_⟩
    refine (finite_singleton (⟨connectedComponent x, mem_range_self x⟩ : B)).subset ?_
    rintro ⟨_, y, rfl⟩ ⟨z, hz, hx⟩
    exact Subtype.ext ((connectedComponent_eq hz).trans (connectedComponent_eq hx).symm)

/-- Every open set is already closed. -/
theorem extremallyDisconnected : ExtremallyDisconnected X where
  open_closure U hu := by
    have hc : IsClosed U := by
      apply isClosed_of_closure_subset
      intro x hx
      obtain ⟨y, hy, hyu⟩ :=
        mem_closure_iff.mp hx _ isOpen_connectedComponent mem_connectedComponent
      exact component_subset hyu hu ((connectedComponent_eq hy) ▸ mem_connectedComponent)
    rwa [hc.closure_eq]

end Components

/-- Each layer of the basis has only countably many nonempty members. -/
theorem secondCountable [SigmaLocallyFiniteBase X] [UltraconnectedSpace X] :
    SecondCountableTopology X := by
  obtain ⟨B, hb, hf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  apply hb.sdiff_empty.secondCountableTopology
  rcases isEmpty_or_nonempty X with h | hp
  · exact to_countable _
  obtain ⟨p⟩ := hp
  let U := {u ∈ ⋃ n, B n | p ∈ u}
  have hc : U.Countable := by
    apply (countable_iUnion fun n ↦ ((hf n).point_finite p).countable.image Subtype.val).mono
    rintro u ⟨hu, hp⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact mem_iUnion.mpr ⟨n, ⟨u, hn⟩, hp, rfl⟩
  let hits (n : ℕ) (u : Set X) := {b : B n | ((b : Set X) ∩ u).Nonempty}
  have hcount (n : ℕ) :
      (⋃ u ∈ {u ∈ U | (hits n u).Finite}, Subtype.val '' hits n u).Countable :=
    (hc.mono (sep_subset _ _)).biUnion fun _ h ↦ h.2.countable.image _
  apply (countable_iUnion hcount).mono
  rintro s ⟨hs, hne⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hs
  obtain ⟨y, hy⟩ := ne_empty_iff_nonempty.mp hne
  obtain ⟨z, hp, hz⟩ := UltraconnectedSpace.closure_inter_closure_nonempty p y
  obtain ⟨V, hv, hfin⟩ := hf n z
  obtain ⟨u, hub, hzu, huv⟩ := hb.mem_nhds_iff.mp hv
  have ho := hb.isOpen hub
  have hu : u ∈ U := ⟨hub, (specializes_iff_mem_closure.mpr hp).mem_open ho hzu⟩
  have hfu : (hits n u).Finite := hfin.subset fun _ h ↦ h.mono (inter_subset_inter_right _ huv)
  exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨u, ⟨hu, hfu⟩, ⟨s, hn⟩,
    ⟨y, hy, (specializes_iff_mem_closure.mpr hz).mem_open ho hzu⟩, rfl⟩⟩

end TopologyByExample.LocalBaseBounds

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ParacompactSigmaLocallyFinite
section _Consolidated_002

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

end
end _Consolidated_002
