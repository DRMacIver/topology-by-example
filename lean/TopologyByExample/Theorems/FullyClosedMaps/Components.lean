/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FullyClosedMaps.Triples
public import TopologyByExample.Theorems.Networks
import Mathlib.Topology.Connected.LocallyConnected

/-!
# Component networks for maps with small fibres

In a locally connected space of countable spread, the components
of the inverse images of countably many basic open sets form a
countable family. They give a network at points whose fibre has
at most two elements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FullyClosedMaps

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {f : X → Y} [SecondCountableTopology Y]

/-- The basic inverse image can be kept inside any open
neighbourhood of an entire fibre. -/
private theorem covers (h : IsClosedMap f) {x : X}
    {O : Set X} (ho : IsOpen O) (hf : ∀ y, f y = f x → y ∈ O) :
    ∃ V ∈ countableBasis Y, f x ∈ V ∧ f ⁻¹' V ⊆ O := by
  have hx : f x ∈ (f '' Oᶜ)ᶜ := by
    rintro ⟨y, hy, he⟩
    exact hy (hf _ he)
  obtain ⟨V, hv, hxv, hs⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open
    hx (h _ ho.isClosed_compl).isOpen_compl
  exact ⟨V, hv, hxv, fun y hy ↦ by_contra fun hn ↦ hs hy (mem_image_of_mem f hn)⟩

private theorem small [T2Space X] (h : IsClosedMap f) {x : X}
    (hx : f x ∉ largeFibres f) {U : Set X} (hu : IsOpen U) (hxu : x ∈ U) :
    ∃ V ∈ countableBasis Y, f x ∈ V ∧ connectedComponentIn (f ⁻¹' V) x ⊆ U := by
  by_cases hf : ∀ y, f y = f x → y ∈ U
  · obtain ⟨V, hv, hxv, hs⟩ := covers h hu hf
    exact ⟨V, hv, hxv, (connectedComponentIn_subset _ _).trans hs⟩
  push Not at hf
  obtain ⟨y, hy, hn⟩ := hf
  have hxy : x ≠ y := fun he ↦ hn (he ▸ hxu)
  obtain ⟨A, B, ha, hb, hxa, hyb, hd⟩ := t2_separation hxy
  have ho : ∀ z, f z = f x → z ∈ A ∩ U ∪ B := by
    intro z hz
    by_contra he
    exact hx ⟨x, y, z, rfl, hy, hz, hxy,
      fun h ↦ he (h ▸ Or.inl ⟨hxa, hxu⟩), fun h ↦ he (h ▸ Or.inr hyb)⟩
  obtain ⟨V, hv, hxv, hs⟩ := covers h ((ha.inter hu).union hb) ho
  refine ⟨V, hv, hxv, fun z hz ↦ ?_⟩
  have hc := (connectedComponentIn_subset _ x).trans hs
  rcases hc hz with h' | h'
  · exact h'.2
  obtain ⟨w, -, hw, hw'⟩ := isPreconnected_connectedComponentIn _ _
    (ha.inter hu) hb hc ⟨x, mem_connectedComponentIn hxv, hxa, hxu⟩ ⟨z, hz, h'⟩
  exact (disjoint_left.mp hd hw.1 hw').elim

private theorem components [LocallyConnectedSpace X] [CountableSpread X]
    {U : Set X} (hu : IsOpen U) : (connectedComponentIn U '' U).Countable := by
  refine ccc_of_countableSpread _ ?_ ?_
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨hu.connectedComponentIn, x, mem_connectedComponentIn hx⟩
  rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ h
  exact disjoint_left.mpr fun z hz hz' ↦
    h ((connectedComponentIn_eq hz).trans (connectedComponentIn_eq hz').symm)

/-- It suffices for the large fibres to have countable networks.
Local connectedness handles all smaller fibres at once. -/
theorem network [T2Space X] [LocallyConnectedSpace X] [CountableSpread X]
    (hc : Continuous f) (hm : IsClosedMap f) (hs : (largeFibres f).Countable)
    (hn : ∀ y ∈ largeFibres f, CountableNetwork (f ⁻¹' {y})) : CountableNetwork X := by
  have : Countable (largeFibres f) := hs.to_subtype
  choose N hN hnet using fun y : largeFibres f ↦ (hn y.val y.property).out
  let A (V : Set Y) := connectedComponentIn (f ⁻¹' V) '' (f ⁻¹' V)
  let B (y : largeFibres f) := (fun D ↦ Subtype.val '' D) '' N y
  have ha : (⋃ V ∈ countableBasis Y, A V).Countable :=
    (countable_countableBasis Y).biUnion fun V hv ↦
      components ((isOpen_of_mem_countableBasis hv).preimage hc)
  have hb : (⋃ y, B y).Countable := countable_iUnion fun y ↦ (hN y).image _
  refine ⟨_, ha.union hb, fun x U hu hx ↦ ?_⟩
  by_cases h : f x ∈ largeFibres f
  · let y : largeFibres f := ⟨f x, h⟩
    let a : f ⁻¹' {y.val} := ⟨x, rfl⟩
    obtain ⟨D, hd, ha, hdu⟩ := hnet y a _ (hu.preimage continuous_subtypeVal) hx
    exact ⟨_, Or.inr (mem_iUnion.mpr ⟨y, mem_image_of_mem _ hd⟩),
      ⟨a, ha, rfl⟩, image_subset_iff.mpr hdu⟩
  obtain ⟨V, hv, hvx, hsub⟩ := small hm h hu hx
  exact ⟨_, Or.inl (mem_iUnion₂.mpr ⟨V, hv, x, hvx, rfl⟩),
    mem_connectedComponentIn hvx, hsub⟩

end TopologyByExample.FullyClosedMaps
