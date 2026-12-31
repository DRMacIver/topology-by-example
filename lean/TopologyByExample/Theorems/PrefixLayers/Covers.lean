/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrefixLayers.Tails
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# The chain condition and a cover defeating countable stars

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

namespace Diagram

open Space

variable (d : Diagram I K)

theorem hits_layer {U : Set d.Space} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ s, (d.fibre s ⁻¹' U).Nonempty := by
  obtain ⟨x, hx⟩ := hn
  cases x with
  | layer s x => exact ⟨s, x, hx⟩
  | tip i =>
    obtain ⟨n, hn⟩ := ((d.open_iff.mp ho).2 i hx).exists
    obtain ⟨x, hx⟩ := d.meets i
    exact ⟨_, x, hn x hx⟩

theorem ccc (h : ∀ S : Set (Set K), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set d.Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S ho hd
  refine (countable_iUnion fun s ↦ countable_setOf_preimage_nonempty_of_ccc
    (d.continuous_fibre s) h (fun U hu ↦ (ho U hu).1) hd).mono fun U hu ↦ ?_
  obtain ⟨s, hs⟩ := d.hits_layer (ho U hu).1 (ho U hu).2
  exact mem_iUnion.mpr ⟨s, hu, hs⟩

/-- Each point of K occurs in at most countably many regions. -/
def PointCountable : Prop := ∀ x : K, {i | x ∈ d.region i}.Countable

theorem wing_countable (h : d.PointCountable) (z : d.Space) :
    {i | z ∈ d.wing i 0}.Countable := by
  cases z with
  | tip i => exact (countable_singleton i).mono fun j hj ↦ ((d.tip_wing j i 0).mp hj).symm
  | layer s x => exact (h x).mono fun i hi ↦ ((d.layer_wing i 0 s x).mp hi).2.2

theorem not_strongly_star [Uncountable I] (h : d.PointCountable) :
    ¬ StarCover.StronglyStarLindelof d.Space := by
  let V := ((tip : I → d.Space) '' univ)ᶜ
  let U := insert V (range fun i ↦ d.wing i 0)
  have ho : ∀ W ∈ U, IsOpen W := by
    rintro W (rfl | ⟨i, rfl⟩)
    · exact (d.closed_tips univ).isOpen_compl
    exact d.open_wing i 0
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | tip i =>
      exact mem_sUnion.mpr ⟨d.wing i 0, mem_insert_of_mem _ (mem_range_self i),
        (d.tip_wing i i 0).mpr rfl⟩
    | layer s x =>
      refine mem_sUnion.mpr ⟨V, mem_insert _ _, ?_⟩
      rintro ⟨_, _, h⟩
      cases h
  intro hs
  obtain ⟨A, ha, he⟩ := hs U ho hc
  have ha' : A.Countable := ha
  have ht := ha'.biUnion fun z _ ↦ d.wing_countable h z
  apply not_countable (α := I)
  apply countable_univ_iff.mp
  refine ht.mono fun i _ ↦ ?_
  have hi : tip i ∈ StarCover.star A U := he.symm ▸ mem_univ _
  obtain ⟨W, ⟨hw, z, hz, hwz⟩, hi⟩ := mem_sUnion.mp hi
  rcases hw with rfl | ⟨j, rfl⟩
  · exact (hi (mem_image_of_mem _ (mem_univ _))).elim
  obtain rfl := (d.tip_wing j i 0).mp hi
  exact mem_iUnion₂.mpr ⟨z, hz, hwz⟩

end Diagram

end

end TopologyByExample.PrefixLayers
