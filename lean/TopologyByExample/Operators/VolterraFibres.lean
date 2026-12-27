/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraInducing
public import TopologyByExample.Operators.IndiscreteBlowUps
import TopologyByExample.Operators.ProductTransfers
import Mathlib.Tactic.TypeStar

/-!
# Almost P-spaces and Volterra properties under indiscrete expansions

Products with an indiscrete factor and single-point expansions carry the
topology induced by the natural projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

universe u v

variable {X : Type u} [TopologicalSpace X]

namespace IndiscreteProd

variable {I : Type v} [TopologicalSpace I] [IndiscreteTopology I] [Nonempty I]

/-- The almost P condition ignores a nonempty indiscrete factor. -/
theorem almostP_iff : AlmostPSpace (X × I) ↔ AlmostPSpace X :=
  AlmostPSpace.induced_iff isInducing_fst_of_indiscreteTopology Prod.fst_surjective

/-- The Volterra condition ignores a nonempty indiscrete factor. -/
theorem volterra_iff : VolterraSpace (X × I) ↔ VolterraSpace X :=
  VolterraSpace.induced_iff isInducing_fst_of_indiscreteTopology Prod.fst_surjective

/-- The weak Volterra condition ignores a nonempty indiscrete factor. -/
theorem weaklyVolterra_iff : WeaklyVolterraSpace (X × I) ↔ WeaklyVolterraSpace X :=
  WeaklyVolterraSpace.induced_iff isInducing_fst_of_indiscreteTopology Prod.fst_surjective

end IndiscreteProd

namespace SinglePointBlowUp

/-- Duplicating a point preserves and reflects the almost P property. -/
theorem almostP_iff : AlmostPSpace (SinglePointBlowUp X) ↔ AlmostPSpace X :=
  AlmostPSpace.induced_iff isInducing_retract retract_surjective

/-- Duplicating a point preserves and reflects the Volterra property. -/
theorem volterra_iff : VolterraSpace (SinglePointBlowUp X) ↔ VolterraSpace X :=
  VolterraSpace.induced_iff isInducing_retract retract_surjective

/-- Duplicating a point preserves and reflects the weak Volterra property. -/
theorem weaklyVolterra_iff : WeaklyVolterraSpace (SinglePointBlowUp X) ↔ WeaklyVolterraSpace X :=
  WeaklyVolterraSpace.induced_iff isInducing_retract retract_surjective

end SinglePointBlowUp

namespace SinglePointBlowUpBy

variable {I : Type u}

/-- Expanding a point preserves and reflects the almost P property. -/
theorem almostP_iff : AlmostPSpace (SinglePointBlowUpBy X I) ↔ AlmostPSpace X :=
  AlmostPSpace.induced_iff isInducing_retract retract_surjective

/-- Expanding a point preserves and reflects the Volterra property. -/
theorem volterra_iff : VolterraSpace (SinglePointBlowUpBy X I) ↔ VolterraSpace X :=
  VolterraSpace.induced_iff isInducing_retract retract_surjective

/-- Expanding a point preserves and reflects the weak Volterra property. -/
theorem weaklyVolterra_iff :
    WeaklyVolterraSpace (SinglePointBlowUpBy X I) ↔ WeaklyVolterraSpace X :=
  WeaklyVolterraSpace.induced_iff isInducing_retract retract_surjective

end SinglePointBlowUpBy

end TopologyByExample
