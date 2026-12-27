/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Fractional
import Mathlib.Tactic.Linarith

/-!
# The completed midpoint estimate

Uniform extension follows from the estimates on finite cylinders, by passing
each closed inequality to the completion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

open UniformSpace Cylinder

/-- The completed squared loss. -/
def fractionalLoss (B : Base) : Loss (Fractional B) where
  eval := completed
  mid := midpoint
  self x := by
    refine Completion.induction_on x (isClosed_eq (cont_loss continuous_id continuous_id)
      continuous_const) ?_
    intro f
    exact (completed_coe f f).trans (loss_self f)
  lower x y := by
    refine Completion.induction_on₂ x y (isClosed_le (continuous_dist.pow 2)
      (cont_loss continuous_fst continuous_snd)) ?_
    intro f g
    rw [Completion.dist_eq, completed_coe]
    exact dist_sq_le_loss _ _
  upper x y := by
    refine Completion.induction_on₂ x y (isClosed_le
      (cont_loss continuous_fst continuous_snd) continuous_dist) ?_
    intro f g
    rw [Completion.dist_eq, completed_coe]
    exact loss_le_dist _ _
  lip x y z := by
    refine Completion.induction_on₃ x y z (isClosed_le
      (cont_loss continuous_fst continuous_snd.snd)
      ((cont_loss continuous_snd.fst continuous_snd.snd).add
        (continuous_const.mul (continuous_fst.dist continuous_snd.fst)))) ?_
    intro f g h
    rw [completed_coe, completed_coe, Completion.dist_eq]
    exact loss_change _ _ _
  deficit x y z := by
    refine Completion.induction_on₃ x y z (isClosed_le
      (cont_loss (cont_mid continuous_fst continuous_snd.fst) continuous_snd.snd)
      ((((cont_loss continuous_fst continuous_snd.snd).add
        (cont_loss continuous_snd.fst continuous_snd.snd)).div_const 2).sub
        (((continuous_fst.dist continuous_snd.fst).pow 2).div_const 4))) ?_
    intro f g h
    rw [midpoint_coe, completed_coe, completed_coe, completed_coe, Completion.dist_eq, mid_loss]
    exact sub_le_sub_left (div_le_div_of_nonneg_right (dist_sq_le_loss f g) (by norm_num)) _

theorem fractional_injective (B : Base) : UniformInjective (Fractional B) :=
  (fractionalLoss B).uniformInjective

end
end TopologyByExample.InjectiveGroup
