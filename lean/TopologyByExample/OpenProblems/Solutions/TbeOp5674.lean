/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ

/-!
# TBE-OP-5674: the nested rectangles are not embeddable in the real line

The nested rectangles space `TopologyByExample.NestedRectangles` contains the boundary of the
first rectangle `rect 0`, on which the three points `(1/2, 0)`, `(-1/2, 0)`, `(0, 1)` are pairwise
joined by connected polygonal arcs avoiding the third point. No continuous injective map from a
space with such a triple of points can land in a linearly ordered space with an order-closed
topology, since the image of the middle point separates the other two in the order while the
avoiding arc has connected image. In particular, `NestedRectangles` does not embed into `ℝ`.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working under the
direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5674

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.NestedRectangles Set

private theorem no_avoiding_preconnected {X L : Type*} [TopologicalSpace X] [LinearOrder L]
    [TopologicalSpace L] [OrderClosedTopology L] {f : X → L} (hf : Continuous f)
    (hinj : Function.Injective f) {K : Set X} (hK : IsPreconnected K) {x y z : X}
    (hx : x ∈ K) (hz : z ∈ K) (hy : y ∉ K) (hxy : f x < f y) (hyz : f y < f z) : False := by
  have himg : IsPreconnected (f '' K) := hK.image f hf.continuousOn
  have hsub : f '' K ⊆ Iio (f y) ∪ Ioi (f y) := by
    rintro _ ⟨w, hw, rfl⟩
    exact lt_or_gt_of_ne (hinj.ne fun h ↦ hy (h ▸ hw))
  obtain ⟨u, -, hu1, hu2⟩ := himg (Iio (f y)) (Ioi (f y)) isOpen_Iio isOpen_Ioi hsub
    ⟨f x, mem_image_of_mem f hx, hxy⟩ ⟨f z, mem_image_of_mem f hz, hyz⟩
  exact lt_asymm hu1 hu2

private theorem not_continuous_injective_of_three_arcs {X L : Type*} [TopologicalSpace X]
    [LinearOrder L] [TopologicalSpace L] [OrderClosedTopology L] {f : X → L} (hf : Continuous f)
    (hinj : Function.Injective f) {a b c : X} {Kab Kbc Kca : Set X}
    (hKab : IsPreconnected Kab) (ha1 : a ∈ Kab) (hb1 : b ∈ Kab) (hc1 : c ∉ Kab)
    (hKbc : IsPreconnected Kbc) (hb2 : b ∈ Kbc) (hc2 : c ∈ Kbc) (ha2 : a ∉ Kbc)
    (hKca : IsPreconnected Kca) (hc3 : c ∈ Kca) (ha3 : a ∈ Kca) (hb3 : b ∉ Kca) : False := by
  have hab : f a ≠ f b := hinj.ne fun h ↦ hb3 (h ▸ ha3)
  have hbc : f b ≠ f c := hinj.ne fun h ↦ hc1 (h ▸ hb1)
  have hca : f c ≠ f a := hinj.ne fun h ↦ ha2 (h ▸ hc2)
  rcases lt_or_gt_of_ne hab with h1 | h1 <;>
  rcases lt_or_gt_of_ne hbc with h2 | h2 <;>
  rcases lt_or_gt_of_ne hca with h3 | h3
  · exact lt_asymm (h1.trans h2) h3
  · exact no_avoiding_preconnected hf hinj hKca ha3 hc3 hb3 h1 h2
  · exact no_avoiding_preconnected hf hinj hKbc hc2 hb2 ha2 h3 h1
  · exact no_avoiding_preconnected hf hinj hKab ha1 hb1 hc1 h3 h2
  · exact no_avoiding_preconnected hf hinj hKab hb1 ha1 hc1 h2 h3
  · exact no_avoiding_preconnected hf hinj hKbc hb2 hc2 ha2 h1 h3
  · exact no_avoiding_preconnected hf hinj hKca hc3 ha3 hb3 h2 h1
  · exact lt_asymm (h2.trans h1) h3

private theorem mem_rect0_of_abs_eq_half {p : ℝ × ℝ} (hx : |p.1| = 1 / 2) (hy : |p.2| ≤ 1) :
    p ∈ nestedRectangles :=
  Or.inr (mem_iUnion.2 ⟨0, Or.inl ⟨by rwa [halfWidth_zero], by simpa using hy⟩⟩)

private theorem mem_rect0_of_abs_eq_one {p : ℝ × ℝ} (hy : |p.2| = 1) (hx : |p.1| ≤ 1 / 2) :
    p ∈ nestedRectangles :=
  Or.inr (mem_iUnion.2 ⟨0, Or.inr ⟨by simpa using hy, by rwa [halfWidth_zero]⟩⟩)

private theorem isPreconnected_preimage_subtype {S : Set (ℝ × ℝ)}
    (hsub : S ⊆ nestedRectangles) (hS : IsPreconnected S) :
    IsPreconnected ((Subtype.val : NestedRectangles → ℝ × ℝ) ⁻¹' S) := by
  rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
  rwa [Subtype.image_preimage_val, inter_eq_right.2 hsub]

/-- No continuous injective map sends `NestedRectangles` into a linearly ordered space with an
order-closed topology. -/
theorem not_continuous_injective_orderClosed {L : Type*} [LinearOrder L] [TopologicalSpace L]
    [OrderClosedTopology L] (f : NestedRectangles → L) (hf : Continuous f)
    (hinj : Function.Injective f) : False := by
  let a : NestedRectangles := ⟨(1 / 2, 0), mem_rect0_of_abs_eq_half (by norm_num) (by norm_num)⟩
  let b : NestedRectangles := ⟨(-1 / 2, 0), mem_rect0_of_abs_eq_half (by norm_num) (by norm_num)⟩
  let c : NestedRectangles := ⟨(0, 1), mem_rect0_of_abs_eq_one (by norm_num) (by norm_num)⟩
  let sAB : Set (ℝ × ℝ) :=
    (({1 / 2} : Set ℝ) ×ˢ Icc (-1) 0 ∪ Icc (-1 / 2) (1 / 2) ×ˢ ({-1} : Set ℝ)) ∪
      ({-1 / 2} : Set ℝ) ×ˢ Icc (-1) 0
  let sBC : Set (ℝ × ℝ) :=
    ({-1 / 2} : Set ℝ) ×ˢ Icc 0 1 ∪ Icc (-1 / 2) 0 ×ˢ ({1} : Set ℝ)
  let sCA : Set (ℝ × ℝ) :=
    Icc 0 (1 / 2) ×ˢ ({1} : Set ℝ) ∪ ({1 / 2} : Set ℝ) ×ˢ Icc 0 1
  have hsAB_sub : sAB ⊆ nestedRectangles := by
    rintro ⟨x, y⟩ ((⟨hx, hy⟩ | ⟨hx, hy⟩) | ⟨hx, hy⟩)
    · rw [mem_singleton_iff] at hx; subst hx
      exact mem_rect0_of_abs_eq_half (by norm_num) (abs_le.2 ⟨hy.1, by linarith [hy.2]⟩)
    · rw [mem_singleton_iff] at hy; subst hy
      exact mem_rect0_of_abs_eq_one (by norm_num) (abs_le.2 ⟨by linarith [hx.1], hx.2⟩)
    · rw [mem_singleton_iff] at hx; subst hx
      exact mem_rect0_of_abs_eq_half (by norm_num) (abs_le.2 ⟨hy.1, by linarith [hy.2]⟩)
  have hsBC_sub : sBC ⊆ nestedRectangles := by
    rintro ⟨x, y⟩ (⟨hx, hy⟩ | ⟨hx, hy⟩)
    · rw [mem_singleton_iff] at hx; subst hx
      exact mem_rect0_of_abs_eq_half (by norm_num) (abs_le.2 ⟨by linarith [hy.1], hy.2⟩)
    · rw [mem_singleton_iff] at hy; subst hy
      exact mem_rect0_of_abs_eq_one (by norm_num)
        (abs_le.2 ⟨by linarith [hx.1], by linarith [hx.2]⟩)
  have hsCA_sub : sCA ⊆ nestedRectangles := by
    rintro ⟨x, y⟩ (⟨hx, hy⟩ | ⟨hx, hy⟩)
    · rw [mem_singleton_iff] at hy; subst hy
      exact mem_rect0_of_abs_eq_one (by norm_num) (abs_le.2 ⟨by linarith [hx.1], hx.2⟩)
    · rw [mem_singleton_iff] at hx; subst hx
      exact mem_rect0_of_abs_eq_half (by norm_num) (abs_le.2 ⟨by linarith [hy.1], hy.2⟩)
  have hsAB_pc : IsPreconnected sAB := by
    have h1 : IsPreconnected (({1 / 2} : Set ℝ) ×ˢ Icc (-1 : ℝ) 0) :=
      isPreconnected_singleton.prod isPreconnected_Icc
    have h2 : IsPreconnected (Icc (-1 / 2 : ℝ) (1 / 2) ×ˢ ({-1} : Set ℝ)) :=
      isPreconnected_Icc.prod isPreconnected_singleton
    have h3 : IsPreconnected (({-1 / 2} : Set ℝ) ×ˢ Icc (-1 : ℝ) 0) :=
      isPreconnected_singleton.prod isPreconnected_Icc
    have h12 : IsPreconnected
        (({1 / 2} : Set ℝ) ×ˢ Icc (-1 : ℝ) 0 ∪ Icc (-1 / 2 : ℝ) (1 / 2) ×ˢ ({-1} : Set ℝ)) :=
      h1.union' ⟨(1 / 2, -1), ⟨rfl, by norm_num⟩, ⟨by norm_num, rfl⟩⟩ h2
    exact h12.union' ⟨(-1 / 2, -1), Or.inr ⟨by norm_num, rfl⟩, ⟨rfl, by norm_num⟩⟩ h3
  have hsBC_pc : IsPreconnected sBC := by
    have h1 : IsPreconnected (({-1 / 2} : Set ℝ) ×ˢ Icc (0 : ℝ) 1) :=
      isPreconnected_singleton.prod isPreconnected_Icc
    have h2 : IsPreconnected (Icc (-1 / 2 : ℝ) 0 ×ˢ ({1} : Set ℝ)) :=
      isPreconnected_Icc.prod isPreconnected_singleton
    exact h1.union' ⟨(-1 / 2, 1), ⟨rfl, by norm_num⟩, ⟨by norm_num, rfl⟩⟩ h2
  have hsCA_pc : IsPreconnected sCA := by
    have h1 : IsPreconnected (Icc (0 : ℝ) (1 / 2) ×ˢ ({1} : Set ℝ)) :=
      isPreconnected_Icc.prod isPreconnected_singleton
    have h2 : IsPreconnected (({1 / 2} : Set ℝ) ×ˢ Icc (0 : ℝ) 1) :=
      isPreconnected_singleton.prod isPreconnected_Icc
    exact h1.union' ⟨(1 / 2, 1), ⟨by norm_num, rfl⟩, ⟨rfl, by norm_num⟩⟩ h2
  refine not_continuous_injective_of_three_arcs hf hinj (a := a) (b := b) (c := c)
    (isPreconnected_preimage_subtype hsAB_sub hsAB_pc)
    (Or.inl (Or.inl ⟨rfl, by norm_num⟩)) (Or.inr ⟨rfl, by norm_num⟩) ?_
    (isPreconnected_preimage_subtype hsBC_sub hsBC_pc)
    (Or.inl ⟨rfl, by norm_num⟩) (Or.inr ⟨by norm_num, rfl⟩) ?_
    (isPreconnected_preimage_subtype hsCA_sub hsCA_pc)
    (Or.inl ⟨by norm_num, rfl⟩) (Or.inr ⟨rfl, by norm_num⟩) ?_
  · rintro ((⟨-, hy⟩ | ⟨-, hy⟩) | ⟨-, hy⟩) <;> norm_num [c] at hy
  · rintro (⟨hx, -⟩ | ⟨hx, -⟩) <;> norm_num [a] at hx
  · rintro (⟨hx, -⟩ | ⟨hx, -⟩) <;> norm_num [b] at hx

/-- TBE-OP-5674: the nested rectangles are not embeddable in the real line. -/
theorem disproved : ¬ FrontierMined.PartialMatchNestedRectanglesHasEmbeddableInRealLine := by
  intro h
  obtain ⟨f, hf⟩ := h.out
  exact not_continuous_injective_orderClosed f hf.continuous hf.injective

end TopologyByExample.OpenProblems.Solutions.TbeOp5674
