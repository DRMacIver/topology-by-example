/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLines
public import TopologyByExample.Theorems.FixedPointMixedRows
public import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Tactic.Linarith

/-!
# Changing coordinates on a graph over finitely many lines

A small linear change of the original coordinates allows us to add a
displacement one component at a time. At each step the unchanged
coordinates determine the original point. We use the fact that the
differences on a pair of affine lines span at most three dimensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "I" => Fin m
local notation "V" => (Fin m → ℝ)

/-- Add just the first k components of the second vector to the first. -/
@[expose] def addBefore (x y : V) (k : ℕ) : V :=
  fun j ↦ x j + if j.val < k then y j else 0

theorem addBefore_zero (x y : V) : addBefore x y 0 = x := by
  ext
  simp [addBefore]

theorem addBefore_all (x y : V) : addBefore x y m = x + y := by
  ext j
  simp [addBefore, j.isLt]

theorem continuous_addBefore {X : Type*} [TopologicalSpace X] {f g : X → V}
    (hf : Continuous f) (hg : Continuous g) (k : ℕ) :
    Continuous fun x ↦ addBefore (f x) (g x) k := by
  refine continuous_pi fun j ↦ ?_
  unfold addBefore
  split_ifs
  · exact (continuous_pi_iff.mp hf j).add (continuous_pi_iff.mp hg j)
  · exact (continuous_pi_iff.mp hf j).add continuous_const

private theorem small_linear_change (d : I → V →L[ℝ] ℝ)
    {η : ℝ} (hη : 0 < η) (hη' : η ≤ 1 / 2) (hd : ∀ i, ‖d i‖ < η) :
    ∃ e : V ≃L[ℝ] V, (∀ x j, e x j = x j + d j x) ∧
      (∀ x, ‖e x - x‖ ≤ η * ‖x‖) ∧ ∀ x, ‖x‖ ≤ 2 * ‖e x‖ := by
  let f : V →ₗ[ℝ] V := LinearMap.id + LinearMap.pi (fun j ↦ (d j).toLinearMap)
  have hn (x : V) : ‖f x - x‖ ≤ η * ‖x‖ := by
    rw [pi_norm_le_iff_of_nonneg (mul_nonneg hη.le (norm_nonneg _))]
    intro j
    change ‖x j + d j x - x j‖ ≤ _
    rw [add_sub_cancel_left]
    exact (d j).le_of_opNorm_le (hd j).le x
  have hb (x : V) : ‖x‖ ≤ 2 * ‖f x‖ := by
    have ht := norm_sub_le (f x) (f x - x)
    rw [sub_sub_cancel] at ht
    linarith [hn x, mul_le_mul_of_nonneg_right hη' (norm_nonneg x)]
  have hi : Function.Injective f := by
    intro x y he
    have h := hb (x - y)
    rw [map_sub, he, sub_self, norm_zero, mul_zero] at h
    exact sub_eq_zero.mp (norm_eq_zero.mp (le_antisymm h (norm_nonneg _)))
  exact ⟨(LinearEquiv.ofInjectiveEndo f hi).toContinuousLinearEquiv, fun _ _ ↦ rfl, hn, hb⟩

/-- For a displacement affine in pieces along lines, choose a linear
change as close as desired to the identity that makes the successive
projections injective on the original set. -/
theorem OnLines.choose_coordinates (hm : 4 ≤ m) {G : Set V} (hG : OnLines G)
    {b : V → V} (hb : AffineAlongLines b) {η : ℝ} (hη : 0 < η) (hη' : η ≤ 1 / 2) :
    ∃ e : V ≃L[ℝ] V, (∀ x, ‖e x - x‖ ≤ η * ‖x‖) ∧ (∀ x, ‖x‖ ≤ 2 * ‖e x‖) ∧
      ∀ i : I, ∀ x ∈ G, ∀ y ∈ G,
        (∀ j, j ≠ i → addBefore (e x) (b x) i j = addBefore (e y) (b y) i j) → x = y := by
  obtain ⟨T, ht, hdim, hT⟩ := (hG.graph hb).differences
  obtain ⟨d, hd, he⟩ := exists_mixed_rows ht.countable
    (fun M hM ↦ lt_of_le_of_lt (hdim M hM) (show 3 < m from hm)) hη
  obtain ⟨e, he', hn, hl⟩ := small_linear_change d hη hη' hd
  refine ⟨e, hn, hl, fun i x hx y hy hxy ↦ ?_⟩
  obtain ⟨M, hM, hv⟩ := hT _ (mem_image_of_mem _ hx) _ (mem_image_of_mem _ hy)
  apply sub_eq_zero.mp
  refine he M hM i _ hv fun j hj ↦ ?_
  have h := hxy j hj
  simp only [mixedRow, Prod.fst_sub, Prod.snd_sub, Pi.sub_apply, map_sub,
    addBefore, he'] at h ⊢
  change x j - y j + (d j x - d j y) + (if j < i then b x j - b y j else 0) = 0
  change x j + d j x + (if j < i then b x j else 0) =
    y j + d j y + (if j < i then b y j else 0) at h
  split_ifs at * <;> linarith

end TopologyByExample.FixedPointIndex
