/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Rays
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Tactic.Linarith

/-!
# Avoiding countably many points

A point can be joined to any given positive level while avoiding
a countable subset together with any other axis points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

variable {E : Set ℝ} {p : Space E} {a b c d : ℝ}

/-- Two distinct final slopes give disjoint paths away from the
common starting point. -/
theorem ray_unique (ha : Slope p a) (hb : b ∈ Ioo (0 : ℝ) 1) (hn : v p ≠ b)
    (hc : |c| ≤ 1) (hd : |d| ≤ 1) {s r : I}
    (h : ray ha hc hb s = ray ha hd hb r) (h' : ray ha hc hb s ≠ p) : c = d := by
  have hv := congrArg v h
  rw [v_ray, v_ray] at hv
  have hs : s = r := by
    apply Subtype.ext
    apply mul_right_cancel₀ (sub_ne_zero.mpr hn)
    unfold mix at hv
    linarith
  subst r
  have hpos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 fun he ↦ by
    rw [show s = 0 from Subtype.ext he.symm] at h'
    exact h' (ray_zero _ _ _)
  have hv' : 0 < mix s (v p) b :=
    add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr s.property.2) (nonneg_v p))
      (mul_pos hpos hb.1)
  have hu := congrArg u h
  rw [u_ray, u_ray] at hu
  have hm : mix s a c = mix s a d := mul_left_cancel₀ hv'.ne' hu
  exact mul_left_cancel₀ hpos.ne' (add_left_cancel hm)

/-- From any surviving point one can reach a prescribed positive
height that misses a given countable set. -/
theorem join_height {D : Set (Space E)} (hd : (above D).Countable) (hp : p ∉ D)
    (hb : b ∈ Ioo (0 : ℝ) 1) : ∃ q, v q = b ∧ JoinedIn Dᶜ p q := by
  by_cases hn : v p = b
  · exact ⟨p, hn, JoinedIn.refl hp⟩
  obtain ⟨a, ha⟩ := slope p
  let B (y : Space E) := {c : ℝ | ∃ (hc : |c| ≤ 1) (s : I), ray ha hc hb s = y}
  have hB (y) (hy : y ∈ above D) : (B y).Subsingleton := by
    rintro c ⟨hc, s, he⟩ d ⟨hd', r, he'⟩
    exact ray_unique ha hb hn hc hd' (he.trans he'.symm)
      (fun h ↦ hp (by rw [← h, he]; exact hy.2))
  have hcount : (⋃ y ∈ above D, B y).Countable := hd.biUnion fun y hy ↦ (hB y hy).countable
  obtain ⟨c, hc, hc'⟩ := (hcount.dense_compl ℝ).exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (show (0 : ℝ) < 1 from zero_lt_one))
  have hcc : |c| ≤ 1 := by rw [abs_of_pos hc'.1]; exact hc'.2.le
  refine ⟨ray ha hcc hb 1, by rw [v_ray, mix_one],
    ⟨⟨⟨ray ha hcc hb, continuous_ray ha hcc hb⟩, ray_zero ha hcc hb, rfl⟩, ?_⟩⟩
  intro s hs
  have hs' : ray ha hcc hb s ∈ D := hs
  rcases s.property.1.eq_or_lt with he | he
  · rw [show s = 0 from Subtype.ext he.symm, ray_zero] at hs'
    exact hp hs'
  have hv : 0 < v (ray ha hcc hb s) :=
    add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr s.property.2) (nonneg_v p))
      (mul_pos he hb.1)
  exact hc (mem_iUnion₂.mpr ⟨_, ⟨hv, hs'⟩, hcc, s, rfl⟩)

end TopologyByExample.LuzinResolution
