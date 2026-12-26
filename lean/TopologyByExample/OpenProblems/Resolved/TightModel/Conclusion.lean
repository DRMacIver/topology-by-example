/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Remainder
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff

/-!
# TBE-OP-4913 from the iteration principles

We apply the stationary-domain version of the P-ideal principle and the
discrete-subspace conclusion motivated by the revised one-stage forcing
lemma of Dow and Tall (arXiv:1607.04756 and the 2018 revision). The
large-cover argument uses diamond on countable cofinality. Erdős–Rado
replaces square when the continuum is ℵ₂. The topological argument
is independent of the joint consistency proof in TightModel.Certificate.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TightIteration

open FrontierMined TightReflection

/-- The iteration principles exclude a countably tight completely normal
compact Hausdorff space failing hereditary paracompactness. -/
theorem op4913 : IterationPrinciples →
    ¬ CompactHausdorffFrontierCountablyTightT5NotHereditarilyParacompact := by
  rintro h ⟨X, _, _, _, _, _, hn⟩
  exact hn (hereditary_iteration h)

/-- The version paired with the joint certificate uses cardinal arithmetic
in the singular step and requires no square principle. -/
theorem op4913_of_arithmetic : (TreeArithmetic ∧ Remainder) →
    ¬ CompactHausdorffFrontierCountablyTightT5NotHereditarilyParacompact :=
  fun h ↦ op4913 (iteration_of_remainder h)

end TopologyByExample.OpenProblems.Resolved.TightIteration
