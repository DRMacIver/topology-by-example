/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Tactic.Linarith

/-!
# Splitting intervals with close endpoint images

For any map with separable metric range, split each interval into two
ordered subintervals so that the endpoint images are at most a quarter
of the preceding distance budget apart. No continuity of the map is
required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.Banach.Staircase

variable {B : Type*} [MetricSpace B] {v : ℝ → B}

/-- Endpoints of some nondegenerate subinterval have arbitrarily close images. -/
theorem exists_close (hv : IsSeparable (range v)) {a b ε : ℝ} (hab : a < b) (hε : 0 < ε) :
    ∃ s t, a < s ∧ s < t ∧ t < b ∧ dist (v s) (v t) ≤ ε := by
  obtain ⟨d, hd, h⟩ := hv
  have := hd.to_subtype
  have hchoice (x : Ioo a b) : ∃ y : d, dist (v x) y.val < ε / 2 := by
    obtain ⟨y, hy, he⟩ := Metric.mem_closure_iff.mp (h (mem_range_self x.val)) _ (half_pos hε)
    exact ⟨⟨y, hy⟩, he⟩
  choose f hf using hchoice
  have hn : ¬Function.Injective f := fun hi ↦ hab.not_ge
    (Cardinal.Real.Ioo_countable_iff.mp (countable_coe_iff.mp hi.countable))
  rw [Function.Injective] at hn
  push Not at hn
  obtain ⟨x, y, he, hne⟩ := hn
  have hxy : dist (v x) (v y) ≤ ε := by
    have hx := hf x
    rw [he] at hx
    exact (dist_triangle_right _ _ _).trans
      ((add_lt_add hx (hf y)).le.trans_eq (add_halves _))
  rcases lt_or_gt_of_ne (Subtype.val_injective.ne hne) with hlt | hgt
  · exact ⟨x, y, x.property.1, hlt, y.property.2, hxy⟩
  · exact ⟨y, x, y.property.1, hgt, x.property.2, (dist_comm _ _).trans_le hxy⟩

/-- An interval with a positive upper bound on the endpoint image distance. -/
structure Cell (v : ℝ → B) where
  /-- Lower endpoint. -/
  a : ℝ
  /-- Upper endpoint. -/
  b : ℝ
  /-- Nondegeneracy. -/
  lt : a < b
  /-- Distance bound. -/
  bound : ℝ
  /-- The bound is positive. -/
  pos : 0 < bound
  /-- Endpoint control. -/
  close : dist (v a) (v b) ≤ bound

namespace Cell

/-- Each interval contains two ordered subintervals with quarter the distance bound. -/
theorem exists_split (h : IsSeparable (range v)) (J : Cell v) :
    ∃ L R : Cell v, J.a < L.a ∧ L.b < R.a ∧ R.b < J.b ∧
      L.bound = J.bound / 4 ∧ R.bound = J.bound / 4 := by
  obtain ⟨m, hm, hm'⟩ := exists_between J.lt
  have hδ := div_pos J.pos (by norm_num : (0 : ℝ) < 4)
  obtain ⟨a, b, ha, hb, hc, hd⟩ := exists_close h hm hδ
  obtain ⟨x, y, hx, hy, hz, hw⟩ := exists_close h hm' hδ
  exact ⟨⟨a, b, hb, _, hδ, hd⟩, ⟨x, y, hy, _, hδ, hw⟩, ha, hc.trans hx, hz, rfl, rfl⟩

/-- The lower child interval. -/
def left (h : IsSeparable (range v)) (J : Cell v) := (exists_split h J).choose

/-- The upper child interval. -/
def right (h : IsSeparable (range v)) (J : Cell v) :=
  (exists_split h J).choose_spec.choose

/-- The two child intervals are disjoint inside the parent. -/
theorem split_spec (h : IsSeparable (range v)) (J : Cell v) :
    J.a < (J.left h).a ∧ (J.left h).b < (J.right h).a ∧ (J.right h).b < J.b ∧
      (J.left h).bound = J.bound / 4 ∧ (J.right h).bound = J.bound / 4 :=
  (exists_split h J).choose_spec.choose_spec

end Cell

end TopologyByExample.Banach.Staircase
