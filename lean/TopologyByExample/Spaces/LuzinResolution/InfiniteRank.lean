/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Realize
public import TopologyByExample.Spaces.LeafBundle012
import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.OrderExtra
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# An ordinal interval to distinguish infinitely many orbits

Use a countable compact ordinal of infinite Cantor–Bendixson rank.
Its copy in the open real interval will be intrinsically detectable
in the resolution.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

/-- Choose the space of singleton components to be a countable
compact ordinal interval of infinite Cantor–Bendixson rank. -/
theorem choice (h : SetTheory.ExistsLuzinSet) :
    ∃ E : Set ℝ, Thin E ∧ ¬E.Countable ∧ (∀ x ∈ E, |x| ≤ 1) ∧
      (∃ U, Placed E U) ∧ Nonempty (Components.singletons (Space E) ≃ₜ CountableRank.Space) := by
  have := CountableRank.countable
  have : CompactSpace CountableRank.Space :=
    isCompact_iff_compactSpace.mp (OmegaOne.isCompact_Iic _)
  exact Components.realize h CountableRank.Space

/-- A fixed choice of sites for the example. -/
noncomputable def sitesOf (h : SetTheory.ExistsLuzinSet) : Set ℝ :=
  (choice h).choose

theorem thin (h : SetTheory.ExistsLuzinSet) : Thin (sitesOf h) :=
  (choice h).choose_spec.1

theorem uncountable (h : SetTheory.ExistsLuzinSet) : ¬(sitesOf h).Countable :=
  (choice h).choose_spec.2.1

theorem bounded (h : SetTheory.ExistsLuzinSet) : ∀ x ∈ sitesOf h, |x| ≤ 1 :=
  (choice h).choose_spec.2.2.1

/-- Every chosen site belongs to an open region with uncountably
many chosen sites in every smaller nonempty open set. -/
theorem placed (h : SetTheory.ExistsLuzinSet) : ∃ U, Placed (sitesOf h) U :=
  (choice h).choose_spec.2.2.2.1

/-- The resolution of the prism at the chosen uncountable set of sites. -/
abbrev Example (h : SetTheory.ExistsLuzinSet) := Space (sitesOf h)

theorem hereditarilySeparable (h : SetTheory.ExistsLuzinSet) :
    HereditarilySeparableSpace (Example h) := (thin h).hereditarilySeparable

theorem not_secondCountable (h : SetTheory.ExistsLuzinSet) :
    ¬SecondCountableTopology (Example h) :=
  (thin h).not_secondCountable (bounded h) (uncountable h)

/-- The distinguished subspace has infinitely many orbits already. -/
theorem distinguished (h : SetTheory.ExistsLuzinSet) :
    ¬FinitelyManyOrbitsSpace (Components.singletons (Example h)) := by
  intro hf
  obtain ⟨e⟩ := (choice h).choose_spec.2.2.2.2
  have := (Homeomorph.finitelyManyOrbitsSpace_iff e).mp hf
  have := CountableRank.ordinal
  have : ScatteredSpace CountableRank.Space := scattered_of_ordinal
  exact CountableRank.infinite_rank finiteCantorBendixsonRankSpace_of_scattered_finitelyManyOrbits

theorem infiniteOrbits (h : SetTheory.ExistsLuzinSet) :
    ¬FinitelyManyOrbitsSpace (Example h) :=
  fun hf ↦ distinguished h (Components.orbits hf)

/-- Some uncountable thin set of sites has the ordinal interval as its
space of singleton components, and its resolution has infinitely many orbits. -/
theorem exists_infiniteOrbits (h : SetTheory.ExistsLuzinSet) :
    ∃ E : Set ℝ, Thin E ∧ ¬E.Countable ∧ (∀ x ∈ E, |x| ≤ 1) ∧
      Nonempty (Components.singletons (Space E) ≃ₜ CountableRank.Space) ∧
      ¬FinitelyManyOrbitsSpace (Space E) :=
  ⟨sitesOf h, thin h, uncountable h, bounded h,
    (choice h).choose_spec.2.2.2.2, infiniteOrbits h⟩

end TopologyByExample.LuzinResolution
