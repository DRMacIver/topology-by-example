/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Labels
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Continuity of the endpoint map

The new radius depends on the old parameter only through a term
vanishing at the trunk. The old label weights are used only at
intermediate heights or with zero coefficient. Near the apex the
whole formula is constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.GateSpace.Plan

open Gate

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  {π : C(B, Parameters)} (p : Plan)

/-- The map at the final time of the deformation. -/
def endpoint (x : X π) : X π := place (p.target (raw x))

theorem radius_endpoint (x : X π) : radius (p.endpoint x) = p.finalRadius (raw x) :=
  radius_place _

theorem endpoint_le {x : X π} {a : ℝ} (hx : radius x ≤ a) (hu : p.u ≤ a) :
    radius (p.endpoint x) ≤ a :=
  (p.radius_endpoint x).trans_le (p.radius_le (raw x) hx hu)

theorem endpoint_outer {x : X π} (hx : 6 * p.u ≤ radius x) : p.endpoint x = x := by
  let w := raw x
  have hz (n : ℕ) (hn : n ≤ 6) : p.stage n w.r = 0 := by
    have h : (n : ℝ) ≤ 6 := by exact_mod_cast hn
    exact p.stage_zero ((mul_le_mul_of_nonneg_right h p.pos.le).trans hx)
  have hr : p.finalRadius w = w.r := by
    simp [finalRadius, reduced, amount, hz 2 (by decide), hz 6 (by decide)]
  have hh : p.level w = w.h := by
    simp [level, hz 6 (by decide), hz 3 (by decide), min_eq_right w.ht.2]
  have hw : p.label w = w.w := by
    funext i
    simp [label, hz 4 (by decide), hz 5 (by decide), max_eq_left (w.wt i).1]
  refine Subtype.ext (Eq.trans ?_ (encode_raw x))
  change (p.target w).encode = w.encode
  simp only [Raw.encode, target, hr, hh, hw]

variable [Nonempty B]

theorem endpoint_inner {x : X π} (hx : radius x ≤ p.u) :
    p.endpoint x = trunk π p.u p.mem := by
  rw [endpoint, place_trunk _ (p.level_inner (raw x) hx)]
  exact congrArg (fun r : Set.Icc (0 : ℝ) 1 ↦ trunk π r.val r.property)
    (show (⟨(p.target (raw x)).r, (p.target (raw x)).rad⟩ : Icc (0 : ℝ) 1) = ⟨p.u, p.mem⟩
      from Subtype.ext (p.radius_inner (raw x) hx))

theorem endpoint_ne (x : X π) : p.endpoint x ≠ apex π := by
  rw [← radius_pos_iff, radius_endpoint]
  exact p.radius_positive _

variable {x : X π} (hx : x ≠ apex π)

include hx

private theorem continuousAt_level : ContinuousAt (fun y ↦ p.level (raw y)) x :=
  continuousAt_const.min (((continuousAt_const.add ((p.continuous_stage 6).continuousAt.comp
    (continuous_radius π).continuousAt)).mul (continuousAt_height hx)).add
      ((p.continuous_stage 3).continuousAt.comp (continuous_radius π).continuousAt))

private theorem continuousAt_limit (hh : height x < 1) :
    ContinuousAt (fun y ↦ p.limit (raw y)) x := by
  refine (continuous_radius π).continuousAt.min (continuousAt_const.div
    (continuousAt_const.add (NNReal.continuous_coe.continuousAt.comp
      ((continuous_apply p.k).continuousAt.comp (π.continuous.continuousAt.comp
        (continuousAt_base hx hh))))) ?_)
  change 1 + (p.k : ℝ) + (π (base x) p.k : ℝ) ≠ 0
  positivity

private theorem continuousAt_amount : ContinuousAt (fun y ↦ p.amount (raw y)) x :=
  ((p.continuous_stage 6).continuousAt.comp (continuous_radius π).continuousAt).mul
    (continuousAt_const.min (continuousAt_const.sub (continuousAt_const.mul
      (continuousAt_height hx))))

private theorem continuousAt_reduced : ContinuousAt (fun y ↦ p.reduced (raw y)) x := by
  have ha := p.continuousAt_amount hx
  refine ((continuousAt_const.sub ha).mul (continuous_radius π).continuousAt).add
    (continuousAt_mul_unit ha (fun y ↦ (p.amount_mem _).1)
      (fun y ↦ ⟨(p.limit_mem _).1, (p.limit_mem _).2.trans (GateSpace.radius_mem y).2⟩) ?_)
  intro h
  have ht := (lt_min_iff.mp (pos_of_mul_pos_right h (p.stage_mem 6 (raw x).r).1)).2
  apply p.continuousAt_limit hx
  change (raw x).h < 1
  linarith

private theorem continuousAt_finalRadius :
    ContinuousAt (fun y ↦ p.finalRadius (raw y)) x := by
  have hs := (p.continuous_stage 2).continuousAt.comp (continuous_radius π).continuousAt
    (x := x)
  exact ((continuousAt_const.sub hs).mul (p.continuousAt_reduced hx)).add
    (hs.mul continuousAt_const)

private theorem continuousAt_newLabel (hq : 0 < p.level (raw x)) (hq' : p.level (raw x) < 1)
    (i : ℕ) : ContinuousAt (fun y ↦ p.label (raw y) i) x := by
  refine (continuousAt_mul_unit
    (continuousAt_const.sub ((p.continuous_stage 4).continuousAt.comp
      (continuous_radius π).continuousAt)) (fun y ↦ sub_nonneg.mpr (p.stage_mem _ _).2)
      (fun y ↦ (raw y).wt i) (fun h ↦ ?_)).max ?_
  · exact continuousAt_label i hx (p.old_height _ hq (sub_pos.mp h).ne)
      ((p.raised _).trans_lt hq')
  · by_cases he : i = p.k
    · simp only [he, ite_eq_left]
      exact (p.continuous_stage 5).continuousAt.comp (continuous_radius π).continuousAt
    · simp only [ite_eq_right he]
      exact continuousAt_const

omit hx in
theorem continuous_endpoint : Continuous (p.endpoint (π := π)) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases hx : x = apex π
  · subst x
    apply (continuousAt_const (y := trunk π p.u p.mem)).congr
    have hu : radius (apex π) < p.u := by rw [radius_apex]; exact p.pos
    filter_upwards [(continuous_radius π).continuousAt.eventually (gt_mem_nhds hu)] with y hy
    exact (p.endpoint_inner (le_of_lt hy)).symm
  exact continuousAt_place (f := fun y ↦ p.target (raw y)) (p.continuousAt_finalRadius hx)
    (fun _ ↦ p.continuousAt_level hx)
    (fun _ h ↦ continuousAt_base hx ((p.raised _).trans_lt h))
    (fun _ ↦ p.continuousAt_newLabel hx)

end TopologyByExample.GateSpace.Plan
