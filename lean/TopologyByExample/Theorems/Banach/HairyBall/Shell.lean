/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.Calculus
public import Mathlib.Analysis.Calculus.ContDiff.RCLike
public import Mathlib.Topology.MetricSpace.Contracting
public import Mathlib.Topology.Algebra.MetricSpace.Lipschitz

/-!
# An exact dilation of a shell along a tangent field

For small real times, motion along a smooth tangential field
having the same length as the radius vector maps a fixed shell
bijectively onto its dilation by the Pythagorean factor. A
contraction on a small ball about a proposed image gives its
preimage.

The proof develops Milnor's argument in odd ambient dimension,
following the two-sphere case in `PolishSpacesSphereRP2` written by
Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Metric Topology
open scoped Pointwise NNReal

namespace TopologyByExample.Banach.HairyBall

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- A closed spherical shell. -/
def shell (E : Type*) [NormedAddCommGroup E] (a b : ℝ) : Set E :=
  {x | a ≤ ‖x‖ ∧ ‖x‖ ≤ b}

/-- A closed shell is compact in finite dimension. -/
theorem compact_shell [FiniteDimensional ℝ E] (a b : ℝ) : IsCompact (shell E a b) :=
  (isCompact_closedBall (0 : E) b).of_isClosed_subset
    ((isClosed_le continuous_const continuous_norm).inter (isClosed_le continuous_norm
      continuous_const)) fun _ h ↦ mem_closedBall.mpr ((dist_zero_right _).trans_le h.2)

/-- Length of a small displacement along a tangential field. -/
theorem norm_motion {u x : E} (ht : inner ℝ u x = 0) (hn : ‖u‖ = ‖x‖) (t : ℝ) :
    ‖x + t • u‖ = Real.sqrt (1 + t ^ 2) * ‖x‖ := by
  apply (sq_eq_sq₀ (norm_nonneg _) (by positivity)).mp
  rw [norm_add_sq_real, real_inner_smul_right, real_inner_comm, ht, norm_smul, hn,
    mul_pow, mul_pow, Real.sq_sqrt (by positivity), Real.norm_eq_abs, sq_abs]
  ring

variable [FiniteDimensional ℝ E] {u : E → E}

/-- Compactness supplies a common Lipschitz constant away from zero. -/
theorem lipschitz_shell (hu : ∀ x ≠ 0, ContDiffAt ℝ 1 u x)
    {a : ℝ} (ha : 0 < a) (b : ℝ) : ∃ K, LipschitzOnWith K u (shell E a b) := by
  apply LocallyLipschitzOn.exists_lipschitzOnWith_of_compact (compact_shell a b)
  intro x hx
  obtain ⟨K, T, ht, hl⟩ := (hu x (norm_pos_iff.mp (ha.trans_le hx.1))).exists_lipschitzOnWith
  exact ⟨K, T, mem_nhdsWithin_of_mem_nhds ht, hl⟩

private theorem small_motion_preimage (hn : ∀ x ≠ 0, ‖u x‖ = ‖x‖)
    {K : ℝ≥0} (hl : LipschitzOnWith K u (shell E (1 / 2) 5)) {t : ℝ}
    (ht : |t| < 1 / 10) (hK : |t| * K < 1) {y : E} (hy : y ∈ shell E 1 4) :
    ∃ x ∈ shell E (1 / 2) 5, x + t • u x = y := by
  let B := closedBall y (1 / 2)
  let T (x : E) := y - t • u x
  have hsub : B ⊆ shell E (1 / 2) 5 := by
    intro x hx
    have h : ‖x - y‖ ≤ 1 / 2 := by simpa [B, dist_eq_norm] using hx
    have h' := norm_sub_norm_le y x
    rw [norm_sub_rev] at h'
    exact ⟨by linarith [hy.1], by linarith [hy.2, norm_sub_norm_le x y]⟩
  have hmaps : MapsTo T B B := by
    intro x hx
    obtain ⟨ha, hb⟩ := hsub hx
    rw [mem_closedBall, dist_eq_norm]
    dsimp only [T]
    rw [sub_right_comm, sub_self, zero_sub, norm_neg, norm_smul, Real.norm_eq_abs,
      hn x (norm_pos_iff.mp (by linarith))]
    exact (mul_le_mul ht.le hb (norm_nonneg _) (by norm_num)).trans (by norm_num)
  let c : ℝ≥0 := ⟨|t| * K, by positivity⟩
  have hc : ContractingWith c (hmaps.restrict T B B) := by
    refine ⟨hK, LipschitzWith.of_dist_le_mul fun x z ↦ ?_⟩
    change dist (y - t • u x.val) (y - t • u z.val) ≤ |t| * K * dist x.val z.val
    rw [dist_sub_left, dist_eq_norm, ← smul_sub, norm_smul, Real.norm_eq_abs,
      ← dist_eq_norm, mul_assoc]
    exact mul_le_mul_of_nonneg_left (hl.dist_le_mul _ (hsub x.property) _ (hsub z.property))
      (abs_nonneg _)
  obtain ⟨x, hx, he, _⟩ := ContractingWith.exists_fixedPoint'
    isClosed_closedBall.isComplete hmaps hc (mem_closedBall_self (by norm_num)) (edist_ne_top _ _)
  exact ⟨x, hsub hx, (eq_add_of_sub_eq he).symm⟩

/-- The image of the unit shell is exactly a dilation for every
sufficiently small positive or negative time. -/
theorem eventually_shell_image (hu : ∀ z ≠ 0, ContDiffAt ℝ 1 u z ∧
    inner ℝ (u z) z = 0 ∧ ‖u z‖ = ‖z‖) :
    ∀ᶠ t : ℝ in 𝓝 0,
      InjOn (fun x ↦ x + t • u x) (shell E 1 2) ∧
      (fun x ↦ x + t • u x) '' shell E 1 2 = Real.sqrt (1 + t ^ 2) • shell E 1 2 := by
  obtain ⟨K, hl⟩ := lipschitz_shell (fun z hz ↦ (hu z hz).1) (by norm_num : 0 < (1 / 2 : ℝ)) 5
  have hsmall : ∀ᶠ t : ℝ in 𝓝 0, |t| < 1 / 10 ∧ |t| * K < 1 :=
    ((isOpen_lt continuous_abs continuous_const).inter
      (isOpen_lt (continuous_abs.mul continuous_const) continuous_const)).mem_nhds (by norm_num)
  filter_upwards [hsmall] with t ht
  let r := Real.sqrt (1 + t ^ 2)
  have hr : 0 < r := Real.sqrt_pos.mpr (by positivity)
  have hr₁ : 1 ≤ r := Real.one_le_sqrt.mpr (le_add_of_nonneg_right (sq_nonneg _))
  have hr₂ : r ≤ 2 := Real.sqrt_le_iff.mpr ⟨by norm_num, by
    nlinarith [sq_abs t, ht.1, abs_nonneg t]⟩
  have hs : shell E 1 2 ⊆ shell E (1 / 2) 5 :=
    fun _ h ↦ ⟨(by norm_num : (1 / 2 : ℝ) ≤ 1).trans h.1, h.2.trans (by norm_num)⟩
  have he (x) (hx : x ∈ shell E (1 / 2) 5) : ‖x + t • u x‖ = r * ‖x‖ := by
    have h := (hu x (norm_pos_iff.mp (by linarith [hx.1]))).2
    exact norm_motion h.1 h.2 t
  refine ⟨?_, Subset.antisymm ?_ ?_⟩
  · intro x hx y hy h
    by_contra hne
    have he' : x - y = t • (u y - u x) := by
      rw [smul_sub]
      exact sub_eq_sub_iff_add_eq_add.mpr (h.trans (add_comm _ _))
    have hle := hl.dist_le_mul y (hs hy) x (hs hx)
    rw [dist_comm y x, dist_eq_norm] at hle
    have hd : dist x y ≤ |t| * K * dist x y := by
      rw [mul_assoc, ← Real.norm_eq_abs]
      exact (show dist x y = ‖t‖ * ‖u y - u x‖ by
        rw [dist_eq_norm, he', norm_smul]).trans_le
          (mul_le_mul_of_nonneg_left hle (norm_nonneg _))
    exact hd.not_gt (mul_lt_of_lt_one_left (dist_pos.mpr hne) ht.2)
  · rintro _ ⟨x, hx, rfl⟩
    refine ⟨r⁻¹ • (x + t • u x), ?_, smul_inv_smul₀ hr.ne' _⟩
    have h : ‖r⁻¹ • (x + t • u x)‖ = ‖x‖ := by
      rw [norm_smul, he _ (hs hx), norm_inv, Real.norm_of_nonneg hr.le, inv_mul_cancel_left₀ hr.ne']
    exact ⟨hx.1.trans h.ge, h.le.trans hx.2⟩
  · rintro _ ⟨z, hz, rfl⟩
    have hz' : ‖r • z‖ = r * ‖z‖ := by rw [norm_smul, Real.norm_of_nonneg hr.le]
    have hy : r • z ∈ shell E 1 4 := by
      rw [shell, mem_ofPred_eq, hz']
      exact ⟨one_le_mul_of_one_le_of_one_le hr₁ hz.1,
        (mul_le_mul hr₂ hz.2 (norm_nonneg _) (by norm_num)).trans (by norm_num)⟩
    obtain ⟨x, hx, hx'⟩ := small_motion_preimage (fun x h ↦ (hu x h).2.2) hl ht.1 ht.2 hy
    have hn : ‖x‖ = ‖z‖ := mul_left_cancel₀ hr.ne'
      ((he x hx).symm.trans ((congrArg norm hx').trans hz'))
    exact ⟨x, ⟨hz.1.trans hn.ge, hn.le.trans hz.2⟩, hx'⟩

end TopologyByExample.Banach.HairyBall
