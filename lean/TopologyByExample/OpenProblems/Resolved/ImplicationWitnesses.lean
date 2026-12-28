/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.ForbiddenTriples.Separation
import TopologyByExample.ForbiddenTriples.TinyBundle001
import TopologyByExample.Spaces.FiniteTestNamed
import TopologyByExample.Spaces.FiniteTestTipBound
import TopologyByExample.Spaces.FiniteTestUncountable
import TopologyByExample.Spaces.IteratedBingValues
import TopologyByExample.Spaces.LeftDeletionStudy
import TopologyByExample.Spaces.RankedTraceStudy
import TopologyByExample.Spaces.SplitCompactum.Convergence
import TopologyByExample.Spaces.SplitCompactum.Traces
import TopologyByExample.Theorems.CountablyParacompactSubmetrizable
import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Five witnesses for signed triples

The line with countable left deletions, the iterated coordinate space, the splitting compactum,
an analytic trace and a binary test space answer these existence questions without additional
set-theoretic assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ImplicationWitnesses

open FrontierMined

open LeftDeletion in
/-- TBE-OP-8229. Countable paracompactness would force regularity of the deletion line. -/
theorem leftLine : Curated100Frontier8229 := by
  have : SubmetrizableSpace (Line countable) := Line.submetrizable countable
  exact ⟨Line countable, inferInstance, Line.cdh countable, Line.hereditary countable,
    fun _ ↦ Line.not_regular thin_countable
      regularSpace_of_countablyParacompactSpace_of_submetrizableSpace⟩

open IteratedBing in
/-- TBE-OP-8438. Countable tightness would make the iterated coordinate space discrete. -/
theorem iterated : Curated100Frontier8438 := by
  refine ⟨Space, inferInstance, ccc, inferInstance, fun ht ↦ ?_⟩
  apply ForbiddenTriples.f14_1 Space inferInstance countableSetsClosed ht
  intro hd
  exact not_extremallyDisconnected ⟨fun _ _ ↦ isOpen_discrete _⟩

open SplitCompactum in
/-- TBE-OP-8721. The splitting compactum contains no copy of βℕ. -/
theorem splitting : Curated100Frontier8721 :=
  ⟨Point, inferInstance, inferInstance, noBeta, not_seqCompactSpace⟩

open RankedTrace in
/-- TBE-OP-9561. The extension of the ascending grading admits point exchanges. -/
theorem ascending : Curated100Frontier9561 := by
  have : HereditarilySeparableSpace (Graded grading) := Graded.hs grading
  have : BihomogeneousSpace (Space (Graded.forget grading)) := bihomogeneous
  exact ⟨Space (Graded.forget grading), inferInstance, hs (Graded.continuous grading),
    PolishSpaces.bihomogeneous_homogeneous,
    no_lindelof (Graded.continuous grading) ascending_no_lindelof⟩

open FiniteTests in
/-- TBE-OP-11126. Binary tests separate all cuts, but there are too many tips for a submetric. -/
theorem tests : Curated100Frontier11126 := by
  let D := binary (Set ℝ)
  have hn := D.normal_of_universal (binary_universal (Set ℝ))
  refine ⟨D.Space, inferInstance, D.perfectlyNormal hn, ?_, fun h ↦ ?_⟩
  · exact Classical.byContradiction (ForbiddenTriples.r6_1 D.Space
      (D.countableClosed (binary_tests (Set ℝ))))
  · exact many_real_sets.not_ge (((binary_small (Set ℝ)).submetric_iff_size hn).mp h)

end TopologyByExample.OpenProblems.Resolved.ImplicationWitnesses
