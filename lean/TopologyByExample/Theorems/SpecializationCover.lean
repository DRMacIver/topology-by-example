/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TotallyCountablyCompact
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Tactic.TypeStar

/-!
# Compactness tests under specialization

Suppose that apart from at most one exception every point of Y
specializes to a point in a continuous image of X. A sequence
in Y can then be studied by a sequence in X.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every point outside a set of size at most one specializes to an image point. -/
def SpecializationCover (f : X → Y) : Prop :=
  Continuous f ∧ ∃ F : Set Y, F.Subsingleton ∧ ∀ y, y ∈ F ∨ ∃ x, y ⤳ f x

namespace SpecializationCover

variable {f : X → Y} (h : SpecializationCover f)

include h

private theorem subsequence (u : ℕ → Y) :
    (∃ (y : Y) (φ : ℕ → ℕ), StrictMono φ ∧ ∀ n, u (φ n) = y) ∨
      ∃ (v : ℕ → X) (φ : ℕ → ℕ), StrictMono φ ∧ ∀ n, u (φ n) ⤳ f (v n) := by
  obtain ⟨_, F, hf, hp⟩ := h
  have hev : ∀ᶠ n in atTop, u n ∈ F ∨ ∃ x, u n ⤳ f x := Eventually.of_forall fun n ↦ hp (u n)
  rcases frequently_or_distrib.mp hev.frequently
    with hF | hF
  · obtain ⟨φ, hφ, hm⟩ := extraction_of_frequently_atTop hF
    exact .inl ⟨u (φ 0), φ, hφ, fun n ↦ hf (hm n) (hm 0)⟩
  obtain ⟨φ, hφ, hm⟩ := extraction_of_frequently_atTop hF
  choose v hv using hm
  exact .inr ⟨v, φ, hφ, hv⟩

/-- Countable compactness passes along a specialization cover. -/
theorem countablyCompact [CountablyCompactSpace X] : CountablyCompactSpace Y := by
  refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_)
  rcases h.subsequence u with ⟨y, φ, hm, he⟩ | ⟨v, φ, hm, he⟩
  · have ht : Tendsto (u ∘ φ) atTop (𝓝 y) := by
      rw [show u ∘ φ = fun _ ↦ y from funext he]
      exact tendsto_const_nhds
    exact ⟨y, mem_univ _, ht.mapClusterPt.of_comp hm.tendsto_atTop⟩
  obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt v
    (Eventually.of_forall fun n ↦ mem_univ _)
  refine ⟨f x, mem_univ _, MapClusterPt.of_comp hm.tendsto_atTop
    (mapClusterPt_iff_frequently.mpr fun U hu ↦ ?_)⟩
  obtain ⟨W, hw, ho, hm⟩ := mem_nhds_iff.mp hu
  exact (mapClusterPt_iff_frequently.mp hx _ (h.1.continuousAt
    (ho.mem_nhds hm))).mono fun n hn ↦ hw ((he n).mem_open ho hn)

/-- Sequential compactness passes along a specialization cover. -/
theorem seqCompact [SeqCompactSpace X] : SeqCompactSpace Y := by
  refine ⟨fun u _ ↦ ?_⟩
  rcases h.subsequence u with ⟨y, φ, hm, he⟩ | ⟨v, φ, hm, he⟩
  · refine ⟨y, mem_univ _, φ, hm, ?_⟩
    rw [show u ∘ φ = fun _ ↦ y from funext he]
    exact tendsto_const_nhds
  obtain ⟨x, ψ, hp, ht⟩ := SeqCompactSpace.tendsto_subseq v
  refine ⟨f x, mem_univ _, φ ∘ ψ, hm.comp hp, tendsto_def.mpr fun U hu ↦ ?_⟩
  obtain ⟨W, hw, ho, hm⟩ := mem_nhds_iff.mp hu
  have hev := ((h.1.tendsto x).comp ht).eventually (ho.mem_nhds hm)
  exact hev.mono fun n hn ↦ hw ((he (ψ n)).mem_open ho hn)

/-- Total countable compactness passes along a specialization cover. -/
theorem totallyCountablyCompact (hx : TotallyCountablyCompactSpace X) :
    TotallyCountablyCompactSpace Y := by
  intro u
  rcases h.subsequence u with ⟨y, φ, hm, he⟩ | ⟨v, φ, hm, he⟩
  · exact ⟨{y}, isCompact_singleton, hm.tendsto_atTop.frequently
      (Eventually.of_forall he).frequently⟩
  obtain ⟨K, hk, he'⟩ := hx v
  refine ⟨_, TopologyByExample.IsCompact.saturation (hk.image h.1), hm.tendsto_atTop.frequently ?_⟩
  exact he'.mono fun n hn ↦ mem_saturation_iff.mpr
    ⟨_, mem_image_of_mem _ hn, (he n).mem_closure⟩

/-- Compact containment of every countable set passes along a specialization cover. -/
theorem compact_containment
    (hx : ∀ A : Set X, A.Countable → IsCompact (closure A)) (u : ℕ → Y) :
    ∃ K : Set Y, IsCompact K ∧ range u ⊆ K := by
  obtain ⟨hf, F, hF, hp⟩ := h
  let I := {n | u n ∉ F}
  choose v hv using fun n : I ↦ (hp (u n)).resolve_left n.property
  refine ⟨_, hF.finite.isCompact.union
    (IsCompact.saturation ((hx _ (countable_range v)).image hf)), ?_⟩
  rintro _ ⟨n, rfl⟩
  by_cases hn : u n ∈ F
  · exact .inl hn
  let i : I := ⟨n, hn⟩
  exact .inr (mem_saturation_iff.mpr
    ⟨_, mem_image_of_mem _ (subset_closure (mem_range_self i)), (hv i).mem_closure⟩)

end SpecializationCover

end TopologyByExample
