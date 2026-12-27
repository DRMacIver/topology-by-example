/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinTopology
public import TopologyByExample.Spaces.VerticalBernsteinUnique

/-!
# Elementary polynomial shears

A product of affine forms vanishes at prescribed points.
Translation parallel to their fibres preserves this product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

namespace Shear

noncomputable section

/-- Scalar projections distinguishing pairs for all but countably many parameters. -/
def form (t : ℂ) (v : V) : ℂ := t ^ 2 * v.1 + t * v.2.1 + v.2.2

/-- Product of differences of projections. -/
def weight (A : Finset V) (t : ℂ) (v : V) : ℂ :=
  ∏ a ∈ A, (form t v - form t a)

variable {A : Finset V} {t : ℂ} {d : V}

theorem stable (hd : form t d = 0) (c : ℂ) (v : V) :
    form t (v + c • d) = form t v := by
  have e : form t (v + c • d) = form t v + c * form t d := by
    simp only [form, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    ring
  rw [e, hd, mul_zero, add_zero]

theorem stable_weight (A : Finset V) (hd : form t d = 0) (c : ℂ) (v : V) :
    weight A t (v + c • d) = weight A t v := by
  simp [weight, stable hd]

theorem continuous_weight (A : Finset V) (t : ℂ) : Continuous (weight A t) := by
  unfold weight form
  fun_prop

/-- A translation in direction d by a multiple of the weight. -/
def move (A : Finset V) (t : ℂ) (d : V) (c : ℂ) (v : V) : V :=
  v + (c * weight A t v) • d

theorem undo (A : Finset V) (hd : form t d = 0) (c : ℂ) (v : V) :
    move A t d (-c) (move A t d c v) = v := by
  simp [move, stable_weight _ hd]

theorem continuous_move (A : Finset V) (t : ℂ) (d : V) :
    Continuous fun p : ℂ × V ↦ move A t d p.1 p.2 :=
  continuous_snd.add
    ((continuous_fst.mul ((continuous_weight A t).comp continuous_snd)).smul continuous_const)

theorem curve_move (A : Finset V) (t : ℂ) (d : V) (c : ℂ) :
    Curves (move A t d c) := by
  intro γ hγ
  unfold move weight form
  simp only [Function.comp_def]
  fun_prop

/-- A basic shear preserving the values on the finite table. -/
def shear (A : Finset V) (hd : form t d = 0) (c : ℂ) : Motion where
  homeo :=
    { toFun := move A t d c
      invFun := move A t d (-c)
      left_inv := undo A hd c
      right_inv := fun v ↦ by simpa only [neg_neg] using undo A hd (-c) v
      continuous_toFun := (continuous_move A t d).comp (continuous_const.prodMk continuous_id)
      continuous_invFun := (continuous_move A t d).comp (continuous_const.prodMk continuous_id) }
  direct := curve_move _ _ _ _
  backward := curve_move _ _ _ _

theorem continuous_shear (A : Finset V) (hd : form t d = 0) :
    Continuous (shear A hd) :=
  Motion.continuous_iff.mpr
    ⟨continuous_move _ _ _, (continuous_move _ _ _).comp
      (continuous_fst.neg.prodMk continuous_snd)⟩

theorem fixed (hd : form t d = 0) (c : ℂ) {v : V} (hv : v ∈ A) :
    shear A hd c v = v := by
  have h : weight A t v = 0 := Finset.prod_eq_zero hv (sub_self _)
  change move A t d c v = v
  simp [move, h]

theorem zero (A : Finset V) (hd : form t d = 0) : shear A hd 0 = 1 := by
  apply Motion.ext
  intro x
  change move A t d 0 x = x
  simp [move]

theorem place (hd : form t d = 0) {v : V} (hv : weight A t v ≠ 0) (c : ℂ) :
    shear A hd (c / weight A t v) v = v + c • d := by
  change move A t d _ v = _
  rw [move, div_mul_cancel₀ _ hv]

theorem vertical (A : Finset V) (hd : form t d = 0) (c : ℂ)
    (hz : d.1 = 0) (v : V) : (shear A hd c v).1 = v.1 := by
  change (move A t d c v).1 = _
  simp [move, hz]

end

end Shear

end TopologyByExample.VerticalBernstein
