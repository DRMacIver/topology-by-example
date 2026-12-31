/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Motion.Tails
public import TopologyByExample.Theorems.PL.Motion.TubeSlide
import Mathlib.Tactic.Linarith

/-!
# Removing the two endpoint fixed points of a cover

Compare the chain motion and the slide. Beyond an endpoint the chain
motion cannot advance along the interval while preserving the transverse
weights. Between the endpoints such preservation forces the point onto
the edge itself, where the slide is faster.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open TopologyByExample TopologyByExample.PL.Directions TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL.Edge.Chart

open scoped unitInterval

variable {P : Type*} [PartialOrder P] [Fintype P] {p q : P} (e : Chart p q)

local notation "R" => McCord.Realization P

theorem left_of_pos {x : R} (hp : 0 < x.weight p) : e.left x = x.weight p := by
  rw [← e.weight_left] at hp ⊢
  exact (max_eq_left ((lt_max_iff.mp hp).resolve_right (lt_irrefl _)).le).symm

theorem right_of_pos {x : R} (hq : 0 < x.weight q) : e.right x = x.weight q := by
  rw [← e.weight_right] at hq ⊢
  exact (max_eq_left ((lt_max_iff.mp hq).resolve_right (lt_irrefl _)).le).symm

theorem position_lower {x : R} (hx : x ∈ tube p q)
    (hp : 0 < x.weight p) (hq : ¬0 < x.weight q) :
    e.position x = x.weight p - length (e.transverse x) := by
  have hl := e.left_of_pos hp
  have hr : e.right x ≤ 0 :=
    (le_max_left _ _).trans ((e.weight_right x).trans_le (not_lt.mp hq))
  exact (travel_left (e.diamond hx) (hp.trans_eq hl.symm) hr).trans (congrArg (· - _) hl)

theorem position_upper {x : R} (hx : x ∈ tube p q)
    (hp : ¬0 < x.weight p) (hq : 0 < x.weight q) :
    e.position x = 2 * length (e.transverse x) - x.weight q := by
  have hr := e.right_of_pos hq
  have hl : e.left x ≤ 0 :=
    (le_max_left _ _).trans ((e.weight_left x).trans_le (not_lt.mp hp))
  exact (travel_right (e.diamond hx) hl (hq.trans_eq hr.symm)).trans (congrArg (_ - ·) hr)

theorem position_between {x : R} (hp : 0 < x.weight p) (hq : 0 < x.weight q) :
    e.position x = x.weight q :=
  (travel_middle (hp.trans_eq (e.left_of_pos hp).symm) _).trans (e.right_of_pos hq)

theorem position_lt {t : I} (ht : 0 < t) {x : R}
    (hx : threshold < x.weight p + x.weight q) (hy : (flow P).map t x ∈ tube p q)
    (h : e.transverse ((flow P).map t x) = e.transverse x) :
    e.position ((flow P).map t x) <
      e.position x + t.val / 2 * (x.weight p + x.weight q - threshold) := by
  have hx' : x ∈ tube p q := hx.le
  have ht' := unitInterval.coe_pos.mpr ht
  have hpos := mul_pos (half_pos ht') (sub_pos.mpr hx)
  by_cases hp : 0 < x.weight p
  · have hp' := (flow_pos t x p).mpr hp
    by_cases hq : 0 < x.weight q
    · rw [e.position_between hp' ((flow_pos t x q).mpr hq), e.position_between hp hq,
        e.total_on_edge ht hp hq h, threshold]
      linarith only [(e.weight_q_bounds ht hq h).2]
    · rw [e.position_lower hy hp' (mt (flow_pos t x q).mp hq), e.position_lower hx' hp hq, h]
      linarith only [hpos, e.weight_p_le ht hp h]
  · have hq : 0 < x.weight q := by linarith only [tube_pos hx', not_lt.mp hp]
    rw [e.position_upper hy (mt (flow_pos t x p).mp hp) ((flow_pos t x q).mpr hq),
      e.position_upper hx' hp hq, h]
    linarith only [hpos, (e.weight_q_bounds ht hq h).1]

include e in
/-- An ambient isotopy supported inside the edge tube avoids coincidence
with the chain motion there at every positive time. -/
theorem avoid :
    ∃ H : Isotopy R, (∀ t x, x.weight p + x.weight q ≤ threshold → H.map t x = x) ∧
      ∀ t, 0 < t → ∀ x, threshold < x.weight p + x.weight q → (flow P).map t x ≠ H.map t x := by
  obtain ⟨H, ho, hi⟩ := e.slide_exists
  refine ⟨H, ho, fun t ht x hx he ↦ ?_⟩
  obtain ⟨hv, hu⟩ := hi t x hx.le
  rw [← he] at hv hu
  refine (e.position_lt ht hx ?_ hv).ne hu
  rw [he]
  change threshold ≤ (H.map t x).weight p + (H.map t x).weight q
  by_contra! hn
  have hf := (H.map t).injective (ho t _ hn.le)
  rw [hf] at hn
  exact hx.asymm hn

end TopologyByExample.PL.Edge.Chart
