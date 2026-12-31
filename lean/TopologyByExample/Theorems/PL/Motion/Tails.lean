/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Motion.Tube
public import TopologyByExample.Theorems.PL.Motion.Flow
import Mathlib.Tactic.Linarith

/-!
# Transverse weights and the two tails of a chain

While the lower endpoint has positive weight, its strict predecessors
are the first transverse coordinate. While the upper endpoint has positive
weight, its strict successors are the second. An advancing chain cannot
preserve such a transverse coordinate unless that tail has mass zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open TopologyByExample TopologyByExample.PL.Directions TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL.Edge.Chart

open scoped unitInterval

variable {P : Type*} [PartialOrder P] [Fintype P] {p q : P} (e : Chart p q)

local notation "R" => McCord.Realization P

theorem first_eq {x : R} (hx : 0 < x.weight p) :
    (e.transverse x).1 = below x p := by
  have hp : 0 < (below x q).wt p := (below_wt x e.cover.lt).symm ▸ hx
  ext i
  by_cases hi : i < p
  · change (e.lo.side (below x q)).wt i = _
    rw [e.lo.keep _ hp, erase_wt _ hi.ne, below_wt x (hi.trans e.cover.lt), below_wt x hi]
  rw [off _ hi, off _ hi]

theorem first_mass {x : R} (hx : 0 < x.weight p) :
    (e.transverse x).1.mass = prior x.weight p := by
  rw [e.first_eq hx, below_mass]

theorem second_mass {x : R} (hx : 0 < x.weight q) :
    prior x.weight q + x.weight q + (e.transverse x).2.mass = 1 := by
  have h := e.hi.mass_eq (above x p)
  have hq : 0 < (above x p).wt q := (above_wt x e.cover.lt).symm ▸ hx
  rw [e.hi.pos_of_weight hq, above_wt x e.cover.lt, abs_of_pos hx] at h
  rw [add_assoc, show x.weight q + (e.transverse x).2.mass = _ from h, ← below_mass]
  exact split_mass e.cover (add_pos_of_nonneg_of_pos (x.weight_nonneg _) hx)

theorem prior_zero {x : R} {t : I} (ht : 0 < t) (hp : 0 < x.weight p)
    (h : e.transverse ((flow P).map t x) = e.transverse x) : prior x.weight p = 0 := by
  have h' := e.first_mass ((flow_pos t x p).mpr hp)
  rw [h, e.first_mass hp, flow_prior] at h'
  exact le_antisymm (not_lt.mp fun hn ↦ (shift_lt ht hn
    (by linarith only [hp, prior_add_le x p])).ne h'.symm) (prior_nonneg x p)

theorem through_one {x : R} {t : I} (ht : 0 < t) (hq : 0 < x.weight q)
    (h : e.transverse ((flow P).map t x) = e.transverse x) :
    prior x.weight q + x.weight q = 1 := by
  have h' := e.second_mass ((flow_pos t x q).mpr hq)
  rw [h, flow_through] at h'
  refine (prior_add_le x q).eq_or_lt.resolve_right fun hn ↦ ?_
  have hl := shift_lt ht (add_pos_of_nonneg_of_pos (prior_nonneg x q) hq) hn
  linarith only [hl, h', e.second_mass hq]

theorem weight_p_le {x : R} {t : I} (ht : 0 < t) (hp : 0 < x.weight p)
    (h : e.transverse ((flow P).map t x) = e.transverse x) :
    ((flow P).map t x).weight p ≤ x.weight p := by
  have h' := flow_through t x p
  rw [flow_prior, e.prior_zero ht hp h, shift_zero, zero_add, zero_add] at h'
  exact h'.trans_le (shift_le _ _)

theorem weight_q_bounds {x : R} {t : I} (ht : 0 < t) (hq : 0 < x.weight q)
    (h : e.transverse ((flow P).map t x) = e.transverse x) :
    x.weight q ≤ ((flow P).map t x).weight q ∧
      ((flow P).map t x).weight q < x.weight q + t.val / 8 := by
  have he := e.through_one ht hq h
  have h' := flow_through t x q
  rw [flow_prior, he, shift_one] at h'
  constructor
  · linarith only [he, h', shift_le t (prior x.weight q)]
  · linarith only [he, h', sub_lt_shift ht (prior x.weight q)]

theorem total_on_edge {x : R} {t : I} (ht : 0 < t)
    (hp : 0 < x.weight p) (hq : 0 < x.weight q)
    (h : e.transverse ((flow P).map t x) = e.transverse x) :
    x.weight p + x.weight q = 1 := by
  have hz := e.first_mass hp
  rw [e.prior_zero ht hp h] at hz
  have hw : (below x q).mass = x.weight p := by
    have h₁ : 0 < (below x q).wt p := (below_wt x e.cover.lt).symm ▸ hp
    rw [← e.lo.mass_eq, e.lo.pos_of_weight h₁, below_wt x e.cover.lt, abs_of_pos hp]
    exact add_eq_left.mpr hz
  rw [below_mass] at hw
  exact hw ▸ e.through_one ht hq h

end TopologyByExample.PL.Edge.Chart
