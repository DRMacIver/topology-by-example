/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointMixedKernel
public import TopologyByExample.Theorems.FixedPointFlatCollisions
public import TopologyByExample.Theorems.FixedPointMixedProjection
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Mixed projections of a graph on finitely many affine flats

One small linear change of the original coordinates suffices for
all successive replacements. Each projection omitting the changing
coordinate separates original points outside a finite exceptional
set. That set is empty in the strict dimension range.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Module

namespace TopologyByExample.FixedPointIndex

variable {m k : ℕ}
local notation "I" => Fin m
local notation "V" => (Fin m → ℝ)
local notation "Row" => (V →L[ℝ] ℝ)
local notation "SM" => Submodule ℝ (V × V)

private def mixedKernel (i : I) (d : I → Row) : SM :=
  ⨅ j, ⨅ _ : j ≠ i, LinearMap.ker (mixedForm i j (d j))

private theorem mem_mixedKernel {i : I} {d : I → Row} {v : V × V} :
    v ∈ mixedKernel i d ↔ ∀ j, j ≠ i → mixedForm i j (d j) v = 0 := by
  simp [mixedKernel]

/-- Small row perturbations of the identity give a linear change
whose inverse increases distances by at most a factor two. -/
theorem linear_equiv_of_rows (d : I → Row)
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

/-- A small linear change makes the successive mixed projections
injective outside finite sets. When the two flat dimensions sum to
strictly less than m−1 the projections are injective everywhere. -/
theorem OnFlats.choose_coordinates {K : Set V} {b : V → V}
    (hg : OnFlats k ((fun x ↦ (x, b x)) '' K)) (hk : 2 * k < m)
    {η : ℝ} (hη : 0 < η) (hη' : η ≤ 1 / 2) :
    ∃ e : V ≃L[ℝ] V, (∀ x, ‖e x - x‖ ≤ η * ‖x‖) ∧ (∀ x, ‖x‖ ≤ 2 * ‖e x‖) ∧
      ∀ i : I, ∃ B : Set V, B.Finite ∧ (2 * k + 1 < m → B = ∅) ∧
        ∀ x ∈ K, ∀ y ∈ K, (∀ j, j ≠ i →
          addBefore (e x) (b x) i j = addBefore (e y) (b y) i j) → x ≠ y → x ∈ B := by
  obtain ⟨T, ht, hdim, hT⟩ := hg.collision_test hk
  obtain ⟨d, hd, hd'⟩ := exists_critical_mixed_rows ht.countable hdim hη
  obtain ⟨e, he, hn, hb⟩ := linear_equiv_of_rows d hη hη' hd
  refine ⟨e, hn, hb, fun i ↦ ?_⟩
  have hcrit (M) (hm : M ∈ T) : CriticalProjection m (mixedKernel i d) M := by
    intro z hz hker hne
    obtain ⟨hr, h⟩ := hd' M hm i z hz (mem_mixedKernel.mp hker) hne
    exact ⟨hr, fun v hv hv' ↦ h v hv (mem_mixedKernel.mp hv')⟩
  obtain ⟨B, hf, hstrict, hB⟩ := hT _ hcrit
  refine ⟨B, hf, hstrict, fun x hx y hy hxy hne ↦
    hB _ (mem_image_of_mem _ hx) _ (mem_image_of_mem _ hy) (mem_mixedKernel.mpr ?_) hne⟩
  intro j hj
  have h := hxy j hj
  change mixedRow i j (d j) ((x, b x) - (y, b y)) = 0
  simp only [mixedRow, Prod.fst_sub, Prod.snd_sub, Pi.sub_apply, map_sub,
    addBefore, he] at h ⊢
  change x j - y j + (d j x - d j y) + (if j < i then b x j - b y j else 0) = 0
  change x j + d j x + (if j < i then b x j else 0) =
    y j + d j y + (if j < i then b y j else 0) at h
  split_ifs at * <;> linarith

assert_standard_axioms OnFlats.choose_coordinates

end TopologyByExample.FixedPointIndex
