/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.Networks
import all TopologyByExample.Theorems.SmallNetworkBases
import Mathlib.Topology.Compactness.LocallyFinite

/-!
# Outer bases at compact sets from a σ-locally finite k-network

In a first countable space a compact set has a neighbourhood base of finite unions
of network members. Only members whose closures meet the compact set are needed,
and each locally finite layer contributes finitely many of these.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaLocallyFiniteKNetwork

variable {X : Type*} [TopologicalSpace X] [FirstCountableTopology X]

private theorem finite_union_mem_nhdsSet {B : ℕ → Set (Set X)}
    (hk : IsKNetwork (⋃ n, B n)) (hl : ∀ n, LocallyFinite (fun b : B n ↦ (b : Set X)))
    {K U : Set X} (hc : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U) :
    ∃ F ⊆ ⋃ n, B n, F.Finite ∧ ⋃₀ F ∈ 𝓝ˢ K ∧ ⋃₀ F ⊆ U := by
  choose F hF hf hm hU using fun x (hx : x ∈ K) ↦ finite_union_mem_nhds hk hl hu (hs hx)
  obtain ⟨t, ht⟩ := hc.elim_nhds_subcover_nhdsSet' (fun x hx ↦ ⋃₀ F x hx) hm
  refine ⟨⋃ x ∈ t, F x.val x.property, iUnion₂_subset fun x _ ↦ hF _ _,
    t.finite_toSet.biUnion fun x _ ↦ hf _ _, ?_, ?_⟩
  · refine mem_of_superset ht (iUnion₂_subset fun x hx ↦ sUnion_mono ?_)
    exact fun b hb ↦ mem_iUnion₂.mpr ⟨x, hx, hb⟩
  refine sUnion_subset fun b hb ↦ ?_
  obtain ⟨x, _, hx⟩ := mem_iUnion₂.mp hb
  exact (subset_sUnion_of_mem hx).trans (hU _ _)

variable [SigmaLocallyFiniteKNetwork X]

/-- Every compact set in a first countable space with a σ-locally finite k-network
has countable outer character. -/
public theorem countable_character {K : Set X} (hc : IsCompact K) :
    (𝓝ˢ K).IsCountablyGenerated := by
  obtain ⟨B, hk, hl⟩ := out (X := X)
  let L := ⋃ i, Subtype.val '' {b : B i | (closure (b : Set X) ∩ K).Nonempty}
  have hL : L.Countable := countable_iUnion fun i ↦
    ((hl i).closure.finite_nonempty_inter_compact hc).countable.image _
  let A := {F : Set (Set X) | F.Finite ∧ F ⊆ L}
  have : Countable A := (countable_ofPred_finite_subset hL).to_subtype
  suffices (𝓝ˢ K).HasBasis (fun F : A ↦ ⋃₀ F.val ∈ 𝓝ˢ K) (fun F ↦ ⋃₀ F.val) from
    this.isCountablyGenerated
  refine (hasBasis_nhdsSet K).to_hasBasis' ?_ fun _ h ↦ h
  rintro U ⟨hu, hs⟩
  obtain ⟨F, hF, hf, hm, hU⟩ := finite_union_mem_nhdsSet hk hl hc hu hs
  refine ⟨⟨F ∩ L, hf.inter_of_left L, inter_subset_right⟩, ?_,
    (sUnion_mono inter_subset_left).trans hU⟩
  have he : ∀ᶠ y in 𝓝ˢ K, ∀ b ∈ F, y ∈ b → b ∈ L := by
    refine (eventually_all_finite hf).mpr fun b hb ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hF hb)
    by_cases h : (closure b ∩ K).Nonempty
    · exact Eventually.of_forall fun _ _ ↦ mem_iUnion.mpr ⟨i, ⟨b, hi⟩, h, rfl⟩
    have hd : K ⊆ (closure b)ᶜ := fun x hx hxb ↦ h ⟨x, hxb, hx⟩
    filter_upwards [isClosed_closure.isOpen_compl.mem_nhdsSet.mpr hd] with y hy hyb
    exact (hy (subset_closure hyb)).elim
  filter_upwards [hm, he] with y hy hyL
  obtain ⟨b, hb, hyb⟩ := mem_sUnion.mp hy
  exact mem_sUnion.mpr ⟨b, ⟨hb, hyL b hb hyb⟩, hyb⟩

/-- A first countable space with a σ-locally finite k-network is of countable type. -/
public theorem countableType : CountableTypeSpace X :=
  fun K hk ↦ ⟨K, Subset.rfl, hk, countable_character hk⟩

end TopologyByExample.SigmaLocallyFiniteKNetwork
