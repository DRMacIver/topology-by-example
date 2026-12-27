/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctions
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# A fixed-point-free homeomorphism of the finite-range function space

Interchange two halves of the labels and translate all coordinates
together by an invariant amount. At a fixed point the translation would
have to be both zero and one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A : Type*}

private def shift (p : A → A) (w : Space A → ℝ) (x : Space A) : Space A :=
  ofFun (fun s ↦ coord x (p ⁻¹' s) + w x) (by
    apply ((finite_coord x).image (· + w x)).subset
    rintro _ ⟨s, rfl⟩
    exact ⟨_, mem_range_self (p ⁻¹' s), rfl⟩)

private theorem shifted (p : A → A) (w : Space A → ℝ) (x : Space A) (s : Set A) :
    coord (shift p w x) s = coord x (p ⁻¹' s) + w x := rfl

private theorem continuous_shift (p : A → A) {w : Space A → ℝ}
    (hw : Continuous w) (hz : ∀ a, w (point a) = 0) : Continuous (shift p w) := by
  classical
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases ha : x ∈ range point
  · obtain ⟨a, rfl⟩ := ha
    apply continuousAt_of_coord
    · refine ⟨p a, coord_ext fun s ↦ ?_⟩
      simp [shifted, hz]
    · exact fun s ↦ ((continuous_coord (p ⁻¹' s)).add hw).continuousAt
  apply continuousAt_of_val
  apply tendsto_iff_dist_tendsto_zero.mpr
  have ht := (tendsto_iff_dist_tendsto_zero.mp (continuousAt_val ha)).add
    (tendsto_iff_dist_tendsto_zero.mp (hw.continuousAt (x := x)))
  rw [add_zero] at ht
  refine squeeze_zero (fun _ ↦ dist_nonneg) (fun y ↦ ?_) ht
  apply (BoundedContinuousFunction.dist_le (add_nonneg dist_nonneg dist_nonneg)).mpr
  intro i
  exact (dist_add_add_le _ _ _ _).trans (add_le_add_left
    (BoundedContinuousFunction.dist_coe_le_dist (f := y.val) (g := x.val)
      ⟨p ⁻¹' i.subset⟩) _)

/-- A splitting of the label set into two halves interchanged by an involution
yields a fixed-point-free homeomorphism. -/
theorem not_homeomorphismFixedPoint_of_swap (p : A → A) (hp : Function.Involutive p)
    (B : Set A) (hB : p ⁻¹' B = Bᶜ) : ¬ HomeomorphismFixedPointProperty (Space A) := by
  classical
  let w (x : Space A) := 1 - |coord x B - coord x Bᶜ|
  have hc : Continuous w :=
    continuous_const.sub ((continuous_coord B).sub (continuous_coord Bᶜ)).abs
  have hz (a : A) : w (point a) = 0 := by
    by_cases h : a ∈ B <;> simp [w, h]
  have hi (g : Space A → ℝ) (x) : w (shift p g x) = w x := by
    simp only [w, shifted, preimage_compl, hB, compl_compl, add_sub_add_right_eq_sub, abs_sub_comm]
  have ht (s : Set A) : p ⁻¹' (p ⁻¹' s) = s := by
    ext a
    simp [hp a]
  let e : Space A ≃ₜ Space A :=
    { toFun := shift p w
      invFun := shift p (-w)
      left_inv := fun x ↦ coord_ext fun s ↦ by simp [shifted, ht, hi]
      right_inv := fun x ↦ coord_ext fun s ↦ by simp [shifted, ht, hi]
      continuous_toFun := continuous_shift p hc hz
      continuous_invFun := continuous_shift p hc.neg fun a ↦ by simp [hz] }
  intro h
  obtain ⟨x, hx⟩ := h.out e
  change shift p w x = x at hx
  have he (s : Set A) : coord x (p ⁻¹' s) + w x = coord x s :=
    congrArg (fun y ↦ coord y s) hx
  have h₀ : w x = 0 := by simpa using he ∅
  have h₁ := he B
  rw [hB, h₀, add_zero] at h₁
  simp [w, h₁] at h₀

/-- Use two copies of any set of labels. -/
theorem not_homeomorphismFixedPoint :
    ¬ HomeomorphismFixedPointProperty (Space (A × Bool)) := by
  apply not_homeomorphismFixedPoint_of_swap (fun z ↦ (z.1, !z.2)) _ {z | z.2 = true}
  · ext x
    simp
  · intro x
    simp

end TopologyByExample.BingFunctions
