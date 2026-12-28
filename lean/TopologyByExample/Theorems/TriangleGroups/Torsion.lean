/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Barycentre
public import TopologyByExample.Theorems.TriangleGroups.Displacement
public import TopologyByExample.Theorems.TriangleGroups.FixedLabels
import Mathlib.Tactic.Group

/-!
# Finite-order elements of the even triangle group

After moving a fixed point into the chamber, its stabilizer is contained
in a corner group. Its even elements are rotations about that vertex.
A nonidentity rotation has a unique fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

namespace Signature

variable {t : Signature}

/-- Every even word fixing a point belongs to a conjugate of a cyclic
vertex group. -/
theorem atVertex_of_fixed {x w} (hx : x ∈ t.sheet) (hf : t.act w x = x)
    (he : t.parity w = 1) : ∃ i, t.AtVertex w i := by
  obtain ⟨u, hu⟩ := covers hx
  obtain ⟨i, hi⟩ := t.has_positive hu.1
  have hm : u * w * u⁻¹ ∈ t.corner i := by
    apply t.walls_le hi.ne'
    rw [← t.stabilizer hu, act_mul, act_cancel', act_mul, hf]
  obtain ⟨k, hk⟩ := t.corner_even hm (by simp [he])
  exact ⟨i, k, isConj_iff.mpr ⟨u⁻¹, by rw [hk]; group⟩⟩

theorem atVertex_of_pow (w : t.D) {n : ℕ} (hn : 0 < n) (he : w ^ n = 1) :
    ∃ i, t.AtVertex w i := by
  have hf : IsOfFinOrder w.val := isOfFinOrder_iff_pow_eq_one.mpr
    ⟨n, hn, by rw [← Subgroup.coe_pow, he, Subgroup.coe_one]⟩
  obtain ⟨x, hx, h⟩ := fixed_of_torsion hf
  exact atVertex_of_fixed hx h (MonoidHom.mem_ker.mp w.property)

/-- A nontrivial vertex rotation has a positive representative exponent
strictly below its order bound. -/
theorem AtVertex.rotation {w : t.D} {i} (h : t.AtVertex w i) (hw : w ≠ 1) :
    ∃ (u : t.D) (k : ℕ), 0 < k ∧ k < t.n i ∧ u * t.rot i ^ k * u⁻¹ = w := by
  obtain ⟨n, hn⟩ := h.even
  obtain ⟨u, hu⟩ := isConj_iff.mp hn
  have hf : IsOfFinOrder (t.rot i) := isOfFinOrder_iff_pow_eq_one.mpr
    ⟨_, t.npos _, t.rot_pow _⟩
  obtain ⟨m, hm⟩ := hf.mem_powers_iff_mem_zpowers.mpr
    (show t.rot i ^ n ∈ Subgroup.zpowers (t.rot i) from ⟨n, rfl⟩)
  have hk : u * t.rot i ^ (m % orderOf (t.rot i)) * u⁻¹ = w := by
    change t.rot i ^ m = t.rot i ^ n at hm
    rw [pow_mod_orderOf, hm]; exact hu
  refine ⟨u, _, Nat.pos_of_ne_zero ?_, (Nat.mod_lt _ hf.orderOf_pos).trans_le
    (Nat.le_of_dvd (t.npos _) (orderOf_dvd_of_pow_eq_one (t.rot_pow _))), hk⟩
  intro he
  rw [he, pow_zero, mul_one, mul_inv_cancel] at hk
  exact hw hk.symm

theorem rot_centre {i k} {w : t.D} {u : t.D}
    (hk : 0 < k) (hn : k < t.n i) (hw : u * t.rot i ^ k * u⁻¹ = w)
    {x : Coord} (hx : x ∈ t.sheet) : t.act w.val x = x ↔ x = t.act u.val (t.vertex i) := by
  rw [← hw, Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_pow,
    act_mul, act_mul]
  constructor
  · intro he
    have hr := (t.act u.val).injective (he.trans (t.act_cancel _ _).symm)
    rw [t.rot_unique hk hn (t.act_mem _ hx) hr, act_cancel]
  · intro he
    rw [he, act_cancel', rot_fix]

theorem unique_fixed {w : t.D} (hw : w ≠ 1) {x y} (hx : x ∈ t.sheet) (hy : y ∈ t.sheet)
    (h : t.act w.val x = x) (k : t.act w.val y = y) : x = y := by
  obtain ⟨i, hi⟩ := atVertex_of_fixed hx h (MonoidHom.mem_ker.mp w.property)
  obtain ⟨_, _, ha, hb, hc⟩ := hi.rotation hw
  exact ((rot_centre ha hb hc hx).mp h).trans ((rot_centre ha hb hc hy).mp k).symm

end Signature

end TopologyByExample.TriangleGroups
