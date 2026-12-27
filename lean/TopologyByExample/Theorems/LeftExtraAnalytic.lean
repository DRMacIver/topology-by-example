/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactlyAnalyticGroupable
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.Networks

/-!
# Networks of submetrizable K-analytic spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample

namespace CompactlyAnalytic

variable {X Y : Type*} [τ : TopologicalSpace X] [TopologicalSpace Y]

/-- The graph of a compact resolution gives a countable network
when a countable base in a coarser topology separates each compact fibre. -/
theorem network_of_injection [SecondCountableTopology Y] [T3Space Y]
    (h : CompactlyAnalytic X) {p : X → Y} (hp : Continuous p) (hi : Injective p) :
    CountableNetwork X := by
  obtain ⟨K, hk, ho, hc⟩ := h
  obtain ⟨A, ha, -, hA⟩ := exists_countable_basis (ℕ → ℕ)
  obtain ⟨B, hb, -, hB⟩ := exists_countable_basis Y
  let S (a : Set (ℕ → ℕ)) (b : Set Y) := (⋃ f ∈ a, K f) ∩ p ⁻¹' b
  refine ⟨image2 S A B, ha.image2 hb S, fun x U hu hx ↦ ?_⟩
  obtain ⟨f, hf⟩ := hc x
  have hF := ((hk f).inter_right hu.isClosed_compl).image hp
  have hnot : p x ∈ (p '' (K f ∩ Uᶜ))ᶜ := by
    rintro ⟨z, hz, he⟩
    exact hz.2 (hi he ▸ hx)
  obtain ⟨W, hw, hw', he⟩ := exists_mem_nhds_isClosed_subset
    (hF.isClosed.isOpen_compl.mem_nhds hnot)
  obtain ⟨b, h₁, h₂, h₃⟩ := hB.mem_nhds_iff.mp hw
  have hs : K f ⊆ U ∪ p ⁻¹' Wᶜ :=
    fun z hz ↦ or_iff_not_imp_left.mpr fun hn hwz ↦ he hwz ⟨z, ⟨hz, hn⟩, rfl⟩
  obtain ⟨a, h₄, h₅, h₆⟩ := hA.mem_nhds_iff.mp
    (ho f _ (hu.union (hw'.isOpen_compl.preimage hp)) hs)
  refine ⟨S a b, mem_image2_of_mem h₄ h₁, ⟨mem_iUnion₂.mpr ⟨f, h₅, hf⟩, h₂⟩, ?_⟩
  rintro z ⟨hz, hz'⟩
  obtain ⟨g, hg, hzg⟩ := mem_iUnion₂.mp hz
  exact (show z ∈ U ∪ p ⁻¹' Wᶜ from (h₆ hg : K g ⊆ _) hzg).resolve_right
    fun hn ↦ hn (h₃ hz')

/-- A submetrizable K-analytic space has a countable network. -/
theorem countable_network [SubmetrizableSpace X] (h : CompactlyAnalytic X) :
    CountableNetwork X := by
  have : LindelofSpace X := h.lindelofSpace
  obtain ⟨t, ht, hm, hs⟩ := (SeparableCompression.of_lindelof (X := X)).exists_topology
  have h₂ : @SecondCountableTopology X t := by
    let : TopologicalSpace X := t
    let := metrizableSpaceMetric X
    infer_instance
  have h₃ : @T3Space X t := by
    let : TopologicalSpace X := t
    infer_instance
  exact @network_of_injection X X τ t h₂ h₃ h id (continuous_id_of_le ht) injective_id

end CompactlyAnalytic

end TopologyByExample
