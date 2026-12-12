/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Tuning
public import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Simultaneous crookedness by the Baire theorem

The role of the approximation sequence in P. Minc, *A hereditarily indecomposable
tree-like continuum without the fixed point property*, Theorem 2.13, can be
played by a Baire argument. The complete space is the uniform closure of
the bounded differences between the finite stages and the doubling map.
For each scale we adjust a finite stage to satisfy a stronger condition.
Stability of one fixed iterate then gives a whole neighbourhood of solutions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open Metric
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

namespace UniformAdjustment

/-- The lift associated to a bounded continuous correction of the doubling map. -/
def lift (b : ℝ →ᵇ ℝ) (x : ℝ) := 2 * x + b x

theorem continuous_lift (b : ℝ →ᵇ ℝ) : Continuous (lift b) :=
  (continuous_const.mul continuous_id).add b.continuous

theorem continuous_lift_at (x : ℝ) : Continuous (fun b => lift b x) :=
  continuous_const.add (BoundedContinuousFunction.lipschitz_eval_const x).continuous

theorem dist_lift (b c : ℝ →ᵇ ℝ) (x : ℝ) : dist (lift b x) (lift c x) ≤ dist b c := by
  rw [lift, lift, dist_add_left]
  exact BoundedContinuousFunction.dist_coe_le_dist x

theorem diam_bound {f g : ℝ → ℝ} {ε : ℝ} (he : 0 ≤ ε)
    (h : ∀ x, dist (f x) (g x) ≤ ε) {I : Set ℝ} (hb : Bornology.IsBounded (g '' I)) :
    diam (f '' I) ≤ diam (g '' I) + 2 * ε := by
  apply diam_le_of_forall_dist_le (add_nonneg diam_nonneg (by positivity))
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  have hd := dist_le_diam_of_mem hb (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  have ht := dist_triangle4 (f x) (g x) (g y) (f y)
  rw [dist_comm (g y)] at ht
  linarith [h x, h y]

theorem stable {f g : ℝ → ℝ} {μ δ : ℝ} (hδ : 0 < δ) (hg : Continuous g)
    (h : ∀ x, dist (f x) (g x) ≤ min (1 / 2) (δ / 4))
    (hf : Bends f (μ + 1) (δ / 2)) : Bends g μ δ := by
  intro I J hi hci hj hcj hne hd
  have he : 0 ≤ min (1 / 2 : ℝ) (δ / 4) := by positivity
  have hD : diam (f '' (I ∪ J)) ≤ μ + 1 := by
    apply (diam_bound he h (((hi.union hj).image hg).isBounded)).trans
    linarith [min_le_left (1 / 2 : ℝ) (δ / 4)]
  have aux (C D : Set ℝ) (hh : ∀ x ∈ f '' C, ∃ y ∈ f '' D, |x - y| ≤ δ / 2) :
      ∀ x ∈ g '' C, ∃ y ∈ g '' D, |x - y| ≤ δ := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨_, ⟨y, hy, rfl⟩, hxy⟩ := hh _ (mem_image_of_mem _ hx)
    refine ⟨g y, mem_image_of_mem _ hy, ?_⟩
    rw [← Real.dist_eq] at hxy ⊢
    have ht := dist_triangle4 (g x) (f x) (f y) (g y)
    rw [dist_comm (g x) (f x)] at ht
    linarith [h x, h y, min_le_right (1 / 2 : ℝ) (δ / 4)]
  exact (hf I J hi hci hj hcj hne hD).imp (aux I J) (aux J I)

theorem iterate_control {b : ℝ →ᵇ ℝ} (h : Stage (lift b)) (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    ∃ η > 0, ∀ c : ℝ →ᵇ ℝ, dist b c < η →
      ∀ x, dist ((lift b)^[n] x) ((lift c)^[n] x) ≤ ε := by
  obtain ⟨s, hs⟩ := h.lip
  induction n generalizing ε with
  | zero => exact ⟨1, one_pos, fun c _ x => by simp [hε.le]⟩
  | succ n ih =>
    have hp : 0 < (s : ℝ) + 1 := by positivity
    let δ : ℝ := ε / (s + 1)
    have hδ : 0 < δ := div_pos hε hp
    obtain ⟨η, hη, ha⟩ := ih δ hδ
    refine ⟨min η δ, lt_min hη hδ, fun c hc x => ?_⟩
    rw [iterate_succ_apply', iterate_succ_apply']
    apply (dist_triangle _ (lift b ((lift c)^[n] x)) _).trans
    have h₁ := (hs.dist_le_mul _ _).trans
      (mul_le_mul_of_nonneg_left (ha c (lt_min_iff.mp hc).1 x) s.property)
    have h₂ := (dist_lift b c ((lift c)^[n] x)).trans (lt_min_iff.mp hc).2.le
    have he : δ * (s + 1 : ℝ) = ε := div_mul_cancel₀ _ hp.ne'
    linarith

/-- The complete metric space of possible limits of corrections. -/
def corrections : Set (ℝ →ᵇ ℝ) := closure {b | Stage (lift b)}

instance : CompleteSpace corrections :=
  (isClosed_closure : IsClosed corrections).completeSpace_coe

theorem stage_zero : Stage (lift 0) := by
  have he : lift 0 = fun t => 2 * t := by ext; simp [lift]
  rw [he]
  have hd (x y : ℝ) : dist (2 * x) (2 * y) = 2 * dist x y := by
    rw [Real.dist_eq, ← mul_sub, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2), Real.dist_eq]
  refine ⟨⟨2, LipschitzWith.of_dist_le_mul fun x y => by simp [hd]⟩,
    fun x => by ring, fun k x => by ring, ?_⟩
  intro I hi _
  let J := (fun t => 2 * t) '' I
  have hb : Bornology.IsBounded J :=
    (hi.image (continuous_const.mul continuous_id)).isBounded
  have h : diam I ≤ diam J / 2 := by
    apply diam_le_of_forall_dist_le (div_nonneg diam_nonneg (by norm_num))
    intro x hx y hy
    have hh := dist_le_diam_of_mem hb (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
    change dist (2 * x) (2 * y) ≤ diam J at hh
    rw [hd] at hh
    linarith
  change _ ≤ diam J
  linarith [diam_nonneg (s := I)]

theorem limiting_expansion (b : corrections) (I : Set ℝ) (hi : IsCompact I)
    (hc : IsConnected I) : (3 / 2) * diam I ≤ diam (lift b.val '' I) := by
  apply le_of_forall_pos_le_add
  intro ε hε
  obtain ⟨c, hc', hd⟩ := Metric.mem_closure_iff.mp b.property (ε / 2) (by positivity)
  have h : Stage (lift c) := hc'
  apply (h.expands I hi hc).trans
  apply (diam_bound dist_nonneg (dist_lift c b.val)
    (hi.image (continuous_lift b.val)).isBounded).trans
  rw [dist_comm c]
  linarith

theorem limiting_odd (b : corrections) (t : ℝ) : lift b.val (-t) = -lift b.val t :=
  closure_minimal (s := {c | Stage (lift c)}) (fun _ h => h.odd t)
    (isClosed_eq (continuous_lift_at (-t)) (continuous_lift_at t).neg) b.property

theorem limiting_period (b : corrections) (k : ℤ) (t : ℝ) :
    lift b.val (2 * k + t) = 4 * k + lift b.val t :=
  closure_minimal (s := {c | Stage (lift c)}) (fun _ h => h.period k t)
    (isClosed_eq (continuous_lift_at (2 * k + t))
      (continuous_const.add (continuous_lift_at t))) b.property

theorem make_correction {f : ℝ → ℝ} (hf : Stage f) (b : ℝ →ᵇ ℝ) (η : ℝ)
    (hη : 0 < η) (h : ∀ x, |f x - lift b x| ≤ η) :
    ∃ c : ℝ →ᵇ ℝ, lift c = f ∧ dist c b ≤ η := by
  obtain ⟨s, hs⟩ := hf.lip
  let g : C(ℝ, ℝ) := ⟨fun x => f x - 2 * x,
    hs.continuous.sub (continuous_const.mul continuous_id)⟩
  have hg (x : ℝ) : dist (g x) (b x) ≤ η := by
    rw [Real.dist_eq]
    change |f x - 2 * x - b x| ≤ η
    rw [sub_sub]
    exact h x
  obtain ⟨m, hm⟩ := b.bounded
  have hgb (x y : ℝ) : dist (g x) (g y) ≤ η + m + η := by
    have ht := dist_triangle4 (g x) (b x) (b y) (g y)
    rw [dist_comm (b y)] at ht
    linarith [hg x, hg y, hm x y]
  refine ⟨BoundedContinuousFunction.mkOfBound g _ hgb, ?_,
    (BoundedContinuousFunction.dist_le hη.le).mpr hg⟩
  funext x
  change 2 * x + (f x - 2 * x) = f x
  ring

/-- The corrections whose lifts have a crooked iterate at the given scale. -/
def good (μ δ : ℝ) : Set corrections :=
  {b | ∃ n : ℕ, Bends ((lift b.val)^[n]) μ δ}

theorem dense_interior (h : Adjustment) (μ δ : ℝ) (hμ : 0 < μ) (hδ : 0 < δ) :
    Dense (interior (good μ δ)) := by
  rw [Metric.dense_iff]
  intro a r hr
  obtain ⟨b, hb, hb'⟩ := Metric.mem_closure_iff.mp a.property (r / 2) (by positivity)
  obtain ⟨f, n, hf, he, hf'⟩ := h _ hb (μ + 1) (δ / 2) (r / 2) (by positivity)
    (by positivity) (by positivity)
  obtain ⟨c, hc, hd⟩ := make_correction hf b (r / 2) (by positivity) he
  rw [← hc] at hf hf'
  let c' : corrections := ⟨c, subset_closure hf⟩
  refine ⟨c', ?_, ?_⟩
  · rw [mem_ball, Subtype.dist_eq]
    change dist c a.val < r
    rw [dist_comm]
    linarith [dist_triangle a.val b c, dist_comm b c]
  · rw [mem_interior_iff_mem_nhds, Metric.mem_nhds_iff]
    obtain ⟨η, hη, ha⟩ := iterate_control hf n (min (1 / 2) (δ / 4)) (by positivity)
    refine ⟨η, hη, fun d hd' => ⟨n, stable hδ ((continuous_lift d.val).iterate n)
      (ha d.val ?_) hf'⟩⟩
    rw [mem_ball, Subtype.dist_eq, dist_comm] at hd'
    exact hd'

theorem all_scales (h : Adjustment) :
    ∃ c : corrections, dist c.val 0 < 1 / 8 ∧
      ∀ μ δ : ℝ, 0 < μ → 0 < δ → c ∈ good μ δ := by
  have hd := dense_iInter_of_isOpen_nat (fun _ => isOpen_interior)
    (fun n : ℕ => dense_interior h (n + 1) (1 / (n + 1)) (by positivity) (by positivity))
  let b : corrections := ⟨0, subset_closure stage_zero⟩
  obtain ⟨c, hc, hc'⟩ := Metric.dense_iff.mp hd b (1 / 8) (by norm_num)
  refine ⟨c, hc, fun μ δ _ hδ => ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_gt (max μ (1 / δ))
  have hm : μ ≤ (n : ℝ) + 1 := by linarith [(max_lt_iff.mp hn).1]
  have he : 1 / (n + (1 : ℝ)) ≤ δ := by
    rw [div_le_iff₀ (by positivity)]
    linarith [(div_lt_iff₀ hδ).mp (max_lt_iff.mp hn).2]
  obtain ⟨k, hk⟩ := interior_subset (mem_iInter.mp hc' n)
  refine ⟨k, fun I J hi ci hj cj ov d => ?_⟩
  rcases hk I J hi ci hj cj ov (d.trans hm) with H | H
  · exact Or.inl fun x hx => (H x hx).imp fun _ h => ⟨h.1, h.2.trans he⟩
  · exact Or.inr fun x hx => (H x hx).imp fun _ h => ⟨h.1, h.2.trans he⟩

end UniformAdjustment

open UniformAdjustment in
/-- Arbitrarily small single-scale adjustments yield a single map with crooked
iterates at all scales while preserving expansion and both symmetries. -/
theorem makeScalar (h : Adjustment) : Nonempty Scalar := by
  obtain ⟨c, hc, hgood⟩ := all_scales h
  refine ⟨⟨lift c.val, continuous_lift _, limiting_odd c, limiting_period c,
    fun x => ?_, limiting_expansion c, hgood⟩⟩
  have hd := (dist_lift c.val 0 x).trans hc.le
  rw [Real.dist_eq] at hd
  simpa only [show lift 0 x = 2 * x by simp [lift]] using hd

end TopologyByExample.OpenProblems.Solutions.TbeOp0502
