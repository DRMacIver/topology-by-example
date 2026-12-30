/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Tilt
import Mathlib.Tactic.Linarith

/-!
# Verifying the translation estimate at the new ray

Shrink a neighbourhood until every old ray entering it has large
annulus index. On each old ray use the shear estimate. On the new ray
use the continuity of its parametrization in the chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface Metric

variable {f : Chart} {a : ℝ} {g : Point → ℝ} {L : C(Positive, ℝ)}

/-- Near any interior height we may choose an index with large
slope, small error and ample room either side of that height. -/
private theorem ample {b N ε : ℝ} (h : b ∈ Band) (he : 0 < ε) :
    ∃ m : ℕ, N ≤ m + (1 : ℝ) ∧ radius m < ε ∧ b ∈ Ioo (radius m) (1 - radius m) := by
  obtain ⟨m, hm, h₁, h₂, h₃⟩ :=
    ((tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop N)).and
    ((radius_zero.eventually (gt_mem_nhds he)).and ((radius_zero.eventually
      (gt_mem_nhds h.1)).and (radius_zero.eventually (gt_mem_nhds (sub_pos.mpr h.2)))))).exists
  exact ⟨m, by linarith, h₁, h₂, by linarith⟩

private theorem fits {n m : ℕ} (hn : m ≤ n) {x : ℝ}
    (hd : dist x a < radius m) (he : radius n ≤ dist x a) {u : ℝ}
    (hu : f.z ⟨x, u⟩ ∈ Ioo (radius m) (1 - radius m)) :
    f.coord ⟨x, u⟩ ∈ box a n := by
  have hb : radius m ≤ 1 := (radius_anti (Nat.zero_le m)).trans_eq (by simp [radius])
  exact ⟨⟨mem_closedBall.mpr (hd.le.trans hb), he⟩,
    (radius_anti hn).trans hu.1.le, hu.2.le.trans (sub_le_sub_left (radius_anti hn) 1)⟩

-- The point topology varies with the plan used to construct the surface.
set_option linter.concreteInstances false
variable [TopologicalSpace Point]

/-- Every remaining choice of the free translation works. -/
theorem Controls.steep (h : Controls f a g L) (hz : Continuous f.z)
    (hx : Continuous Point.x) (ha : ∀ y, (⟨a, y⟩ : Point) ∈ f.domain)
    (F : C(Positive, ℝ)) (b : ℝ) :
    SteepAt (tilt f a g L + offset a F) ⟨a, b⟩ := by
  intro N ε hn he
  obtain ⟨m, hm, hε, hb⟩ := ample (N := N) ⟨f.pos _, ha b⟩ he
  obtain ⟨V, hv, hV⟩ := thin_ray f hz (b := b) ha hn he
  have h₁ : Point.x ⁻¹' ball a (radius m) ∈ 𝓝 (⟨a, b⟩ : Point) :=
    hx.continuousAt.preimage_mem_nhds (ball_mem_nhds _ (radius_pos m))
  have h₂ := hz.continuousAt.preimage_mem_nhds (isOpen_Ioo.mem_nhds hb)
  refine ⟨_, inter_mem hv (inter_mem h₁ h₂), fun x u v hu huv hp hq ↦ ?_⟩
  by_cases hxa : x = a
  · subst x
    rw [tilt_ray F hu, tilt_ray F (hu.trans huv), sub_zero]
    exact sub_nonpos.mpr (hV u v hp.1 hq.1)
  have hd : dist x a < radius m := hp.2.1
  obtain ⟨n, hnm, he', hd'⟩ := annulus (dist_pos.mpr hxa) hd
  have hn' : N ≤ (n : ℝ) + 1 := hm.trans (add_le_add_left (Nat.cast_le.mpr hnm) _)
  exact (sub_le_sub (mul_le_mul_of_nonneg_right hn' (sub_nonneg.mpr huv))
    ((radius_anti hnm).trans hε.le)).trans
      (h F n x u v hu huv hd' (fits hnm hd he' hp.2.2) (fits hnm hd he' hq.2.2))

end TopologyByExample.ChartDiagonal
