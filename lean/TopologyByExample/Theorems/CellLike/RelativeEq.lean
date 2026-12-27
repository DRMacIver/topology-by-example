/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.RelativeProduct

/-!
# Equality modulo relative coboundaries

Only elementary linear properties of the relative quotient are required
in computing the cohomology filtration. Record these without fixing any
representatives of relative classes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X Y : SSet.{0}} {A : X.Subcomplex} {u v w u' v' : Co X} {p : ℕ}

/-- The difference of two cochains is a relative coboundary. -/
def RelEq (A : X.Subcomplex) (u v : Co X) : Prop :=
  ∃ b, Rel A b ∧ u = v + d b

namespace RelEq

theorem refl (u : Co X) : RelEq A u u := ⟨0, Rel.zero _, by rw [map_zero, add_zero]⟩

theorem of_eq (h : u = v) : RelEq A u v := h ▸ refl _

theorem symm (h : RelEq A u v) : RelEq A v u := by
  obtain ⟨b, hb, rfl⟩ := h
  exact ⟨_, hb, (cancel_right _ _).symm⟩

theorem trans (h : RelEq A u v) (g : RelEq A v w) : RelEq A u w := by
  obtain ⟨b, hb, rfl⟩ := h
  obtain ⟨c, hc, rfl⟩ := g
  exact ⟨_, hc.add hb, by rw [map_add, add_assoc]⟩

theorem add (h : RelEq A u v) (g : RelEq A u' v') : RelEq A (u + u') (v + v') := by
  obtain ⟨b, hb, rfl⟩ := h
  obtain ⟨c, hc, rfl⟩ := g
  exact ⟨_, hb.add hc, by rw [map_add, add_add_add_comm]⟩

theorem smul (h : RelEq A u v) (r : F) : RelEq A (r • u) (r • v) := by
  obtain ⟨b, hb, rfl⟩ := h
  exact ⟨_, hb.smul r, by rw [map_smul, smul_add]⟩

theorem cancel (h : RelEq A u v) : RelEq A (u + v) 0 := by
  simpa only [twice_zero] using h.add (refl v)

theorem uncancel (h : RelEq A (u + v) 0) : RelEq A u v := by
  simpa only [cancel_right, zero_add] using h.add (refl v)

theorem differential (h : RelEq A u v) : d u = d v := by
  obtain ⟨b, _, rfl⟩ := h
  rw [map_add, d_d, add_zero]

theorem on_part (h : RelEq A u v) (p : ℕ) : RelEq A (part p u) (part p v) := by
  obtain ⟨b, hb, rfl⟩ := h
  cases p with
  | zero => rw [map_add, part_zero_d, add_zero]; exact refl _
  | succ p => exact ⟨_, hb.on_part p, by rw [map_add, part_d]⟩

theorem on_pull (h : RelEq A u v) (f : Y ⟶ X) :
    RelEq (A.preimage f) (pull f u) (pull f v) := by
  obtain ⟨b, hb, rfl⟩ := h
  exact ⟨_, hb.on_pull f, by rw [map_add, d_pull]⟩

theorem norm (h : RelEq A u v) : RelEq A (normCo u) (normCo v) := by
  obtain ⟨b, hb, rfl⟩ := h
  exact ⟨_, hb.on_normCo, by rw [map_add, d_normCo]⟩

theorem cup_right (h : RelEq A u v) (hw : d w = 0) : RelEq A (cup u w) (cup v w) := by
  obtain ⟨b, hb, rfl⟩ := h
  exact ⟨_, hb.cup_right w, by rw [map_add, LinearMap.add_apply, d_cup, hw, map_zero, add_zero]⟩

theorem cup_left (h : RelEq A u v) (hw : d w = 0) : RelEq A (cup w u) (cup w v) := by
  obtain ⟨b, hb, rfl⟩ := h
  exact ⟨_, hb.cup_left w, by
    rw [map_add, d_cup, hw, map_zero, LinearMap.zero_apply, zero_add]⟩

theorem fund_cross (p : ℕ) (hu : d u = 0) (hv : d v = 0) (he : cl u = cl v) :
    RelEq (Cell.wall p ⊥) (cross (Cell.fund p) u) (cross (Cell.fund p) v) := by
  obtain ⟨b, hb⟩ := (cl_eq_iff hu hv).mp he
  exact ⟨_, (Cell.rel_fund p).cross_pair (rel_bot b), by
    rw [hb, map_add, d_cross, Cell.d_fund, map_zero, LinearMap.zero_apply, zero_add]⟩

theorem fund_reflect (hu : d u = 0) (hv : d v = 0)
    (h : RelEq (Cell.wall p ⊥) (cross (Cell.fund p) u) (cross (Cell.fund p) v)) :
    cl u = cl v := by
  obtain ⟨b, hb, he⟩ := h
  obtain ⟨c, -, hc⟩ := Cell.unique (rel_bot _) hu (rel_bot _) hv hb he
  exact (cl_eq_iff hu hv).mpr ⟨c, hc⟩

end RelEq

end TopologyByExample.CellLike
