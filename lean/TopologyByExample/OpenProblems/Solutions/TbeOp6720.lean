/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.WithTopology
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.ErdosFamily
public import TopologyByExample.Theorems.MetricSigmaBasis

/-!
# Large completely metrizable spaces with a dispersion point

An Erdős star identifies the points at infinity of copies of the complete Erdős
dispersion space. The metric collapse preserves completeness for arbitrary
complete label spaces. Discrete labels give a dispersion point and a closed
discrete subspace of the same cardinality as the labels.

For the unboundedness of clopen sets in the seed, see J. J. Dijkstra and J. van Mill,
*Characterizing Complete Erdős Space*, Canadian Journal of Mathematics 61 (2009),
Lemma 4.2, p. 131. The dyadic instance is `CompleteErdosSpace.not_clopen_bounded`.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6720

open FrontierMined

section Star

attribute [local instance high] ErdosFamily.boolMetric

/-- The uniformity from the complete metric used in the Erdős star. -/
local instance (priority := high) boolUniformSpace : UniformSpace Bool :=
  ErdosFamily.boolMetric.toUniformSpace

local instance : CompleteSpace Bool := complete_completelyMetrizableMetric _

variable (I : Type) [MetricSpace I] [CompleteSpace I] [Nonempty I]

/-- Identifying the entire fibre over infinity preserves metric completeness. -/
theorem completeSpace_star : CompleteSpace (ErdosFamily.Space I) :=
  ClosedSetMetricCollapse.completeSpace (ErdosFamily.locus I)
    ⟨(CompleteErdosInfinity.point, Classical.arbitrary I, false), rfl⟩

/-- With at least continuum many labels, a star has the cardinality of its label space. -/
theorem cardinal_star (hI : 𝔠 ≤ #I) : #(ErdosFamily.Space I) = #I := by
  refine le_antisymm ?_ (mk_le_of_injective (ErdosFamily.closed_label (X := I)).injective)
  let f : (I × Bool) × CompleteErdosInfinity → ErdosFamily.Space I :=
    fun p ↦ ErdosFamily.branch p.1 p.2
  have hf : Function.Surjective f := by
    intro y
    obtain ⟨z, x, h⟩ := ErdosFamily.exists_branch y
    exact ⟨(z, x), h⟩
  have hi := aleph0_le_continuum.trans hI
  have hb : #Bool ≤ #I := mk_le_aleph0.trans hi
  have he : #CompleteErdosInfinity ≤ #I :=
    (show #CompleteErdosInfinity = 𝔠 from CompleteErdosInfinity.cardinalityContinuum).le.trans hI
  refine (mk_le_of_surjective hf).trans ?_
  simp only [mk_prod, lift_id]
  have hi' : #I * #Bool ≤ #I := (mul_le_mul' le_rfl hb).trans_eq (mul_eq_self hi)
  exact (mul_le_mul' hi' he).trans_eq (mul_eq_self hi)

end Star

/-- The complete metric chosen on the discrete label space. -/
@[instance_reducible] def labelMetric (I : Type) : MetricSpace (WithDiscreteTopology I) :=
  completelyMetrizableMetric _

attribute [local instance high] labelMetric

local instance (I : Type) : CompleteSpace (WithDiscreteTopology I) :=
  complete_completelyMetrizableMetric _

/-- A metric space of weight above the continuum fails the countable chain condition. -/
private theorem not_ccc_of_weight {M : Type} [MetricSpace M]
    (hw : ¬WeightAtMostContinuum M) :
    ¬∀ S : Set (Set M), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  let : SigmaLocallyFiniteBase M := sigmaLocallyFiniteBase_of_pseudoMetricSpace
  let := secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc h
  exact hw CompactHausdorff.secondCountable_weightAtMostContinuum

/-- The Erdős star with a discrete double power set of the reals as labels. -/
abbrev LargeStar := ErdosFamily.Space (WithDiscreteTopology (Set (Set ℝ)))

namespace LargeStar

/-- The common tip disperses the star. -/
theorem hasDispersionPoint : HasDispersionPoint LargeStar := ErdosFamily.hasDispersionPoint

/-- The metric on the star is complete. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace LargeStar := by
  let : CompleteSpace LargeStar := completeSpace_star _
  infer_instance

/-- The fixed-point theorem for Erdős stars applies to discrete labels. -/
theorem fixedPointProperty : FixedPointProperty LargeStar := ErdosFamily.fixedPointProperty

/-- The closed copy of the label space already exceeds two to the continuum. -/
theorem not_cardinal_le : ¬ #LargeStar ≤ 2 ^ 𝔠 := by
  have h := mk_le_of_injective
    (ErdosFamily.closed_label (X := WithDiscreteTopology (Set (Set ℝ)))).injective
  rw [mk_congr (WithTopology.equiv (Set (Set ℝ)) ⊥), mk_set, mk_set, mk_real] at h
  exact (lt_of_lt_of_le (cantor (2 ^ 𝔠)) h).not_ge

/-- The cardinality bound for T₀ spaces rules out weight at most the continuum. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum LargeStar := by
  intro h
  exact not_cardinal_le CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

/-- The star fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set LargeStar),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_ccc_of_weight not_weightAtMostContinuum

end LargeStar

/-- TBE-OP-6720. A biconnected space with a σ-locally finite base failing ccc. -/
theorem op6720 : Curated100Frontier6720 := by
  let := LargeStar.hasDispersionPoint
  exact ⟨LargeStar, inferInstance, inferInstance,
    sigmaLocallyFiniteBase_of_pseudoMetricSpace, LargeStar.not_ccc⟩

/-- TBE-OP-6723. A biconnected metrizable space with no countable base. -/
theorem op6723 : Curated100Frontier6723 := by
  let := LargeStar.hasDispersionPoint
  refine ⟨LargeStar, inferInstance, inferInstance, inferInstance, ?_⟩
  intro h
  exact LargeStar.not_weightAtMostContinuum CompactHausdorff.secondCountable_weightAtMostContinuum

/-- The Erdős star labelled by the discrete power set of the reals. -/
abbrev RealcompactStar := ErdosFamily.Space (WithDiscreteTopology (Set ℝ))

namespace RealcompactStar

/-- The joint tip of the smaller star is a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint RealcompactStar := ErdosFamily.hasDispersionPoint

/-- The smaller star also admits a complete metric. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace RealcompactStar := by
  let : CompleteSpace RealcompactStar := completeSpace_star _
  infer_instance

/-- Every continuous self-map of the smaller star has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty RealcompactStar := ErdosFamily.fixedPointProperty

/-- The star has as many points as there are subsets of the reals. -/
theorem cardinality : #RealcompactStar = 2 ^ 𝔠 := by
  have h : #(WithDiscreteTopology (Set ℝ)) = 2 ^ 𝔠 := by
    rw [mk_congr (WithTopology.equiv (Set ℝ) ⊥), mk_set, mk_real]
  exact (cardinal_star _ ((cantor 𝔠).le.trans_eq h.symm)).trans h

/-- A metrizable space of this cardinality is realcompact. -/
theorem realcompactSpace : RealcompactSpace RealcompactStar :=
  realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
    cardinality.le

/-- A sequential Hausdorff space of this cardinality has weight above the continuum. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum RealcompactStar := by
  intro h
  have hle : #RealcompactStar ≤ 𝔠 :=
    CompactHausdorff.t2_sequential_weightAtMostContinuum_cardAtMostContinuum
  exact (cantor 𝔠).not_ge (cardinality.ge.trans hle)

/-- The smaller star still fails the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set RealcompactStar),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_ccc_of_weight not_weightAtMostContinuum

end RealcompactStar

end TopologyByExample.OpenProblems.Solutions.TbeOp6720
