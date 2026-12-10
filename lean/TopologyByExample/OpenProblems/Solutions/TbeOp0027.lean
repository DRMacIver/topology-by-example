/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.CoordinateAlgebra
public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.StageDimension
public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.Tower
public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.OutputCover

/-!
# Covering dimension of t-equivalent compact Hausdorff spaces

This is the compact Hausdorff case of Arhangel'skii's Problem 20, Chapter 31 of
*Open Problems in Topology* (1990), p. 608. For each finite output coordinate family
we construct paired countable coordinate images. They remain t-equivalent, and the
input image inherits the original dimension bound. The compact metrizable theorem
then bounds the output image, which suffices to refine the given finite cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0027

open CpDimensionQuotients

/-- Descend the t-equivalence to a countable pair of evaluation images while
preserving the input dimension bound and any prescribed finite output coordinates. -/
theorem cofinal_compatible {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] {n : ℕ}
    (h : AreTEquivalent X Y) (hx : CoveringDimLe n X) (S : Set (CpSpace Y)) (hS : S.Finite) :
    ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y)), A.Countable ∧ B.Countable ∧
      S ⊆ B ∧ CoveringDimLe n (Image A) ∧ AreTEquivalent (Image A) (Image B) := by
  obtain ⟨e⟩ := h
  obtain ⟨A, B, hA, hB, upA, upB, incl, nextA, nextB, extraA, hmap⟩ :=
    paired_tower e.toEquiv S hS.countable
      (fun q : ℚ ↦ cpConst (q : ℝ)) cpAdd cpMul (fun q : ℚ ↦ cpConst (q : ℝ)) cpAdd cpMul
      (enlarge hx) (enlarge_countable hx)
  obtain ⟨ar, aa, am⟩ := union_algebra _ _ _ A upA nextA
  obtain ⟨br, ba, bm⟩ := union_algebra _ _ _ B upB nextB
  refine ⟨⋃ i, A i, ⋃ i, B i, countable_iUnion hA, countable_iUnion hB,
    incl.trans (subset_iUnion B 0), dim_limit hx A hA upA extraA, ?_⟩
  apply quotient_t_equivalent _ _ (quotient_project _) (quotient_project _) e
  rw [← closed_hull_eq _ ar aa am, ← closed_hull_eq _ br ba bm, e.image_closure]
  exact congrArg closure hmap

/-- Covering dimension is preserved by t-equivalence of compact Hausdorff spaces. -/
theorem proved : CpTheoryAndFunctionSpaces.TEquivPreservesCoveringDimCompact :=
  compact_of_paired_models fun e h S hS ↦ cofinal_compatible e h S hS
end TopologyByExample.OpenProblems.Solutions.TbeOp0027
