/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Alphabet
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Coding
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Iteration
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Sections
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Transfer

/-!
# Building one extension

The alphabet is chosen anew at each step so that it can handle families
indexed by the entire current space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

open scoped PiCountable in
/-- The labeled space gives a lift for any one sequence of supports. -/
theorem exists_step : LiftStep := by
  intro X t m U ho hd
  obtain ⟨s, rfl⟩ := Supports.of_open U ho hd
  obtain ⟨C, _, B, hm, hz, hc, ha⟩ := exists_alphabet_embedding X
  let := metrizableSpaceMetric C
  have : MetrizableSpace (Supports.Ambient X C) := by infer_instance
  refine ⟨s.model B, inferInstance, inferInstance, s.base B, s.continuous_base B,
    s.relative B, s.cut B, fun _ h ↦ ?_, s.codedCover B hc⟩
  exact coveringDimLe_of_sections continuous_fst (s.sections B ha) h

end TopologyByExample.OpenProblems.DimensionGap
