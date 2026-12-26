/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.RegularOpenMaps
public import TopologyByExample.Theorems.RegularOpenFiniteness
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
import Mathlib.Tactic.TypeStar

/-!
# Bounds by powers of two

In the classical bounds on cardinality, products of two infinite
invariants can be replaced by their maximum. We also record the
continuum thresholds that follow from a discrete subspace or a
cellular sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal TopologicalSpace Set

namespace TopologyByExample.Cardinals

universe u

/-- Arhangel'skiĭ's inequality, with the larger of the two exponents. -/
theorem card_le_two_pow_max_character_lindelofDegree (X : Type u)
    [TopologicalSpace X] [T2Space X] :
    card X ≤ 2 ^ max (character X) (lindelofDegree X) := by
  rw [← Cardinal.mul_eq_max (aleph0_le_character X) (aleph0_le_lindelofDegree X)]
  exact card_le_two_pow_character_mul_lindelofDegree X

/-- Hajnal and Juhász's inequality, with the larger of the two exponents. -/
theorem card_le_two_pow_max_cellularity_character (X : Type u)
    [TopologicalSpace X] [T2Space X] :
    card X ≤ 2 ^ max (cellularity X) (character X) := by
  rw [← Cardinal.mul_eq_max (aleph0_le_cellularity X) (aleph0_le_character X)]
  exact card_le_two_pow_cellularity_mul_character X

/-- The weight bound from density and Lindelöf degree with maximum in place of product. -/
theorem weight_le_two_pow_two_pow_max_density_lindelofDegree (X : Type u)
    [TopologicalSpace X] [T2Space X] :
    weight X ≤ 2 ^ ((2 : Cardinal.{u}) ^ max (density X) (lindelofDegree X)) := by
  rw [← Cardinal.mul_eq_max (aleph0_le_density X) (aleph0_le_lindelofDegree X)]
  exact weight_le_two_pow_two_pow_density_mul_lindelofDegree X

variable {X : Type u} [TopologicalSpace X]

/-- Countable networks put the number of open sets below or at the continuum. -/
theorem openSetCount_le_continuum_of_networkWeight (h : networkWeight X ≤ ℵ₀) :
    openSetCount X ≤ 𝔠 := by
  rw [← Cardinal.two_power_aleph0]
  exact (openSetCount_le_two_pow_networkWeight X).trans (Cardinal.power_le_power_left
    (by norm_num) h)

/-- A countable dense set puts the regular open count below or at the continuum. -/
theorem regularOpenCount_le_continuum_of_density (h : density X ≤ ℵ₀) :
    regularOpenCount X ≤ 𝔠 := by
  rw [← Cardinal.two_power_aleph0]
  exact (regularOpenCount_le_two_pow_density X).trans (Cardinal.power_le_power_left
    (by norm_num) h)

/-- Every subset of a discrete subspace is the trace of an open set. -/
theorem two_pow_discrete_le_openSetCount {D : Set X} (hd : IsDiscrete D) :
    2 ^ #D ≤ openSetCount X := by
  have := hd.to_subtype
  rw [← mk_opens_of_discrete]
  exact (mk_opens_le_of_inducing Topology.IsInducing.subtypeVal).trans (le_max_right _ _)

/-- An infinite discrete subspace gives continuum many open sets. -/
theorem continuum_le_openSetCount_of_infinite_discrete (h : ¬NoInfiniteDiscreteSubspace X) :
    𝔠 ≤ openSetCount X := by
  by_contra hn
  apply h
  constructor
  intro D hd
  by_contra hi
  have : Infinite D := Set.Infinite.to_subtype hi
  apply hn
  rw [← Cardinal.two_power_aleph0]
  exact (Cardinal.power_le_power_left (by norm_num) (aleph0_le_mk D)).trans
    (two_pow_discrete_le_openSetCount hd)

/-- An infinite regular open algebra has at least continuum many members. -/
theorem continuum_le_regularOpenCount (h : ¬CountablyManyRegularOpenSets X) :
    𝔠 ≤ regularOpenCount X := by
  by_contra hn
  apply h
  apply NoCellularSequence.countablyManyRegularOpenSets
  intro U ho hne hd
  obtain ⟨e⟩ := exists_regularOpen_injection U ho hne hd
  apply hn
  let g : Set (ULift.{u} ℕ) → Set ℕ := fun S ↦ ULift.up ⁻¹' S
  have hg : Function.Injective g := Set.preimage_injective.mpr ULift.up_surjective
  have hl := mk_le_of_injective (e.injective.comp hg)
  rw [Cardinal.mk_set, Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0,
    Cardinal.two_power_aleph0] at hl
  exact hl.trans (le_max_right _ _)

end TopologyByExample.Cardinals
