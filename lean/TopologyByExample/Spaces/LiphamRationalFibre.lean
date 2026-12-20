/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerConeBlowUpBlocks
import Mathlib.Topology.Instances.RatLemmas

/-!
# A countable base for the K-topology on the rationals

Adjoin to a countable base of the usual rational topology the differences of its members
with the closed set of positive reciprocals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.RationalKSpace

instance instSecondCountableTopology : SecondCountableTopology RationalKSpace := by
  let B := (fun V : Set ℚ ↦ val ⁻¹' V) '' countableBasis ℚ
  let C := B ∪ (fun W ↦ W ∩ (val ⁻¹' KSet)ᶜ) '' B
  have hB : B.Countable := (countable_countableBasis ℚ).image _
  have hbo : ∀ W ∈ B, IsOpen W := by
    rintro _ ⟨V, hV, rfl⟩
    exact ((isBasis_countableBasis ℚ).isOpen hV).preimage continuous_val
  refine IsTopologicalBasis.secondCountableTopology (b := C) ?_ (hB.union (hB.image _))
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro W (hW | ⟨V, hV, rfl⟩)
    · exact hbo W hW
    · exact (hbo V hV).inter isClosed_KSet.isOpen_compl
  rintro ⟨x⟩ U hx hU
  by_cases hx0 : x = 0
  · subst x
    obtain ⟨ε, hε, hball⟩ := hU.2 hx
    obtain ⟨V, hV, h0, hsub⟩ := (isBasis_countableBasis ℚ).mem_nhds_iff.mp
      (ball_mem_nhds (0 : ℚ) hε)
    refine ⟨_, Or.inr ⟨_, ⟨V, hV, rfl⟩, rfl⟩, ⟨h0, zero_notMem_KSet⟩, ?_⟩
    rintro ⟨y⟩ ⟨hy, hyK⟩
    apply hball y _ hyK
    simpa only [mem_ball, Rat.dist_eq, Rat.cast_zero, sub_zero] using hsub hy
  · obtain ⟨ε, hε, hball⟩ := hU.1 ⟨x⟩ hx hx0
    obtain ⟨V, hV, hxV, hsub⟩ := (isBasis_countableBasis ℚ).mem_nhds_iff.mp
      (ball_mem_nhds x hε)
    refine ⟨_, Or.inl ⟨V, hV, rfl⟩, hxV, ?_⟩
    rintro ⟨y⟩ hy
    apply hball y
    simpa only [mem_ball, Rat.dist_eq] using hsub hy

end TopologyByExample.RationalKSpace
