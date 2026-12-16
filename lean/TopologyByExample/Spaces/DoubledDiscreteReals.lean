/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Theorems.OrdinalRayArcs

/-!
# The doubled discrete real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.DoubledDiscreteReals

/-- Continuum many disjoint indiscrete pairs. -/
abbrev Space := WithDiscreteTopology ℝ × WithTopology Bool ⊤

/-- Every continuous interval image lies in a single two-point block. -/
theorem countable_path_range (f : unitInterval → Space) (hf : Continuous f) :
    (Set.range f).Countable := by
  have hs : Set.range f ⊆ ({(f 0).1} ×ˢ (Set.univ : Set (WithTopology Bool ⊤))) := by
    rintro _ ⟨t, rfl⟩
    exact ⟨TotallyDisconnectedSpace.eq_of_continuous (fun s ↦ (f s).1) hf.fst t 0, trivial⟩
  exact ((Set.finite_singleton _).prod (Set.toFinite _)).countable.mono hs

/-- A two-point block prevents the doubled space from being discrete. -/
theorem not_discreteTopology : ¬ DiscreteTopology Space := by
  intro h
  exact IndiscretePair.not_t0Space
    (isEmbedding_prodMkRight (WithTopology.toTopology ⊥ (0 : ℝ))).t0Space

/-- The doubled discrete real line is not locally injectively path connected. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬ LocallyInjectivelyPathConnectedSpace Space :=
  (not_injectivelyPathConnected_and_not_locally_of_countable_ranges
    countable_path_range not_discreteTopology).2

end TopologyByExample.DoubledDiscreteReals
