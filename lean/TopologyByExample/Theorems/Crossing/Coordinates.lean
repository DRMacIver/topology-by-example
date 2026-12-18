/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.PerfectlyNormal
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Countable coordinates on perfectly normal compacta

A countable family of open tests isolates every point of a second-countable subspace
even from the points outside it. A compact projection embeds the union of all its
singleton fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Crossing

variable {X : Type} [TopologicalSpace X]

/-- A countable family of open sets can be tested with a single continuous map. -/
theorem test_map [PerfectlyNormalSpace X] {𝒜 : Set (Set X)} (hc : 𝒜.Countable)
    (ho : ∀ U ∈ 𝒜, IsOpen U) :
    ∃ f : X → (ℕ → ℝ), Continuous f ∧
      ∀ U ∈ 𝒜, ∀ x z, f x = f z → x ∈ U → z ∈ U := by
  obtain ⟨s, hs⟩ := (hc.insert ∅).exists_eq_range (show (insert ∅ 𝒜).Nonempty from
    ⟨∅, mem_insert _ _⟩)
  have hso (n : ℕ) : IsOpen (s n) := by
    have hm : s n ∈ insert ∅ 𝒜 := hs.symm ▸ mem_range_self n
    rcases mem_insert_iff.mp hm with h | h
    · rw [h]; exact isOpen_empty
    exact ho _ h
  choose f hf _ using fun n ↦ perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mp
    (inferInstance : PerfectlyNormalSpace X) _ (hso n).isClosed_compl
  refine ⟨fun x n ↦ f n x, continuous_pi fun n ↦ (f n).continuous, ?_⟩
  intro U hU x z e hx
  obtain ⟨n, rfl⟩ := show U ∈ range s by rw [← hs]; exact mem_insert_of_mem _ hU
  by_contra hz
  have hzx : z ∈ (s n)ᶜ := hz
  have hxx : x ∈ (s n)ᶜ := by
    rw [hf] at hzx ⊢
    exact (show f n x = f n z from congrFun e n).trans hzx
  exact hxx hx

/-- An ambient countable family of tests identifying each point of a subspace. -/
theorem isolating_tests [T2Space X] (A : Set X) [SecondCountableTopology A] :
    ∃ 𝒰 : Set (Set X), 𝒰.Countable ∧ (∀ U ∈ 𝒰, IsOpen U) ∧
      ∀ x ∈ A, ∀ z, (∀ U ∈ 𝒰, z ∈ U → x ∈ U) → z = x := by
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis A
  refine ⟨(fun b ↦ (closure (Subtype.val '' b : Set X))ᶜ) '' B, hc.image _, ?_, ?_⟩
  · rintro _ ⟨b, -, rfl⟩
    exact isClosed_closure.isOpen_compl
  intro x hx z h
  by_contra hn
  obtain ⟨U, V, hu, hv, hxU, hzV, hd⟩ := t2_separation (Ne.symm hn)
  obtain ⟨b, hbB, hxb, hsub⟩ := hb.exists_subset_of_mem_open
    (show (⟨x, hx⟩ : A) ∈ Subtype.val ⁻¹' U from hxU) (hu.preimage continuous_subtypeVal)
  have hz : z ∉ closure (Subtype.val '' b : Set X) := by
    have hbV : (Subtype.val '' b : Set X) ⊆ Vᶜ := by
      rintro _ ⟨y, hy, rfl⟩
      exact fun hv' ↦ disjoint_left.mp hd (hsub hy) hv'
    exact fun h' ↦ closure_minimal hbV hv.isClosed_compl h' hzV
  exact h _ (mem_image_of_mem _ hbB) hz (subset_closure ⟨⟨x, hx⟩, hxb, rfl⟩)

/-- Closedness gives the inverse continuity on any selection of singleton fibres. -/
theorem inducing_singletons {Y : Type} [TopologicalSpace Y] {p : X → Y}
    (hp : Continuous p) (hcl : IsClosedMap p) {S : Set X}
    (h : ∀ x ∈ S, ∀ z, p z = p x → z = x) :
    IsInducing (fun x : S ↦ p x) := by
  refine isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (((hp.comp continuous_subtypeVal).tendsto x).le_comap) ?_
  intro W hW
  rw [nhds_subtype_eq_comap] at hW
  obtain ⟨U, hu, huW⟩ := mem_comap.mp hW
  obtain ⟨V, hVU, hv, hx⟩ := mem_nhds_iff.mp hu
  refine mem_comap.mpr ⟨(p '' Vᶜ)ᶜ, (hcl _ hv.isClosed_compl).isOpen_compl.mem_nhds ?_, ?_⟩
  · rintro ⟨z, hz, he⟩
    exact hz ((h x x.property z he).symm ▸ hx)
  · intro z hz
    apply huW
    exact hVU (by by_contra hn; exact hz ⟨z, hn, rfl⟩)

/-- A countable union of second-countable subspaces has countably many
ambient open tests distinguishing its points from every other point. -/
theorem union_tests [T2Space X] {𝒜 : Set (Set X)} (hc : 𝒜.Countable)
    (ht : ∀ A ∈ 𝒜, SecondCountableTopology A) :
    ∃ 𝒰 : Set (Set X), 𝒰.Countable ∧ (∀ U ∈ 𝒰, IsOpen U) ∧
      ∀ x ∈ ⋃₀ 𝒜, ∀ z, (∀ U ∈ 𝒰, z ∈ U → x ∈ U) → z = x := by
  have := hc.to_subtype
  choose B hB ho h using fun a : 𝒜 ↦ @isolating_tests X _ _ a (ht _ a.property)
  refine ⟨⋃ a, B a, countable_iUnion hB, ?_, ?_⟩
  · intro U hU
    obtain ⟨a, ha⟩ := mem_iUnion.mp hU
    exact ho a U ha
  intro x hx z hz
  obtain ⟨A, ha, hxA⟩ := mem_sUnion.mp hx
  exact h ⟨A, ha⟩ x hxA z fun U hU ↦ hz U (mem_iUnion_of_mem _ hU)

/-- In a perfectly normal compact Hausdorff space every countable union of
second-countable subspaces is second countable. -/
theorem secondCountable_sUnion [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]
    {𝒜 : Set (Set X)} (hc : 𝒜.Countable) (ht : ∀ A ∈ 𝒜, SecondCountableTopology A) :
    SecondCountableTopology (⋃₀ 𝒜) := by
  obtain ⟨𝒰, hu, ho, h⟩ := union_tests hc ht
  obtain ⟨p, hp, hs⟩ := test_map hu ho
  exact (inducing_singletons hp hp.isClosedMap
    fun x hx z he ↦ h x hx z fun U hU ↦ hs U hU z x he).secondCountableTopology

end TopologyByExample.Crossing
