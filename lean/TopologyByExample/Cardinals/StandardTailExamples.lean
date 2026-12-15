/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Theorems.MediumCluster9MainClosures
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Examples of right-order tail extensions

The half-disc axis forces spread continuum in both extensions built on
the half-disc. For the circles with extra points, use second countability
before adjoining the tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

theorem mk_tail_omegaOne : #OmegaOneTailOmegaOne = ℵ₁ := mk_tail mk_omegaOne.le

theorem weight_tail_longCircle : weight OmegaOneTailLongCircle ≤ ℵ₁ :=
  weight_tail_le weight_longCircle le_rfl

theorem piCharacter_tail_longCircle : piCharacter OmegaOneTailLongCircle ≤ ℵ₀ :=
  piCharacter_tail_le.trans_eq piCharacter_longCircle

theorem weight_tail_sierpinskiCircle : weight OmegaOneTailSierpinskiCircle ≤ ℵ₁ := by
  let := Theorems.MediumCluster9MainClosures.sierpinskiCircle_secondCountable
  exact weight_tail_secondCountable

theorem hereditaryDensity_tail_sierpinskiCircle :
    hereditaryDensity OmegaOneTailSierpinskiCircle ≤ ℵ₀ := by
  let := Theorems.MediumCluster9MainClosures.sierpinskiCircle_secondCountable
  exact hereditaryDensity_tail_secondCountable

private theorem loop_secondCountable : SecondCountableTopology (IndiscreteLoopBlowUp Circle) := by
  let := circle_hasClosedPoint
  exact IndiscreteLoopBlowUp.secondCountableTopology_iff.mpr inferInstance

theorem weight_tail_loop : weight OmegaOneTailIndiscreteLoopCircle ≤ ℵ₁ := by
  let := loop_secondCountable
  exact weight_tail_secondCountable

theorem hereditaryDensity_tail_loop : hereditaryDensity OmegaOneTailIndiscreteLoopCircle ≤ ℵ₀ := by
  let := loop_secondCountable
  exact hereditaryDensity_tail_secondCountable

private theorem halfDisc_spread : 𝔠 ≤ spread HalfDisc :=
  HalfDisc.cardinal_axis.symm.trans_le
    (mk_le_spread (isDiscrete_iff_discreteTopology.mpr HalfDisc.discreteTopology_axis))

theorem spread_tail_halfDisc : 𝔠 ≤ spread OmegaOneTailHalfDisc :=
  halfDisc_spread.trans
    (spread_le_of_isEmbedding RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding)

theorem spread_tail_halfDiscPlusPoint : 𝔠 ≤ spread OmegaOneTailHalfDiscPlusPoint :=
  halfDisc_spread.trans (spread_le_of_isEmbedding
    (RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding.comp IsEmbedding.inl))

assert_standard_axioms weight_tail_loop
assert_standard_axioms hereditaryDensity_tail_sierpinskiCircle
assert_standard_axioms spread_tail_halfDiscPlusPoint

end TopologyByExample.Cardinals.Standard
