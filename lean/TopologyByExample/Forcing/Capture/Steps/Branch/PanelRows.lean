/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.ChoosePanel
public import TopologyByExample.Forcing.Capture.Steps.Branch.GuideRows

/-!
# Panels for trees of height ω₁

At this height the nodes can be numbered by the levels. The panel
construction gives an internal record of the system together with an
internal table of the regions marked by each guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel Capture.Trace CaptureIteration

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {Ω π X S B U : ZFSet.{u}}

/-- Read a tall system together with its panel from a single record. -/
theorem Panel.data (A : Panel V Ω π S B U) (H : Tall V Ω π) (he : apply U Ω = π) :
    Data V Ω U := ⟨A.mem, he.symm ▸ H, S, B, he.symm ▸ A⟩

/-- Choose both the panel with lists and its guide rows in the current model. -/
theorem Tall.exists_rows (H : Tall V Ω π) (hmv : M ⊆ V) (F : Frame V S X B)
    (hs : Stored V S B) (hl : AddsLists M V S B inhabited) :
    ∃ U ∈ V, ∃ W ∈ V, apply U Ω = π ∧ Panel V Ω π S B U ∧ AllLists M V Ω S B U ∧
      GuideRows Ω W (Valid V Ω U) := by
  obtain ⟨U, hu, he, A, hw⟩ := exists_panel hmv F hs H.levels hl (exists_numbering H.height)
  obtain ⟨W, hm, hr⟩ := (A.data H he).rows
  exact ⟨U, hu, W, hm, he, A, hw, hr⟩

end TopologyByExample.Forcing.CaptureBranch
