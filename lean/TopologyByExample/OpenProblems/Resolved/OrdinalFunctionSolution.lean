/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Spaces.OrdinalFunctionLarge
import all TopologyByExample.Theorems.PointGames

/-!
# A W-space outside all Σ-products of first-countable spaces

Use the pointwise function group of the closed ordinal of size ℵ₂.
The test at the zero function applies to arbitrary first-countable
factors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions

open QagtPartQ2 OrdinalFunction

/-- TBE-OP-1288. The real-valued pointwise function space on the closed
ordinal of size ℵ₂ has the required properties in ZFC. -/
theorem ordinalFunction1288 : TkachukZfcWSpaceNotInSigmaProdFirstCountable := by
  refine ⟨Space 2 ℝ, inferInstance, tychonoff 2 ℝ, ?_, not_sigma ℝ one_lt_two⟩
  intro f
  obtain ⟨U, hu, hw⟩ := (game 2 ℝ).out f
  refine ⟨fun n t ↦ interior (U n t), fun n t ↦
    ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr (hu n t)⟩, ?_⟩
  exact fun s hs ↦ hw s fun n ↦ interior_subset (hs n)

end TopologyByExample.OpenProblems.Solutions
