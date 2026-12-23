/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.System
import TopologyByExample.Forcing.Examples.SigmaCentredPart1
import TopologyByExample.Forcing.LargePower.Ground

/-!
# The ground model

There is a countable transitive model of the continuum hypothesis and `♢` with a binary Souslin tree
in which `2^ℵ₁` is larger than `ℵ₂`. In this model there is a sequence of stages for the family of
perfect trees.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel

/-- **The ground model.** -/
theorem exists_ground : ∃ M : CTM.{u}, CHIn M.carrier ∧ DiamondIn M.carrier ∧
    ExistsBinarySouslinTreeIn M.carrier ∧
    ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier) ∧
    ∃ ι r G U, IsSystem M.carrier ι r G U := by
  obtain ⟨M, hCH, -, -, -, hge, -, -, -, -, hD, hS, -⟩ := exists_ctm_model5a_full.{u}
  have hP := powersetIn_mem (M := M.carrier) omega_mem
  have h1 := aleph1In_mem (M := M.carrier)
  refine ⟨M, hCH, hD, hS, fun h ↦ not_hasInjectionIn_cardSuccIn (aleph2In_mem (M := M.carrier)) ?_,
    exists_isSystem hD⟩
  exact hasInjectionIn_trans aleph3In_mem alephOmegaIn_mem aleph2In_mem
    (hasInjectionIn_of_subset aleph3In_mem (alephNatIn_subset_alephOmegaIn 3))
    (hasInjectionIn_trans alephOmegaIn_mem (powersetIn_mem hP) aleph2In_mem hge
      (hasInjectionIn_trans (powersetIn_mem hP) (powersetIn_mem h1) aleph2In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hP h1 hCH) h))

end TopologyByExample.Forcing.EightModels
