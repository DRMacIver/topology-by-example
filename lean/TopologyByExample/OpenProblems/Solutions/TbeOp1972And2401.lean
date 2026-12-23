/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.TbeOp0460
public import TopologyByExample.Theorems.CozeroCoveringDimension

/-!
# Resolutions of `TBE-OP-1972` and `TBE-OP-2401`

Thin wrapper delegating to `TopologyByExample.CozeroCoveringDimension` and
`TopologyByExample.UniversalGroupDimension`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.TbeOp0478
open TopologyByExample.OpenProblems.Solutions.TbeOp0460
open TopologyByExample.CozeroCoveringDimension

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1972And2401

/-- Every normal space of covering dimension at most `n` has `CozeroCoveringDimLe n` (i.e., its
Stone–Čech compactification has covering dimension at most `n`). -/
theorem cozeroCoveringDimLe_of_normal_coveringDimLe {X : Type*} [TopologicalSpace X]
    [NormalSpace X] {n : ℕ} (hdim : CoveringDimLe n X) : CozeroCoveringDimLe n X :=
  CozeroCoveringDimension.cozeroCoveringDimLe_of_normal_coveringDimLe hdim

/-- Refutation of `TBE-OP-1972`: there is no universal 1-dimensional Hausdorff topological group of
weight `ℵ₀`. -/
theorem not_dikranjanShakhmatovUniversalGroupWeightTauDimN :
    ¬ Opit2Ch38To55.DikranjanShakhmatovUniversalGroupWeightTauDimN := by
  intro h
  obtain ⟨H, _, _, _, _, hdim, _, huniv⟩ := h ℵ₀ 1 le_rfl
  have : T2Space (Multiplicative ℝ) := inferInstanceAs (T2Space ℝ)
  have : NormalSpace (Multiplicative ℝ) := inferInstanceAs (NormalSpace ℝ)
  have : SecondCountableTopology (Multiplicative ℝ) :=
    inferInstanceAs (SecondCountableTopology ℝ)
  have hRdim : CozeroCoveringDimLe 1 (Multiplicative ℝ) :=
    cozeroCoveringDimLe_of_normal_coveringDimLe realLine_coveringDimLe_one
  have hCdim : CozeroCoveringDimLe 1 Circle :=
    cozeroCoveringDimLe_of_normal_coveringDimLe circle_coveringDimLe_one
  obtain ⟨φ, hφ⟩ := huniv (Multiplicative ℝ) inferInstance inferInstance hRdim
    (topWeight_le_aleph0_of_secondCountable (Multiplicative ℝ))
  obtain ⟨ψ, hψ⟩ := huniv Circle inferInstance inferInstance hCdim
    (topWeight_le_aleph0_of_secondCountable Circle)
  obtain ⟨f, hf⟩ := TbeOp0460.exists_isClosedEmbedding_square_nonabelian φ hφ ψ hψ
  have hf' : IsClosedEmbedding (stoneCechUnit ∘ f) :=
    (continuous_stoneCechUnit.comp hf.continuous).isClosedEmbedding
      (stoneCechUnit_injective_of_t2_topGroup.comp hf.injective)
  exact not_coveringDimLe_one_of_isClosedEmbedding hf' hdim

/-- Refutation of `TBE-OP-2401`: there is no universal 1-dimensional Hausdorff abelian topological
group of weight `ℵ₀`. -/
theorem not_dikranjanShakhmatovUniversalAbelianGroupWeightTauDimN :
    ¬ Opit2Ch38To55.DikranjanShakhmatovUniversalAbelianGroupWeightTauDimN := by
  intro h
  obtain ⟨H, _, _, _, _, hdim, _, huniv⟩ := h ℵ₀ 1 le_rfl
  have : T2Space (Multiplicative ℝ) := inferInstanceAs (T2Space ℝ)
  have : NormalSpace (Multiplicative ℝ) := inferInstanceAs (NormalSpace ℝ)
  have : SecondCountableTopology (Multiplicative ℝ) :=
    inferInstanceAs (SecondCountableTopology ℝ)
  have hRdim : CozeroCoveringDimLe 1 (Multiplicative ℝ) :=
    cozeroCoveringDimLe_of_normal_coveringDimLe realLine_coveringDimLe_one
  have hCdim : CozeroCoveringDimLe 1 Circle :=
    cozeroCoveringDimLe_of_normal_coveringDimLe circle_coveringDimLe_one
  obtain ⟨φ, hφ⟩ := huniv (Multiplicative ℝ) inferInstance inferInstance hRdim
    (topWeight_le_aleph0_of_secondCountable (Multiplicative ℝ))
  obtain ⟨ψ, hψ⟩ := huniv Circle inferInstance inferInstance hCdim
    (topWeight_le_aleph0_of_secondCountable Circle)
  obtain ⟨f, hf⟩ := TbeOp0460.exists_isClosedEmbedding_square_nonabelian φ hφ ψ hψ
  have hf' : IsClosedEmbedding (stoneCechUnit ∘ f) :=
    (continuous_stoneCechUnit.comp hf.continuous).isClosedEmbedding
      (stoneCechUnit_injective_of_t2_topGroup.comp hf.injective)
  exact not_coveringDimLe_one_of_isClosedEmbedding hf' hdim

end TopologyByExample.OpenProblems.Solutions.TbeOp1972And2401
