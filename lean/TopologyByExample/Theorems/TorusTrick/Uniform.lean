/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Immersion
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Uniform chart radii on the periodic exterior

There are uniform injectivity and lifting radii even though the source
is noncompact. For both conclusions we first take a finite cover modulo
the period lattice, then translate the bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.TorusTrick

open Real Filter

variable {r R : ℝ}

private theorem uniform_exterior {p : E → ℝ → Prop}
    (hm : ∀ x a b, a ≤ b → p x b → p x a)
    (ht : ∀ x n a, p x a → p (x + lattice n) a)
    (hl : ∀ x ∈ safe r, ∃ a : ℝ, 0 < a ∧ ∀ᶠ y in 𝓝 x, p y a) :
    ∃ a : ℝ, 0 < a ∧ ∀ x ∈ safe r, p x a := by
  have hc := (isCompact_closedBall (0 : E) π).inter_right (safe_closed r)
  have hu : ∃ a : ℝ, 0 < a ∧ ∀ x ∈ closedBall (0 : E) π ∩ safe r, p x a := by
    apply hc.induction_on (p := fun t ↦ ∃ a : ℝ, 0 < a ∧ ∀ x ∈ t, p x a)
    · exact ⟨1, one_pos, by simp⟩
    · rintro s t hst ⟨a, ha, h⟩
      exact ⟨a, ha, fun x hx ↦ h x (hst hx)⟩
    · rintro s t ⟨a, ha, h⟩ ⟨b, hb, k⟩
      refine ⟨min a b, lt_min ha hb, fun x hx ↦ ?_⟩
      rcases hx with h₁ | h₂
      · exact hm x _ _ (min_le_left _ _) (h x h₁)
      · exact hm x _ _ (min_le_right _ _) (k x h₂)
    · intro x hx
      obtain ⟨a, ha, h⟩ := hl x hx.2
      exact ⟨{y | p y a}, mem_nhdsWithin_of_mem_nhds h, a, ha, fun _ hy ↦ hy⟩
  obtain ⟨a, ha, h⟩ := hu
  refine ⟨a, ha, fun x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_wrap x
  rw [hn]
  exact ht _ _ _ (h _ ⟨mem_closedBall_zero_iff.mpr (wrap_norm x), wrap_safe hx⟩)

private theorem half_subset {x y : E} {a : ℝ} (h : dist y x < a / 2) :
    ball y (a / 2) ⊆ ball x a := by
  intro z hz
  exact mem_ball.mpr (by linarith [mem_ball.mp hz, dist_triangle z y x])

namespace Immersion

variable (F : Immersion r R)

theorem injectivity : ∃ a : ℝ, 0 < a ∧ ∀ x ∈ safe r, InjOn F.f (ball x a) := by
  apply uniform_exterior (p := fun x a ↦ InjOn F.f (ball x a))
  · exact fun _ _ _ h hi ↦ hi.mono (ball_subset_ball h)
  · intro x n a h y hy z hz he
    have ht (u : E) (hu : u ∈ ball (x + lattice n) a) : u + lattice (-n) ∈ ball x a := by
      rw [map_neg, ← sub_eq_add_neg, mem_ball, dist_comm, dist_sub_eq_dist_add_right]
      exact mem_ball'.mp hu
    exact add_right_cancel (h (ht y hy) (ht z hz) (by rw [F.period, F.period, he]))
  · intro x hx
    obtain ⟨e, he, h⟩ := F.chart x hx
    obtain ⟨a, ha, h₁⟩ := Metric.mem_nhds_iff.mp (e.open_source.mem_nhds he)
    refine ⟨a / 2, half_pos ha, ?_⟩
    rw [h]
    filter_upwards [ball_mem_nhds x (half_pos ha)] with y hy
    exact e.injOn.mono ((half_subset hy).trans h₁)

theorem covering {b : ℝ} (hb : 0 < b) :
    ∃ a : ℝ, 0 < a ∧ ∀ x ∈ safe r, ball (F.f x) a ⊆ F.f '' ball x b := by
  apply uniform_exterior (p := fun x a ↦ ball (F.f x) a ⊆ F.f '' ball x b)
  · exact fun _ _ _ h hi ↦ (ball_subset_ball h).trans hi
  · intro x n a h
    rw [F.period]
    intro y hy
    obtain ⟨z, hz, rfl⟩ := h hy
    exact ⟨z + lattice n, by rwa [mem_ball, dist_add_right], F.period z n⟩
  · intro x hx
    have h := F.chart x hx
    have hi : F.f '' ball x (b / 2) ∈ 𝓝 (F.f x) := by
      obtain ⟨e, he, h⟩ := h
      rw [h, ← e.map_nhds_eq he]
      exact image_mem_map (ball_mem_nhds _ (half_pos hb))
    obtain ⟨a, ha, h₁⟩ := Metric.mem_nhds_iff.mp hi
    refine ⟨a / 2, half_pos ha, ?_⟩
    filter_upwards [ball_mem_nhds x (half_pos hb),
      h.continuousAt.preimage_mem_nhds (ball_mem_nhds _ (half_pos ha))] with y hy hf
    exact ((half_subset hf).trans h₁).trans
      (image_mono (half_subset (mem_ball'.mp hy)))

end Immersion

end TopologyByExample.FixedPointIndex.TorusTrick
