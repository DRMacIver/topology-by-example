/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.MoveModel
public import Mathlib.Topology.MetricSpace.Thickening

/-!
# Lipschitz cutoffs that are locally constant on the prescribed sets

A clipped affine function of the distance to a compact set separates
it from a disjoint closed set. Taking two such functions with opposite
signs gives a displacement constant near each of three sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {w : X → Pt} {k : ℝ} {K : Set X}

private theorem clip_le {u v z : ℝ} (hz : 0 ≤ z) (hu : u ≤ v + z) :
    max 0 (min 1 u) ≤ max 0 (min 1 v) + z := by
  rw [← max_add_add_right, ← min_add_add_right]
  exact max_le_max (le_add_of_nonneg_right hz) (min_le_min (le_add_of_nonneg_right hz) hu)

theorem cutoff (hs : IsCompact S) (ht : IsClosed T) (hd : Disjoint S T) :
    ∃ (f : X → ℝ) (k : ℝ), 0 < k ∧ (∀ x, f x ∈ Icc (0 : ℝ) 1) ∧
      (∀ x y, |f x - f y| ≤ k * dist x y) ∧
      (∀ x ∈ S, ∀ᶠ y in 𝓝 x, f y = 1) ∧ (∀ x ∈ T, ∀ᶠ y in 𝓝 x, f y = 0) := by
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact ⟨fun _ ↦ 0, 1, one_pos, fun _ ↦ ⟨le_rfl, zero_le_one⟩,
      fun _ _ ↦ by simp, by simp, fun _ _ ↦ Eventually.of_forall fun _ ↦ rfl⟩
  obtain ⟨r, hr, he⟩ := hs.exists_thickening_subset_open ht.isOpen_compl hd.subset_compl_right
  let k := 3 / r
  have hk : 0 < k := by unfold k; positivity
  let u : X → ℝ := fun x ↦ 2 - k * infDist x S
  let f : X → ℝ := fun x ↦ max 0 (min 1 (u x))
  have hc : Continuous u :=
    continuous_const.sub (continuous_const.mul (continuous_infDist_pt S))
  have hl (x y : X) : f x ≤ f y + k * dist x y := by
    apply clip_le (mul_nonneg hk.le dist_nonneg)
    have hu := mul_le_mul_of_nonneg_left
      (infDist_le_infDist_add_dist (s := S) (x := y) (y := x)) hk.le
    rw [dist_comm y x, mul_add] at hu
    unfold u
    linarith
  refine ⟨f, k, hk, fun _ ↦ ⟨le_max_left .., max_le zero_le_one (min_le_left ..)⟩,
    fun x y ↦ ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · rw [abs_le]
    have hy := hl y x
    rw [dist_comm] at hy
    constructor <;> linarith [hl x y]
  · have hu : 1 < u x := by
      norm_num [u, infDist_zero_of_mem hx]
    filter_upwards [hc.continuousAt.eventually (lt_mem_nhds hu)] with y hy
    exact (congrArg (max (0 : ℝ)) (min_eq_left (le_of_lt hy))).trans (max_eq_right zero_le_one)
  have hv : r ≤ infDist x S := le_of_not_gt fun h ↦
    he ((mem_thickening_iff_infDist_lt hn).mpr h) hx
  have hu : u x < 0 := by
    have hkr : k * r = 3 := div_mul_cancel₀ _ hr.ne'
    unfold u
    linarith [mul_le_mul_of_nonneg_left hv hk.le]
  filter_upwards [hc.continuousAt.eventually (gt_mem_nhds hu)] with y hy
  exact max_eq_left ((min_le_right ..).trans (le_of_lt hy))

/-- Real coordinate increment from the sign. -/
def stepSign (d : Bool) : ℝ := if d then 1 else -1

theorem signed_cutoff {b : X → Bool}
    (hs : IsCompact S) (ht : IsClosed T) (hd : Disjoint S T)
    (hb : ∀ x ∈ S, ∀ᶠ y in 𝓝 x, y ∈ S → b y = b x) :
    ∃ (f : X → ℝ) (k : ℝ), 0 < k ∧ (∀ x, |f x| ≤ 1) ∧
      (∀ x y, |f x - f y| ≤ k * dist x y) ∧
      (∀ x ∈ S, ∀ᶠ y in 𝓝 x, f y = stepSign (b x)) ∧
      (∀ x ∈ T, ∀ᶠ y in 𝓝 x, f y = 0) := by
  let V := fun d ↦ {x ∈ S | b x = d}
  have hv (d : Bool) : IsCompact (V d) :=
    hs.of_isClosed_subset (by
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro x hx
      by_cases hx' : x ∈ S
      · filter_upwards [hb x hx'] with y hy
        exact fun he ↦ hx ⟨hx', (hy he.1).symm.trans he.2⟩
      filter_upwards [hs.isClosed.isOpen_compl.mem_nhds hx'] with y hy
      exact fun he ↦ hy he.1) (fun _ hx ↦ hx.1)
  have he (d : Bool) : Disjoint (V d) (V (!d) ∪ T) := by
    rw [disjoint_left]
    rintro x ⟨hx, he⟩ (hn | hn)
    · have h' := hn.2
      rw [he] at h'
      cases d <;> contradiction
    exact disjoint_left.mp hd hx hn
  obtain ⟨f, k, hk, hf, hl, hu, he'⟩ :=
    cutoff (hv true) ((hv false).isClosed.union ht) (he true)
  obtain ⟨g, l, hl', hg, hm, hv', he''⟩ :=
    cutoff (hv false) ((hv true).isClosed.union ht) (he false)
  refine ⟨fun x ↦ f x - g x, k + l, add_pos hk hl', fun x ↦ ?_, fun x y ↦ ?_,
    fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · rw [abs_le]
    constructor <;> linarith [(hf x).1, (hf x).2, (hg x).1, (hg x).2]
  · rw [abs_le, add_mul]
    obtain ⟨h₁, h₂⟩ := abs_le.mp (hl x y)
    obtain ⟨h₃, h₄⟩ := abs_le.mp (hm x y)
    constructor <;> linarith
  · cases hd : b x
    · filter_upwards [he' x (Or.inl ⟨hx, hd⟩), hv' x ⟨hx, hd⟩] with y hy hz
      simp [hy, hz, stepSign]
    filter_upwards [he'' x (Or.inl ⟨hx, hd⟩), hu x ⟨hx, hd⟩] with y hy hz
    simp [hy, hz, stepSign]
  filter_upwards [he' x (Or.inr hx), he'' x (Or.inr hx)] with y hy hz
  rw [hy, hz, sub_zero]

end TopologyByExample.FixedPointIndex.Cubical
