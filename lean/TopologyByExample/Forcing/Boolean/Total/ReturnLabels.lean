/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Total.Presentation
public import TopologyByExample.Forcing.Boolean.Label.Comparison

/-!
# Comparisons survive the passage from Boolean stages to names and back

Each original label has a canonical check label. A returned label may
vary over the prefix forcing, but is locally equal to a checked label.
Every generic gives a retraction onto the original labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanStage

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L : GroundLabels M.carrier}
  (F : BooleanStage P L) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
  {p x : ZFSet.{u}}

theorem check_mem_totalLabels (hx : x ∈ L.X) :
    check P.one x ∈ F.name.totalLabels.X :=
  F.name.mem_totalLabels.mpr (mem_twoStepP.mp (F.pair_check P.one_mem_P hx)).2

/-- Canonical inclusion of the original labels into the pool of total names. -/
def checkLabel : L.Label ↪ F.name.totalLabels.Label where
  toFun a := ⟨_, F.check_mem_totalLabels (L.val_mem a)⟩
  inj' := by
    intro a b h
    have he : check P.one (L.val a) = check P.one (L.val b) :=
      congrArg F.name.totalLabels.val h
    obtain ⟨G, hg, -⟩ := exists_generic M P P.one_mem_P
    have hv := congrArg (val G) he
    exact Subtype.ext ((val_check hg.one_mem _).symm.trans (hv.trans (val_check hg.one_mem _)))

theorem checkLabel_val (a : L.Label) :
    F.name.totalLabels.val (F.checkLabel a) = check P.one (L.val a) := rfl

theorem checkLabel_zero : F.checkLabel 0 = 0 := rfl

/-- Every first generic reads the enlarged label set back into the original. -/
def readLabel (a : F.name.totalLabels.Label) : L.Label :=
  ⟨F.name.evalLabel G a, by
    have h := F.name.evalLabel_mem hG a
    rw [F.name_eval] at h
    exact h⟩

theorem readLabel_checkLabel (a : L.Label) : F.readLabel hG (F.checkLabel a) = a :=
  Subtype.ext (val_check hG.one_mem _)

theorem readLabel_zero : F.readLabel hG 0 = 0 :=
  F.readLabel_checkLabel hG 0

theorem point_readLabel (a b : F.name.totalLabels.Label) :
    hG.point (F.name.booleanStage.rel a b) ↔
      hG.point (F.rel (F.readLabel hG a) (F.readLabel hG b)) := by
  rw [F.name.point_booleanStage hG, F.name_eval, ← F.eval_le hG]
  rfl

theorem rel_checkLabel (a b : L.Label) :
    F.name.booleanStage.rel (F.checkLabel a) (F.checkLabel b) = F.rel a b := by
  refine ForcingPoset.eq_of_point fun G hg ↦ ?_
  rw [F.point_readLabel hg, F.readLabel_checkLabel, F.readLabel_checkLabel]

theorem table_checkLabel (hp : p ∈ P.P) (a b : L.Label) :
    ZFSet.pair p (ZFSet.pair (check P.one (L.val a)) (check P.one (L.val b))) ∈
        F.name.booleanStage.table ↔
      ZFSet.pair p (ZFSet.pair (L.val a) (L.val b)) ∈ F.table := by
  rw [← F.checkLabel_val, ← F.checkLabel_val, F.name.booleanStage.entry hp,
    F.rel_checkLabel, F.entry hp]

theorem locally_checkLabel (hp : p ∈ P.P) (a : F.name.totalLabels.Label) :
    ∃ q ∈ P.P, P.Le q p ∧ ∃ x : L.Label,
      ForcesEq P q (F.name.totalLabels.val a) (check P.one (L.val x)) := by
  obtain ⟨G, hg, hpg⟩ := exists_generic M P hp
  let b := F.readLabel hg a
  have ha := (F.name.mem_totalLabels.mp (F.name.totalLabels.val_mem a)).1
  have hm := trans L.mem (L.val_mem b)
  have he : val G (F.name.totalLabels.val a) = val G (check P.one (L.val b)) :=
    (val_check hg.one_mem _).symm
  obtain ⟨r, hr, hf⟩ := (truth_eq hg (trans F.name.B_mem ha) (check_mem P.one_mem hm)
    (F.name.B_names _ ha) (isName_check P.one_mem_P _)).mp he
  obtain ⟨q, hq, hqp, hqr⟩ := hg.directed hpg hr
  exact ⟨q, hg.subset hq, hqp, b, hf.mono hqr⟩

end TopologyByExample.Forcing.BooleanStage
