/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Order.Hom.Basic
public import Mathlib.Algebra.Order.GroupWithZero.OrderIso
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring
/-!
# Radial homeomorphisms

An increasing homeomorphism of the real line fixing zero acts on a real normed
space by changing the norm and retaining the radial direction. Specifying fixed
intervals for the radius gives exact support and fixed-core control.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.BrownMonotone

section Scalar

/-- Glue two real order isomorphisms that agree at the joining point. -/
def joinOrderIso (f g : ℝ ≃o ℝ) (a : ℝ) (h : f a = g a) : ℝ ≃o ℝ := by
  let F : ℝ → ℝ := fun x ↦ if x ≤ a then f x else g x
  have hF : StrictMono F := by
    intro x y hxy
    dsimp [F]
    split_ifs with hx hy hy
    · exact f.strictMono hxy
    · calc
        f x ≤ f a := f.monotone hx
        _ = g a := h
        _ < g y := g.strictMono (lt_of_not_ge hy)
    · exact False.elim (hx (hxy.le.trans hy))
    · exact g.strictMono hxy
  refine StrictMono.orderIsoOfRightInverse F hF
    (fun y ↦ if y ≤ f a then f.symm y else g.symm y) ?_
  intro y
  change F (if y ≤ f a then f.symm y else g.symm y) = y
  by_cases hy : y ≤ f a
  · rw [ite_eq_left hy]
    have hx : f.symm y ≤ a := by simpa using f.symm.monotone hy
    simp only [F, ite_eq_left hx, f.apply_symm_apply]
  · rw [ite_eq_right hy]
    have hx : ¬ g.symm y ≤ a := by
      intro hle
      apply hy
      simpa only [g.apply_symm_apply, ← h] using g.monotone hle
    simp only [F, ite_eq_right hx, g.apply_symm_apply]

/-- A joined order isomorphism agrees with its left component below the joining point. -/
theorem joinOrderIso_apply_le (f g : ℝ ≃o ℝ) (a : ℝ) (h : f a = g a)
    {x : ℝ} (hx : x ≤ a) : joinOrderIso f g a h x = f x := by
  change (if x ≤ a then f x else g x) = f x
  simp [hx]

/-- A joined order isomorphism agrees with its right component above the joining point. -/
theorem joinOrderIso_apply_ge (f g : ℝ ≃o ℝ) (a : ℝ) (h : f a = g a)
    {x : ℝ} (hx : a ≤ x) : joinOrderIso f g a h x = g x := by
  change (if x ≤ a then f x else g x) = g x
  rcases hx.eq_or_lt with rfl | hx
  · simp [h]
  · simp [hx.not_ge]

/-- An increasing affine real order isomorphism with prescribed center and slope. -/
def affineOrderIso (a b q : ℝ) (hq : 0 < q) : ℝ ≃o ℝ :=
  (OrderIso.addRight (-a)).trans
    ((OrderIso.mulLeft₀ q hq).trans (OrderIso.addLeft b))

/-- Formula for an increasing affine order isomorphism. -/
theorem affineOrderIso_apply (a b q : ℝ) (hq : 0 < q) (x : ℝ) :
    affineOrderIso a b q hq x = b + q * (x - a) := by
  rfl

/-- An increasing affine map sends its specified input center to its output center. -/
@[simp] theorem affineOrderIso_apply_center (a b q : ℝ) (hq : 0 < q) :
    affineOrderIso a b q hq a = b := by
  simp [affineOrderIso_apply]

/-- A piecewise affine order isomorphism moving `b` to `c` and fixing the exterior of `(a,d)`. -/
def bendOrderIso (a b c d : ℝ) (hab : a < b) (hbd : b < d)
    (hac : a < c) (hcd : c < d) : ℝ ≃o ℝ := by
  let f := affineOrderIso a a ((c - a) / (b - a)) (div_pos (sub_pos.2 hac) (sub_pos.2 hab))
  let g := affineOrderIso b c ((d - c) / (d - b)) (div_pos (sub_pos.2 hcd) (sub_pos.2 hbd))
  have hf : f b = c := by
    dsimp [f]
    rw [affineOrderIso_apply, div_mul_cancel₀ _ (sub_ne_zero.2 hab.ne')]
    ring
  have hg : g d = d := by
    dsimp [g]
    rw [affineOrderIso_apply, div_mul_cancel₀ _ (sub_ne_zero.2 hbd.ne')]
    ring
  let fg := joinOrderIso f g b (by simpa [g] using hf)
  let fgd := joinOrderIso fg (OrderIso.refl ℝ) d (by
    rw [joinOrderIso_apply_ge f g b _ hbd.le]
    exact hg)
  exact joinOrderIso (OrderIso.refl ℝ) fgd a (by
    rw [joinOrderIso_apply_le fg _ d _ (hab.trans hbd).le,
      joinOrderIso_apply_le f g b _ hab.le]
    simp [f])

/-- The compactly supported scalar bend fixes the lower ray. -/
theorem bendOrderIso_apply_le (a b c d : ℝ) (hab : a < b) (hbd : b < d)
    (hac : a < c) (hcd : c < d) {x : ℝ} (hx : x ≤ a) :
    bendOrderIso a b c d hab hbd hac hcd x = x := by
  unfold bendOrderIso
  rw [joinOrderIso_apply_le _ _ _ _ hx]
  rfl

/-- The compactly supported scalar bend fixes the upper ray. -/
theorem bendOrderIso_apply_ge (a b c d : ℝ) (hab : a < b) (hbd : b < d)
    (hac : a < c) (hcd : c < d) {x : ℝ} (hx : d ≤ x) :
    bendOrderIso a b c d hab hbd hac hcd x = x := by
  unfold bendOrderIso
  rw [joinOrderIso_apply_ge _ _ _ _ ((hab.trans hbd).le.trans hx),
    joinOrderIso_apply_ge _ _ _ _ hx]
  rfl

/-- The scalar bend moves the designated intermediate radius to its target. -/
theorem bendOrderIso_apply_middle (a b c d : ℝ) (hab : a < b) (hbd : b < d)
    (hac : a < c) (hcd : c < d) : bendOrderIso a b c d hab hbd hac hcd b = c := by
  unfold bendOrderIso
  rw [joinOrderIso_apply_ge _ _ _ _ hab.le,
    joinOrderIso_apply_le _ _ _ _ hbd.le, joinOrderIso_apply_ge _ _ _ _ le_rfl]
  exact affineOrderIso_apply_center _ _ _ _

end Scalar

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Changing the norm using a scalar order isomorphism, leaving every ray invariant. -/
def radialMap (e : ℝ ≃o ℝ) (x : E) : E := (e ‖x‖ / ‖x‖) • x

/-- Every radial map fixes the origin. -/
@[simp] theorem radialMap_zero (e : ℝ ≃o ℝ) : radialMap e (0 : E) = 0 := by
  simp [radialMap]

/-- A radial map transforms the norm by its defining order isomorphism. -/
theorem norm_radialMap (e : ℝ ≃o ℝ) (he : e 0 = 0) (x : E) :
    ‖radialMap e x‖ = e ‖x‖ := by
  by_cases hx : x = 0
  · simp [hx, he]
  · have hn : 0 < ‖x‖ := norm_pos_iff.2 hx
    have hen : 0 < e ‖x‖ := by simpa [he] using e.strictMono hn
    rw [radialMap, norm_smul, Real.norm_eq_abs, abs_of_pos (div_pos hen hn)]
    exact div_mul_cancel₀ _ hn.ne'

/-- Inverse radius changes undo a radial map. -/
theorem radialMap_symm_apply (e : ℝ ≃o ℝ) (he : e 0 = 0) (x : E) :
    radialMap e.symm (radialMap e x) = x := by
  by_cases hx : x = 0
  · simp [hx]
  · have hn : ‖x‖ ≠ 0 := norm_ne_zero_iff.2 hx
    have hen : e ‖x‖ ≠ 0 := by
      rw [← he, ne_eq, e.injective.eq_iff]
      exact hn
    rw [radialMap, norm_radialMap e he, e.symm_apply_apply, radialMap, smul_smul]
    have : ‖x‖ / e ‖x‖ * (e ‖x‖ / ‖x‖) = 1 := by field_simp
    rw [this, one_smul]

/-- A radial radius change is continuous, including at the origin. -/
theorem continuous_radialMap (e : ℝ ≃o ℝ) (he : e 0 = 0) :
    Continuous (radialMap e : E → E) := by
  apply continuous_iff_continuousAt.2
  intro x
  by_cases hx : x = 0
  · subst x
    rw [ContinuousAt, radialMap_zero, tendsto_zero_iff_norm_tendsto_zero]
    simp_rw [norm_radialMap e he]
    simpa only [ContinuousAt, Function.comp_def, norm_zero, he] using
      (e.continuous.comp (continuous_norm : Continuous (norm : E → ℝ))).continuousAt
        (x := (0 : E))
  · exact ((e.continuous.continuousAt.comp continuous_norm.continuousAt).div
      continuous_norm.continuousAt (norm_ne_zero_iff.2 hx)).smul continuousAt_id

/-- The homeomorphism obtained by changing radial distances. -/
def radialHomeomorph (e : ℝ ≃o ℝ) (he : e 0 = 0) : E ≃ₜ E where
  toFun := radialMap e
  invFun := radialMap e.symm
  left_inv := radialMap_symm_apply e he
  right_inv := radialMap_symm_apply e.symm (e.symm_apply_eq.mpr he.symm)
  continuous_toFun := continuous_radialMap e he
  continuous_invFun := continuous_radialMap e.symm (e.symm_apply_eq.mpr he.symm)

/-- A fixed radius gives a fixed point of the radial homeomorphism. -/
theorem radialHomeomorph_eq_self (e : ℝ ≃o ℝ) (he : e 0 = 0) {x : E}
    (hx : e ‖x‖ = ‖x‖) : radialHomeomorph e he x = x := by
  by_cases hzero : x = 0
  · subst x
    exact radialMap_zero e
  · change (e ‖x‖ / ‖x‖) • x = x
    rw [hx, div_self (norm_ne_zero_iff.2 hzero), one_smul]

/-- A radial bend fixes a central closed ball, moves one intermediate sphere, and fixes
everything outside a larger ball. -/
def radialBend (a b c d : ℝ) (ha : 0 ≤ a) (hab : a < b) (hbd : b < d)
    (hac : a < c) (hcd : c < d) : E ≃ₜ E :=
  radialHomeomorph (bendOrderIso a b c d hab hbd hac hcd)
    (bendOrderIso_apply_le a b c d hab hbd hac hcd ha)

/-- A radial bend fixes the inner closed ball pointwise. -/
theorem radialBend_eq_of_norm_le (a b c d : ℝ) (ha : 0 ≤ a) (hab : a < b)
    (hbd : b < d) (hac : a < c) (hcd : c < d) {x : E} (hx : ‖x‖ ≤ a) :
    radialBend a b c d ha hab hbd hac hcd x = x :=
  radialHomeomorph_eq_self _ _ (bendOrderIso_apply_le a b c d hab hbd hac hcd hx)

/-- A radial bend fixes the complement of the outer open ball pointwise. -/
theorem radialBend_eq_of_le_norm (a b c d : ℝ) (ha : 0 ≤ a) (hab : a < b)
    (hbd : b < d) (hac : a < c) (hcd : c < d) {x : E} (hx : d ≤ ‖x‖) :
    radialBend a b c d ha hab hbd hac hcd x = x :=
  radialHomeomorph_eq_self _ _ (bendOrderIso_apply_ge a b c d hab hbd hac hcd hx)

/-- The designated radius threshold is carried exactly to its target threshold. -/
theorem norm_radialBend_le_iff (a b c d : ℝ) (ha : 0 ≤ a) (hab : a < b)
    (hbd : b < d) (hac : a < c) (hcd : c < d) (x : E) :
    ‖radialBend a b c d ha hab hbd hac hcd x‖ ≤ c ↔ ‖x‖ ≤ b := by
  change ‖radialMap _ x‖ ≤ c ↔ _
  rw [norm_radialMap _ (bendOrderIso_apply_le a b c d hab hbd hac hcd ha)]
  calc
    (bendOrderIso a b c d hab hbd hac hcd) ‖x‖ ≤ c ↔
        (bendOrderIso a b c d hab hbd hac hcd) ‖x‖ ≤
          (bendOrderIso a b c d hab hbd hac hcd) b := by
      rw [bendOrderIso_apply_middle]
    _ ↔ ‖x‖ ≤ b := (bendOrderIso a b c d hab hbd hac hcd).le_iff_le

/-- A radial bend maps the designated closed ball onto the target closed ball. -/
theorem radialBend_image_closedBall (a b c d : ℝ) (ha : 0 ≤ a) (hab : a < b)
    (hbd : b < d) (hac : a < c) (hcd : c < d) :
    radialBend (E := E) a b c d ha hab hbd hac hcd '' closedBall 0 b = closedBall 0 c := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    rw [mem_closedBall_zero_iff] at hx ⊢
    exact (norm_radialBend_le_iff a b c d ha hab hbd hac hcd x).2 hx
  · intro hy
    let e := radialBend (E := E) a b c d ha hab hbd hac hcd
    refine ⟨e.symm y, ?_, e.apply_symm_apply y⟩
    rw [mem_closedBall_zero_iff]
    apply (norm_radialBend_le_iff a b c d ha hab hbd hac hcd (e.symm y)).1
    change ‖e (e.symm y)‖ ≤ c
    simpa only [e.apply_symm_apply, mem_closedBall_zero_iff] using hy

end TopologyByExample.BrownMonotone
