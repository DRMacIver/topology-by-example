/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GDeltaLindelofTransfers
public import TopologyByExample.Theorems.CompletelyBaireMaps
public import TopologyByExample.Operators.IndiscreteBlowUps
public import TopologyByExample.Operators.ProductTransfers

/-!
# Indiscrete factors and indistinguishable copies of a point

Apply inducing surjections to complete Baireness and Lindelöfness of the Gδ modification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X I : Type u} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CompletelyBaire

/-- A nonempty indiscrete factor does not affect complete Baireness. -/
theorem prod_indiscrete_iff [IndiscreteTopology Y] [Nonempty Y] :
    CompletelyBaire (X × Y) ↔ CompletelyBaire X :=
  inducing_iff isInducing_fst_of_indiscreteTopology Prod.fst_surjective

/-- Adding an indistinguishable twin preserves and reflects complete Baireness. -/
theorem singlePoint_iff : CompletelyBaire (SinglePointBlowUp X) ↔ CompletelyBaire X :=
  inducing_iff SinglePointBlowUp.isInducing_retract SinglePointBlowUp.retract_surjective

/-- Replacing a point by indistinguishable copies preserves and reflects complete Baireness. -/
theorem singlePointBy_iff : CompletelyBaire (SinglePointBlowUpBy X I) ↔ CompletelyBaire X :=
  inducing_iff SinglePointBlowUpBy.isInducing_retract SinglePointBlowUpBy.retract_surjective

end CompletelyBaire

namespace LindelofGDeltaModification

/-- The Kolmogorov quotient preserves and reflects Lindelöfness of the Gδ modification. -/
theorem quotient_iff :
    LindelofGDeltaModification (SeparationQuotient X) ↔ LindelofGDeltaModification X :=
  (induced_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

/-- A nonempty indiscrete factor does not affect Lindelöfness of the Gδ modification. -/
theorem prod_indiscrete_iff [IndiscreteTopology Y] [Nonempty Y] :
    LindelofGDeltaModification (X × Y) ↔ LindelofGDeltaModification X :=
  induced_iff isInducing_fst_of_indiscreteTopology Prod.fst_surjective

/-- The modification is Lindelöf after adding a twin exactly when it was originally. -/
theorem singlePoint_iff :
    LindelofGDeltaModification (SinglePointBlowUp X) ↔ LindelofGDeltaModification X :=
  induced_iff SinglePointBlowUp.isInducing_retract SinglePointBlowUp.retract_surjective

/-- Adding any number of indistinguishable copies of a point gives the same test. -/
theorem singlePointBy_iff :
    LindelofGDeltaModification (SinglePointBlowUpBy X I) ↔ LindelofGDeltaModification X :=
  induced_iff SinglePointBlowUpBy.isInducing_retract SinglePointBlowUpBy.retract_surjective

end LindelofGDeltaModification

end TopologyByExample
