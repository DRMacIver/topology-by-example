/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.TypeStar

/-!
# Height changes in uniform cones

Apply the same increasing change of height along every ray. The
piecewise linear examples below fix a prescribed final interval
pointwise and move every positive height below it towards the apex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

private def liftHeight (e : ConeHeight ≃o ConeHeight) : UniformCone X → UniformCone X
  | none => apex
  | some p => of (p.1, e p.2)

private theorem continuous_liftHeight (e : ConeHeight ≃o ConeHeight) :
    Continuous (liftHeight (X := X) e) := by
  apply continuous_def.mpr
  intro U hu
  obtain ⟨ho, hs⟩ := (isOpen_iff _).mp hu
  refine (isOpen_iff _).mpr ⟨ho.preimage (continuous_fst.prodMk
    (e.continuous.comp continuous_snd)), fun ha ↦ ?_⟩
  obtain ⟨ε, he, h⟩ := hs ha
  let r : ConeHeight := ⟨min ε 1, lt_min he zero_lt_one, min_le_right _ _⟩
  refine ⟨(e.symm r).val, (e.symm r).property.1, fun p hp ↦ h (p.1, e p.2) ?_⟩
  have ht : e p.2 < r := e.lt_symm_apply.mp hp
  exact lt_of_lt_of_le (show (e p.2).val < min ε 1 from ht) (min_le_left _ _)

/-- The same increasing change of height on every ray gives a homeomorphism. -/
def changeHeight (e : ConeHeight ≃o ConeHeight) : UniformCone X ≃ₜ UniformCone X where
  toFun := liftHeight e
  invFun := liftHeight e.symm
  left_inv := by
    rintro (_ | ⟨x, t⟩)
    · rfl
    change of (x, e.symm (e t)) = of (x, t)
    rw [e.symm_apply_apply]
  right_inv := by
    rintro (_ | ⟨x, t⟩)
    · rfl
    change of (x, e (e.symm t)) = of (x, t)
    rw [e.apply_symm_apply]
  continuous_toFun := continuous_liftHeight e
  continuous_invFun := continuous_liftHeight e.symm

/-- On the cylinder the base coordinate stays fixed. -/
theorem changeHeight_of (e : ConeHeight ≃o ConeHeight) (x : X) (t : ConeHeight) :
    changeHeight e (of (x, t)) = of (x, e t) := by rfl

/-- The apex is fixed by every height change. -/
theorem changeHeight_apex (e : ConeHeight ≃o ConeHeight) :
    changeHeight (X := X) e apex = apex := by rfl

private def f (r : ConeHeight) (t : ℝ) := min t (max (t / 2) (2 * t - r.val))

private theorem f_strict (r : ConeHeight) : StrictMono (f r) := by
  intro s t h
  refine lt_min ((min_le_left _ _).trans_lt h) ((min_le_right _ _).trans_lt ?_)
  exact max_lt ((show s / 2 < t / 2 by linarith).trans_le (le_max_left _ _))
    ((show 2 * s - r.val < 2 * t - r.val by linarith).trans_le (le_max_right _ _))

private theorem f_zero (r : ConeHeight) : f r 0 = 0 := by
  simp [f, r.property.1.le]

private theorem f_fix (r t : ConeHeight) (h : r ≤ t) : f r t.val = t.val :=
  min_eq_left ((show t.val ≤ 2 * t.val - r.val by linarith [show r.val ≤ t.val from h]).trans
    (le_max_right _ _))

private def lower (r t : ConeHeight) : ConeHeight :=
  ⟨f r t.val, (f_zero r).symm.trans_lt (f_strict r t.property.1),
    (min_le_left _ _).trans t.property.2⟩

private theorem lower_surj (r : ConeHeight) : Function.Surjective (lower r) := by
  have hc : Continuous (f r) := by unfold f; fun_prop
  have h1 : f r 1 = 1 := f_fix r ⟨1, zero_lt_one, le_rfl⟩ r.property.2
  intro t
  obtain ⟨s, hs, he⟩ := intermediate_value_Icc zero_le_one hc.continuousOn
    (show t.val ∈ Icc (f r 0) (f r 1) by rw [f_zero, h1]; exact ⟨t.property.1.le, t.property.2⟩)
  have hp : 0 < s := (f_strict r).lt_iff_lt.mp (by rw [f_zero, he]; exact t.property.1)
  exact ⟨⟨s, hp, hs.2⟩, Subtype.ext he⟩

/-- The height change with threshold `r`. -/
def lowering (r : ConeHeight) : ConeHeight ≃o ConeHeight :=
  StrictMono.orderIsoOfSurjective (lower r) (fun _ _ h ↦ f_strict r h) (lower_surj r)

/-- Heights at and above the threshold are fixed. -/
theorem lowering_eq {r t : ConeHeight} (h : r ≤ t) : lowering r t = t :=
  Subtype.ext (f_fix _ _ h)

/-- Positive heights below the threshold strictly decrease. -/
theorem lowering_lt {r t : ConeHeight} (h : t < r) : lowering r t < t := by
  change min t.val (max (t.val / 2) (2 * t.val - r.val)) < t.val
  exact (min_le_right _ _).trans_lt (max_lt (by linarith [t.property.1])
    (by linarith [show t.val < r.val from h]))

end TopologyByExample.UniformCone
