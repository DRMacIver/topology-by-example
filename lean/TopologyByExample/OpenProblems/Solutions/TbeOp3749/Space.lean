/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.SineCurves

/-!
# The sine curve with its two extreme limit points

Let `G = {(t, sin t⁻¹) : 0 < t ≤ 1}` be the graph of `sin t⁻¹` over `(0, 1]`. This file defines
the subspace `X = G ∪ {(0, 1), (0, -1)}` of the plane and records its elementary features: every
point has nonnegative first coordinate, the points with first coordinate `0` are exactly the two
added points, and two distinct points with the same first coordinate both lie on the vertical
axis. It also records the two sequences `uₖ = (π / 2 + 2πk)⁻¹` and `vₖ = (3π / 2 + 2πk)⁻¹`, along
which the curve tends to `(0, 1)` and to `(0, -1)` respectively.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology Real

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3749

/-- The carrier `G ∪ {(0, 1), (0, -1)}` in the plane, `G` the graph of `sin t⁻¹` over `(0, 1]`. -/
noncomputable def carrier : Set (ℝ × ℝ) := insert (0, 1) (insert (0, -1) SineCurves.graph)

/-- The space `G ∪ {(0, 1), (0, -1)}`, a subspace of the plane. -/
abbrev Space : Type := ↥carrier

/-- The added point `(0, 1)`. -/
noncomputable def topPt : Space := ⟨(0, 1), mem_insert _ _⟩

/-- The added point `(0, -1)`. -/
noncomputable def botPt : Space := ⟨(0, -1), mem_insert_of_mem _ (mem_insert _ _)⟩

/-- The two added points are distinct. -/
theorem topPt_ne_botPt : topPt ≠ botPt := by
  intro h
  have := congrArg (fun p : Space ↦ p.val.2) h
  norm_num [topPt, botPt] at this

/-- Every point of the space has nonnegative first coordinate. -/
theorem fst_nonneg (p : Space) : 0 ≤ p.val.1 := by
  obtain ⟨p, hp⟩ := p
  rcases hp with rfl | rfl | hp
  · exact le_rfl
  · exact le_rfl
  · exact (SineCurves.of_mem_graph hp).1.1.le

/-- A point of the space with first coordinate `0` is one of the two added points. -/
theorem eq_top_or_bot_of_fst_eq_zero (p : Space) (h : p.val.1 = 0) : p = topPt ∨ p = botPt := by
  obtain ⟨p, hp⟩ := p
  rcases hp with rfl | rfl | hp
  · exact Or.inl rfl
  · exact Or.inr rfl
  · exact absurd h (SineCurves.of_mem_graph hp).1.1.ne'

/-- A point of the carrier with positive first coordinate lies on the graph. -/
theorem mem_graph_of_pos {p : ℝ × ℝ} (hp : p ∈ carrier) (h : 0 < p.1) : p ∈ SineCurves.graph := by
  rcases hp with rfl | rfl | hp
  · exact absurd h (lt_irrefl 0)
  · exact absurd h (lt_irrefl 0)
  · exact hp

/-- Two points of the space with the same positive first coordinate are equal. -/
theorem eq_of_fst_eq (p q : Space) (h : p.val.1 = q.val.1) (hp : 0 < p.val.1) : p = q := by
  have e1 := (SineCurves.of_mem_graph (mem_graph_of_pos p.property hp)).2
  have e2 := (SineCurves.of_mem_graph (mem_graph_of_pos q.property (h ▸ hp))).2
  exact Subtype.ext (Prod.ext h (by rw [e1, e2, h]))

/-- The point `(t, sin t⁻¹)` of the space, for `0 < t ≤ 1`. -/
noncomputable def pt (t : Ioc (0 : ℝ) 1) : Space :=
  ⟨(t.val, sin t.val⁻¹),
    mem_insert_of_mem _ (mem_insert_of_mem _ (SineCurves.mk_mem_graph t.property))⟩

/-- The map `t ↦ (t, sin t⁻¹)` from `(0, 1]` into the space is continuous. -/
theorem continuous_pt : Continuous pt := by
  refine Continuous.subtype_mk ?_ _
  have h : ContinuousOn (fun x : ℝ ↦ (x, sin x⁻¹)) (Ioc 0 1) :=
    SineCurves.continuousOn_graphMap.mono Ioc_subset_Ioi_self
  exact h.domRestrict

/-- Distinct parameters give distinct points. -/
theorem pt_injective : Function.Injective pt := by
  intro s t h
  exact Subtype.ext (congrArg (fun p : Space ↦ p.val.1) h)

/-- The sequence `uₖ = (π / 2 + 2πk)⁻¹`, along which `sin uₖ⁻¹ = 1`. -/
noncomputable def u (k : ℕ) : ℝ := (π / 2 + k * (2 * π))⁻¹

/-- The sequence `vₖ = (3π / 2 + 2πk)⁻¹`, along which `sin vₖ⁻¹ = -1`. -/
noncomputable def v (k : ℕ) : ℝ := (3 * π / 2 + k * (2 * π))⁻¹

/-- `uₖ ∈ (0, 1]`. -/
theorem u_mem (k : ℕ) : u k ∈ Ioc (0 : ℝ) 1 := by
  have hk : (0 : ℝ) ≤ k := k.cast_nonneg
  have h1 : 1 ≤ π / 2 + k * (2 * π) := by nlinarith [two_le_pi]
  exact ⟨inv_pos.2 (by linarith), inv_le_one_of_one_le₀ h1⟩

/-- `vₖ ∈ (0, 1]`. -/
theorem v_mem (k : ℕ) : v k ∈ Ioc (0 : ℝ) 1 := by
  have hk : (0 : ℝ) ≤ k := k.cast_nonneg
  have h1 : 1 ≤ 3 * π / 2 + k * (2 * π) := by nlinarith [two_le_pi]
  exact ⟨inv_pos.2 (by linarith), inv_le_one_of_one_le₀ h1⟩

/-- `vₖ < uₖ`. -/
theorem v_lt_u (k : ℕ) : v k < u k := by
  have hk : (0 : ℝ) ≤ k := k.cast_nonneg
  unfold u v
  apply inv_strictAnti₀ (by nlinarith [two_le_pi]) (by nlinarith [two_le_pi])

/-- `uₖ₊₁ < vₖ`. -/
theorem u_succ_lt_v (k : ℕ) : u (k + 1) < v k := by
  have hk : (0 : ℝ) ≤ k := k.cast_nonneg
  unfold u v
  apply inv_strictAnti₀ (by nlinarith [two_le_pi])
  push_cast
  nlinarith [two_le_pi]

/-- `c + 2πk → ∞`. -/
theorem tendsto_denom (c : ℝ) : Tendsto (fun k : ℕ ↦ c + k * (2 * π)) atTop atTop :=
  tendsto_atTop_add_const_left _ _
    (tendsto_natCast_atTop_atTop.atTop_mul_const (by positivity))

/-- Along `uₖ` the curve tends to `(0, 1)`. -/
theorem tendsto_pt_u : Tendsto (fun k ↦ pt ⟨u k, u_mem k⟩) atTop (𝓝 topPt) := by
  rw [tendsto_subtype_rng]
  have hs : ∀ k : ℕ, sin (u k)⁻¹ = 1 := fun k ↦ by
    rw [u, inv_inv, sin_add_nat_mul_two_pi, sin_pi_div_two]
  simp only [pt, topPt, hs]
  exact (tendsto_inv_atTop_zero.comp (tendsto_denom _)).prodMk_nhds tendsto_const_nhds

/-- Along `uₖ₊₁` the curve tends to `(0, 1)`. -/
theorem tendsto_pt_u_succ : Tendsto (fun k ↦ pt ⟨u (k + 1), u_mem (k + 1)⟩) atTop (𝓝 topPt) :=
  tendsto_pt_u.comp (tendsto_add_atTop_nat 1)

/-- Along `vₖ` the curve tends to `(0, -1)`. -/
theorem tendsto_pt_v : Tendsto (fun k ↦ pt ⟨v k, v_mem k⟩) atTop (𝓝 botPt) := by
  rw [tendsto_subtype_rng]
  have hs : ∀ k : ℕ, sin (v k)⁻¹ = -1 := fun k ↦ by
    rw [v, inv_inv, sin_add_nat_mul_two_pi, show 3 * π / 2 = π / 2 + π by ring, sin_add_pi,
      sin_pi_div_two]
  simp only [pt, botPt, hs]
  exact (tendsto_inv_atTop_zero.comp (tendsto_denom _)).prodMk_nhds tendsto_const_nhds

end TopologyByExample.OpenProblems.Solutions.TbeOp3749
