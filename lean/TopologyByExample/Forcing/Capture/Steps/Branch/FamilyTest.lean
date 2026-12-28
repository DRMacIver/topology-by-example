/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Panel
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Consistent
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# A uniform test for one family of tree filters

Each level carries a possibly principal ultrafilter. The ground codes
for the slalom widths and alphabet sizes give a single test for the list
property in all extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch.Formula

open TransitiveModel CaptureGuides Capture.Trace CaptureFormula FormulaMeta
open TreePoset (Uniform)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {Ω π S B C K D U : ZFSet.{u}}

/-- The ultrafilter axioms on the letters allow singleton members. -/
theorem levelUltra : Uniform.{u} fun V _ ρ ↦ Ultra V (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦ ZFSet.omega ∈ ρ 0 ∧
      ρ 0 ⊆ powersetIn V ZFSet.omega ∧ (∀ A ∈ ρ 0, ∃ l ∈ ZFSet.omega, l ∈ A) ∧
      (∀ A ∈ ρ 0, ∀ B ∈ ρ 0, A ∩ B ∈ ρ 0) ∧
      ∀ A ∈ powersetIn V ZFSet.omega, A ∈ ρ 0 ∨ ZFSet.omega \ A ∈ ρ 0 := by
    uform [term_inter, term_sdiff, term_powersetIn]
  exact h.of_iff fun _ _ _ _ ↦
    ⟨fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩,
      fun h ↦ ⟨h.top, h.sub, h.witness, h.inter, h.ultra⟩⟩

/-- Coherence, measurability and the list requirement for a single guide. -/
def FamilyTest (V : Set ZFSet.{u}) [TransitiveModel V] (Ω π S B C K D : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc Ω (powersetIn V (powersetIn V ZFSet.omega)) D ∧
    (∀ α ∈ Ω, Ultra V (apply D α) ∧ Limits S B (apply D α) ∧
      ListsFor V (apply D α) S B C K) ∧
    ∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β → ∀ A ∈ apply D α,
      Large (apply D β) fun l ↦ down π β α l ∈ A

/-- A uniform definition of a tree guide with lists. -/
theorem familyTest : Uniform.{u} fun V _ ρ ↦
    FamilyTest V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold FamilyTest Large down
  uform_auto [levelUltra, limits, listsFor]

private theorem level_limits_iff (h : Algebra S B) (hu : Ultra V U) :
    Limits S B U ↔ Measurable S B U :=
  limits_of_sub h fun _ ha _ hl ↦ h.nat (((mem_powersetIn omega_mem).mp (hu.sub ha)).2 hl)

/-- At each level, the positivity hypothesis follows from properness. -/
theorem familyTest_iff (hmv : M ⊆ V) (hc : Scales M C K) (h : Algebra S B) (hd : D ∈ V) :
    FamilyTest V Ω π S B C K D ↔
      Family V S B Ω π inhabited D ∧ HasLists M V S B Ω D := by
  constructor
  · rintro ⟨hf, hu, hp⟩
    exact ⟨⟨hd, hf, fun _ ha ↦ (hu _ ha).1, fun _ ha ↦ (hu _ ha).1.witness, hp,
      fun _ ha ↦ (level_limits_iff h (hu _ ha).1).mp (hu _ ha).2.1⟩,
      fun _ ha ↦ (lists_iff hmv hc).mp (hu _ ha).2.2⟩
  · rintro ⟨A, hl⟩
    exact ⟨A.func, fun _ ha ↦ ⟨A.ultra _ ha,
      (level_limits_iff h (A.ultra _ ha)).mpr (A.limits _ ha),
      (lists_iff hmv hc).mpr (hl _ ha)⟩, A.pull⟩

end TopologyByExample.Forcing.CaptureBranch.Formula
