/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Total.Evaluation
public import TopologyByExample.Forcing.Boolean.ChangeGround.Truth

/-!
# Boolean order on total names

The comparison of labels is a truth value in the internal completion.
Its code tests ordinary atomic forcing, and its generic evaluation tests
comparison in the actual second poset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open TransitiveModel ForcingPoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)

/-- The ordered pair name and the name of the order, as a membership test. -/
def comparisonEnv (x y : D.totalLabels.Label) : ℕ → ZFSet.{u} :=
  envCons (opairName P.one (D.totalLabels.val x) (D.totalLabels.val y)) (fun _ ↦ D.qLe)

theorem comparisonEnv_mem (x y : D.totalLabels.Label) (n : ℕ) :
    D.comparisonEnv x y n ∈ M.carrier := by
  cases n
  · exact opairName_mem P.one_mem (trans D.totalLabels.mem (D.totalLabels.val_mem x))
      (trans D.totalLabels.mem (D.totalLabels.val_mem y))
  · exact D.Q_le_mem

/-- Boolean truth value of `x ≤ y` in the named order. -/
def labelValue (x y : D.totalLabels.Label) : P.completion :=
  P.truthValue (.mem 0 1) (D.comparisonEnv_mem x y)

theorem mem_labelValue (x y : D.totalLabels.Label) {p : ZFSet.{u}} :
    p ∈ P.openCode (D.labelValue x y).val ↔
      ForcesMem P p (opairName P.one (D.totalLabels.val x) (D.totalLabels.val y)) D.qLe := by
  rw [labelValue, P.openCode_truthValue]
  exact P.mem_truthCode (.mem 0 1) (ρ := D.comparisonEnv x y)

theorem point_labelValue {G : Set ZFSet.{u}} (hG : IsGeneric P G) (x y : D.totalLabels.Label) :
    hG.point (D.labelValue x y) ↔ (D.eval hG).Le (D.evalLabel G x) (D.evalLabel G y) := by
  simp only [IsGeneric.point_apply, hits, D.mem_labelValue]
  exact (TwoStep.eval_le_iff hG (D.mem_totalLabels.mp (D.totalLabels.val_mem x)).1
    (D.mem_totalLabels.mp (D.totalLabels.val_mem y)).1).symm

/-- The Boolean order is determined by evaluation at all first-stage generic filters. -/
theorem labelValue_unique (x y : D.totalLabels.Label) {a : P.completion}
    (h : ∀ G (hG : IsGeneric P G),
      hG.point a ↔ (D.eval hG).Le (D.evalLabel G x) (D.evalLabel G y)) :
    a = D.labelValue x y :=
  eq_of_point fun G hG ↦ (h G hG).trans (D.point_labelValue hG x y).symm

/-- A step in the same sense as the Boolean iteration with memory. -/
def labelOrder : Preparation.Step D.totalLabels.Label P.completion where
  rel := D.labelValue
  refl := by
    intro x
    refine eq_of_point fun G hG ↦ ?_
    rw [D.point_labelValue, map_top]
    exact iff_true_intro (.refl (D.evalLabel_mem hG x))
  trans := by
    intro x y z
    refine le_iff_point.mpr fun G hG ↦ ?_
    rw [map_inf, D.point_labelValue, D.point_labelValue, D.point_labelValue]
    exact fun h ↦ h.1.trans h.2
  weakest := by
    intro x
    refine eq_of_point fun G hG ↦ ?_
    rw [D.point_labelValue, D.evalLabel_zero hG, map_top]
    exact iff_true_intro (le_one' (D.evalLabel_mem hG x))

end TopologyByExample.Forcing.ForcedPosetData
