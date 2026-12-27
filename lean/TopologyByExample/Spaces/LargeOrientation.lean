/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrientationSelection
public import TopologyByExample.Spaces.OrientationConnected
public import TopologyByExample.Spaces.OrientationStars
public import TopologyByExample.Spaces.OrientationTightness
import Mathlib.Tactic.TypeStar

/-!
# A Hausdorff orientation space above the continuum

Use all families of subsets of the naturals as names. The resulting
space has countable pseudocharacter, but its closed pseudocharacter,
weak extent and tightness strictly exceed the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.LargeOrientation

open OrientationSpace Cardinals

/-- One plain vertex for every family of sets of natural numbers. -/
abbrev Space := OrientationSpace (Set (Set ℕ))

private theorem names : #(Set (Set ℕ)) = 2 ^ 𝔠 := by rw [mk_set, mk_set_nat]

/-- The cardinality is the power of the continuum. -/
theorem size : #Space = 2 ^ 𝔠 := cardinality.trans names

/-- Finite prescriptions give the upper bound on weight. -/
theorem weight_le_power : weight Space ≤ 2 ^ 𝔠 := weight_le.trans_eq names

/-- The extent is the power of the continuum. -/
theorem extent_power : extent Space = 2 ^ 𝔠 := extent_eq.trans names

/-- The weak extent is the power of the continuum. -/
theorem weakExtent_power : weakExtent Space = 2 ^ 𝔠 := weakExtent_eq.trans names

/-- The lower bound on weak extent already determines the density. -/
theorem density_power : density Space = 2 ^ 𝔠 :=
  le_antisymm ((density_le_weight _).trans weight_le_power)
    (weakExtent_power.ge.trans (weakExtent_le_density _))

/-- The upper bound from finite prescriptions is sharp. -/
theorem weight_power : weight Space = 2 ^ 𝔠 :=
  le_antisymm weight_le_power (density_power.ge.trans (density_le_weight _))

/-- The closed pseudocharacter is the power of the continuum. -/
theorem closedPseudocharacter_power : closedPseudocharacter Space = 2 ^ 𝔠 :=
  closedPseudocharacter_eq.trans names

/-- The tightness is the power of the continuum. -/
theorem tightness_power : tightness Space = 2 ^ 𝔠 := tightness_eq.trans names

/-- The π-character is the power of the continuum. -/
theorem piCharacter_power : piCharacter Space = 2 ^ 𝔠 := piCharacter_eq.trans names

/-- Countable families of vertices have only countably many extra targets. -/
theorem countableClosed : CountableSetsClosed Space := by
  have : Uncountable (Set (Set ℕ)) := not_countable_iff.mp fun h ↦
    (cantor 𝔠).not_ge (names.symm.trans_le
      ((mk_le_aleph0_iff.mpr h).trans aleph0_le_continuum))
  exact countableSetsClosed

/-- The closed pseudocharacter is uncountable. -/
theorem not_countableClosedPseudocharacter : ¬CountableClosedPseudocharacter Space := by
  rw [← closedPseudocharacter_eq_aleph0_iff, closedPseudocharacter_power]
  exact fun h ↦ (cantor 𝔠).not_ge (h.trans_le aleph0_le_continuum)

/-- Countably many points cannot always have a covering star. -/
theorem not_stronglyStarLindelof : ¬StarCover.StronglyStarLindelof Space := by
  rw [← weakExtent_eq_aleph0_iff, weakExtent_power]
  exact fun h ↦ (cantor 𝔠).not_ge (h.trans_le aleph0_le_continuum)

/-- The set of plain vertices witnesses large extent. -/
theorem closedDiscrete : ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨hc, hd⟩ := plain_closed_discrete (α := Set (Set ℕ))
  refine ⟨_, hc, hd, (cantor 𝔠).le.trans (names.symm.trans_le ?_)⟩
  exact mk_le_of_injective (f := fun a : Set (Set ℕ) ↦ (⟨plain a, mem_range_self a⟩ : range plain))
    (fun _ _ h ↦ plain.inj (congrArg Subtype.val h))

end TopologyByExample.LargeOrientation
