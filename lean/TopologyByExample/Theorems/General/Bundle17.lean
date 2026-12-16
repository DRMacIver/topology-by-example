/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle01
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.DomainTheory.Bundle02
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.General.Bundle11
public import TopologyByExample.Spaces.General.Bundle03
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle06
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.OrdinalFamilyInterior
public import TopologyByExample.Theorems.SetTheoretic.Bundle02

/-!
# `TopologyByExample.Theorems.General.Bundle17`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CutMore
section _Consolidated_001

/-!
# Cut points and connected complements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped OnePoint
namespace TopologyByExample.CutMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem none_of (h : ∀ p : X, IsPreconnected ({p}ᶜ : Set X)) : ¬HasCutPoint X := by
  intro he
  obtain ⟨p, hp⟩ := he.exists_point
  exact hp (h p)

private theorem dense_not_cut {s : Set X} (hs : IsPreconnected s) (hd : Dense s)
    {p : X} (hp : p ∉ s) : ¬CutPointSpace X :=
  fun h ↦ h.cut p (hs.subset_closure (fun _ hx he ↦ hp (he ▸ hx)) (fun x _ ↦ hd x))

private theorem cut_of_interval {Z : Type*} [LinearOrder Z] [TopologicalSpace Z]
    [OrderClosedTopology Z] {f : X → Z} (hf : Continuous f) {a p b : X} (ha : f a < f p)
    (hb : f p < f b) (he : ∀ x, f x = f p → x = p) :
    ¬IsPreconnected ({p}ᶜ : Set X) := by
  intro h
  have h1 : a ≠ p := fun hh ↦ ha.ne (congrArg f hh)
  have h2 : b ≠ p := fun hh ↦ hb.ne (congrArg f hh.symm)
  obtain ⟨z, hz, hze⟩ := h.intermediate_value h1 h2 hf.continuousOn ⟨ha.le, hb.le⟩
  exact hz (he z hze)

private theorem split {p : X} {u v : Set X} (hu : IsOpen u) (hv : IsOpen v)
    (hc : {p}ᶜ ⊆ u ∪ v) (hd : Disjoint u v) (hx : ({p}ᶜ ∩ u).Nonempty)
    (hy : ({p}ᶜ ∩ v).Nonempty) : ¬IsPreconnected ({p}ᶜ : Set X) := by
  intro h
  obtain ⟨_, _, h1, h2⟩ := h u v hu hv hc hx hy
  exact disjoint_left.mp hd h1 h2

private theorem attach {s : Set X} (hs : IsPreconnected s) {p : X}
    (hp : p ∈ closure s) : IsPreconnected (insert p s) :=
  hs.subset_closure (subset_insert _ _) (insert_subset hp subset_closure)

private theorem dense_puncture [T1Space X] {s : Set X} (hd : Dense s) (p : X)
    (hs : IsPreconnected ({p}ᶜ ∩ s)) : IsPreconnected ({p}ᶜ : Set X) :=
  hs.subset_closure inter_subset_left fun x hx ↦
    isClosed_singleton.isOpen_compl.inter_closure ⟨hx, hd x⟩

/-- A real topological vector space of dimension at least two has no cut point. -/
theorem vector {E : Type*} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
    [ContinuousAdd E] [ContinuousSMul ℝ E] (hr : 1 < Module.rank ℝ E) : ¬HasCutPoint E :=
  none_of fun p ↦ (isPathConnected_compl_singleton_of_one_lt_rank hr p).isConnected.isPreconnected

open WeakHilbert in
/-- Two basis vectors suffice in the weak topology. -/
theorem hilbert : ¬HasCutPoint WeakHilbert.Space := by
  apply vector
  rw [← (toWeakSpace ℝ H).rank_eq]
  apply lt_of_lt_of_le _ (block 2).rank_le
  rw [← Module.finrank_eq_rank, finrank_block]
  norm_num

/-- The zeroth coordinate splits off a nontrivial product factor. -/
theorem realPower : ¬HasCutPoint (ℕ → ℝ) := by
  have : Nonempty {n : ℕ // n ≠ 0} := ⟨⟨1, one_ne_zero⟩⟩
  intro h
  have he := (Homeomorph.hasCutPoint_iff (Homeomorph.piSplitAt 0 (fun _ : ℕ ↦ ℝ))).mp h
  rcases subsingleton_factor_of_hasCutPoint he with hc | hc
  · exact not_subsingleton ℝ hc
  · exact not_subsingleton _ hc

/-- The left endpoint is not a cut point. -/
theorem half : ¬CutPointSpace (Ico (0 : ℝ) 1) :=
  fun h ↦ h.cut _ HalfOpenInterval.isPreconnected_compl_zero

/-- The open long ray is connected. -/
theorem longRay : ¬CutPointSpace LongRay := by
  intro h
  apply h.cut ⊥
  rw [show ({⊥}ᶜ : Set LongRay) = Ioi ⊥ by ext; simp [bot_lt_iff_ne_bot]]
  exact isPreconnected_Ioi

/-- The added point leaves the long ray when removed. -/
theorem alteredEnd : ¬CutPointSpace AlteredLongRay :=
  dense_not_cut (isPreconnected_range AlteredLongRay.continuous_ofLongRay)
    AlteredLongRay.denseRange_ofLongRay (p := AlteredLongRay.infty)
    fun ⟨x, hx⟩ ↦ AlteredLongRay.ofLongRay_ne_infty x hx

open AlteredLongRay in
/-- Bounded closed initial segments of the long ray remain closed. -/
theorem altered : HasCutPoint AlteredLongRay := by
  have := AlteredLongRay.preconnectedSpace
  obtain ⟨p, hp⟩ := exists_gt (⊥ : LongRay)
  have hc : IsClosed (ofLongRay '' Iic p) := by
    have : T2Space AlteredLongRay :=
      T2Space.of_injective_continuous toClosedLongRay_injective continuous_toClosedLongRay
    rw [← Icc_bot]
    exact (isCompact_Icc.image continuous_ofLongRay).isClosed
  refine ⟨ofLongRay p, split (isOpenEmbedding_ofLongRay.isOpenMap (Iio p) isOpen_Iio)
    hc.isOpen_compl ?_ ?_ ?_ ?_⟩
  · intro x hx
    by_cases h : x ∈ ofLongRay '' Iic p
    · obtain ⟨z, hz, rfl⟩ := h
      exact Or.inl ⟨z, lt_of_le_of_ne hz (fun he ↦ hx (congrArg ofLongRay he)), rfl⟩
    · exact Or.inr h
  · exact disjoint_compl_right.mono_left (image_mono Iio_subset_Iic_self)
  · exact ⟨ofLongRay ⊥, fun h ↦ hp.ne (ofLongRay_injective h), _, hp, rfl⟩
  · exact ⟨infty, (ofLongRay_ne_infty _).symm, fun ⟨z, _, h⟩ ↦ ofLongRay_ne_infty z h⟩

/-- Connected refinement of the real line. -/
theorem deletedIntervals : CutPointSpace DeletedSequenceOfIntervals := by
  have := DeletedSequenceOfIntervals.preconnectedSpace
  exact cutPointSpace_of_continuous_equiv_real DeletedSequenceOfIntervals.toReal
    DeletedSequenceOfIntervals.continuous_toReal

/-- Removing an integer separates the two sides. -/
theorem khalimsky : CutPointSpace KhalimskyLine where
  toConnectedSpace := { KhalimskyLine.preconnectedSpace with toNonempty := inferInstance }
  cut := KhalimskyLine.not_isPreconnected_compl_singleton

open WithOrigins

omit [TopologicalSpace X] in
private theorem ordinary {I : Type*} {p a : X} (ha : a ≠ p) (i : I)
    (z : WithOrigins X p I) (hz : proj z = a) : z = mk a i := by
  obtain ⟨x, j, rfl⟩ := exists_mk z
  change x = a at hz
  exact mk_eq_mk_iff.mpr ⟨hz, fun h ↦ (ha (hz.symm.trans h)).elim⟩

/-- A point with a single representative cuts every line with origins. -/
theorem origins {I : Type*} [Nonempty I] : HasCutPoint (LineWithOrigins I) := by
  have := LineWithOrigins.pathPreconnectedSpace (I := I)
  obtain ⟨i⟩ := ‹Nonempty I›
  refine ⟨mk 1 i, cut_of_interval (a := mk 0 i) (b := mk 2 i) continuous_proj ?_ ?_
    (ordinary one_ne_zero i)⟩
  · exact zero_lt_one
  · exact one_lt_two

/-- Keeping a second copy of the origin preserves a dense connected chart. -/
theorem not_origins {I : Type*} [Nontrivial I] : ¬CutPointSpace (LineWithOrigins I) := by
  obtain ⟨i, j, h⟩ := exists_pair_ne I
  exact dense_not_cut (isPreconnected_range (continuous_chart j)) (denseRange_chart j)
    (p := origin i) fun he ↦ h (origin_mem_range_chart_iff.mp he)

/-- An interior point of the interval has just one representative. -/
theorem telophase : HasCutPoint Telophase := by
  have := Telophase.pathPreconnectedSpace
  obtain ⟨a, ha, hb⟩ := exists_between (zero_lt_one : (0 : unitInterval) < 1)
  exact ⟨mk a true, cut_of_interval (a := mk 0 true) (b := mk 1 true) continuous_proj ha hb
    (ordinary hb.ne true)⟩

/-- The entire lower copy survives a deletion upstairs. -/
theorem doubled : ¬CutPointSpace EverywhereDoubledLine := by
  open EverywhereDoubledLine in
    exact dense_not_cut (isPreconnected_range continuous_lower) dense_range_lower
      (p := pt 0 true) fun ⟨_, he⟩ ↦ Bool.false_ne_true (pt_injective.mp he).2

/-- Moving infinity to the deleted point leaves a copy of the line. -/
theorem circle_puncture (p : Circle) : IsPreconnected ({p}ᶜ : Set Circle) := by
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  let f := e.trans (Homeomorph.mulLeft (p / e ∞))
  have he : f ∞ = p := div_mul_cancel _ _
  apply f.isPreconnected_preimage.mp
  rw [preimage_compl, show f ⁻¹' {p} = {∞} by rw [← he]; ext; simp, OnePoint.compl_infty]
  exact isPreconnected_range OnePoint.continuous_coe

/-- Every punctured circle is connected. -/
theorem circle : ¬HasCutPoint Circle := none_of circle_puncture

/-- A surviving chart is dense even after a deletion. -/
theorem circleTwo : ¬HasCutPoint CircleTwoOrigins := by
  apply none_of
  intro p
  apply dense_puncture (denseRange_chart true) p
  by_cases hp : p ∈ range (chart true : Circle → CircleTwoOrigins)
  · obtain ⟨x, rfl⟩ := hp
    have he : ({chart true x}ᶜ ∩ range (chart true : Circle → CircleTwoOrigins)) =
        chart true '' {x}ᶜ := by
      ext z
      constructor
      · rintro ⟨hz, y, rfl⟩
        exact ⟨y, fun h ↦ hz (congrArg _ h), rfl⟩
      · rintro ⟨y, hy, rfl⟩
        exact ⟨fun h ↦ hy (chart_injective _ h), mem_range_self _⟩
    rw [he]
    exact (circle_puncture x).image _ (continuous_chart _).continuousOn
  · rw [inter_eq_self_of_subset_right (show range (chart true : Circle → CircleTwoOrigins) ⊆ {p}ᶜ
        from fun z hz he ↦ hp (he ▸ hz))]
    exact isPreconnected_range (continuous_chart _)

/-- Both sides of a finite puncture accumulate at the common point at infinity. -/
theorem longCircle : ¬HasCutPoint (OnePoint OpenLongRay) := by
  apply none_of
  intro p
  cases p with
  | infty =>
    rw [OnePoint.compl_infty]
    exact isPreconnected_range OnePoint.continuous_coe
  | coe p =>
    have h := attach (isPreconnected_Iio.image _ OnePoint.continuous_coe.continuousOn)
      (LongCircle.infty_mem_closure_Iio p)
    have k := attach (isPreconnected_Ioi.image _ OnePoint.continuous_coe.continuousOn)
      (LongCircle.infty_mem_closure_Ioi p)
    convert h.union ∞ (mem_insert _ _) (mem_insert _ _) k using 1
    ext x
    cases x with
    | infty => simp
    | coe x => simp


/-- In a Hausdorff space where any two nonempty open sets have intersecting closures,
no point disconnects the space. -/
theorem meeting [T2Space X]
    (h : ∀ U V : Set X, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
      (closure U ∩ closure V).Nonempty) : ¬HasCutPoint X := by
  apply none_of
  intro p U V hu hv hc hU hV
  obtain ⟨x, hx, hxu⟩ := hU
  obtain ⟨A, B, ha, hb, hxa, hpb, hd⟩ := t2_separation (show x ≠ p from hx)
  have ho : IsOpen ({p}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  obtain ⟨z, hz, hz'⟩ := h (A ∩ ({p}ᶜ ∩ U)) ({p}ᶜ ∩ V) (ha.inter (ho.inter hu))
    (ho.inter hv) ⟨x, hxa, hx, hxu⟩ hV
  have hn : z ≠ p := by
    rintro rfl
    obtain ⟨_, h1, h2, _⟩ := mem_closure_iff.mp hz B hb hpb
    exact disjoint_left.mp hd h2 h1
  rcases hc hn with hzu | hzv
  · obtain ⟨y, hy, hy', hyv⟩ := mem_closure_iff.mp hz' U hu hzu
    exact ⟨y, hy', hy, hyv⟩
  · obtain ⟨y, hy, _, hy', hyu⟩ := mem_closure_iff.mp hz V hv hzv
    exact ⟨y, hy', hyu, hy⟩

/-- Progression closures still meet after deleting a point. -/
theorem golomb : ¬HasCutPoint GolombSpace := meeting GolombSpace.closure_inter_closure_nonempty

/-- Progression closures still meet after deleting a point. -/
theorem kirch : ¬HasCutPoint KirchSpace := meeting KirchSpace.closure_inter_closure_nonempty

/-- The irrational slope space remains connected after deleting a point. -/
theorem irrational : ¬HasCutPoint IrrationalSlope :=
  meeting IrrationalSlope.closure_inter_closure_nonempty

/-- Gustin's space remains connected after deleting a point. -/
theorem gustin : ¬HasCutPoint Gustin := meeting Gustin.closure_inter_closure_nonempty

open RealsCocountablePoint in
/-- Every open neighbourhood of infinity is connected. -/
theorem cocountable : ¬HasCutPoint RealsCocountablePoint := by
  apply none_of
  intro p
  rcases eq_infty_or_exists p with rfl | ⟨x, rfl⟩
  · have he : ({infty}ᶜ : Set RealsCocountablePoint) = range ofReal := by
      ext z
      rcases eq_infty_or_exists z with rfl | ⟨x, rfl⟩
      · exact iff_of_false (fun h ↦ h rfl) infty_notMem_range
      · exact iff_of_true (ofReal_ne_infty _) (mem_range_self x)
    rw [he]
    exact isPreconnected_range continuous_ofReal
  · exact isPreconnected_of_isOpen_of_infty_mem isClosed_singleton.isOpen_compl
      (ofReal_ne_infty x).symm

private theorem extreme [PartialOrder X] [Topology.IsUpperSet X] {s : Set X} {x : X}
    (hx : x ∈ s) (he : (∀ y ∈ s, y ≤ x) ∨ (∀ y ∈ s, x ≤ y)) : IsPreconnected s := by
  rintro U V hu hv hc ⟨a, ha, hau⟩ ⟨b, hb, hbv⟩
  have hu' := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu
  have hv' := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv
  rcases he with h | h
  · exact ⟨x, hx, hu' (h a ha) hau, hv' (h b hb) hbv⟩
  · rcases hc hx with hu | hv
    · exact ⟨b, hb, hu' (h b hb) hu, hbv⟩
    · exact ⟨a, ha, hau, hv' (h a ha) hv⟩

open PosetTwoZeros in
/-- Either the least or the greatest point survives. -/
theorem twoZeros : ¬HasCutPoint PosetTwoZeros := by
  apply none_of
  intro p
  by_cases h : neg = p
  · subst p
    exact extreme (x := frac 0) (by simp) (.inl fun y _ ↦ le_frac_zero y)
  · exact extreme h (.inr fun y _ ↦ neg_le y)

open Pseudocircle in
/-- Every deletion leaves a greatest or a least point. -/
theorem pseudo : ¬HasCutPoint Pseudocircle := by
  apply none_of
  intro p
  cases p with
  | a₀ => apply extreme (x := a₁) (by simp); right; decide
  | a₁ => apply extreme (x := a₀) (by simp); right; decide
  | b₀ => apply extreme (x := b₁) (by simp); left; decide
  | b₁ => apply extreme (x := b₀) (by simp); left; decide

private theorem puncture {S : Set X} (p : S) :
    IsPreconnected ({p}ᶜ : Set S) ↔ IsPreconnected (S \ {p.val}) := by
  rw [← IsInducing.subtypeVal.isPreconnected_image]
  have he : Subtype.val '' ({p}ᶜ : Set S) = S \ {p.val} := by
    ext z
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.property, fun h ↦ hy (Subtype.ext h)⟩
    · rintro ⟨hz, hn⟩
      exact ⟨⟨z, hz⟩, fun h ↦ hn (congrArg Subtype.val h), rfl⟩
  rw [he]

private theorem not_all {S A : Set X} {p : X} (hp : p ∈ S) (ha : A ⊆ S)
    (hc : IsPreconnected A) (hd : S ⊆ closure A) (hne : p ∉ A) : ¬CutPointSpace S := by
  intro h
  apply h.cut ⟨p, hp⟩
  exact (puncture _).mpr (hc.subset_closure
    (fun y hy ↦ ⟨ha hy, fun he ↦ hne ((show y = p from he) ▸ hy)⟩)
    (sdiff_subset.trans hd))

open SineCurves Real in
private theorem graph_cut {S : Set (ℝ × ℝ)} [PreconnectedSpace S]
    (h : graph ⊆ S) (h' : S ⊆ extendedSineCurve) : HasCutPoint S := by
  obtain ⟨t, ht, he⟩ := exists_mem_Ioc_sin_inv_eq (y := 1) (by norm_num)
    (a := 1 / 2) (by norm_num)
  have ht : t ∈ Ioo (0 : ℝ) 1 := ⟨ht.1, ht.2.trans_lt (by norm_num)⟩
  let p : S := ⟨(t, 1), h (he ▸ mk_mem_graph ⟨ht.1, ht.2.le⟩)⟩
  let a : S := ⟨(_, _), h (mk_mem_graph (x := t / 2)
    ⟨half_pos ht.1, (half_lt_self ht.1).le.trans ht.2.le⟩)⟩
  let b : S := ⟨(_, _), h (mk_mem_graph (x := 1) ⟨zero_lt_one, le_rfl⟩)⟩
  refine ⟨p, cut_of_interval (a := a) (b := b) (continuous_fst.comp continuous_subtypeVal)
    (half_lt_self ht.1) ht.2 ?_⟩
  intro z hz
  change z.val.1 = t at hz
  refine Subtype.ext (Prod.ext hz ?_)
  rcases h' z.property with hz' | hz'
  · have hg := ClosedTopologistsSineCurve.mem_graph_of_pos hz' (hz.symm ▸ ht.1)
    exact (of_mem_graph hg).2.trans (hz.symm ▸ he)
  · exact hz'.2

open SineCurves in
/-- A vertical line through a peak meets the sine curve just once. -/
theorem sine : HasCutPoint TopologistsSineCurve := by
  apply graph_cut (S := sineCurve) (subset_insert _ _)
  exact insert_subset (Or.inl (Or.inr zero_mem_limitSegment))
    (subset_union_left.trans subset_union_left)

open SineCurves in
/-- The limit segment creates no extra intersection with this vertical line. -/
theorem closedSine : HasCutPoint ClosedTopologistsSineCurve :=
  graph_cut subset_union_left subset_union_left

open SineCurves in
/-- The top segment and the graph have the same point over a peak. -/
theorem extendedSine : HasCutPoint ExtendedTopologistsSineCurve := by
  have := ExtendedTopologistsSineCurve.pathPreconnectedSpace
  exact graph_cut (subset_union_left.trans subset_union_left) subset_rfl

open SineCurves in
/-- Removing the origin leaves the connected graph. -/
theorem sineOrigin : ¬CutPointSpace TopologistsSineCurve :=
  not_all (mem_insert _ _) (subset_insert _ _) isPathConnected_graph.isConnected.isPreconnected
    (insert_subset (limitSegment_subset_closure_graph zero_mem_limitSegment) subset_closure)
    fun h ↦ (of_mem_graph h).1.1.false

open Broom in
private theorem broom_cut {S : Set (ℝ × ℝ)} [PreconnectedSpace S]
    (h : bristles ⊆ S) (hc : S ⊆ closedInfiniteBroom) : HasCutPoint S := by
  let p : S := ⟨(0, 0), h zero_mem_bristles⟩
  refine ⟨p, fun hp ↦ ?_⟩
  have hi : ∀ x ∈ S \ {p.val}, 0 < x.1 := by
    rintro x ⟨hx, hn⟩
    have ho := hc hx
    rw [closedInfiniteBroom_eq] at ho
    obtain ⟨⟨t, y⟩, ⟨ht, _⟩, rfl⟩ := ho
    exact lt_of_le_of_ne ht.1 fun he ↦ hn (by simp [p, spread, ← (show 0 = t from he)])
  have he := slope_eq_of_isPreconnected ((puncture _).mp hp) (sdiff_subset.trans hc) hi
    ⟨h (tip_mem_bristles 0), by simp [p]⟩ ⟨h (tip_mem_bristles 1), by simp [p]⟩
  norm_num at he

open Broom in
/-- Slope separates the bristles once the origin is deleted. -/
theorem broom : HasCutPoint InfiniteBroom := by
  have := InfiniteBroom.preconnectedSpace
  exact broom_cut subset_union_left infiniteBroom_subset

open Broom in
/-- The extra horizontal bristle has slope zero. -/
theorem closedBroom : HasCutPoint ClosedInfiniteBroom :=
  broom_cut subset_union_left subset_rfl

open Broom in
/-- A point of the extra horizontal interval can be deleted. -/
theorem broomEnd : ¬CutPointSpace InfiniteBroom := by
  apply not_all (A := bristles) (p := (1, 0)) (Or.inr (by norm_num)) subset_union_left
    isPathConnected_bristles.isConnected.isPreconnected
  · rw [closure_bristles]
    exact infiniteBroom_subset
  · exact fun h ↦ one_ne_zero (fst_eq_zero_of_mem_bristles h rfl)

open IntegerBroom in
/-- Deleting the added point leaves a nonconstant continuous projection into the teeth. -/
theorem integerBroom : HasCutPoint IntegerBroom := by
  have := OpenExtension.preconnectedSpace (X := IntegerBroom.Spokes)
  refine ⟨OpenExtension.point, fun h ↦ ?_⟩
  rw [← OpenExtension.range_some, ← image_univ,
    OpenExtension.isEmbedding_some.isInducing.isPreconnected_image] at h
  have hf : Continuous fun p : Spokes ↦ (p.2.val : ℝ) := continuous_subtypeVal.comp continuous_snd
  have he := CombSpace.countable_teeth.isTotallyDisconnected _
    (by rintro _ ⟨p, _, rfl⟩; exact p.2.property) (h.image _ hf.continuousOn)
    (mem_image_of_mem _ (mem_univ (WithUpper.toUpper 0, angle 0)))
    (mem_image_of_mem _ (mem_univ (WithUpper.toUpper 0, zero)))
  exact angle_ne_zero 0 (Subtype.ext he)

open NestedAngles in
/-- The negative horizontal tail at height one half attaches at a single point. -/
theorem angles : HasCutPoint NestedAngles := by
  have := NestedAngles.preconnectedSpace
  have hp : ((0, 1 / 2) : ℝ × ℝ) ∈ nestedAngles :=
    Or.inl (mem_iUnion.mpr ⟨0, Or.inr (by norm_num [halfLine])⟩)
  refine ⟨⟨_, hp⟩, fun h ↦ ?_⟩
  have hh := isPreconnected_closed_iff.mp ((puncture _).mp h)
    (Iic (0 : ℝ) ×ˢ {1 / 2}) ((Prod.fst ⁻¹' Ici 0) ∪ (Prod.snd ⁻¹' Iic (1 / 3)))
    (isClosed_Iic.prod isClosed_singleton)
    ((isClosed_Ici.preimage continuous_fst).union (isClosed_Iic.preimage continuous_snd))
  obtain ⟨⟨x, y⟩, ⟨_, hn⟩, ⟨hx, hy⟩, he⟩ := hh (by
    rintro ⟨x, y⟩ ⟨hz, _⟩
    by_cases h : 0 ≤ x
    · exact Or.inr (Or.inl h)
    rcases hz with hz | hz
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hz
      rcases hn with hn | ⟨_, hn⟩
      · exact (h hn.1).elim
      cases n with
      | zero => exact Or.inl ⟨le_of_not_ge h, by simpa using hn⟩
      | succ n =>
        right; right
        change y ≤ 1 / 3
        rw [show y = _ from hn]
        gcongr
        norm_num
        linarith [Nat.cast_nonneg (α := ℝ) n]
    · exact Or.inr (Or.inr (show y ≤ 1 / 3 by rw [show y = 0 from hz]; norm_num)))
    ⟨(-1, 1 / 2), ⟨Or.inl (mem_iUnion.mpr ⟨0, Or.inr (by norm_num [halfLine])⟩),
      by norm_num⟩, by norm_num, rfl⟩
    ⟨(0, 0), ⟨Or.inr rfl, by norm_num⟩, Or.inl le_rfl⟩
  change y = 1 / 2 at hy
  rcases he with he | he
  · exact hn (Prod.ext (le_antisymm hx he) hy)
  · exact (by norm_num : ¬(1 : ℝ) / 2 ≤ 1 / 3) (hy ▸ (show y ≤ 1 / 3 from he))

open NestedAngles in
/-- The axis can lose a point without affecting the dense union of angles. -/
theorem anglesEnd : ¬CutPointSpace NestedAngles := by
  apply not_all (A := NestedAngles.angles) (p := (0, 0)) (Or.inr rfl) subset_union_left
    isPreconnected_angles (union_subset subset_closure axis_subset_closure)
  intro h
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  rcases hn with h | h
  · simpa using h.2.2
  · exact (by positivity : 0 < (1 : ℝ) / (n + 2)).ne h.2

open WheelDetachedSpokes in
/-- Direction is nonconstant on the punctured wheel. -/
theorem wheel : HasCutPoint WheelDetachedSpokes := by
  have := WheelDetachedSpokes.preconnectedSpace
  refine ⟨hub, fun h ↦ ?_⟩
  have hpos (p) (hp : p ∈ WheelDetachedSpokes.wheel \ {hub.val}) : 0 < sqNorm p := by
    rcases hp.1 with h | h
    · exact (hp.2 h).elim
    · obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact sqNorm_pos_of_mem_spoke hn
  have he (n) : pt n 1 ∈ WheelDetachedSpokes.wheel \ {hub.val} := by
    refine ⟨Or.inr (mem_iUnion.mpr ⟨n, pt_one_mem_spoke n⟩), fun h ↦ ?_⟩
    have hz := sqNorm_pos_of_mem_spoke (pt_one_mem_spoke n)
    rw [show pt n 1 = 0 from h] at hz
    norm_num [sqNorm] at hz
  have k := subset_spoke_of_isPreconnected ((puncture _).mp h) sdiff_subset hpos
    (he 0) (pt_one_mem_spoke 0) (he 1)
  exact disjoint_left.mp (disjoint_spoke zero_ne_one) k (pt_one_mem_spoke 1)

open Earring in
/-- Inversion maps the punctured earring onto countably many vertical lines. -/
theorem earring : HasCutPoint HawaiianEarring := by
  refine ⟨HawaiianEarring.origin, fun h ↦ ?_⟩
  let A := Earring.earring \ {(0, 0)}
  have hs : IsPreconnected A := (puncture _).mp h
  let f := Prod.fst ∘ inversion
  have hf : ContinuousOn f A :=
    fun x hx ↦ (continuousAt_inversion hx.2).fst.continuousWithinAt
  have he : f '' A ⊆ range (fun n : ℕ ↦ ((n : ℝ) + 1) / 2) := by
    rintro _ ⟨p, ⟨hp, hn⟩, rfl⟩
    obtain ⟨n, h⟩ := mem_iUnion.mp hp
    exact ⟨n, (inversion_fst h hn).symm⟩
  have hm (n : ℕ) : ((n : ℝ) + 1) / 2 ∈ f '' A := by
    have hn : lineMap n 0 ≠ (0, 0) := by
      intro hh
      have hh' := congrArg Prod.fst hh
      simp only [lineMap, inversion] at hh'
      exact (by positivity : 0 < ((n : ℝ) + 1) / 2 / ((((n : ℝ) + 1) / 2) ^ 2 + 0 ^ 2)).ne'
        hh'
    exact ⟨lineMap n 0, ⟨mem_iUnion.mpr ⟨n, lineMap_mem_circle n 0⟩, hn⟩,
      inversion_fst (lineMap_mem_circle n 0) hn⟩
  have := (countable_range _).isTotallyDisconnected _ he (hs.image _ hf) (hm 0) (hm 1)
  norm_num at this

private theorem half_not_integer : (1 / 2 : ℝ) ∉ integerPoints := by
  rintro ⟨z, hz⟩
  have h : (0 : ℤ) < z := by exact_mod_cast (show (0 : ℝ) < z by linarith)
  have k : z < (1 : ℤ) := by exact_mod_cast (show (z : ℝ) < 1 by linarith)
  omega

open Collapse in
/-- Removing the collapsed integers separates positive from negative representatives. -/
theorem bouquet : HasCutPoint CountableBouquet := by
  have h0 : (0 : ℝ) ∈ integerPoints := ⟨0, by simp⟩
  let f := Collapse.mk integerPoints
  let U := integerPointsᶜ ∩ Iio 0
  let V := integerPointsᶜ ∩ Ioi 0
  have hu : IsOpen (f '' U) := isOpen_image_mk (isClosed_integerPoints.isOpen_compl.inter
    isOpen_Iio) (fun _ hx hn ↦ (hx.1 hn).elim)
  have hv : IsOpen (f '' V) := isOpen_image_mk (isClosed_integerPoints.isOpen_compl.inter
    isOpen_Ioi) (fun _ hx hn ↦ (hx.1 hn).elim)
  have hn : -(1 / 2 : ℝ) ∉ integerPoints := by
    rintro ⟨z, hz⟩
    exact half_not_integer ⟨-z, by simp [hz]⟩
  refine ⟨f 0, split hu hv ?_ ?_ ?_ ?_⟩
  · intro x hx
    obtain ⟨z, rfl⟩ := surjective_mk x
    have hh : z ∉ integerPoints := fun h ↦ hx (mk_eq_mk_of_mem h h0)
    rcases lt_trichotomy z 0 with h | rfl | h
    · exact Or.inl ⟨z, ⟨hh, h⟩, rfl⟩
    · exact (hh h0).elim
    · exact Or.inr ⟨z, ⟨hh, h⟩, rfl⟩
  · apply disjoint_left.mpr
    rintro _ ⟨z, hz, rfl⟩ ⟨y, hy, he⟩
    exact (lt_trans hy.2 (eq_of_mk_eq_mk_of_notMem he hy.1 ▸ hz.2)).false
  · exact ⟨_, fun he ↦ hn (mem_of_mk_eq_mk_of_mem he h0), -(1 / 2), ⟨hn, by norm_num⟩, rfl⟩
  · exact ⟨_, fun he ↦ half_not_integer (mem_of_mk_eq_mk_of_mem he h0),
      1 / 2, ⟨half_not_integer, by norm_num⟩, rfl⟩

open Collapse in
/-- Both half-lines on either side of one half map across the collapsed point. -/
theorem bouquetEnd : ¬CutPointSpace CountableBouquet := by
  intro h
  let f := Collapse.mk integerPoints
  apply h.cut (f (1 / 2))
  have he : f 1 = f 0 := mk_eq_mk_of_mem ⟨1, by simp⟩ ⟨0, by simp⟩
  have hm : f 0 ∈ f '' Ioi (1 / 2) := ⟨1, by norm_num, he⟩
  have hc := (isPreconnected_Iio.image f continuous_mk.continuousOn).union (f 0)
    (mem_image_of_mem f (show 0 ∈ Iio (1 / 2) by norm_num)) hm
    (isPreconnected_Ioi.image f continuous_mk.continuousOn)
  convert hc using 1
  rw [← image_union]
  ext x
  obtain ⟨x, rfl⟩ := surjective_mk x
  constructor
  · intro hx
    exact ⟨x, lt_or_gt_of_ne fun he ↦ hx (congrArg f he), rfl⟩
  · rintro ⟨z, hz, he⟩ hh
    have he' := eq_of_mk_eq_mk_of_notMem ((show f x = f (1 / 2) from hh).symm.trans he.symm)
      half_not_integer
    subst z
    exact by rcases hz with hz | hz <;> exact (lt_irrefl _ hz)

private theorem via {S A : Set X} (ha : IsPreconnected A) (h : A ⊆ S)
    (hx : ∀ x ∈ S, ∃ B ⊆ S, IsPreconnected B ∧ x ∈ B ∧ (A ∩ B).Nonempty) :
    IsPreconnected S := by
  apply isPreconnected_of_forall_pair
  intro x h1 y h2
  obtain ⟨B, hb, hbc, hxb, u, hua, hub⟩ := hx x h1
  obtain ⟨C, hc, hcc, hyc, v, hva, hvc⟩ := hx y h2
  exact ⟨A ∪ B ∪ C, union_subset (union_subset h hb) hc, Or.inl (Or.inr hxb), Or.inr hyc,
    (ha.union u hua hub hbc).union v (Or.inl hva) hvc hcc⟩

/-- A vertical line avoiding the puncture meets a surviving diagonal through each point. -/
theorem lines (e : (ℝ × ℝ) ≃ X)
    (hl : ∀ p : ℝ × ℝ, ∀ v : ℝ × ℝ, v.2 ≠ 0 → Continuous fun t : ℝ ↦ e (p + t • v)) :
    ¬HasCutPoint X := by
  apply none_of
  intro p
  obtain ⟨p, rfl⟩ := e.surjective p
  let a := (p.1 + 1, (0 : ℝ))
  let f (t : ℝ) := e (a + t • ((0, 1) : ℝ × ℝ))
  refine via (A := range f) (isPreconnected_range (hl _ _ one_ne_zero)) ?_ ?_
  · rintro _ ⟨t, rfl⟩ he
    have h := congrArg Prod.fst (e.injective he)
    simp [a] at h
  · intro x hx
    obtain ⟨x, rfl⟩ := e.surjective x
    obtain ⟨s, hs, he⟩ : ∃ s : ℝ, s ≠ 0 ∧ x.2 + (p.1 - x.1) * s ≠ p.2 := by
      by_contra! h
      have h1 := h 1 one_ne_zero
      have h2 := h (-1) (by norm_num)
      exact hx (congrArg e (Prod.ext (by linarith) (by linarith)))
    let g (t : ℝ) := e (x + t • ((1, s) : ℝ × ℝ))
    refine ⟨range g, ?_, isPreconnected_range (hl _ _ hs), ⟨0, by simp [g]⟩, ?_⟩
    · rintro _ ⟨t, rfl⟩ h
      have h1 := congrArg Prod.fst (e.injective h)
      have h2 := congrArg Prod.snd (e.injective h)
      change x.1 + t * 1 = p.1 at h1
      change x.2 + t * s = p.2 at h2
      exact he ((show p.1 - x.1 = t by linarith).symm ▸ h2)
    · let t := p.1 + 1 - x.1
      refine ⟨_, ⟨x.2 + t * s, ?_⟩, mem_range_self t⟩
      simp [f, g, a, t, Prod.ext_iff]

/-- Nonhorizontal lines suffice for the deleted diameter topology. -/
theorem diameter : ¬HasCutPoint DeletedDiameter :=
  lines ⟨DeletedDiameter.ofPlane, DeletedDiameter.toPlane, fun _ ↦ rfl, fun _ ↦ rfl⟩
    fun p _ h ↦ DeletedDiameter.continuous_line p h

/-- Nonhorizontal lines suffice for the deleted radius topology. -/
theorem radius : ¬HasCutPoint DeletedRadius :=
  lines ⟨DeletedRadius.ofPlane, DeletedRadius.toPlane, fun _ ↦ rfl, fun _ ↦ rfl⟩
    fun p _ h ↦ DeletedRadius.continuous_line p h

/-- The radial plane has continuous inclusions of all lines. -/
theorem radialPlane : ¬HasCutPoint RadialPlane :=
  lines ⟨RadialPlane.ofPlane, RadialPlane.toPlane, fun _ ↦ rfl, fun _ ↦ rfl⟩
    fun p v _ ↦ RadialPlane.continuous_line p v

private theorem boundary {p : X} {U F : Set X} (hu : IsOpen U) (hf : IsClosed F)
    (hs : U ⊆ F) (hp : p ∈ F) (hne : p ∉ U) (he : ∀ x ∈ F, x ∉ U → x = p)
    (hn : U.Nonempty) (hm : Fᶜ.Nonempty) : ¬IsPreconnected ({p}ᶜ : Set X) := by
  apply split hu hf.isOpen_compl _ (disjoint_compl_right.mono_left hs)
  · obtain ⟨x, hx⟩ := hn
    exact ⟨x, fun h ↦ hne (h ▸ hx), hx⟩
  · obtain ⟨x, hx⟩ := hm
    exact ⟨x, fun h ↦ hx (h.symm ▸ hp), hx⟩
  · intro x hx
    by_cases h : x ∈ F
    · exact Or.inl (by_contra fun hn ↦ hx (he x h hn))
    · exact Or.inr h

open WheelWithoutHub in
/-- Removing a wheel point separates the open inward part of its spoke. -/
theorem noHub : CutPointSpace WheelWithoutHub where
  toConnectedSpace := { (inferInstance : PreconnectedSpace WheelWithoutHub) with
    toNonempty := inferInstance }
  cut p := by
    let u := direction p
    let r := ‖val p‖
    have hr : 0 < r := p.property.1
    have hr' : r ≤ 1 := p.property.2
    have hp : r • (u : ℂ) = val p := congrArg val (radius_direction p)
    let F := {x | direction x = u} ∩ {x | ‖val x‖ ≤ r}
    have hf : IsClosed F := (isClosed_eq continuous_direction continuous_const).inter
      (isClosed_le continuous_val.norm continuous_const)
    have ha {x} (hx : x ∈ radialInterval u 0 r) : direction x = u ∧ ‖val x‖ < r := by
      obtain ⟨s, hs, hs', he⟩ := hx
      refine ⟨direction_of_mem_radialInterval ⟨s, hs, hs'.trans_le hr', he⟩, ?_⟩
      simpa [he, norm_smul, abs_of_pos hs] using hs'
    refine boundary (isOpen_radialInterval (u := (u : ℂ)) (by simp) le_rfl hr') hf
      (fun _ hx ↦ ⟨(ha hx).1, (ha hx).2.le⟩) ⟨rfl, show r ≤ r from le_rfl⟩
      (fun h ↦ (ha h).2.false) ?_ ?_ ?_
    · rintro x ⟨hx, hx'⟩ he
      have hn : ‖val x‖ = r := le_antisymm hx' (le_of_not_gt fun h ↦ he
        ⟨_, x.property.1, h, by rw [← show direction x = u from hx]; exact
          (congrArg val (radius_direction x)).symm⟩)
      apply val_injective
      have k : ‖val x‖ • (direction x : ℂ) = val x := congrArg val (radius_direction x)
      rw [hn, show direction x = u from hx] at k
      exact k.symm.trans hp
    · exact ⟨WheelWithoutHub.radius u ⟨r / 2, half_pos hr, (half_lt_self hr).le.trans hr'⟩,
        r / 2, half_pos hr, half_lt_self hr, rfl⟩
    · have := Circle.nontrivial
      obtain ⟨v, hv⟩ := exists_ne u
      exact ⟨rim v, fun h ↦ hv ((direction_radius _ _).symm.trans h.1)⟩

open RadialMetric in
/-- The ray beyond a point is an open set with that single boundary point. -/
theorem metric : CutPointSpace RadialMetric where
  toConnectedSpace := { (inferInstance : PreconnectedSpace RadialMetric) with
    toNonempty := inferInstance }
  cut p := by
    obtain ⟨z, rfl⟩ := toRad.surjective p
    obtain ⟨u, hu, hz⟩ : ∃ u : ℂ, ‖u‖ = 1 ∧ ‖z‖ • u = z := by
      by_cases he : z = 0
      · exact ⟨1, norm_one, by simp [he]⟩
      refine ⟨‖z‖⁻¹ • z, ?_, smul_inv_smul₀ (norm_ne_zero_iff.mpr he) _⟩
      rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity),
        inv_mul_cancel₀ (norm_ne_zero_iff.mpr he)]
    let f := toRad.symm
    have h : Continuous f := continuous_symm_toRad
    let U := {w | ∃ t : ℝ, 0 < t ∧ w = toRad (t • u)} ∩ {w | ‖z‖ < ‖f w‖}
    let F := {w | ‖f w‖ • u = f w} ∩ {w | ‖z‖ ≤ ‖f w‖}
    have ho : IsOpen U := (WheelWithoutHub.isOpen_radialMetric_ray hu).inter
      (isOpen_lt continuous_const h.norm)
    have hc : IsClosed F := (isClosed_eq (h.norm.smul continuous_const) h).inter
      (isClosed_le continuous_const h.norm)
    refine boundary ho hc ?_ ⟨hz, show ‖z‖ ≤ ‖z‖ from le_rfl⟩
      (fun hh ↦ (lt_irrefl ‖z‖) hh.2) ?_ ?_ ?_
    · rintro _ ⟨⟨t, ht, rfl⟩, he⟩
      refine ⟨?_, (show ‖z‖ < ‖t • u‖ from he).le⟩
      change ‖t • u‖ • u = t • u
      rw [norm_smul, Real.norm_eq_abs, hu, abs_of_pos ht, mul_one]
    · rintro w ⟨hw, hw'⟩ hn
      have eq : ‖f w‖ = ‖z‖ := le_antisymm (le_of_not_gt fun hlt ↦ hn
        ⟨⟨‖f w‖, (norm_nonneg z).trans_lt hlt, by
          rw [show ‖f w‖ • u = f w from hw]
          exact (toRad.apply_symm_apply w).symm⟩, hlt⟩) hw'
      apply toRad.symm.injective
      exact (show ‖f w‖ • u = f w from hw).symm.trans (eq.symm ▸ hz)
    · obtain ⟨t, ht⟩ := exists_gt ‖z‖
      have ht' := (norm_nonneg _).trans_lt ht
      refine ⟨_, ⟨t, ht', rfl⟩, show ‖z‖ < ‖t • u‖ from ?_⟩
      rwa [norm_smul, Real.norm_eq_abs, hu, abs_of_pos ht', mul_one]
    · refine ⟨toRad (-u), fun hh ↦ ?_⟩
      have he : ‖-u‖ • u = -u := hh.1
      rw [norm_neg, hu, one_smul] at he
      have h0 : u = 0 := by linear_combination he / 2
      exact one_ne_zero (hu.symm.trans (norm_eq_zero.mpr h0))

/-- Refining a cut-point topology preserves each disconnection if the space stays connected. -/
theorem pulls [PreconnectedSpace X] [Nonempty X] [CutPointSpace Y] (e : X ≃ Y)
    (he : Continuous e) : CutPointSpace X where
  toConnectedSpace := { ‹PreconnectedSpace X› with toNonempty := inferInstance }
  cut p h := by
    have hi := h.image e he.continuousOn
    rw [image_compl_eq e.bijective, image_singleton] at hi
    exact CutPointSpace.cut _ hi

open RadialInterval RadialMetric in
/-- Each straight radial line is continuous for the radial metric. -/
theorem interval : CutPointSpace RadialInterval := by
  have := metric
  apply pulls (toRI.symm.trans toRad)
  apply continuous_of_lineMap
  intro u _
  simpa [seg, Function.comp_def, lineMap] using continuous_seg (coll_zero_left u)

/-- A dense continuous injection with connected domain and connected punctures suffices. -/
theorem dense [T1Space Y] [PreconnectedSpace X] {f : X → Y} (hi : Function.Injective f)
    (hf : Continuous f) (hd : DenseRange f) (hp : ∀ x : X, IsPreconnected ({x}ᶜ : Set X)) :
    ¬HasCutPoint Y := by
  apply none_of
  intro y
  apply dense_puncture hd y
  by_cases hy : y ∈ range f
  · obtain ⟨x, rfl⟩ := hy
    rw [show {f x}ᶜ ∩ range f = f '' {x}ᶜ by
      ext z
      constructor
      · rintro ⟨hn, t, rfl⟩
        exact ⟨t, fun h ↦ hn (congrArg f h), rfl⟩
      · rintro ⟨t, hn, rfl⟩
        exact ⟨fun he ↦ hn (hi he), mem_range_self _⟩]
    exact (hp x).image _ hf.continuousOn
  · rw [inter_eq_self_of_subset_right (show range f ⊆ {y}ᶜ from
      fun _ hz he ↦ hy (he ▸ hz))]
    exact isPreconnected_range hf

open DoubleOriginPlane in
/-- The dense punctured plane stays connected after any further deletion. -/
theorem doublePlane : ¬HasCutPoint DoubleOriginPlane := by
  have := DoubleOriginPlane.t2Space
  have hr : 1 < Module.rank ℝ (ℝ × ℝ) := by
    rw [rank_prod', CommSemiring.rank_self]
    norm_num
  have : PreconnectedSpace punctured := by
    rw [punctured_eq, ← isPreconnected_iff_preconnectedSpace]
    exact (isPathConnected_compl_singleton_of_one_lt_rank hr _).isConnected.isPreconnected
  apply dense isOpenEmbedding_away.injective isOpenEmbedding_away.continuous dense_range_away
  intro p
  rw [puncture]
  generalize p.val = z
  rw [punctured_eq, sdiff_eq, ← compl_union]
  have hc : ({0} ∪ {z} : Set (ℝ × ℝ)).Countable :=
    (countable_singleton _).union (countable_singleton _)
  exact (hc.isPathConnected_compl_of_one_lt_rank hr).isConnected.isPreconnected

private abbrev Upper := {q : ℝ × ℝ // 0 < q.2}

private def pair : (ℝ × Ioi (0 : ℝ)) → Upper := fun q ↦ ⟨(q.1, q.2.val), q.2.property⟩

private theorem upper [T1Space X] {f : Upper → X} (hi : Function.Injective f)
    (hf : Continuous f) (hd : DenseRange f) : ¬HasCutPoint X := by
  have hp : Function.Bijective pair :=
    ⟨fun x y h ↦ Prod.ext (congrArg (fun z : Upper ↦ z.val.1) h)
      (Subtype.ext (congrArg (fun z : Upper ↦ z.val.2) h)),
      fun x ↦ ⟨(x.val.1, ⟨x.val.2, x.property⟩), rfl⟩⟩
  have hc : Continuous pair := (continuous_fst.prodMk
    (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
  have : PreconnectedSpace (Ioi (0 : ℝ)) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioi
  apply dense (hi.comp hp.1) (hf.comp hc) (hd.comp hp.2.denseRange hf)
  intro x
  by_contra h
  rcases subsingleton_factor_of_hasCutPoint (X := ℝ) (Y := Ioi (0 : ℝ))
      ⟨x, h⟩ with h | h
  · exact not_subsingleton _ h
  · exact not_subsingleton _ h

/-- The ordinary upper half-plane is dense. -/
theorem niemytzki : ¬HasCutPoint Niemytzki :=
  upper Niemytzki.isOpenEmbedding_ofUpper.injective Niemytzki.isOpenEmbedding_ofUpper.continuous
    Niemytzki.denseRange_ofUpper

open RationalTangentDisc in
/-- The same upper half-plane remains dense when only rational boundary points are kept. -/
theorem rationalDisc : ¬HasCutPoint RationalTangentDisc := by
  apply upper (f := ofHalfPlane) ?_ continuous_ofHalfPlane
  · rw [DenseRange, isEmbedding_val.isInducing.dense_iff]
    intro x
    rw [← range_comp]
    exact Niemytzki.denseRange_ofUpper _
  · exact fun _ _ he ↦ Niemytzki.isOpenEmbedding_ofUpper.injective (congrArg val he)

open WheelDetachedSpokes in
private theorem wheel_full {F G : Set (ℝ × ℝ)} (hf : IsClosed F) (hg : IsClosed G)
    (h0 : (0 : ℝ × ℝ) ∉ G) (hs : ∀ m : ℕ, 0 < m → spoke m ⊆ F ∨ spoke m ⊆ G) :
    WheelDetachedSpokes.wheel ⊆ F := by
  obtain ⟨δ, hδ, hb⟩ := Metric.isOpen_iff.mp hg.isOpen_compl 0 h0
  obtain ⟨N, hn⟩ := exists_pow_lt_of_lt_one hδ (by norm_num : (1 / 2 : ℝ) < 1)
  have hall (m : ℕ) (hm : N < m) : spoke m ⊆ F := by
    refine (hs m (by omega)).resolve_right fun h ↦ hb ?_ (h ⟨_, ⟨le_rfl,
      half_pow_le_one m⟩, rfl⟩)
    rw [Metric.mem_ball, dist_zero_right]
    apply lt_of_le_of_lt _ ((pow_le_pow_of_le_one (by norm_num) (by norm_num)
      (show N ≤ m + 1 by omega)).trans_lt hn)
    simp only [pt, Prod.norm_def, Real.norm_eq_abs, abs_mul, abs_of_pos (half_pow_pos m)]
    exact max_le (mul_le_of_le_one_right (half_pow_pos m).le (Real.abs_cos_le_one _))
      (mul_le_of_le_one_right (half_pow_pos m).le (Real.abs_sin_le_one _))
  intro x hx
  rcases hx with hx | hx
  · -- The inner endpoints of the surviving spokes converge to the hub.
    rw [show x = 0 from hx]
    apply hf.closure_subset
    refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
    let m := N + k + 1
    refine ⟨_, hall m (by unfold m; omega) ⟨_, ⟨le_rfl, half_pow_le_one m⟩, rfl⟩, ?_⟩
    rw [dist_zero_left]
    apply lt_of_le_of_lt _ ((pow_le_pow_of_le_one (by norm_num) (by norm_num)
      (show k ≤ m + 1 by unfold m; omega)).trans_lt hk)
    simp only [pt, Prod.norm_def, Real.norm_eq_abs, abs_mul, abs_of_pos (half_pow_pos m)]
    exact max_le (mul_le_of_le_one_right (half_pow_pos m).le (Real.abs_cos_le_one _))
      (mul_le_of_le_one_right (half_pow_pos m).le (Real.abs_sin_le_one _))
  obtain ⟨n, t, ⟨ht, ht'⟩, rfl⟩ := mem_iUnion.mp hx
  apply hf.closure_subset
  refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  obtain ⟨m, hm, hd⟩ := exists_ge_dist_lt n (N + n + 1) ((half_pow_pos n).le.trans ht) ht' hε
  exact ⟨_, hall m (by omega) ⟨t, ⟨(pow_le_pow_of_le_one (by norm_num) (by norm_num)
    (show n + 1 ≤ m + 1 by omega)).trans ht, ht'⟩, rfl⟩, by rwa [dist_comm]⟩

open WheelDetachedSpokes in
/-- The hub and all spokes except the first form a dense connected subset. -/
theorem wheelEnd : ¬CutPointSpace WheelDetachedSpokes := by
  intro h
  apply h.cut (ptW 0 1 ⟨half_pow_le_one _, le_rfl⟩)
  rw [puncture, isPreconnected_iff_subset_of_disjoint_closed]
  intro U V hu hv hc hd
  have h0 : (0 : ℝ × ℝ) ≠ pt 0 1 := by
    intro he
    have h := sqNorm_pt 0 1
    rw [← he] at h
    norm_num [sqNorm] at h
  have hs (m : ℕ) (hm : 0 < m) : spoke m ⊆ U ∨ spoke m ⊆ V := by
    have hi : spoke m ⊆ WheelDetachedSpokes.wheel \ {pt 0 1} := fun x hx ↦
      ⟨Or.inr (mem_iUnion.mpr ⟨m, hx⟩), fun he ↦
        disjoint_left.mp (disjoint_spoke hm.ne') hx (he.symm ▸ pt_one_mem_spoke 0)⟩
    apply isPreconnected_iff_subset_of_disjoint_closed.mp
      (isPathConnected_spoke m).isConnected.isPreconnected U V hu hv (hi.trans hc)
    exact eq_empty_of_subset_empty ((inter_subset_inter_left _ hi).trans hd.le)
  have hn : ¬((0 : ℝ × ℝ) ∈ U ∧ (0 : ℝ × ℝ) ∈ V) :=
    fun he ↦ (eq_empty_iff_forall_notMem.mp hd 0 ⟨⟨mem_insert _ _, h0⟩, he⟩)
  by_cases hu0 : (0 : ℝ × ℝ) ∈ U
  · exact Or.inl (sdiff_subset.trans (wheel_full hu hv (fun hv0 ↦ hn ⟨hu0, hv0⟩) hs))
  · exact Or.inr (sdiff_subset.trans (wheel_full hv hu hu0 fun m hm ↦ (hs m hm).symm))

open InfiniteCage in
/-- A low part of the first upright has just one attachment point. -/
theorem cage : HasCutPoint InfiniteCage := by
  have := InfiniteCage.preconnectedSpace
  let p : InfiniteCage := pointA 1 (show 0 ≤ (1 : ℝ) by norm_num) (by norm_num)
  let f : InfiniteCage → ℝ := fun q ↦ q.val.1
  let g : InfiniteCage → ℝ := fun q ↦ q.val.2.1
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have hg : Continuous g := continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)
  let U := {q | 1 / 2 < f q} ∩ {q | g q < 1}
  have ho : IsOpen U := (isOpen_lt continuous_const hf).inter (isOpen_lt hg continuous_const)
  let K := {q | f q = 1} ∩ {q | g q ≤ 1}
  have hk : IsClosed K := (isClosed_eq hf continuous_const).inter (isClosed_le hg continuous_const)
  have he (q) (hq : 1 / 2 < f q) (hg : g q ≤ 1) : f q = 1 ∧ q.val.2.2 = 0 := by
    obtain ⟨m, hm⟩ := mem_iUnion.mp q.property
    change 1 / 2 < q.val.1 at hq
    change q.val.2.1 ≤ 1 at hg
    rcases hm with (h | h) | h
    · obtain ⟨h1, _, _, h2⟩ := mem_segA.mp h
      refine ⟨?_, h2⟩
      rw [h1] at hq
      cases m with
      | zero => simpa [f] using h1
      | succ m =>
        rw [lt_div_iff₀ (by positivity)] at hq
        push_cast at hq
        linarith [(Nat.cast_nonneg (α := ℝ) m)]
    · linarith [(mem_segB.mp h).1]
    · linarith [(mem_arcC.mp h).2.2.1, Nat.cast_nonneg (α := ℝ) m]
  refine ⟨p, boundary ho hk ?_ ?_ ?_ ?_ ?_ ?_⟩
  · exact fun q ⟨h, h'⟩ ↦ ⟨(he q h (le_of_lt h')).1, show g q ≤ 1 from le_of_lt h'⟩
  · norm_num [K, p, pointA, f, g]
  · norm_num [U, p, pointA, f, g]
  · rintro q ⟨(hq : f q = 1), (hy : g q ≤ 1)⟩ hn
    have hx : 1 / 2 < f q := by rw [hq]; norm_num
    have h1 := le_antisymm hy (le_of_not_gt fun h ↦ hn ⟨hx, h⟩)
    have h2 := (he q hx hy).2
    apply Subtype.ext
    simp [p, pointA, Prod.ext_iff, show q.val.1 = 1 from hq,
      show q.val.2.1 = 1 from h1, h2]
  · exact ⟨pointA 0 le_rfl (by norm_num), by norm_num [pointA, U, f, g]⟩
  · exact ⟨pointA 2 (show (0 : ℝ) ≤ 2 by norm_num) (by norm_num),
      by norm_num [pointA, K, f, g]⟩

open InfiniteCage in
/-- The upper end of the first axis segment can be deleted. -/
theorem cageEnd : ¬CutPointSpace InfiniteCage := by
  let p : ℝ × ℝ × ℝ := (0, 5 / 2, 0)
  have hp : p ∈ InfiniteCage.cage := mem_iUnion.mpr
    ⟨0, Or.inl (Or.inr (mem_segB.mpr (by norm_num [p])))⟩
  let D := fun m ↦ segA m ∪ arcC m
  have hd (m) : IsPreconnected (D m) :=
    (isPathConnected_segA m).isConnected.isPreconnected.union _
      (mem_segA_inter_arcC m).1 (mem_segA_inter_arcC m).2
      (isPathConnected_arcC m).isConnected.isPreconnected
  have hsub (m) : D m ⊆ InfiniteCage.cage \ {p} := by
    intro x hx
    refine ⟨mem_iUnion.mpr ⟨m, union_subset_union subset_union_left subset_rfl hx⟩, ?_⟩
    rintro rfl
    rcases hx with h | h
    · have hh := (mem_segA.mp h).1
      exact (by positivity : 0 < (1 : ℝ) / (m + 1)).ne hh
    · have hh : (5 : ℝ) / 2 = 2 * (m + 1 : ℝ) := (mem_arcC.mp h).2.2.1
      cases m with
      | zero => norm_num at hh
      | succ m => push_cast at hh; linarith [Nat.cast_nonneg (α := ℝ) m]
  intro h
  apply h.cut ⟨p, hp⟩
  rw [puncture, isPreconnected_iff_subset_of_disjoint_closed]
  intro U V hu hv hc he
  have hs (m) : D m ⊆ U ∨ D m ⊆ V := by
    apply isPreconnected_iff_subset_of_disjoint_closed.mp (hd m) U V hu hv ((hsub m).trans hc)
    exact eq_empty_of_subset_empty ((inter_subset_inter_left _ (hsub m)).trans he.le)
  have hall (W Z : Set (ℝ × ℝ × ℝ)) (hw : IsClosed W)
      (hdis : (InfiniteCage.cage \ {p}) ∩ (W ∩ Z) = ∅) (ht : ∀ m, D m ⊆ W ∨ D m ⊆ Z)
      (hi : {m | D m ⊆ W}.Infinite) : InfiniteCage.cage ⊆ W := by
    intro x hx
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx
    have hb := segB_subset_of_frequently hw hi (fun _ h ↦ subset_union_left.trans h) m
    have hdw := (ht m).resolve_right fun hz ↦
      eq_empty_iff_forall_notMem.mp hdis _ ⟨hsub m (Or.inr (mem_segB_inter_arcC m).2),
        hb (mem_segB_inter_arcC m).1, hz (Or.inr (mem_segB_inter_arcC m).2)⟩
    exact union_subset (union_subset (subset_union_left.trans hdw) hb)
      (subset_union_right.trans hdw) hm
  have hin : ({m | D m ⊆ U} ∪ {m | D m ⊆ V}).Infinite := by
    rw [show {m | D m ⊆ U} ∪ {m | D m ⊆ V} = univ from eq_univ_of_forall hs]
    exact infinite_univ
  rcases infinite_union.mp hin with hi | hi
  · exact Or.inl (sdiff_subset.trans (hall U V hu he hs hi))
  · rw [inter_comm U V] at he
    exact Or.inr (sdiff_subset.trans (hall V U hv he (fun m ↦ (hs m).symm) hi))

namespace Warsaw

open SineCurves Real

private noncomputable def trace (t : ℝ) : ℝ × ℝ :=
  if t ≤ 1 then (t, sin t⁻¹)
  else if t ≤ sin 1 + 3 then (1, sin 1 + 1 - t)
  else if t ≤ sin 1 + 4 then (sin 1 + 4 - t, -2)
  else (0, t - sin 1 - 6)

private theorem glue {s : Set ℝ} {a : ℝ} {f g : ℝ → ℝ × ℝ} (he : f a = g a)
    (hf : ContinuousOn f s) (hg : ContinuousOn g s) :
    ContinuousOn (fun t ↦ if t ≤ a then f t else g t) s := by
  apply ContinuousOn.if _ (hf.mono inter_subset_left) (hg.mono inter_subset_left)
  exact fun t ht ↦ (show t = a from frontier_le_subset_eq continuous_id
    (continuous_const (y := a)) ht.2).symm ▸ he

private theorem trace_continuous : ContinuousOn trace (Ioi 0) := by
  have hh := neg_one_le_sin 1
  unfold trace
  apply glue _ continuousOn_graphMap
  · apply glue _ (by fun_prop)
    · apply glue _ (by fun_prop) (by fun_prop)
      simp [Prod.ext_iff]
      ring
    · rw [ite_eq_left (by linarith)]
      apply Prod.ext <;> dsimp <;> ring
  · rw [ite_eq_left (by linarith)]
    simp

private theorem trace_inj : InjOn trace (Ioc 0 (sin 1 + 7)) := by
  rintro s ⟨hs, _⟩ t ⟨ht, _⟩ he
  have h1 := neg_one_le_sin s⁻¹
  have h2 := neg_one_le_sin t⁻¹
  unfold trace at he
  split_ifs at he <;> simp only [Prod.mk.injEq] at he <;> obtain ⟨ha, hb⟩ := he <;> try linarith
  · rw [ha, inv_one] at hb
    linarith
  · rw [← ha, inv_one] at hb
    linarith

private theorem trace_image : trace '' Ioc 0 (sin 1 + 7) = warsawCircle := by
  have h := neg_one_le_sin 1
  rw [WarsawCircle.warsawCircle_eq]
  apply Subset.antisymm
  · rintro _ ⟨t, ⟨ht, ht'⟩, rfl⟩
    unfold trace
    split_ifs with h1 h2 h3
    · exact Or.inl (mk_mem_graph ⟨ht, h1⟩)
    · exact Or.inr (Or.inr ⟨rfl, by dsimp; constructor <;> linarith⟩)
    · exact Or.inr (Or.inl (Or.inr ⟨by dsimp; constructor <;> linarith, rfl⟩))
    · exact Or.inr (Or.inl (Or.inl ⟨rfl, by dsimp; constructor <;> linarith⟩))
  · rintro ⟨x, y⟩ hp
    rcases hp with hg | (hl | hb) | hr
    · obtain ⟨⟨hx, hx'⟩, hy⟩ := of_mem_graph hg
      exact ⟨x, ⟨hx, le_trans hx' (by linarith)⟩, by
        rw [trace, ite_eq_left hx']; exact Prod.ext rfl hy.symm⟩
    · obtain ⟨(hx : x = 0), (hy : -2 ≤ y), (hy' : y ≤ 1)⟩ := hl
      refine ⟨y + sin 1 + 6, ⟨by linarith, by linarith⟩, ?_⟩
      unfold trace
      split_ifs <;> simp only [Prod.mk.injEq] <;> constructor <;> linarith
    · obtain ⟨⟨(hx : 0 ≤ x), (hx' : x ≤ 1)⟩, (hy : y = -2)⟩ := hb
      refine ⟨sin 1 + 4 - x, ⟨by linarith, by linarith⟩, ?_⟩
      unfold trace
      split_ifs <;> simp only [Prod.mk.injEq] <;> constructor <;> linarith
    · obtain ⟨(hx : x = 1), (hy : -2 ≤ y), (hy' : y ≤ sin 1)⟩ := hr
      refine ⟨sin 1 + 1 - y, ⟨by linarith, by linarith⟩, ?_⟩
      by_cases he : y = sin 1
      · simp [trace, he, hx]
      have hlt := lt_of_le_of_ne hy' he
      unfold trace
      split_ifs <;> simp only [Prod.mk.injEq] <;> constructor <;> linarith

private theorem endpoint {t : ℝ} (ht : 0 < t) :
    trace (sin 1 + 7) ∈ closure (trace '' Ioo 0 t) := by
  have h := neg_one_le_sin 1
  have he : trace (sin 1 + 7) = (0, 1) := by
    unfold trace
    rw [ite_eq_right (by linarith), ite_eq_right (by linarith), ite_eq_right (by linarith)]
    exact Prod.ext rfl (show sin 1 + 7 - sin 1 - 6 = (1 : ℝ) by ring)
  rw [he]
  have hm : ((0, 1) : ℝ × ℝ) ∈ closure graph :=
    limitSegment_subset_closure_graph ⟨rfl, by norm_num⟩
  have ho : IsOpen {p : ℝ × ℝ | p.1 < t} := isOpen_lt continuous_fst continuous_const
  apply closure_mono _ (ho.inter_closure ⟨ht, hm⟩)
  rintro _ ⟨hx, s, hs, rfl⟩
  exact ⟨s, ⟨hs.1, hx⟩, ite_eq_left hs.2⟩

/-- Each proper initial interval accumulates at the far endpoint of the trace. -/
theorem no_cut : ¬HasCutPoint WarsawCircle := by
  apply none_of
  rintro ⟨p, hp⟩
  rw [puncture]
  change IsPreconnected (warsawCircle \ {p})
  rw [← trace_image] at hp ⊢
  obtain ⟨t, ht, rfl⟩ := hp
  have he : trace '' Ioc 0 (sin 1 + 7) \ {trace t} =
      trace '' Ioo 0 t ∪ trace '' Ioc t (sin 1 + 7) := by
    rw [← image_union]
    ext z
    constructor
    · rintro ⟨⟨x, hx, rfl⟩, hn⟩
      rcases lt_trichotomy x t with h | rfl | h
      · exact ⟨x, Or.inl ⟨hx.1, h⟩, rfl⟩
      · exact (hn rfl).elim
      · exact ⟨x, Or.inr ⟨h, hx.2⟩, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      have h : x ∈ Ioc 0 (sin 1 + 7) ∧ x ≠ t := by
        rcases hx with hx | hx
        · exact ⟨⟨hx.1, hx.2.le.trans ht.2⟩, hx.2.ne⟩
        · exact ⟨⟨ht.1.trans hx.1, hx.2⟩, hx.1.ne'⟩
      exact ⟨mem_image_of_mem _ h.1, fun e ↦ h.2 (trace_inj h.1 ht e)⟩
  rw [he]
  have h1 := isPreconnected_Ioo.image trace
    (trace_continuous.mono (show Ioo 0 t ⊆ Ioi 0 from fun _ h ↦ h.1))
  rcases ht.2.eq_or_lt with h | h
  · rwa [h, Ioc_self, image_empty, union_empty, ← h]
  have h2 := isPreconnected_Ioc.image trace
    (trace_continuous.mono (show Ioc t (sin 1 + 7) ⊆ Ioi 0 from fun _ hx ↦ ht.1.trans hx.1))
  have hm := mem_image_of_mem trace (show sin 1 + 7 ∈ Ioc t (sin 1 + 7) from ⟨h, le_rfl⟩)
  have hh := (attach h1 (endpoint ht.1)).union _ (mem_insert _ _) hm h2
  rwa [insert_union, insert_eq_of_mem (Or.inr hm)] at hh

end Warsaw

end TopologyByExample.CutMore

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.GapExtension
section _Consolidated_002

/-!
# Extending a map constantly across gaps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.PathLoopErasure
variable {L X : Type*} [LinearOrder L]

/-- The two domain points enclose no domain point strictly between them. -/
def GapSpan (K : Set L) (a b : L) : Prop :=
  a ∈ K ∧ b ∈ K ∧ ∀ s ∈ K, s ≤ a ∨ b ≤ s

/-- Every point is bracketed by consecutive points of a compact endpoint-retaining domain. -/
theorem exists_gapSpan [TopologicalSpace L] [OrderClosedTopology L]
    [OrderBot L] [OrderTop L] {K : Set L} (hK : IsCompact K)
    (hbot : ⊥ ∈ K) (htop : ⊤ ∈ K) (t : L) :
    ∃ a b, GapSpan K a b ∧ a ≤ t ∧ t ≤ b := by
  obtain ⟨a, ha⟩ := (hK.inter_right isClosed_Iic).exists_isGreatest
    (show (K ∩ Iic t).Nonempty from ⟨⊥, hbot, bot_le⟩)
  obtain ⟨b, hb⟩ := (hK.inter_right isClosed_Ici).exists_isLeast
    (show (K ∩ Ici t).Nonempty from ⟨⊤, htop, le_top⟩)
  refine ⟨a, b, ⟨ha.1.1, hb.1.1, ?_⟩, ha.1.2, hb.1.2⟩
  intro s hs
  rcases le_total s t with hst | hts
  · exact Or.inl (ha.2 ⟨hs, hst⟩)
  · exact Or.inr (hb.2 ⟨hs, hts⟩)

/-- Gap spans have equal endpoint images under a gap-preserving map. -/
theorem GapSpan.eq_image {K : Set L} {f : L → X} (hf : EqualGapEnds f K)
    {a b : L} (h : GapSpan K a b) (hab : a ≤ b) : f a = f b := by
  apply hf a h.1 b h.2.1 hab
  intro s hs has hsb
  rcases h.2.2 s hs with hsa | hbs
  · exact not_lt_of_ge hsa has
  · exact not_lt_of_ge hbs hsb

/-- Overlapping gap spans determine the same value. -/
theorem GapSpan.overlap {K : Set L} {f : L → X} (hf : EqualGapEnds f K)
    {a b c d t : L} (hab : GapSpan K a b) (hcd : GapSpan K c d)
    (hat : a ≤ t) (htb : t ≤ b) (hct : c ≤ t) (htd : t ≤ d) : f a = f c := by
  rcases le_total a c with hac | hca
  · rcases hab.2.2 c hcd.1 with hca | hbc
    · exact congrArg f (le_antisymm hac hca)
    · have hcb : c = b := le_antisymm (le_trans hct htb) hbc
      exact (hab.eq_image hf (le_trans hat htb)).trans (congrArg f hcb.symm)
  · rcases hcd.2.2 a hab.1 with hac | hda
    · exact congrArg f (le_antisymm hac hca)
    · have had : a = d := le_antisymm (le_trans hat htd) hda
      exact (congrArg f had).trans (hcd.eq_image hf (le_trans hct htd)).symm

/-- Triples consisting of gap endpoints and a point between them. -/
def gapTriples (K : Set L) : Set (L × L × L) :=
  {z | GapSpan K z.1 z.2.1 ∧ z.1 ≤ z.2.2 ∧ z.2.2 ≤ z.2.1}

/-- The gap triples of a closed domain form a closed set. -/
theorem isClosed_gapTriples [TopologicalSpace L] [OrderClosedTopology L]
    {K : Set L} (hK : IsClosed K) : IsClosed (gapTriples K) := by
  have hspan : IsClosed {z : L × L × L | GapSpan K z.1 z.2.1} := by
    unfold GapSpan
    simp only [ofPred_and, ofPred_forall]
    refine (hK.preimage continuous_fst).inter
      ((hK.preimage continuous_snd.fst).inter ?_)
    exact isClosed_biInter (fun s _ ↦
      (isClosed_le continuous_const continuous_fst).union
        (isClosed_le continuous_snd.fst continuous_const))
  exact hspan.inter ((isClosed_le continuous_fst continuous_snd.snd).inter
    (isClosed_le continuous_snd.snd continuous_snd.fst))

/-- A continuous gap-preserving map extends constantly across every gap. -/
theorem exists_continuous_gap_extension [TopologicalSpace L] [OrderTopology L]
    [CompactSpace L] [OrderBot L] [OrderTop L] [TopologicalSpace X]
    {K : Set L} (hK : IsClosed K) (hbot : ⊥ ∈ K) (htop : ⊤ ∈ K)
    {f : L → X} (hf : Continuous f) (hgap : EqualGapEnds f K) :
    ∃ g : L → X, Continuous g ∧ (∀ t ∈ K, g t = f t) ∧
      range g ⊆ f '' K ∧
      ∀ a b t, GapSpan K a b → a ≤ t → t ≤ b → g t = f a := by
  classical
  choose a b hspan hat htb using exists_gapSpan hK.isCompact hbot htop
  let g : L → X := fun t ↦ f (a t)
  have hvalue (u v t : L) (huv : GapSpan K u v) (hut : u ≤ t) (htv : t ≤ v) :
      g t = f u := (hspan t).overlap hgap huv (hat t) (htb t) hut htv
  let D := gapTriples K
  let : CompactSpace D := isCompact_iff_compactSpace.mp (isClosed_gapTriples hK).isCompact
  let π : D → L := fun z ↦ z.val.2.2
  have hπ : Continuous π := continuous_subtypeVal.snd.snd
  have hsurj : Function.Surjective π := by
    intro t
    exact ⟨⟨(a t, b t, t), hspan t, hat t, htb t⟩, rfl⟩
  have hquot := IsQuotientMap.of_surjective_continuous hsurj hπ
  have hg : Continuous g := by
    apply hquot.continuous_iff.mpr
    have he : g ∘ π = fun z : D ↦ f z.val.1 := by
      funext z
      exact hvalue z.val.1 z.val.2.1 z.val.2.2 z.property.1
        z.property.2.1 z.property.2.2
    rw [he]
    exact hf.comp continuous_subtypeVal.fst
  refine ⟨g, hg, ?_, ?_, hvalue⟩
  · intro t ht
    exact hvalue t t t ⟨ht, ht, fun s _ ↦ le_total s t⟩ le_rfl le_rfl
  · rintro _ ⟨t, rfl⟩
    exact ⟨a t, (hspan t).1, rfl⟩

/-- Extending a reduced domain across its gaps gives a map with interval fibres. -/
theorem gap_extension_interval_fibres [TopologicalSpace L] [OrderClosedTopology L]
    [OrderBot L] [OrderTop L] {K : Set L} (hK : IsCompact K)
    (hbot : ⊥ ∈ K) (htop : ⊤ ∈ K) {f g : L → X}
    (hred : ∀ a ∈ K, ∀ b ∈ K, a ≤ b → f a = f b →
      ∀ t ∈ K, a < t → t < b → False)
    (hvalue : ∀ a b t, GapSpan K a b → a ≤ t → t ≤ b → g t = f a)
    {s r t : L} (hsr : s ≤ r) (hrt : r ≤ t) (hst : g s = g t) : g r = g s := by
  obtain ⟨a, b, hab, has, hsb⟩ := exists_gapSpan hK hbot htop s
  obtain ⟨c, d, hcd, hct, htd⟩ := exists_gapSpan hK hbot htop t
  have hsa := hvalue a b s hab has hsb
  have htc := hvalue c d t hcd hct htd
  by_cases hrc : r ≤ c
  · have hac : a ≤ c := le_trans has (le_trans hsr hrc)
    have he : f a = f c := hsa.symm.trans (hst.trans htc)
    have hacgap : GapSpan K a c := by
      refine ⟨hab.1, hcd.1, ?_⟩
      intro z hz
      rcases le_or_gt z a with hza | haz
      · exact Or.inl hza
      · exact Or.inr (le_of_not_gt (fun hzc ↦ hred a hab.1 c hcd.1 hac he z hz haz hzc))
    exact (hvalue a c r hacgap (le_trans has hsr) hrc).trans hsa.symm
  · exact (hvalue c d r hcd (le_of_not_ge hrc) (le_trans hrt htd)).trans
      (htc.symm.trans hst.symm)

/-- A path in a Hausdorff space can be replaced by a path with interval fibres,
without changing its endpoints or leaving its image. -/
theorem path_with_interval_fibres [TopologicalSpace X] [T2Space X] {x y : X}
    (p : Path x y) :
    ∃ q : Path x y, range q ⊆ range p ∧
      ∀ s r t : unitInterval, s ≤ r → r ≤ t → q s = q t → q r = q s := by
  obtain ⟨K, hK, hbot, htop, hgap, hred⟩ := exists_reduced_domain p.continuous
  obtain ⟨g, hg, heq, hrange, hvalue⟩ :=
    exists_continuous_gap_extension hK hbot htop p.continuous hgap
  let q : Path x y :=
    { toFun := g
      continuous_toFun := hg
      source' := (heq 0 hbot).trans p.source
      target' := (heq 1 htop).trans p.target }
  refine ⟨q, hrange.trans (image_subset_range _ _), ?_⟩
  intro s r t hsr hrt hst
  exact gap_extension_interval_fibres hK.isCompact hbot htop hred hvalue hsr hrt hst

end TopologyByExample.PathLoopErasure

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PPointClosedConstruction
section _Consolidated_003

/-!
# A closed subspace making a non-P-point into a P-point

An omega-one recursion chooses disjoint clopen pieces converging towards a
distinguished point, while their union avoids a fixed open F-sigma closure.
The intersection of the two closures is exactly the distinguished point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X ι κ : Type*} [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X]

/-- Countable clopen unions have disjoint closures whenever they are disjoint. -/
theorem CountableSeparation.disjoint_clopen_union_closures [Countable ι] [Countable κ]
    (h : CountableSeparation X) (A : ι → Clopens X) (B : κ → Clopens X)
    (hd : Disjoint (⋃ i, (A i : Set X)) (⋃ j, (B j : Set X))) :
    Disjoint (closure (⋃ i, (A i : Set X))) (closure (⋃ j, (B j : Set X))) := by
  apply h.disjointOpenFsigmaClosures _ _ (isOpen_iUnion fun i ↦ (A i).isOpen)
    (isOpen_iUnion fun j ↦ (B j).isOpen) _ _ hd
  · rw [compl_iUnion]
    exact IsGδ.iInter_of_isOpen fun i ↦ (A i).isClopen.compl.isOpen
  · rw [compl_iUnion]
    exact IsGδ.iInter_of_isOpen fun j ↦ (B j).isClopen.compl.isOpen

namespace PPointClosedConstruction

variable {p : X} (A : ℕ → Clopens X) (C : OmegaOne → Clopens X)

/-- Every earlier piece avoids the fixed open F-sigma closure. -/
def Good {a : OmegaOne} (old : Iio a → Clopens X) : Prop :=
  ∀ b, Disjoint (old b : Set X) (closure (⋃ n, (A n : Set X)))

/-- The next nonempty piece avoids earlier pieces and respects all past neighborhoods. -/
def StepSpec (a : OmegaOne) (old : Iio a → Clopens X) (E : Clopens X) : Prop :=
  (E : Set X).Nonempty ∧ Disjoint (E : Set X) (closure (⋃ n, (A n : Set X))) ∧
    (E : Set X) ⊆ C a ∧
    ∀ b : Iio a, (E : Set X) ⊆ C b.val ∧ Disjoint (E : Set X) (old b : Set X)

/-- Nonempty G-delta interior and clopen separation give the actual next piece. -/
theorem exists_step (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) (a : OmegaOne) (old : Iio a → Clopens X) (hg : Good A old) :
    ∃ E, StepSpec A C a old E := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let U := ⋃ n, (A n : Set X)
  let P := ⋃ b : Iio a, (old b : Set X)
  have hd : Disjoint P U := by
    apply disjoint_iUnion_left.mpr
    intro b
    exact (hg b).mono_right subset_closure
  have hsep : Disjoint (closure P) (closure U) :=
    hS.disjoint_clopen_union_closures old A hd
  let H := (C a : Set X) ∩ (⋂ b : Iio a, (C b.val : Set X)) ∩ Uᶜ ∩ (closure P)ᶜ
  have hgd : IsGδ H := by
    apply IsGδ.inter _ isClosed_closure.isOpen_compl.isGδ
    apply IsGδ.inter
    · exact (C a).isOpen.isGδ.inter (IsGδ.iInter_of_isOpen fun b ↦ (C b.val).isOpen)
    · dsimp [U]
      rw [compl_iUnion]
      exact IsGδ.iInter_of_isOpen fun n ↦ (A n).isClopen.compl.isOpen
  have hpH : p ∈ H := by
    refine ⟨⟨⟨hC a, mem_iInter.mpr fun b ↦ hC b.val⟩, ?_⟩, ?_⟩
    · intro hm
      obtain ⟨n, hn⟩ := mem_iUnion.mp hm
      exact hpA n hn
    · exact fun h ↦ disjoint_left.mp hsep h hp
  obtain ⟨x, hx⟩ := (hG H hgd ⟨p, hpH⟩).nonempty
  obtain ⟨E, hE, hxE, hEH⟩ := exists_isClopen_mem_of_isOpen isOpen_interior hx
  have hsub : E ⊆ H := hEH.trans interior_subset
  have hUE : U ⊆ Eᶜ := fun y hyU hyE ↦ (hsub hyE).1.2 hyU
  have hclUE := closure_minimal hUE hE.compl.isClosed
  refine ⟨⟨E, hE⟩, ⟨x, hxE⟩, disjoint_left.mpr (fun _ hE hU ↦ hclUE hU hE),
    fun _ h ↦ (hsub h).1.1.1, fun b ↦ ⟨?_, ?_⟩⟩
  · exact fun _ h ↦ mem_iInter.mp (hsub h).1.1.2 b
  · exact disjoint_left.mpr fun _ hE hb ↦
      (hsub hE).2 (subset_closure (mem_iUnion.mpr ⟨b, hb⟩))

/-- Choose the next piece for a valid history. -/
def next (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) (a : OmegaOne) (old : Iio a → Clopens X) : Clopens X := by
  classical
  exact if hg : Good A old then (exists_step A C hS hG hp hpA hC a old hg).choose else ⊥

/-- The chosen next piece satisfies its defining requirements for every valid history. -/
theorem next_spec (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) (a : OmegaOne) (old : Iio a → Clopens X) (hg : Good A old) :
    StepSpec A C a old (next A C hS hG hp hpA hC a old) := by
  simp only [next, dite_eq_left hg]
  exact (exists_step A C hS hG hp hpA hC a old hg).choose_spec

/-- The omega-one recursion of clopen pieces. -/
def pieces (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) : OmegaOne → Clopens X :=
  wellFounded_lt.fix fun a old ↦ next A C hS hG hp hpA hC a (fun b ↦ old b.val b.property)

/-- Induction proves the full specification of every constructed piece. -/
theorem pieces_spec (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) (a : OmegaOne) :
    StepSpec A C a (fun b : Iio a ↦ pieces A C hS hG hp hpA hC b.val)
      (pieces A C hS hG hp hpA hC a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h a ih =>
    have hg : Good A (fun b : Iio a ↦ pieces A C hS hG hp hpA hC b.val) :=
      fun b ↦ (ih b.val b.property).2.1
    conv_rhs => rw [pieces, WellFounded.fix_eq]
    exact next_spec A C hS hG hp hpA hC a _ hg

/-- The pieces are pairwise disjoint. -/
theorem pieces_pairwise (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) :
    Pairwise fun a b ↦ Disjoint (pieces A C hS hG hp hpA hC a : Set X)
      (pieces A C hS hG hp hpA hC b : Set X) := by
  intro a b hab
  rcases lt_or_gt_of_ne hab with h | h
  · exact ((pieces_spec A C hS hG hp hpA hC b).2.2.2 ⟨a, h⟩).2.symm
  · exact ((pieces_spec A C hS hG hp hpA hC a).2.2.2 ⟨b, h⟩).2

end PPointClosedConstruction
end TopologyByExample.ClopenPatterns

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PPointClosedUnion
section _Consolidated_004

/-!
# The closure of the constructed clopen pieces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns.PPointClosedConstruction

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X]
    (A : ℕ → Clopens X) (C : OmegaOne → Clopens X)
    (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X) {p : X}
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a)

/-- Every later piece lies in each earlier prescribed neighborhood. -/
theorem pieces_subset_neighborhood {a b : OmegaOne} (hab : a ≤ b) :
    (pieces A C hS hG hp hpA hC b : Set X) ⊆ C a := by
  rcases hab.eq_or_lt with rfl | hab
  · exact (pieces_spec A C hS hG hp hpA hC _).2.2.1
  · exact ((pieces_spec A C hS hG hp hpA hC b).2.2.2 ⟨a, hab⟩).1

/-- Exhaustion of the point's clopen neighborhoods puts it in the closure of the pieces. -/
theorem mem_closure_pieces (hCov : ∀ U : Clopens X, p ∈ U → ∃ a, C a = U) :
    p ∈ closure (⋃ a, (pieces A C hS hG hp hpA hC a : Set X)) := by
  apply mem_closure_iff.mpr
  intro O hO hpO
  obtain ⟨D, hD, hpD, hDO⟩ := exists_isClopen_mem_of_isOpen hO hpO
  obtain ⟨a, ha⟩ := hCov ⟨D, hD⟩ hpD
  obtain ⟨x, hx⟩ := (pieces_spec A C hS hG hp hpA hC a).1
  have hxD : x ∈ D := by
    have := (pieces_spec A C hS hG hp hpA hC a).2.2.1 hx
    simpa only [ha, Clopens.coe_mk] using this
  exact ⟨x, hDO hxD, mem_iUnion.mpr ⟨a, hx⟩⟩

/-- The closure of the pieces meets the fixed open F-sigma closure only at the
chosen point. -/
theorem closure_pieces_intersection [T1Space X]
    (hCov : ∀ U : Clopens X, p ∈ U → ∃ a, C a = U) :
    closure (⋃ a, (pieces A C hS hG hp hpA hC a : Set X)) ∩
      closure (⋃ n, (A n : Set X)) = {p} := by
  ext y
  constructor
  · rintro ⟨hyE, hyA⟩
    by_contra hne
    obtain ⟨D, hD, hpD, hDy⟩ := exists_isClopen_mem_of_isOpen
      (isClosed_singleton (x := y)).isOpen_compl (Ne.symm hne)
    obtain ⟨m, hm⟩ := hCov ⟨D, hD⟩ hpD
    have hyC : y ∉ C m := by
      intro hy
      rw [hm] at hy
      exact hDy hy rfl
    let : Countable (Iio m) := (OmegaOne.countable_Iio m).to_subtype
    let E := pieces A C hS hG hp hpA hC
    let initial := ⋃ b : Iio m, (E b.val : Set X)
    have hiD : Disjoint initial (⋃ n, (A n : Set X)) := by
      apply disjoint_iUnion_left.mpr
      intro b
      exact ((pieces_spec A C hS hG hp hpA hC b.val).2.1).mono_right subset_closure
    have hiCl : Disjoint (closure initial) (closure (⋃ n, (A n : Set X))) :=
      hS.disjoint_clopen_union_closures (fun b : Iio m ↦ E b.val) A hiD
    have hsub : (⋃ a, (E a : Set X)) ⊆ closure initial ∪ (C m : Set X) := by
      intro x hx
      obtain ⟨a, ha⟩ := mem_iUnion.mp hx
      by_cases ham : a < m
      · exact Or.inl (subset_closure (mem_iUnion.mpr ⟨⟨a, ham⟩, ha⟩))
      · exact Or.inr (pieces_subset_neighborhood A C hS hG hp hpA hC (le_of_not_gt ham) ha)
    have hcl := closure_minimal hsub (isClosed_closure.union (C m).isClosed)
    rcases hcl hyE with hy | hy
    · exact disjoint_left.mp hiCl hy hyA
    · exact hyC hy
  · rintro rfl
    exact ⟨mem_closure_pieces A C hS hG hp hpA hC hCov, hp⟩

/-- The chosen point becomes a P-point in the closure of the clopen pieces. -/
theorem isPPoint_in_closure [T2Space X]
    (hCov : ∀ U : Clopens X, p ∈ U → ∃ a, C a = U) :
    SpecialPoints.IsPPoint
      (⟨p, mem_closure_pieces A C hS hG hp hpA hC hCov⟩ :
        closure (⋃ a, (pieces A C hS hG hp hpA hC a : Set X))) :=
  hS.isPPoint_of_intersection A isClosed_closure _ hp
    (closure_pieces_intersection A C hS hG hp hpA hC hCov)

end TopologyByExample.ClopenPatterns.PPointClosedConstruction

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.ClosedPPointCopies
section _Consolidated_005

/-!
# Closed copies of the remainder through a prescribed point

Under CH, every point of N* belongs to a closed copy of N* in which it is a
P-point. The copy is the remainder of the constructed omega-one family of
selected points, not the larger closure of all its clopen pieces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.StoneCechRemainder
open ClopenPatterns

/-- A non-P-point lies in a closed remainder copy where it becomes a P-point. -/
theorem exists_closed_pPoint_copy_of_not_pPoint (hCH : continuum.{0} = aleph 1)
    (p : StoneCechRemainder) (hpn : ¬SpecialPoints.IsPPoint p) :
    ∃ K : Set StoneCechRemainder, IsClosed K ∧ Nonempty (K ≃ₜ StoneCechRemainder) ∧
      ∃ hpK : p ∈ K, SpecialPoints.IsPPoint (⟨p, hpK⟩ : K) := by
  classical
  obtain ⟨A, hpA, hpnA⟩ := exists_clopen_sequence_of_not_pPoint hpn
  obtain ⟨C, hpC, hCov⟩ := exists_clopen_nhds_enumeration_of_ch hCH weightAtMost_continuum p
  let E := PPointClosedConstruction.pieces A C
    countableSeparation infiniteGdeltaInterior hpA hpnA hpC
  have hspec (a) := PPointClosedConstruction.pieces_spec A C
    countableSeparation infiniteGdeltaInterior hpA hpnA hpC a
  let f (a : OmegaOne) : StoneCechRemainder := (hspec a).1.choose
  have hf (a) : f a ∈ E a := (hspec a).1.choose_spec
  have hpair : Pairwise fun a b ↦ Disjoint (E a : Set StoneCechRemainder) (E b) :=
    PPointClosedConstruction.pieces_pairwise A C
      countableSeparation infiniteGdeltaInterior hpA hpnA hpC
  have htail (a b : OmegaOne) (hab : a ≤ b) : f b ∈ C a :=
    PPointClosedConstruction.pieces_subset_neighborhood A C
      countableSeparation infiniteGdeltaInterior hpA hpnA hpC hab (hf b)
  let K := closure (range f) \ range f
  let Y := closure (⋃ a, (E a : Set StoneCechRemainder))
  have hpcl : p ∈ closure (range f) := by
    apply mem_closure_iff.mpr
    intro O hO hpO
    obtain ⟨D, hD, hpD, hDO⟩ := exists_isClopen_mem_of_isOpen hO hpO
    obtain ⟨a, ha⟩ := hCov ⟨D, hD⟩ hpD
    have hfD : f a ∈ D := by
      have hm := htail a a le_rfl
      rw [ha] at hm
      exact hm
    exact ⟨f a, hDO hfD, mem_range_self a⟩
  have hpnf : p ∉ range f := by
    rintro ⟨a, ha⟩
    exact disjoint_left.mp (hspec a).2.1 (hf a) (ha.symm ▸ hpA)
  have hpK : p ∈ K := ⟨hpcl, hpnf⟩
  let pK : K := ⟨p, hpK⟩
  have hKY : K ⊆ Y := by
    apply (sdiff_subset : K ⊆ closure (range f)).trans
    apply closure_mono
    rintro _ ⟨a, rfl⟩
    exact mem_iUnion.mpr ⟨a, hf a⟩
  have hpY : p ∈ Y := hKY hpK
  have hpYP : SpecialPoints.IsPPoint (⟨p, hpY⟩ : Y) :=
    PPointClosedConstruction.isPPoint_in_closure A C
      countableSeparation infiniteGdeltaInterior hpA hpnA hpC hCov
  have hpKP : SpecialPoints.IsPPoint pK :=
    hpYP.of_isInducing (IsEmbedding.inclusion hKY).isInducing
  have hKclosed : IsClosed K := isClosed_separated_remainder f E hf hpair
  let : CompactSpace K := isCompact_iff_compactSpace.mp hKclosed.isCompact
  let : Nonempty K := ⟨pK⟩
  have hKS : CountableSeparation K := countableSeparation.closed hKclosed
  have hKG : InfiniteGdeltaInterior K :=
    infiniteGdeltaInterior_ordinal_remainder countableSeparation f E hf hpair C pK hCov htail hpKP
  have hKw : WeightAtMost K continuum :=
    weightAtMost_continuum.of_isInducing IsInducing.subtypeVal
  have hhomeo : Nonempty (K ≃ₜ StoneCechRemainder) :=
    nonempty_homeomorph_of_ch hCH hKS hKG countableSeparation infiniteGdeltaInterior
      hKw weightAtMost_continuum
  exact ⟨K, hKclosed, hhomeo, hpK, hpKP⟩

/-- Under CH every remainder point belongs to a closed copy of the remainder
in which it is a P-point. -/
theorem exists_closed_pPoint_copy (hCH : continuum.{0} = aleph 1) (p : StoneCechRemainder) :
    ∃ K : Set StoneCechRemainder, IsClosed K ∧ Nonempty (K ≃ₜ StoneCechRemainder) ∧
      ∃ hpK : p ∈ K, SpecialPoints.IsPPoint (⟨p, hpK⟩ : K) := by
  by_cases hp : SpecialPoints.IsPPoint p
  · exact ⟨univ, isClosed_univ, ⟨Homeomorph.Set.univ _⟩, mem_univ _,
      hp.of_isInducing IsInducing.subtypeVal⟩
  · exact exists_closed_pPoint_copy_of_not_pPoint hCH p hp

end TopologyByExample.StoneCechRemainder

end

end _Consolidated_005
