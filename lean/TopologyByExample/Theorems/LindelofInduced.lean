/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofProper
public import TopologyByExample.Operators.IndiscreteBlowUps
import TopologyByExample.Operators.ProductTransfers

/-!
# Alster and Lindelöf product properties under inducing surjections

A proper surjection preserves and reflects all four conditions, in particular
when it induces the topology on its domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Topology TopologicalSpace

namespace TopologyByExample

/-- Agreement on four conditions controlling Lindelöfness of products. -/
structure LindelofProductAgreement (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :
    Prop where
  /-- The Alster property agrees. -/
  alster : Alster X ↔ Alster Y
  /-- Productive Lindelöfness agrees. -/
  productive : ProductivelyLindelof X ↔ ProductivelyLindelof Y
  /-- Powerful Lindelöfness agrees. -/
  powerful : PowerfullyLindelof X ↔ PowerfullyLindelof Y
  /-- Lindelöfness of the square agrees. -/
  square : LindelofSquare X ↔ LindelofSquare Y

namespace LindelofProductAgreement

universe u v

variable {X I : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- Proper surjections preserve and reflect the four covering conditions. -/
theorem of_proper (hf : IsProperMap f) (hs : Surjective f) : LindelofProductAgreement X Y where
  alster := ⟨fun h ↦ h.image hf.continuous hs, fun h ↦ h.preimage hf⟩
  productive := ⟨fun h ↦ h.image hf.continuous hs, fun h ↦ h.preimage hf⟩
  powerful := ⟨fun h ↦ h.image hf.continuous hs, fun h ↦ h.preimage hf⟩
  square := ⟨fun h ↦ h.image hf.continuous hs, fun h ↦ h.preimage hf⟩

/-- The topology induced by a surjection gives agreement. -/
theorem of_inducing (hf : IsInducing f) (hs : Surjective f) : LindelofProductAgreement X Y :=
  of_proper (proper_of_inducing hf hs) hs

/-- Agreement is symmetric. -/
theorem symm (h : LindelofProductAgreement X Y) : LindelofProductAgreement Y X :=
  ⟨h.alster.symm, h.productive.symm, h.powerful.symm, h.square.symm⟩

/-- Passing to the Kolmogorov quotient preserves and reflects the four conditions. -/
theorem quotient : LindelofProductAgreement (SeparationQuotient X) X :=
  (of_inducing SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

/-- None of the four conditions detects a nonempty indiscrete product factor. -/
theorem prod_indiscrete [IndiscreteTopology Y] [Nonempty Y] :
    LindelofProductAgreement (X × Y) X :=
  of_inducing isInducing_fst_of_indiscreteTopology Prod.fst_surjective

/-- A single indistinguishable twin does not change any of the conditions. -/
theorem singlePoint : LindelofProductAgreement (SinglePointBlowUp X) X :=
  of_inducing SinglePointBlowUp.isInducing_retract SinglePointBlowUp.retract_surjective

/-- A fibre of indistinguishable points does not change any of the conditions. -/
theorem singlePointBy : LindelofProductAgreement (SinglePointBlowUpBy X I) X :=
  of_inducing SinglePointBlowUpBy.isInducing_retract SinglePointBlowUpBy.retract_surjective

end LindelofProductAgreement

end TopologyByExample
