/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Forcing.Certificates.Basic
import TopologyByExample.Axioms.Independence.Witnesses
import TopologyByExample.Forcing.ColumnModels.RandomContinuumRows
import TopologyByExample.Forcing.Principles.NullCovering

/-!
# A random extension with small null uniformity and large bounding number

Use the extension by ℵ₃ random reals of the model of Martin's axiom for
ℵ₁ dense sets. The three cardinal comparisons are certified in one model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CTEfimov

open Forcing CardinalCharacteristics

/-- A joint certificate for the hypotheses used in TBE-OP-11793. -/
public noncomputable def consistent : ConsistentWithZFC
    (nullUniformityNumber = ℵ₁ ∧ nullCoveringNumber = 𝔠 ∧ boundingNumber ≠ ℵ₁) := by
  apply Classical.choice
  obtain ⟨N, h, hN⟩ := UniverseProfile.realised_random_martin_readings.{0}
  have hu : N.Witnesses (nullUniformityNumber = ℵ₁) :=
    .of_sentence NullUniformityEqAleph1In.exists_sentence nullUniformityEqAleph1In_univ_iff
      hN.nullUniformity
  have hc : N.Witnesses (nullCoveringNumber = 𝔠) :=
    .of_sentence NullCoveringEqContinuumIn.exists_sentence nullCoveringEqContinuumIn_univ_iff
      hN.nullCovering
  exact (hu.and (hc.and (.bounding_ne (h.largeBounding.mp rfl)))).consistent

end TopologyByExample.OpenProblems.Resolved.CTEfimov
