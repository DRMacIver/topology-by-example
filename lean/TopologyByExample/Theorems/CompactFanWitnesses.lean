/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeThreeFrechet
public import TopologyByExample.Theorems.AlphaProductsCompactFans
public import TopologyByExample.Theorems.InducedTightness
import all TopologyByExample.Theorems.AlphaTypeThreeFrechet
import all TopologyByExample.Theorems.CoverGames

/-!
# Compact witnesses for closure in a space of pointwise countable type

At a point of countable type, compact witnesses approaching that point
can be shrunk and combined. Finite selections on each compact test
suffice to show that the points with a compact witness form a closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactFan

variable {X : Type*} [TopologicalSpace X]

/-- Adherence already witnessed by a compact subspace. -/
@[expose] def Witness (A : Set X) (x : X) : Prop :=
  ∃ K : Set X, IsCompact K ∧ x ∈ K ∧ x ∈ closure (K ∩ A)

/-- Local compactness of the test spaces lets us shrink each witness. -/
theorem Witness.shrink {A : Set X} {x : X} (h : Witness A x)
    (hl : ∀ K : Set X, IsCompact K → LocallyCompactSpace K)
    {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ L : Set X, IsCompact L ∧ L ⊆ U ∧ x ∈ closure (L ∩ A) := by
  obtain ⟨K, hk, hx, ha⟩ := h
  have := hl K hk
  let p : K := ⟨x, hx⟩
  obtain ⟨L, hL, hs, hc⟩ := LocallyCompactSpace.local_compact_nhds p
    (Subtype.val ⁻¹' U) (continuous_subtypeVal.continuousAt.preimage_mem_nhds hu)
  refine ⟨_, hc.image continuous_subtypeVal, image_subset_iff.mpr hs, ?_⟩
  have hp : p ∈ closure ((Subtype.val : K → X) ⁻¹' A) := by
    rw [closure_subtype, Subtype.image_preimage_val]
    exact ha
  refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
  obtain ⟨y, ⟨hy, hy'⟩, hya⟩ := mem_closure_iff_nhds.mp hp _
    (inter_mem (continuous_subtypeVal.continuousAt.preimage_mem_nhds hv) hL)
  exact ⟨y, hy, mem_image_of_mem _ hy', hya⟩

/-- Complete the union with the compact set of countable outer character. -/
private theorem assemble {K : Set X} (hk : IsCompact K) {B : ℕ → Set X}
    (hh : (𝓝ˢ K).HasAntitoneBasis B) {L : ℕ → Set X} (hl : ∀ n, IsCompact (L n))
    (hs : ∀ n, L n ⊆ B n) : IsCompact (K ∪ ⋃ n, L n) := by
  refine Alpha.compact_pieces hk hl fun U hU ↦ ?_
  obtain ⟨N, hn⟩ := hh.mem_iff.mp hU
  exact (eventually_ge_atTop N).mono fun n hle ↦ (hs n).trans ((hh.antitone hle).trans hn)

/-- Finite selections suffice to make the set of points admitting
a compact witness closed on every compact subspace. -/
theorem isClosed_witness [CompactlyCoherentSpace X] (h : PointwiseCountableType X)
    (hl : ∀ K : Set X, IsCompact K → LocallyCompactSpace K)
    (hf : ∀ K : Set X, IsCompact K → FanTightness .fin K) (A : Set X) :
    IsClosed {x | Witness A x} := by
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro T ht
  apply isClosed_of_closure_subset
  intro p hp
  obtain ⟨K, hx, hk, hb⟩ := h p.val
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  let S (n : ℕ) := {y : T | Witness A y.val ∧ y.val ∈ B n}
  have hs (n : ℕ) : p ∈ closure (S n) := by
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    have hn := ((ho n).1.preimage (continuous_subtypeVal (p := (· ∈ T)))).mem_nhds
      (show p ∈ Subtype.val ⁻¹' B n from (ho n).2 hx)
    obtain ⟨y, ⟨hy, hB⟩, hw⟩ := mem_closure_iff_nhds.mp hp _ (inter_mem hv hn)
    exact ⟨y, hy, hw, hB⟩
  obtain ⟨E, he, hfin, hc⟩ := (hf T ht).out p S hs
  change ∀ n, (E n).Finite at hfin
  choose L hL hs' ha using fun n (y : E n) ↦
    (he n y.property).1.shrink hl ((ho n).1.mem_nhds (he n y.property).2)
  let M (n : ℕ) := ⋃ y : E n, L n y
  have hm (n : ℕ) : IsCompact (M n) := by
    have := (hfin n).to_subtype
    exact isCompact_iUnion (hL n)
  let C := K ∪ ⋃ n, M n
  have hC : IsCompact C := assemble hk hh hm fun n ↦ iUnion_subset (hs' n)
  refine ⟨C, hC, .inl hx, ?_⟩
  suffices closure (⋃ n, E n) ⊆ Subtype.val ⁻¹' closure (C ∩ A) from this hc
  refine closure_minimal (iUnion_subset fun n y hy ↦ ?_)
    (isClosed_closure.preimage continuous_subtypeVal)
  have hsub : L n ⟨y, hy⟩ ⊆ C :=
    (subset_iUnion (L n) ⟨y, hy⟩).trans ((subset_iUnion M n).trans subset_union_right)
  exact closure_mono (inter_subset_inter_left _ hsub) (ha n ⟨y, hy⟩)

/-- Countably many closure conditions at a point have simultaneous
witnesses on a single compact subspace. -/
@[expose] def Together (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∀ (x : Y) (A : ℕ → Set Y), (∀ n, x ∈ closure (A n)) →
    ∃ (C : Set Y) (_ : IsCompact C) (p : C), p.val = x ∧
      ∀ n, p ∈ closure ((Subtype.val : C → Y) ⁻¹' A n)

/-- One can shrink witnesses for different sets into successive
members of an outer base and assemble the resulting pieces. -/
theorem Together.of_type [CompactlyCoherentSpace X] (h : PointwiseCountableType X)
    (hl : ∀ K : Set X, IsCompact K → LocallyCompactSpace K)
    (hf : ∀ K : Set X, IsCompact K → FanTightness .fin K) : Together X := by
  intro x A ha
  have hw (n : ℕ) : Witness (A n) x := by
    refine closure_minimal ?_ (isClosed_witness h hl hf (A n)) (ha n)
    exact fun a hat ↦ ⟨{a}, isCompact_singleton, rfl, subset_closure ⟨rfl, hat⟩⟩
  obtain ⟨K, hx, hk, hb⟩ := h x
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  choose L hL hs hc using fun n ↦ (hw n).shrink hl ((ho n).1.mem_nhds ((ho n).2 hx))
  refine ⟨K ∪ ⋃ n, L n, assemble hk hh hL hs, ⟨x, .inl hx⟩, rfl, fun n ↦ ?_⟩
  rw [closure_subtype, Subtype.image_preimage_val]
  exact closure_mono (inter_subset_inter_left _ ((subset_iUnion L n).trans
    (subset_union_right (s := K)))) (hc n)

end TopologyByExample.CompactFan
