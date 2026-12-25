/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Topology.Connected.PathConnected
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic

/-!
# Plane sets with oscillating parts

For a continuous function `d ≥ 0` let `G d` be the set of the points `(x, y)` of the square
`[-1, 1]²` with `y = sin (1 / d x)` if `d x ≠ 0`. It is compact, and a path in `G d` which starts
over a zero of `d` stays over the zeros of `d`.

We use two cases. For `d x = |x|` we obtain a segment with a ray on each side (`Two rays`), and for
`d x = 1 - |x|` a line with a segment at each end (`Two bars`). It is shown that there is no
continuous surjection from the square of one of these continua to the other.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.SquareSurjections

/-- The points of the square `[-1, 1]²` with `y = sin (1 / d x)` if `d x ≠ 0`. -/
@[expose] public def G (d : ℝ → ℝ) : Set (ℝ × ℝ) :=
  {p | p.1 ∈ Icc (-1 : ℝ) 1 ∧ p.2 ∈ Icc (-1 : ℝ) 1 ∧ (d p.1 ≠ 0 → p.2 = Real.sin (1 / d p.1))}

variable {d : ℝ → ℝ}

public theorem isCompact_G (hd : Continuous d) : IsCompact (G d) := by
  have hsub : G d ⊆ Icc (-1 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1 := fun p hp ↦ ⟨hp.1, hp.2.1⟩
  refine (isCompact_Icc.prod isCompact_Icc).of_isClosed_subset ?_ hsub
  suffices h : IsClosed {p : ℝ × ℝ | d p.1 ≠ 0 → p.2 = Real.sin (1 / d p.1)} from
    (isClosed_Icc.preimage continuous_fst).inter ((isClosed_Icc.preimage continuous_snd).inter h)
  rw [← isOpen_compl_iff]
  refine isOpen_iff_mem_nhds.2 fun p hp ↦ ?_
  obtain ⟨h1, h2⟩ : d p.1 ≠ 0 ∧ p.2 ≠ Real.sin (1 / d p.1) := by
    have : ¬ (d p.1 ≠ 0 → p.2 = Real.sin (1 / d p.1)) := hp
    push Not at this
    exact this
  have hc : ContinuousAt (fun p : ℝ × ℝ ↦ Real.sin (1 / d p.1)) p :=
    Real.continuous_sin.continuousAt.comp
      (ContinuousAt.div continuousAt_const (by fun_prop) h1)
  filter_upwards [(hd.comp continuous_fst).continuousAt.eventually_ne h1,
    (continuousAt_snd.sub hc).eventually_ne (sub_ne_zero.2 h2)] with q hq hq' H
  exact hq' (sub_eq_zero.2 (H hq))

/-- The point of `G d` over `x` with ordinate `sin (1 / d x)`. -/
public theorem mem_G {x : ℝ} (hx : x ∈ Icc (-1 : ℝ) 1) :
    (x, Real.sin (1 / d x)) ∈ G d :=
  ⟨hx, ⟨Real.neg_one_le_sin _, Real.sin_le_one _⟩, fun _ ↦ rfl⟩

private theorem exists_time {c a : ℝ} (hc : 0 < c) :
    ∃ w : ℝ, 0 < w ∧ w ≤ c ∧ Real.sin (1 / w) = Real.sin a := by
  obtain ⟨n, hn⟩ := exists_nat_gt ((1 / c + |a|) / (2 * Real.pi))
  have hpi := Real.pi_pos
  rw [div_lt_iff₀ (by positivity)] at hn
  have h1 : 1 / c < a + n * (2 * Real.pi) := by linarith [neg_abs_le a]
  have h2 : 0 < 1 / c := by positivity
  refine ⟨1 / (a + n * (2 * Real.pi)), by have := h2.trans h1; positivity, ?_, ?_⟩
  · rw [div_le_comm₀ (h2.trans h1) hc]
    exact h1.le
  · rw [one_div_one_div, Real.sin_add_nat_mul_two_pi]

/-- A path in `G d` which starts over a zero of `d` stays over the zeros. -/
private theorem path_stays {u v : unitInterval → ℝ} (hu : Continuous u) (hv : Continuous v)
    (hu0 : ∀ t, 0 ≤ u t) (huv : ∀ t, u t ≠ 0 → v t = Real.sin (1 / u t)) (h0 : u 0 = 0)
    (b : unitInterval) : u b = 0 := by
  by_contra hb
  have hZ : IsCompact ({t | u t = 0} ∩ Iic b) :=
    ((isClosed_eq hu continuous_const).inter isClosed_Iic).isCompact
  obtain ⟨s, ⟨hs, hsb⟩, hmax⟩ := hZ.exists_isGreatest ⟨0, h0, unitInterval.nonneg'⟩
  have hs : u s = 0 := hs
  have hsb : s < b := lt_of_le_of_ne hsb fun h ↦ hb (h ▸ hs)
  -- a neighbourhood of `s` in which `v` varies little
  have hnear : ∀ᶠ t in 𝓝 s, dist (v t) (v s) < 1 := Metric.tendsto_nhds.1 hv.continuousAt 1 one_pos
  obtain ⟨c, hsc, hc⟩ := exists_Ico_subset_of_mem_nhds hnear ⟨b, hsb⟩
  have hne : Nonempty (Ioo s (min b c)) := ⟨⟨_, (exists_between (lt_min hsb hsc)).choose_spec⟩⟩
  obtain ⟨m, hsm, hm⟩ := hne
  have hum : 0 < u m := lt_of_le_of_ne (hu0 m) fun h ↦
    (hmax ⟨h.symm, (lt_min_iff.1 hm).1.le⟩).not_gt hsm
  have key (a : ℝ) : |Real.sin a - v s| < 1 := by
    obtain ⟨w, hw, hwm, hwa⟩ := exists_time (a := a) hum
    obtain ⟨t, ht, htw⟩ := intermediate_value_Icc hsm.le hu.continuousOn
      (show w ∈ Icc (u s) (u m) from ⟨by rw [hs]; exact hw.le, hwm⟩)
    have h1 := hc ⟨ht.1, ht.2.trans_lt (lt_min_iff.1 hm).2⟩
    have h2 : dist (v t) (v s) < 1 := h1
    rwa [huv t (by rw [htw]; exact hw.ne'), htw, hwa, Real.dist_eq] at h2
  have h1 := key (Real.pi / 2)
  have h2 := key (-(Real.pi / 2))
  rw [Real.sin_neg, Real.sin_pi_div_two] at h2
  rw [Real.sin_pi_div_two] at h1
  rw [abs_lt] at h1 h2
  linarith

/-- A path connected subset of `G d` with a point over a zero of `d` lies over the zeros. -/
public theorem zero_of_isPathConnected {S : Set (G d)} (hS : IsPathConnected S) (hd : Continuous d)
    (hd0 : ∀ x ∈ Icc (-1 : ℝ) 1, 0 ≤ d x) {p q : G d} (hp : p ∈ S) (hq : q ∈ S)
    (h : d p.val.1 = 0) : d q.val.1 = 0 := by
  obtain ⟨γ, -⟩ := hS.joinedIn p hp q hq
  have := path_stays (u := fun t ↦ d (γ t).val.1) (v := fun t ↦ (γ t).val.2) (by fun_prop)
    (by fun_prop) (fun t ↦ hd0 _ (γ t).property.1) (fun t ↦ (γ t).property.2.2)
    (by simpa using h) 1
  simpa using this

/-- If a set contains the oscillating curve `(z w, sin (1 / w))`, its closure contains the segment
over `z 0`. -/
public theorem mem_closure_G {S : Set (ℝ × ℝ)} {z : ℝ → ℝ} (hz : Continuous z)
    (hS : ∀ w ∈ Ioc (0 : ℝ) 1, (z w, Real.sin (1 / w)) ∈ S) {y : ℝ} (hy : y ∈ Icc (-1 : ℝ) 1) :
    (z 0, y) ∈ closure S := by
  refine Metric.mem_closure_iff.2 fun ε hε ↦ ?_
  obtain ⟨δ, hδ, H⟩ := Metric.continuousAt_iff.1 (hz.continuousAt (x := 0)) ε hε
  obtain ⟨w, hw, hwc, hwy⟩ := exists_time (a := Real.arcsin y) (lt_min (half_pos hδ) one_pos)
  refine ⟨_, hS w ⟨hw, hwc.trans (min_le_right _ _)⟩, ?_⟩
  rw [hwy, Real.sin_arcsin hy.1 hy.2, Prod.dist_eq, dist_self, max_eq_left dist_nonneg, dist_comm]
  refine H ?_
  rw [Real.dist_eq, sub_zero, abs_of_pos hw]
  linarith [hwc.trans (min_le_left _ _)]

end TopologyByExample.OpenProblems.Resolved.SquareSurjections
