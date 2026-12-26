/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitTorusSides
public import Mathlib.Topology.Instances.AddCircle.DenseSubgroup

/-!
# Continuous maps of the split torus act affinely on the leaves

On a short vertical interval, the vertical coordinate of the image of the upper side of a point is a
continuous function of the point. Points whose heights differ by an element of the group `ℤ + αℤ`
lie on the same leaf, so this function has constant increments for the small elements of this dense
group. Hence it is affine. Since each leaf meets the interval, the map is affine on the space of all
leaves.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SplitTorus

/-- A continuous function that is additive near zero is linear near zero. -/
theorem linear_of_additive {A : ℝ → ℝ} {d : ℝ} (hd : 0 < d) (hA : ContinuousOn A (Ioo (-d) d))
    (h : ∀ x y, |x| < d → |y| < d → |x + y| < d → A (x + y) = A x + A y) :
    ∃ l, ∀ x, |x| ≤ d / 2 → A x = l * x := by
  let u := d / 2
  have hu : 0 < u := half_pos hd
  have hud : u < d := half_lt_self hd
  let G (x : ℝ) : ℝ := A x - A u / u * x
  have hG : ∀ x y, |x| < d → |y| < d → |x + y| < d → G (x + y) = G x + G y := by
    intro x y h1 h2 h3
    change A (x + y) - _ = A x - _ + (A y - _)
    rw [h x y h1 h2 h3]
    ring
  have h0 : G 0 = 0 := by
    have := hG 0 0 (by simpa) (by simpa) (by simpa)
    rw [add_zero] at this
    linarith
  have hGu : G u = 0 := by
    change A u - A u / u * u = 0
    rw [div_mul_cancel₀ _ hu.ne', sub_self]
  have hGu' : G (-u) = 0 := by
    have := hG u (-u) (by rwa [abs_of_pos hu]) (by rwa [abs_neg, abs_of_pos hu]) (by simpa)
    rw [add_neg_cancel, h0, hGu] at this
    linarith
  have hc : ContinuousOn (fun x ↦ |G x|) (Icc (-u) u) := by
    refine continuous_abs.comp_continuousOn ((hA.mono fun x hx ↦ ?_).sub (by fun_prop))
    exact ⟨by linarith [hx.1], by linarith [hx.2]⟩
  obtain ⟨x, hx, hmax⟩ := isCompact_Icc.exists_isMaxOn ⟨0, by constructor <;> linarith⟩ hc
  have hdouble (y : ℝ) (hy : |y| ≤ u / 2) : 2 * |G y| ≤ |G x| := by
    have h1 := hG y y (by linarith) (by linarith) (by
      linarith [abs_add_le y y])
    have h2 := abs_le.mp hy
    have h3 : |G (y + y)| ≤ |G x| := hmax ⟨by linarith, by linarith⟩
    rw [h1, ← two_mul, abs_mul, abs_two] at h3
    exact h3
  have hM : |G x| = 0 := by
    have hx' := abs_le.mpr hx
    rcases le_or_gt |x| (u / 2) with h1 | h1
    · linarith [hdouble x h1, abs_nonneg (G x)]
    · rcases le_or_gt 0 x with h2 | h2
      · rw [abs_of_nonneg h2] at h1 hx'
        have h3 : |x + -u| ≤ u / 2 := abs_le.mpr ⟨by linarith, by linarith⟩
        have h4 := hG x (-u) (by rw [abs_of_nonneg h2]; linarith)
          (by rwa [abs_neg, abs_of_pos hu]) (by linarith)
        rw [hGu', add_zero] at h4
        have h5 := hdouble _ h3
        rw [h4] at h5
        linarith [abs_nonneg (G x)]
      · rw [abs_of_neg h2] at h1 hx'
        have h3 : |x + u| ≤ u / 2 := abs_le.mpr ⟨by linarith, by linarith⟩
        have h4 := hG x u (by rw [abs_of_neg h2]; linarith)
          (by rwa [abs_of_pos hu]) (by linarith)
        rw [hGu, add_zero] at h4
        have h5 := hdouble _ h3
        rw [h4] at h5
        linarith [abs_nonneg (G x)]
  refine ⟨A u / u, fun y hy ↦ ?_⟩
  have h1 : |G y| ≤ |G x| := hmax (abs_le.mp hy)
  have h2 : G y = 0 := abs_eq_zero.mp (le_antisymm (h1.trans hM.le) (abs_nonneg _))
  exact sub_eq_zero.mp h2

variable {α : ℝ}

/-- The heights at which the leaf of the origin meets the vertical line. -/
@[expose] def heights (α : ℝ) : AddSubgroup ℝ := AddSubgroup.closure {α, 1}

theorem mem_heights {x : ℝ} : x ∈ heights α ↔ ∃ m n : ℤ, x = m * α + n := by
  rw [heights, AddSubgroup.mem_closure_pair]
  simp [eq_comm]

theorem dense_heights (hα : Irrational α) : Dense (heights α : Set ℝ) :=
  dense_addSubgroupClosure_pair_iff.mpr (by rwa [div_one])

theorem countable_heights : (heights α : Set ℝ).Countable := by
  refine (countable_range fun q : ℤ × ℤ ↦ (q.1 * α + q.2 : ℝ)).mono fun x hx ↦ ?_
  obtain ⟨m, n, h⟩ := mem_heights.mp hx
  exact ⟨(m, n), h.symm⟩

theorem up_of_mem {x : ℝ} (h : x ∈ heights α) : ∃ s, up x = vec α s := by
  obtain ⟨m, n, rfl⟩ := mem_heights.mp h
  refine ⟨m, Prod.ext ?_ ?_⟩
  · exact (coe_eq_zero.mpr ⟨m, rfl⟩).symm
  · change ((m * α + n : ℝ) : UnitAddCircle) = ((α * m : ℝ) : UnitAddCircle)
    rw [AddCircle.coe_add, coe_eq_zero.mpr ⟨n, rfl⟩, add_zero, mul_comm]

theorem mem_of_up {x s : ℝ} (h : up x = vec α s) : x ∈ heights α := by
  obtain ⟨m, n, hm, hn⟩ := combination_eq_zero (α := α) (s := -s) (t := x)
    (by rw [h, map_neg, neg_add_cancel])
  exact mem_heights.mpr ⟨-m, n, by rw [hn]; push_cast; ring⟩

/-- The values of a continuous map near one side of a point on the vertical line. -/
theorem side_limit {f : Pt α → Pt α} (hf : Continuous f) (t : ℝ) (i : Bool) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ x, 0 < x → x < δ → ‖(f (pt α (up (t + sg i * x)) true)).1 -
      (f (pt α (up t) i)).1‖ < ε ∧
        f (pt α (up (t + sg i * x)) true) ∈
          box α (f (pt α (up t) i)).1 (f (pt α (up t) i)).2 ε := by
  have h1 : IsOpen ((fun p ↦ (f p).1) ⁻¹' Metric.ball (f (pt α (up t) i)).1 ε) :=
    Metric.isOpen_ball.preimage (continuous_proj.comp hf)
  have h2 : IsOpen (f ⁻¹' box α (f (pt α (up t) i)).1 (f (pt α (up t) i)).2 ε) :=
    (isOpen_box _ _ _).preimage hf
  obtain ⟨δ, hδ, h⟩ := isOpen_iff.mp (h1.inter h2) (up t) i
    ⟨Metric.mem_ball_self hε, mem_box _ _ hε⟩
  refine ⟨δ, hδ, fun x hx hx' ↦ ?_⟩
  have h3 := h (show pt α (up (t + sg i * x)) true ∈ box α (up t) i δ from
    ⟨0, x, by simpa, hx.le, hx', by simp [pt], fun h ↦ absurd h hx.ne'⟩)
  exact ⟨by rw [← dist_eq_norm]; exact h3.1, h3.2⟩

/-- Coordinates of nearby points are unique. -/
theorem increment {u v : T} {s t s' t' x y : ℝ} (h1 : u = vec α s + up t)
    (h2 : v = vec α s' + up t') (h3 : v = u + vec α x + up y)
    (h4 : |s| + |t| + |s'| + |t'| + |x| + |y| < 1) : t' - t = y := by
  have h5 : vec α (s' - s - x) + up (t' - t - y) = 0 := by
    have h6 : vec α s' + up t' - (vec α s + up t + vec α x + up y) = 0 := by
      rw [← h1, ← h2, ← h3, sub_self]
    simp only [map_sub]
    rw [← h6]
    abel
  have h7 := (small (by
    linarith [abs_sub (s' - s) x, abs_sub s' s, abs_sub (t' - t) y, abs_sub t' t]) h5).2
  linarith

end TopologyByExample.OpenProblems.Resolved.SplitTorus
