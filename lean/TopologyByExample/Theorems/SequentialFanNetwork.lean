/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialFanCharts
import all TopologyByExample.Theorems.SequentialFanCharts

/-!
# Countable networks on separable closed test spaces

A point-countable refinement makes the closed separable subspaces
Lindelöf. A σ-locally finite network on each therefore yields the
hereditary Lindelöf property needed for Fréchet selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FanTightness

variable {X : Type*} [TopologicalSpace X] [FanTightness .fin X] [SequentialSpace X]

/-- The separable test with point-countable refinements and a network. -/
theorem frechet_meta_network [MetaLindelofSpace X] [SigmaLocallyFiniteNetwork X]
    (hs : R1Space X ∨ LocallyHausdorffSpace X) : FrechetUrysohnSpace X := by
  refine frechet_hl_separable (fun C hc _ ↦ ?_) hs
  have := lindelof C hc
  have : SigmaLocallyFiniteNetwork C :=
    SigmaLocallyFiniteNetwork.of_isInducing IsEmbedding.subtypeVal.isInducing
  have := SigmaLocallyFiniteNetwork.countable_of_lindelof (X := C)
  exact CountableNetwork.hereditarilyLindelof

end TopologyByExample.FanTightness
