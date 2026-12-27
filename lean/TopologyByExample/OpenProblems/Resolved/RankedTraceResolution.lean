/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.RankedTraceAscending
public import TopologyByExample.Theorems.Metacompactness

/-!
# A countable dense homogeneous hereditarily separable non-Lindelöf space

Cofinal countable grades on the Cantor trace answer TBE-OP-9558, TBE-OP-8530 and
TBE-OP-8439 affirmatively in ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver. Claude (Anthropic's AI model) added the last two theorems
under the same direction.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.RankedTraces

open RankedTrace

theorem op9558 : FrontierMined.Curated100Frontier9558 := by
  obtain ⟨cdh, hs, hn⟩ := ascending onto
  exact ⟨Space (Graded.forget grading), inferInstance, cdh, hs, fun _ ↦ hn inferInstance⟩

theorem op8530 : FrontierMined.Curated100Frontier8530 :=
  ⟨Space (Graded.forget grading), inferInstance, ascending onto⟩

theorem op8439 : FrontierMined.Curated100Frontier8439 := by
  obtain ⟨cdh, hs, hn⟩ := ascending onto
  refine ⟨Space (Graded.forget grading), inferInstance, cdh, hs, fun _ ↦ hn ?_⟩
  have := hs.out univ
  have h := Homeomorph.Set.univ (Space (Graded.forget grading))
  have := h.surjective.denseRange.separableSpace h.continuous
  exact lindelofSpace_of_separableSpace_of_metacompactSpace

end TopologyByExample.OpenProblems.Resolved.RankedTraces
