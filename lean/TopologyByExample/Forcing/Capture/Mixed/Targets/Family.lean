/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Recipe
public import TopologyByExample.Forcing.Capture.Mixed.Targets.Order
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Marking an explicit family

Use the carrier and order of the guide as the first two parameters,
and the family of trees as the third. The guide's greatest element
does not occur in the conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel TreePoset CaptureFormula CaptureIteration CaptureCanonical

/-- The three components of the simultaneous marking order for a given family. -/
def familyRecipe : Recipe.{u} where
  points := {
    test V _ X B L A := ∀ p ∈ V, p ∈ X ↔ Point V B L A p
    uniform := by uform_auto [uniform_point] }
  order := {
    test V _ X B L A := ∀ z ∈ V, z ∈ X ↔ ∃ p ∈ V, ∃ q ∈ V,
      z = ZFSet.pair p q ∧ Point V B L A p ∧ Point V B L A q ∧ Further p q
    uniform := by
      have hf : Uniform.{u} fun _ _ ρ ↦ Further (ρ 0) (ρ 1) := .bounded (pure_further 0 1)
      uform_auto [hf, uniform_point] }
  top := {
    test V _ X B L A := X =
      ZFSet.pair (ZFSet.pair (ZFSet.pair B L) (ZFSet.pair A (fins V))) (ZFSet.pair ∅ ∅)
    uniform := by uform_auto [finiteTerm] }

/-- Correctness without any preservation assumption on the guide. -/
theorem familyRecipe_spec {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
    {A : ZFSet.{u}} (ha : A ∈ V) :
    Describes familyRecipe (poset P ha) P.P P.le A := by
  refine ⟨fun X hx ↦ ?_, fun X hx ↦ ?_, fun _ _ ↦ Iff.rfl⟩
  · rw [eq_iff_forall_mem hx (poset P ha).P_mem]
    exact forall_congr' fun _ ↦ forall_congr' fun _ ↦ iff_congr Iff.rfl (point_iff ha)
  rw [eq_iff_forall_mem hx (poset P ha).le_mem]
  refine forall_congr' fun z ↦ forall_congr' fun hz ↦ iff_congr Iff.rfl ?_
  refine ⟨?_, ?_⟩
  · rintro ⟨p, -, q, -, rfl, hp, hq, h⟩
    exact pair_mem_pairSep.mpr ⟨(point_iff ha).mp hp, (point_iff ha).mp hq, h⟩
  intro h
  change z ∈ ZFSet.pairSep Further (conditions P A) (conditions P A) at h
  obtain ⟨p, hp, q, hq, rfl, hf⟩ := ZFSet.mem_pairSep.mp h
  exact ⟨p, trans (conditions_mem P ha) hp, q, trans (conditions_mem P ha) hq,
    rfl, (point_iff ha).mpr hp, (point_iff ha).mpr hq, hf⟩

end TopologyByExample.Forcing.CaptureMarks
