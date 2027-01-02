/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SplitTorus.Affine
public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
public import Mathlib.Algebra.AlgebraicCard

/-!
# A homogeneous compact Hausdorff space without all interchanges

Let `α` be a transcendental number between `0` and `1`. A homeomorphism of the split torus carries
the leaf of height `t` to the leaf of height `l * t + c`. Here multiplication by `l` and by the
inverse of `l` preserves the group `ℤ + αℤ`, so `l` is `1` or `-1`. If upper sides are carried to
upper sides, then `l = 1`. So a homeomorphism that interchanges the upper sides of two points of
heights `0` and `β` exists only if `2β` belongs to `ℤ + αℤ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SplitTorus

open TopologyByExample.SplitTorus

variable {α : ℝ}

theorem exists_transcendental : ∃ a : ℝ, Transcendental ℤ a ∧ 0 < a ∧ a < 1 := by
  by_contra! h
  have h1 : Ioo (0 : ℝ) 1 ⊆ {x : ℝ | IsAlgebraic ℤ x} := fun x hx ↦ by
    by_contra h2
    exact (h x h2 hx.1).not_gt hx.2
  have h2 := Cardinal.mk_le_aleph0_iff.mpr ((Algebraic.countable ℤ ℝ).mono h1).to_subtype
  rw [Cardinal.mk_Ioo_real zero_lt_one] at h2
  exact h2.not_gt Cardinal.aleph0_lt_continuum

/-- Factors that preserve the group of heights are integers. -/
theorem int_of_mul (hα : Transcendental ℤ α) {l : ℝ} (h1 : l ∈ heights α)
    (h2 : l * α ∈ heights α) : ∃ m : ℤ, (m : ℝ) = l := by
  obtain ⟨m, n, h3⟩ := mem_heights.mp h1
  obtain ⟨m', n', h4⟩ := mem_heights.mp h2
  by_cases hm : m = 0
  · exact ⟨n, by rw [h3, hm]; simp⟩
  · open Polynomial in
    refine absurd ⟨C m * X ^ 2 + C (n - m') * X + C (- n'), fun h ↦ hm ?_, ?_⟩ hα
    · have := congrArg (fun p : ℤ[X] ↦ p.coeff 2) h
      simpa [Polynomial.coeff_X, Polynomial.coeff_C, -eq_intCast, -map_sub, -map_neg] using this
    · rw [h3] at h4
      simp only [map_add, map_mul, map_pow, aeval_X, map_sub, map_neg,
        eq_intCast, map_intCast]
      linarith

/-- A function that maps all real numbers to heights and is affine is constant. -/
theorem slope_eq_zero {a b : ℝ} (h : ∀ t : ℝ, a * t + b ∈ heights α) : a = 0 := by
  have h1 := constant_of_countable isPreconnected_univ (φ := fun t : ℝ ↦ a * t + b)
    (by fun_prop) (countable_heights (α := α)) (fun t _ ↦ h t) (mem_univ 1) (mem_univ 0)
  simpa using h1

/-- Homeomorphisms cannot interchange the upper sides of points of generic heights. -/
theorem no_interchange (hα : Transcendental ℤ α) (hi : Irrational α) (hα' : |α| ≤ 1) {β : ℝ}
    (hβ : 2 * β ∉ heights α) (f : Pt α ≃ₜ Pt α) (h1 : f (pt α (up 0) true) = pt α (up β) true)
    (h2 : f (pt α (up β) true) = pt α (up 0) true) : False := by
  obtain ⟨l, c, h3, h4⟩ := affine hi hα' f.continuous
  obtain ⟨l', c', h5, -⟩ := affine hi hα' f.symm.continuous
  have hl : 0 ≤ l := h4 (by rw [h1]; rfl)
  -- the composite acts trivially on the leaves
  have h6 (t : ℝ) : (1 - l' * l) * t + (- (l' * c + c')) ∈ heights α := by
    obtain ⟨r, hr⟩ := h3 t
    have h7 : ∃ j, (f.symm (pt α (up (l * t + c) + vec α r) (f (pt α (up t) true)).2)).1 =
        (f.symm (pt α (up (l * t + c)) true)).1 + vec α j := by
      obtain ⟨θ, -, -, h8⟩ := exists_leaf_map f.symm.continuous (up (l * t + c))
        (f (pt α (up t) true)).2
      rw [h8]
      rcases (f (pt α (up t) true)).2 with _ | _
      · obtain ⟨j, h9, -⟩ := displacement hi hα' f.symm.continuous (up (l * t + c)) abs_one
        refine ⟨j + θ r, ?_⟩
        change (f.symm (pt α (up (l * t + c)) false)).1 + vec α (θ r) = _
        rw [h9, map_add (vec α), add_assoc]
      · exact ⟨θ r, rfl⟩
    obtain ⟨j, hj⟩ := h7
    have h10 : pt α (up (l * t + c) + vec α r) (f (pt α (up t) true)).2 = f (pt α (up t) true) :=
      Prod.ext hr.symm rfl
    rw [h10, f.symm_apply_apply] at hj
    obtain ⟨k, hk⟩ := h5 (l * t + c)
    refine mem_of_up (s := k + j) ?_
    have h11 : (1 - l' * l) * t + (- (l' * c + c')) = t - (l' * (l * t + c) + c') := by ring
    change up t = _ at hj
    rw [h11, map_sub, hj, hk, map_add (vec α)]
    abel
  have h7 : l' * l = 1 := by linarith [slope_eq_zero h6]
  have key {g : Pt α → Pt α} (hg : Continuous g) {a b : ℝ}
      (h : ∀ t, ∃ r, (g (pt α (up t) true)).1 = up (a * t + b) + vec α r) :
      ∃ m : ℤ, (m : ℝ) = a := by
    have h8 {x : ℝ} (hx : x ∈ heights α) : a * x ∈ heights α := by
      obtain ⟨s, hs⟩ := up_of_mem hx
      obtain ⟨k, hk⟩ := same_leaf hg true (t := x) (t' := 0) (s := s)
        (by rw [map_zero, zero_add, hs])
      obtain ⟨r, hr⟩ := h x
      obtain ⟨r', hr'⟩ := h 0
      refine mem_of_up (s := r' + k - r) ?_
      rw [hk] at hr
      change (g (pt α (up 0) true)).1 + vec α k = _ at hr
      rw [hr', mul_zero, zero_add, map_add] at hr
      rw [map_sub, map_add, eq_sub_iff_add_eq]
      refine add_left_cancel (a := up b) ?_
      rw [← add_assoc, ← add_assoc, hr]
      abel
    refine int_of_mul hα ?_ (h8 (mem_heights.mpr ⟨1, 0, by simp⟩))
    have := h8 (mem_heights.mpr ⟨0, 1, by simp⟩ : (1 : ℝ) ∈ heights α)
    rwa [mul_one] at this
  obtain ⟨m, hm⟩ := key f.continuous h3
  obtain ⟨m', hm'⟩ := key f.symm.continuous h5
  have h8 : l = 1 := by
    have h9 : m' * m = 1 := by
      have : (m' : ℝ) * m = 1 := by rw [hm, hm', h7]
      exact_mod_cast this
    have h10 : 0 ≤ m := by
      rw [← hm] at hl
      exact_mod_cast hl
    rcases Int.isUnit_iff.mp (IsUnit.of_mul_eq_one m' (by rwa [mul_comm])) with h | h
    · rw [← hm, h, Int.cast_one]
    · omega
  subst h8
  obtain ⟨r, hr⟩ := h3 0
  obtain ⟨r', hr'⟩ := h3 β
  rw [h1] at hr
  rw [h2] at hr'
  change up β = _ at hr
  change up 0 = _ at hr'
  refine hβ (mem_of_up (s := r - r') ?_)
  have h9 : 2 * β = β + (1 * β + c) - (1 * 0 + c) := by ring
  rw [h9, map_sub, map_add, hr, map_sub]
  have h10 : SplitTorus.up (1 * β + c) = - vec α r' := by
    rw [eq_neg_iff_add_eq_zero, ← hr', map_zero]
  rw [h10]
  abel

/-- **TBE-OP-11536.** There is a homogeneous compact Hausdorff space with two points that no
homeomorphism interchanges. -/
theorem op11536 : FrontierMined.HomeomorphismObstructionRowMUA11536 := by
  obtain ⟨α, hα, h0, h1⟩ := exists_transcendental
  have hi : Irrational α := Transcendental.irrational fun h ↦
    hα ((IsFractionRing.isAlgebraic_iff ℤ ℚ ℝ).mpr h)
  have hα' : |α| ≤ 1 := by
    rw [abs_of_pos h0]
    exact h1.le
  have := t2Space α
  refine ⟨Pt α, inferInstance, inferInstance, homogeneousSpace α, fun h ↦ ?_, inferInstance,
    compactSpace hα'⟩
  obtain ⟨x, hx⟩ := ((countable_heights (α := α)).dense_compl ℝ).nonempty
  obtain ⟨f, h2, h3⟩ := h.out (pt α (up 0) true) (pt α (up (x / 2)) true)
  exact no_interchange hα hi hα' (β := x / 2) (by rwa [mul_div_cancel₀ _ two_ne_zero]) f h2 h3

end TopologyByExample.OpenProblems.Resolved.SplitTorus
