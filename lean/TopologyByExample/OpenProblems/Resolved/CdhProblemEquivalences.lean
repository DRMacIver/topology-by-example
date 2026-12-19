/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.OpenProblems.FrontierMined.Questions
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Three pairs of questions on countable dense homogeneity

Separable spaces allow either convention for CDH. For local homogeneity we pass between an
open basis and neighbourhoods by collecting all open sets on which the supported homeomorphisms
act transitively. The empty space is locally connected, and a singleton is strongly locally
homogeneous, so the conventions on connectedness and continua make no difference here.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.CdhProblemEquivalences

open TopologicalSpace FrontierMined CompactaAndHomogeneity RecentProgress3Part1

/-- The two formulations of the local connectedness problem for connected Polish spaces. -/
public theorem op4918_iff_op2637 :
    SharpnessPolishConnectedCdhLocallyConnectedNoLc ↔
      FitzpatrickZhouCompleteMetricCdhLocallyConnected := by
  constructor
  · rintro h X t hm hc ⟨hs, hd⟩
    exact h X hm hs hc.toPreconnectedSpace ⟨hd⟩
  · intro h X t hm hs hc hd
    rcases isEmpty_or_nonempty X with he | he
    · infer_instance
    exact h X hm ⟨he⟩ ⟨hs, hd.out⟩

private theorem slh_iff {X : Type} [TopologicalSpace X] :
    StronglyLocallyHomogeneousSpace X ↔ IsStronglyLocallyHomogeneous X := by
  constructor
  · intro h
    refine ⟨{U | IsOpen U ∧ ∀ a ∈ U, ∀ b ∈ U, ∃ f : X ≃ₜ X, f a = b ∧
      ∀ z, z ∉ U → f z = z}, ?_, fun _ hU ↦ hU.2⟩
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hU ↦ hU.1) ?_
    intro x W hx hW
    obtain ⟨U, ho, hxU, hUW, hu⟩ := h.out x W hW hx
    exact ⟨U, ⟨ho, hu⟩, hxU, hUW⟩
  · rintro ⟨B, hB, h⟩
    refine ⟨fun x W hW hx ↦ ?_⟩
    obtain ⟨U, hU, hxU, hUW⟩ := hB.exists_subset_of_mem_open hx hW
    exact ⟨U, hB.isOpen hU, hxU, hUW, h U hU⟩

/-- The two formulations of strong local homogeneity for CDH metric continua. -/
public theorem op5793_iff_op1777 :
    HrusakVanMillCDHMetricContinuumStronglyLocallyHomogeneous ↔
      FitzpatrickZhouCdhContinuumSlh := by
  constructor
  · rintro h X t ⟨⟨_, hk, hc, _⟩, hm⟩ ⟨_, hd⟩
    exact slh_iff.mp (h X t hk hc hm ⟨hd⟩)
  · intro h X t hk hc hm hd
    rcases subsingleton_or_nontrivial X with hs | hs
    · exact HomeoGroups.subsingleton_stronglyLocallyHomogeneousSpace
    exact slh_iff.mpr (h X ⟨⟨hs, hk, hc, inferInstance⟩, hm⟩ ⟨inferInstance, hd.out⟩)

/-- The two formulations of the search for a connected CDH space failing strong
2-homogeneity under separability and metrizability. -/
public theorem op5794_iff_op2655 :
    VanMillConnectedSeparableMetrizableCDHNotStronglyTwoHomogeneous ↔
      SeparableMetrizableConnectedCdhNotStronglyTwoHomogeneous := by
  constructor
  · rintro ⟨X, t, hc, hm, hs, hd, hn⟩
    exact ⟨X, t, hs, hm, hc, ⟨hs, hd.out⟩, fun h ↦ hn ⟨h⟩⟩
  · rintro ⟨X, t, hs, hm, hc, hd, hn⟩
    exact ⟨X, t, hc, hm, hs, ⟨hd.2⟩, fun h ↦ hn h.out⟩

end TopologyByExample.OpenProblems.Solutions.CdhProblemEquivalences
