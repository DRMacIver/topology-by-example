/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Round

/-!
# Successive roundings along an axis

When two roundings differ in only one coordinate they coincide
or are the two endpoints of a lattice edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Grid

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t h : ℝ} {S T : Set X} {i j k : Axis} {d e : Dir}
  {v w u : Vertices π T h} {s : Steps (Vertices π T h)}

theorem link_of (g : Grid π T h) (hd : dist v.val w.val < 4 * h)
    (hi : π w.val i = π v.val i + h) (he : ∀ j, j ≠ i → π v.val j = π w.val j) :
    g.mesh.link i v w := by
  have hd' : dist v.val w.val ≤ h := by
    rw [← (g.chart w.property.1).dist_eq (mem_ball.mpr hd), dist_pi_le_iff g.pos.le]
    intro j
    by_cases hj : j = i
    · subst j
      rw [hi, Real.dist_eq, abs_le]
      constructor <;> linarith [g.pos]
    rw [he _ hj, dist_self]
    exact g.pos.le
  refine ⟨hd', funext fun j ↦ ?_⟩
  by_cases hj : j = i
  · subst j
    rw [Pi.add_apply, basis_self]
    apply le_antisymm (g.mesh.close hd' i).2
    apply Int.add_one_le_of_lt
    apply Int.lt_of_not_ge
    intro hu
    have hf := mul_le_mul_of_nonneg_right (show (g.mesh.pos w i : ℝ) ≤ g.mesh.pos v i by
      exact_mod_cast hu) g.pos.le
    rw [← g.pos_coord, ← g.pos_coord] at hf
    linarith [g.pos]
  rw [Pi.add_apply, basis_other hj, add_zero]
  exact congrArg (index h) (he j hj).symm

theorem consecutive (g : Grid π T h) (hv : dist v.val x < h) (hw : dist w.val x < h)
    (hi : π v.val i < π w.val i) (he : ∀ j, j ≠ i → π v.val j = π w.val j) :
    g.mesh.link i v w := by
  have hd : dist v.val w.val < 4 * h := by
    linarith [dist_triangle_right v.val w.val x, g.pos]
  refine g.link_of hd ?_ he
  have ha := v.property.2 i
  have hb := w.property.2 i
  refine le_antisymm ?_ (ha.gap hb g.pos hi)
  by_contra! hn
  have h₁ := (dist_pi_lt_iff g.pos).mp (g.projected hv) i
  have h₂ := (dist_pi_lt_iff g.pos).mp (g.projected hw) i
  rw [Real.dist_eq, abs_lt] at h₁ h₂
  linarith [ha.add_step.gap hb g.pos hn]

theorem options (g : Grid π T h) (hv : dist v.val x < h) (hw : dist w.val x < h)
    (he : ∀ j, j ≠ i → π v.val j = π w.val j) :
    v = w ∨ g.mesh.link i v w ∨ g.mesh.link i w v := by
  rcases lt_trichotomy (π v.val i) (π w.val i) with hl | hl | hl
  · exact .inr (.inl (g.consecutive hv hw hl he))
  · have hd : dist v.val w.val < 4 * h := by
      linarith [dist_triangle_right v.val w.val x, g.pos]
    apply Or.inl
    apply Subtype.ext
    apply (g.chart w.property.1).inj (mem_ball.mpr hd) (mem_ball_self (by linarith [g.pos]))
    exact funext fun j ↦ (eq_or_ne j i).elim (fun e ↦ e.symm ▸ hl) (he j)
  exact .inr (.inr (g.consecutive hw hv hl (fun j hj ↦ (he j hj).symm)))

end TopologyByExample.FixedPointIndex.Cubical.Grid
