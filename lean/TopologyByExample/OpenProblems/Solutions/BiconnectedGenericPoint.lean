/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.Theorems.DispersionHomotopy
import TopologyByExample.Theorems.DispersionT0
import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Biconnected spaces without the Kolmogorov property

With a dispersion point the space is indiscrete. Without one it has a generic point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.BiconnectedGenericPoint

open FrontierMined

/-- A biconnected space failing T₀ is extremally disconnected. -/
theorem op8272 : ¬Curated100Frontier8272 := by
  rintro ⟨X, _, _, hne, hnt⟩
  have : PreirreducibleSpace X := by
    by_cases h : HasDispersionPoint X
    · have := indiscreteTopology_of_hasDispersionPoint_not_t0 hnt
      exact preirreducibleSpace_of_indiscreteTopology
    · have := BiconnectedSpace.generic_of_not_t1_of_not_dispersion
        (X := X) (fun _ ↦ hnt inferInstance) h
      exact HasGenericPoint.hyperconnected
  exact hne extremallyDisconnected_of_preirreducibleSpace

end TopologyByExample.OpenProblems.Solutions.BiconnectedGenericPoint
