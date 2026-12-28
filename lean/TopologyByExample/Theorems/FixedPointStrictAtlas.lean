/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointAtlas
public import TopologyByExample.Theorems.FixedPointDirection
import Mathlib.Analysis.Normed.Module.HahnBanach

/-!
# Small isotopies from small maps in a differentiable atlas

Measure motion at a point by a norming functional of a displacement in a reference
chart. The two-point estimates ensure that this functional increases strictly on
every nearby step, including steps taken in other charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex

open scoped unitInterval

variable {X E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
variable [MetricSpace X] [CompactSpace X] [Nonempty X] {e : X → OpenPartialHomeomorph X E}

/-- In a strictly differentiable atlas, arbitrarily small fixed-point-free maps
give arbitrarily small isotopies moving every point at each positive time. -/
theorem StrictAtlas.isotopy (h : StrictAtlas e)
    (hm : ∀ δ : ℝ, 0 < δ → ∃ f : X → X, Continuous f ∧ ∀ x, f x ≠ x ∧ dist (f x) x < δ)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ t : I, t ≠ 0 → ∀ x, H.map t x ≠ x := by
  obtain ⟨k, hk, he⟩ := h.local_estimates
  choose U hU hs hA using he
  obtain ⟨δ, hδ, hd⟩ := lebesgue_number_lemma_of_metric (isCompact_univ (X := X))
    (fun x ↦ isOpen_interior (s := U x))
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hU x)⟩)
  obtain ⟨f, hf, hm⟩ := hm δ hδ
  have hn (y : X) : ∃ i, U i ∈ 𝓝 y ∧ U i ∈ 𝓝 (f y) := by
    obtain ⟨i, hi⟩ := hd y (mem_univ y)
    refine ⟨i, mem_interior_iff_mem_nhds.mp (hi (mem_ball_self hδ)), ?_⟩
    exact mem_interior_iff_mem_nhds.mp (hi (mem_ball.mpr (hm y).2))
  let v (b : X) := e (k b) (f b) - e (k b) b
  have hv (b : X) : v b ≠ 0 := by
    obtain ⟨i, hb, hfb⟩ := hn b
    have hi := (hA i b (mem_of_mem_nhds hb)).1
    exact sub_ne_zero.mpr fun heq ↦ (hm b).1
      ((e (k b)).injOn (hi (mem_of_mem_nhds hfb)) (hk b) heq)
  refine small_isotopy_of_directions (e ∘ k) v hk hv (fun y ↦ ?_) hε
  obtain ⟨i, hy, hfy⟩ := hn y
  let w (b : X) := e i (f b) - e i b
  have hw : 0 < ‖w y‖ := norm_pos_iff.mpr (sub_ne_zero.mpr fun heq ↦ (hm y).1
    ((e i).injOn (hs i (mem_of_mem_nhds hfy)) (hs i (mem_of_mem_nhds hy)) heq))
  obtain ⟨L, hl, hL⟩ := exists_dual_vector ℝ (w y) hw.ne'
  have hc : ContinuousAt w y :=
    ((e i).continuousAt (hs i (mem_of_mem_nhds hfy)) |>.comp hf.continuousAt).sub
      ((e i).continuousAt (hs i (mem_of_mem_nhds hy)))
  have htest : ∀ᶠ b in 𝓝 y, ‖w b‖ / 2 < L (w b) :=
    (hc.norm.div_const 2).eventually_lt (L.continuous.continuousAt.comp hc)
      (by change ‖w y‖ / 2 < L (w y); rw [hL]; exact half_lt_self hw)
  let S := {b | b ∈ U i ∧ f b ∈ U i ∧ ‖w b‖ / 2 < L (w b)}
  have hS : S ∈ 𝓝 y := inter_mem hy (inter_mem (hf.continuousAt hfy) htest)
  refine ⟨S, hS, fun z ↦ L (e i z), fun b hb z hz z' hz' a ha hd ↦ ?_⟩
  obtain ⟨-, A, he⟩ := hA i b hb.1
  rw [← sub_pos, ← map_sub]
  refine secant_increase L hl (w b) _ (A (v b)) hb.2.2 ha
    (he b hb.1 (f b) hb.2.1) ?_
  have he' := he z hz.1 z' hz'.1
  change e (k b) z' - e (k b) z = a • v b at hd
  rwa [hd, map_smul] at he'

end TopologyByExample.FixedPointIndex
