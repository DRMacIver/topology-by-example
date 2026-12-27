/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.ThinBranchBounded

/-!
# Passing to a countable ground model

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.ThinBranch

open PureDelta0

private theorem closed_def (P L w : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Closed (ρ P) (ρ L) T (ρ w)) :=
  PureFormula.all ((isFunc (w + 1) (P + 1) 0).imp
    ((descends_def (P + 1) (L + 1) (w + 1) 0).imp
      (bound_def (P + 1) (L + 1) (w + 1) 0))).toPureFormula

private theorem commits_def (I D P L R w : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Commits (ρ I) (ρ D) (ρ P) (ρ L) (ρ R) T (ρ w)) :=
  PureFormula.all ((subset 0 (I + 1)).toPureFormula.imp
    ((PureFormula.hasInjectionIn 0 (w + 1)).imp
      (PureFormula.ex ((dense_def (P + 2) (L + 2) 0).toPureFormula.and
        (PureFormula.ball 0 (PureFormula.ex
          ((PureFormula.hasInjectionIn 0 (w + 4)).and
            (respects_def (D + 4) (P + 4) (L + 4) (R + 4) 3 0 1).toPureFormula)))))))

private theorem obstructs_def (I D P L R : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Obstructs (ρ I) (ρ D) (ρ P) (ρ L) (ρ R) T) :=
  PureFormula.all (PureFormula.ex ((dense_def (P + 2) (L + 2) 0).and
    (ball 0 ((missing_def (I + 3) (D + 3) (P + 3) (L + 3) (R + 3) 2 0).or
      (repeated_def (I + 3) (D + 3) (P + 3) (L + 3) 2 0)))).toPureFormula)

private theorem frame_def (w : ℕ) :
    PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦ Frame T (ρ w)) :=
  PureFormula.ex (PureFormula.ex (PureFormula.ex (PureFormula.ex (PureFormula.ex
    (PureFormula.ex ((candidates_def (w + 6) 5 4).and
      ((ordered_def 3 2 1).toPureFormula.and ((preserves_def 4 3 2 0).toPureFormula.and
        ((closed_def 3 2 (w + 6)).and ((commits_def 5 4 3 2 0 (w + 6)).and
          (obstructs_def 5 4 3 2 0)))))))))))

/-- A ground model with the required data, obtained by elementarity. -/
theorem ground_of_frame (h : Frame Set.univ ZFSet.omega) :
    ∃ M : CTM.{0}, Frame M.carrier ZFSet.omega := by
  obtain ⟨φ, hφ, hr⟩ := sentence_of (P := Frame) (frame_def 0)
  obtain ⟨S, hS⟩ := exists_countable_elementarySubstructure.{0}
  have hM : TransitiveModel (mostowskiCollapse (S : Set ZFSet.{0}) '' (S : Set ZFSet.{0})) :=
    transitiveModel_mostowskiCollapse_elementarySubstructure S
  exact ⟨⟨_, hS.image _⟩, (hr _).mp
    ((satisfies_mostowskiCollapse_image_iff S hφ).mpr ((hr _).mpr h))⟩

end TopologyByExample.Forcing.ThinBranch
