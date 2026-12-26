/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Body
public import TopologyByExample.Theorems.Banach.Lifting
public import TopologyByExample.Theorems.Banach.Ray
import Mathlib.Tactic.Linarith

/-!
# Approximating the compact body by its lower graph

First lift an approximation of the identity into the open strip.
Move along a common ray until the height agrees with the convex function.
The displacement in the image is small since the operator compresses
that direction and the strip has bounded height.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.Banach.ConvexModel

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace E]
  {p : E → ℝ} {r : ℝ} {J : E →L[ℝ] F}

/-- Maps into the graph approximate the identity of the compact body. -/
theorem approximate_graph (hi : ¬ FiniteDimensional ℝ E) (hj : IsCompactOperator J)
    (hp : Continuous p) (hc : ConvexOn ℝ univ p) (hn : ∀ x, ‖x‖ ≤ p x) (hr : p 0 < r)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ f : body J p r → body J p r, Continuous f ∧
      (∀ x, f x ∈ range (graph J p r)) ∧ ∀ x, dist (f x) x < ε := by
  have hr' : 0 < 2 * r := mul_pos zero_lt_two ((norm_nonneg _).trans_lt ((hn 0).trans_lt hr))
  obtain ⟨v, hv, hv'⟩ := exists_small_image_unit hi hj (div_pos (half_pos hε) hr')
  obtain ⟨g, hg, hm⟩ := exists_approximate_lift (strip_open hp) (strip_convex hc) (lift J)
    (continuous_subtypeVal (p := (· ∈ body J p r))) (fun x ↦ x.property) continuous_const
    (fun _ ↦ half_pos hε)
  obtain ⟨a, ha, he⟩ := exists_continuous_ray hp hc hn hv hg.fst hg.snd
    (fun x ↦ (hm x).1.1)
  let w := fun x ↦ a x • v + (g x).1
  have hw : Continuous w := (ha.smul continuous_const).add hg.fst
  have hl (x) : p (w x) < r := (he x).2.trans_lt (hm x).1.2
  let f : body J p r → body J p r := fun x ↦ graph J p r ⟨w x, hl x⟩
  refine ⟨f, ((J.continuous.comp hw).prodMk (hp.comp hw)).subtype_mk _,
    fun x ↦ ⟨⟨w x, hl x⟩, rfl⟩, fun x ↦ ?_⟩
  have h₁ : dist (J (w x)) (J (g x).1) < ε / 2 := by
    unfold w
    rw [dist_eq_norm, map_add, add_sub_cancel_right, map_smul, norm_smul,
      Real.norm_eq_abs, abs_of_pos (he x).1.1]
    have hb : a x ≤ 2 * r := (he x).1.2.trans (by gcongr; exact (hm x).1.2.le)
    rw [mul_comm]
    exact (mul_le_mul_of_nonneg_left hb (norm_nonneg _)).trans_lt ((lt_div_iff₀ hr').mp hv')
  have h₂ : dist (f x).val (lift J (g x)) < ε / 2 := by
    change dist (J (w x), p (w x)) (J (g x).1, (g x).2) < _
    have hw' : p (w x) = (g x).2 := (he x).2
    rw [Prod.dist_eq, hw', dist_self]
    exact max_lt h₁ (half_pos hε)
  exact (dist_triangle (f x).val (lift J (g x)) x.val).trans_lt
    ((add_lt_add h₂ (hm x).2).trans_eq (add_halves ε))

/-- In particular, the graph is dense in the compact body. -/
theorem denseRange_graph (hi : ¬ FiniteDimensional ℝ E) (hj : IsCompactOperator J)
    (hp : Continuous p) (hc : ConvexOn ℝ univ p) (hn : ∀ x, ‖x‖ ≤ p x) (hr : p 0 < r) :
    DenseRange (graph J p r) := by
  intro x
  refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  obtain ⟨f, -, hm, he⟩ := approximate_graph hi hj hp hc hn hr hε
  exact ⟨f x, hm x, (dist_comm ..).trans_lt (he x)⟩

end TopologyByExample.Banach.ConvexModel
