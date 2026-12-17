/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DieudonnePlank
public import TopologyByExample.Spaces.SparseTwin033
import Mathlib.Tactic.TypeStar

/-!
# Cardinally precise Dieudonné plank representatives

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology Cardinal
namespace TopologyByExample.DieudonnePlankCardinality

/-- The Dieudonné plank whose first factor has cardinality aleph one. -/
abbrev AlephOnePlank := Fortissimo FortissimoCardinalities.AlephOne ×
  Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})

/-- All uncountable Fortissimo planks fail complete normality. -/
theorem not_completelyNormal {X : Type*} [Uncountable X] :
    ¬ CompletelyNormalSpace (Fortissimo X × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  intro h
  obtain ⟨y, _, hyq, hy⟩ := OrdinalSpace.exists_injective_tendsto_omegaPoint
  exact not_normalSpace_compl_singleton_prod (Fortissimo.exists_ne_point_forall_mem (Z := X)) hyq hy
    Topology.IsInducing.subtypeVal.completelyNormalSpace.toNormalSpace

/-- The exact source representative is not completely normal. -/
theorem alephOne_not_completelyNormal : ¬ CompletelyNormalSpace AlephOnePlank := by
  have : Uncountable FortissimoCardinalities.AlephOne :=
    FortissimoCardinalities.alephOne_uncountable
  exact not_completelyNormal

/-- The aleph-one plank has cardinality aleph one. -/
theorem alephOne_cardinality : Cardinal.mk AlephOnePlank = Cardinal.aleph 1 := by
  have : Infinite (Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    Infinite.of_injective _ TychonoffPlank.natHomeomorphIio.injective
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have : Countable (Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
    Function.Injective.countable TychonoffPlank.natHomeomorphIio.symm.injective
  rw [mk_prod, FortissimoCardinalities.alephOne_cardinal, mk_eq_aleph0,
    lift_aleph, lift_aleph0, Ordinal.lift_one]
  exact mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero

/-- Under CH the source plank has continuum cardinality. -/
theorem continuum_of_ch (h : continuum.{0} = aleph 1) : CardinalityContinuum AlephOnePlank := by
  have hc : continuum.{1} = aleph 1 := by
    simpa only [lift_continuum, lift_aleph, Ordinal.lift_one] using congrArg lift.{1, 0} h
  exact alephOne_cardinality.trans hc.symm

/-- Without CH the source plank is smaller than continuum. -/
theorem less_of_not_ch (h : continuum.{0} ≠ aleph 1) :
    CardinalityLessThanContinuum AlephOnePlank := by
  have hc : aleph 1 < continuum.{0} := lt_of_le_of_ne aleph_one_le_continuum h.symm
  have hc' : lift.{1, 0} (aleph 1) < lift.{1, 0} continuum := lift_lt.mpr hc
  rw [lift_aleph, lift_continuum, Ordinal.lift_one] at hc'
  change Cardinal.mk AlephOnePlank < continuum
  rw [alephOne_cardinality]
  exact hc'

/-- Under CH the source plank is not smaller than continuum. -/
theorem not_less_of_ch (h : continuum.{0} = aleph 1) :
    ¬ CardinalityLessThanContinuum AlephOnePlank :=
  cardinalityContinuum_not_less (continuum_of_ch h)

/-- Without CH the source plank does not have continuum cardinality. -/
theorem not_continuum_of_not_ch (h : continuum.{0} ≠ aleph 1) :
    ¬ CardinalityContinuum AlephOnePlank := by
  intro he
  exact (less_of_not_ch h).ne he

end TopologyByExample.DieudonnePlankCardinality
