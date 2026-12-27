/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.CompactChanges

/-!
# Elementary changes of frame in the maximum metric

Translations and reflections are isometries. Vertical shears and stretches are
order-preserving changes along fibres, with explicit inverses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPlane

/-- Translate the origin to a specified point. -/
def shift (c : P) : P ≃ₜ P where
  toFun x := (x.1 + c.1, x.2 + c.2)
  invFun x := (x.1 - c.1, x.2 - c.2)
  left_inv x := by simp
  right_inv x := by simp

theorem shift_isometry (c : P) : Isometry (shift c) := by
  apply Isometry.of_dist_eq
  intro x y
  rw [dist_eq_max, dist_eq_max]
  simp [shift]

/-- Reflect the vertical axis coordinate. -/
def flipY : P ≃ₜ P where
  toFun x := (x.1, -x.2)
  invFun x := (x.1, -x.2)
  left_inv x := by simp
  right_inv x := by simp

theorem flipY_isometry : Isometry flipY := by
  apply Isometry.of_dist_eq
  intro x y
  rw [dist_eq_max, dist_eq_max]
  change max _ |-x.2 - -y.2| = _
  rw [neg_sub_neg, abs_sub_comm y.2 x.2]
  rfl

variable {w : ℝ → ℝ}

/-- Translate each vertical line by a continuous function of its abscissa. -/
def shear (hw : Continuous w) : P ≃ₜ P where
  toFun z := (z.1, z.2 + w z.1)
  invFun z := (z.1, z.2 - w z.1)
  left_inv z := by simp
  right_inv z := by simp

theorem shear_vertical (hw : Continuous w) : Vertical (shear hw) :=
  ⟨fun _ ↦ rfl, fun _ _ _ h ↦ add_lt_add_left h _⟩

/-- Scale each vertical line by a continuous positive function of its abscissa. -/
def stretch (hw : Continuous w) (hp : ∀ a, 0 < w a) : P ≃ₜ P where
  toFun z := (z.1, z.2 * w z.1)
  invFun z := (z.1, z.2 / w z.1)
  left_inv z := by simp [(hp _).ne']
  right_inv z := by simp [(hp _).ne']
  continuous_invFun := continuous_fst.prodMk
    (continuous_snd.div (hw.comp continuous_fst) (fun z ↦ (hp z.1).ne'))

theorem stretch_vertical (hw : Continuous w) (hp : ∀ a, 0 < w a) :
    Vertical (stretch hw hp) :=
  ⟨fun _ ↦ rfl, fun _ _ _ h ↦ mul_lt_mul_of_pos_right h (hp _)⟩

/-- Apply a scalar homeomorphism to the first coordinate. -/
def axis (h : ℝ ≃ₜ ℝ) : P ≃ₜ P := h.prodCongr (Homeomorph.refl _)

theorem axis_generated {h : ℝ ≃ₜ ℝ} (hh : StrictMono h) : Generated (axis h) := by
  let k := (Homeomorph.refl ℝ).prodCongr h
  have hk : Vertical k := ⟨fun _ ↦ rfl, fun _ ↦ hh⟩
  exact (generated_exchange.trans (.vertical hk)).trans generated_exchange

end TopologyByExample.CarpetPlane
