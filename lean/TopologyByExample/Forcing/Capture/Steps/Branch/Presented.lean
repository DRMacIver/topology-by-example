/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.PanelRows
public import TopologyByExample.Forcing.Capture.Steps.Branch.PanelTest
public import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideFormula

/-!
# A uniform specification of the table of marked regions

The guide relation takes values in the model. Equality with a given
internal table can therefore be checked inside the model. Quantifying
over the underlying panel yields a specification of the table alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel CaptureIteration

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {Ω π X S B C K W : ZFSet.{u}}

open Capture.Trace
open CaptureFormula (Scales)
open TreePoset (Uniform)

namespace Formula

/-- The rows of the table are exactly the sets of marked regions. -/
def MarkedRows (V : Set ZFSet.{u}) [TransitiveModel V] (Ω W U : ZFSet.{u}) : Prop :=
  GuideRows Ω W (Valid V Ω U)

/-- A uniform test of all the rows. -/
theorem markedRows : Uniform.{u} fun V _ ρ ↦ MarkedRows V (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∀ d ∈ ρ 0, ∀ p ∈ V,
      p ∈ apply (ρ 1) d ↔ Valid V (ρ 0) (ρ 2) d p := by
    unfold Valid
    uform [conditions, marked, guide, CaptureFormula.Term.value]
  exact h.of_iff fun V _ ρ hρ ↦ guideRows_iff (r := Valid V (ρ 0) (ρ 2)) (hρ 0) (hρ 1)
    (fun _ _ _ hp ↦ trans (regions_mem (hρ 0) (apply_mem (hρ 2) (hρ 0))) hp.1)
    (fun _ _ _ _ ↦ Iff.rfl)

/-- The supplied table presents a panel with the designated projections and lists. -/
def Presents (V : Set ZFSet.{u}) [TransitiveModel V] (Ω π S B C K W : ZFSet.{u}) : Prop :=
  ∃ U ∈ V, apply U Ω = π ∧ PanelTest V Ω π S B C K U ∧ MarkedRows V Ω W U

/-- The projection system, tests, classes and table may all vary. -/
theorem presents : Uniform.{u} fun V _ ρ ↦
    Presents V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold Presents
  uform_auto [panelTest, markedRows]

/-- Recover the data for the tree iteration from the table specification. -/
theorem presents_iff (hmv : M ⊆ V) (hc : Scales M C K) (h : Algebra S B) (ho : Ω ∈ V) :
    Presents V Ω π S B C K W ↔
      ∃ U ∈ V, apply U Ω = π ∧ Panel V Ω π S B U ∧ AllLists M V Ω S B U ∧
        GuideRows Ω W (Valid V Ω U) := by
  unfold Presents MarkedRows
  refine exists_congr fun _ ↦ and_congr_right fun hu ↦ ?_
  rw [panelTest_iff hmv hc h ho hu, and_assoc]

end Formula

/-- Every tall system admits a table satisfying the uniform specification. -/
theorem Tall.exists_presentation (H : Tall V Ω π) (hmv : M ⊆ V) (hc : Scales M C K)
    (F : Frame V S X B) (hs : Stored V S B) (hl : AddsLists M V S B inhabited) :
    ∃ W ∈ V, Formula.Presents V Ω π S B C K W := by
  obtain ⟨U, hu, W, hw, he, A, ha, hr⟩ := H.exists_rows hmv F hs hl
  exact ⟨W, hw, (Formula.presents_iff hmv hc F.alg H.levels.indices).mpr
    ⟨U, hu, he, A, ha, hr⟩⟩

end TopologyByExample.Forcing.CaptureBranch
