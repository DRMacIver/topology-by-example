/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.FamilyTest
public import TopologyByExample.Forcing.Capture.Steps.Branch.Lists
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# A uniform test for a panel of tree guides

The guide indexed by a level chooses a node on that level. Collectively
the guides choose every node. Both requirements can be tested on the
part of each record below the height of the tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch.Formula

open TransitiveModel CaptureGuides Capture.Trace
open CaptureFormula (Scales)
open TreePoset (Uniform)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {Ω π S B C K U : ZFSet.{u}}

/-- The tests on all records of a panel for a specified projection system. -/
def PanelTest (V : Set ZFSet.{u}) [TransitiveModel V] (Ω π S B C K U : ZFSet.{u}) : Prop :=
  (∀ η ∈ Ω, FamilyTest V Ω π S B C K (guideAt Ω U η)) ∧
    (∀ η ∈ Ω, ∃ k ∈ ZFSet.omega, ({k} : ZFSet.{u}) ∈ apply (guideAt Ω U η) η) ∧
    ∀ α ∈ Ω, ∀ k ∈ ZFSet.omega, ∃ η ∈ Ω, ({k} : ZFSet.{u}) ∈ apply (guideAt Ω U η) α

/-- The same formula tests tree panels in every extension. -/
theorem panelTest : Uniform.{u} fun V _ ρ ↦
    PanelTest V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold PanelTest guideAt
  uform_auto [familyTest]

/-- The test means precisely that a panel has lists on all its guides. -/
theorem panelTest_iff (hmv : M ⊆ V) (hc : Scales M C K) (h : Algebra S B)
    (ho : Ω ∈ V) (hu : U ∈ V) :
    PanelTest V Ω π S B C K U ↔ Panel V Ω π S B U ∧ AllLists M V Ω S B U := by
  have hh (η) (hη : η ∈ Ω) := familyTest_iff (Ω := Ω) (π := π) hmv hc h
    (D := guideAt Ω U η) (restrict_mem (apply_mem hu (trans ho hη)) ho)
  constructor
  · rintro ⟨hf, hp, ha⟩
    exact ⟨⟨hu, fun _ hη ↦ ((hh _ hη).mp (hf _ hη)).1, hp, ha⟩,
      fun _ hη ↦ ((hh _ hη).mp (hf _ hη)).2⟩
  · rintro ⟨A, hl⟩
    exact ⟨fun _ hη ↦ (hh _ hη).mpr ⟨A.family _ hη, hl _ hη⟩, A.principal, A.covers⟩

end TopologyByExample.Forcing.CaptureBranch.Formula
