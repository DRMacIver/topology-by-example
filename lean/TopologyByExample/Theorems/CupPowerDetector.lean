/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CupPowerConvolution

/-!
# Detecting powers of a degree-two class by homogeneous cycles

A detecting cycle has degree twice its index. The corresponding power
pairs nontrivially and all lower powers pair to zero. Cross products
add the indices, since only one term survives in the binomial formula.
Surjections on homology allow detecting cycles to be lifted.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CupPower

open OpenProblems.Solutions.HSpaceObstruction

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {a : Total ℚ Y →ₗ[ℚ] ℚ} (D : Cap a 1)

/-- A homogeneous cycle detecting the k-th power of a class pulled back along f. -/
structure Detector (f : C(X, Y)) (k : ℕ) where
  /-- The chain. -/
  chain : Total ℚ X
  /-- It is closed. -/
  cycle : bd chain = 0
  /-- Its only component is in degree 2k. -/
  degree : part (2 * k) chain = chain
  /-- All lower powers pair to zero. -/
  lower : ∀ j < k, pair D f j chain = 0
  /-- The k-th power pairs nontrivially. -/
  leading : pair D f k chain ≠ 0

namespace Detector

/-- A point detects the zeroth power. -/
def point (f : C(X, Y)) (x : X) : Detector D f 0 where
  chain := pt x
  cycle := bd_pt x
  degree := part_gen 0 _
  lower _ h := (Nat.not_lt_zero _ h).elim
  leading := by rw [pair_zero, aug_pt]; exact one_ne_zero

/-- A degree-two class pairing nontrivially provides the first detector. -/
def first {e : SingularHomology ℚ Y 2 →ₗ[ℚ] ℚ} (D : Cap (e.comp (hc 2)) 1)
    (f : C(X, Y)) (v : SingularHomology ℚ X 2) (hv : e (singularHomologyMap ℚ f 2 v) ≠ 0) :
    Detector D f 1 where
  chain := rep 2 v
  cycle := bd_rep _ _
  degree := inc_proj_rep _ _
  lower j hj := by
    obtain rfl : j = 0 := by omega
    have hz : part 2 (rep 2 v) = rep 2 v := inc_proj_rep _ _
    rw [pair_zero, ← hz, aug_part_succ]
  leading := by
    rw [pair_one, LinearMap.comp_apply, hc_push _ _ _ (bd_rep _ _), hc_rep]
    exact hv

variable {D} {f : C(X, Y)} {k r s : ℕ}

/-- Push a detector through a factorization of its structure map. -/
def map (f : C(X, Y)) (p : C(Z, X)) (d : Detector D (f.comp p) k) : Detector D f k where
  chain := push p d.chain
  cycle := by rw [bd_push, d.cycle, map_zero]
  degree := by rw [part_push, d.degree]
  lower j hj := by rw [pair_push, d.lower j hj]
  leading := by rw [pair_push]; exact d.leading

/-- A detecting cycle can be lifted through a map surjective on homology
in its degree. -/
theorem lift (d : Detector D f k) (p : C(Z, X))
    (hp : Function.Surjective (singularHomologyMap ℚ p (2 * k))) :
    Nonempty (Detector D (f.comp p) k) := by
  obtain ⟨v, hv⟩ := hp (hc (2 * k) d.chain)
  let z := rep (2 * k) v
  have hz : bd z = 0 := bd_rep _ _
  have hd : part (2 * k) z = z := inc_proj_rep _ _
  have he (j : ℕ) : pair D (f.comp p) j z = pair D f j d.chain := by
    obtain ⟨w, hw⟩ := rep_hc (2 * k) d.chain d.cycle d.degree
    obtain ⟨u, hu⟩ := rep_hc (2 * k) (push p z) (by rw [bd_push, hz, map_zero])
      (show part (2 * k) (push p z) = push p z by rw [part_push, hd])
    rw [hc_push _ _ _ hz, show hc (2 * k) z = v from hc_rep _ _, hv] at hu
    have h₁ := congrArg (pair D f j) hw
    have h₂ := congrArg (pair D f j) hu
    rw [map_sub, pair_boundary, sub_eq_zero] at h₁ h₂
    rw [← pair_push, h₂, h₁]
  exact ⟨⟨z, hz, hd, fun j hj ↦ (he j).trans (d.lower j hj),
    (he k).trans_ne d.leading⟩⟩

/-- Cross products add indices in the presence of an extension over the axes. -/
def cross (x : Detector D f r) (y : Detector D f s)
    (F : Cross ℚ X) (μ : C(X × X, Y)) (h : AdditiveOnAxes (a := a) F μ f) :
    Detector D μ (r + s) where
  chain := F.app (ContinuousMap.id X) (ContinuousMap.id X) x.chain y.chain
  cycle := by simp [F.boundary, diff_apply, x.cycle, y.cycle]
  degree := by
    rw [mul_add]
    exact F.degree _ _ _ _ _ _ x.degree y.degree
  lower k hk := by
    rw [pair_cross D F μ f h k _ _ x.cycle y.cycle]
    refine Finset.sum_eq_zero fun j hm ↦ ?_
    have := Finset.mem_range.mp hm
    by_cases hj : j < r
    · rw [x.lower _ hj, zero_mul, mul_zero]
    · rw [y.lower _ (by omega), mul_zero, mul_zero]
  leading := by
    rw [pair_cross D F μ f h (r + s) _ _ x.cycle y.cycle, Finset.sum_eq_single r]
    · rw [Nat.add_sub_cancel_left]
      exact mul_ne_zero (Nat.cast_ne_zero.mpr (Nat.choose_pos (by omega)).ne')
        (mul_ne_zero x.leading y.leading)
    · intro j hj hr
      have := Finset.mem_range.mp hj
      rcases lt_or_gt_of_ne hr with hj | hj
      · rw [x.lower _ hj, zero_mul, mul_zero]
      · rw [y.lower _ (by omega), mul_zero, mul_zero]
    · exact fun h ↦ (h (Finset.mem_range.mpr (by omega))).elim

end Detector

end TopologyByExample.CupPower
