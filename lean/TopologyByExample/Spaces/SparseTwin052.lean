/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Pi.Irrational
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.SparseTwin052`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.NestedAngles
section _Consolidated_001

/-!
# Nested angles

For `n ≥ 1` let `Sₙ` be the segment in the plane from `a = (0, 1)` to `(n, 1 / (n + 1))`, the set
of points `(x, 1 - x / (n + 1))` with `0 ≤ x ≤ n`, and let `Hₙ` be the horizontal half-line of
points `(x, 1 / (n + 1))` with `x ≤ n`. The *nested angles* space is the union of all the `Sₙ` and
`Hₙ` with the horizontal axis, with the subspace topology of the plane. In this file the angles are
indexed from `0`: `segment m` is `S_{m + 1}` and `halfLine m` is `H_{m + 1}`.

The segments `Sₙ` all pass through `a`, and as `n` grows they approach the horizontal ray
`y = 1`, `x > 0`, which is not part of the space. So the space is not closed in the plane; it is
the intersection of a closed set (the space together with that ray) with a `Gδ` set, hence
completely metrizable. At `a` it is not weakly locally compact: a compact neighbourhood of `a` would
contain the limits `(x, 1)` of the points `(x, 1 - x / (n + 1))`. The union of the angles `Sₙ ∪ Hₙ`
is path connected, and its closure contains the axis, so the space is connected. In the region
`y (x + 2) < 1`, which contains the axis and meets no segment, the ordinates of points of the space
lie in the countable set of the numbers `0` and `1 / (n + 1)`, so a connected set there has
constant ordinate; hence no path leaves the axis and the space is not locally connected at the
origin.

## Main definitions

* `TopologyByExample.NestedAngles.nestedAngles`, `TopologyByExample.NestedAngles`: the space.

## Main statements

* `TopologyByExample.NestedAngles.isGδ_nestedAngles`: the space is a `Gδ` subset of the plane.
* `TopologyByExample.NestedAngles.not_isCompact_of_mem_nhds_apex`: the point `(0, 1)` has no
  compact neighbourhood.
* `TopologyByExample.NestedAngles.isCompletelyMetrizableSpace`,
  `TopologyByExample.NestedAngles.sigmaCompactSpace`,
  `TopologyByExample.NestedAngles.preconnectedSpace`,
  `TopologyByExample.NestedAngles.not_pathPreconnectedSpace`,
  `TopologyByExample.NestedAngles.not_locallyConnectedSpace`,
  `TopologyByExample.NestedAngles.not_weaklyLocallyCompactSpace`,
  `TopologyByExample.NestedAngles.not_totallyPathDisconnectedSpace`.

## Tags

nested angles, locally compact, locally connected, path connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace Metric

namespace TopologyByExample

namespace NestedAngles

/-- The segment `S_{m + 1}` from `(0, 1)` to `(m + 1, 1 / (m + 2))`. -/
def segment (m : ℕ) : Set (ℝ × ℝ) :=
  {p | 0 ≤ p.1 ∧ p.1 ≤ (m : ℝ) + 1 ∧ p.2 = 1 - p.1 / ((m : ℝ) + 2)}

/-- The half-line `H_{m + 1}`: the points `(x, 1 / (m + 2))` with `x ≤ m + 1`. -/
def halfLine (m : ℕ) : Set (ℝ × ℝ) := {p | p.1 ≤ (m : ℝ) + 1 ∧ p.2 = 1 / ((m : ℝ) + 2)}

/-- The nested angles: the segments, the half-lines and the horizontal axis. -/
def nestedAngles : Set (ℝ × ℝ) := (⋃ m, segment m ∪ halfLine m) ∪ {p | p.2 = 0}

/-- The ordinates `0` and `1 / (m + 2)`, which are also the slopes (up to sign) of the segments
and of the ray `y = 1`. -/
noncomputable def heights : Set ℝ := insert 0 (range fun m : ℕ ↦ 1 / ((m : ℝ) + 2))

theorem tendsto_one_div_add_two :
    Tendsto (fun m : ℕ ↦ 1 / ((m : ℝ) + 2)) atTop (𝓝 0) := by
  have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
  refine this.congr fun n ↦ ?_
  simp only [Function.comp_apply, Nat.cast_add, Nat.cast_one]; ring

theorem isCompact_heights : IsCompact heights := tendsto_one_div_add_two.isCompact_insert_range

theorem countable_heights : heights.Countable := (countable_range _).insert 0

/-- The apex `(0, 1)` lies on every segment. -/
theorem apex_mem_segment (m : ℕ) : ((0, 1) : ℝ × ℝ) ∈ segment m :=
  ⟨le_rfl, by positivity, by simp only [zero_div, sub_zero]⟩

/-- The apex lies in the space. -/
theorem apex_mem : ((0, 1) : ℝ × ℝ) ∈ nestedAngles :=
  Or.inl (mem_iUnion.2 ⟨0, Or.inl (apex_mem_segment 0)⟩)

/-- The inequality `x s + s ≤ 1` for the slope `s = 1 / (m + 2)` says `x ≤ m + 1`. -/
theorem mul_add_le_one_iff (m : ℕ) (x : ℝ) :
    x * (1 / ((m : ℝ) + 2)) + 1 / ((m : ℝ) + 2) ≤ 1 ↔ x ≤ (m : ℝ) + 1 := by
  have hm : (0 : ℝ) < (m : ℝ) + 2 := by positivity
  rw [show x * (1 / ((m : ℝ) + 2)) + 1 / ((m : ℝ) + 2) = (x + 1) / ((m : ℝ) + 2) by ring,
    div_le_one hm]
  constructor <;> intro h <;> linarith

/-- The closed set made of the segments and the ray `y = 1`, `x ≥ 0`. -/
def segmentsAndRay : Set (ℝ × ℝ) :=
  {p | ∃ s ∈ heights, 0 ≤ p.1 ∧ p.2 = 1 - p.1 * s ∧ p.1 * s + s ≤ 1}

/-- The closed set made of the half-lines and the axis. -/
def halfLinesAndAxis : Set (ℝ × ℝ) := {p | p.2 ∈ heights ∧ p.1 * p.2 + p.2 ≤ 1}

theorem isClosed_segmentsAndRay : IsClosed segmentsAndRay := by
  have : CompactSpace heights := isCompact_iff_compactSpace.1 isCompact_heights
  set F : Set ((ℝ × ℝ) × heights) :=
    {q | 0 ≤ q.1.1 ∧ q.1.2 = 1 - q.1.1 * q.2 ∧ q.1.1 * q.2 + q.2 ≤ 1}
  have hs : Continuous fun q : (ℝ × ℝ) × heights ↦ (q.2 : ℝ) :=
    continuous_subtypeVal.comp continuous_snd
  have hx : Continuous fun q : (ℝ × ℝ) × heights ↦ q.1.1 := continuous_fst.comp continuous_fst
  have hy : Continuous fun q : (ℝ × ℝ) × heights ↦ q.1.2 := continuous_snd.comp continuous_fst
  have hF : IsClosed F :=
    (isClosed_le (continuous_const : Continuous fun _ : (ℝ × ℝ) × heights ↦ (0 : ℝ)) hx).inter
      ((isClosed_eq hy (continuous_const.sub (hx.mul hs))).inter
        (isClosed_le ((hx.mul hs).add hs) continuous_const))
  convert isClosedMap_fst_of_compactSpace F hF using 1
  ext p
  constructor
  · rintro ⟨s, hs, h⟩
    exact ⟨(p, ⟨s, hs⟩), h, rfl⟩
  · rintro ⟨⟨q, s⟩, h, rfl⟩
    exact ⟨s, s.property, h⟩

theorem isClosed_halfLinesAndAxis : IsClosed halfLinesAndAxis :=
  (isCompact_heights.isClosed.preimage continuous_snd).inter
    (isClosed_le ((continuous_fst.mul continuous_snd).add continuous_snd) continuous_const)

/-- The nested angles are the points of the two closed sets above that are not on the ray
`y = 1`, `x > 0`. -/
theorem nestedAngles_eq : nestedAngles =
    (segmentsAndRay ∪ halfLinesAndAxis) ∩ ({p | p.1 ≤ 0} ∪ {p | p.2 ≠ 1}) := by
  ext ⟨x, y⟩
  simp only [nestedAngles, segment, halfLine, segmentsAndRay, halfLinesAndAxis, heights,
    mem_union, mem_iUnion, mem_inter_iff, mem_ofPred_eq, mem_insert_iff, mem_range,
    exists_eq_or_imp, exists_exists_eq_and]
  constructor
  · rintro (⟨m, ⟨h0, h1, h2⟩ | ⟨h1, h2⟩⟩ | h)
    · have hm : (0 : ℝ) < (m : ℝ) + 2 := by positivity
      refine ⟨Or.inl (Or.inr ⟨m, h0, by rw [h2]; ring, (mul_add_le_one_iff m x).2 h1⟩), ?_⟩
      · rcases h0.lt_or_eq with h0 | h0
        · right; rw [h2]; intro h; have := div_pos h0 hm; linarith
        · left; exact h0.symm.le
    · have hm : (0 : ℝ) < (m : ℝ) + 2 := by positivity
      refine ⟨Or.inr ⟨Or.inr ⟨m, h2.symm⟩, ?_⟩, Or.inr ?_⟩
      · rw [h2]; exact (mul_add_le_one_iff m x).2 h1
      · rw [h2]; intro h
        rw [div_eq_one_iff_eq hm.ne'] at h
        linarith [m.cast_nonneg' (α := ℝ)]
    · exact ⟨Or.inr ⟨Or.inl h, by rw [h]; norm_num⟩, Or.inr (by rw [h]; norm_num)⟩
  · rintro ⟨(⟨⟨h0, h1, -⟩ | ⟨m, h0, h1, h2⟩⟩ | ⟨h1 | ⟨m, h1⟩, h2⟩), h3⟩
    · have hx : x = 0 := le_antisymm (h3.resolve_right (by simp [h1])) h0
      subst hx
      exact Or.inl ⟨0, Or.inl ⟨le_rfl, by positivity, by simp [h1]⟩⟩
    · exact Or.inl ⟨m, Or.inl ⟨h0, (mul_add_le_one_iff m x).1 h2, by rw [h1]; ring⟩⟩
    · exact Or.inr h1
    · rw [← h1] at h2
      exact Or.inl ⟨m, Or.inr ⟨(mul_add_le_one_iff m x).1 h2, h1.symm⟩⟩

/-- The nested angles form a `Gδ` subset of the plane. -/
theorem isGδ_nestedAngles : IsGδ nestedAngles := by
  rw [nestedAngles_eq]
  exact (isClosed_segmentsAndRay.union isClosed_halfLinesAndAxis).isGδ.inter
    ((isClosed_le continuous_fst continuous_const).isGδ.union
      (isOpen_ne_fun continuous_snd continuous_const).isGδ)

/-- Each segment is the image of an interval. -/
theorem segment_eq_image (m : ℕ) :
    segment m = (fun x : ℝ ↦ (x, 1 - x / ((m : ℝ) + 2))) '' Icc 0 ((m : ℝ) + 1) := by
  ext ⟨x, y⟩
  simp only [segment, mem_ofPred_eq, mem_image, mem_Icc, Prod.mk.injEq]
  constructor
  · rintro ⟨h0, h1, h2⟩; exact ⟨x, ⟨h0, h1⟩, rfl, h2.symm⟩
  · rintro ⟨t, ⟨h0, h1⟩, rfl, rfl⟩; exact ⟨h0, h1, rfl⟩

/-- Each segment is compact. -/
theorem isCompact_segment (m : ℕ) : IsCompact (segment m) :=
  segment_eq_image m ▸ isCompact_Icc.image (by fun_prop)

/-- Each segment is path connected. -/
theorem isPathConnected_segment (m : ℕ) : IsPathConnected (segment m) :=
  segment_eq_image m ▸ ((convex_Icc _ _).isPathConnected (nonempty_Icc.2 (by positivity))).image
    (by fun_prop)

/-- Each half-line is path connected. -/
theorem isPathConnected_halfLine (m : ℕ) : IsPathConnected (halfLine m) := by
  have h : halfLine m = Iic ((m : ℝ) + 1) ×ˢ {1 / ((m : ℝ) + 2)} := by
    ext p; simp only [halfLine, one_div, mem_ofPred_eq, mem_prod, mem_Iic, mem_singleton_iff]
  rw [h]
  exact ((convex_Iic _).prod (convex_singleton _)).isPathConnected
    ⟨(0, _), show (0 : ℝ) ≤ (m : ℝ) + 1 by positivity, rfl⟩

/-- The corner `(m + 1, 1 / (m + 2))` where a segment meets its half-line. -/
theorem corner_mem (m : ℕ) :
    (((m : ℝ) + 1, 1 / ((m : ℝ) + 2)) : ℝ × ℝ) ∈ segment m ∩ halfLine m := by
  refine ⟨⟨by positivity, le_rfl, ?_⟩, le_rfl, rfl⟩
  field_simp; ring

/-- The angles: the union of the segments and the half-lines. -/
def angles : Set (ℝ × ℝ) := ⋃ m, segment m ∪ halfLine m

/-- The union of the angles is preconnected: each angle is, and they all contain `(0, 1)`. -/
theorem isPreconnected_angles : IsPreconnected angles :=
  isPreconnected_iUnion ⟨(0, 1), mem_iInter.2 fun m ↦ Or.inl (apex_mem_segment m)⟩ fun m ↦
    IsPreconnected.union _ (corner_mem m).1 (corner_mem m).2
      (isPathConnected_segment m).isConnected.isPreconnected
      (isPathConnected_halfLine m).isConnected.isPreconnected

/-- The axis lies in the closure of the half-lines. -/
theorem axis_subset_closure : {p : ℝ × ℝ | p.2 = 0} ⊆ closure angles := by
  rintro ⟨x, y⟩ (hy : y = 0)
  subst hy
  refine mem_closure_of_tendsto (tendsto_const_nhds.prodMk_nhds tendsto_one_div_add_two) ?_
  filter_upwards [eventually_ge_atTop ⌈x⌉₊] with m hm
  refine mem_iUnion.2 ⟨m, Or.inr ⟨?_, rfl⟩⟩
  have : x ≤ (m : ℝ) := (Nat.le_ceil x).trans (by exact_mod_cast hm)
  linarith

/-- The nested angles form a connected subset of the plane. -/
theorem isPreconnected_nestedAngles : IsPreconnected nestedAngles :=
  isPreconnected_angles.subset_closure subset_union_left
    (union_subset subset_closure axis_subset_closure)

/-- The region `y (x + 2) < 1`, which contains the axis and meets no segment. -/
def region : Set (ℝ × ℝ) := {p | p.2 * (p.1 + 2) < 1}

theorem isOpen_region : IsOpen region :=
  isOpen_lt (continuous_snd.mul (continuous_fst.add continuous_const)) continuous_const

/-- In the region `y (x + 2) < 1`, the ordinates of points of the space are `0` or `1 / (m + 2)`. -/
theorem snd_mem_heights {p : ℝ × ℝ} (hp : p ∈ nestedAngles) (hr : p ∈ region) :
    p.2 ∈ heights := by
  rcases hp with hp | hp
  · obtain ⟨m, ⟨h0, h1, h2⟩ | ⟨-, h2⟩⟩ := mem_iUnion.1 hp
    · exfalso
      have hm : (0 : ℝ) < (m : ℝ) + 2 := by positivity
      have hr' : p.2 * (p.1 + 2) < 1 := hr
      rw [h2] at hr'
      have key : (1 - p.1 / ((m : ℝ) + 2)) * (p.1 + 2) * ((m : ℝ) + 2) =
          ((m : ℝ) + 2 - p.1) * (p.1 + 2) := by field_simp
      have h3 : (1 - p.1 / ((m : ℝ) + 2)) * (p.1 + 2) * ((m : ℝ) + 2) < (m : ℝ) + 2 := by
        nlinarith
      rw [key] at h3
      nlinarith
    · exact h2 ▸ mem_insert_of_mem _ (mem_range_self m)
  · exact (hp : p.2 = 0) ▸ mem_insert _ _

/-- The axis lies in the region. -/
theorem mem_region_of_snd_eq_zero {p : ℝ × ℝ} (hp : p.2 = 0) : p ∈ region := by
  change p.2 * (p.1 + 2) < 1
  rw [hp]; norm_num

/-- A preconnected subset of the space inside the region has constant ordinate. -/
theorem snd_eq_of_isPreconnected {s : Set (ℝ × ℝ)} (hs : IsPreconnected s)
    (hsub : s ⊆ nestedAngles ∩ region) {p q : ℝ × ℝ} (hp : p ∈ s) (hq : q ∈ s) : p.2 = q.2 :=
  countable_heights.isTotallyDisconnected _
    (by rintro _ ⟨r, hr, rfl⟩; exact snd_mem_heights (hsub hr).1 (hsub hr).2)
    (hs.image _ continuous_snd.continuousOn) (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)

end NestedAngles

open NestedAngles

/-- The nested angles: the subspace `NestedAngles.nestedAngles` of the plane. -/
abbrev NestedAngles : Type := NestedAngles.nestedAngles

namespace NestedAngles

/-- The apex `(0, 1)`. -/
def apex : NestedAngles := ⟨(0, 1), apex_mem⟩

/-- The origin, on the axis. -/
def origin : NestedAngles := ⟨(0, 0), Or.inr rfl⟩

/-- The space is nonempty. -/
instance : Nonempty NestedAngles := ⟨apex⟩

/-- The nested angles are completely metrizable: a `Gδ` subset of the plane. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace NestedAngles :=
  isGδ_nestedAngles.isCompletelyMetrizableSpace

/-- The nested angles are σ-compact: the union of the countably many compact segments and the
closed set of the half-lines and the axis. -/
theorem sigmaCompactSpace : SigmaCompactSpace NestedAngles := by
  refine isSigmaCompact_iff_sigmaCompactSpace.1 ?_
  have hH : {p : ℝ × ℝ | p.2 ∈ heights ∧ p.1 * p.2 + p.2 ≤ 1} ⊆ nestedAngles := by
    intro p hp
    rw [nestedAngles_eq]
    refine ⟨Or.inr hp, Or.inr ?_⟩
    change p.2 ≠ 1
    rcases hp.1 with h | ⟨m, h⟩
    · rw [h]; norm_num
    · rw [← h]; intro h1
      rw [div_eq_one_iff_eq (by positivity)] at h1
      linarith [m.cast_nonneg' (α := ℝ)]
  have heq : nestedAngles = (⋃ m, segment m) ∪ halfLinesAndAxis := by
    refine Subset.antisymm ?_ (union_subset (iUnion_subset fun m ↦ ?_) hH)
    · intro p hp
      rw [nestedAngles_eq] at hp
      rcases hp with ⟨hp | hp, h3⟩
      · obtain ⟨s, hs, h0, h1, h2⟩ := hp
        rcases hs with rfl | ⟨m, rfl⟩
        · have hx : p.1 = 0 := le_antisymm (h3.resolve_right (by simp [h1])) h0
          left
          exact mem_iUnion.2 ⟨0, ⟨h0, by rw [hx]; positivity, by rw [h1, hx]; simp⟩⟩
        · left
          exact mem_iUnion.2 ⟨m, h0, (mul_add_le_one_iff m _).1 h2, by rw [h1]; ring⟩
      · exact Or.inr hp
    · exact fun p hp ↦ Or.inl (mem_iUnion.2 ⟨m, Or.inl hp⟩)
  rw [heq, ← sUnion_pair]
  refine isSigmaCompact_sUnion _ ((countable_singleton _).insert _) ?_
  rintro ⟨s, rfl | rfl⟩
  · exact isSigmaCompact_iUnion_of_isCompact _ isCompact_segment
  · exact isSigmaCompact_univ.of_isClosed_subset isClosed_halfLinesAndAxis (subset_univ _)

/-- The nested angles are connected. -/
theorem preconnectedSpace : PreconnectedSpace NestedAngles :=
  Subtype.preconnectedSpace isPreconnected_nestedAngles

/-- No path joins the origin to the apex. Along a path starting at the origin, the set of times at
which it lies on the axis is closed, and also open, since near such a time the path stays in the
region `y (x + 2) < 1`, where a connected set has constant ordinate. -/
theorem not_joined_origin_apex : ¬Joined origin apex := by
  rintro ⟨γ⟩
  set g : ℝ → ℝ × ℝ := fun t ↦ (γ.extend t : ℝ × ℝ) with hg_def
  have hg : Continuous g := continuous_subtypeVal.comp γ.continuous_extend
  have hmem : ∀ t, g t ∈ nestedAngles := fun t ↦ (γ.extend t).property
  have hclosed : IsClosed {t | (g t).2 = 0} := isClosed_eq (continuous_snd.comp hg) continuous_const
  have hopen : IsOpen {t | (g t).2 = 0} := by
    rw [Metric.isOpen_iff]
    intro t (ht : (g t).2 = 0)
    have hU : g ⁻¹' region ∈ 𝓝 t :=
      hg.continuousAt.preimage_mem_nhds (isOpen_region.mem_nhds (mem_region_of_snd_eq_zero ht))
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hU
    refine ⟨ε, hε, fun s hs ↦ ?_⟩
    have := snd_eq_of_isPreconnected
      ((Real.ball_eq_Ioo t ε ▸ isPreconnected_Ioo).image g hg.continuousOn)
      (by rintro _ ⟨r, hr, rfl⟩; exact ⟨hmem r, hball hr⟩)
      (mem_image_of_mem g hs) (mem_image_of_mem g (Metric.mem_ball_self hε))
    exact this.trans ht
  have hzero : g 0 = (0, 0) := by simp only [hg_def, Path.extend_zero]; rfl
  have huniv := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨0, by simp only [mem_ofPred_eq, hzero]⟩
  have h1 : (1 : ℝ) ∈ {t | (g t).2 = 0} := huniv.symm ▸ mem_univ _
  have hone : g 1 = (0, 1) := by simp only [hg_def, Path.extend_one]; rfl
  simp only [mem_ofPred_eq, hone, one_ne_zero] at h1

/-- The nested angles are not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace NestedAngles := fun h ↦
  not_joined_origin_apex (h.joined origin apex)

/-- The nested angles are not locally connected, at the origin: a connected neighbourhood of the
origin inside the region `y (x + 2) < 1` would lie on the axis, but contains points
`(0, 1 / (m + 2))` of the half-lines. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace NestedAngles := by
  intro h
  have hU : {p : NestedAngles | (p : ℝ × ℝ) ∈ region} ∈ 𝓝 origin :=
    (isOpen_region.preimage continuous_subtypeVal).mem_nhds (mem_region_of_snd_eq_zero rfl)
  obtain ⟨V, hV, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.1 h origin _ hU
  have hpt : ∀ m : ℕ, ((0 : ℝ), 1 / ((m : ℝ) + 2)) ∈ nestedAngles := fun m ↦
    Or.inl (mem_iUnion.2 ⟨m, Or.inr ⟨by positivity, rfl⟩⟩)
  have hq : Tendsto (fun m : ℕ ↦ (⟨_, hpt m⟩ : NestedAngles)) atTop (𝓝 origin) :=
    tendsto_subtype_rng.2 (tendsto_const_nhds.prodMk_nhds tendsto_one_div_add_two)
  obtain ⟨m, hm⟩ := (hq.eventually hV).exists
  have := snd_eq_of_isPreconnected (hVc.image _ continuous_subtypeVal.continuousOn)
    (by rintro _ ⟨p, hp, rfl⟩; exact ⟨p.property, hVU hp⟩)
    (mem_image_of_mem _ hm) (mem_image_of_mem _ (mem_of_mem_nhds hV))
  simp only [origin] at this
  exact (by positivity : (1 : ℝ) / ((m : ℝ) + 2) ≠ 0) this

/-- The apex `(0, 1)` has no compact neighbourhood in the plane's subspace: such a neighbourhood
would contain the points `(x, 1 - x / (m + 2))` for some small `x > 0` and all `m`, and, being
closed in the plane, also their limit `(x, 1)`, which is not in the space. -/
theorem not_isCompact_of_mem_nhds_apex {K : Set NestedAngles} (hKn : K ∈ 𝓝 apex) :
    ¬IsCompact K := by
  intro hK
  obtain ⟨u, hu, huK⟩ := (mem_nhds_subtype _ _ _).1 hKn
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hu
  set x : ℝ := min (ε / 2) 1 with hx
  have hx0 : 0 < x := lt_min (half_pos hε) one_pos
  have hxε : x < ε := (min_le_left _ _).trans_lt (half_lt_self hε)
  have hx1 : x ≤ 1 := min_le_right _ _
  have hK' : IsClosed (((↑) : NestedAngles → ℝ × ℝ) '' K) :=
    (hK.image continuous_subtypeVal).isClosed
  have hpt : ∀ m : ℕ, (x, 1 - x / ((m : ℝ) + 2)) ∈ nestedAngles := fun m ↦
    Or.inl (mem_iUnion.2 ⟨m, Or.inl ⟨hx0.le, by linarith [m.cast_nonneg' (α := ℝ)], rfl⟩⟩)
  have hin : ∀ m : ℕ, (x, 1 - x / ((m : ℝ) + 2)) ∈ ((↑) : NestedAngles → ℝ × ℝ) '' K := by
    intro m
    refine ⟨⟨_, hpt m⟩, huK (hball ?_), rfl⟩
    have hm : (2 : ℝ) ≤ (m : ℝ) + 2 := by linarith [m.cast_nonneg' (α := ℝ)]
    have h1 : 0 < x / ((m : ℝ) + 2) := by positivity
    have h2 : x / ((m : ℝ) + 2) ≤ x := div_le_self hx0.le (by linarith)
    simp only [apex, mem_ball, Prod.dist_eq, Real.dist_eq, sub_zero]
    rw [abs_of_pos hx0, show 1 - x / ((m : ℝ) + 2) - 1 = -(x / ((m : ℝ) + 2)) by ring, abs_neg,
      abs_of_pos h1]
    exact max_lt hxε (h2.trans_lt hxε)
  have hlim : Tendsto (fun m : ℕ ↦ (x, 1 - x / ((m : ℝ) + 2))) atTop (𝓝 (x, 1)) := by
    refine tendsto_const_nhds.prodMk_nhds ?_
    have := (tendsto_one_div_add_two.const_mul x).const_sub 1
    simp only [mul_zero, sub_zero] at this
    refine this.congr fun m ↦ ?_
    ring
  obtain ⟨p, -, hp⟩ := hK'.mem_of_tendsto hlim (Eventually.of_forall hin)
  have hpb := p.property
  rw [hp, nestedAngles_eq] at hpb
  exact hpb.2.elim (fun (h : x ≤ 0) ↦ by linarith) fun h ↦ h rfl

/-- The nested angles are not weakly locally compact: the apex has no compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace NestedAngles := fun h ↦
  let ⟨_, hK, hKn⟩ := h.exists_compact_mem_nhds apex
  not_isCompact_of_mem_nhds_apex hKn hK

/-- The nested angles are not totally path disconnected: the first segment joins the apex to the
corner `(1, 1 / 2)`. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace NestedAngles := by
  intro h
  have hc : (((0 : ℕ) : ℝ) + 1, 1 / (((0 : ℕ) : ℝ) + 2)) ∈ nestedAngles :=
    Or.inl (mem_iUnion.2 ⟨0, Or.inl (corner_mem 0).1⟩)
  have hj : Joined apex ⟨_, hc⟩ :=
    (((isPathConnected_segment 0).joinedIn _ (apex_mem_segment 0) _ (corner_mem 0).1).mono
      fun p hp ↦ Or.inl (mem_iUnion.2 ⟨0, Or.inl hp⟩)).joined_subtype
  have := congrArg (fun p : NestedAngles ↦ (p : ℝ × ℝ).1) (h.eq_of_joined _ _ hj)
  norm_num [apex] at this

end NestedAngles

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.NestedRectangles
section _Consolidated_002

/-!
# Nested rectangles

For `k ≥ 1` let `Rₖ` be the boundary of the rectangle centred at the origin of width
`2k / (k + 1)` and height `2k`: the points `(x, y)` of the plane with `|x| = k / (k + 1)` and
`|y| ≤ k`, or with `|y| = k` and `|x| ≤ k / (k + 1)`. The *nested rectangles* space is the union of
the rectangles `Rₖ` with the two lines `x = 1` and `x = -1`, with the subspace topology of the
plane. In this file the rectangles are indexed from `0`: `rect n` is `R_{n + 1}`.

The vertical sides of the rectangles accumulate only on the two lines, and the horizontal sides
escape to infinity, so the space is a closed subset of the plane. Hence it is completely
metrizable, σ-compact and locally compact. It is not compact, being unbounded, and not connected:
the first rectangle is open and closed in it. It is not locally connected at `(1, 0)`: near that
point the abscissae of its points lie in the countable set of the numbers `1` and
`(n + 1) / (n + 2)`, so a connected neighbourhood of `(1, 0)` would lie on the line `x = 1`, but
the vertical sides `x = (n + 1) / (n + 2)` come arbitrarily close.

## Main definitions

* `TopologyByExample.NestedRectangles.nestedRectangles`, `TopologyByExample.NestedRectangles`:
  the space.

## Main statements

* `TopologyByExample.NestedRectangles.isClosed_nestedRectangles`: the space is a closed subset of
  the plane.
* `TopologyByExample.NestedRectangles.isCompletelyMetrizableSpace`,
  `TopologyByExample.NestedRectangles.sigmaCompactSpace`,
  `TopologyByExample.NestedRectangles.weaklyLocallyCompactSpace`,
  `TopologyByExample.NestedRectangles.not_compactSpace`,
  `TopologyByExample.NestedRectangles.not_preconnectedSpace`,
  `TopologyByExample.NestedRectangles.not_locallyConnectedSpace`,
  `TopologyByExample.NestedRectangles.not_totallyPathDisconnectedSpace`.

## Tags

nested rectangles, locally connected, closed subset of the plane

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

namespace NestedRectangles

/-- The half-width `(n + 1) / (n + 2)` of the `n`-th rectangle (the rectangle `R_{n + 1}`). -/
noncomputable def halfWidth (n : ℕ) : ℝ := ((n : ℝ) + 1) / ((n : ℝ) + 2)

/-- The boundary of the `n`-th rectangle, `R_{n + 1}`: half-width `(n + 1) / (n + 2)`, half-height
`n + 1`. -/
noncomputable def rect (n : ℕ) : Set (ℝ × ℝ) :=
  {p | (|p.1| = halfWidth n ∧ |p.2| ≤ (n : ℝ) + 1) ∨ (|p.2| = (n : ℝ) + 1 ∧ |p.1| ≤ halfWidth n)}

/-- The nested rectangles: the lines `x = ±1` together with all the rectangles. -/
noncomputable def nestedRectangles : Set (ℝ × ℝ) := {p | |p.1| = 1} ∪ ⋃ n, rect n

theorem halfWidth_pos (n : ℕ) : 0 < halfWidth n := by unfold halfWidth; positivity

theorem halfWidth_lt_one (n : ℕ) : halfWidth n < 1 := by
  unfold halfWidth; rw [div_lt_one (by positivity)]; linarith

theorem one_sub_halfWidth (n : ℕ) : 1 - halfWidth n = 1 / ((n : ℝ) + 2) := by
  unfold halfWidth; field_simp; ring

/-- The half-widths, `n ≥ 1`, are at least `2 / 3`. -/
theorem two_thirds_le_halfWidth {n : ℕ} (hn : n ≠ 0) : 2 / 3 ≤ halfWidth n := by
  have : (1 : ℝ) ≤ n := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hn
  unfold halfWidth; rw [div_le_div_iff₀ (by norm_num) (by positivity)]; linarith

theorem halfWidth_zero : halfWidth 0 = 1 / 2 := by norm_num [halfWidth]

/-- The half-widths converge to `1`. -/
theorem tendsto_halfWidth : Tendsto halfWidth atTop (𝓝 1) := by
  have h : halfWidth = fun n : ℕ ↦ 1 - 1 / ((n : ℝ) + 2) := by
    ext n; rw [← one_sub_halfWidth]; ring
  rw [h]
  have h2 : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 2)) atTop (𝓝 0) := by
    have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
    refine this.congr fun n ↦ ?_
    simp only [Function.comp_apply, Nat.cast_add, Nat.cast_one]; ring
  simpa only [one_div, sub_zero] using h2.const_sub 1

/-- The possible absolute values of abscissae of points on vertical sides or lines. -/
noncomputable def widths : Set ℝ := insert 1 (range halfWidth)

theorem isClosed_widths : IsClosed widths := tendsto_halfWidth.isCompact_insert_range.isClosed

theorem countable_widths : widths.Countable := (countable_range _).insert 1

theorem isClosed_range_succ : IsClosed (range fun n : ℕ ↦ (n : ℝ) + 1) := by
  have h : (range fun n : ℕ ↦ (n : ℝ) + 1) = (fun x : ℝ ↦ x + 1) '' range ((↑) : ℕ → ℝ) := by
    rw [← range_comp]; rfl
  rw [h]
  exact (Homeomorph.addRight (1 : ℝ)).isClosedMap _ Nat.isClosedEmbedding_coe_real.isClosed_range

/-- The nested rectangles as the union of the "vertical" part (the lines and the vertical sides)
and the "horizontal" part (the horizontal sides), each described by closed conditions. -/
theorem nestedRectangles_eq : nestedRectangles =
    {p : ℝ × ℝ | |p.1| ∈ widths ∧ |p.2| * (1 - |p.1|) ≤ |p.1|} ∪
    {p : ℝ × ℝ | |p.2| ∈ range (fun n : ℕ ↦ (n : ℝ) + 1) ∧ |p.1| * (|p.2| + 1) ≤ |p.2|} := by
  ext p
  simp only [nestedRectangles, rect, widths, mem_union, mem_ofPred_eq, mem_iUnion, mem_insert_iff,
    mem_range]
  constructor
  · rintro (h | ⟨n, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩)
    · exact Or.inl ⟨Or.inl h, by rw [h]; simp only [sub_self, mul_zero, zero_le_one]⟩
    · refine Or.inl ⟨Or.inr ⟨n, h1.symm⟩, ?_⟩
      rw [h1, one_sub_halfWidth]
      have : |p.2| * (1 / ((n : ℝ) + 2)) ≤ ((n : ℝ) + 1) * (1 / ((n : ℝ) + 2)) :=
        mul_le_mul_of_nonneg_right h2 (by positivity)
      simpa only [one_div, halfWidth, div_eq_mul_one_div ((n : ℝ) + 1), ge_iff_le] using this
    · refine Or.inr ⟨⟨n, h1.symm⟩, ?_⟩
      rw [h1]
      have h3 : |p.1| * ((n : ℝ) + 2) ≤ halfWidth n * ((n : ℝ) + 2) :=
        mul_le_mul_of_nonneg_right h2 (by positivity)
      have h4 : halfWidth n * ((n : ℝ) + 2) = (n : ℝ) + 1 := by
        unfold halfWidth; field_simp
      linarith
  · rintro (⟨h1 | ⟨n, hn⟩, h2⟩ | ⟨⟨n, hn⟩, h2⟩)
    · exact Or.inl h1
    · refine Or.inr ⟨n, Or.inl ⟨hn.symm, ?_⟩⟩
      rw [← hn, one_sub_halfWidth] at h2
      have h3 : |p.2| * (1 / ((n : ℝ) + 2)) * ((n : ℝ) + 2) ≤
          halfWidth n * ((n : ℝ) + 2) := mul_le_mul_of_nonneg_right h2 (by positivity)
      have h4 : halfWidth n * ((n : ℝ) + 2) = (n : ℝ) + 1 := by
        unfold halfWidth; field_simp
      have h5 : |p.2| * (1 / ((n : ℝ) + 2)) * ((n : ℝ) + 2) = |p.2| := by field_simp
      linarith
    · refine Or.inr ⟨n, Or.inr ⟨hn.symm, ?_⟩⟩
      rw [← hn] at h2
      unfold halfWidth
      rw [le_div_iff₀ (by positivity)]
      linarith

/-- The nested rectangles form a closed subset of the plane. -/
theorem isClosed_nestedRectangles : IsClosed nestedRectangles := by
  rw [nestedRectangles_eq]
  have ha1 : Continuous fun p : ℝ × ℝ ↦ |p.1| := continuous_fst.abs
  have ha2 : Continuous fun p : ℝ × ℝ ↦ |p.2| := continuous_snd.abs
  refine IsClosed.union ?_ ?_
  · exact (isClosed_widths.preimage ha1).inter
      (isClosed_le (ha2.mul (continuous_const.sub ha1)) ha1)
  · exact (isClosed_range_succ.preimage ha2).inter
      (isClosed_le (ha1.mul (ha2.add continuous_const)) ha2)

end NestedRectangles

open NestedRectangles

/-- The nested rectangles: the subspace `NestedRectangles.nestedRectangles` of the plane. -/
abbrev NestedRectangles : Type := NestedRectangles.nestedRectangles

namespace NestedRectangles

/-- The point `(x, 0)` for `|x| = 1` or `|x|` a half-width. -/
theorem mk_mem_of_abs_mem {x : ℝ} (hx : |x| = 1) : ((x, 0) : ℝ × ℝ) ∈ nestedRectangles :=
  Or.inl hx

/-- The point `(halfWidth n, 0)` on the right side of the `n`-th rectangle. -/
theorem side_mem (n : ℕ) : ((halfWidth n, 0) : ℝ × ℝ) ∈ nestedRectangles :=
  Or.inr (mem_iUnion.2 ⟨n, Or.inl ⟨abs_of_pos (halfWidth_pos n), by rw [abs_zero]; positivity⟩⟩)

/-- The point `(1, 0)` of the space. -/
def one : NestedRectangles := ⟨(1, 0), Or.inl (by simp only [mem_ofPred_eq, abs_one])⟩

/-- The space is nonempty. -/
instance : Nonempty NestedRectangles := ⟨one⟩

/-- The nested rectangles are completely metrizable: a closed subset of the plane. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace NestedRectangles :=
  isClosed_nestedRectangles.isCompletelyMetrizableSpace

/-- The nested rectangles are σ-compact: a closed subset of the plane. -/
theorem sigmaCompactSpace : SigmaCompactSpace NestedRectangles :=
  isClosed_nestedRectangles.sigmaCompactSpace

/-- The nested rectangles are weakly locally compact: a closed subset of the plane is locally
compact. -/
theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace NestedRectangles :=
  have := isClosed_nestedRectangles.locallyCompactSpace
  inferInstance

/-- The nested rectangles are not compact: they contain the points `(0, n + 1)`. -/
theorem not_compactSpace : ¬CompactSpace NestedRectangles := by
  intro h
  have hK : IsCompact nestedRectangles := isCompact_iff_compactSpace.2 h
  obtain ⟨b, hb⟩ := (hK.image continuous_snd).bddAbove
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have hmem : ((0, (n : ℝ) + 1) : ℝ × ℝ) ∈ nestedRectangles :=
    Or.inr (mem_iUnion.2 ⟨n, Or.inr ⟨by rw [abs_of_pos (by positivity)],
      by rw [abs_zero]; exact (halfWidth_pos n).le⟩⟩)
  have := hb (mem_image_of_mem _ hmem)
  simp only at this
  linarith

/-- In the nested rectangles, the first rectangle is the set of points with `|x| < 2 / 3` and
`|y| < 2`, and also the set of points with `|x| ≤ 1 / 2` and `|y| ≤ 1`. -/
theorem abs_le_of_abs_lt {p : ℝ × ℝ} (hp : p ∈ nestedRectangles) (h1 : |p.1| < 2 / 3)
    (h2 : |p.2| < 2) : |p.1| ≤ 1 / 2 ∧ |p.2| ≤ 1 := by
  rcases hp with hp | hp
  · simp only [mem_ofPred_eq] at hp; linarith
  obtain ⟨n, hn⟩ := mem_iUnion.1 hp
  have hn0 : n = 0 := by
    by_contra hne
    rcases hn with ⟨h3, -⟩ | ⟨h3, -⟩
    · linarith [two_thirds_le_halfWidth hne]
    · have : (1 : ℝ) ≤ n := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hne
      linarith
  subst hn0
  rcases hn with ⟨h3, h4⟩ | ⟨h3, h4⟩
  · rw [halfWidth_zero] at h3; simp only [CharP.cast_eq_zero, zero_add] at h4
    exact ⟨h3.le, h4⟩
  · rw [halfWidth_zero] at h4; simp only [CharP.cast_eq_zero, zero_add] at h3
    exact ⟨h4, h3.le⟩

/-- The nested rectangles are not connected: the first rectangle is open and closed. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace NestedRectangles := by
  intro h
  let s : Set NestedRectangles := {p | |(p : ℝ × ℝ).1| < 2 / 3 ∧ |(p : ℝ × ℝ).2| < 2}
  have hs : s = {p : NestedRectangles | |(p : ℝ × ℝ).1| ≤ 1 / 2 ∧ |(p : ℝ × ℝ).2| ≤ 1} := by
    ext ⟨p, hp⟩
    constructor
    · rintro ⟨h1, h2⟩; exact abs_le_of_abs_lt hp h1 h2
    · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩
  have ha1 : Continuous fun p : NestedRectangles ↦ |(p : ℝ × ℝ).1| :=
    (continuous_fst.comp continuous_subtypeVal).abs
  have ha2 : Continuous fun p : NestedRectangles ↦ |(p : ℝ × ℝ).2| :=
    (continuous_snd.comp continuous_subtypeVal).abs
  have hopen : IsOpen s :=
    (isOpen_lt ha1 continuous_const).inter (isOpen_lt ha2 continuous_const)
  have hclosed : IsClosed s := by
    rw [hs]; exact (isClosed_le ha1 continuous_const).inter (isClosed_le ha2 continuous_const)
  rcases isClopen_iff.1 ⟨hclosed, hopen⟩ with he | hu
  · have hmem : (⟨(halfWidth 0, 0), side_mem 0⟩ : NestedRectangles) ∈ s := by
      simp only [s, mem_ofPred_eq, halfWidth_zero, abs_zero]; norm_num
    rw [he] at hmem; exact hmem
  · have hmem : one ∈ s := hu ▸ mem_univ _
    simp only [s, one, mem_ofPred_eq, abs_one] at hmem
    norm_num at hmem

/-- The nested rectangles are not locally connected, at `(1, 0)`. Near that point the abscissae of
the points of the space lie in the countable set of the numbers `1` and `(n + 1) / (n + 2)`, so a
connected neighbourhood would lie on the line `x = 1`; but the points `((n + 1) / (n + 2), 0)`
converge to `(1, 0)`. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace NestedRectangles := by
  intro h
  set U : Set NestedRectangles := {p | 3 / 4 < (p : ℝ × ℝ).1 ∧ |(p : ℝ × ℝ).2| < 1 / 2}
  have hU : U ∈ 𝓝 one :=
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      (isOpen_lt (continuous_snd.comp continuous_subtypeVal).abs continuous_const)).mem_nhds
      (by norm_num [U, one])
  obtain ⟨V, hV, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.1 h one U hU
  -- the abscissae of points of `U` lie in `widths`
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

/-- The nested rectangles are not totally path disconnected: the line `x = 1` contains distinct
points joined by a path. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace NestedRectangles := by
  intro h
  have hS : IsPathConnected (({1} : Set ℝ) ×ˢ (univ : Set ℝ)) :=
    ((convex_singleton (1 : ℝ)).prod convex_univ).isPathConnected
      ⟨(1, 0), rfl, mem_univ _⟩
  have hsub : ({1} : Set ℝ) ×ˢ (univ : Set ℝ) ⊆ nestedRectangles := by
    rintro p ⟨hp, -⟩
    exact Or.inl (show |p.1| = 1 by rw [mem_singleton_iff.1 hp, abs_one])
  have hj := ((hS.joinedIn (1, 0) ⟨rfl, mem_univ _⟩ (1, 1) ⟨rfl, mem_univ _⟩).mono
    hsub).joined_subtype
  have := congrArg (fun p : NestedRectangles ↦ (p : ℝ × ℝ).2) (h.eq_of_joined _ _ hj)
  norm_num at this

end NestedRectangles

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.SimplifiedArensSquare
section _Consolidated_003

/-!
# The simplified Arens square

In this file we define `TopologyByExample.SimplifiedArensSquare`, the open unit square
`(0, 1) × (0, 1)` together with the two corners `(0, 0)` and `(1, 0)`. The points of the open
square have their Euclidean neighbourhoods; a basic neighbourhood of `(0, 0)` is the corner
together with the points of the open square with `x < 1/2` and `y < ε`, and one of `(1, 0)` is the
corner together with those with `1/2 < x` and `y < ε`.

The space is Hausdorff but not Urysohn: the closures of the basic neighbourhoods of the two corners
both contain the points `(1/2, y)` with `y` small. So every continuous map from it to a Urysohn
space takes the same value at the two corners. The identity map from the same set with the
Euclidean topology is continuous, which makes the space path connected, locally path connected and
σ-compact; it is second countable, semiregular, of second category and not pseudocompact.

## Main definitions

* `TopologyByExample.SimplifiedArensSquare`: the space.
* `TopologyByExample.SimplifiedArensSquare.basic`: the basic neighbourhoods.

## Main statements

* `TopologyByExample.SimplifiedArensSquare.hasBasis_nhds`: neighbourhood bases.
* `TopologyByExample.SimplifiedArensSquare.continuousOn_ofPlane`: the identity map from the
  Euclidean topology is continuous.
* Instances: `T2Space`, `SecondCountableTopology`, `PathConnectedSpace`,
  `LocallyPathConnectedSpace`, `SigmaCompactSpace`, `SemiregularSpace`.
* `TopologyByExample.SimplifiedArensSquare.closure_inter_closure_nonempty`,
  `TopologyByExample.SimplifiedArensSquare.not_t25Space`,
  `TopologyByExample.SimplifiedArensSquare.eq_of_continuous`: the failure of the Urysohn property.
* `TopologyByExample.SimplifiedArensSquare.not_isMeagre_univ`: the space is of second category.
* `TopologyByExample.SimplifiedArensSquare.not_pseudocompactSpace`.

## Tags

simplified Arens square, Urysohn space, T₂½, semiregular, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Metric

namespace TopologyByExample

/-- The points of the simplified Arens square in the plane: the open unit square and the two
corners `(0, 0)` and `(1, 0)`. -/
def simplifiedArensSet : Set (ℝ × ℝ) :=
  {p | p = (0, 0) ∨ p = (1, 0) ∨ (0 < p.1 ∧ p.1 < 1 ∧ 0 < p.2 ∧ p.2 < 1)}

/-- The simplified Arens square. -/
def SimplifiedArensSquare : Type := ↥simplifiedArensSet

namespace SimplifiedArensSquare

/-- The left corner `(0, 0)`. -/
def left : SimplifiedArensSquare := ⟨(0, 0), .inl rfl⟩

/-- The right corner `(1, 0)`. -/
def right : SimplifiedArensSquare := ⟨(1, 0), .inr (.inl rfl)⟩

/-- The point of the plane underlying a point of the space. -/
def toPlane (p : SimplifiedArensSquare) : ℝ × ℝ := Subtype.val (p : ↥simplifiedArensSet)

/-- Points with the same underlying point of the plane are equal. -/
theorem toPlane_injective : Injective toPlane := Subtype.val_injective

@[simp] theorem toPlane_left : left.toPlane = (0, 0) := rfl

@[simp] theorem toPlane_right : right.toPlane = (1, 0) := rfl

/-- A point is a corner or lies in the open unit square. -/
theorem cases (p : SimplifiedArensSquare) :
    p = left ∨ p = right ∨
      (0 < p.toPlane.1 ∧ p.toPlane.1 < 1 ∧ 0 < p.toPlane.2 ∧ p.toPlane.2 < 1) := by
  rcases p.property with h | h | h
  · exact .inl (toPlane_injective h)
  · exact .inr (.inl (toPlane_injective h))
  · exact .inr (.inr h)

/-- A point off the axis lies in the open unit square. -/
theorem bounds_of_ne {p : SimplifiedArensSquare} (h : p.toPlane.2 ≠ 0) :
    0 < p.toPlane.1 ∧ p.toPlane.1 < 1 ∧ 0 < p.toPlane.2 ∧ p.toPlane.2 < 1 := by
  rcases p.cases with rfl | rfl | h'
  · simp only [toPlane_left, ne_eq, not_true_eq_false] at h
  · simp only [toPlane_right, ne_eq, not_true_eq_false] at h
  · exact h'

/-- The heights are nonnegative. -/
theorem snd_nonneg (p : SimplifiedArensSquare) : 0 ≤ p.toPlane.2 := by
  rcases p.cases with rfl | rfl | h
  · simp only [toPlane_left, Std.le_refl]
  · simp only [toPlane_right, Std.le_refl]
  · exact h.2.2.1.le

/-- The horizontal distance is at most the distance. -/
theorem abs_fst_sub_le_dist (p q : ℝ × ℝ) : |p.1 - q.1| ≤ dist p q := by
  rw [← Real.dist_eq, Prod.dist_eq]; exact le_max_left _ _

/-- The vertical distance is at most the distance. -/
theorem abs_snd_sub_le_dist (p q : ℝ × ℝ) : |p.2 - q.2| ≤ dist p q := by
  rw [← Real.dist_eq, Prod.dist_eq]; exact le_max_right _ _

/-- The basic neighbourhood of radius `ε` of a point. -/
noncomputable def basic (z : SimplifiedArensSquare) (ε : ℝ) : Set SimplifiedArensSquare :=
  if z.toPlane.2 = 0 then
    if z.toPlane.1 < 1 / 2 then
      {p | p = z ∨ (p.toPlane.1 < 1 / 2 ∧ p.toPlane.2 < ε ∧ p.toPlane.2 ≠ 0)}
    else {p | p = z ∨ (1 / 2 < p.toPlane.1 ∧ p.toPlane.2 < ε ∧ p.toPlane.2 ≠ 0)}
  else {p | dist p.toPlane z.toPlane < ε ∧ p.toPlane.2 ≠ 0}

/-- The basic neighbourhoods of the left corner. -/
theorem basic_left (ε : ℝ) : basic left ε =
    {p | p = left ∨ (p.toPlane.1 < 1 / 2 ∧ p.toPlane.2 < ε ∧ p.toPlane.2 ≠ 0)} := by
  simp only [basic, toPlane_left, ↓reduceIte]; norm_num

/-- The basic neighbourhoods of the right corner. -/
theorem basic_right (ε : ℝ) : basic right ε =
    {p | p = right ∨ (1 / 2 < p.toPlane.1 ∧ p.toPlane.2 < ε ∧ p.toPlane.2 ≠ 0)} := by
  simp only [basic, toPlane_right, ↓reduceIte]; norm_num

/-- The basic neighbourhoods of a point of the open square. -/
theorem basic_of_ne {z : SimplifiedArensSquare} (h : z.toPlane.2 ≠ 0) (ε : ℝ) :
    basic z ε = {p | dist p.toPlane z.toPlane < ε ∧ p.toPlane.2 ≠ 0} := by
  simp only [basic, h, ↓reduceIte]

/-- A point lies in its basic neighbourhoods of positive radius. -/
theorem mem_basic_self (z : SimplifiedArensSquare) {ε : ℝ} (hε : 0 < ε) : z ∈ basic z ε := by
  rcases z.cases with rfl | rfl | h
  · rw [basic_left]; exact .inl rfl
  · rw [basic_right]; exact .inl rfl
  · rw [basic_of_ne h.2.2.1.ne']; exact ⟨by simpa only [dist_self] using hε, h.2.2.1.ne'⟩

/-- The basic neighbourhoods shrink with the radius. -/
theorem basic_mono (z : SimplifiedArensSquare) {δ ε : ℝ} (h : δ ≤ ε) : basic z δ ⊆ basic z ε := by
  rcases z.cases with rfl | rfl | hz
  · rw [basic_left, basic_left]
    exact fun p hp ↦ hp.imp id fun hp ↦ ⟨hp.1, hp.2.1.trans_le h, hp.2.2⟩
  · rw [basic_right, basic_right]
    exact fun p hp ↦ hp.imp id fun hp ↦ ⟨hp.1, hp.2.1.trans_le h, hp.2.2⟩
  · rw [basic_of_ne hz.2.2.1.ne', basic_of_ne hz.2.2.1.ne']
    exact fun p hp ↦ ⟨hp.1.trans_le h, hp.2⟩

/-- A point off the axis has a basic neighbourhood inside a Euclidean ball around it, off the
axis. -/
theorem basic_subset_of_ne {q : SimplifiedArensSquare} (hq : q.toPlane.2 ≠ 0) {T : Set _}
    {r : ℝ} (hr : 0 < r)
    (hT : ∀ p : SimplifiedArensSquare, dist p.toPlane q.toPlane < r → p.toPlane.2 ≠ 0 → p ∈ T) :
    ∃ δ > 0, basic q δ ⊆ T :=
  ⟨r, hr, fun p hp ↦ by rw [basic_of_ne hq] at hp; exact hT p hp.1 hp.2⟩

/-- Every point of a basic neighbourhood of positive radius has a basic neighbourhood inside
it. -/
theorem exists_basic_subset {z : SimplifiedArensSquare} {ε : ℝ} (hε : 0 < ε)
    {q : SimplifiedArensSquare} (hq : q ∈ basic z ε) : ∃ δ > 0, basic q δ ⊆ basic z ε := by
  rcases z.cases with rfl | rfl | hz
  · rw [basic_left] at hq ⊢
    rcases hq with rfl | ⟨h1, h2, h0⟩
    · exact ⟨ε, hε, (basic_left ε).subset⟩
    refine basic_subset_of_ne h0 (r := min (1 / 2 - q.toPlane.1) (ε - q.toPlane.2))
      (lt_min (by linarith) (by linarith)) fun p hp hp0 ↦ .inr ⟨?_, ?_, hp0⟩
    · have := abs_lt.1 ((abs_fst_sub_le_dist p.toPlane q.toPlane).trans_lt
        (hp.trans_le (min_le_left _ _)))
      linarith [this.2]
    · have := abs_lt.1 ((abs_snd_sub_le_dist p.toPlane q.toPlane).trans_lt
        (hp.trans_le (min_le_right _ _)))
      linarith [this.2]
  · rw [basic_right] at hq ⊢
    rcases hq with rfl | ⟨h1, h2, h0⟩
    · exact ⟨ε, hε, (basic_right ε).subset⟩
    refine basic_subset_of_ne h0 (r := min (q.toPlane.1 - 1 / 2) (ε - q.toPlane.2))
      (lt_min (by linarith) (by linarith)) fun p hp hp0 ↦ .inr ⟨?_, ?_, hp0⟩
    · have := abs_lt.1 ((abs_fst_sub_le_dist p.toPlane q.toPlane).trans_lt
        (hp.trans_le (min_le_left _ _)))
      linarith [this.1]
    · have := abs_lt.1 ((abs_snd_sub_le_dist p.toPlane q.toPlane).trans_lt
        (hp.trans_le (min_le_right _ _)))
      linarith [this.2]
  · rw [basic_of_ne hz.2.2.1.ne'] at hq ⊢
    obtain ⟨h1, h0⟩ := hq
    refine basic_subset_of_ne h0 (r := ε - dist q.toPlane z.toPlane) (by linarith)
      fun p hp hp0 ↦ ⟨?_, hp0⟩
    linarith [dist_triangle p.toPlane q.toPlane z.toPlane]

/-- The topology: a set is open if it contains a basic neighbourhood of each of its points. -/
instance : TopologicalSpace SimplifiedArensSquare where
  IsOpen U := ∀ z ∈ U, ∃ ε > 0, basic z ε ⊆ U
  isOpen_univ _ _ := ⟨1, one_pos, subset_univ _⟩
  isOpen_inter s t hs ht z hz := by
    obtain ⟨ε, hε, h⟩ := hs z hz.1
    obtain ⟨δ, hδ, h'⟩ := ht z hz.2
    exact ⟨min ε δ, lt_min hε hδ, subset_inter ((basic_mono z (min_le_left _ _)).trans h)
      ((basic_mono z (min_le_right _ _)).trans h')⟩
  isOpen_sUnion S hS := by
    rintro z ⟨t, ht, hz⟩
    obtain ⟨ε, hε, h⟩ := hS t ht z hz
    exact ⟨ε, hε, h.trans (subset_sUnion_of_mem ht)⟩

/-- The basic neighbourhoods of positive radius are open. -/
theorem isOpen_basic (z : SimplifiedArensSquare) {ε : ℝ} (hε : 0 < ε) : IsOpen (basic z ε) :=
  fun _ hq ↦ exists_basic_subset hε hq

/-- The basic neighbourhoods of positive radius form a base of neighbourhoods of each point. -/
theorem hasBasis_nhds (z : SimplifiedArensSquare) :
    (𝓝 z).HasBasis (fun ε : ℝ ↦ 0 < ε) (basic z) := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨ε, hε, h⟩ ↦
    mem_of_superset ((isOpen_basic z hε).mem_nhds (mem_basic_self z hε)) h⟩⟩
  obtain ⟨V, hVt, hV, hzV⟩ := mem_nhds_iff.1 ht
  obtain ⟨ε, hε, h⟩ := hV z hzV
  exact ⟨ε, hε, h.trans hVt⟩

/-- The height is continuous. -/
theorem continuous_snd : Continuous fun p : SimplifiedArensSquare ↦ p.toPlane.2 := by
  refine continuous_iff_continuousAt.2 fun z ↦
    ((hasBasis_nhds z).tendsto_iff Metric.nhds_basis_ball).2 fun ε hε ↦ ⟨ε, hε, fun q hq ↦ ?_⟩
  rw [mem_ball, Real.dist_eq]
  rcases z.cases with rfl | rfl | hz
  · rw [basic_left] at hq
    rcases hq with rfl | hq
    · simpa only [toPlane_left, sub_self, abs_zero]
    · change |q.toPlane.2 - left.toPlane.2| < ε
      rw [toPlane_left, sub_zero, abs_of_nonneg q.snd_nonneg]; exact hq.2.1
  · rw [basic_right] at hq
    rcases hq with rfl | hq
    · simpa only [toPlane_right, sub_self, abs_zero]
    · change |q.toPlane.2 - right.toPlane.2| < ε
      rw [toPlane_right, sub_zero, abs_of_nonneg q.snd_nonneg]; exact hq.2.1
  · rw [basic_of_ne hz.2.2.1.ne'] at hq
    exact (abs_snd_sub_le_dist _ _).trans_lt hq.1

/-! ### The Euclidean topology is finer -/

/-- The map from the plane, sending a point of the set to itself (and every other point to the
left corner). -/
noncomputable def ofPlane (p : ℝ × ℝ) : SimplifiedArensSquare := by
  classical
  exact if h : p ∈ simplifiedArensSet then ⟨p, h⟩ else left

/-- On the set, `ofPlane` is a left inverse of `toPlane`. -/
theorem ofPlane_toPlane (p : SimplifiedArensSquare) : ofPlane p.toPlane = p := by
  unfold ofPlane
  exact dite_eq_left p.property

/-- `ofPlane` maps the set onto the space. -/
theorem ofPlane_image : ofPlane '' simplifiedArensSet = univ :=
  eq_univ_of_forall fun p ↦ ⟨p.toPlane, p.property, ofPlane_toPlane p⟩

/-- `toPlane` of `ofPlane` on the set. -/
theorem toPlane_ofPlane {p : ℝ × ℝ} (hp : p ∈ simplifiedArensSet) : (ofPlane p).toPlane = p := by
  simp only [toPlane, ofPlane, hp, ↓reduceDIte]

/-- **The identity map from the Euclidean topology is continuous**: every basic neighbourhood
contains the points of the set in a Euclidean ball. -/
theorem continuousOn_ofPlane : ContinuousOn ofPlane simplifiedArensSet := by
  intro z hz
  have hz' : (ofPlane z).toPlane = z := toPlane_ofPlane hz
  refine ((hasBasis_nhds (ofPlane z)).tendsto_right_iff).2 fun ε hε ↦ ?_
  rw [eventually_nhdsWithin_iff]
  -- It suffices to find a Euclidean ball around `z` whose points of the set lie in the basic
  -- neighbourhood.
  suffices ∃ δ > 0, ∀ p ∈ simplifiedArensSet, dist p z < δ → ofPlane p ∈ basic (ofPlane z) ε by
    obtain ⟨δ, hδ, h⟩ := this
    exact Metric.eventually_nhds_iff.2 ⟨δ, hδ, fun p hp hpE ↦ h p hpE hp⟩
  rcases (ofPlane z).cases with h | h | h
  · refine ⟨min ε (1 / 2), lt_min hε (by norm_num), fun p hp hpz ↦ ?_⟩
    rw [h, basic_left]
    have hz0 : z = (0, 0) := by rw [← hz', h, toPlane_left]
    subst hz0
    have h1 := abs_fst_sub_le_dist p (0, 0)
    have h2 := abs_snd_sub_le_dist p (0, 0)
    simp only [sub_zero] at h1 h2
    rcases (ofPlane p).cases with hp' | hp' | hp'
    · exact .inl hp'
    · have hpeq : p = (1, 0) := by rw [← toPlane_ofPlane hp, hp', toPlane_right]
      have : |p.1| = 1 := by rw [hpeq]; norm_num
      linarith [min_le_right ε (1 / 2)]
    · rw [toPlane_ofPlane hp] at hp'
      refine .inr ⟨?_, ?_, ?_⟩ <;> rw [toPlane_ofPlane hp]
      · linarith [le_abs_self p.1, min_le_right ε (1 / 2)]
      · linarith [le_abs_self p.2, min_le_left ε (1 / 2)]
      · exact hp'.2.2.1.ne'
  · refine ⟨min ε (1 / 2), lt_min hε (by norm_num), fun p hp hpz ↦ ?_⟩
    rw [h, basic_right]
    have hz0 : z = (1, 0) := by rw [← hz', h, toPlane_right]
    subst hz0
    have h1 := abs_fst_sub_le_dist p (1, 0)
    have h2 := abs_snd_sub_le_dist p (1, 0)
    simp only [sub_zero] at h1 h2
    rcases (ofPlane p).cases with hp' | hp' | hp'
    · have hpeq : p = (0, 0) := by rw [← toPlane_ofPlane hp, hp', toPlane_left]
      have : |p.1 - 1| = 1 := by rw [hpeq]; norm_num
      linarith [min_le_right ε (1 / 2)]
    · exact .inl hp'
    · rw [toPlane_ofPlane hp] at hp'
      refine .inr ⟨?_, ?_, ?_⟩ <;> rw [toPlane_ofPlane hp]
      · linarith [neg_abs_le (p.1 - 1), min_le_right ε (1 / 2)]
      · linarith [le_abs_self p.2, min_le_left ε (1 / 2)]
      · exact hp'.2.2.1.ne'
  · have h0 : (ofPlane z).toPlane.2 ≠ 0 := h.2.2.1.ne'
    have hz2 : 0 < z.2 := by rw [← hz']; exact h.2.2.1
    refine ⟨min ε z.2, lt_min hε hz2, fun p hp hpz ↦ ?_⟩
    rw [basic_of_ne h0]
    refine ⟨?_, ?_⟩ <;> rw [toPlane_ofPlane hp]
    · rw [hz']; exact hpz.trans_le (min_le_left _ _)
    · intro hp0
      have := abs_snd_sub_le_dist p z
      rw [hp0, zero_sub, abs_neg, abs_of_pos hz2] at this
      linarith [min_le_right ε z.2]

/-! ### Separation -/

/-- **The simplified Arens square is Hausdorff.** Points at different heights are separated by
the height; the two corners by their basic neighbourhoods, on the two sides of `x = 1/2`; two
points of the open square at the same height by Euclidean balls. -/
instance : T2Space SimplifiedArensSquare := by
  refine ⟨fun z w hzw ↦ ?_⟩
  by_cases hy : z.toPlane.2 = w.toPlane.2
  · rcases z.cases with rfl | rfl | hz <;> rcases w.cases with rfl | rfl | hw
    · exact absurd rfl hzw
    · refine ⟨_, _, isOpen_basic left one_pos, isOpen_basic right one_pos,
        mem_basic_self _ one_pos, mem_basic_self _ one_pos, disjoint_left.2 fun p hp hp' ↦ ?_⟩
      rw [basic_left] at hp; rw [basic_right] at hp'
      rcases hp with rfl | hp <;> rcases hp' with hp' | hp'
      · exact absurd (congrArg toPlane hp') (by simp)
      · norm_num at hp'
      · rw [hp'] at hp; norm_num at hp
      · linarith [hp.1, hp'.1]
    · simp at hy; linarith [hw.2.2.1]
    · refine ⟨_, _, isOpen_basic right one_pos, isOpen_basic left one_pos,
        mem_basic_self _ one_pos, mem_basic_self _ one_pos, disjoint_left.2 fun p hp hp' ↦ ?_⟩
      rw [basic_right] at hp; rw [basic_left] at hp'
      rcases hp with rfl | hp <;> rcases hp' with hp' | hp'
      · exact absurd (congrArg toPlane hp') (by simp)
      · norm_num at hp'
      · rw [hp'] at hp; norm_num at hp
      · linarith [hp.1, hp'.1]
    · exact absurd rfl hzw
    · simp at hy; linarith [hw.2.2.1]
    · simp at hy; linarith [hz.2.2.1]
    · simp at hy; linarith [hz.2.2.1]
    · have hne : z.toPlane ≠ w.toPlane := fun h ↦ hzw (toPlane_injective h)
      have hr : 0 < dist z.toPlane w.toPlane / 2 := half_pos (dist_pos.2 hne)
      refine ⟨_, _, isOpen_basic z hr, isOpen_basic w hr, mem_basic_self z hr,
        mem_basic_self w hr, disjoint_left.2 fun p hp hp' ↦ ?_⟩
      rw [basic_of_ne hz.2.2.1.ne'] at hp
      rw [basic_of_ne hw.2.2.1.ne'] at hp'
      linarith [dist_triangle_left z.toPlane w.toPlane p.toPlane, hp.1, hp'.1]
  · obtain ⟨u, v, hu, hv, hzu, hwv, huv⟩ := t2_separation hy
    exact ⟨_, _, hu.preimage continuous_snd, hv.preimage continuous_snd, hzu, hwv,
      huv.preimage _⟩

/-- The distance between two points at the same height. -/
theorem dist_mk_same_snd (a b y : ℝ) : dist (a, y) (b, y) = |a - b| := by
  rw [Prod.dist_eq, dist_self, Real.dist_eq]; exact max_eq_left (abs_nonneg _)

/-- For `0 < y < ε`, the point `(1/2, y)` lies in the closures of the basic neighbourhoods of
radius `ε` of the two corners. -/
theorem mid_mem_closure {y : ℝ} (hy0 : 0 < y) (hy1 : y < 1) {ε : ℝ} (hyε : y < ε) :
    ofPlane (1 / 2, y) ∈ closure (basic left ε) ∩ closure (basic right ε) := by
  have hm : ((1 / 2 : ℝ), y) ∈ simplifiedArensSet :=
    .inr (.inr ⟨by norm_num, by norm_num, hy0, hy1⟩)
  have hm' := toPlane_ofPlane hm
  have hm0 : (ofPlane (1 / 2, y)).toPlane.2 ≠ 0 := by rw [hm']; exact hy0.ne'
  -- A point of height `y` within `η` of `(1/2, y)`, with `x` in a given range.
  have key : ∀ η > 0, ∀ t : ℝ, 0 < t → t < 1 → |t - 1 / 2| < η →
      ofPlane (t, y) ∈ basic (ofPlane (1 / 2, y)) η ∧ (ofPlane (t, y)).toPlane = (t, y) := by
    intro η hη t ht0 ht1 htη
    have ht : (t, y) ∈ simplifiedArensSet := .inr (.inr ⟨ht0, ht1, hy0, hy1⟩)
    refine ⟨?_, toPlane_ofPlane ht⟩
    rw [basic_of_ne hm0]
    refine ⟨?_, ?_⟩ <;> rw [toPlane_ofPlane ht]
    · rw [hm', dist_mk_same_snd]; exact htη
    · exact hy0.ne'
  constructor
  · refine (mem_closure_iff_nhds_basis' (hasBasis_nhds _)).2 fun η hη ↦ ?_
    set t := max (1 / 4) (1 / 2 - η / 2)
    have ht1 : 1 / 4 ≤ t := le_max_left _ _
    have ht2 : 1 / 2 - η / 2 ≤ t := le_max_right _ _
    have ht3 : t < 1 / 2 := max_lt (by norm_num) (by linarith)
    obtain ⟨h1, h2⟩ := key η hη t (by linarith) (by linarith)
      (abs_lt.2 ⟨by linarith, by linarith⟩)
    refine ⟨_, h1, ?_⟩
    rw [basic_left]
    refine .inr ⟨?_, ?_, ?_⟩ <;> rw [h2]
    · exact ht3
    · exact hyε
    · exact hy0.ne'
  · refine (mem_closure_iff_nhds_basis' (hasBasis_nhds _)).2 fun η hη ↦ ?_
    set t := min (3 / 4) (1 / 2 + η / 2)
    have ht1 : t ≤ 3 / 4 := min_le_left _ _
    have ht2 : t ≤ 1 / 2 + η / 2 := min_le_right _ _
    have ht3 : 1 / 2 < t := lt_min (by norm_num) (by linarith)
    obtain ⟨h1, h2⟩ := key η hη t (by linarith) (by linarith)
      (abs_lt.2 ⟨by linarith, by linarith⟩)
    refine ⟨_, h1, ?_⟩
    rw [basic_right]
    refine .inr ⟨?_, ?_, ?_⟩ <;> rw [h2]
    · exact ht3
    · exact hyε
    · exact hy0.ne'

/-- **The closures of any neighbourhoods of the two corners meet.** -/
theorem closure_inter_closure_nonempty {s t : Set SimplifiedArensSquare} (hs : s ∈ 𝓝 left)
    (ht : t ∈ 𝓝 right) : (closure s ∩ closure t).Nonempty := by
  obtain ⟨ε, hε, hεs⟩ := (hasBasis_nhds left).mem_iff.1 hs
  obtain ⟨δ, hδ, hδt⟩ := (hasBasis_nhds right).mem_iff.1 ht
  set η := min (min ε δ) 1
  have hη : 0 < η := lt_min (lt_min hε hδ) one_pos
  have h := mid_mem_closure (y := η / 2) (by positivity) (by linarith [min_le_right (min ε δ) 1])
    (ε := η) (by linarith)
  exact ⟨_, closure_mono ((basic_mono _ ((min_le_left _ _).trans (min_le_left _ _))).trans hεs)
      h.1,
    closure_mono ((basic_mono _ ((min_le_left _ _).trans (min_le_right _ _))).trans hδt) h.2⟩

/-- **The simplified Arens square is not Urysohn**: the two corners have no neighbourhoods with
disjoint closures. -/
theorem not_t25Space : ¬T25Space SimplifiedArensSquare := fun _ ↦ by
  have hne : left ≠ right := fun h ↦ by
    have := congrArg toPlane h
    simp only [toPlane_left, toPlane_right, Prod.mk.injEq, zero_ne_one, and_true] at this
  obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure hne
  exact (closure_inter_closure_nonempty hs ht).ne_empty hst.inter_eq

/-- **A continuous map from the simplified Arens square to a Urysohn space (such as `ℝ`) takes
the same value at the two corners.** -/
theorem eq_of_continuous {Y : Type*} [TopologicalSpace Y] [T25Space Y]
    {f : SimplifiedArensSquare → Y} (hf : Continuous f) : f left = f right := by
  by_contra hne
  obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure hne
  obtain ⟨z, hzs, hzt⟩ := closure_inter_closure_nonempty (hf.continuousAt.preimage_mem_nhds hs)
    (hf.continuousAt.preimage_mem_nhds ht)
  exact hst.le_bot ⟨hf.closure_preimage_subset s hzs, hf.closure_preimage_subset t hzt⟩

/-! ### The open square -/

/-- The open unit square, with the Euclidean topology. -/
abbrev OpenSquare : Type := ↥(Ioo (0 : ℝ) 1 ×ˢ Ioo (0 : ℝ) 1)

/-- The open unit square lies in the set. -/
theorem openSquare_subset : Ioo (0 : ℝ) 1 ×ˢ Ioo (0 : ℝ) 1 ⊆ simplifiedArensSet :=
  fun _ hp ↦ .inr (.inr ⟨hp.1.1, hp.1.2, hp.2.1, hp.2.2⟩)

/-- The inclusion of the open unit square. -/
noncomputable def incl (p : OpenSquare) : SimplifiedArensSquare := ofPlane p

/-- The inclusion of the open square is continuous. -/
theorem continuous_incl : Continuous incl :=
  continuousOn_ofPlane.comp_continuous continuous_subtypeVal fun p ↦ openSquare_subset p.property

/-- The inclusion of the open square is an open map: the basic neighbourhoods of a point of the
open square are Euclidean balls. -/
theorem isOpenMap_incl : IsOpenMap incl := by
  intro V hV
  rintro _ ⟨v, hv, rfl⟩
  obtain ⟨r, hr, hrV⟩ := Metric.isOpen_iff.1 hV v hv
  have hv' : (incl v).toPlane = v.val := toPlane_ofPlane (openSquare_subset v.property)
  have h0 : (incl v).toPlane.2 ≠ 0 := by rw [hv']; exact v.property.2.1.ne'
  refine ⟨r, hr, fun q hq ↦ ?_⟩
  rw [basic_of_ne h0, hv'] at hq
  obtain ⟨hq1, hq0⟩ := hq
  have hb := bounds_of_ne hq0
  have hqS : q.toPlane ∈ Ioo (0 : ℝ) 1 ×ˢ Ioo (0 : ℝ) 1 := ⟨⟨hb.1, hb.2.1⟩, hb.2.2.1, hb.2.2.2⟩
  refine ⟨⟨q.toPlane, hqS⟩, hrV ?_, ofPlane_toPlane q⟩
  rw [mem_ball, Subtype.dist_eq]
  exact hq1

/-- The space is the image of the open square together with the two corners. -/
theorem range_incl_union : range incl ∪ {left, right} = univ := by
  refine eq_univ_of_forall fun p ↦ ?_
  rcases p.cases with rfl | rfl | h
  · exact .inr (.inl rfl)
  · exact .inr (.inr rfl)
  · exact .inl ⟨⟨p.toPlane, ⟨h.1, h.2.1⟩, h.2.2.1, h.2.2.2⟩, ofPlane_toPlane p⟩

/-- **The simplified Arens square is σ-compact**: the open square is σ-compact. -/
instance : SigmaCompactSpace SimplifiedArensSquare := by
  have : LocallyCompactSpace OpenSquare := (isOpen_Ioo.prod isOpen_Ioo).locallyCompactSpace
  rw [← isSigmaCompact_univ_iff, ← range_incl_union, ← sUnion_pair]
  refine isSigmaCompact_sUnion _ (countable_singleton _ |>.insert _) ?_
  rintro ⟨s, rfl | rfl⟩
  · exact isSigmaCompact_range continuous_incl
  · exact (finite_singleton right |>.insert left).isCompact.isSigmaCompact

/-- **The simplified Arens square is of second category**: the open square, a Baire space, maps
onto an open subset by a continuous open map. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set SimplifiedArensSquare) := by
  have : LocallyCompactSpace OpenSquare := (isOpen_Ioo.prod isOpen_Ioo).locallyCompactSpace
  intro h
  have := h.preimage_of_isOpenMap continuous_incl isOpenMap_incl
  rw [preimage_univ] at this
  exact not_isMeagre_of_isOpen isOpen_univ
    ⟨⟨(1 / 2, 1 / 2), ⟨by norm_num, by norm_num⟩, by norm_num, by norm_num⟩, trivial⟩ this

/-! ### Connectedness -/

/-- A point of the plane in the set lies in the image of a set of points of the space exactly when
the corresponding point of the space lies in it. -/
theorem mem_image_toPlane {p : ℝ × ℝ} (hp : p ∈ simplifiedArensSet)
    {S : Set SimplifiedArensSquare} : p ∈ toPlane '' S ↔ ofPlane p ∈ S :=
  ⟨fun ⟨q, hq, hqp⟩ ↦ by rw [← hqp, ofPlane_toPlane]; exact hq,
    fun h ↦ ⟨ofPlane p, h, toPlane_ofPlane hp⟩⟩

/-- A set of points whose underlying set in the plane is star-shaped is path connected. -/
theorem isPathConnected_of_starConvex {S : Set SimplifiedArensSquare} {z : SimplifiedArensSquare}
    (hz : z ∈ S) (h : StarConvex ℝ z.toPlane (toPlane '' S)) : IsPathConnected S := by
  have hS : S = ofPlane '' (toPlane '' S) := by
    rw [image_image]; simp only [ofPlane_toPlane, image_id']
  rw [hS]
  exact (h.isPathConnected (mem_image_of_mem _ hz)).image'
    (continuousOn_ofPlane.mono (by rintro _ ⟨q, -, rfl⟩; exact q.property))

/-- The first coordinate of a combination of two points of the plane. -/
theorem combo_fst (a b : ℝ) (u v : ℝ × ℝ) : (a • u + b • v).1 = a * u.1 + b * v.1 := rfl

/-- The second coordinate of a combination of two points of the plane. -/
theorem combo_snd (a b : ℝ) (u v : ℝ × ℝ) : (a • u + b • v).2 = a * u.2 + b * v.2 := rfl

/-- A combination `a • z + b • q` with `a > 0` of a point `z` of the open square and a point `q`
of the closed square below height `1` lies in the open square. -/
theorem combo_mem {z q : ℝ × ℝ} (hz : 0 < z.1 ∧ z.1 < 1 ∧ 0 < z.2 ∧ z.2 < 1)
    (hq : 0 ≤ q.1 ∧ q.1 ≤ 1 ∧ 0 ≤ q.2 ∧ q.2 < 1) {a b : ℝ} (ha : 0 < a) (hb : 0 ≤ b)
    (hab : a + b = 1) :
    0 < (a • z + b • q).1 ∧ (a • z + b • q).1 < 1 ∧ 0 < (a • z + b • q).2 ∧
      (a • z + b • q).2 < 1 := by
  rw [combo_fst, combo_snd]
  refine ⟨add_pos_of_pos_of_nonneg (mul_pos ha hz.1) (mul_nonneg hb hq.1), ?_,
    add_pos_of_pos_of_nonneg (mul_pos ha hz.2.2.1) (mul_nonneg hb hq.2.2.1), ?_⟩ <;> nlinarith

/-- The points of the space lie in the closed square below height `1`. -/
theorem toPlane_bounds (q : SimplifiedArensSquare) :
    0 ≤ q.toPlane.1 ∧ q.toPlane.1 ≤ 1 ∧ 0 ≤ q.toPlane.2 ∧ q.toPlane.2 < 1 := by
  rcases q.cases with rfl | rfl | h
  · simp only [toPlane_left, Std.le_refl, zero_le_one, zero_lt_one, and_self]
  · simp only [toPlane_right, zero_le_one, Std.le_refl, zero_lt_one, and_self]
  · exact ⟨h.1.le, h.2.1.le, h.2.2.1.le, h.2.2.2⟩

/-- **The simplified Arens square is path connected**: the underlying set is star-shaped about
`(1/2, 1/2)`, and the identity map from the Euclidean topology is continuous. -/
instance : PathConnectedSpace SimplifiedArensSquare := by
  have hc : ((1 / 2 : ℝ), (1 / 2 : ℝ)) ∈ simplifiedArensSet :=
    .inr (.inr ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩)
  rw [pathConnectedSpace_iff_univ]
  refine isPathConnected_of_starConvex (z := ofPlane (1 / 2, 1 / 2)) trivial ?_
  rw [toPlane_ofPlane hc]
  intro q hq a b ha hb hab
  obtain ⟨p, -, rfl⟩ := hq
  have hmem : a • ((1 / 2 : ℝ), (1 / 2 : ℝ)) + b • p.toPlane ∈ simplifiedArensSet := by
    rcases eq_or_lt_of_le ha with rfl | ha
    · simp only [zero_add] at hab; subst hab
      simp only [zero_smul, one_smul, zero_add]
      exact p.property
    · exact .inr (.inr (combo_mem ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩
        (toPlane_bounds p) ha hb hab))
  rw [mem_image_toPlane hmem]
  trivial

/-- The plane coordinates of a basic neighbourhood form a set star-shaped about its centre. -/
theorem starConvex_basic (z : SimplifiedArensSquare) {ε : ℝ} (hε : 0 < ε) :
    StarConvex ℝ z.toPlane (toPlane '' basic z ε) := by
  intro q hq a b ha hb hab
  obtain ⟨p, hp, rfl⟩ := hq
  rcases eq_or_lt_of_le hb with rfl | hb'
  · simp only [add_zero] at hab; subst hab
    simp only [one_smul, zero_smul, add_zero]
    exact mem_image_of_mem _ (mem_basic_self z hε)
  have hpb := toPlane_bounds p
  rcases z.cases with rfl | rfl | hz
  · -- Around the left corner.
    rw [basic_left] at hp
    rcases hp with rfl | ⟨h1, h2, h0⟩
    · rw [← add_smul, hab, one_smul]; exact mem_image_of_mem _ (mem_basic_self _ hε)
    have hp0 := bounds_of_ne h0
    have hx : (a • left.toPlane + b • p.toPlane).1 = b * p.toPlane.1 := by
      rw [combo_fst]; simp only [toPlane_left, mul_zero, zero_add]
    have hy : (a • left.toPlane + b • p.toPlane).2 = b * p.toPlane.2 := by
      rw [combo_snd]; simp only [toPlane_left, mul_zero, zero_add]
    have hmem : a • left.toPlane + b • p.toPlane ∈ simplifiedArensSet := by
      refine .inr (.inr ?_)
      rw [hx, hy]
      exact ⟨mul_pos hb' hp0.1, by nlinarith, mul_pos hb' hp0.2.2.1, by nlinarith⟩
    rw [mem_image_toPlane hmem, basic_left]
    refine .inr ⟨?_, ?_, ?_⟩ <;> rw [toPlane_ofPlane hmem]
    · rw [hx]; nlinarith
    · rw [hy]; nlinarith
    · rw [hy]; exact (mul_pos hb' hp0.2.2.1).ne'
  · -- Around the right corner.
    rw [basic_right] at hp
    rcases hp with rfl | ⟨h1, h2, h0⟩
    · rw [← add_smul, hab, one_smul]; exact mem_image_of_mem _ (mem_basic_self _ hε)
    have hp0 := bounds_of_ne h0
    have hx : (a • right.toPlane + b • p.toPlane).1 = a + b * p.toPlane.1 := by
      rw [combo_fst]; simp only [toPlane_right, mul_one]
    have hy : (a • right.toPlane + b • p.toPlane).2 = b * p.toPlane.2 := by
      rw [combo_snd]; simp only [toPlane_right, mul_zero, zero_add]
    have hmem : a • right.toPlane + b • p.toPlane ∈ simplifiedArensSet := by
      refine .inr (.inr ?_)
      rw [hx, hy]
      exact ⟨by nlinarith, by nlinarith, mul_pos hb' hp0.2.2.1, by nlinarith⟩
    rw [mem_image_toPlane hmem, basic_right]
    refine .inr ⟨?_, ?_, ?_⟩ <;> rw [toPlane_ofPlane hmem]
    · rw [hx]; nlinarith
    · rw [hy]; nlinarith
    · rw [hy]; exact (mul_pos hb' hp0.2.2.1).ne'
  · -- Around a point of the open square.
    have hp' := hp
    rw [basic_of_ne hz.2.2.1.ne'] at hp
    obtain ⟨h1, h0⟩ := hp
    rcases eq_or_lt_of_le ha with rfl | ha'
    · simp only [zero_add] at hab; subst hab
      simp only [zero_smul, one_smul, zero_add]
      exact mem_image_of_mem _ hp'
    have hmem : a • z.toPlane + b • p.toPlane ∈ simplifiedArensSet :=
      .inr (.inr (combo_mem hz hpb ha' hb hab))
    rw [mem_image_toPlane hmem, basic_of_ne hz.2.2.1.ne']
    refine ⟨?_, ?_⟩ <;> rw [toPlane_ofPlane hmem]
    · have : a • z.toPlane + b • p.toPlane - z.toPlane = b • (p.toPlane - z.toPlane) := by
        have : a = 1 - b := by linarith
        subst this
        rw [smul_sub, sub_smul, one_smul]; abel
      rw [dist_eq_norm, this, norm_smul, Real.norm_of_nonneg hb, ← dist_eq_norm]
      calc b * dist p.toPlane z.toPlane ≤ 1 * dist p.toPlane z.toPlane := by
            gcongr; linarith
        _ < ε := by rw [one_mul]; exact h1
    · exact (combo_mem hz hpb ha' hb hab).2.2.1.ne'

/-- The basic neighbourhoods are path connected. -/
theorem isPathConnected_basic (z : SimplifiedArensSquare) {ε : ℝ} (hε : 0 < ε) :
    IsPathConnected (basic z ε) :=
  isPathConnected_of_starConvex (mem_basic_self z hε) (starConvex_basic z hε)

/-- **The simplified Arens square is locally path connected.** -/
instance : LocallyPathConnectedSpace SimplifiedArensSquare :=
  .of_bases hasBasis_nhds fun z _ hε ↦ isPathConnected_basic z hε

/-! ### Second countability -/

/-- A countable family of basic neighbourhoods: those of the corners of radius `1 / (n + 1)` and
those of the points with rational coordinates in the open square. -/
noncomputable def countableBase : Set (Set SimplifiedArensSquare) :=
  range (fun n : ℕ ↦ basic left (1 / (n + 1))) ∪ range (fun n : ℕ ↦ basic right (1 / (n + 1))) ∪
    range (fun d : ℚ × ℚ × ℕ ↦ basic (ofPlane (d.1, d.2.1)) (1 / (d.2.2 + 1)))

/-- **The simplified Arens square is second countable.** -/
instance : SecondCountableTopology SimplifiedArensSquare := by
  refine IsTopologicalBasis.secondCountableTopology (b := countableBase) ?_
    (((countable_range _).union (countable_range _)).union (countable_range _))
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun z U hz hU ↦ ?_
  · rintro _ ((⟨n, rfl⟩ | ⟨n, rfl⟩) | ⟨d, rfl⟩) <;> exact isOpen_basic _ Nat.one_div_pos_of_nat
  obtain ⟨ε, hε, hεU⟩ := (hasBasis_nhds z).mem_iff.1 (hU.mem_nhds hz)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  have hn0 : (0 : ℝ) < 1 / (n + 1) := Nat.one_div_pos_of_nat
  rcases z.cases with rfl | rfl | hz'
  · exact ⟨_, .inl (.inl ⟨n, rfl⟩), mem_basic_self _ hn0,
      (basic_mono _ (by linarith)).trans hεU⟩
  · exact ⟨_, .inl (.inr ⟨n, rfl⟩), mem_basic_self _ hn0,
      (basic_mono _ (by linarith)).trans hεU⟩
  · -- A rational point near `z`.
    set r := 1 / ((n : ℝ) + 1)
    obtain ⟨d₁, hd₁, hd₁'⟩ := exists_rat_btwn (show max 0 (z.toPlane.1 - r) <
      min 1 (z.toPlane.1 + r) from max_lt (lt_min (by linarith [hz'.1]) (by linarith [hz'.1]))
        (lt_min (by linarith [hz'.2.1]) (by linarith)))
    obtain ⟨d₂, hd₂, hd₂'⟩ := exists_rat_btwn (show max 0 (z.toPlane.2 - r) <
      min 1 (z.toPlane.2 + r) from max_lt (lt_min (by linarith [hz'.2.2.1])
        (by linarith [hz'.2.2.1])) (lt_min (by linarith [hz'.2.2.2]) (by linarith)))
    rw [max_lt_iff] at hd₁ hd₂
    rw [lt_min_iff] at hd₁' hd₂'
    have hd : ((d₁ : ℝ), (d₂ : ℝ)) ∈ simplifiedArensSet :=
      .inr (.inr ⟨hd₁.1, hd₁'.1, hd₂.1, hd₂'.1⟩)
    have hd' := toPlane_ofPlane hd
    have hd0 : (ofPlane ((d₁ : ℝ), (d₂ : ℝ))).toPlane.2 ≠ 0 := by rw [hd']; exact hd₂.1.ne'
    have hdist : dist z.toPlane ((d₁ : ℝ), (d₂ : ℝ)) < r := by
      rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_lt, abs_lt]
      exact ⟨⟨by simp only; linarith, by simp only; linarith⟩,
        ⟨by simp only; linarith, by simp only; linarith⟩⟩
    refine ⟨_, .inr ⟨(d₁, d₂, n), rfl⟩, ?_, ?_⟩
    · change z ∈ basic (ofPlane ((d₁ : ℝ), (d₂ : ℝ))) (1 / ((n : ℝ) + 1))
      rw [basic_of_ne hd0, hd']
      exact ⟨hdist, hz'.2.2.1.ne'⟩
    · change basic (ofPlane ((d₁ : ℝ), (d₂ : ℝ))) (1 / ((n : ℝ) + 1)) ⊆ U
      refine Subset.trans ?_ hεU
      intro q hq
      rw [basic_of_ne hd0, hd'] at hq
      rw [basic_of_ne hz'.2.2.1.ne']
      refine ⟨?_, hq.2⟩
      have := dist_triangle q.toPlane ((d₁ : ℝ), (d₂ : ℝ)) z.toPlane
      rw [dist_comm ((d₁ : ℝ), (d₂ : ℝ))] at this
      have hq1 : dist q.toPlane ((d₁ : ℝ), (d₂ : ℝ)) < r := hq.1
      linarith

/-! ### Semiregularity -/

/-- The points with `x ≤ 1/2` form a closed set. -/
theorem isClosed_fst_le : IsClosed {p : SimplifiedArensSquare | p.toPlane.1 ≤ 1 / 2} := by
  rw [← isOpen_compl_iff]
  intro q hq
  simp only [mem_compl_iff, mem_ofPred_eq, not_le] at hq
  rcases q.cases with rfl | rfl | h
  · norm_num at hq
  · refine ⟨1, one_pos, fun p hp ↦ ?_⟩
    rw [basic_right] at hp
    simp only [mem_compl_iff, mem_ofPred_eq, not_le]
    rcases hp with rfl | hp
    · norm_num
    · exact hp.1
  · refine ⟨q.toPlane.1 - 1 / 2, by linarith, fun p hp ↦ ?_⟩
    rw [basic_of_ne h.2.2.1.ne'] at hp
    simp only [mem_compl_iff, mem_ofPred_eq, not_le]
    have := abs_lt.1 ((abs_fst_sub_le_dist p.toPlane q.toPlane).trans_lt hp.1)
    linarith [this.1]

/-- The points with `1/2 ≤ x` form a closed set. -/
theorem isClosed_le_fst : IsClosed {p : SimplifiedArensSquare | 1 / 2 ≤ p.toPlane.1} := by
  rw [← isOpen_compl_iff]
  intro q hq
  simp only [mem_compl_iff, mem_ofPred_eq, not_le] at hq
  rcases q.cases with rfl | rfl | h
  · refine ⟨1, one_pos, fun p hp ↦ ?_⟩
    rw [basic_left] at hp
    simp only [mem_compl_iff, mem_ofPred_eq, not_le]
    rcases hp with rfl | hp
    · norm_num
    · exact hp.1
  · norm_num at hq
  · refine ⟨1 / 2 - q.toPlane.1, by linarith, fun p hp ↦ ?_⟩
    rw [basic_of_ne h.2.2.1.ne'] at hp
    simp only [mem_compl_iff, mem_ofPred_eq, not_le]
    have := abs_lt.1 ((abs_fst_sub_le_dist p.toPlane q.toPlane).trans_lt hp.1)
    linarith [this.2]

/-- Around a point `z` of the open square, the points within `r` of `z` form a closed set, for
`r` below the height of `z`. -/
theorem isClosed_closedBall {z : SimplifiedArensSquare} {r : ℝ} (hr : r < z.toPlane.2) :
    IsClosed {p : SimplifiedArensSquare | dist p.toPlane z.toPlane ≤ r} := by
  rw [← isOpen_compl_iff]
  intro q hq
  simp only [mem_compl_iff, mem_ofPred_eq, not_le] at hq
  by_cases h0 : q.toPlane.2 = 0
  · refine ⟨z.toPlane.2 - r, by linarith, fun p hp ↦ ?_⟩
    simp only [mem_compl_iff, mem_ofPred_eq, not_le]
    have hpy : p.toPlane.2 < z.toPlane.2 - r := by
      rcases q.cases with rfl | rfl | h
      · rw [basic_left] at hp
        rcases hp with rfl | hp
        · simp only [toPlane_left]; linarith
        · exact hp.2.1
      · rw [basic_right] at hp
        rcases hp with rfl | hp
        · simp only [toPlane_right]; linarith
        · exact hp.2.1
      · exact absurd h0 h.2.2.1.ne'
    have := abs_snd_sub_le_dist p.toPlane z.toPlane
    rw [abs_sub_comm] at this
    linarith [le_abs_self (z.toPlane.2 - p.toPlane.2)]
  · refine ⟨dist q.toPlane z.toPlane - r, by linarith, fun p hp ↦ ?_⟩
    rw [basic_of_ne h0] at hp
    simp only [mem_compl_iff, mem_ofPred_eq, not_le]
    linarith [dist_triangle q.toPlane p.toPlane z.toPlane, dist_comm q.toPlane p.toPlane, hp.1]

/-- **The simplified Arens square is semiregular**: the interior of the closure of a small basic
neighbourhood lies in a larger one. -/
instance instSemiregularSpace : SemiregularSpace SimplifiedArensSquare := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun z U hz hU ↦ ?_
  obtain ⟨ε₀, hε₀, hsub⟩ := (hasBasis_nhds z).mem_iff.1 (hU.mem_nhds hz)
  -- The radius: at most `ε₀`, and below the height of `z` if `z` is off the axis.
  obtain ⟨ε, hε, hεε₀, hεz⟩ : ∃ ε : ℝ, 0 < ε ∧ ε ≤ ε₀ ∧ (z.toPlane.2 ≠ 0 → ε < z.toPlane.2) := by
    by_cases h0 : z.toPlane.2 = 0
    · exact ⟨ε₀, hε₀, le_rfl, fun h ↦ absurd h0 h⟩
    · have := (bounds_of_ne h0).2.2.1
      exact ⟨min ε₀ (z.toPlane.2 / 2), lt_min hε₀ (by linarith), min_le_left _ _,
        fun _ ↦ (min_le_right _ _).trans_lt (by linarith)⟩
  refine ⟨interior (closure (basic z (ε / 2))), isRegularOpen_interior_closure _,
    (isOpen_basic z (half_pos hε)).subset_interior_closure (mem_basic_self z (half_pos hε)),
    Subset.trans ?_ ((basic_mono z hεε₀).trans hsub)⟩
  intro w hw
  obtain ⟨δ, hδ, hwδ⟩ := (hasBasis_nhds w).mem_iff.1 (mem_interior_iff_mem_nhds.1 hw)
  have hwc := interior_subset hw
  have hcly : IsClosed {p : SimplifiedArensSquare | |p.toPlane.2 - z.toPlane.2| ≤ ε / 2} :=
    isClosed_le ((continuous_snd.sub continuous_const).abs) continuous_const
  have hy : ∀ p ∈ closure (basic z (ε / 2)), |p.toPlane.2 - z.toPlane.2| ≤ ε / 2 := by
    refine fun p hp ↦ closure_minimal (fun q hq ↦ ?_) hcly hp
    change |q.toPlane.2 - z.toPlane.2| ≤ ε / 2
    rcases z.cases with rfl | rfl | h
    · rw [basic_left] at hq
      rcases hq with rfl | hq
      · rw [sub_self, abs_zero]; positivity
      · rw [toPlane_left, sub_zero, abs_of_nonneg q.snd_nonneg]
        exact hq.2.1.le
    · rw [basic_right] at hq
      rcases hq with rfl | hq
      · rw [sub_self, abs_zero]; positivity
      · rw [toPlane_right, sub_zero, abs_of_nonneg q.snd_nonneg]
        exact hq.2.1.le
    · rw [basic_of_ne h.2.2.1.ne'] at hq
      exact ((abs_snd_sub_le_dist _ _).trans_lt hq.1).le
  rcases z.cases with rfl | rfl | hz'
  · -- The left corner.
    have hx : ∀ p ∈ closure (basic left (ε / 2)), p.toPlane.1 ≤ 1 / 2 := fun p hp ↦
      closure_minimal (fun q hq ↦ by
        rw [basic_left] at hq
        rcases hq with rfl | hq
        · change left.toPlane.1 ≤ 1 / 2; norm_num
        · exact hq.1.le) isClosed_fst_le hp
    rw [basic_left]
    rcases w.cases with rfl | rfl | hw'
    · exact .inl rfl
    · have := hx _ hwc; norm_num at this
    · have hwy := hy w hwc
      simp only [toPlane_left, sub_zero, abs_of_nonneg w.snd_nonneg] at hwy
      refine .inr ⟨lt_of_le_of_ne (hx w hwc) fun h ↦ ?_, by linarith, hw'.2.2.1.ne'⟩
      -- A point just to the right of `w` lies in the closure.
      set t := min (3 / 4) (1 / 2 + δ / 2) with ht
      have ht1 : 1 / 2 < t := lt_min (by norm_num) (by linarith)
      have hq : (t, w.toPlane.2) ∈ simplifiedArensSet :=
        .inr (.inr ⟨by linarith, by linarith [min_le_left (3 / 4 : ℝ) (1 / 2 + δ / 2)],
          hw'.2.2.1, hw'.2.2.2⟩)
      have := hx _ (hwδ (show ofPlane (t, w.toPlane.2) ∈ basic w δ by
        rw [basic_of_ne hw'.2.2.1.ne', mem_ofPred_eq, toPlane_ofPlane hq]
        refine ⟨?_, hw'.2.2.1.ne'⟩
        have : w.toPlane = (1 / 2, w.toPlane.2) := Prod.ext h rfl
        rw [this, dist_mk_same_snd, abs_lt]
        constructor <;> linarith [min_le_right (3 / 4 : ℝ) (1 / 2 + δ / 2)]))
      rw [toPlane_ofPlane hq] at this
      linarith
  · -- The right corner.
    have hx : ∀ p ∈ closure (basic right (ε / 2)), 1 / 2 ≤ p.toPlane.1 := fun p hp ↦
      closure_minimal (fun q hq ↦ by
        rw [basic_right] at hq
        rcases hq with rfl | hq
        · change 1 / 2 ≤ right.toPlane.1; norm_num
        · exact hq.1.le) isClosed_le_fst hp
    rw [basic_right]
    rcases w.cases with rfl | rfl | hw'
    · have := hx _ hwc; norm_num at this
    · exact .inl rfl
    · have hwy := hy w hwc
      simp only [toPlane_right, sub_zero, abs_of_nonneg w.snd_nonneg] at hwy
      refine .inr ⟨lt_of_le_of_ne (hx w hwc) fun h ↦ ?_, by linarith, hw'.2.2.1.ne'⟩
      -- A point just to the left of `w` lies in the closure.
      set t := max (1 / 4) (1 / 2 - δ / 2) with ht
      have ht1 : t < 1 / 2 := max_lt (by norm_num) (by linarith)
      have hq : (t, w.toPlane.2) ∈ simplifiedArensSet :=
        .inr (.inr ⟨by linarith [le_max_left (1 / 4 : ℝ) (1 / 2 - δ / 2)], by linarith,
          hw'.2.2.1, hw'.2.2.2⟩)
      have := hx _ (hwδ (show ofPlane (t, w.toPlane.2) ∈ basic w δ by
        rw [basic_of_ne hw'.2.2.1.ne', mem_ofPred_eq, toPlane_ofPlane hq]
        refine ⟨?_, hw'.2.2.1.ne'⟩
        have : w.toPlane = (1 / 2, w.toPlane.2) := Prod.ext h.symm rfl
        rw [this, dist_mk_same_snd, abs_lt]
        constructor <;> linarith [le_max_right (1 / 4 : ℝ) (1 / 2 - δ / 2)]))
      rw [toPlane_ofPlane hq] at this
      linarith
  · -- A point of the open square.
    have hεz' := hεz hz'.2.2.1.ne'
    have hcl : ∀ p ∈ closure (basic z (ε / 2)), dist p.toPlane z.toPlane ≤ ε / 2 :=
      fun p hp ↦ closure_minimal (fun q hq ↦ by
        rw [basic_of_ne hz'.2.2.1.ne'] at hq
        exact hq.1.le) (isClosed_closedBall (by linarith)) hp
    have hw := hcl w hwc
    rw [basic_of_ne hz'.2.2.1.ne']
    refine ⟨by linarith, fun h0 ↦ ?_⟩
    have := abs_snd_sub_le_dist w.toPlane z.toPlane
    rw [h0, zero_sub, abs_neg, abs_of_pos hz'.2.2.1] at this
    linarith

/-! ### Pseudocompactness -/

/-- **The simplified Arens square is not pseudocompact**: `1 / (1 - y)` is continuous and
unbounded. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace SimplifiedArensSquare := by
  intro hP
  have hne : ∀ p : SimplifiedArensSquare, 1 - p.toPlane.2 ≠ 0 := fun p h ↦ by
    linarith [(toPlane_bounds p).2.2.2]
  let f : C(SimplifiedArensSquare, ℝ) :=
    ⟨fun p ↦ 1 / (1 - p.toPlane.2), continuous_const.div (continuous_const.sub continuous_snd) hne⟩
  obtain ⟨C, hC⟩ := (hP.bddAbove_and_bddBelow_range f).1
  set n := max C 0 + 2
  have hq : ((1 / 2 : ℝ), 1 - 1 / n) ∈ simplifiedArensSet := by
    have : 0 < 1 / n := by positivity
    have : 1 / n < 1 := by rw [div_lt_one (by positivity)]; linarith [le_max_right C 0]
    exact .inr (.inr ⟨by norm_num, by norm_num, by linarith, by linarith⟩)
  have h := hC ⟨ofPlane (1 / 2, 1 - 1 / n), rfl⟩
  change 1 / (1 - (ofPlane (1 / 2, 1 - 1 / n)).toPlane.2) ≤ C at h
  rw [toPlane_ofPlane hq] at h
  simp only [sub_sub_cancel, one_div_one_div] at h
  linarith [le_max_left C 0]

end SimplifiedArensSquare

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.WheelDetachedSpokes
section _Consolidated_004

/-!
# The wheel with detached spokes

Fix an enumeration `q₀, q₁, …` of the rationals and let `uₙ = (cos qₙ, sin qₙ)`; the points `uₙ`
are distinct and dense in the unit circle. The *spoke* `Aₙ` is the segment of points `t uₙ` with
`2⁻⁽ⁿ⁺¹⁾ ≤ t ≤ 1`. The *wheel with detached spokes* is the union of the origin and all the spokes,
with the subspace topology of the plane.

The spokes are pairwise disjoint and do not contain the origin, but they come arbitrarily close to
it, and each point `t uₙ` of a spoke is a limit of the points `t uₘ` of other spokes. So each spoke
is nowhere dense, and so is the origin, and the space, a countable union of them, is meagre: it is
not of second category. It is connected: in a cover by two closed sets disjoint on the space, the
one containing the origin contains all but finitely many spokes, and the outer ends `uₙ` of the
others are limits of the outer ends of those. Off the origin the direction `p / ‖p‖` of a point
takes only the countably many values `uₙ`, so a connected set away from the origin lies in one
spoke: the space is not locally connected, and no path leaves the origin.

## Main definitions

* `TopologyByExample.WheelDetachedSpokes.ratEnum`: the enumeration of the rationals.
* `TopologyByExample.WheelDetachedSpokes.spoke`, `TopologyByExample.WheelDetachedSpokes.wheel`,
  `TopologyByExample.WheelDetachedSpokes`: the spokes and the space.

## Main statements

* `TopologyByExample.WheelDetachedSpokes.isNowhereDense_spoke`: each spoke is nowhere dense in the
  space.
* `TopologyByExample.WheelDetachedSpokes.sigmaCompactSpace`,
  `TopologyByExample.WheelDetachedSpokes.preconnectedSpace`,
  `TopologyByExample.WheelDetachedSpokes.not_pathPreconnectedSpace`,
  `TopologyByExample.WheelDetachedSpokes.not_locallyConnectedSpace`,
  `TopologyByExample.WheelDetachedSpokes.not_not_isMeagre_univ`,
  `TopologyByExample.WheelDetachedSpokes.not_totallyPathDisconnectedSpace`.

## Tags

wheel with detached spokes, connected, meagre, locally connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace Metric

namespace TopologyByExample

namespace WheelDetachedSpokes

/-- An enumeration of the rationals, a bijection `ℕ ≃ ℚ`. -/
def ratEnum : ℕ ≃ ℚ := (Denumerable.eqv ℚ).symm

/-- The direction `uₙ = (cos qₙ, sin qₙ)` of the `n`-th spoke. -/
noncomputable def dir (n : ℕ) : ℝ × ℝ := (Real.cos (ratEnum n), Real.sin (ratEnum n))

/-- The point `t uₙ`. -/
noncomputable def pt (n : ℕ) (t : ℝ) : ℝ × ℝ :=
  (t * Real.cos (ratEnum n), t * Real.sin (ratEnum n))

/-- The `n`-th spoke: the points `t uₙ` with `2⁻⁽ⁿ⁺¹⁾ ≤ t ≤ 1`. -/
noncomputable def spoke (n : ℕ) : Set (ℝ × ℝ) := pt n '' Icc ((1 / 2 : ℝ) ^ (n + 1)) 1

/-- The wheel with detached spokes: the origin and the spokes. -/
noncomputable def wheel : Set (ℝ × ℝ) := insert 0 (⋃ n, spoke n)

theorem continuous_pt (n : ℕ) : Continuous (pt n) := by unfold pt; fun_prop

/-- The squared Euclidean norm. -/
def sqNorm (p : ℝ × ℝ) : ℝ := p.1 ^ 2 + p.2 ^ 2

theorem continuous_sqNorm : Continuous sqNorm := by unfold sqNorm; fun_prop

theorem sqNorm_pt (n : ℕ) (t : ℝ) : sqNorm (pt n t) = t ^ 2 := by
  simp only [sqNorm, pt]
  nlinarith [Real.cos_sq_add_sin_sq (ratEnum n : ℝ)]

theorem half_pow_pos (n : ℕ) : (0 : ℝ) < (1 / 2) ^ (n + 1) := by positivity

theorem half_pow_le_one (n : ℕ) : ((1 : ℝ) / 2) ^ (n + 1) ≤ 1 :=
  pow_le_one₀ (by norm_num) (by norm_num)

/-- The outer end `uₙ` of the `n`-th spoke. -/
theorem pt_one_mem_spoke (n : ℕ) : pt n 1 ∈ spoke n :=
  ⟨1, ⟨half_pow_le_one n, le_rfl⟩, rfl⟩

/-- Points of spokes are at squared distance at least `2⁻²⁽ⁿ⁺¹⁾` from the origin; in particular
they are not the origin. -/
theorem sqNorm_pos_of_mem_spoke {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ spoke n) : 0 < sqNorm p := by
  obtain ⟨t, ⟨ht, -⟩, rfl⟩ := hp
  rw [sqNorm_pt]
  exact pow_pos ((half_pow_pos n).trans_le ht) 2

/-- The directions are pairwise distinct, since `π` is irrational. -/
theorem dir_injective : Function.Injective dir := by
  intro a b h
  simp only [dir, Prod.mk.injEq] at h
  have hc : Real.cos ((ratEnum a : ℝ) - ratEnum b) = 1 := by
    rw [Real.cos_sub, h.1, h.2]
    nlinarith [Real.cos_sq_add_sin_sq (ratEnum b : ℝ)]
  obtain ⟨k, hk⟩ := (Real.cos_eq_one_iff _).1 hc
  rcases eq_or_ne k 0 with rfl | hk0
  · simp only [Int.cast_zero, zero_mul] at hk
    exact ratEnum.injective (by exact_mod_cast (sub_eq_zero.1 hk.symm))
  · exfalso
    apply irrational_pi
    refine ⟨((ratEnum a - ratEnum b) / (2 * k) : ℚ), ?_⟩
    push_cast
    rw [← hk]
    field_simp

/-- Distinct spokes are disjoint. -/
theorem disjoint_spoke {m n : ℕ} (hmn : m ≠ n) : Disjoint (spoke m) (spoke n) := by
  rw [Set.disjoint_left]
  rintro _ ⟨t, ⟨ht, -⟩, rfl⟩ ⟨s, ⟨hs, -⟩, hst⟩
  have ht0 : 0 < t := (half_pow_pos m).trans_le ht
  have hs0 : 0 < s := (half_pow_pos n).trans_le hs
  have h2 := congrArg sqNorm hst
  rw [sqNorm_pt, sqNorm_pt] at h2
  have hts : s = t := by nlinarith
  subst hts
  apply hmn
  apply dir_injective
  simp only [pt, Prod.mk.injEq] at hst
  simp only [dir, Prod.mk.injEq]
  exact ⟨(mul_left_cancel₀ hs0.ne' hst.1).symm, (mul_left_cancel₀ hs0.ne' hst.2).symm⟩

/-- The distance from `t uₘ` to `t uₙ` is at most `|qₘ - qₙ|` for `0 ≤ t ≤ 1`. -/
theorem dist_pt_le {m n : ℕ} {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    dist (pt m t) (pt n t) ≤ |(ratEnum m : ℝ) - ratEnum n| := by
  simp only [pt, Prod.dist_eq, Real.dist_eq]
  rw [← mul_sub, ← mul_sub, abs_mul, abs_mul, abs_of_nonneg ht0]
  refine max_le ?_ ?_
  · exact (mul_le_of_le_one_left (abs_nonneg _) ht1).trans (Real.abs_cos_sub_cos_le _ _)
  · exact (mul_le_of_le_one_left (abs_nonneg _) ht1).trans (Real.abs_sin_sub_sin_le _ _)

/-- Every rational is approached by `qₘ` for arbitrarily large `m`. -/
theorem exists_ge_abs_sub_lt (n N : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ m, N ≤ m ∧ |(ratEnum m : ℝ) - ratEnum n| < δ := by
  obtain ⟨K, hK⟩ := exists_nat_one_div_lt hδ
  set r : ℕ → ℚ := fun k ↦ ratEnum n + 1 / ((k : ℚ) + K + 1)
  have hr : Function.Injective r := by
    intro a b h
    simp only [r, add_right_inj] at h
    have ha : (0 : ℚ) < (a : ℚ) + K + 1 := by positivity
    have hb : (0 : ℚ) < (b : ℚ) + K + 1 := by positivity
    rw [div_eq_div_iff ha.ne' hb.ne', one_mul, one_mul] at h
    exact_mod_cast (by linarith : (a : ℚ) = b)
  obtain ⟨_, ⟨k, rfl⟩, hm⟩ :=
    (Set.infinite_range_of_injective (ratEnum.symm.injective.comp hr)).exists_gt N
  refine ⟨_, hm.le, ?_⟩
  simp only [Function.comp_apply, Equiv.apply_symm_apply, r]
  push_cast
  rw [add_sub_cancel_left, abs_of_pos (by positivity)]
  refine lt_of_le_of_lt ?_ hK
  gcongr
  linarith [k.cast_nonneg' (α := ℝ)]

/-- The point `t uₙ` of a spoke is the limit of points `t uₘ` of spokes with arbitrarily large
index `m`. -/
theorem exists_ge_dist_lt (n N : ℕ) {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ m, N ≤ m ∧ dist (pt m t) (pt n t) < ε := by
  obtain ⟨m, hm, h⟩ := exists_ge_abs_sub_lt n N hε
  exact ⟨m, hm, (dist_pt_le ht0 ht1).trans_lt h⟩

theorem isCompact_spoke (n : ℕ) : IsCompact (spoke n) := isCompact_Icc.image (continuous_pt n)

theorem isPathConnected_spoke (n : ℕ) : IsPathConnected (spoke n) :=
  ((convex_Icc _ _).isPathConnected (nonempty_Icc.2 (half_pow_le_one n))).image (continuous_pt n)

/-- A point of the wheel other than the origin lies on a spoke. -/
theorem exists_mem_spoke {p : ℝ × ℝ} (hp : p ∈ wheel) (h : 0 < sqNorm p) : ∃ n, p ∈ spoke n := by
  rcases hp with rfl | hp
  · simp only [sqNorm, Prod.fst_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
      Prod.snd_zero, add_zero, lt_self_iff_false] at h
  · exact mem_iUnion.1 hp

/-- The direction `p / ‖p‖` of a nonzero point. -/
noncomputable def direction (p : ℝ × ℝ) : ℝ × ℝ :=
  ((Real.sqrt (sqNorm p))⁻¹ * p.1, (Real.sqrt (sqNorm p))⁻¹ * p.2)

theorem continuousOn_direction : ContinuousOn direction {p | 0 < sqNorm p} := by
  have h : ContinuousOn (fun p : ℝ × ℝ ↦ (Real.sqrt (sqNorm p))⁻¹) {p | 0 < sqNorm p} :=
    (Real.continuous_sqrt.comp continuous_sqNorm).continuousOn.inv₀ fun p hp ↦
      (Real.sqrt_pos.2 hp).ne'
  exact (h.mul continuous_fst.continuousOn).prodMk (h.mul continuous_snd.continuousOn)

/-- The direction of a point of the `n`-th spoke is `uₙ`. -/
theorem direction_of_mem_spoke {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ spoke n) : direction p = dir n := by
  obtain ⟨t, ⟨ht, -⟩, rfl⟩ := hp
  have ht0 : 0 < t := (half_pow_pos n).trans_le ht
  rw [direction, sqNorm_pt, Real.sqrt_sq ht0.le]
  simp only [pt, dir, Prod.mk.injEq]
  constructor <;> field_simp

/-- A preconnected subset of the wheel away from the origin lies in a single spoke. -/
theorem subset_spoke_of_isPreconnected {s : Set (ℝ × ℝ)} (hs : IsPreconnected s)
    (hsub : s ⊆ wheel) (hpos : ∀ p ∈ s, 0 < sqNorm p) {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ s)
    (hpn : p ∈ spoke n) : s ⊆ spoke n := by
  intro q hq
  obtain ⟨m, hm⟩ := exists_mem_spoke (hsub hq) (hpos q hq)
  have himg : direction '' s ⊆ range dir := by
    rintro _ ⟨r, hr, rfl⟩
    obtain ⟨k, hk⟩ := exists_mem_spoke (hsub hr) (hpos r hr)
    exact ⟨k, (direction_of_mem_spoke hk).symm⟩
  have heq := (countable_range dir).isTotallyDisconnected _ himg
    (hs.image _ (continuousOn_direction.mono hpos)) (mem_image_of_mem _ hq) (mem_image_of_mem _ hp)
  rw [direction_of_mem_spoke hm, direction_of_mem_spoke hpn] at heq
  exact dir_injective heq ▸ hm

/-- The wheel is connected. -/
theorem isPreconnected_wheel : IsPreconnected wheel := by
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  -- the case where the origin lies in `a`
  have key : ∀ a b : Set (ℝ × ℝ), IsClosed a → IsClosed b → wheel ⊆ a ∪ b →
      wheel ∩ (a ∩ b) = ∅ → (0 : ℝ × ℝ) ∈ a → wheel ⊆ a := by
    intro a b ha hb hcov hdisj h0
    have hspoke : ∀ n, spoke n ⊆ a ∨ spoke n ⊆ b := fun n ↦
      isPreconnected_iff_subset_of_disjoint_closed.1
        (isPathConnected_spoke n).isConnected.isPreconnected a b ha hb
        ((subset_iUnion spoke n).trans (subset_insert _ _) |>.trans hcov)
        (eq_empty_of_subset_empty fun p ⟨hp, hab⟩ ↦
          hdisj ▸ (⟨Or.inr (mem_iUnion.2 ⟨n, hp⟩), hab⟩ : p ∈ wheel ∩ (a ∩ b)))
    have h0b : (0 : ℝ × ℝ) ∉ b := fun h ↦ by
      have : (0 : ℝ × ℝ) ∈ wheel ∩ (a ∩ b) := ⟨mem_insert _ _, h0, h⟩
      rw [hdisj] at this; exact this
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hb.isOpen_compl 0 h0b
    obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one hδ (by norm_num : (1 / 2 : ℝ) < 1)
    -- spokes of index at least `M` come within `δ` of the origin, so lie in `a`
    have hlarge : ∀ m, M ≤ m → spoke m ⊆ a := by
      intro m hm
      refine (hspoke m).resolve_right fun hsub ↦ hball ?_ (hsub ⟨_, ⟨le_rfl,
        half_pow_le_one m⟩, rfl⟩)
      have ht : ((1 : ℝ) / 2) ^ (m + 1) < δ :=
        (pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)).trans_lt hM
      have h1 := dist_pt_le (m := m) (n := m) (half_pow_pos m).le (half_pow_le_one m)
      simp only [mem_ball, dist_zero_right]
      calc ‖pt m ((1 / 2) ^ (m + 1))‖
          ≤ ((1 : ℝ) / 2) ^ (m + 1) := by
            simp only [pt, Prod.norm_def, Real.norm_eq_abs, abs_mul,
              abs_of_pos (half_pow_pos m)]
            exact max_le (mul_le_of_le_one_right (half_pow_pos m).le (Real.abs_cos_le_one _))
              (mul_le_of_le_one_right (half_pow_pos m).le (Real.abs_sin_le_one _))
        _ < δ := ht
    refine insert_subset h0 (iUnion_subset fun n ↦ ?_)
    rcases hspoke n with h | h
    · exact h
    · exfalso
      -- the outer end of the `n`-th spoke is a limit of outer ends of spokes in `a`
      have hmem : pt n 1 ∈ a := by
        refine ha.closure_subset (Metric.mem_closure_iff.2 fun ε hε ↦ ?_)
        obtain ⟨m, hm, hd⟩ := exists_ge_dist_lt n M zero_le_one le_rfl hε
        exact ⟨pt m 1, hlarge m hm (pt_one_mem_spoke m), by rw [dist_comm]; exact hd⟩
      have : pt n 1 ∈ wheel ∩ (a ∩ b) :=
        ⟨Or.inr (mem_iUnion.2 ⟨n, pt_one_mem_spoke n⟩), hmem, h (pt_one_mem_spoke n)⟩
      rw [hdisj] at this; exact this
  intro a b ha hb hcov hdisj
  rcases hcov (mem_insert 0 _) with h0 | h0
  · exact Or.inl (key a b ha hb hcov hdisj h0)
  · refine Or.inr (key b a hb ha (hcov.trans (union_comm a b).le) ?_ h0)
    rw [inter_comm b a]; exact hdisj

end WheelDetachedSpokes

open WheelDetachedSpokes

/-- The wheel with detached spokes: the subspace `WheelDetachedSpokes.wheel` of the plane. -/
abbrev WheelDetachedSpokes : Type := WheelDetachedSpokes.wheel

namespace WheelDetachedSpokes

/-- The origin, the hub of the wheel. -/
def hub : WheelDetachedSpokes := ⟨0, mem_insert _ _⟩

/-- The point `t uₙ` of the `n`-th spoke, as a point of the space. -/
noncomputable def ptW (n : ℕ) (t : ℝ) (ht : t ∈ Icc ((1 / 2 : ℝ) ^ (n + 1)) 1) :
    WheelDetachedSpokes :=
  ⟨pt n t, Or.inr (mem_iUnion.2 ⟨n, t, ht, rfl⟩)⟩

/-- The space is nonempty. -/
instance : Nonempty WheelDetachedSpokes := ⟨hub⟩

/-- The wheel with detached spokes is σ-compact: the origin and countably many compact spokes. -/
theorem sigmaCompactSpace : SigmaCompactSpace WheelDetachedSpokes := by
  refine isSigmaCompact_iff_sigmaCompactSpace.1 ?_
  rw [wheel, insert_eq, ← sUnion_pair]
  refine isSigmaCompact_sUnion _ ((countable_singleton _).insert _) ?_
  rintro ⟨s, rfl | rfl⟩
  · exact isCompact_singleton.isSigmaCompact
  · exact isSigmaCompact_iUnion_of_isCompact _ isCompact_spoke

/-- The wheel with detached spokes is connected. -/
theorem preconnectedSpace : PreconnectedSpace WheelDetachedSpokes :=
  Subtype.preconnectedSpace isPreconnected_wheel

/-- The wheel with detached spokes is not locally connected, at the outer end `u₀` of the first
spoke: away from the origin a connected set lies in one spoke, but every neighbourhood of `u₀`
contains points of other spokes. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace WheelDetachedSpokes := by
  intro h
  set e := ptW 0 1 ⟨half_pow_le_one 0, le_rfl⟩
  have hU : {p : WheelDetachedSpokes | 1 / 4 < sqNorm p} ∈ 𝓝 e :=
    (isOpen_lt continuous_const (continuous_sqNorm.comp continuous_subtypeVal)).mem_nhds
      (show 1 / 4 < sqNorm (pt 0 1) by rw [sqNorm_pt]; norm_num)
  obtain ⟨V, hV, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.1 h e _ hU
  have hsub := subset_spoke_of_isPreconnected (hVc.image _ continuous_subtypeVal.continuousOn)
    (by rintro _ ⟨p, -, rfl⟩; exact p.property)
    (by rintro _ ⟨p, hp, rfl⟩; exact (by norm_num : (0 : ℝ) < 1 / 4).trans (hVU hp))
    (mem_image_of_mem _ (mem_of_mem_nhds hV)) (pt_one_mem_spoke 0)
  obtain ⟨u, hu, huV⟩ := (mem_nhds_subtype _ _ _).1 hV
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hu
  obtain ⟨m, hm, hd⟩ := exists_ge_dist_lt 0 1 zero_le_one le_rfl hε
  have hmV : ptW m 1 ⟨half_pow_le_one m, le_rfl⟩ ∈ V := huV (hball hd)
  have := hsub (mem_image_of_mem _ hmV)
  exact Set.disjoint_left.1 (disjoint_spoke (by omega : m ≠ 0)) (pt_one_mem_spoke m) this

/-- No path joins the outer end of the first spoke to the origin: along such a path the set of
times at which it lies on the first spoke is closed, and also open, since near such a time the path
stays away from the origin and so in one spoke. -/
theorem not_joined_hub : ¬Joined (ptW 0 1 ⟨half_pow_le_one 0, le_rfl⟩) hub := by
  rintro ⟨γ⟩
  set g : ℝ → ℝ × ℝ := fun t ↦ (γ.extend t : ℝ × ℝ) with hg_def
  have hg : Continuous g := continuous_subtypeVal.comp γ.continuous_extend
  have hmem : ∀ t, g t ∈ wheel := fun t ↦ (γ.extend t).property
  have hclosed : IsClosed {t | g t ∈ spoke 0} := (isCompact_spoke 0).isClosed.preimage hg
  have hopen : IsOpen {t | g t ∈ spoke 0} := by
    rw [Metric.isOpen_iff]
    intro t (ht : g t ∈ spoke 0)
    have hpos : 1 / 8 < sqNorm (g t) := by
      obtain ⟨s, ⟨hs, -⟩, hs'⟩ := ht
      rw [← hs', sqNorm_pt]
      norm_num at hs ⊢
      nlinarith
    have hU : g ⁻¹' {p | 1 / 8 < sqNorm p} ∈ 𝓝 t :=
      hg.continuousAt.preimage_mem_nhds
        ((isOpen_lt continuous_const continuous_sqNorm).mem_nhds hpos)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hU
    refine ⟨ε, hε, fun s hs ↦ ?_⟩
    exact subset_spoke_of_isPreconnected
      ((Real.ball_eq_Ioo t ε ▸ isPreconnected_Ioo).image g hg.continuousOn)
      (by rintro _ ⟨r, -, rfl⟩; exact hmem r)
      (by rintro _ ⟨r, hr, rfl⟩; exact (by norm_num : (0 : ℝ) < 1 / 8).trans (hball hr))
      (mem_image_of_mem g (Metric.mem_ball_self hε)) ht (mem_image_of_mem g hs)
  have hzero : g 0 = pt 0 1 := by simp only [hg_def, Path.extend_zero]; rfl
  have huniv := IsClopen.eq_univ ⟨hclosed, hopen⟩
    ⟨0, by simp only [mem_ofPred_eq, hzero]; exact pt_one_mem_spoke 0⟩
  have h1 : (1 : ℝ) ∈ {t | g t ∈ spoke 0} := huniv.symm ▸ mem_univ _
  have hone : g 1 = 0 := by simp only [hg_def, Path.extend_one]; rfl
  have := sqNorm_pos_of_mem_spoke (show g 1 ∈ spoke 0 from h1)
  rw [hone] at this
  simp only [sqNorm, Prod.fst_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
      Prod.snd_zero, add_zero, lt_self_iff_false] at this

/-- The wheel with detached spokes is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace WheelDetachedSpokes := fun h ↦
  not_joined_hub (h.joined _ _)

/-- A closed subset of the space containing no point of the spokes of large index has empty
interior, if each of its points is a limit of such points. -/
theorem interior_eq_empty_of_forall {S : Set WheelDetachedSpokes}
    (h : ∀ x ∈ S, ∀ ε > 0, ∃ y : WheelDetachedSpokes, y ∉ S ∧ dist (y : ℝ × ℝ) x < ε) :
    interior S = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨u, hu, huS⟩ := (mem_nhds_subtype _ _ _).1 (isOpen_interior.mem_nhds hx)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hu
  obtain ⟨y, hyS, hy⟩ := h x (interior_subset hx) ε hε
  exact hyS (interior_subset (huS (hball hy)))

/-- Each spoke is nowhere dense in the space: each of its points `t uₙ` is a limit of points
`t uₘ` of other spokes. -/
theorem isNowhereDense_spoke (n : ℕ) :
    IsNowhereDense (((↑) : WheelDetachedSpokes → ℝ × ℝ) ⁻¹' spoke n) := by
  rw [((isCompact_spoke n).isClosed.preimage continuous_subtypeVal).isNowhereDense_iff]
  refine interior_eq_empty_of_forall fun x hx ε hε ↦ ?_
  obtain ⟨t, ⟨ht, ht1⟩, htx⟩ := hx
  have ht0 : 0 ≤ t := (half_pow_pos n).le.trans ht
  obtain ⟨m, hm, hd⟩ := exists_ge_dist_lt n (n + 1) ht0 ht1 hε
  have htm : t ∈ Icc ((1 / 2 : ℝ) ^ (m + 1)) 1 :=
    ⟨(pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)).trans ht, ht1⟩
  refine ⟨ptW m t htm, fun hmem ↦ ?_, by rw [← htx]; exact hd⟩
  exact Set.disjoint_left.1 (disjoint_spoke (by omega : m ≠ n)) ⟨t, htm, rfl⟩ hmem

/-- The origin is nowhere dense in the space: it is the limit of the inner ends of the spokes. -/
theorem isNowhereDense_hub : IsNowhereDense ({hub} : Set WheelDetachedSpokes) := by
  rw [isClosed_singleton.isNowhereDense_iff]
  refine interior_eq_empty_of_forall fun x hx ε hε ↦ ?_
  rw [mem_singleton_iff] at hx
  subst hx
  obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  refine ⟨ptW M ((1 / 2) ^ (M + 1)) ⟨le_rfl, half_pow_le_one M⟩, fun h ↦ ?_, ?_⟩
  · have := sqNorm_pos_of_mem_spoke (n := M) ⟨_, ⟨le_rfl, half_pow_le_one M⟩, rfl⟩
    rw [mem_singleton_iff] at h
    rw [show pt M ((1 / 2) ^ (M + 1)) = 0 from congrArg Subtype.val h] at this
    simp only [sqNorm, Prod.fst_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
        Prod.snd_zero, add_zero, lt_self_iff_false] at this
  · simp only [ptW, hub, dist_zero_right]
    calc ‖pt M ((1 / 2) ^ (M + 1))‖
        ≤ ((1 : ℝ) / 2) ^ (M + 1) := by
          simp only [pt, Prod.norm_def, Real.norm_eq_abs, abs_mul, abs_of_pos (half_pow_pos M)]
          exact max_le (mul_le_of_le_one_right (half_pow_pos M).le (Real.abs_cos_le_one _))
            (mul_le_of_le_one_right (half_pow_pos M).le (Real.abs_sin_le_one _))
      _ ≤ (1 / 2) ^ M := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      _ < ε := hM

/-- The wheel with detached spokes is meagre in itself: it is the union of the origin and the
spokes, countably many nowhere dense sets. So it is not of second category. -/
theorem not_not_isMeagre_univ : ¬¬IsMeagre (univ : Set WheelDetachedSpokes) := by
  refine not_not_intro (IsMeagre.mono ?_ (isNowhereDense_hub.isMeagre.union
    (isMeagre_iUnion fun n ↦ (isNowhereDense_spoke n).isMeagre)))
  rintro ⟨p, hp | hp⟩ -
  · exact Or.inl (Subtype.ext hp)
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    exact Or.inr (mem_iUnion.2 ⟨n, hn⟩)

/-- The wheel with detached spokes is not totally path disconnected: the first spoke is a path. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace WheelDetachedSpokes := by
  intro h
  have h1 : pt 0 1 ∈ spoke 0 := pt_one_mem_spoke 0
  have h2 : pt 0 (1 / 2) ∈ spoke 0 := ⟨1 / 2, ⟨by norm_num, by norm_num⟩, rfl⟩
  have hj := (((isPathConnected_spoke 0).joinedIn _ h1 _ h2).mono fun p hp ↦
    show p ∈ wheel from Or.inr (mem_iUnion.2 ⟨0, hp⟩)).joined_subtype
  have := congrArg (fun p : WheelDetachedSpokes ↦ sqNorm p) (h.eq_of_joined _ _ hj)
  simp only [sqNorm_pt] at this
  norm_num at this

end WheelDetachedSpokes

end TopologyByExample

end
end _Consolidated_004
