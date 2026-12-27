/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Dynamics.FixedPoints.Basic
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.Equicontinuity
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.MetricSpace.Pseudo.Constructions

/-!
# Equicontinuity at a repelling marked point

A marked point fixed by one member of a family and repelling in
a uniform neighbourhood must remain fixed if the whole sequence of
marked orbits is equicontinuous at that parameter. This is a useful
obstruction to normality of dynamical families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Metric Topology

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {P : Type*} [TopologicalSpace P]

/-- Two orbits remaining in the same bounded region of expansion coincide. -/
theorem eq_of_dist_bounded_of_expansion {f : X → X} {x y : X} {q M : ℝ}
    (hq : 1 < q) (hb : ∀ n : ℕ, dist (f^[n] x) (f^[n] y) ≤ M)
    (he : ∀ n : ℕ, q * dist (f^[n] x) (f^[n] y) ≤ dist (f (f^[n] x)) (f (f^[n] y))) :
    x = y := by
  by_contra h
  have hd := dist_pos.mpr h
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (M / dist x y) hq
  have hl (k : ℕ) : q ^ k * dist x y ≤ dist (f^[k] x) (f^[k] y) := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ', mul_assoc, iterate_succ_apply', iterate_succ_apply']
      exact (mul_le_mul_of_nonneg_left ih (zero_le_one.trans hq.le)).trans (he k)
  exact ((div_lt_iff₀ hd).mp hn).not_ge ((hl n).trans (hb n))

/-- Equicontinuity of a marked orbit forces persistence of a fixed
point at which the family expands uniformly. -/
theorem eventually_fixed_of_equicontinuousAt {F : P → X → X} {x : P → X} {a : P} {q : ℝ}
    (hq : 1 < q) (hx : IsFixedPt (F a) (x a))
    (he : ∀ᶠ t : P × X × X in 𝓝 (a, x a, x a),
      q * dist t.2.1 t.2.2 ≤ dist (F t.1 t.2.1) (F t.1 t.2.2))
    (hc : EquicontinuousAt (fun n : ℕ ↦ fun b ↦ (F b)^[n] (x b)) a) :
    ∀ᶠ b in 𝓝 a, IsFixedPt (F b) (x b) := by
  obtain ⟨U, hu, V, hv, hUV⟩ := mem_nhds_prod_iff.mp he
  obtain ⟨S, hs, T, ht, hst⟩ := mem_nhds_prod_iff.mp hv
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp (inter_mem hs ht)
  filter_upwards [hu, Metric.equicontinuousAt_iff_right.mp hc r hr] with b hb h
  have hi (n : ℕ) : (F b)^[n] (x b) ∈ ball (x a) r := by
    rw [mem_ball, dist_comm]
    simpa only [iterate_fixed hx.eq] using h n
  refine eq_of_dist_bounded_of_expansion (f := F b) (M := r + r) hq ?_ ?_
  · intro n
    apply (dist_triangle _ (x a) _).trans
    rw [dist_comm (x a)]
    exact add_le_add (mem_ball.mp (hi (n + 1))).le (mem_ball.mp (hi n)).le
  intro n
  exact hUV (show (b, (F b)^[n + 1] (x b), (F b)^[n] (x b)) ∈ U ×ˢ V from
    ⟨hb, hst ⟨(hsub (hi (n + 1))).1, (hsub (hi n)).2⟩⟩)

end TopologyByExample
