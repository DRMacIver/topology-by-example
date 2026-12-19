/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.CpBoolCriterion
import TopologyByExample.Theorems.CpBoolCover
import TopologyByExample.Theorems.CpBoolSeparable
import TopologyByExample.Theorems.CpBoolSequential
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Boolean pointwise functions and the k-space test

An uncountable discrete domain refutes the unrestricted k-space implication
in the catalogue. Both implications hold on σ-compact domains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.TkachukCpOpenProblems

private def boolEquiv (X : Type) [TopologicalSpace X] :
    CpSpaceBool X ≃ₜ PointwiseFunctionSpace X Bool where
  toFun f := ⟨⟨f.val, f.property⟩⟩
  invFun f := ⟨f.toFun, f.toContinuousMap.continuous⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_rng.mpr continuous_subtypeVal
  continuous_invFun := PointwiseFunctionSpace.isEmbedding_toFun.continuous.subtype_mk _

/-- TBE-OP-1110 as formalised is false. An uncountable discrete space gives
a compact Boolean cube of uncountable tightness. -/
theorem not_zeroDimCpBoolKSpaceImpliesFrechet : ¬ZeroDimCpBoolKSpaceImpliesFrechet := by
  intro h
  let : TopologicalSpace ℝ := ⊥
  have : DiscreteTopology ℝ := ⟨rfl⟩
  have : CompactSpace (PointwiseFunctionSpace ℝ Bool) :=
    PointwiseFunctionSpace.compact_of_discrete inferInstance inferInstance
  have : CompactSpace (CpSpaceBool ℝ) := (boolEquiv ℝ).symm.compactSpace
  have hk : IsKSpace (CpSpaceBool ℝ) := by
    intro s hs
    exact (hs univ isCompact_univ).preimage (continuous_id.subtype_mk fun x ↦ mem_univ x)
  have := h ℝ inferInstance inferInstance hk
  have : FrechetUrysohnSpace (PointwiseFunctionSpace ℝ Bool) :=
    (boolEquiv ℝ).symm.isEmbedding.isInducing.frechetUrysohnSpace
  exact PointwiseFunctionSpace.not_countablyTight_of_discrete (X := ℝ) (Y := Bool)
    CompactHausdorff.sequential_countablyTight

private theorem frechet_of_sigmaCompact (X : Type) [TopologicalSpace X]
    [T35Space X] [ZeroDimensionalSpace X] [SigmaCompactSpace X]
    (h : CompactlyGeneratedSpace (CpSpaceBool X)) : FrechetUrysohnSpace (CpSpaceBool X) := by
  have hk := (Homeomorph.compactlyGenerated_iff (boolEquiv X)).mp h
  have := PointwiseFunctionSpace.frechet_of_totallySeparated_sigmaCompact
    inferInstance inferInstance inferInstance hk
  exact (boolEquiv X).isEmbedding.isInducing.frechetUrysohnSpace

/-- The σ-compact case of TBE-OP-1110. -/
theorem zeroDimCpBoolKSpaceImpliesFrechet_sigmaCompact (X : Type) [TopologicalSpace X]
    (ht : T35Space X) (hz : ZeroDimensionalSpace X) (hs : SigmaCompactSpace X)
    (hk : IsKSpace (CpSpaceBool X)) : FrechetUrysohnSpace (CpSpaceBool X) := by
  refine frechet_of_sigmaCompact X (compactlyGeneratedSpace_of_isClosed_of_t2 fun s h ↦
    hk s fun K hK ↦ ?_)
  have he : (Subtype.val : K → CpSpaceBool X) ⁻¹' s = Subtype.val ⁻¹' (s ∩ K) :=
    Set.ext fun x ↦ ⟨fun hx ↦ ⟨hx, x.property⟩, fun hx ↦ hx.1⟩
  rw [he]
  exact (h K hK).preimage continuous_subtypeVal

/-- The σ-compact case of TBE-OP-1473. -/
theorem zeroDimCpBoolSequentialImpliesFrechet_sigmaCompact (X : Type) [TopologicalSpace X]
    (ht : T35Space X) (hz : ZeroDimensionalSpace X) (hs : SigmaCompactSpace X)
    (h : SequentialSpace (CpSpaceBool X)) : FrechetUrysohnSpace (CpSpaceBool X) :=
  frechet_of_sigmaCompact X inferInstance

/-- The separable case of TBE-OP-1473. -/
theorem zeroDimCpBoolSequentialImpliesFrechet_separable (X : Type) [TopologicalSpace X]
    (ht : T35Space X) (hz : ZeroDimensionalSpace X) (hs : SeparableSpace X)
    (h : SequentialSpace (CpSpaceBool X)) : FrechetUrysohnSpace (CpSpaceBool X) := by
  have := PointwiseFunctionSpace.frechet_of_sequential_of_separable
    inferInstance hs inferInstance inferInstance (boolEquiv X).isQuotientMap.sequentialSpace
  exact (boolEquiv X).isEmbedding.isInducing.frechetUrysohnSpace

/-- TBE-OP-1473 holds on every zero-dimensional Tychonoff domain. -/
theorem zeroDimCpBoolSequentialImpliesFrechet : ZeroDimCpBoolSequentialImpliesFrechet := by
  intro X t _ht hz hs
  have : SequentialSpace (PointwiseFunctionSpace X Bool) :=
    (boolEquiv X).isQuotientMap.sequentialSpace
  have := PointwiseFunctionSpace.frechet_of_sequential_bool (X := X)
  exact (boolEquiv X).isEmbedding.isInducing.frechetUrysohnSpace

end TopologyByExample.OpenProblems.TkachukCpOpenProblems
