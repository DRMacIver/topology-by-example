/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanStandard
public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Strongly monotonically monolithic spaces with large covering order

The uncountably branching transversal fan with countable
intersections answers both of Tkachuk's existence questions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TransversalFanSolution

open Set QagtPartQ2 TransversalFans

private theorem meta_of_indexed {X : Type} [TopologicalSpace X]
    (h : IsMetaLindelof X) : MetaLindelofSpace X := by
  constructor
  intro U ho hc
  obtain ⟨ι, V, hp, hv, he⟩ := h U ho hc
  refine ⟨fun _ ↦ range V, fun _ ↦ ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (hv i).1
  · rwa [sUnion_range]
  · rintro _ ⟨i, rfl⟩
    exact (hv i).2
  refine ((hp x).image V).mono ?_
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact ⟨i, hi, rfl⟩

/-- TBE-OP-1720, the ZFC example without a point-countable basis. -/
theorem op1720 : TkachukZfcStronglyMonotonicallyMonolithicNoPcb := by
  obtain ⟨M, _, _, _, hs, hn, _⟩ := Data.zfc ℝ
  exact ⟨M.Space, inferInstance, M.tychonoff, hs, hn⟩

/-- TBE-OP-2987, the ZFC example without meta-Lindelöfness. -/
theorem op2987 : TkachukZfcStronglyMonotonicallyMonolithicNotMetaLindelof := by
  obtain ⟨M, _, _, _, hs, _, hn⟩ := Data.zfc ℝ
  exact ⟨M.Space, inferInstance, M.tychonoff, hs, fun h ↦ hn (meta_of_indexed h)⟩

end TopologyByExample.OpenProblems.Resolved.TransversalFanSolution
