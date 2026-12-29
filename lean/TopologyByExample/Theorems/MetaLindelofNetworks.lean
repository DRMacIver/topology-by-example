/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.StarCountableCovers
import TopologyByExample.Theorems.PatchingKNetworks

/-!
# Local countability properties in meta-Lindelöf spaces

Point-countable open covers by separable sets have countable components
in their intersection graphs. Numbering local bases or networks within
these components yields locally finite layers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem StarCountableCover.layers_of_subspaces {V : Set (Set X)}
    (h : StarCountableCover (fun i : V ↦ i.val))
    (N : ∀ i : V, Set (Set i.val)) (hc : ∀ i, (N i).Countable) :
    ∃ L : ℕ → Set (Set X), (⋃ n, L n) = (⋃ i : V, (Subtype.val '' ·) '' N i) ∧
      ∀ n, LocallyFinite (fun b : L n ↦ b.val) :=
  h.locallyFinite_layers _ (fun i ↦ (hc i).image _)
    (by rintro i _ ⟨s, _, rfl⟩ _ ⟨x, _, rfl⟩; exact x.property)

variable [MetaLindelofSpace X]

/-- Separable neighbourhoods make point-countable open refinements locally countable. -/
theorem LocallySeparableSpace.paraLindelof [h : LocallySeparableSpace X] :
    ParaLindelofSpace X :=
  MetaLindelofSpace.paraLindelof_of_separable_nhds h.out

/-- A meta-Lindelöf space with countable networks on neighbourhoods has
a σ-locally finite network. -/
theorem LocallyCountableNetwork.sigmaLocallyFinite [h : LocallyCountableNetwork X] :
    SigmaLocallyFiniteNetwork X := by
  have hl (x : X) : ∃ s ∈ 𝓝 x, ∀ v ⊆ s, CountableNetwork v ∧ SeparableSpace v := by
    obtain ⟨s, hs, hc⟩ := h.out x
    refine ⟨s, hs, fun v hv ↦ ?_⟩
    have hn := CountableNetwork.of_isInducing (IsEmbedding.inclusion hv).isInducing
    have := CountableNetwork.hereditarilySeparable (X := v)
    exact ⟨hn, CompactHausdorff.hereditarilySeparable_separable⟩
  obtain ⟨V, hv, hc⟩ := MetaLindelofSpace.exists_starCountableCover
    (fun v : Set X ↦ CountableNetwork v) hl
  choose N hm hn using fun i : V ↦ (hc i).out
  obtain ⟨L, he, hf⟩ := hv.layers_of_subspaces N hm
  refine ⟨L, ?_, hf⟩
  rw [he]
  intro x U ho hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hv.cover.ge (mem_univ x))
  obtain ⟨b, hb, hxb, hbu⟩ := hn i ⟨x, hi⟩ _ (ho.preimage continuous_subtypeVal) hx
  exact ⟨_, mem_iUnion.mpr ⟨i, b, hb, rfl⟩, ⟨_, hxb, rfl⟩, image_subset_iff.mpr hbu⟩

/-- A meta-Lindelöf space with countable k-networks on neighbourhoods has
a σ-locally finite k-network. -/
theorem LocallyCountableKNetwork.sigmaLocallyFinite [h : LocallyCountableKNetwork X] :
    SigmaLocallyFiniteKNetwork X := by
  have hl (x : X) : ∃ s ∈ 𝓝 x, ∀ v ⊆ s, CountableKNetwork v ∧ SeparableSpace v := by
    obtain ⟨s, hs, hc⟩ := h.out x
    refine ⟨s, hs, fun v hv ↦ ?_⟩
    have hn := CountableKNetwork.of_isInducing (IsEmbedding.inclusion hv).isInducing
    have := CountableKNetwork.network (X := v)
    have := CountableNetwork.hereditarilySeparable (X := v)
    exact ⟨hn, CompactHausdorff.hereditarilySeparable_separable⟩
  obtain ⟨V, hv, hc⟩ := MetaLindelofSpace.exists_starCountableCover
    (fun v : Set X ↦ CountableKNetwork v) hl
  choose N hm hn using fun i : V ↦ (hc i).out
  obtain ⟨L, he, hf⟩ := hv.layers_of_subspaces N hm
  refine ⟨L, ?_, hf⟩
  rw [he]
  refine IsKNetwork.of_countable_neighbourhoods (fun x ↦ ?_) hm hn
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hv.cover.ge (mem_univ x))
  exact ⟨i.val, i.property, mem_interior_iff_mem_nhds.mpr ((hv.isOpen i).mem_nhds hi)⟩

/-- A locally second countable meta-Lindelöf space has a σ-locally finite basis. -/
theorem LocallySecondCountableSpace.sigmaLocallyFiniteBase [h : LocallySecondCountableSpace X] :
    SigmaLocallyFiniteBase X := by
  have hl (x : X) : ∃ s ∈ 𝓝 x, ∀ v ⊆ s, SecondCountableTopology v ∧ SeparableSpace v := by
    obtain ⟨s, hs, hc⟩ := h.out x
    refine ⟨s, hs, fun v hv ↦ ?_⟩
    have := (IsEmbedding.inclusion hv).secondCountableTopology
    exact ⟨this, inferInstance⟩
  obtain ⟨V, hv, hc⟩ := MetaLindelofSpace.exists_starCountableCover
    (fun v : Set X ↦ SecondCountableTopology v) hl
  obtain ⟨L, he, hf⟩ := hv.layers_of_subspaces (fun i ↦ countableBasis i.val)
    (fun i ↦ countable_countableBasis i.val)
  refine ⟨L, ?_, hf⟩
  rw [he]
  exact isTopologicalBasis_of_cover hv.isOpen hv.cover fun i ↦ isBasis_countableBasis i.val

end TopologyByExample
