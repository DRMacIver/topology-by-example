/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsRequests
public import TopologyByExample.Forcing.Examples.TaggedRowsSentence
public import TopologyByExample.Forcing.Examples.ThinBranchSyntax

/-!
# Reflecting the frame into a countable transitive model

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

open PureDelta0

private theorem closed_def (P L w : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Closed (ρ P) (ρ L) T (ρ w)) :=
  PureFormula.all ((isFunc (w + 1) (P + 1) 0).imp
    ((descends_def (P + 1) (L + 1) (w + 1) 0).imp
      (bound_def (P + 1) (L + 1) (w + 1) 0))).toPureFormula

private theorem obstructs_def (I D P L R : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Obstructs (ρ I) (ρ D) (ρ P) (ρ L) (ρ R) T) :=
  PureFormula.all (PureFormula.ex ((dense_def (P + 2) (L + 2) 0).and
    (ball 0 ((missing_def (I + 3) (D + 3) (P + 3) (L + 3) (R + 3) 2 0).or
      (repeated_def (I + 3) (D + 3) (P + 3) (L + 3) 2 0)))).toPureFormula)

theorem blocks_def (I D P L : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Blocks T (ρ I) (ρ D) (ρ P) (ρ L)) :=
  PureFormula.ex ((ball (P + 1) (ball (D + 2) (pair_mem 1 0 2))).toPureFormula.and
    (obstructs_def (I + 1) (D + 1) (P + 1) (L + 1) 0))

theorem collapse_def (C U P L K : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Collapse T (ρ C) (ρ U) (ρ P) (ρ L) (ρ K)) :=
  (increasing_def U C P L K).toPureFormula.and ((unique_def C U P K).toPureFormula.and
    ((PureFormula.ball C (PureFormula.ex
      ((dense_def (P + 2) (L + 2) 0).and
        (ball 0 (bex (U + 3) (assignment_def (K + 4) 1 3 0)))).toPureFormula)).and
    (PureFormula.ball U (PureFormula.ex
      ((dense_def (P + 2) (L + 2) 0).and
        (ball 0 (bex (C + 3) (assignment_def (K + 4) 1 0 3)))).toPureFormula))))

theorem unbounded_def (I D P L B : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Unbounded T (ρ I) (ρ D) (ρ P) (ρ L) (ρ B)) :=
  (increasing_def I D P L B).toPureFormula.and
    ((PureFormula.ball D (PureFormula.ball (I + 1) (PureFormula.ex
      ((dense_def (P + 3) (L + 3) 0).and
        (ball 0 (bex (I + 4) ((mem 3 0).and (assignment_def (B + 5) 1 4 0))))).toPureFormula))).and
      (bound_inter_def I D P B).toPureFormula)

private theorem frame_def (w : ℕ) :
    PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦ Frame T (ρ w)) :=
  PureFormula.ex (PureFormula.ex (PureFormula.ex (PureFormula.ex (PureFormula.ex
    (PureFormula.ex (PureFormula.ex (PureFormula.ex (PureFormula.ex
      ((next_def (w + 9) 8).and ((below_def 7 6).and ((ordered_def 4 3 2).toPureFormula.and
      ((closed_def 4 3 (w + 9)).and ((blocks_def 8 6 4 3).and ((blocks_def 6 5 4 3).and
        ((collapse_def 8 7 4 3 0).and ((unbounded_def 6 5 4 3 1).and
          (capturing_def (w + 9) 6 5 4 3 1)))))))))))))))))

/-- A ground model with the matrix data, obtained by elementarity. -/
theorem ground_of_frame (h : Frame Set.univ ZFSet.omega) :
    ∃ M : CTM.{0}, Frame M.carrier ZFSet.omega := by
  obtain ⟨φ, hφ, hr⟩ := sentence_of (P := Frame) (frame_def 0)
  obtain ⟨S, hS⟩ := exists_countable_elementarySubstructure.{0}
  have hM : TransitiveModel (mostowskiCollapse (S : Set ZFSet.{0}) '' (S : Set ZFSet.{0})) :=
    transitiveModel_mostowskiCollapse_elementarySubstructure S
  exact ⟨⟨_, hS.image _⟩, (hr _).mp
    ((satisfies_mostowskiCollapse_image_iff S hφ).mpr ((hr _).mpr h))⟩

end TopologyByExample.Forcing.TaggedRows
