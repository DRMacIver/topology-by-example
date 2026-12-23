/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Capture
public import TopologyByExample.Theorems.TinyBundle001
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CantorCubeSequences

/-!
# The capturing principle implies `𝔰 = ℵ₁`

The compact set which is given by the capturing principle is a closed subset of the space of binary
sequences of length `ω₁` and is not sequentially compact. So `𝔰 = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Capturing

open CompactHausdorff CardinalCharacteristics

/-- **The capturing principle implies `𝔰 = ℵ₁`.** -/
theorem CapturingPrinciple.splittingNumber_eq (h : CapturingPrinciple) :
    splittingNumber = Cardinal.aleph.{0} 1 := by
  by_contra hs
  have : SeqCompactSpace Point := (seqCompactSpace_cantorCube_iff _).mpr (by
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    simpa using lt_of_le_of_ne aleph_one_le_splittingNumber (Ne.symm hs))
  obtain ⟨K, hK⟩ := h
  have : SeqCompactSpace K :=
    hK.isClosed.isClosedEmbedding_subtypeVal.seqCompactSpace
  exact hK.not_hasNontrivialConvergentSequence
    (seqCompact_infinite_hasNontrivialConvergentSequence
      (not_finite_iff_infinite.mpr hK.infinite))

end TopologyByExample.Capturing
