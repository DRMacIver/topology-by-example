/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.GroupTheory.Perm.ViaEmbedding
public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer001
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OscillatoryGraph
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.HewittBaseCondensation
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.LinearHomeomorphisms
public import TopologyByExample.Theorems.PolishSpacesCompactDim
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
import all TopologyByExample.Theorems.PolishSpacesPseudoArc
public import TopologyByExample.Theorems.StronglyLocallyHomogeneousCdh

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedNOPQ`

Consolidated from 26 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp5673.lean
section _Consolidated_001

/-!
# TBE-OP-5673: the nested angles space is not rigid

We disprove `FrontierMined.PartialMatchNestedAnglesHasRigid`. Left of the line `x = -1` the nested
angles space consists only of horizontal lines (the horizontal axis and the half-lines
`y = 1 / (n + 1)`), since the segments lie in `x ≥ 0`. The homeomorphism `g` of the real line
equal to the identity on `[-1, ∞)` and to `x ↦ 2x + 1` on `(-∞, -1]` therefore gives a
homeomorphism `(x, y) ↦ (g x, y)` of the plane mapping the space onto itself; it moves the point
`(-2, 0)` to `(-3, 0)`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5673

open TopologyByExample TopologyByExample.OpenProblems NestedAngles Set

/-- The homeomorphism of the line stretching `(-∞, -1]`. -/
private noncomputable def g (x : ℝ) : ℝ := min x (2 * x + 1)

/-- The inverse of `g`. -/
private noncomputable def gInv (x : ℝ) : ℝ := max x ((x - 1) / 2)

private theorem gInv_g (x : ℝ) : gInv (g x) = x := by
  simp only [g, gInv, min_def, max_def]
  split_ifs <;> linarith

private theorem g_gInv (x : ℝ) : g (gInv x) = x := by
  simp only [g, gInv, min_def, max_def]
  split_ifs <;> linarith

private theorem mem_map {f : ℝ → ℝ} (hf0 : ∀ x, 0 ≤ x → f x = x)
    (hfle : ∀ m : ℕ, ∀ x, x ≤ (m : ℝ) + 1 → f x ≤ (m : ℝ) + 1)
    {p : ℝ × ℝ} (hp : p ∈ nestedAngles) : ((f p.1, p.2) : ℝ × ℝ) ∈ nestedAngles := by
  rcases hp with hp | hp
  · obtain ⟨m, hm | hm⟩ := mem_iUnion.1 hp
    · refine Or.inl (mem_iUnion.2 ⟨m, Or.inl ?_⟩)
      obtain ⟨h1, h2, h3⟩ := hm
      exact ⟨by rw [hf0 _ h1]; exact h1, by rw [hf0 _ h1]; exact h2, by rw [hf0 _ h1]; exact h3⟩
    · exact Or.inl (mem_iUnion.2 ⟨m, Or.inr ⟨hfle m _ hm.1, hm.2⟩⟩)
  · exact Or.inr hp

/-- The homeomorphism `(x, y) ↦ (g x, y)` of the nested angles. -/
private noncomputable def stretch : NestedAngles ≃ₜ NestedAngles where
  toFun p := ⟨(g p.val.1, p.val.2), mem_map (f := g)
    (fun x hx ↦ by simp only [g]; exact min_eq_left (by linarith))
    (fun m x hx ↦ (min_le_left _ _).trans hx) p.property⟩
  invFun p := ⟨(gInv p.val.1, p.val.2), mem_map (f := gInv)
    (fun x hx ↦ by simp only [gInv]; exact max_eq_left (by linarith))
    (fun m x hx ↦ max_le hx (by linarith [(m.cast_nonneg' : (0 : ℝ) ≤ m)])) p.property⟩
  left_inv p := Subtype.ext (Prod.ext (gInv_g _) rfl)
  right_inv p := Subtype.ext (Prod.ext (g_gInv _) rfl)
  continuous_toFun := by unfold g; fun_prop
  continuous_invFun := by unfold gInv; fun_prop

/-- TBE-OP-5673 fails: stretching the part of the space left of `x = -1` is a homeomorphism other
than the identity. -/
theorem disproved : ¬FrontierMined.PartialMatchNestedAnglesHasRigid := by
  intro h
  have := congrArg (fun p : NestedAngles ↦ p.val.1)
    (congrFun (congrArg DFunLike.coe (h.out stretch)) ⟨(-2, 0), Or.inr rfl⟩)
  simp only [stretch, g, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, mul_neg,
      Homeomorph.refl_apply, id_eq, inf_eq_left, le_neg_add_iff_add_le,
      add_neg_le_iff_le_add] at this
  norm_num at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5673

end
end _Consolidated_001

-- Source: TbeOp5674.lean
section _Consolidated_002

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

end
end _Consolidated_002

-- Source: TbeOp5675.lean
section _Consolidated_003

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
    simp only [one_div, mem_ofPred_eq, h0, sub_self, abs_zero, hδpos, and_self, V]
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
  exact max_lt (hp.1.trans_le (min_le_left _ _)) (by simpa only [sub_zero] using h2)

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

end
end _Consolidated_003

-- Source: TbeOp5677.lean
section _Consolidated_004

/-!
# TBE-OP-5677: the nested rectangles space is not rigid

We disprove `FrontierMined.PartialMatchNestedRectanglesHasRigid`. The nested rectangles space is
the union of the lines `x = ±1` with boundaries of rectangles centred at the origin; it is
symmetric under the reflection `(x, y) ↦ (-x, y)` of the plane. That reflection restricts to a
homeomorphism of the space which moves the point `(1, 0)` to `(-1, 0)`. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5677

open TopologyByExample TopologyByExample.OpenProblems NestedRectangles

private theorem mem_reflect {p : ℝ × ℝ} (hp : p ∈ nestedRectangles) :
    ((-p.1, p.2) : ℝ × ℝ) ∈ nestedRectangles := by
  simpa only [nestedRectangles, rect, Set.mem_union, Set.mem_ofPred_eq, abs_neg,
      Set.mem_iUnion] using hp

/-- The reflection `(x, y) ↦ (-x, y)`, restricted to the nested rectangles. -/
private def reflect : NestedRectangles ≃ₜ NestedRectangles where
  toFun p := ⟨(-p.val.1, p.val.2), mem_reflect p.property⟩
  invFun p := ⟨(-p.val.1, p.val.2), mem_reflect p.property⟩
  left_inv p := by simp only [neg_neg, Prod.mk.eta, Subtype.coe_eta]
  right_inv p := by simp only [neg_neg, Prod.mk.eta, Subtype.coe_eta]
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- TBE-OP-5677 fails: the reflection in the vertical axis is a homeomorphism of the nested
rectangles other than the identity. -/
theorem disproved : ¬FrontierMined.PartialMatchNestedRectanglesHasRigid := by
  intro h
  have := congrArg (fun p : NestedRectangles ↦ p.val.1) (congrFun (congrArg DFunLike.coe
    (h.out reflect)) one)
  simp only [reflect, one, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, Homeomorph.refl_apply,
      id_eq] at this
  norm_num at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5677

end
end _Consolidated_004

-- Source: TbeOp5678.lean
section _Consolidated_005

/-!
# Discontinuous compact-open inversion on the first uncountable ordinal

Choose inside `ω₁` an increasing sequence of isolated points tending to a limit `a`. For each
natural number `m` and ordinal `b`, choose a second such sequence above `max a b`. Shift the
tail starting at the `m`-th point of the first sequence forward by one step. Fill the gap with
the initial point of the second sequence, shift its remaining points backward by one step, and
fix all other ordinals. Both limits are fixed, making this permutation a homeomorphism.

For a compact-open test `[K, U]` containing the identity, choose `b` above the compact set `K`.
Then only the first sequence can move points of `K`. If its limit lies in `K`, its tail lies in
`U`. Otherwise the tail misses `K`. In both cases all sufficiently late shifts pass the test.
The inverses fail a fixed test: the whole first sequence and its limit form a compact subset
of `[0, a]`, but each inverse sends one of these points above `a`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5678

variable {X : Type} [TopologicalSpace X] [T2Space X]

private theorem good_sequence {q : ℕ → X} {a x : X} {f : X → X} {U : Set X}
    (hq : Tendsto q atTop (𝓝 a)) (hf : Tendsto (f ∘ q) atTop (𝓝 (f a)))
    (hx : x ∉ range q) (ho : IsOpen U) (hU : f x ∈ U) :
    ∀ᶠ z in 𝓝 x, ∀ n, q n = z → f z ∈ U := by
  by_cases he : x = a
  · subst x
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hf (ho.mem_nhds hU))
    have hfinite := (finite_Iio N).image q
    have hmiss : a ∉ q '' Iio N := fun ⟨n, _, e⟩ ↦ hx ⟨n, e⟩
    filter_upwards [hfinite.isClosed.isOpen_compl.mem_nhds hmiss] with z hz
    rintro n rfl
    exact hN n (not_lt.mp fun h ↦ hz ⟨n, h, rfl⟩)
  · have hmiss : x ∉ insert a (range q) := by simpa only [mem_insert_iff, he, mem_range, false_or,
      not_exists] using hx
    filter_upwards [hq.isCompact_insert_range.isClosed.isOpen_compl.mem_nhds hmiss] with z hz
    rintro n rfl
    exact (hz (mem_insert_of_mem _ (mem_range_self n))).elim

private theorem cont_on_sequences (q r : ℕ → X) (a b : X) (f : X → X)
    (hq : Tendsto q atTop (𝓝 a)) (hr : Tendsto r atTop (𝓝 b))
    (iq : ∀ n, IsOpen ({q n} : Set X)) (ir : ∀ n, IsOpen ({r n} : Set X))
    (fq : Tendsto (f ∘ q) atTop (𝓝 (f a))) (fr : Tendsto (f ∘ r) atTop (𝓝 (f b)))
    (hfix : ∀ x ∉ range q, x ∉ range r → f x = x) : Continuous f := by
  apply continuous_def.2
  intro U ho
  apply isOpen_iff_mem_nhds.2
  intro x hx
  by_cases hxr : x ∈ range q
  · obtain ⟨n, rfl⟩ := hxr
    exact mem_of_superset ((iq n).mem_nhds rfl) (singleton_subset_iff.2 hx)
  by_cases hxs : x ∈ range r
  · obtain ⟨n, rfl⟩ := hxs
    exact mem_of_superset ((ir n).mem_nhds rfl) (singleton_subset_iff.2 hx)
  have hxU : x ∈ U := hfix x hxr hxs ▸ mem_preimage.mp hx
  filter_upwards [ho.mem_nhds hxU, good_sequence hq fq hxr ho hx, good_sequence hr fr hxs ho hx]
    with z hz hqz hrz
  by_cases hzr : z ∈ range q
  · obtain ⟨n, e⟩ := hzr
    exact hqz n e
  by_cases hzs : z ∈ range r
  · obtain ⟨n, e⟩ := hzs
    exact hrz n e
  change f z ∈ U
  rwa [hfix z hzr hzs]

private noncomputable def spine (a : OmegaOne) : ℕ → OmegaOne
  | 0 => Order.succ a
  | n + 1 => Order.succ (spine a n)
private theorem spine_mono (a : OmegaOne) : StrictMono (spine a) :=
  strictMono_nat_of_lt_succ fun _ ↦ Order.lt_succ _
private theorem spine_above (a : OmegaOne) (n : ℕ) : a < spine a n :=
  (Order.lt_succ a).trans_le ((spine_mono a).monotone n.zero_le)
private noncomputable def tip (a : OmegaOne) : OmegaOne := ⨆ n, spine a n
private theorem tends_tip (a : OmegaOne) : Tendsto (spine a) atTop (𝓝 (tip a)) :=
  tendsto_atTop_ciSup (spine_mono a).monotone (OmegaOne.bddAbove_of_countable (countable_range _))
private theorem spine_below (a : OmegaOne) (n : ℕ) : spine a n < tip a :=
  ((spine_mono a) n.lt_succ_self).trans_le (le_ciSup (OmegaOne.bddAbove_of_countable
    (countable_range _)) _)
private theorem open_spine (a : OmegaOne) (n : ℕ) : IsOpen ({spine a n} : Set OmegaOne) := by
  have iso (b : OmegaOne) : IsOpen ({Order.succ b} : Set OmegaOne) := by
    have eq : ({Order.succ b} : Set OmegaOne) = Ioi b ∩ Iic (Order.succ b) := by
      ext x
      simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic, ← Order.succ_le_iff]
      exact ⟨fun hx ↦ ⟨hx.ge, hx.le⟩, fun hx ↦ le_antisymm hx.2 hx.1⟩
    rw [eq]
    exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic _)
  cases n with
  | zero => exact iso _
  | succ n => exact iso _

private noncomputable def leftSeq (m : ℕ) (n : ℕ) : OmegaOne := spine ⊥ (n + m)
private noncomputable def rightSeq (b : OmegaOne) : ℕ → OmegaOne := spine (max b (tip ⊥))

private theorem left_lt_right (m k : ℕ) (b : OmegaOne) (j : ℕ) : leftSeq m k < rightSeq b j :=
  (spine_below _ _).trans ((le_max_right b (tip ⊥)).trans_lt (spine_above _ _))
private theorem left_inj (m : ℕ) : Injective (leftSeq m) :=
  (spine_mono ⊥).injective.comp (fun _ _ ↦ Nat.add_right_cancel)
private theorem right_inj (b : OmegaOne) : Injective (rightSeq b) := (spine_mono _).injective

private noncomputable def positions (m : ℕ) (b : OmegaOne) : ℤ ↪ OmegaOne where
  toFun
    | .ofNat n => leftSeq m n
    | .negSucc n => rightSeq b n
  inj' := by
    rintro (i | i) (j | j) e
    · exact congrArg _ (left_inj m e)
    · exact ((left_lt_right m i b j).ne e).elim
    · exact ((left_lt_right m j b i).ne' e).elim
    · exact congrArg _ (right_inj b e)

private noncomputable def shift (m : ℕ) (b : OmegaOne) : Equiv.Perm OmegaOne :=
  (Equiv.addRight (1 : ℤ)).viaEmbedding (positions m b)

private theorem shift_left (m : ℕ) (b : OmegaOne) (n : ℕ) :
    shift m b (leftSeq m n) = leftSeq m (n + 1) :=
  Equiv.Perm.viaEmbedding_apply _ (positions m b) (Int.ofNat n)
private theorem shift_right (m : ℕ) (b : OmegaOne) (n : ℕ) :
    shift m b (rightSeq b (n + 1)) = rightSeq b n := by
  have he : Equiv.addRight (1 : ℤ) (Int.negSucc (n + 1)) = Int.negSucc n := by
    change Int.negSucc (n + 1) + 1 = _
    omega
  exact (Equiv.Perm.viaEmbedding_apply _ (positions m b) (Int.negSucc (n + 1))).trans
    (congrArg (positions m b) he)
private theorem shift_cross (m : ℕ) (b : OmegaOne) :
    shift m b (rightSeq b 0) = leftSeq m 0 :=
  Equiv.Perm.viaEmbedding_apply _ (positions m b) (Int.negSucc 0)
private theorem shift_fix (m : ℕ) (b x : OmegaOne) (hx : x ∉ range (leftSeq m))
    (hy : x ∉ range (rightSeq b)) : shift m b x = x := by
  apply Equiv.Perm.viaEmbedding_apply_of_notMem
  rintro ⟨i | i, e⟩
  · exact hx ⟨i, e⟩
  · exact hy ⟨i, e⟩

private theorem fixes_first_tip (m : ℕ) (b : OmegaOne) : shift m b (tip ⊥) = tip ⊥ := by
  apply shift_fix
  · rintro ⟨i, e⟩
    exact (spine_below _ _).ne e
  · rintro ⟨i, e⟩
    exact ((le_max_right b (tip ⊥)).trans_lt (spine_above _ i)).ne' e
private theorem fixes_second_tip (m : ℕ) (b : OmegaOne) :
    shift m b (tip (max b (tip ⊥))) = tip (max b (tip ⊥)) := by
  apply shift_fix
  · rintro ⟨i, e⟩
    exact ((left_lt_right m i b 0).trans (spine_below _ _)).ne e
  · rintro ⟨i, e⟩
    exact (spine_below _ _).ne e

private noncomputable def transfer (m : ℕ) (b : OmegaOne) : OmegaOne ≃ₜ OmegaOne where
  toEquiv := shift m b
  continuous_toFun := by
    have hl : Tendsto (leftSeq m) atTop (𝓝 (tip ⊥)) := (tends_tip ⊥).comp (tendsto_add_atTop_nat m)
    have hr : Tendsto (rightSeq b) atTop (𝓝 (tip (max b (tip ⊥)))) := tends_tip (max b (tip ⊥))
    apply cont_on_sequences (leftSeq m) (rightSeq b) (tip ⊥) (tip (max b (tip ⊥))) (shift m b) hl hr
      (fun _ ↦ open_spine _ _) (fun _ ↦ open_spine _ _)
    · rw [fixes_first_tip]
      simpa only [comp_def, shift_left] using hl.comp (tendsto_add_atTop_nat 1)
    · rw [fixes_second_tip]
      apply (tendsto_add_atTop_iff_nat 1).1
      simpa only [comp_apply, shift_right] using hr
    · exact shift_fix m b
  continuous_invFun := by
    have hl : Tendsto (leftSeq m) atTop (𝓝 (tip ⊥)) := (tends_tip ⊥).comp (tendsto_add_atTop_nat m)
    have hr : Tendsto (rightSeq b) atTop (𝓝 (tip (max b (tip ⊥)))) := tends_tip (max b (tip ⊥))
    apply cont_on_sequences (leftSeq m) (rightSeq b) (tip ⊥) (tip (max b (tip ⊥)))
      (shift m b).symm hl hr (fun _ ↦ open_spine _ _) (fun _ ↦ open_spine _ _)
    · rw [(shift m b).symm_apply_eq.2 (fixes_first_tip m b).symm]
      apply (tendsto_add_atTop_iff_nat 1).1
      have he (n : ℕ) := (shift m b).symm_apply_eq.2 (shift_left m b n).symm
      simpa only [comp_apply, he] using hl
    · rw [(shift m b).symm_apply_eq.2 (fixes_second_tip m b).symm]
      have he (n : ℕ) := (shift m b).symm_apply_eq.2 (shift_right m b n).symm
      simpa only [comp_def, he] using hr.comp (tendsto_add_atTop_nat 1)
    · exact fun x hx hy ↦ (shift m b).symm_apply_eq.2 (shift_fix m b x hx hy).symm

private theorem forward {K U : Set OmegaOne} (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∀ᶠ mb in (atTop : Filter ℕ) ×ˢ (atTop : Filter OmegaOne), MapsTo (transfer mb.1 mb.2) K U := by
  obtain ⟨k, hk⟩ := hK.bddAbove
  have htail : ∀ᶠ m in atTop, ∀ i, leftSeq m i ∈ K → leftSeq m (i + 1) ∈ U := by
    by_cases hv : tip ⊥ ∈ K
    · obtain ⟨N, hN⟩ := eventually_atTop.1 (tends_tip ⊥ (hU.mem_nhds (hKU hv)))
      filter_upwards [eventually_ge_atTop N] with m hm
      exact fun i _ ↦ hN _ (by omega)
    · obtain ⟨N, hN⟩ := eventually_atTop.1 (tends_tip ⊥ (hK.isClosed.isOpen_compl.mem_nhds hv))
      filter_upwards [eventually_ge_atTop N] with m hm
      exact fun i h ↦ (hN (i + m) (by omega) h).elim
  filter_upwards [htail.prod_mk (eventually_ge_atTop k)] with mb h
  intro x hx
  change shift mb.1 mb.2 x ∈ U
  by_cases he : x ∈ range (leftSeq mb.1)
  · obtain ⟨i, rfl⟩ := he
    rw [shift_left]
    exact h.1 i hx
  · rw [shift_fix _ _ _ he]
    · exact hKU hx
    · rintro ⟨i, rfl⟩
      exact ((h.2.trans (le_max_left _ _)).trans_lt (spine_above _ i)).not_ge (hk hx)

/-- Use the compact-open topology on the homeomorphisms of the first uncountable ordinal. -/
local instance compactOpenTopology : TopologicalSpace (OmegaOne ≃ₜ OmegaOne) :=
  compactOpenHomeoTopology OmegaOne

/-- Compact-open inversion on the first uncountable ordinal is discontinuous at the identity. -/
theorem not_continuousAt_symm :
    ¬ ContinuousAt (fun f : OmegaOne ≃ₜ OmegaOne ↦ f.symm) (Homeomorph.refl OmegaOne) := by
  intro hinv
  have inducing : IsInducing (Homeomorph.toContinuousMap :
      (OmegaOne ≃ₜ OmegaOne) → C(OmegaOne, OmegaOne)) := ⟨rfl⟩
  have hc : Tendsto (fun mb : ℕ × OmegaOne ↦ transfer mb.1 mb.2) (atTop ×ˢ atTop)
      (𝓝 (Homeomorph.refl OmegaOne)) := by
    apply inducing.tendsto_nhds_iff.2
    exact ContinuousMap.tendsto_nhds_compactOpen.2 fun _ hK _ hU hKU ↦ forward hK hU hKU
  have hi := hinv.tendsto.comp hc
  have htests := ContinuousMap.tendsto_nhds_compactOpen.1 (inducing.tendsto_nhds_iff.1 hi)
  have he := htests _ (tends_tip ⊥).isCompact_insert_range (Iic (tip ⊥)) (OmegaOne.isOpen_Iic _)
    (fun x hx ↦ by
      rcases hx with rfl | ⟨m, rfl⟩
      · exact le_refl (tip ⊥)
      · exact (spine_below ⊥ m).le)
  obtain ⟨⟨m, b⟩, hm⟩ := he.exists
  have hbad := hm (x := leftSeq m 0) (mem_insert_of_mem _ (mem_range_self (0 + m)))
  change (shift m b).symm (leftSeq m 0) ≤ tip ⊥ at hbad
  rw [(shift m b).symm_apply_eq.2 (shift_cross m b).symm] at hbad
  exact ((le_max_right b (tip ⊥)).trans_lt (spine_above _ 0)).not_ge hbad

/-- The countable ordinals do not have a compact-open topological homeomorphism group. -/
theorem disproved : ¬ FrontierMined.PartialMatchOmegaOneHasCompactOpenHomeoGroup :=
  fun h ↦ not_continuousAt_symm (CompactOpenHomeoGroup.continuous_symm (self := h)).continuousAt

end TopologyByExample.OpenProblems.Solutions.TbeOp5678

end
end _Consolidated_005

-- Source: TbeOp5679.lean
section _Consolidated_006

/-!
# TBE-OP-5679: the first uncountable ordinal has the homeomorphism fixed-point property

We prove `FrontierMined.PartialMatchOmegaOneHasHomeomorphismFixedPointProperty`: every
homeomorphism `h` of `ω₁` has a fixed point. Since countable sets of countable ordinals are
bounded, there is an increasing sequence `t₀ < t₁ < ⋯` such that `h` and `h⁻¹` map `[0, tₙ]` below
`tₙ₊₁`. Let `μ` be its supremum. Then `h` and `h⁻¹` map `[0, μ)` into itself, and `μ` lies in the
closure of the `tₙ`, so by continuity `h⁻¹ μ ≤ μ`. If `h⁻¹ μ < μ` then
`μ = h (h⁻¹ μ) < μ`, which is absurd; hence `h⁻¹ μ = μ` and `h μ = μ`. This is the usual
closing-off argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5679

open TopologyByExample TopologyByExample.OpenProblems Set Order

/-- A homeomorphism of `ω₁` mapping every point below `μ` below `μ`, where `μ` lies in the
closure of a set of points below it, satisfies `h μ ≤ μ`. -/
private theorem le_of_mapsTo (h : OmegaOne ≃ₜ OmegaOne) {s : Set OmegaOne} {μ : OmegaOne}
    (hs : ∀ x ∈ s, x < μ) (hmem : μ ∈ closure s) (hmaps : ∀ β < μ, h β < μ) : h μ ≤ μ := by
  have himg : h μ ∈ closure (h '' s) := mem_closure_image h.continuous.continuousAt hmem
  refine closure_minimal (t := Iic μ) ?_ isClosed_Iic himg
  rintro _ ⟨x, hx, rfl⟩
  exact (hmaps _ (hs x hx)).le

/-- TBE-OP-5679 holds: every homeomorphism of `ω₁` fixes the supremum of a closing-off
sequence. -/
theorem proved : FrontierMined.PartialMatchOmegaOneHasHomeomorphismFixedPointProperty := by
  refine ⟨fun h ↦ ?_⟩
  have hb : ∀ y : OmegaOne, ∃ b, ∀ z ≤ y, h z ≤ b ∧ h.symm z ≤ b := fun y ↦ by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      (((OmegaOne.countable_Iic y).image h).union ((OmegaOne.countable_Iic y).image h.symm))
    exact ⟨b, fun z hz ↦ ⟨hb (Or.inl ⟨z, hz, rfl⟩), hb (Or.inr ⟨z, hz, rfl⟩)⟩⟩
  choose b hb using hb
  let t : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun _ y ↦ succ (max y (b y))) n
  have hts : ∀ n, t (n + 1) = succ (max (t n) (b (t n))) := fun _ ↦ rfl
  have hstep : ∀ n, t n < t (n + 1) ∧ b (t n) < t (n + 1) := fun n ↦ by
    rw [hts]
    exact ⟨(le_max_left _ _).trans_lt (lt_succ _), (le_max_right _ _).trans_lt (lt_succ _)⟩
  have hmono : StrictMono t := strictMono_nat_of_lt_succ fun n ↦ (hstep n).1
  have hbdd : BddAbove (range t) := OmegaOne.bddAbove_of_countable (countable_range t)
  have hlt : ∀ n, t n < ⨆ n, t n := fun n ↦
    (hmono n.lt_succ_self).trans_le (le_ciSup hbdd (n + 1))
  have hex : ∀ β < ⨆ n, t n, ∃ n, β < t n := fun β hβ ↦ exists_lt_of_lt_ciSup hβ
  have hmem : (⨆ n, t n) ∈ closure (range t) :=
    (isLUB_ciSup hbdd).mem_closure (range_nonempty t)
  generalize ⨆ n, t n = μ at hlt hex hmem
  have hmaps : ∀ β < μ, h β < μ ∧ h.symm β < μ := fun β hβ ↦ by
    obtain ⟨n, hn⟩ := hex β hβ
    have := hb (t n) β hn.le
    exact ⟨this.1.trans_lt ((hstep n).2.trans (hlt (n + 1))),
      this.2.trans_lt ((hstep n).2.trans (hlt (n + 1)))⟩
  have hs : ∀ x ∈ range t, x < μ := by
    rintro _ ⟨n, rfl⟩
    exact hlt n
  have h2 : h.symm μ ≤ μ := le_of_mapsTo h.symm hs hmem fun β hβ ↦ (hmaps β hβ).2
  refine ⟨μ, ?_⟩
  rcases h2.lt_or_eq with h2 | h2
  · have := (hmaps _ h2).1
    simp only [Homeomorph.apply_symm_apply, lt_self_iff_false] at this
  · have := congrArg h h2
    simpa only [Homeomorph.apply_symm_apply] using this.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp5679

end
end _Consolidated_006

-- Source: TbeOp5686.lean
section _Consolidated_007

/-!
# TBE-OP-5686: `ω₁` tail extension of the long circle is not separable

`OmegaOneTailLongCircle` is `RightOrderOmegaOneTail (OnePoint OpenLongRay)`. Both
`RightOrderOmegaOneTail.inl` and `OnePoint.coe` are open embeddings, so separability of
`OmegaOneTailLongCircle` would imply separability of `OpenLongRay`. However, any countable subset
of `OpenLongRay` is bounded above in `LongRay`, leaving a nonempty open ray `Ioi b` disjoint from
it. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5686

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5686: `OmegaOneTailLongCircle` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchOmegaOneTailLongCircleHasSeparable := by
  intro h
  have : SeparableSpace OmegaOneTailLongCircle := h
  obtain ⟨D, hDcount, hDdense⟩ := exists_countable_dense OmegaOneTailLongCircle
  let f : OpenLongRay → OmegaOneTailLongCircle :=
    fun x ↦ RightOrderOmegaOneTail.inl (x : OnePoint OpenLongRay)
  have hfopen : IsOpenEmbedding f :=
    RightOrderOmegaOneTail.isOpenEmbedding_inl.comp OnePoint.isOpenEmbedding_coe
  have hScount : (Subtype.val '' (f ⁻¹' D) : Set LongRay).Countable :=
    (hDcount.preimage hfopen.injective).image Subtype.val
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable hScount
  obtain ⟨c, hbc⟩ := exists_gt b
  have hc_pos : (⊥ : LongRay) < c := bot_le.trans_lt hbc
  let U : Set OpenLongRay := { x | b < x.val }
  have hUopen : IsOpen U := isOpen_Ioi.preimage continuous_subtypeVal
  have hUne : U.Nonempty := ⟨⟨c, hc_pos⟩, hbc⟩
  obtain ⟨z, ⟨x, hxU, rfl⟩, hzD⟩ :=
    hDdense.inter_open_nonempty (f '' U) (hfopen.isOpenMap U hUopen) (hUne.image f)
  have hxle : x.val ≤ b := hb ⟨x, hzD, rfl⟩
  exact (not_lt.2 hxle) hxU

end TopologyByExample.OpenProblems.Solutions.TbeOp5686

end
end _Consolidated_007

-- Source: TbeOp5688.lean
section _Consolidated_008

/-!
# TBE-OP-5688: the one-point compactification of `ℚ` has a non-abelian homeomorphism group

We prove `¬ FrontierMined.PartialMatchOpcRationalsHasAbelianHomeomorphismGroup`. Every
homeomorphism of `ℚ` extends to a homeomorphism of `OnePoint ℚ` fixing the point at infinity
(`Homeomorph.onePointCongr`). The extensions of the translation `q ↦ q + 1` and of the negation
`q ↦ -q` do not commute: composed in one order they send `0` to `-1`, in the other to `1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5688

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5688 fails: the homeomorphism group of `OnePoint ℚ` is not abelian. -/
theorem disproved : ¬ FrontierMined.PartialMatchOpcRationalsHasAbelianHomeomorphismGroup := by
  intro h
  have hc := congrArg (fun k : OnePoint ℚ ≃ₜ OnePoint ℚ ↦ k ((0 : ℚ) : OnePoint ℚ))
    (h.out (Homeomorph.addRight (1 : ℚ)).onePointCongr (Homeomorph.neg ℚ).onePointCongr)
  simp only [Homeomorph.trans_apply, Homeomorph.onePointCongr_apply] at hc
  change Option.map Neg.neg (Option.map (fun x : ℚ ↦ x + 1) (some 0)) =
    Option.map (fun x : ℚ ↦ x + 1) (Option.map Neg.neg (some 0)) at hc
  norm_num at hc

end TopologyByExample.OpenProblems.Solutions.TbeOp5688

end
end _Consolidated_008

-- Source: TbeOp5692.lean
section _Consolidated_009

/-!
# Local connectedness distinguishes the poles of the oscillatory graph

At a continuity point of the oscillation, the graph over small open intervals gives a
connected neighbourhood basis. Conversely, a connected open neighbourhood projects to an
interval containing points on both sides of the base point. A basis of such neighbourhoods
would give continuity of the graph parametrization there. Thus the rational poles are
topologically distinguishable from all other graph points.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions
namespace OscillatoryHomogeneity

open OscillatoryGraph

/-- Every open neighbourhood of this point contains a smaller open connected neighbourhood. -/
public def HasConnectedBasis {X : Type*} [TopologicalSpace X] (p : X) : Prop :=
  ∀ U : Set X, IsOpen U → p ∈ U →
    ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ IsPreconnected V ∧ V ⊆ U

/-- Local connectedness at a point is invariant under homeomorphisms. -/
public theorem HasConnectedBasis.map {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {p : X} (hp : HasConnectedBasis p) (h : X ≃ₜ Y) : HasConnectedBasis (h p) := by
  intro U hU hpU
  obtain ⟨V, hV, hpV, hc, hVU⟩ := hp (h ⁻¹' U) (hU.preimage h.continuous) hpU
  exact ⟨h '' V, h.isOpenMap _ hV, mem_image_of_mem h hpV, hc.image h h.continuous.continuousOn,
    image_subset_iff.mpr hVU⟩

private theorem tendsto_points {u : ℕ → ℝ} {x : ℝ}
    (hu : Tendsto u atTop (𝓝 x))
    (hv : Tendsto (fun n ↦ oscillation (u n)) atTop (𝓝 (oscillation x))) :
    Tendsto (fun n ↦ point (u n)) atTop (𝓝 (point x)) :=
  tendsto_subtype_rng.mpr (hu.prodMk_nhds hv)

/-- A connected neighbourhood projects onto an ordinary neighbourhood in the line. -/
public theorem projection_image_mem_nhds {x : ℝ} {V : Set Space}
    (hV : V ∈ 𝓝 (point x)) (hc : IsPreconnected V) : projection '' V ∈ 𝓝 x := by
  obtain ⟨u, hu, hux, huy⟩ := left_approach x
  obtain ⟨v, hv, hvx, hvy⟩ := right_approach x
  obtain ⟨i, hi⟩ := ((tendsto_points hux huy).eventually hV).exists
  obtain ⟨j, hj⟩ := ((tendsto_points hvx hvy).eventually hV).exists
  apply mem_of_superset (Ioo_mem_nhds (hu i) (hv j))
  have hI := hc.image projection continuous_projection.continuousOn
  exact Ioo_subset_Icc_self.trans (hI.Icc_subset
    (mem_image_of_mem projection hi) (mem_image_of_mem projection hj))

/-- A graph point has a connected neighbourhood basis exactly at a continuity point of the sum. -/
public theorem hasConnectedBasis_iff (x : ℝ) :
    HasConnectedBasis (point x) ↔ ContinuousAt oscillation x := by
  constructor
  · intro h
    have hp : ContinuousAt point x := by
      apply tendsto_def.mpr
      intro U hU
      obtain ⟨W, hWU, hW, hxW⟩ := mem_nhds_iff.mp hU
      obtain ⟨V, hVo, hxV, hc, hVW⟩ := h W hW hxW
      apply mem_of_superset (projection_image_mem_nhds (hVo.mem_nhds hxV) hc)
      rintro y ⟨p, hpV, rfl⟩
      exact (show point (projection p) ∈ U by rw [point_projection]; exact hWU (hVW hpV))
    exact (continuous_snd.comp continuous_subtypeVal).continuousAt.comp hp
  · intro hc U hU hxU
    have hp : ContinuousAt point x := tendsto_subtype_rng.mpr (continuousAt_id.prodMk hc)
    obtain ⟨a, b, hab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hp (hU.mem_nhds hxU))
    refine ⟨projection ⁻¹' Ioo a b, isOpen_Ioo.preimage continuous_projection, hab,
      isPreconnected_preimage_projection isOpen_Ioo isPreconnected_Ioo, ?_⟩
    intro p hpI
    simpa only [mem_preimage, point_projection] using hsub hpI

end OscillatoryHomogeneity

open OscillatoryGraph OscillatoryHomogeneity

/-- The oscillatory graph is locally connected at irrational abscissas and fails to be
locally connected at its rational poles. Consequently it is not homogeneous. -/
public theorem TbeOp5692.disproved :
    ¬FrontierMined.PartialMatchOscillatoryPunctiformGraphHasHomogeneous := by
  intro h
  let x : ℝ := √2
  have hc := continuousAt_oscillation (x := x) (fun n ↦ irrational_sqrt_two.ne_rat _)
  obtain ⟨e, he⟩ := h.out (point x) (point (rational 0))
  have hlocal := ((hasConnectedBasis_iff x).mpr hc).map e
  rw [he] at hlocal
  exact not_continuousAt_oscillation_pole 0 ((hasConnectedBasis_iff _).mp hlocal)

end TopologyByExample.OpenProblems.Solutions

end _Consolidated_009

-- Source: TbeOp5694.lean
section _Consolidated_010

/-!
# TBE-OP-5694: the oscillatory punctiform graph is punctiform

We prove `FrontierMined.PartialMatchOscillatoryPunctiformGraphHasPunctiform`: every compact
connected subset of the oscillatory graph has at most one point. This is the library's
`OscillatoryGraph.subsingleton_of_isCompact_of_isPreconnected`: a compact connected subset of the
graph projects to a compact interval on which the oscillating function would have to be
continuous, which it is not on any nondegenerate interval.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5694

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5694 holds: the oscillatory punctiform graph is punctiform. -/
theorem proved : FrontierMined.PartialMatchOscillatoryPunctiformGraphHasPunctiform :=
  ⟨fun _ hK hKc ↦ OscillatoryGraph.subsingleton_of_isCompact_of_isPreconnected hK hKc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5694

end
end _Consolidated_010

-- Source: TbeOp5695.lean
section _Consolidated_011

/-!
# TBE-OP-5695: the Euclidean plane is strongly 2-homogeneous

We prove `FrontierMined.PartialMatchPlaneHasStrongly2Homogeneous`: the plane `ℝ × ℝ` is strongly
2-homogeneous. Given distinct points `x₁, x₂` and distinct points `y₁, y₂`, a linear automorphism
`A` of the plane sends `x₂ - x₁` to `y₂ - y₁`, and the affine map `z ↦ y₁ + A (z - x₁)` is a
homeomorphism sending `x₁ ↦ y₁` and `x₂ ↦ y₂`. A standard argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5695

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5695 holds: the Euclidean plane is strongly 2-homogeneous, by affine maps. -/
theorem proved : FrontierMined.PartialMatchPlaneHasStrongly2Homogeneous :=
  Solutions.LinearHomeomorphisms.stronglyTwoHomogeneousSpace_of_separatingDual (ℝ × ℝ)

end TopologyByExample.OpenProblems.Solutions.TbeOp5695

end
end _Consolidated_011

-- Source: TbeOp5696.lean
section _Consolidated_012

/-!
# TBE-OP-5696: the sum of a point and the Sierpiński space has the fixed-point property
for homeomorphisms

We prove that every autohomeomorphism of the sum of a point and the Sierpiński space (`Unit ⊕ Prop`)
has a fixed point: the isolated point `inl ()` is the only point whose singleton is both open and
closed, since in the Sierpiński space the only open set containing `False` is the whole space, so
no singleton of `Prop` is clopen. Hence every homeomorphism fixes `inl ()`. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5696

open TopologyByExample TopologyByExample.OpenProblems
open Set


/-- No singleton of the Sierpiński space is both open and has open complement. -/
private theorem not_clopen_singleton (p : Prop) :
    ¬ (IsOpen ({p} : Set Prop) ∧ IsOpen ({p}ᶜ : Set Prop)) := by
  rintro ⟨h1, h2⟩
  have key : ∀ U : Set Prop, IsOpen U → False ∈ U → U = univ := fun U hU hF ↦ by
    have := hU.mem_nhds hF
    rwa [nhds_false, Filter.mem_top] at this
  by_cases hF : False ∈ ({p} : Set Prop)
  · have hT : True ∈ ({p} : Set Prop) := (key _ h1 hF).symm ▸ mem_univ _
    have hTF : True = False := (mem_singleton_iff.1 hT).trans (mem_singleton_iff.1 hF).symm
    exact hTF ▸ trivial
  · have := (key _ h2 hF).symm ▸ mem_univ p
    exact this rfl

/-- TBE-OP-5696 holds: every autohomeomorphism of `Unit ⊕ Prop` fixes the isolated point. -/
theorem proved :
    FrontierMined.PartialMatchPointPlusSierpinskiHasHomeomorphismFixedPointProperty := by
  refine ⟨fun h ↦ ⟨Sum.inl (), ?_⟩⟩
  rcases hx : h (Sum.inl ()) with u | p
  · cases u; rfl
  · exfalso
    apply not_clopen_singleton p
    have e1 : ({p} : Set Prop) = Sum.inr ⁻¹' (h.symm ⁻¹' range Sum.inl) := by
      ext q
      simp only [mem_singleton_iff, mem_preimage, mem_range]
      constructor
      · rintro rfl
        exact ⟨(), by rw [← hx, Homeomorph.symm_apply_apply]⟩
      · rintro ⟨u, hu⟩
        cases u
        have : Sum.inr q = h (Sum.inl ()) := by rw [hu, Homeomorph.apply_symm_apply]
        rw [hx] at this
        exact Sum.inr_injective this
    have e2 : ({p}ᶜ : Set Prop) = Sum.inr ⁻¹' (h.symm ⁻¹' range Sum.inr) := by
      ext q
      simp only [mem_compl_iff, mem_singleton_iff, mem_preimage, mem_range]
      constructor
      · intro hq
        rcases hy : h.symm (Sum.inr q) with u | r
        · exfalso
          cases u
          apply hq
          have : Sum.inr q = h (Sum.inl ()) := by rw [← hy, Homeomorph.apply_symm_apply]
          rw [hx] at this
          exact Sum.inr_injective this
        · exact ⟨r, rfl⟩
      · rintro ⟨r, hr⟩ rfl
        have : h.symm (Sum.inr q) = Sum.inl () := by rw [← hx, Homeomorph.symm_apply_apply]
        rw [this] at hr
        exact Sum.inr_ne_inl hr
    rw [e2, e1]
    exact ⟨(isOpen_range_inl.preimage h.symm.continuous).preimage continuous_inr,
      (isOpen_range_inr.preimage h.symm.continuous).preimage continuous_inr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5696

end
end _Consolidated_012

-- Source: TbeOp5698.lean
section _Consolidated_013

/-!
# TBE-OP-5698: the pseudo-arc is not strongly 2-homogeneous

We disprove `FrontierMined.PartialMatchPseudoArcHasStrongly2Homogeneous`. Because the pseudo-arc
is a nondegenerate indecomposable continuum, every composant is dense and proper. Picking two
distinct points `x₁, x₂` in the same composant and two points `y₁, y₂` in distinct composants,
no autohomeomorphism can carry `(x₁, x₂)` to `(y₁, y₂)` since homeomorphisms preserve membership
in composants.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5698

open Set TopologyByExample TopologyByExample.OpenProblems

/-- Homeomorphisms preserve membership in composants. -/
private theorem mem_composant_of_homeomorph {X : Type*} [TopologicalSpace X]
    (h : X ≃ₜ X) {x y : X} (hy : y ∈ composant x) : h y ∈ composant (h x) := by
  obtain ⟨K, hKc, hKconn, hKp, hxK, hyK⟩ := hy
  refine ⟨h '' K, hKc.image h.continuous, hKconn.image h h.continuous.continuousOn, ?_,
    ⟨x, hxK, rfl⟩, ⟨y, hyK, rfl⟩⟩
  intro huniv
  apply hKp
  ext z
  simp only [mem_univ, iff_true]
  have hz : h z ∈ h '' K := huniv ▸ mem_univ (h z)
  obtain ⟨w, hwK, hwz⟩ := hz
  exact h.injective hwz ▸ hwK

/-- TBE-OP-5698 fails: the pseudo-arc is not strongly 2-homogeneous because homeomorphisms
preserve composants, yet the pseudo-arc has distinct points both in the same composant and in
distinct composants. -/
theorem disproved : ¬FrontierMined.PartialMatchPseudoArcHasStrongly2Homogeneous := by
  intro hS2H
  let P := PseudoArcConstruction.Space
  obtain ⟨x₁⟩ := (inferInstance : Nonempty P)
  obtain ⟨w, hwx₁⟩ := exists_ne x₁
  obtain ⟨x₂, hx₂ne, hx₂comp⟩ :=
    (dense_composant x₁).inter_open_nonempty ({x₁}ᶜ : Set P) isClosed_singleton.isOpen_compl
      ⟨w, hwx₁⟩
  have hcomp_ne : composant x₁ ≠ univ :=
    PolishSpaces.pseudoArc_indecomposable.composant_ne_univ x₁
  obtain ⟨y₂, hy₂⟩ := (ne_univ_iff_exists_notMem _).mp hcomp_ne
  have hy₂ne : x₁ ≠ y₂ := fun heq ↦ hy₂ (heq ▸ mem_composant_self x₁)
  obtain ⟨h, hx₁y₁, hx₂y₂⟩ := hS2H.out x₁ x₂ x₁ y₂ (Ne.symm hx₂ne) hy₂ne
  have hmem : h x₂ ∈ composant (h x₁) := mem_composant_of_homeomorph h hx₂comp
  rw [hx₁y₁, hx₂y₂] at hmem
  exact hy₂ hmem

end TopologyByExample.OpenProblems.Solutions.TbeOp5698

end
end _Consolidated_013

-- Source: TbeOp5699.lean
section _Consolidated_014

/-!
# TBE-OP-5699: the pseudo-arc is not strongly locally homogeneous

We disprove `FrontierMined.PartialMatchPseudoArcHasStronglyLocallyHomogeneous`. Since the
pseudo-arc is a compact metrizable continuum, strong local homogeneity would imply countable dense
homogeneity (via `countableDenseHomogeneous_of_stronglyLocallyHomogeneous`), which by Ungar's
theorem (`PolishSpaces.connected_locallyCompact_polish_cdh_locallyConnected`) would force local
connectedness, contradicting `PseudoArcConstruction.not_locallyConnectedSpace`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5699

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StronglyLocallyHomogeneousCdh

/-- TBE-OP-5699 fails: the pseudo-arc is compact, connected, metrizable, and not locally
connected, so by Ungar's theorem it is not countable dense homogeneous and hence not strongly
locally homogeneous. -/
theorem disproved : ¬FrontierMined.PartialMatchPseudoArcHasStronglyLocallyHomogeneous := by
  intro hSLH
  have _ : StronglyLocallyHomogeneousSpace PseudoArcConstruction.Space := hSLH
  have _ : TopologicalSpace.IsCompletelyMetrizableSpace PseudoArcConstruction.Space :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  have _ : CountableDenseHomogeneousSpace PseudoArcConstruction.Space :=
    countableDenseHomogeneous_of_stronglyLocallyHomogeneous
  exact PseudoArcConstruction.not_locallyConnectedSpace
    PolishSpaces.connected_locallyCompact_polish_cdh_locallyConnected

end TopologyByExample.OpenProblems.Solutions.TbeOp5699

end
end _Consolidated_014

-- Source: TbeOp5700.lean
section _Consolidated_015


/-!
# Solution to TBE-OP-5700

We disprove `FrontierMined.PartialMatchPseudoArcHasTorsionHomeomorphismGroup`: the homeomorphism
group of the pseudo-arc is not torsion.

## Proof

Pick two points `p, q` in distinct composants of the pseudo-arc `P`. Choose a taut covering chain
`C_raw` from `p` to `q` of mesh `< min 1 (dist p q / 4)` (so `C_raw.length ≥ 3`), pick a point
`x₀ ∈ C_raw.link 0` with `x₀ ≠ p`, and choose a much finer taut covering chain `D_raw` from `p`
to `q` of length `M ≥ C_raw.length` whose first two link closures satisfy
`F := closure (D_raw.link 0) ∪ closure (D_raw.link 1) ⊆ C_raw.link 0` and `x₀ ∉ F`.

Subdividing `C_raw` monotonically to length `M` so that indices `0, 1` map to `0, 1` and all
indices `k ≥ 2` map to `≥ 2` gives a base stage `S₀ = (C₀, D_raw)` for Bing's back-and-forth
construction (`exists_backAndForth_step` + `exists_chainSystem_map`). The resulting
autohomeomorphism `h : P ≃ₜ P` sends every point of `C_raw.link 0` into `F`. In particular,
`h '' F ⊆ F`, `h x₀ ∈ F`, and `x₀ ∉ F`, which precludes `h^[n] = id` for every `n > 0`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5700

open Set Topology TopologicalSpace PolishSpaces

noncomputable section

private abbrev PA : Type := PseudoArcConstruction.Space

/-- Along a taut covering chain of mesh `< ε` starting at `p` and ending at `q`, the distance
`dist p q` is bounded by `C.length * ε`. -/
private lemma dist_lt_length_mul_of_hasMesh {C : TautCoverChain PA} {ε : ℝ}
    (hmesh : C.HasMesh ε) {p q : PA}
    (hp : p ∈ C.link ⟨0, C.length_pos⟩)
    (hq : q ∈ C.link ⟨C.length - 1, Nat.sub_lt C.length_pos Nat.zero_lt_one⟩) :
    dist p q < (C.length : ℝ) * ε := by
  have hwalk : ∀ k : ℕ, (hk : k < C.length) → ∀ z ∈ C.link ⟨k, hk⟩,
      dist p z < ((k + 1 : ℕ) : ℝ) * ε := by
    intro k
    induction k with
    | zero =>
      intro hk z hz
      simpa only [zero_add, Nat.cast_one, one_mul] using hmesh ⟨0, hk⟩ p hp z hz
    | succ k ih =>
      intro hk z hz
      have hk' : k < C.length := Nat.lt_of_succ_lt hk
      have hinter : (C.link ⟨k, hk'⟩ ∩ C.link ⟨k + 1, hk⟩).Nonempty := by
        rw [C.inter_nonempty]
        dsimp only
        omega
      obtain ⟨w, hw1, hw2⟩ := hinter
      have hpw : dist p w < ((k + 1 : ℕ) : ℝ) * ε := ih hk' w hw1
      have hwz : dist w z < ε := hmesh ⟨k + 1, hk⟩ w hw2 z hz
      have htri : dist p z ≤ dist p w + dist w z := dist_triangle p w z
      have hcast : (((k + 1 + 1 : ℕ) : ℝ)) * ε = ((k + 1 : ℕ) : ℝ) * ε + ε := by
        push_cast; ring
      linarith
  have h1 := hwalk (C.length - 1) (Nat.sub_lt C.length_pos Nat.zero_lt_one) q hq
  have hlen : C.length - 1 + 1 = C.length := Nat.sub_add_cancel C.length_pos
  rwa [hlen] at h1

/-- Running Bing's back-and-forth construction from an explicit stage `0` produces an
autohomeomorphism whose stage-`0` link map sends each `x ∈ S0.C.link s` into
`closure (S0.D.link s)`. -/
private lemma homeomorph_of_stage0 {p q : PA} (hpq : q ∉ composant p)
    (S0 : BackAndForthStage p q p q 0) :
    ∃ h : PA ≃ₜ PA, ∀ x : PA,
      h x ∈ ⋃ (s : Fin S0.C.length) (_ : x ∈ S0.C.link s),
        closure (S0.D.link (finCongr S0.len_eq s)) := by
  let step : ∀ m, BackAndForthStage p q p q m → BackAndForthStage p q p q (m + 1) :=
    fun _ S ↦ Classical.choose (exists_backAndForth_step hpq hpq S)
  let S : ∀ m, BackAndForthStage p q p q m := Nat.rec S0 step
  have hstep : ∀ m, ∃ r : Fin (S (m + 1)).C.length → Fin (S m).C.length,
      (∀ j, closure ((S (m + 1)).C.link j) ⊆ (S m).C.link (r j)) ∧
      (∀ j, closure ((S (m + 1)).D.link (finCongr (S (m + 1)).len_eq j)) ⊆
        (S m).D.link (finCongr (S m).len_eq (r j))) := fun m ↦
    Classical.choose_spec (exists_backAndForth_step hpq hpq (S m))
  choose rMap hCref hDref using hstep
  obtain ⟨f, hf_cont, hf_mem, hf_uniq⟩ :=
    exists_chainSystem_map (fun m ↦ (S m).C) (fun m ↦ (S m).D) (fun m ↦ (S m).len_eq)
      (fun m ↦ (S m).D_mesh) rMap hCref hDref
  let rMap' : ∀ m, Fin (S (m + 1)).D.length → Fin (S m).D.length := fun m j ↦
    finCongr (S m).len_eq (rMap m (finCongr (S (m + 1)).len_eq.symm j))
  have hDref' : ∀ m (j : Fin (S (m + 1)).D.length),
      closure ((S (m + 1)).D.link j) ⊆ (S m).D.link (rMap' m j) := fun m j ↦ by
    simpa only [finCongr_apply, Fin.cast_cast, Fin.cast_eq_self,
        rMap'] using hDref m (finCongr (S (m + 1)).len_eq.symm j)
  have hCref' : ∀ m (j : Fin (S (m + 1)).D.length),
      closure ((S (m + 1)).C.link (finCongr (S (m + 1)).len_eq.symm j)) ⊆
        (S m).C.link (finCongr (S m).len_eq.symm (rMap' m j)) := fun m j ↦ by
    simpa only [finCongr_apply, Fin.cast_cast, Fin.cast_eq_self,
        rMap'] using hCref m (finCongr (S (m + 1)).len_eq.symm j)
  obtain ⟨g, hg_cont, hg_mem, hg_uniq⟩ :=
    exists_chainSystem_map (fun m ↦ (S m).D) (fun m ↦ (S m).C) (fun m ↦ (S m).len_eq.symm)
      (fun m ↦ (S m).C_mesh) rMap' hDref' hCref'
  have hgf : ∀ x, g (f x) = x := fun x ↦ by
    symm
    apply hg_uniq (f x) x
    intro m
    obtain ⟨j, hxj, hfj⟩ := mem_iUnion₂.mp (hf_mem (m + 1) x)
    refine mem_iUnion₂.mpr ⟨finCongr (S m).len_eq (rMap m j), hDref m j hfj, ?_⟩
    simpa only [finCongr_apply, Fin.cast_cast,
        Fin.cast_eq_self] using subset_closure (hCref m j (subset_closure hxj))
  have hfg : ∀ y, f (g y) = y := fun y ↦ by
    symm
    apply hf_uniq (g y) y
    intro m
    obtain ⟨j, hyj, hgj⟩ := mem_iUnion₂.mp (hg_mem (m + 1) y)
    refine mem_iUnion₂.mpr ⟨finCongr (S m).len_eq.symm (rMap' m j), hCref' m j hgj, ?_⟩
    simpa only [finCongr_apply, Fin.cast_cast,
        Fin.cast_eq_self] using subset_closure (hDref' m j (subset_closure hyj))
  let h : PA ≃ₜ PA :=
    { toFun := f
      invFun := g
      left_inv := hgf
      right_inv := hfg
      continuous_toFun := hf_cont
      continuous_invFun := hg_cont }
  exact ⟨h, hf_mem 0⟩

open FrontierMined in
/-- The homeomorphism group of the pseudo-arc is not torsion. -/
theorem solution : ¬PartialMatchPseudoArcHasTorsionHomeomorphismGroup := by
  intro hTors
  obtain ⟨p, _, _⟩ := exists_pair_ne PA
  have hne_p : composant p ≠ univ := pseudoArc_indecomposable.composant_ne_univ p
  obtain ⟨q, hpq⟩ : ∃ q : PA, q ∉ composant p := by
    by_contra hall; push Not at hall
    exact hne_p (eq_univ_of_forall hall)
  have hpneq : p ≠ q := fun h ↦ hpq (h ▸ mem_composant_self p)
  have hd_pos : 0 < dist p q := dist_pos.2 hpneq
  -- Step 1: Build coarse chain C_raw with length ≥ 4.
  let εC : ℝ := min 1 (dist p q / 4)
  have hεC : 0 < εC := lt_min zero_lt_one (by positivity)
  obtain ⟨Craw, hCraw2, hCraw_mesh, hCraw_p, hCraw_q⟩ :=
    exists_tautCoverChain_endpoints hpq hεC
  have hp_Craw0 : p ∈ Craw.link ⟨0, Craw.length_pos⟩ := by
    obtain ⟨s, hs⟩ := Craw.exists_mem p
    have hs0 : s = ⟨0, Craw.length_pos⟩ := Fin.ext (hCraw_p s hs)
    exact hs0 ▸ hs
  have hq_CrawLast :
      q ∈ Craw.link ⟨Craw.length - 1, Nat.sub_lt Craw.length_pos Nat.zero_lt_one⟩ := by
    obtain ⟨s, hs⟩ := Craw.exists_mem q
    have hsl : s = ⟨Craw.length - 1, Nat.sub_lt Craw.length_pos Nat.zero_lt_one⟩ :=
      Fin.ext (hCraw_q s hs)
    exact hsl ▸ hs
  have hCraw_len : 4 ≤ Craw.length := by
    have hlt := dist_lt_length_mul_of_hasMesh hCraw_mesh hp_Craw0 hq_CrawLast
    have hεC_le : εC ≤ dist p q / 4 := min_le_right _ _
    have h1 : dist p q < (Craw.length : ℝ) * (dist p q / 4) :=
      lt_of_lt_of_le hlt (mul_le_mul_of_nonneg_left hεC_le (Nat.cast_nonneg _))
    have h2 : (4 : ℝ) < (Craw.length : ℝ) := by
      have : (4 : ℝ) * dist p q < (Craw.length : ℝ) * dist p q := by linarith
      exact lt_of_mul_lt_mul_right this hd_pos.le
    have h3 : 4 < Craw.length := Nat.cast_lt.1 h2
    omega
  -- Step 2: Pick x₀ ∈ Craw.link 0 distinct from p and r > 0 with ball p r ⊆ Craw.link 0.
  have hCraw0_open : IsOpen (Craw.link ⟨0, Craw.length_pos⟩) := Craw.isOpen_link _
  obtain ⟨r, hr_pos, hr_sub⟩ := Metric.isOpen_iff.1 hCraw0_open p hp_Craw0
  have hex_x0 : ∃ x0 : PA, x0 ∈ Craw.link ⟨0, Craw.length_pos⟩ ∧ x0 ≠ p := by
    by_contra hall
    push Not at hall
    have hsing : Craw.link ⟨0, Craw.length_pos⟩ = {p} :=
      Subset.antisymm (fun z hz ↦ mem_singleton_iff.2 (hall z hz))
        (singleton_subset_iff.2 hp_Craw0)
    have hopen_p : IsOpen ({p} : Set PA) := hsing ▸ hCraw0_open
    have hclopen_p : IsClopen ({p} : Set PA) := ⟨isClosed_singleton, hopen_p⟩
    have huniv : ({p} : Set PA) = univ :=
      (isClopen_iff.1 hclopen_p).resolve_left (Set.singleton_nonempty p).ne_empty
    exact hpneq (mem_singleton_iff.1 (huniv ▸ mem_univ q)).symm
  obtain ⟨x0, hx0_mem, hx0_ne⟩ := hex_x0
  have hdx0_pos : 0 < dist x0 p := dist_pos.2 hx0_ne
  -- Step 3: Build fine chain D_raw with D_raw.length ≥ Craw.length and small first two links.
  let εD : ℝ := min (min 1 (dist p q / ((Craw.length : ℝ) + 1))) (min (r / 4) (dist x0 p / 4))
  have hεD : 0 < εD := lt_min (lt_min zero_lt_one (by positivity))
    (lt_min (by positivity) (by positivity))
  obtain ⟨Draw, hDraw2, hDraw_mesh, hDraw_p, hDraw_q⟩ :=
    exists_tautCoverChain_endpoints hpq hεD
  have hp_Draw0 : p ∈ Draw.link ⟨0, Draw.length_pos⟩ := by
    obtain ⟨s, hs⟩ := Draw.exists_mem p
    have hs0 : s = ⟨0, Draw.length_pos⟩ := Fin.ext (hDraw_p s hs)
    exact hs0 ▸ hs
  have hq_DrawLast :
      q ∈ Draw.link ⟨Draw.length - 1, Nat.sub_lt Draw.length_pos Nat.zero_lt_one⟩ := by
    obtain ⟨s, hs⟩ := Draw.exists_mem q
    have hsl : s = ⟨Draw.length - 1, Nat.sub_lt Draw.length_pos Nat.zero_lt_one⟩ :=
      Fin.ext (hDraw_q s hs)
    exact hsl ▸ hs
  have hDraw_len : Craw.length ≤ Draw.length := by
    have hlt := dist_lt_length_mul_of_hasMesh hDraw_mesh hp_Draw0 hq_DrawLast
    have hεD_le : εD ≤ dist p q / ((Craw.length : ℝ) + 1) :=
      (min_le_left _ _).trans (min_le_right _ _)
    have h1 : dist p q < (Draw.length : ℝ) * (dist p q / ((Craw.length : ℝ) + 1)) :=
      lt_of_lt_of_le hlt (mul_le_mul_of_nonneg_left hεD_le (Nat.cast_nonneg _))
    have hpos_den : (0 : ℝ) < (Craw.length : ℝ) + 1 := by positivity
    have h2 : ((Craw.length : ℝ) + 1) * dist p q < (Draw.length : ℝ) * dist p q := by
      rw [← mul_div_assoc, lt_div_iff₀ hpos_den] at h1
      linarith
    have h3 : (Craw.length : ℝ) + 1 < (Draw.length : ℝ) := lt_of_mul_lt_mul_right h2 hd_pos.le
    have h4 : Craw.length + 1 < Draw.length := by exact_mod_cast h3
    omega
  -- Step 4: Subdivide Craw to length M = Draw.length preserving indices 0, 1 vs ≥ 2.
  let M : ℕ := Draw.length
  let sC : Fin M → Fin Craw.length := fun i ↦ ⟨min i.val (Craw.length - 1), by omega⟩
  have hsC_mono : Monotone sC := fun a b hab ↦ by
    change min a.val (Craw.length - 1) ≤ min b.val (Craw.length - 1)
    have : a.val ≤ b.val := hab; omega
  have hsC_walk : IsWalk sC := fun i hi ↦ by dsimp only [sC]; omega
  obtain ⟨C0, hC0len, hC0p, hC0q, hC0sub⟩ := Craw.exists_monotone_subdivision hCraw2 hCraw_p hCraw_q
    hDraw2 sC hsC_mono hsC_walk (by simp [sC]) (by dsimp [sC]; omega)
  have hC0_mesh : C0.HasMesh (1 / ((0 : ℕ) + 1 : ℝ)) := by
    intro i x hx y hy
    have h1 := hCraw_mesh (sC (finCongr hC0len i)) x (hC0sub i (subset_closure hx))
      y (hC0sub i (subset_closure hy))
    have hle : εC ≤ 1 / ((0 : ℕ) + 1 : ℝ) := by
      norm_num
      exact min_le_left _ _
    exact lt_of_lt_of_le h1 hle
  have hDraw_mesh1 : Draw.HasMesh (1 / ((0 : ℕ) + 1 : ℝ)) := by
    intro i x hx y hy
    have h1 := hDraw_mesh i x hx y hy
    have hle : εD ≤ 1 / ((0 : ℕ) + 1 : ℝ) := by
      norm_num
      exact (min_le_left _ _).trans (min_le_left _ _)
    exact lt_of_lt_of_le h1 hle
  -- Step 5: Run Bing's back-and-forth from S0 = (C0, Draw) to build h : PA ≃ₜ PA.
  let S0 : BackAndForthStage p q p q 0 :=
    ⟨C0, Draw, by omega, hC0len, hC0_mesh, hDraw_mesh1, hC0p, hC0q, hDraw_p, hDraw_q⟩
  obtain ⟨h, hh_mem⟩ := homeomorph_of_stage0 hpq S0
  -- Step 6: Show F = closure (Draw.link 0) ∪ closure (Draw.link 1) satisfies
  -- F ⊆ Craw.link 0, x0 ∉ F, and h '' Craw.link 0 ⊆ F.
  let idx0 : Fin Draw.length := ⟨0, Draw.length_pos⟩
  let idx1 : Fin Draw.length := ⟨1, by omega⟩
  let F : Set PA := closure (Draw.link idx0) ∪ closure (Draw.link idx1)
  have hF_ball : F ⊆ Metric.closedBall p (2 * εD) := by
    have hinter : (Draw.link idx0 ∩ Draw.link idx1).Nonempty := by
      rw [Draw.inter_nonempty]
      dsimp only [idx0, idx1]
      omega
    obtain ⟨w, hw0, hw1⟩ := hinter
    have hpw : dist w p < εD := hDraw_mesh idx0 w hw0 p hp_Draw0
    rintro z (hz0 | hz1)
    · rw [Metric.mem_closedBall]
      have hzp : dist z p ≤ εD := dist_le_of_mem_closure_hasMesh (hDraw_mesh idx0) hz0 hp_Draw0
      linarith
    · rw [Metric.mem_closedBall]
      have hzw : dist z w ≤ εD := dist_le_of_mem_closure_hasMesh (hDraw_mesh idx1) hz1 hw1
      have htri : dist z p ≤ dist z w + dist w p := dist_triangle z w p
      linarith
  have hF_sub : F ⊆ Craw.link ⟨0, Craw.length_pos⟩ := fun z hz ↦ by
    have hzball : dist z p ≤ 2 * εD := Metric.mem_closedBall.1 (hF_ball hz)
    have hεD_r : εD ≤ r / 4 := (min_le_right _ _).trans (min_le_left _ _)
    exact hr_sub (Metric.mem_ball.2 (by linarith))
  have hx0_notF : x0 ∉ F := fun hx0F ↦ by
    have hle : dist x0 p ≤ 2 * εD := Metric.mem_closedBall.1 (hF_ball hx0F)
    have hεD_x : εD ≤ dist x0 p / 4 := (min_le_right _ _).trans (min_le_right _ _)
    linarith
  have hh_into_F : ∀ x ∈ Craw.link ⟨0, Craw.length_pos⟩, h x ∈ F := by
    intro x hx
    obtain ⟨s, hxs, hfs⟩ := mem_iUnion₂.mp (hh_mem x)
    have hxCraw : x ∈ Craw.link (sC (finCongr hC0len s)) := hC0sub s (subset_closure hxs)
    have htaut := Craw.taut ⟨0, Craw.length_pos⟩ (sC (finCongr hC0len s))
      ⟨x, subset_closure hx, subset_closure hxCraw⟩
    have hs_le : s.val ≤ 1 := by
      have h1 : (sC (finCongr hC0len s)).val ≤ 1 := htaut.2
      change min s.val (Craw.length - 1) ≤ 1 at h1
      omega
    have hidx : finCongr hC0len s = idx0 ∨ finCongr hC0len s = idx1 := by
      rcases Nat.le_one_iff_eq_zero_or_eq_one.1 hs_le with h0 | h1
      · left; exact Fin.ext h0
      · right; exact Fin.ext h1
    rcases hidx with h0 | h1
    · exact Or.inl (h0 ▸ hfs)
    · exact Or.inr (h1 ▸ hfs)
  have hh_F : ∀ k : ℕ, ∀ z ∈ F, (h : PA → PA)^[k] z ∈ F := by
    intro k
    induction k with
    | zero => intro z hz; exact hz
    | succ k ih =>
      intro z hz
      rw [Function.iterate_succ_apply']
      exact hh_into_F _ (hF_sub (ih z hz))
  obtain ⟨n, hn_pos, hn_id⟩ := hTors.out h
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.pos_iff_ne_zero.1 hn_pos)
  have h1 : (h : PA → PA)^[k + 1] x0 = x0 := congrFun hn_id x0
  rw [Function.iterate_succ_apply] at h1
  have h2 : (h : PA → PA)^[k] (h x0) ∈ F := hh_F k (h x0) (hh_into_F x0 hx0_mem)
  rw [h1] at h2
  exact hx0_notF h2

end

end TopologyByExample.OpenProblems.Solutions.TbeOp5700

end
end _Consolidated_015

-- Source: TbeOp5680.lean
section _Consolidated_016

/-!
# TBE-OP-5680: the first uncountable ordinal does not have open homeomorphism orbits

We disprove `FrontierMined.PartialMatchOmegaOneHasOpenOrbits`. A countable limit ordinal is
not isolated in `ω₁`, while each of its neighbourhoods contains isolated successor ordinals. A
homeomorphism maps isolated points to isolated points, so the orbit of the limit ordinal contains no
isolated point and therefore is not open. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5680

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5680 fails: `ω₁` does not have open homeomorphism orbits. -/
theorem disproved : ¬FrontierMined.PartialMatchOmegaOneHasOpenOrbits :=
  Sweep29AOrbits.omegaOne_not_openOrbitsSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5680

end
end _Consolidated_016

-- Source: TbeOp5681.lean
section _Consolidated_017

/-!
# TBE-OP-5681: the first uncountable ordinal is not strongly locally homogeneous

We disprove `FrontierMined.PartialMatchOmegaOneHasStronglyLocallyHomogeneous`. A strongly
locally homogeneous space has open homeomorphism orbits, and `ω₁` does not: a countable limit
ordinal is not isolated, each of its neighbourhoods contains isolated successor ordinals, and
homeomorphisms preserve isolated points. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5681

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5681 fails: `ω₁` is not strongly locally homogeneous. -/
theorem disproved : ¬FrontierMined.PartialMatchOmegaOneHasStronglyLocallyHomogeneous :=
  fun h ↦ Sweep29AOrbits.omegaOne_not_openOrbitsSpace (@HomeoGroups.slh_openOrbits _ _ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5681

end
end _Consolidated_017

-- Source: TbeOp5690.lean
section _Consolidated_018

/-!
# TBE-OP-5690: the oscillatory punctiform graph is countable-dimensional

We prove `FrontierMined.PartialMatchOscillatoryPunctiformGraphHasCountableDimensional`.
The graph is the union of two zero-dimensional subspaces: the countable set of its points over
the rationals, and the set of its points over the irrationals. At an irrational the oscillating
function is continuous, so a slab of the graph between two nearby rational abscissae is a small
neighbourhood there, and it is clopen in the second subspace. A separable metric space that is the
union of two zero-dimensional subspaces has covering dimension at most `1`, and a
second-countable regular space of covering dimension at most `1` is countable-dimensional (here
the two pieces already exhibit it as a union of zero-dimensional subspaces). A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5690

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5690 holds: the oscillatory punctiform graph is countable-dimensional. -/
theorem proved : FrontierMined.PartialMatchOscillatoryPunctiformGraphHasCountableDimensional := by
  have := Sweep29CZeroDim.oscillatoryGraph_dimAtMostOne
  exact PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional

end TopologyByExample.OpenProblems.Solutions.TbeOp5690

end
end _Consolidated_018

-- Source: TbeOp5691.lean
section _Consolidated_019

/-!
# TBE-OP-5691: the oscillatory punctiform graph is finite-dimensional

We prove `FrontierMined.PartialMatchOscillatoryPunctiformGraphHasFiniteDimensional`.
The graph is the union of two zero-dimensional subspaces: the countable set of its points over
the rationals, and the set of its points over the irrationals. At an irrational the oscillating
function is continuous, so a slab of the graph between two nearby rational abscissae is a small
neighbourhood there, and it is clopen in the second subspace. A separable metric space that is the
union of two zero-dimensional subspaces has covering dimension at most `1`. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5691

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5691 holds: the oscillatory punctiform graph is finite-dimensional. -/
theorem proved : FrontierMined.PartialMatchOscillatoryPunctiformGraphHasFiniteDimensional := by
  have := Sweep29CZeroDim.oscillatoryGraph_dimAtMostOne
  exact PolishSpaces.dimAtMostOne_finiteDimensional

end TopologyByExample.OpenProblems.Solutions.TbeOp5691

end
end _Consolidated_019

-- Source: TbeOp5683.lean
section _Consolidated_020

/-!
# TBE-OP-5683: `ω₁` tail extension of the Bernstein connected set is separable

`OmegaOneTailBernstein` is `RightOrderOmegaOneTail BernsteinPlane.carrier`. Since
`BernsteinPlane.carrier` is nonempty and second countable (hence separable), the image of a
countable dense subset of `BernsteinPlane.carrier` under `inl` is dense in `OmegaOneTailBernstein`,
as every open set meeting the `ω₁` tail contains the entire base copy. This is a short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5683

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5683: `OmegaOneTailBernstein` is separable. -/
theorem proved : FrontierMined.PartialMatchOmegaOneTailBernsteinHasSeparable :=
  rightOrderOmegaOneTail_separableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5683

end
end _Consolidated_020

-- Source: TbeOp5684.lean
section _Consolidated_021

/-!
# TBE-OP-5684: `ω₁` tail extension of the comb space is separable

`OmegaOneTailComb` is `RightOrderOmegaOneTail CombSpace`. Since `CombSpace` is nonempty and
second countable (as a subspace of `ℝ × ℝ`), it is separable, and hence `OmegaOneTailComb` is
separable via `rightOrderOmegaOneTail_separableSpace`. This is a short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5684

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5684: `OmegaOneTailComb` is separable. -/
theorem proved : FrontierMined.PartialMatchOmegaOneTailCombHasSeparable :=
  rightOrderOmegaOneTail_separableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5684

end
end _Consolidated_021

-- Source: TbeOp5685.lean
section _Consolidated_022

/-!
# TBE-OP-5685: `ω₁` tail extension of the comb space is weakly locally compact

`OmegaOneTailComb` is `RightOrderOmegaOneTail CombSpace`. For every `α : OmegaOne`, the canonical
open set `RightOrderOmegaOneTail.upTo α` is compact (any open set containing `inr α` already
contains all of `upTo α`), giving a compact open neighbourhood of every point. This is a short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5685

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5685: `OmegaOneTailComb` is weakly locally compact. -/
theorem proved : FrontierMined.PartialMatchOmegaOneTailCombHasWeaklyLocallyCompact :=
  rightOrderOmegaOneTail_weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5685

end
end _Consolidated_022

-- Source: TbeOp5676.lean
section _Consolidated_023

/-!
# TBE-OP-5676: the nested rectangles are not linearly orderable

Any linearly ordered topological space has an order-closed topology, so the identity map on
`TopologyByExample.NestedRectangles` would be a continuous injection into a linearly ordered space
with an order-closed topology, contradicting
`TopologyByExample.OpenProblems.Solutions.TbeOp5674.not_continuous_injective_orderClosed`.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working under the
direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5676

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5676: the nested rectangles are not linearly orderable. -/
theorem disproved : ¬ FrontierMined.PartialMatchNestedRectanglesHasLinearlyOrderable := by
  rintro ⟨o, ho⟩
  exact @TbeOp5674.not_continuous_injective_orderClosed NestedRectangles o _
    (@OrderTopology.to_orderClosedTopology NestedRectangles _ o ho)
    id continuous_id Function.injective_id

end TopologyByExample.OpenProblems.Solutions.TbeOp5676

end
end _Consolidated_023

-- Source: TbeOp5682.lean
section _Consolidated_024

/-!
# Discontinuous inversion for the closed extension of the first uncountable ordinal

Lifting a homeomorphism of `X` to the closed extension preserves and reflects compact-open
convergence. For the forward implication, intersect the compact test set with the closed
copy of `X`. For the converse, embed the compact test set in the extension and add the new
point to the open target. The lift commutes with inversion, so continuity of inversion on the
extension would give continuity on `X`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5682
open HomeoGroups

variable {X : Type} [TopologicalSpace X]

/-- Equip each homeomorphism group with the compact-open topology. -/
local instance groupTopology {Y : Type} [TopologicalSpace Y] : TopologicalSpace (Y ≃ₜ Y) :=
  compactOpenHomeoTopology Y

private theorem tests {Y : Type} [TopologicalSpace Y] {I : Type} {f : I → (Y ≃ₜ Y)}
    {l : Filter I} {h : Y ≃ₜ Y} : Tendsto f l (𝓝 h) ↔
    ∀ K, IsCompact K → ∀ U, IsOpen U → MapsTo h K U → ∀ᶠ i in l, MapsTo (f i) K U := by
  have inducing : IsInducing (Homeomorph.toContinuousMap : (Y ≃ₜ Y) → C(Y, Y)) := ⟨rfl⟩
  exact inducing.tendsto_nhds_iff.trans ContinuousMap.tendsto_nhds_compactOpen

private theorem lift_tendsto_iff {I : Type} {l : Filter I} {f : I → (X ≃ₜ X)} {h : X ≃ₜ X} :
    Tendsto (closedExtensionLift ∘ f) l (𝓝 (closedExtensionLift h)) ↔ Tendsto f l (𝓝 h) := by
  rw [tests, tests]
  constructor
  · intro hv K hK U hU s
    let K' := ClosedExtension.some '' K
    let U' := insert ClosedExtension.point (ClosedExtension.some '' U)
    have ht := hv K' (hK.image ClosedExtension.continuous_some) U'
      (ClosedExtension.isOpen_insert_point_image hU) (by
        rintro _ ⟨x, hx, rfl⟩
        exact mem_insert_of_mem _ ⟨_, s hx, rfl⟩)
    filter_upwards [ht] with i hi
    intro x hx
    have hh := hi (mem_image_of_mem ClosedExtension.some hx)
    change ClosedExtension.some (f i x) ∈
      insert ClosedExtension.point (ClosedExtension.some '' U) at hh
    rcases hh with e | ⟨y, hy, e⟩
    · exact (ClosedExtension.some_ne_point _ e).elim
    · exact ClosedExtension.some_injective e ▸ hy
  · intro hv K hK U hU s
    have ht := hv (ClosedExtension.some ⁻¹' K)
      (ClosedExtension.isClosedEmbedding_some.isCompact_preimage hK)
      (ClosedExtension.some ⁻¹' U) (hU.preimage ClosedExtension.continuous_some) (fun x hx ↦ s hx)
    filter_upwards [ht] with i hi
    rintro (x | x) hx
    · exact s hx
    · exact hi hx

private theorem lift_symm (f : X ≃ₜ X) :
    closedExtensionLift f.symm = (closedExtensionLift f).symm := by
  ext x
  cases x <;> rfl

private theorem symm_of_extension (he : CompactOpenHomeoGroup (ClosedExtension X)) :
    Continuous (fun f : X ≃ₜ X ↦ f.symm) := by
  apply continuous_iff_continuousAt.2
  intro h
  have hl := (lift_tendsto_iff (f := id) (h := h)).2 tendsto_id
  have hs := (CompactOpenHomeoGroup.continuous_symm (self := he)).continuousAt.tendsto.comp hl
  apply lift_tendsto_iff.1
  simpa [Function.comp_def, lift_symm] using hs

/-- The closed extension of the countable ordinals does not have a compact-open topological
homeomorphism group. -/
theorem disproved : ¬ FrontierMined.PartialMatchOmegaOneClosedExtensionHasCompactOpenHomeoGroup :=
  fun he ↦ TbeOp5678.not_continuousAt_symm (symm_of_extension he).continuousAt

end TopologyByExample.OpenProblems.Solutions.TbeOp5682

end
end _Consolidated_024

-- Source: TbeOp5693.lean
section _Consolidated_025

/-!
# TBE-OP-5693: the oscillatory punctiform graph is not locally compact

We disprove `FrontierMined.PartialMatchOscillatoryPunctiformGraphHasLocallyCompact`. The graph is
connected, Hausdorff and punctiform (every compact connected subset is a point), and it has more
than one point. A connected Hausdorff punctiform space with more than one point is nowhere locally
compact (the library's
`PolishSpaces.connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton`), so no point has a
compact neighbourhood. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5693

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5693 fails: the oscillatory punctiform graph is not locally compact. -/
theorem disproved : ¬FrontierMined.PartialMatchOscillatoryPunctiformGraphHasLocallyCompact := by
  intro hlc
  unfold FrontierMined.PartialMatchOscillatoryPunctiformGraphHasLocallyCompact at hlc
  have := TbeOp5694.proved
  unfold FrontierMined.PartialMatchOscillatoryPunctiformGraphHasPunctiform at this
  refine OscillatoryGraph.not_subsingleton
    (PolishSpaces.connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton ?_)
  rintro ⟨h⟩
  obtain ⟨K, hKc, hK⟩ := exists_compact_mem_nhds (OscillatoryGraph.point 0)
  have := h K hKc
  rw [← mem_interior_iff_mem_nhds, this] at hK
  exact hK

end TopologyByExample.OpenProblems.Solutions.TbeOp5693

end
end _Consolidated_025

-- Source: TbeOp5687.lean
section _Consolidated_026

/-!
# TBE-OP-5687: One-point compactification of Hewitt telophase is not separable

`OpcHewittTelophase` is `OnePoint HewittTelophase`, where `HewittTelophase` is a
`HewittBaseCondensation.Condensed` space. Since `OnePoint.coe` embeds `HewittTelophase` openly
into `OpcHewittTelophase`, separability of `OpcHewittTelophase` would imply separability of
`HewittTelophase`, contradicting `hewittBaseCondensation_not_separableSpace`. This is a short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5687

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5687: `OpcHewittTelophase` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchOpcHewittTelophaseHasSeparable := by
  intro h
  have : SeparableSpace OpcHewittTelophase := h
  obtain ⟨D, hDcount, hDdense⟩ := exists_countable_dense OpcHewittTelophase
  have hsep : SeparableSpace HewittTelophase := by
    refine ⟨⟨((↑) : HewittTelophase → OpcHewittTelophase) ⁻¹' D,
      hDcount.preimage OnePoint.coe_injective, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro U hU hUne
    obtain ⟨_, ⟨x, hxU, rfl⟩, hxD⟩ := hDdense.inter_open_nonempty
      (((↑) : HewittTelophase → OpcHewittTelophase) '' U)
      (OnePoint.isOpenEmbedding_coe.isOpenMap U hU) (hUne.image _)
    exact ⟨x, hxU, hxD⟩
  exact hewittBaseCondensation_not_separableSpace _ hsep

end TopologyByExample.OpenProblems.Solutions.TbeOp5687

end
end _Consolidated_026
