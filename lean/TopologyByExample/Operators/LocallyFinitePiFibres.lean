/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Operators.IndiscreteBlowUps
import TopologyByExample.Operators.ProductTransfers
import Mathlib.Tactic.TypeStar

/-!
# Sigma-locally finite π-bases and indistinguishable points

Passing to the Kolmogorov quotient, inserting indistinguishable copies
of one point or taking a product with a nonempty indiscrete factor all
preserve and reflect the existence of a sigma-locally finite π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- Sigma-locally finite π-bases pass to and from the Kolmogorov quotient. -/
theorem KolmogorovQuotient.sigmaLocallyFinitePiBase_iff :
    SigmaLocallyFinitePiBase (SeparationQuotient X) ↔ SigmaLocallyFinitePiBase X :=
  (SigmaLocallyFinitePiBase.induced_iff SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

/-- A nonempty indiscrete factor preserves and reflects the existence of such a π-base. -/
theorem IndiscreteProd.sigmaLocallyFinitePiBase_iff {I : Type v} [TopologicalSpace I]
    [IndiscreteTopology I] [Nonempty I] :
    SigmaLocallyFinitePiBase (X × I) ↔ SigmaLocallyFinitePiBase X :=
  SigmaLocallyFinitePiBase.induced_iff isInducing_fst_of_indiscreteTopology
    Prod.fst_surjective

/-- Duplicating a point preserves and reflects the existence of such a π-base. -/
theorem SinglePointBlowUp.sigmaLocallyFinitePiBase_iff :
    SigmaLocallyFinitePiBase (SinglePointBlowUp X) ↔ SigmaLocallyFinitePiBase X :=
  SigmaLocallyFinitePiBase.induced_iff SinglePointBlowUp.isInducing_retract
    SinglePointBlowUp.retract_surjective

/-- Expanding a point preserves and reflects the existence of such a π-base. -/
theorem SinglePointBlowUpBy.sigmaLocallyFinitePiBase_iff {I : Type u} :
    SigmaLocallyFinitePiBase (SinglePointBlowUpBy X I) ↔ SigmaLocallyFinitePiBase X :=
  SigmaLocallyFinitePiBase.induced_iff SinglePointBlowUpBy.isInducing_retract
    SinglePointBlowUpBy.retract_surjective

end TopologyByExample
