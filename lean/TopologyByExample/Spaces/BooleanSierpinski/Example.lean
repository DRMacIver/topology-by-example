/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Category
public import TopologyByExample.Theorems.BooleanSierpinski.Closure
public import TopologyByExample.Theorems.BooleanSierpinski.OuterMeasure
public import TopologyByExample.Theorems.BooleanSierpinski.Selection
public import TopologyByExample.Theorems.SierpinskiTuples
public import TopologyByExample.Theorems.SparseTwin009

/-!
# A clopen refinement of a Sierpiński set under CH

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

open SelectionPrinciples

/-- The tuple version of the Sierpiński construction meets the required
null tests outside countable sets of exceptional coordinates. -/
theorem system_null (s : SierpinskiDensity.System) : NullTuples (range s.x) := by
  intro n N hn
  obtain ⟨b, hb⟩ := s.late n N hn
  refine ⟨_, (OmegaOne.countable_Iio b).image s.x, fun t ht hm ↦ ?_⟩
  choose a ha using fun i ↦ (hm i).1
  have he : s.x ∘ a = t := funext ha
  have hi : Injective a := Injective.of_comp (f := s.x) (he.symm ▸ ht)
  have hl (i) : b ≤ a i := le_of_not_gt fun hh ↦ (hm i).2 ⟨a i, hh, ha i⟩
  exact he ▸ hb a hi hl

variable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- The chosen sequence. -/
def system : SierpinskiDensity.System := Classical.choice (SierpinskiDensity.exists_system hCH)

/-- Its range before the null set of exceptional points is discarded. -/
def base : Set ℝ := range (system hCH).x

/-- Null tests in all finite powers have only countably many exceptional coordinates. -/
theorem tuples : NullTuples (base hCH) := system_null (system hCH)

/-- The set is contained in the unit interval. -/
theorem finite_measure : volume (base hCH) ≠ ∞ := by
  refine ne_top_of_le_ne_top ?_ (measure_mono (range_subset_iff.mpr (system hCH).bounds))
  rw [Real.volume_Ioo]
  exact ENNReal.ofReal_ne_top

/-- The set has positive outer measure. -/
theorem positive : volume (base hCH) ≠ 0 := by
  apply (tuples hCH).nonnull
  intro hc
  exact not_countable (countable_univ_iff.mp
    (by simpa [base] using hc.preimage (system hCH).inj : (univ : Set OmegaOne).Countable))

/-- The selected points with their clopen refinement. -/
abbrev Example := Space (base hCH)

/-- The example has continuum many points. -/
theorem cardinality : CardinalityContinuum (Example hCH) := by
  change Cardinal.mk _ = _
  apply le_antisymm ((Cardinal.mk_le_of_injective project_injective).trans_eq Cardinal.mk_real)
  rw [hCH, Cardinal.aleph_one_le_iff]
  have := uncountable (positive hCH)
  exact lt_of_not_ge fun hc ↦ not_countable (Cardinal.mk_le_aleph0_iff.mp hc)

/-- There are at least two points. -/
theorem nontrivial : Nontrivial (Example hCH) := by
  have := uncountable (positive hCH)
  infer_instance

/-- In particular the space is nonempty. -/
theorem nonempty : Nonempty (Example hCH) := @Nontrivial.to_nonempty _ (nontrivial hCH)

/-- Projection to the ordinary line is a continuous injection. -/
theorem example_submetrizable : SubmetrizableSpace (Example hCH) := submetrizable _

/-- The example is extremally disconnected. -/
theorem example_extremallyDisconnected : ExtremallyDisconnected (Example hCH) :=
  extremallyDisconnected (finite_measure hCH)

/-- The example is Baire. -/
theorem example_baire : BaireSpace (Example hCH) := baire (finite_measure hCH)

/-- No point is isolated. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint (Example hCH) := no_isolated (finite_measure hCH)

/-- Countable sets are closed. -/
theorem example_countableSetsClosed : CountableSetsClosed (Example hCH) := countableSetsClosed _

/-- Nowhere dense sets are closed. -/
theorem example_nodec : NodecSpace (Example hCH) := nodec (finite_measure hCH)

/-- The example is not separable. -/
theorem example_not_separable : ¬ SeparableSpace (Example hCH) := not_separable (positive hCH)

/-- All subspaces are Lindelöf. -/
theorem example_hereditarilyLindelof : HereditarilyLindelofSpace (Example hCH) :=
  hereditarilyLindelof (finite_measure hCH) (tuples hCH)

/-- Even in the countable power all subspaces are Lindelöf. -/
theorem example_countablePower : HereditarilyLindelofSpace (ℕ → Example hCH) :=
  countablePower (finite_measure hCH) (tuples hCH)

/-- Every subspace of every finite power is Hurewicz. -/
theorem example_subspace (n : ℕ) (T : Set (Fin n → Example hCH)) : Hurewicz T :=
  hurewicz_subspace (finite_measure hCH) (tuples hCH) n T

/-- The original space is ω-Hurewicz. -/
theorem example_omegaHurewicz : OmegaHurewicz (Example hCH) :=
  omegaHurewicz (finite_measure hCH) (tuples hCH)

/-- The projection to the ordinary line obstructs even projective Rothberger selection. -/
theorem example_not_projectivelyRothberger : ¬ ProjectivelyRothberger (Example hCH) :=
  not_projectivelyRothberger (positive hCH)

end TopologyByExample.BooleanSierpinski
