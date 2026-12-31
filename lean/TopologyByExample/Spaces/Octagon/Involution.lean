/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Surface

/-!
# A free involution on the doubled pair of pants

Reflect the three edge labels, exchange the two graph vertices and
exchange the two ends of every annulus. In angular coordinates this is a
half-turn from each cuff to the cuff with reflected label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Surface

open Parallel Bridge

/-- Reverse an interior cylinder coordinate. -/
def oppositeTime (t : Ioo (0 : I) 1) : Ioo (0 : I) 1 :=
  ⟨σ (t : I), by
    exact ⟨by simpa using unitInterval.symm_lt_symm.mpr t.property.2,
      by simpa using unitInterval.symm_lt_symm.mpr t.property.1⟩⟩

theorem oppositeTime_oppositeTime (t : Ioo (0 : I) 1) :
    oppositeTime (oppositeTime t) = t := Subtype.ext (unitInterval.symm_symm _)

/-- Reflect the three edges, keeping edge zero. -/
def reflect (i : Fin 3) : Fin 3 := -i

theorem reflect_reflect (i : Fin 3) : reflect (reflect i) = i := neg_neg _

theorem reflect_next (i : Fin 3) (b : Bool) : reflect (next i b) = next (reflect i) (!b) := by
  revert i b
  decide

/-- Reverse each edge of the theta graph and reflect the labels. -/
def flip : C(Theta, Theta) := (relabel reflect).comp (reverse _ _)

@[simp] theorem flip_edge (i : Fin 3) (t : I) :
    flip (edge _ i t) = edge _ (reflect i) (σ t) := by
  rw [flip, ContinuousMap.comp_apply, edge_apply, reverse_line, ← edge_apply, relabel_edge]

theorem flip_flip (x : Theta) : flip (flip x) = x := by
  obtain ⟨i, t, rfl⟩ := cases_edge _ x
  rw [flip_edge, flip_edge, reflect_reflect, unitInterval.symm_symm]

theorem flip_dim (x : Theta) : dim _ (flip x) = dim _ x := by
  rw [flip, ContinuousMap.comp_apply, relabel_dim]
  rcases x with _ | _ | ⟨t, a⟩
  · rfl
  · rfl
  rw [← line_mid, reverse_line, show σ (t : I) = (oppositeTime t).val from rfl, line_mid, line_mid]
  rfl

theorem half_angle (b : Bool) (t : I) :
    angle (edge _ b t) + half = angle (edge _ (!b) (σ t)) := by
  cases b
  · rw [Bool.not_false, angle_edge_false, angle_edge_true, ← neg_half]
    rw [half, ← wrap_neg, ← wrap_add, ← wrap_neg]
    congr 1
    change _ = -((1 - t.val) / 2)
    ring
  rw [Bool.not_true, angle_edge_true, angle_edge_false, half, ← wrap_neg, ← wrap_add]
  congr 1
  change _ = (1 - t.val) / 2
  ring

theorem flip_gamma (i : Fin 3) (x : Turn) :
    flip (gamma i x) = gamma (reflect i) (x + half) := by
  obtain ⟨x, rfl⟩ := angle.surjective x
  obtain ⟨b, t, rfl⟩ := cases_edge _ x
  rw [gamma_angle, half_angle, gamma_angle, cuff, cuff, relabel_edge, flip_edge, relabel_edge,
    reflect_next]

/-- The annular action on the three circles. -/
def shift : C(Cuffs, Cuffs) :=
  collect fun i ↦ (summand (fun _ : Fin 3 ↦ Turn) (reflect i)).comp
    ⟨fun x ↦ x + half, by fun_prop⟩

theorem shift_shift (a : Cuffs) : shift (shift a) = a := by
  obtain ⟨i, x⟩ := a
  change (⟨reflect (reflect i), x + half + half⟩ : Cuffs) = ⟨i, x⟩
  rw [reflect_reflect, add_assoc, add_eq_zero_iff_eq_neg.mpr neg_half.symm, add_zero]

theorem shift_free (a : Cuffs) : shift a ≠ a := by
  obtain ⟨i, x⟩ := a
  intro h
  have h' : x + half = x := congrArg (fun p : Cuffs ↦ p.2) h
  exact half_ne_zero (add_left_cancel (h'.trans (add_zero x).symm))

theorem shift_attach (a : Cuffs) : flip (attach a) = attach (shift a) := flip_gamma _ _

theorem shift_level (a : Cuffs) : cuffLevel (shift a) = cuffLevel a := by
  rw [← attach_level, ← shift_attach, flip_dim, attach_level]

/-- The involution exchanges the two copies of the theta graph. -/
def tau : C(Surface, Surface) :=
  (Bridge.map flip flip shift shift_attach shift_attach).comp (reverse _ _)

@[simp] theorem tau_left (x : Theta) : tau (left x) = right (flip x) := rfl
@[simp] theorem tau_right (x : Theta) : tau (right x) = left (flip x) := rfl

@[simp] theorem tau_mid (t : Ioo (0 : I) 1) (a : Cuffs) :
    tau (mid t a) = mid (oppositeTime t) (shift a) := by
  rw [tau, ContinuousMap.comp_apply, ← line_mid, reverse_line, map_line,
    show σ (t : I) = (oppositeTime t).val from rfl, line_mid]

theorem tau_tau (x : Surface) : tau (tau x) = x := by
  cases x <;> simp only [tau_left, tau_right, tau_mid, flip_flip,
    oppositeTime_oppositeTime, shift_shift]

theorem tau_free (x : Surface) : tau x ≠ x := by
  cases x <;> simp [shift_free]

theorem tau_degree (x : Surface) : degree (tau x) = degree x := by
  cases x <;> simp [degree, level, flip_dim, shift_level]

/-- The free homeomorphism of the surface. -/
def swap : Surface ≃ₜ Surface where
  toFun := tau
  invFun := tau
  left_inv := tau_tau
  right_inv := tau_tau
  continuous_toFun := tau.continuous
  continuous_invFun := tau.continuous

end TopologyByExample.CWOctagon.Surface
