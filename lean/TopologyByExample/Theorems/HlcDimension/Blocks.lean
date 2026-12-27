/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Chain
import Mathlib.Data.Finset.Max
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Bypassing a block of consecutive links

The largest radius among nineteen adjacent links controls the
whole block by the triangle inequality. The ball avoided by the
corresponding crossing therefore contains that block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

open Metric

variable {X : Type*} [MetricSpace X]

namespace Domain

variable {d : Domain X}

namespace Chain

variable (c : Chain d) {i j : ℕ}

private theorem center_step (hi : 10 ≤ i) (hj : i < c.last)
    {r : ℝ} (hu : (c.atIndex i).radius ≤ r) (hv : (c.atIndex (i + 1)).radius ≤ r) :
    dist (c.atIndex i).center (c.atIndex (i + 1)).center ≤ 2 * r := by
  obtain ⟨x, hx, hx'⟩ := c.adjacent hi hj
  have h := mem_ball.mp ((c.atIndex i).small hx)
  have h' := mem_ball.mp ((c.atIndex (i + 1)).small hx')
  rw [dist_comm] at h
  exact (dist_triangle _ x _).trans (by linarith only [h, h', hu, hv])

private theorem center_bound {r : ℝ} (hi : 10 ≤ i) (hij : i ≤ j) (hj : j ≤ c.last)
    (hm : ∀ k ∈ Icc i j, (c.atIndex k).radius ≤ r) :
    dist (c.atIndex i).center (c.atIndex j).center ≤ (j - i : ℕ) * (2 * r) := by
  induction j, hij using Nat.le_induction with
  | base => simp
  | succ j hij ih =>
    have h := ih (by omega) (fun k hk ↦ hm k ⟨hk.1, hk.2.trans (Nat.le_succ _)⟩)
    have hs := c.center_step (hi.trans hij) (by omega) (hm j ⟨hij, Nat.le_succ _⟩)
      (hm _ ⟨by omega, le_rfl⟩)
    rw [show j + 1 - i = j - i + 1 by omega, Nat.cast_add, Nat.cast_one, add_mul, one_mul]
    exact (dist_triangle _ (c.atIndex j).center _).trans (add_le_add h hs)

/-- Bypass the links with labels strictly less than ten away from z. -/
theorem bypass {z : ℕ} (hz : c.Ordinary z) :
    ∃ V, d.Crossing V ∧ ∀ i, c.Ordinary i → i < z + 10 → z < i + 10 →
      Disjoint V (c.piece i) := by
  let S := Finset.Icc (max 10 (z - 9)) (min c.last (z + 9))
  have hs (k : ℕ) : k ∈ S ↔ (10 ≤ k ∧ k ≤ c.last) ∧ z ≤ k + 9 ∧ k ≤ z + 9 := by
    simp only [S, Finset.mem_Icc, max_le_iff, le_min_iff]
    omega
  obtain ⟨m, hm, hmax⟩ := S.exists_max_image (fun i ↦ (c.atIndex i).radius)
    ⟨z, (hs z).mpr ⟨hz, by omega⟩⟩
  let r := (c.atIndex m).radius
  have hr : 0 < r := (c.atIndex m).pos
  have hbound {i j : ℕ} (hi : i ∈ S) (hj : j ∈ S) (he : i ≤ j) :
      dist (c.atIndex i).center (c.atIndex j).center ≤ 36 * r := by
    have ha := (hs i).mp hi
    have hb := (hs j).mp hj
    have hf (k : ℕ) (hk : k ∈ Icc i j) : (c.atIndex k).radius ≤ r := by
      apply hmax
      apply (hs k).mpr
      obtain ⟨_, _⟩ := hk
      omega
    have h := c.center_bound ha.1.1 he hb.1.2 hf
    have he' : (↑(j - i) : ℝ) ≤ 18 := by exact_mod_cast (by omega : j - i ≤ 18)
    exact h.trans (by linarith only [mul_le_mul_of_nonneg_right he' hr.le])
  obtain ⟨V, hv, hd⟩ := (c.atIndex m).avoid
  refine ⟨V, hv, fun i hi h₁ h₂ ↦ hd.mono_right ?_⟩
  have hi' := (hs i).mpr ⟨hi, by omega⟩
  have hdist : dist (c.atIndex i).center (c.atIndex m).center ≤ 36 * r := by
    rcases le_total i m with e | e
    · exact hbound hi' hm e
    · rw [dist_comm]
      exact hbound hm hi' e
  intro x hx
  have hxr : dist x (c.atIndex i).center < r :=
    (mem_ball.mp ((c.atIndex i).small hx)).trans_le (hmax i hi')
  exact mem_ball.mpr ((dist_triangle x (c.atIndex i).center _).trans_lt
    (show dist x _ + _ < 100 * r by linarith only [hr, hdist, hxr]))

end Chain

end Domain

end TopologyByExample.HlcDimension
