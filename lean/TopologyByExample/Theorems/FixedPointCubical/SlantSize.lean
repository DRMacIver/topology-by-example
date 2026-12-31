/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.SlantChart
import Mathlib.Tactic.Linarith

/-!
# Bounding the support of one correction

The affine image of the normalized box has transverse offsets at most
three times the maximum offset of either endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

variable {β : ℝ} {B : Set Pt} {J : Pt ≃ₜ Pt} {p q d : Shift}

open Sweep

variable {l : ℝ}

theorem Bounded.sub {p q : ℝ} (hp : p ∈ Icc 0 β) (hq : q ∈ Icc 0 β) : |q - p| ≤ β :=
  abs_le.mpr ⟨by linarith [hp.2, hq.1], by linarith [hp.1, hq.2]⟩

private theorem transverse_bound {a b c d e : ℝ} (ha : a ∈ Icc 0 β)
    (hb : |b| ≤ 1) (hc : |c| ≤ 1) (hd : |d| ≤ β) (he : |e| ≤ β) :
    |a + (b * d + c * e)| ≤ 3 * β := by
  have h₁ : |b * d| ≤ β := by
    rw [abs_mul]
    exact (mul_le_of_le_one_left (abs_nonneg _) hb).trans hd
  have h₂ : |c * e| ≤ β := by
    rw [abs_mul]
    exact (mul_le_of_le_one_left (abs_nonneg _) hc).trans he
  have h₀ := (abs_of_nonneg ha.1).trans_le ha.2
  exact (abs_add_le _ _).trans (by linarith [abs_add_le (b * d) (c * e)])

theorem slant_near (hp : Bounded β p) (hq : Bounded β q) (hl : l < r)
    (hn : p ≠ q) (hr : r < v) (hv : v - l < β) (hx : x ∈ block.region) :
    slant hl hn x 0 ∈ Icc l r ∧ dist (slant hl hn x) (axis v) < 4 * β := by
  obtain ⟨⟨h₀, h₀'⟩, ⟨h₁, h₁'⟩, h₂⟩ := mem_block.mp hx
  have h₃ : |x 1| ≤ 1 := (abs_of_nonneg h₁).trans_le h₁'
  have h₄ : |x 2| ≤ 1 := abs_le.mpr h₂
  have hs : |q.1 - p.1| ≤ β := Bounded.sub hp.1 hq.1
  have ht : |q.2 - p.2| ≤ β := Bounded.sub hp.2 hq.2
  have h' : slant hl hn x 0 ∈ Icc l r := by
    change l + x 0 * (r - l) ∈ Icc l r
    exact ⟨le_add_of_nonneg_right (mul_nonneg h₀ (sub_nonneg.mpr hl.le)),
      by linarith [mul_le_of_le_one_left (sub_nonneg.mpr hl.le) h₀']⟩
  refine ⟨h', (dist_pi_lt_iff (by linarith : 0 < 4 * β)).mpr (all ?_ ?_ ?_)⟩
  · rw [Real.dist_eq, abs_lt]
    change -(4 * β) < slant hl hn x 0 - v ∧ slant hl hn x 0 - v < 4 * β
    constructor <;> linarith [h'.1, h'.2]
  · rw [Real.dist_eq]
    change |p.1 + (x 1 * (q.1 - p.1) - x 2 * (q.2 - p.2)) - 0| < _
    rw [sub_zero, sub_eq_add_neg _ (x 2 * _), ← neg_mul]
    exact (transverse_bound hp.1 h₃ (by rwa [abs_neg]) hs ht).trans_lt (by linarith)
  rw [Real.dist_eq]
  change |p.2 + (x 1 * (q.2 - p.2) + x 2 * (q.1 - p.1)) - 0| < _
  rw [sub_zero]
  exact (transverse_bound hp.2 h₃ h₄ ht hs).trans_lt (by linarith)

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
