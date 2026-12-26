/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.FunctionallyCountable
public import TopologyByExample.Operators.IndiscreteBlowUps

/-!
# Functionally countable spaces and single-point indiscrete blow-ups

The retraction collapsing the added fibre is an inducing surjection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.FunctionallyCountable

universe u

variable {X I : Type u} [TopologicalSpace X]

/-- Duplicating one point does not change functional countability. -/
theorem singlePoint_iff : FunctionallyCountable (SinglePointBlowUp X) ↔ FunctionallyCountable X :=
  induced_iff SinglePointBlowUp.isInducing_retract SinglePointBlowUp.retract_surjective

/-- Enlarging the fibre over one point does not change functional countability. -/
theorem singlePointBy_iff :
    FunctionallyCountable (SinglePointBlowUpBy X I) ↔ FunctionallyCountable X :=
  induced_iff SinglePointBlowUpBy.isInducing_retract SinglePointBlowUpBy.retract_surjective

end TopologyByExample.FunctionallyCountable
