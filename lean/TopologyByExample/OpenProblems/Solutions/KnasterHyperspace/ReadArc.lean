/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.AngularExtension
public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.ArcCoordinates

/-!
# Reading height and angle from the extended circle arc

The extended angular projection determines a radius on every subcontinuum and a continuous
starting angle wherever that radius is positive.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample Set Topology Filter Function
open scoped NNReal unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
open Winding (Phase S)
noncomputable section

/-- A continuous map to the hyperspace of the circle that agrees with angular projection on
spiral subcontinua and sends every subcontinuum containing the limit circle to the full circle.
-/
def P : Hyp X → Hyp UnitAddCircle := exists_angle_extension.choose

lemma P_cont : Continuous P := exists_angle_extension.choose_spec.1

lemma P_emb (K : Hyp S) : P (embedHyp K) = hypMap angle continuous_angle K :=
  exists_angle_extension.choose_spec.2.1 _

lemma P_full (K : Hyp X) (h : limitCircle ⊆ K.val.val) : P K = full :=
  exists_angle_extension.choose_spec.2.2 _ h

/-! ### The radius and initial phase of a projected arc -/

/-- The radial coordinate of the projected subcontinuum in the disk model of the circle
hyperspace. It equals one minus the arc length measured in turns. -/
def R (K : Hyp X) : unitInterval := arcRadius (P K)

lemma Rc : Continuous R := arcRadius_cont.comp P_cont

/-- The initial phase, in radians modulo a full turn, of the proper arc selected by `P`. At
radius zero the arc is the full circle and has no distinguished initial point. -/
def A (K : {K : Hyp X | R K ≠ 0}) : Phase := turns.symm (arcStart (P K.val) K.property)

lemma Ac : Continuous A := by
  let v (K : {K : Hyp X | R K ≠ 0}) : {d : Hyp UnitAddCircle // arcRadius d ≠ 0} :=
    ⟨P K.val, K.property⟩
  have hv : Continuous v := (P_cont.comp continuous_subtypeVal).subtype_mk _
  let g := fun d : {d : Hyp UnitAddCircle // arcRadius d ≠ 0} => arcStart d.val d.property
  have hg : Continuous g := arcStart_cont
  change Continuous (turns.symm ∘ (g ∘ v))
  exact turns.symm.continuous.comp (hg.comp hv)

lemma R_of_param {K : Hyp X} {u : Params} (he : P K = param u) : (R K : ℝ) = rad u := by
  simpa only [R, he, rad] using arcRadius_param u

lemma A_of_param {K : {K : Hyp X | R K ≠ 0}} {u : Params} (he : P K.val = param u) :
    A K = turns.symm u.1 := by
  have hgen (d : Hyp UnitAddCircle) (hd : arcRadius d ≠ 0) (e : d = param u) :
      arcStart d hd = u.1 := by subst d; exact arcStart_param u _
  exact congrArg turns.symm (hgen _ _ he)

lemma R_of_full {K : Hyp X} (h : P K = full) : R K = 0 :=
  Subtype.ext (by simpa [rad] using R_of_param h)

end
end TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
