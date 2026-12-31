/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteThreshold
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# The bounding number and α₄ dyadic compacta

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal TopologicalSpace Topology

namespace TopologyByExample.CompactHausdorff

/-- If the bounding number is ℵ₁ then every dyadic α₄ space is metrizable. -/
theorem metrizable_of_dyadic_alphaFour {X : Type*} [TopologicalSpace X] [DyadicSpace X]
    [Alpha.Space .four X] (hb : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    MetrizableSpace X := by
  by_contra hn
  obtain ⟨f, hf⟩ := dyadic_not_metrizable_contains_cantorCube_omegaOne hn
  exact (WideDiscrete.not_four (I := OmegaOne) (X := Bool)
    (hb.trans OrdinalCardinalities.omegaOne.symm).le) (Alpha.of_embedding hf)

end TopologyByExample.CompactHausdorff
