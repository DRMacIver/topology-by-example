/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Operators.CofinitePointTests
import TopologyByExample.Operators.CofinitePointDimension
import TopologyByExample.Theorems.OpenSphere

/-!
# A k₃-space of covering dimension at most one with nontrivial higher homotopy

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- Adjoining a cofinite point to the two-sphere answers TBE-OP-11433. -/
theorem op11433 : FrontierMined.RankedTriple0726 := by
  have : CompactTests.KOneHausdorff (EuclSphere 2) := CompactTests.t2_k1h
  have : CompactTests.KThree (EuclSphere 2) := CompactTests.one_three
  have : T1Space (CofinitePoint (EuclSphere 2)) := CofinitePoint.t1Space_iff.mpr inferInstance
  exact ⟨CofinitePoint (EuclSphere 2), inferInstance,
    not_aspherical_of_open_sphere le_rfl CofinitePoint.openEmbedding,
    CofinitePoint.dimAtMostOne, CofinitePoint.kThree⟩

end TopologyByExample.OpenProblems.Resolved
