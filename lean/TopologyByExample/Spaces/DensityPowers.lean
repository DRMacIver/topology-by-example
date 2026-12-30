/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DensityPowers.Category
public import TopologyByExample.Theorems.DensityPowers.Selection
public import TopologyByExample.Theorems.DensityPowers.Separability
public import TopologyByExample.Theorems.BooleanLuzin.CountablePower
public import TopologyByExample.Spaces.BooleanSierpinski.Example
public import TopologyByExample.Theorems.LindelofPowers
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Spaces.SierpinskiSelections

/-!
# Powers of the density refinement of a Sierpiński set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.DensityPowers

open SierpinskiDensity SelectionPrinciples BooleanTrace

/-- Indexing the same reals by points of the refinement does not change them. -/
theorem range_val (s : System) : range (val (s := s)) = range s.x := by
  ext x
  exact ⟨fun ⟨p, hp⟩ ↦ ⟨p.idx, hp⟩, fun ⟨a, ha⟩ ↦ ⟨⟨a⟩, ha⟩⟩

/-- Each finite power avoids null tests outside slices and diagonals. -/
theorem system_tuples (s : System) : BooleanSierpinski.NullTuples (range (val (s := s))) :=
  (range_val s).symm ▸ BooleanSierpinski.system_null s

/-- Finite selections in the powers eventually cover all the common
points of the open families. -/
theorem finite_selections (s : System) (n : ℕ) : EventuallyFinite (Fin n → Space s) :=
  selection (supported s) val_injective (system_tuples s) n

/-- Every subspace of every finite power is separable. -/
theorem finite_separable (s : System) (n : ℕ) : HereditarilySeparableSpace (Fin n → Space s) :=
  separable_power (supported s) val_injective (system_tuples s) n

variable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- Every subspace of every finite power is Hurewicz. -/
theorem example_subspace (n : ℕ) (T : Set (Fin n → CHSpace hCH)) : Hurewicz T :=
  EventuallyFinite.subspace (finite_selections _ n) T

/-- The example itself is ω-Hurewicz. -/
theorem omegaHurewicz : OmegaHurewicz (CHSpace hCH) :=
  EventuallyFinite.omega (finite_selections _)

/-- The countable power is hereditarily Lindelöf. -/
theorem countablePower : HereditarilyLindelofSpace (ℕ → CHSpace hCH) :=
  EventuallyFinite.countablePower (finite_selections _)

/-- In particular, the countable power is Lindelöf. -/
theorem powerfullyLindelof : PowerfullyLindelof (CHSpace hCH) := by
  have := countablePower hCH
  infer_instance

/-- Hereditary Lindelöfness of the original space. -/
theorem hereditarilyLindelof : HereditarilyLindelofSpace (CHSpace hCH) :=
  EventuallyFinite.hereditarilyLindelof (EventuallyFinite.of_power (finite_selections _))

/-- The countable power is hereditarily separable. -/
theorem countablePower_separable : HereditarilySeparableSpace (ℕ → CHSpace hCH) :=
  BooleanLuzin.hereditarilySeparable_countable (finite_separable _)

/-- Every subspace of the original space is separable. -/
theorem hereditarilySeparable : HereditarilySeparableSpace (CHSpace hCH) :=
  BooleanLuzin.hereditarilySeparable_image (finite_separable _ 1)
    (Homeomorph.funUnique (Fin 1) _).continuous (Homeomorph.funUnique (Fin 1) _).surjective

/-- One point for each countable ordinal. -/
theorem cardinality : Cardinal.mk (CHSpace hCH) = Cardinal.aleph 1 := by
  let e : CHSpace hCH ≃ OmegaOne := ⟨Space.idx, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  exact (Cardinal.mk_congr e).trans OrdinalCardinalities.omegaOne

/-- The original coordinate provides a continuous injection into a metrizable space. -/
theorem submetrizable : SubmetrizableSpace (CHSpace hCH) :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_val val_injective

/-- A second-countable metric image of positive outer measure. -/
theorem not_projectivelyRothberger : ¬ ProjectivelyRothberger (CHSpace hCH) := by
  intro hr
  let f := val (s := BooleanSierpinski.system hCH)
  have hx := hr (range f) (rangeFactorization f) continuous_val.rangeFactorization
    rangeFactorization_surjective
  have hz := BooleanSierpinski.null_image (volume : Measure ℝ) continuous_subtypeVal hx
  rw [Subtype.range_coe, range_val] at hz
  exact BooleanSierpinski.positive hCH hz

/-- Complete Baireness is incompatible with this uncountable Sierpiński image. -/
theorem not_completelyBaire : ¬ CompletelyBaire (CHSpace hCH) := by
  intro hb
  have := hereditarilyLindelof hCH
  have := hereditarilySeparable hCH
  have hc := countable_range volume hb continuous_val
    (fun _ h ↦ (system_tuples _).countable_inter h)
  rw [range_val] at hc
  exact BooleanSierpinski.positive hCH (hc.measure_zero volume)

end TopologyByExample.DensityPowers
