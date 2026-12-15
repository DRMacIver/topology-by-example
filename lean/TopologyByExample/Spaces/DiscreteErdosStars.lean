/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.WithTopology
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.ErdosFamilyCompleteness
public import TopologyByExample.Theorems.MetricSigmaBasis

/-!
# Erdős stars over discrete label spaces

For a set `I`, the Erdős star over the discrete space on `I` glues `I × Bool` copies of the
complete Erdős dispersion space at their points at infinity. It is completely metrizable, its
tip is a dispersion point, every continuous self-map has a fixed point, and it contains a
closed discrete copy of `I`. Large label sets therefore give completely metrizable spaces with a
dispersion point and arbitrarily large weight.

Two instances are recorded:

* `PowerSetErdosStar`, labelled by the discrete power set of the reals: it has cardinality
  `2 ^ 𝔠`, is realcompact and fails the countable chain condition.
* `DoublePowerSetErdosStar`, labelled by the discrete double power set of the reals: it has
  more than `2 ^ 𝔠` points, is still realcompact, and has weight above the continuum.

For the unboundedness of clopen sets in the seed, see J. J. Dijkstra and J. van Mill,
*Characterizing Complete Erdős Space*, Canadian Journal of Mathematics 61 (2009),
Lemma 4.2, p. 131. The dyadic instance is `CompleteErdosSpace.not_clopen_bounded`.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal TopologicalSpace

namespace TopologyByExample

/-- A metric space of weight above the continuum fails the countable chain condition. -/
theorem not_ccc_of_not_weightAtMostContinuum {M : Type} [MetricSpace M]
    (hw : ¬WeightAtMostContinuum M) :
    ¬∀ S : Set (Set M), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  let : SigmaLocallyFiniteBase M := sigmaLocallyFiniteBase_of_pseudoMetricSpace
  let := secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc h
  exact hw CompactHausdorff.secondCountable_weightAtMostContinuum

namespace DiscreteErdosStar

/-- The complete metric chosen on the discrete label space. -/
@[instance_reducible] def labelMetric (I : Type) : MetricSpace (WithDiscreteTopology I) :=
  completelyMetrizableMetric _

attribute [local instance high] labelMetric

local instance (I : Type) : CompleteSpace (WithDiscreteTopology I) :=
  complete_completelyMetrizableMetric _

/-- The Erdős star over the discrete space on `I`. -/
abbrev Space (I : Type) := @ErdosFamily.Space (WithDiscreteTopology I) (labelMetric I)

variable (I : Type) [Nonempty I]

local instance : Nonempty (WithDiscreteTopology I) := (WithTopology.equiv I ⊥).nonempty

/-- The common point of the branches. -/
def tip : Space I := ErdosFamily.tip (WithDiscreteTopology I)

omit [Nonempty I] in
private theorem mk_label : #(WithDiscreteTopology I) = #I := mk_congr (WithTopology.equiv I ⊥)

/-- The common tip disperses the star. -/
theorem hasDispersionPoint : HasDispersionPoint (Space I) := ErdosFamily.hasDispersionPoint

/-- The metric on the star is complete. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace (Space I) :=
  ErdosFamily.isCompletelyMetrizableSpace_of_completeSpace _

/-- Every continuous self-map of the star has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty (Space I) := ErdosFamily.fixedPointProperty

/-- The star contains a closed copy of its label set. -/
theorem mk_le : #I ≤ #(Space I) :=
  (mk_label I).symm.le.trans
    (mk_le_of_injective (ErdosFamily.closed_label (X := WithDiscreteTopology I)).injective)

/-- With at least continuum many labels, the star has as many points as there are labels. -/
theorem mk_eq (hI : 𝔠 ≤ #I) : #(Space I) = #I :=
  (ErdosFamily.mk_eq (WithDiscreteTopology I) (hI.trans_eq (mk_label I).symm)).trans (mk_label I)

/-- A star over a label set below every measurable cardinal is realcompact. -/
theorem realcompactSpace (hI : BelowMeasurable I) : RealcompactSpace (Space I) :=
  ErdosFamily.realcompactSpace (WithDiscreteTopology I) (BelowMeasurable.of_le (mk_label I).le hI)

/-- With more than `2 ^ 𝔠` labels, the star has weight above the continuum. -/
theorem not_weightAtMostContinuum (hI : ¬ #I ≤ 2 ^ 𝔠) : ¬WeightAtMostContinuum (Space I) := by
  intro h
  exact hI ((mk_le I).trans
    CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum)

end DiscreteErdosStar

/-- The Erdős star labelled by the discrete power set of the reals. -/
abbrev PowerSetErdosStar := DiscreteErdosStar.Space (Set ℝ)

namespace PowerSetErdosStar

/-- The joint tip of the star is a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint PowerSetErdosStar :=
  DiscreteErdosStar.hasDispersionPoint _

/-- The star admits a complete metric. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace PowerSetErdosStar :=
  DiscreteErdosStar.isCompletelyMetrizableSpace _

/-- Every continuous self-map of the star has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty PowerSetErdosStar :=
  DiscreteErdosStar.fixedPointProperty _

/-- The star has as many points as there are subsets of the reals. -/
theorem cardinality : #PowerSetErdosStar = 2 ^ 𝔠 := by
  have h : #(Set ℝ) = 2 ^ 𝔠 := by rw [mk_set, mk_real]
  exact (DiscreteErdosStar.mk_eq _ ((cantor 𝔠).le.trans_eq h.symm)).trans h

/-- A metrizable space of this cardinality is realcompact. -/
theorem realcompactSpace : RealcompactSpace PowerSetErdosStar :=
  DiscreteErdosStar.realcompactSpace _ (BelowMeasurable.two_continuum (by rw [mk_set, mk_real]))

/-- A sequential Hausdorff space of this cardinality has weight above the continuum. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum PowerSetErdosStar := by
  intro h
  have hle : #PowerSetErdosStar ≤ 𝔠 :=
    CompactHausdorff.t2_sequential_weightAtMostContinuum_cardAtMostContinuum
  exact (cantor 𝔠).not_ge (cardinality.ge.trans hle)

/-- The star fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set PowerSetErdosStar),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_ccc_of_not_weightAtMostContinuum not_weightAtMostContinuum

end PowerSetErdosStar

/-- The Erdős star labelled by the discrete double power set of the reals. -/
abbrev DoublePowerSetErdosStar := DiscreteErdosStar.Space (Set (Set ℝ))

namespace DoublePowerSetErdosStar

private theorem mk_labels : #(Set (Set ℝ)) = 2 ^ ((2 : Cardinal) ^ 𝔠) := by
  rw [mk_set, mk_set, mk_real]

/-- The common tip disperses the star. -/
theorem hasDispersionPoint : HasDispersionPoint DoublePowerSetErdosStar :=
  DiscreteErdosStar.hasDispersionPoint _

/-- The metric on the star is complete. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace DoublePowerSetErdosStar :=
  DiscreteErdosStar.isCompletelyMetrizableSpace _

/-- Every continuous self-map of the star has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty DoublePowerSetErdosStar :=
  DiscreteErdosStar.fixedPointProperty _

/-- The star has as many points as there are sets of subsets of the reals. -/
theorem cardinality : #DoublePowerSetErdosStar = 2 ^ ((2 : Cardinal) ^ 𝔠) :=
  (DiscreteErdosStar.mk_eq _ (by
    rw [mk_labels]
    exact ((cantor _).trans (cantor _)).le)).trans mk_labels

/-- The closed copy of the label space already exceeds two to the continuum. -/
theorem not_cardinal_le : ¬ #DoublePowerSetErdosStar ≤ 2 ^ 𝔠 := by
  rw [cardinality]
  exact (cantor _).not_ge

/-- The star is realcompact: its cardinality is below every measurable cardinal. -/
theorem realcompactSpace : RealcompactSpace DoublePowerSetErdosStar :=
  DiscreteErdosStar.realcompactSpace _ (BelowMeasurable.double_power mk_labels)

/-- The cardinality bound for T₀ spaces rules out weight at most the continuum. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum DoublePowerSetErdosStar :=
  DiscreteErdosStar.not_weightAtMostContinuum _ (by rw [mk_labels]; exact (cantor _).not_ge)

/-- The star fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set DoublePowerSetErdosStar),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_ccc_of_not_weightAtMostContinuum not_weightAtMostContinuum

end DoublePowerSetErdosStar

end TopologyByExample
