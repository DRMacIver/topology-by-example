/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.Uniform

/-!
# A complete totally `d`-disconnected space with no proximal selector

Problem TBE-OP-4281 (C. Costantini and V. Gutev, Question 1 of *Recognizing special metrics by
topological properties of the "metric"-proximal hyperspace*, Tsukuba J. Math. 26 (2002), in the
case without strong zero-dimensionality) asks whether `ℱ(X)` has a `τ_{Δ(d)}`-continuous
selection whenever `X` is completely metrizable and `(X, d)` is totally `d`-disconnected. It does
not always. Consider the convergent real sequences whose `n`-th term belongs to the lattice
`(n+1)⁻¹ ℤ`, with the supremum metric; this is a closed subgroup of `C(ℕ∞, ℝ)`, hence complete.
Two distinct points differ in some coordinate `n`, and the set where that coordinate takes a
given value has distance at least `1 / (n + 1)` from its complement. Limit evaluation maps the
space onto `ℝ`; its fibers move continuously (even in the Hausdorff metric) with the limit, so a
proximal selection would give a continuous section `ℝ → X`, whose two values at `0` and `1` a
`d`-clopen set would separate, contradicting connectedness of `ℝ`.

The strongly zero-dimensional case of the question (TBE-OP-4282) is not addressed here.

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

noncomputable section

open Set Filter Topology TopologicalSpace
open scoped OnePoint
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4281

private abbrev Seq := C(OnePoint ℕ, ℝ)

private def scale (n : ℕ) : ℝ := n + 1

private theorem scale_pos (n : ℕ) : 0 < scale n := by unfold scale; positivity

private def grid : AddSubgroup Seq where
  carrier := {f | ∀ n : ℕ, scale n * f n ∈ range ((↑) : ℤ → ℝ)}
  zero_mem' n := ⟨0, by simp⟩
  add_mem' {f g} hf hg n := by
    obtain ⟨k, hk⟩ := hf n
    obtain ⟨l, hl⟩ := hg n
    exact ⟨k + l, by simp [hk, hl, mul_add]⟩
  neg_mem' {f} hf n := by
    obtain ⟨k, hk⟩ := hf n
    exact ⟨-k, by simp [hk]⟩

private abbrev X := ↥grid

private theorem closed_grid : IsClosed (grid : Set Seq) := by
  change IsClosed {f : Seq | ∀ n : ℕ, scale n * f n ∈ range ((↑) : ℤ → ℝ)}
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ Real.isClosed_range_intCast.preimage
    (continuous_const.mul (continuous_eval_const (n : OnePoint ℕ)))

private def value (x : X) : ℝ := x.val ∞

private theorem continuous_value : Continuous value :=
  (continuous_eval_const (∞ : OnePoint ℕ)).comp continuous_subtypeVal

private theorem exists_coord_ne {x y : X} (hne : x ≠ y) : ∃ n : ℕ, x.val n ≠ y.val n := by
  by_contra! h
  apply hne
  apply Subtype.ext
  apply ContinuousMap.ext
  exact congr_fun (OnePoint.denseRange_coe.equalizer x.val.continuous y.val.continuous (funext h))

private theorem coord_gap (x y : X) (n : ℕ) (h : x.val n ≠ y.val n) :
    1 / scale n ≤ dist x y := by
  obtain ⟨i, hi⟩ := x.property n
  obtain ⟨j, hj⟩ := y.property n
  have hij : i ≠ j := by
    intro e
    apply h
    exact mul_left_cancel₀ (scale_pos n).ne' (hi.symm.trans (e ▸ hj))
  have habs : (1 : ℤ) ≤ |i - j| := by
    have := abs_pos.mpr (sub_ne_zero.mpr hij)
    omega
  have hreal : (1 : ℝ) ≤ |(i : ℝ) - (j : ℝ)| := by exact_mod_cast habs
  rw [hi, hj, ← mul_sub, abs_mul, abs_of_pos (scale_pos n)] at hreal
  exact ((div_le_iff₀ (scale_pos n)).mpr (by simpa [Real.dist_eq, mul_comm] using hreal)).trans
    (ContinuousMap.dist_apply_le_dist (n : OnePoint ℕ) (f := x.val) (g := y.val))

private theorem separated : IsTotallyDDisconnected X := by
  intro x y hxy
  obtain ⟨n, hn⟩ := exists_coord_ne hxy
  let A := {z : X | z.val n = x.val n}
  refine ⟨A, ⟨1 / scale n, one_div_pos.mpr (scale_pos n), ?_⟩, rfl, Ne.symm hn⟩
  intro a ha b hb
  exact coord_gap a b n (fun e ↦ hb (e.symm.trans ha))

private def approx (t : ℝ) (n : ℕ) : ℝ := ⌊scale n * t⌋₊ / scale n

private theorem approx_bounds {t : ℝ} (ht : 0 ≤ t) (n : ℕ) :
    0 ≤ approx t n ∧ approx t n ≤ t ∧ t - 1 / scale n ≤ approx t n := by
  have hp := scale_pos n
  refine ⟨div_nonneg (Nat.cast_nonneg _) hp.le, (div_le_iff₀ hp).mpr ?_,
    (le_div_iff₀ hp).mpr ?_⟩
  · simpa only [mul_comm t] using Nat.floor_le (mul_nonneg hp.le ht)
  · have h := Nat.lt_floor_add_one (scale n * t)
    rw [sub_mul, div_mul_cancel₀ _ hp.ne']
    linarith [mul_comm t (scale n)]

private theorem approx_tendsto {t : ℝ} (ht : 0 ≤ t) : Tendsto (approx t) atTop (𝓝 t) := by
  have hlo : Tendsto (fun n ↦ t - 1 / scale n) atTop (𝓝 t) := by
    simpa [scale] using (tendsto_const_nhds (x := t)).sub
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le hlo tendsto_const_nhds
    (fun n ↦ (approx_bounds ht n).2.2) (fun n ↦ (approx_bounds ht n).2.1)

private theorem nonneg_lift {t : ℝ} (ht : 0 ≤ t) : ∃ x : X, value x = t ∧ ‖x.val‖ ≤ t := by
  let f := OnePoint.continuousMapMkNat (approx t) t (approx_tendsto ht)
  have hf : f ∈ grid := by
    intro n
    refine ⟨Int.ofNat ⌊scale n * t⌋₊, ?_⟩
    change _ = scale n * approx t n
    rw [approx, mul_comm (scale n) (_ / _), div_mul_cancel₀ _ (scale_pos n).ne']
    simp
  refine ⟨⟨f, hf⟩, rfl, (ContinuousMap.norm_le _ ht).mpr ?_⟩
  intro p
  induction p using OnePoint.rec with
  | infty => exact (abs_of_nonneg ht).le
  | coe n =>
    change |approx t n| ≤ t
    rw [abs_of_nonneg (approx_bounds ht n).1]
    exact (approx_bounds ht n).2.1

private theorem exists_lift (t : ℝ) : ∃ x : X, value x = t ∧ ‖x.val‖ ≤ |t| := by
  rcases le_or_gt 0 t with ht | ht
  · simpa only [abs_of_nonneg ht] using nonneg_lift ht
  · obtain ⟨x, hx, hn⟩ := nonneg_lift (neg_nonneg.mpr ht.le)
    refine ⟨-x, ?_, ?_⟩
    · change -value x = t
      rw [hx, neg_neg]
    · simpa only [AddSubgroup.coe_neg, norm_neg, abs_of_neg ht] using hn

private def fiber (t : ℝ) : VietorisHyperspace X :=
  ⟨{x | value x = t}, isClosed_eq continuous_value continuous_const,
    (exists_lift t).imp fun _ h ↦ h.1⟩

private theorem move {s : ℝ} (x : X) (hx : x ∈ (fiber s).val) (t : ℝ) :
    ∃ y ∈ (fiber t).val, dist y x ≤ dist t s := by
  obtain ⟨z, hz, hn⟩ := exists_lift (t - s)
  refine ⟨z + x, ?_, ?_⟩
  · change value z + value x = t
    change value x = s at hx
    rw [hz, hx, sub_add_cancel]
  · change dist (z.val + x.val) x.val ≤ _
    simpa only [dist_add_self_left, Real.dist_eq] using hn

private theorem continuous_fiber :
    @Continuous ℝ (VietorisHyperspace X) _ (proximalHyperTopology X) fiber := by
  apply continuous_generateFrom_iff.mpr
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, _, rfl⟩)
  · apply Metric.isOpen_iff.mpr
    rintro s ⟨x, hx, hxU⟩
    obtain ⟨ε, he, hball⟩ := Metric.isOpen_iff.mp hU x hxU
    refine ⟨ε, he, fun t ht ↦ ?_⟩
    obtain ⟨y, hy, hd⟩ := move x hx t
    exact ⟨y, hy, hball (hd.trans_lt ht)⟩
  · apply Metric.isOpen_iff.mpr
    rintro s ⟨ε, he, hs⟩
    refine ⟨ε / 2, half_pos he, fun t ht ↦ ⟨ε / 2, half_pos he, ?_⟩⟩
    intro y hy b hb
    obtain ⟨x, hx, hd⟩ := move y hy s
    have h := hs x hx b hb
    have htri := dist_triangle x y b
    rw [dist_comm s t] at hd
    change dist t s < ε / 2 at ht
    linarith

private theorem clopen_of_gap {A : Set X} (h : IsMetricDClopen A) : IsClopen A := by
  obtain ⟨r, hr, h⟩ := h
  constructor
  · apply isOpen_compl_iff.mp (Metric.isOpen_iff.mpr ?_)
    exact fun x hx ↦ ⟨r, hr, fun y hy hyA ↦ (h y hyA x hx).not_gt hy⟩
  · apply Metric.isOpen_iff.mpr
    intro x hx
    refine ⟨r, hr, fun y hy ↦ ?_⟩
    by_contra hn
    exact (h x hx y hn).not_gt (by rwa [dist_comm])

/-- The limit fibers in the complete group of grid-valued sequences rule out a proximal selector. -/
theorem disproved : ¬ CostantiniGutevCompleteMetricTotallyDDisconnectedProximalSelection := by
  intro hp
  let : CompleteSpace X := closed_grid.completeSpace_coe
  obtain ⟨s, hs, hmem⟩ := hp X inferInstance separated
  let f : ℝ → X := s ∘ fiber
  have hf : Continuous f := @Continuous.comp _ _ _ _ (proximalHyperTopology X) _ _ _ hs
    continuous_fiber
  have hval (t : ℝ) : value (f t) = t := hmem (fiber t)
  have hne : f 0 ≠ f 1 := by
    intro e
    exact zero_ne_one ((hval 0).symm.trans ((congrArg value e).trans (hval 1)))
  obtain ⟨A, hA, h₀, h₁⟩ := separated _ _ hne
  have heq := ((clopen_of_gap hA).preimage hf).eq_univ ⟨0, h₀⟩
  exact h₁ (show 1 ∈ f ⁻¹' A from heq ▸ mem_univ _)

end TopologyByExample.OpenProblems.Solutions.TbeOp4281
