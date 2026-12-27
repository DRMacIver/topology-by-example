/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CliqueComplex.Subdivision
public import TopologyByExample.Theorems.CliqueComplex.Radial
import Mathlib.Tactic.Linarith

/-!
# Clique coordinates of the cross-polytope boundary

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CliqueComplex

variable {V : Type*}

/-- Signed axes are adjacent unless they are opposite. -/
@[expose] def cross (p q : V × Bool) : Prop := p.1 = q.1 → p.2 = q.2

instance [DecidableEq V] : DecidableRel (cross (V := V)) :=
  fun _ _ ↦ inferInstanceAs (Decidable (_ = _ → _ = _))

variable [Fintype V]

private def toAxes (w : Realization (cross (V := V))) : EuclideanSpace ℝ V :=
  WithLp.toLp 2 fun i ↦ w.val (i, true) - w.val (i, false)

private theorem size_toAxes (w : Realization (cross (V := V))) : size (toAxes w) = 1 := by
  have h := w.property.2.1
  rw [Fintype.sum_prod_type] at h
  refine Eq.trans (Finset.sum_congr rfl fun i _ ↦ ?_) h
  rw [Fintype.sum_bool]
  change |w.val (i, true) - w.val (i, false)| = _
  rcases (w.property.1 (i, true)).eq_or_lt with ha | ha
  · simp [← ha, abs_of_nonneg (w.property.1 (i, false))]
  have hb : w.val (i, false) = 0 := by
    by_contra! hb
    have he := w.property.2.2 ha ((w.property.1 (i, false)).lt_of_ne (Ne.symm hb))
    exact (by decide : true ≠ false) (he rfl)
  simp [hb, abs_of_pos ha]

private def part (z : EuclideanSpace ℝ V) (p : V × Bool) : ℝ :=
  if p.2 then max (z p.1) 0 else max (-z p.1) 0

private theorem part_sum (z : Boundary V) : (∑ p, part z.val p) = 1 := by
  rw [Fintype.sum_prod_type]
  refine Eq.trans (Finset.sum_congr rfl fun i _ ↦ ?_) z.property
  rw [Fintype.sum_bool]
  change max (z.val i) 0 + max (-z.val i) 0 = |z.val i|
  rcases le_total (z.val i) 0 with h | h
  · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), zero_add, abs_of_nonpos h]
  · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), add_zero, abs_of_nonneg h]

private def fromAxes (z : Boundary V) : Realization (cross (V := V)) := by
  refine ⟨part z.val, fun i ↦ ?_, part_sum z, ?_⟩
  · unfold part
    split <;> exact le_max_right _ _
  · rintro ⟨i, b⟩ ⟨j, c⟩ hi hj (he : i = j)
    subst j
    cases b <;> cases c <;> simp [part] at * <;> linarith

private theorem recover (w : Realization (cross (V := V))) :
    part (toAxes w) = w.val := by
  funext ⟨i, b⟩
  have ha := w.property.1 (i, true)
  have hb := w.property.1 (i, false)
  have hz : w.val (i, true) = 0 ∨ w.val (i, false) = 0 := by
    by_contra! h
    have he := w.property.2.2 (ha.lt_of_ne h.1.symm) (hb.lt_of_ne h.2.symm)
    exact (by decide : true ≠ false) (he rfl)
  rcases hz with h | h <;> cases b <;>
    simp [part, toAxes, h, max_eq_left ha, max_eq_left hb,
      max_eq_right (neg_nonpos.mpr ha), max_eq_right (neg_nonpos.mpr hb)]

private theorem project_part (z : Boundary V) : toAxes (fromAxes z) = z.val := by
  ext i
  change max (z.val i) 0 - max (-z.val i) 0 = z.val i
  rcases le_total (z.val i) 0 with h | h
  · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), zero_sub, neg_neg]
  · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), sub_zero]

/-- Signed differences give explicit coordinates on the cross-polytope boundary. -/
def crossBoundary (V : Type*) [Fintype V] :
    Realization (cross (V := V)) ≃ₜ Boundary V where
  toFun w := ⟨toAxes w, size_toAxes w⟩
  invFun := fromAxes
  left_inv w := Subtype.ext (recover w)
  right_inv z := Subtype.ext (project_part z)
  continuous_toFun :=
    Continuous.subtype_mk ((PiLp.continuous_toLp 2 _).comp (continuous_pi fun i ↦
      ((continuous_apply (i, true)).comp continuous_subtypeVal).sub
        ((continuous_apply (i, false)).comp continuous_subtypeVal))) _
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_pi fun p ↦ ?_) _
    have hc := (PiLp.continuous_apply 2 (fun _ : V ↦ ℝ) p.1).comp
      (continuous_subtypeVal (p := fun z : EuclideanSpace ℝ V ↦ size z = 1))
    change Continuous (fun z : Boundary V ↦ part z.val p)
    unfold part
    cases p with
    | mk i b =>
      cases b
      · exact hc.neg.max continuous_const
      · exact hc.max continuous_const

/-- The clique complex of the graph of a cross-polytope realizes a sphere. -/
def crossSphere (V : Type*) [Fintype V] :
    Realization (cross (V := V)) ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ V) 1 :=
  (crossBoundary V).trans (radial V)

end TopologyByExample.CliqueComplex
