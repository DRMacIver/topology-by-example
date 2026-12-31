/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orthogonal.Normal
import TopologyByExample.Operators.OnePoint

/-!
# A separable tower compactum of uncountable tightness

For a tower with σ-centred club posets, weak separation and `ℵ₁ < 𝔟` suffice for complete
normality of the tower space. Its one-point compactification is scattered, which supplies
both zero-dimensionality and a nontrivial convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.MixedCompacta

open TopologicalSpace
open Cardinal hiding univ
open GammaNSpace OrdinalCombinatorics CompactHausdorff CardinalCharacteristics

/-- The scattered tower summand for the mixed compacta. -/
theorem tower_space (hNS : ExistsSigmaCentredNSVTower) (hw : WeakSeparation)
    (hb : ¬ CardinalCharacteristics.boundingNumber = ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      CompletelyNormalSpace X ∧ #X ≤ 𝔠 ∧ SeparableSpace X ∧ ¬ CountablyTightSpace X ∧
      ZeroDimensionalSpace X ∧ HasNontrivialConvergentSequence X := by
  obtain ⟨A, hA, hSC⟩ := hNS
  have : CompletelyNormalSpace (GammaN A) :=
    completelyNormalSpace_gammaN_of_weakSeparation hA hSC hw
      (lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm hb))
  obtain ⟨hc, ht, hs, hn, hu⟩ := onePoint_gammaN_not_tight hA
  let X := OnePoint (GammaN A)
  have : ScatteredSpace X := scatteredSpace_onePoint_iff.mpr (GammaNSpace.scatteredSpace hA)
  refine ⟨X, inferInstance, hc, ht, hn, ?_, hs, hu, ?_, ?_⟩
  · change #(Option (ℕ ⊕ OmegaOne)) ≤ 𝔠
    rw [mk_option, mk_sum, lift_id, lift_id, mk_nat,
      show #OmegaOne = ℵ₁ from TodorcevicStrongSSpace.cardinality]
    exact Cardinal.add_le_of_le aleph0_lt_continuum.le
      (Cardinal.add_le_of_le aleph0_lt_continuum.le aleph0_lt_continuum.le aleph_one_le_continuum)
      (one_le_aleph0.trans aleph0_lt_continuum.le)
  · have : TotallyDisconnectedSpace X := ScatteredSpace.totallyDisconnectedSpace
    have : TotallySeparatedSpace X := inferInstance
    exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace
  · have : SeqCompactSpace X := compact_t2_scattered_seqCompact
    have hInf : Infinite X := Infinite.of_injective
      (fun n : ℕ ↦ ((nat n : GammaN A) : OnePoint _)) (OnePoint.coe_injective.comp nat_injective)
    exact seqCompact_infinite_hasNontrivialConvergentSequence (not_finite_iff_infinite.mpr hInf)

end TopologyByExample.OpenProblems.Resolved.MixedCompacta
