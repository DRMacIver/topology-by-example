/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Switch
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Continuity of the contraction within a common region

The dependence on the base vanishes at the trunk. Old labels only
contribute when the old height is intermediate, or with a coefficient
tending to zero. These bounds give joint continuity of the deformation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateSpace.Room

open Gate Motion UnstablePoint

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  {π : C(B, Parameters)} {k : ℕ}

/-- Compatibility with a common label is independent of the chosen
representative at positive radius. -/
theorem Fits.of_place {x : Raw π} (h : Fits k x) (hr : 0 < x.r) :
    Fits k (raw (place x)) := by
  constructor
  · intro hh
    change height (place x) < 1 at hh
    rw [height_place x hr] at hh
    change (π (base (place x)) 0 : ℝ) < k
    rw [base_place x hr hh]
    exact h.first hh
  intro h₀ h₁ i hi hn
  change 0 < height (place x) at h₀
  change height (place x) < 1 at h₁
  rw [height_place x hr] at h₀ h₁
  have he : (raw (place x)).w i = x.w i := by
    have hw := weight_place i x hr
    rw [weight, height_place x hr] at hw
    exact mul_left_cancel₀ (amp_pos.mpr ⟨h₀, h₁⟩).ne' hw
  rw [he] at hi
  change i < k ∧ (π (base (place x)) i : ℝ) < k
  rw [base_place x hr h₁]
  exact h.prior h₀ h₁ _ hi hn

variable [Nonempty B]

/-- The original point in the ambient space. -/
def original (z : I × region π k) : X π := z.2.val.val

theorem original_ne (z : I × region π k) : original z ≠ apex π := z.2.val.property

/-- The moving point in the ambient space. -/
def follow (z : I × region π k) : X π := place (z.2.property.route z.1)

theorem follow_pos (z : I × region π k) : 0 < radius (follow z) := by
  rw [follow, radius_place]
  exact advance_pos _ _ _ ((radius_pos_iff _).mpr (original_ne z))

/-- The same motion inside the region, which excludes the apex. -/
def deformation (z : I × region π k) : region π k :=
  ⟨⟨follow z, (radius_pos_iff _).mp (follow_pos z)⟩,
    (z.2.property.route_fits z.1).of_place (advance_pos _ _ _
      ((radius_pos_iff _).mpr (original_ne z)))⟩

variable {z : I × region π k}

private theorem original_cont : ContinuousAt original z :=
  (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)).continuousAt

private theorem height_cont : ContinuousAt (fun y ↦ height (original y)) z :=
  (continuousAt_height (original_ne z)).comp original_cont

private theorem radius_cont : ContinuousAt (fun y ↦ radius (original y)) z :=
  (continuous_radius π).continuousAt.comp original_cont

private theorem step_cont (n : ℕ) :
    ContinuousAt (fun y : I × region π k ↦ (step n y.1 : ℝ)) z :=
  (continuous_subtypeVal.comp ((continuous_step n).comp continuous_fst)).continuousAt

private theorem level_cont :
    ContinuousAt (fun y ↦ level (raw (original y)) y.1) z :=
  continuousAt_const.min (((continuousAt_const.add (step_cont 0)).mul height_cont).add
    (step_cont 3))

private theorem limit_cont (hh : height (original z) < 1) :
    ContinuousAt (fun y ↦ limit k (raw (original y))) z := by
  have hb := (continuousAt_base (original_ne z) hh).comp original_cont
  refine radius_cont.min (continuousAt_const.div (continuousAt_const.add
    (NNReal.continuous_coe.continuousAt.comp ((continuous_apply k).continuousAt.comp
      (π.continuous.continuousAt.comp hb)))) ?_)
  change 1 + (k : ℝ) + (π (base (original z)) k : ℝ) ≠ 0
  positivity

private theorem amount_cont :
    ContinuousAt (fun y ↦ (amount (raw (original y)) y.1 : ℝ)) z :=
  (step_cont 0).mul
    (continuousAt_const.min (continuousAt_const.sub (continuousAt_const.mul height_cont)))

private theorem reduced_cont :
    ContinuousAt (fun y ↦ reduced k (raw (original y)) y.1) z := by
  refine ((continuousAt_const.sub amount_cont).mul radius_cont).add
    (continuousAt_mul_unit amount_cont (fun y ↦ (amount _ _).property.1)
      (fun y ↦ ⟨(limit_mem _ _).1, (limit_mem _ _).2.trans (radius_mem (original y)).2⟩) ?_)
  intro h
  have h' := (lt_min_iff.mp (pos_of_mul_pos_right h (step 0 z.1).property.1)).2
  apply limit_cont
  change (raw (original z)).h < 1
  linarith

private theorem advance_cont :
    ContinuousAt (fun y ↦ advance k (raw (original y)) y.1) z :=
  ((continuousAt_const.sub (step_cont 4)).mul reduced_cont).add
    ((step_cont 4).mul continuousAt_const)

private theorem label_cont (hq : 0 < level (raw (original z)) z.1)
    (hq' : level (raw (original z)) z.1 < 1) (i : ℕ) :
    ContinuousAt (fun y ↦ label k (raw (original y)) y.1 i) z := by
  refine (continuousAt_mul_unit (continuousAt_const.sub (step_cont 2))
    (fun y ↦ sub_nonneg.mpr (step 2 y.1).property.2)
    (fun y ↦ (raw (original y)).wt i) ?_).max ?_
  · intro h
    exact (continuousAt_label i (original_ne z) (old_positive _ _ hq (sub_pos.mp h).ne)
      ((raised _ _).trans_lt hq')).comp original_cont
  · by_cases he : i = k
    · simp only [he, ite_eq_left]
      exact step_cont _
    simp only [ite_eq_right he]
    exact continuousAt_const

theorem continuous_follow (π : C(B, Parameters)) (k : ℕ) :
    Continuous (follow : I × region π k → X π) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ continuousAt_place
    (f := fun z : I × region π k ↦ z.2.property.route z.1)
    advance_cont (fun _ ↦ level_cont) (fun _ h ↦ ?_) (fun _ ↦ label_cont)
  exact (continuousAt_base (original_ne z) ((raised _ _).trans_lt h)).comp original_cont

theorem continuous_deformation (π : C(B, Parameters)) (k : ℕ) :
    Continuous (deformation : I × region π k → region π k) :=
  ((continuous_follow π k).subtype_mk _).subtype_mk _

end TopologyByExample.GateSpace.Room
