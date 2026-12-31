/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRankCounter
public import TopologyByExample.OpenProblems.Resolved.FilteredBase.FourMaps
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Two open maps with compact Hausdorff fibres do not suffice

The rank refinement of the real line has a point-countable base.
Consequently it admits a four-step presentation with Hausdorff
intermediate spaces. The rank obstruction rules out a two-step
presentation even with T₁ intermediate spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MobiRanks

open Opit1MobiOrderedCpMauldin FilteredBase

/-- TBE-OP-1381. The second generation is proper for the T₁ class. -/
public theorem op1381 : ¬ Mobi1EqualsSecondGeneration := by
  intro h
  obtain ⟨X, t, hX, hb, hn⟩ := counterexample
  exact hn (h X ⟨3, four_t1 hb⟩)

/-- TBE-OP-1034. The same space gives a negative answer in the Hausdorff class. -/
public theorem op1034 : ¬ Mobi2EqualsSecondGeneration := by
  intro h
  obtain ⟨X, t, hX, hb, hn⟩ := counterexample
  obtain ⟨A, u, hm, hi, hs, hf, he⟩ := h X ⟨3, four_t2 hb⟩
  refine hn ⟨A, u, hm, hi, ?_, hf, he⟩
  intro j hj
  have : T2Space (A j) := hs j hj
  exact inferInstanceAs (T1Space (A j))

assert_standard_axioms op1381
assert_standard_axioms op1034

end TopologyByExample.OpenProblems.Resolved.MobiRanks
