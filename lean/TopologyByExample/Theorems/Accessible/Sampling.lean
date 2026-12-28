/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Frame
public import TopologyByExample.Theorems.Accessible.Speed
public import TopologyByExample.Theorems.MeanChainable.Charts
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic.Linarith

/-!
# Sampling a finer interval coordinate

Take a sufficiently fine interval coordinate, then rescale it before
sampling the previous coordinate at the integer labels. This gives
an arbitrarily slow walk preserving the labels of every point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

open MeanChainable

namespace Frame

variable {X : Type*} [MetricSpace X] {p : X} (F : Frame p)

theorem zero_of_allows {i : ℤ} (hi : F.Allows p i) : i = 0 := by
  have h : (i.natAbs : ℝ) < 1 := by
    have hh := hi.2
    rw [F.zero, zero_sub, abs_neg] at hh
    rw [Nat.cast_natAbs, Int.cast_abs]
    linarith
  have h' : i.natAbs < 1 := by exact_mod_cast h
  omega

variable [CompactSpace X]

private theorem controlled (h : IntervalCharts X) (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ G : Frame p, G.Fine ε ∧
      ∀ x y, |G.q x - G.q y| ≤ (n : ℝ) + 12 → |F.q x - F.q y| < 1 / 8 := by
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous F.cont) (1 / 8) (by norm_num)
  obtain ⟨q, hq, _, hf⟩ := h.coarse (lt_min hε hδ)
  let d := (n : ℝ) + 12
  have hp : 0 < d := by unfold d; positivity
  let r (x : X) := (q x - q p) * d
  have hr : Continuous r := (hq.sub continuous_const).mul continuous_const
  obtain ⟨B, hB⟩ := (isCompact_range hr.abs).bddAbove
  obtain ⟨N, hN⟩ := exists_nat_gt B
  let G : Frame p := ⟨r, hr, by simp [r], N, fun x ↦
    (hB (mem_range_self x)).trans hN.le⟩
  have hh (x y : X) (he : |G.q x - G.q y| ≤ d) : dist x y < min ε δ := by
    apply hf
    change |(q x - q p) * d - (q y - q p) * d| ≤ d at he
    rw [← sub_mul, sub_sub_sub_cancel_right, abs_mul, abs_of_pos hp] at he
    apply (mul_le_mul_iff_left₀ hp).mp
    linarith
  refine ⟨G, fun x y hx ↦ (lt_min_iff.mp (hh x y (hx.trans ?_))).1, fun x y hy ↦ ?_⟩
  · unfold d
    linarith [show (0 : ℝ) ≤ n by positivity]
  rw [← Real.dist_eq]
  exact hd (lt_min_iff.mp (hh x y hy)).2

/-- Choose a finer frame and a pointed slow walk preserving every allowed label. -/
theorem finer [PreconnectedSpace X] (h : IntervalCharts X) (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ (G : Frame p) (u : ℤ → ℤ), G.Fine ε ∧ Slow u n 1 ∧
      (∀ i, (u i).natAbs ≤ F.size) ∧ ∀ x i, G.Allows x i → F.Allows x (u i) := by
  obtain ⟨G, hG, hg⟩ := F.controlled h n hε
  obtain ⟨s, hs, hl⟩ := G.sample
  let u (i : ℤ) := round (F.q (s i))
  have hb (i : ℤ) : (u i).natAbs ≤ F.size := F.round_bound _
  have hnear (x : X) (i : ℤ) (hxi : |G.q x - (i : ℝ)| ≤ (n : ℝ) + 12) :
      F.Allows x (u i) := by
    have hh := hl (G.q x) i
    rw [hs] at hh
    have hc := hg x (s i) (hh.trans hxi)
    refine ⟨hb i, (abs_sub_le _ (F.q (s i)) _).trans ?_⟩
    unfold u
    linarith [abs_sub_round (F.q (s i))]
  have hzero (i : ℤ) (hi : i.natAbs ≤ n) : u i = 0 := by
    apply F.zero_of_allows
    apply hnear
    rw [G.zero, zero_sub, abs_neg]
    linarith [int_bound_iff.mpr hi]
  have hstep (i j : ℤ) (hij : |(i : ℝ) - j| ≤ (n : ℝ) + 12) :
      (u i - u j).natAbs ≤ 1 := by
    have hc := hg (s i) (s j) ((hl i j).trans hij)
    apply F.allows_near (x := s i)
    · exact ⟨hb i, by unfold u; linarith [abs_sub_round (F.q (s i))]⟩
    refine ⟨hb j, (abs_sub_le _ (F.q (s j)) _).trans ?_⟩
    unfold u
    linarith [abs_sub_round (F.q (s j))]
  have hn : (0 : ℝ) ≤ n := by positivity
  refine ⟨G, u, hG, ⟨⟨hzero 0 (by simp), fun i j hij ↦ hstep i j ?_⟩,
    fun i j hij ↦ hstep i j ?_, hzero⟩, hb, fun x i hi ↦ hnear x i ?_⟩
  · have hh := (int_dist_iff (m := 1)).mpr hij
    rw [Nat.cast_one] at hh
    linarith
  · linarith [int_dist_iff.mpr hij]
  linarith [hi.2]

end Frame

end TopologyByExample.Accessible
