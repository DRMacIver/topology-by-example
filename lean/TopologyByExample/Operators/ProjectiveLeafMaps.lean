/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveProperties
public import TopologyByExample.Operators.FunctionallyCountablePrivate
public import TopologyByExample.Operators.IndiscreteBlowUps

/-!
# Metrizable images of private extensions and single-point blow-ups

Every continuous map to a metrizable space factors through the projection
for both constructions. The projection is an inducing surjection in the
case of a blow-up.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.Projectively

universe u

variable {X I : Type u} [TopologicalSpace X]
  {P : ∀ Y : Type, [TopologicalSpace Y] → Prop}

/-- Adding two private leaves over each point leaves the projective property unchanged. -/
theorem private_iff : Projectively P (PrivateExtension X) ↔ Projectively P X := by
  refine ⟨fun h ↦ h.image PrivateExtension.continuous_proj
    (fun x ↦ ⟨PrivateExtension.base x, rfl⟩), fun h Z _ _ _ f hf hs ↦ ?_⟩
  let := metrizableSpaceMetric Z
  refine h Z (f ∘ PrivateExtension.base) (hf.comp PrivateExtension.embedding.continuous)
    fun z ↦ ?_
  obtain ⟨y, rfl⟩ := hs z
  exact ⟨PrivateExtension.proj y, congrFun (PrivateExtension.factor_map hf) y⟩

/-- Blowing up a point by an indistinguishable twin leaves the property unchanged. -/
theorem singlePoint_iff : Projectively P (SinglePointBlowUp X) ↔ Projectively P X :=
  induced_iff SinglePointBlowUp.isInducing_retract SinglePointBlowUp.retract_surjective

/-- The same equivalence holds for arbitrary sizes of the new fibre. -/
theorem singlePointBy_iff : Projectively P (SinglePointBlowUpBy X I) ↔ Projectively P X :=
  induced_iff SinglePointBlowUpBy.isInducing_retract SinglePointBlowUpBy.retract_surjective

end TopologyByExample.Projectively
