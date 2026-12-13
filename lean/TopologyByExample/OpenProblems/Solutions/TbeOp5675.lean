/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ

/-!
# TBE-OP-5675: the nested rectangles space is not homogeneous

We disprove `FrontierMined.PartialMatchNestedRectanglesHasHomogeneous`. Near the point `(1 / 2, 0)`
of the first rectangle the space is a vertical segment, so that point has arbitrarily small
connected neighbourhoods. The point `(1, 0)` has none inside the neighbourhood
`x > 3 / 4, |y| < 1 / 2`: there the abscissae of points of the space lie in the countable set of
the numbers `1` and `(n + 1) / (n + 2)`, so a connected set lies on the line `x = 1`, while the
points `((n + 1) / (n + 2), 0)` converge to `(1, 0)`. A homeomorphism would carry small connected
neighbourhoods of one point to small connected neighbourhoods of the other. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5675

open TopologyByExample TopologyByExample.OpenProblems NestedRectangles Set Filter Topology

/-- Points of the vertical side `x = 1 / 2` of the first rectangle. -/
private theorem side_mem' {t : ℝ} (ht : |t| ≤ 1) : ((1 / 2, t) : ℝ × ℝ) ∈ nestedRectangles :=
  Or.inr (mem_iUnion.2 ⟨0, Or.inl ⟨by rw [halfWidth_zero]; norm_num, by simpa using ht⟩⟩)

/-- The point `(1 / 2, 0)`. -/
private noncomputable def p0 : NestedRectangles := ⟨(1 / 2, 0), side_mem' (by simp)⟩

/-- Near `(1 / 2, 0)` the space is the vertical segment `x = 1 / 2`. -/
private theorem eq_of_near {p : ℝ × ℝ} (hp : p ∈ nestedRectangles) (h1 : |p.1 - 1 / 2| < 1 / 12)
    (h2 : |p.2| < 1 / 12) : p.1 = 1 / 2 := by
  have h1' := abs_lt.1 h1
  have hpos : 0 < p.1 := by linarith
  rcases hp with hp | hp
  · simp only [mem_ofPred_eq, abs_of_pos hpos] at hp; linarith
  obtain ⟨n, hn⟩ := mem_iUnion.1 hp
  rcases hn with ⟨h3, -⟩ | ⟨h3, -⟩
  · rw [abs_of_pos hpos] at h3
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · rwa [halfWidth_zero] at h3
    · linarith [two_thirds_le_halfWidth hn.ne']
  · have : (1 : ℝ) ≤ (n : ℝ) + 1 := by linarith [n.cast_nonneg' (α := ℝ)]
    linarith

/-- `(1 / 2, 0)` has arbitrarily small connected neighbourhoods. -/
private theorem exists_connected_nhds {W : Set NestedRectangles} (hW : W ∈ 𝓝 p0) :
    ∃ V ∈ 𝓝 p0, IsPreconnected V ∧ V ⊆ W := by
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hW
  set δ := min ε (1 / 12) with hδ
  have hδpos : 0 < δ := lt_min hε (by norm_num)
  let V : Set NestedRectangles :=
    {p | |(p : ℝ × ℝ).1 - 1 / 2| < δ ∧ |(p : ℝ × ℝ).2| < δ}
  have hVo : IsOpen V :=
    (isOpen_lt ((continuous_fst.comp continuous_subtypeVal).sub continuous_const).abs
      continuous_const).inter
      (isOpen_lt (continuous_snd.comp continuous_subtypeVal).abs continuous_const)
  have hp0 : p0 ∈ V := by
    have h0 : (p0 : ℝ × ℝ) = (1 / 2, 0) := rfl
    simp [V, h0, hδpos]
  let f : ℝ → NestedRectangles := fun t ↦
    ⟨(1 / 2, max (-1) (min t 1)), side_mem' (abs_le.2 ⟨le_max_left _ _,
      max_le (by norm_num) (min_le_right _ _)⟩)⟩
  have hf : Continuous f := by fun_prop
  have hVf : V = f '' Ioo (-δ) δ := by
    ext ⟨⟨x, y⟩, hp⟩
    constructor
    · rintro ⟨h1, h2⟩
      have hx := eq_of_near hp (h1.trans_le (min_le_right _ _)) (h2.trans_le (min_le_right _ _))
      simp only at hx
      subst hx
      have hy := abs_lt.1 h2
      have hδ1 : δ ≤ 1 := (min_le_right _ _).trans (by norm_num)
      refine ⟨y, ⟨hy.1, hy.2⟩, Subtype.ext ?_⟩
      simp only [f]
      congr 1
      rw [min_eq_left (by linarith), max_eq_right (by linarith)]
    · rintro ⟨t, ⟨ht1, ht2⟩, hft⟩
      rw [← hft]
      have hδ1 : δ ≤ 1 := (min_le_right _ _).trans (by norm_num)
      simp only [V, f, mem_ofPred_eq, sub_self, abs_zero, hδpos, true_and]
      rw [min_eq_left (by linarith), max_eq_right (by linarith)]
      exact abs_lt.2 ⟨ht1, ht2⟩
  refine ⟨V, hVo.mem_nhds hp0, hVf ▸ isPreconnected_Ioo.image _ hf.continuousOn, ?_⟩
  intro p hp
  apply hball
  rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  have h2 : |(p : ℝ × ℝ).2| < ε := hp.2.trans_le (min_le_left _ _)
  have h0 : (p0 : ℝ × ℝ) = (1 / 2, 0) := rfl
  rw [h0]
  exact max_lt (hp.1.trans_le (min_le_left _ _)) (by simpa using h2)

/-- TBE-OP-5675 fails: no homeomorphism sends `(1 / 2, 0)`, which has arbitrarily small connected
neighbourhoods, to `(1, 0)`, which does not. -/
theorem disproved : ¬FrontierMined.PartialMatchNestedRectanglesHasHomogeneous := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out p0 one
  set U : Set NestedRectangles := {p | 3 / 4 < (p : ℝ × ℝ).1 ∧ |(p : ℝ × ℝ).2| < 1 / 2}
  have hU : U ∈ 𝓝 one :=
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      (isOpen_lt (continuous_snd.comp continuous_subtypeVal).abs continuous_const)).mem_nhds
      (by norm_num [U, one])
  have hW : h ⁻¹' U ∈ 𝓝 p0 := h.continuous.continuousAt.preimage_mem_nhds (hh ▸ hU)
  obtain ⟨V₀, hV₀, hV₀c, hV₀W⟩ := exists_connected_nhds hW
  set V := h '' V₀
  have hV : V ∈ 𝓝 one := hh ▸ h.isOpenMap.image_mem_nhds hV₀
  have hVc : IsPreconnected V := hV₀c.image _ h.continuous.continuousOn
  have hVU : V ⊆ U := by
    rintro _ ⟨q, hq, rfl⟩
    exact hV₀W hq
  have hw : ∀ p ∈ U, (p : ℝ × ℝ).1 ∈ widths := by
    rintro ⟨p, hp⟩ ⟨h1, h2⟩
    simp only at h1 h2 ⊢
    have hpos : 0 < p.1 := by linarith
    rcases hp with hp | hp
    · simp only [mem_ofPred_eq, abs_of_pos hpos] at hp
      exact hp ▸ mem_insert _ _
    obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    rcases hn with ⟨h3, -⟩ | ⟨h3, -⟩
    · rw [abs_of_pos hpos] at h3; exact h3 ▸ mem_insert_of_mem _ (mem_range_self n)
    · have : (1 : ℝ) ≤ (n : ℝ) + 1 := by linarith [n.cast_nonneg' (α := ℝ)]
      linarith
  have hconst : ∀ p ∈ V, (p : ℝ × ℝ).1 = 1 := by
    intro p hp
    have himg : (fun q : NestedRectangles ↦ (q : ℝ × ℝ).1) '' V ⊆ widths := by
      rintro _ ⟨q, hq, rfl⟩; exact hw q (hVU hq)
    exact countable_widths.isTotallyDisconnected _ himg
      (hVc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn)
      (mem_image_of_mem _ hp) (mem_image_of_mem _ (mem_of_mem_nhds hV))
  have hq : Tendsto (fun n : ℕ ↦ (⟨_, side_mem n⟩ : NestedRectangles)) atTop (𝓝 one) :=
    tendsto_subtype_rng.2 (tendsto_halfWidth.prodMk_nhds tendsto_const_nhds)
  obtain ⟨n, hn⟩ := (hq.eventually hV).exists
  exact (halfWidth_lt_one n).ne (hconst _ hn)

end TopologyByExample.OpenProblems.Solutions.TbeOp5675
