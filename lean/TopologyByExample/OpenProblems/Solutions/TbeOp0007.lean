/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Solutions.CpIntervalSquare.Matching
public import Mathlib.Analysis.Real.Cardinality

/-!
# The interval and the square have nonhomeomorphic pointwise function spaces

A continuous section would give a countable family of compact matchings between the square
and the interval. By Baire's theorem one matching projects onto a relatively open subset
containing a smaller square. The matching would embed that square in the interval. To see
why this fails, consider the disjoint horizontal intervals in the square. Under an injection
each image would contain a different rational in its interior.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0007

open CpIntervalSquare CpTheoryAndFunctionSpaces

private abbrev Y := I × I

private theorem uncountable_interval : ¬ Countable I := fun h ↦
  (by norm_num : ¬ (1 : ℝ) ≤ 0) (Cardinal.Real.Icc_countable_iff.mp (Set.countable_coe_iff.mp h))

/-- Each horizontal interval is either contained in a fiber, or hits a rational in
the interior of its image. Countably many rationals cannot accommodate uncountably
many slices with countable fibers. -/
private theorem exists_uncountable_fiber (q : I × I → ℝ) (hq : Continuous q) :
    ∃ z : ℝ, ¬ (q ⁻¹' {z}).Countable := by
  classical
  by_contra! hc
  have slice (t : I) : ∃ a b : I, q (a, t) < q (b, t) := by
    by_contra! he
    have hmap : Set.MapsTo (fun x : I ↦ (x, t)) univ (q ⁻¹' {q (0, t)}) :=
      fun x _ ↦ le_antisymm (he 0 x) (he x 0)
    have hcount := hmap.countable_of_injOn (fun _ _ _ _ h ↦ congrArg Prod.fst h) (hc _)
    exact uncountable_interval (Set.countable_univ_iff.mp hcount)
  have hr (t : I) : ∃ r : ℚ, ∃ x : I, q (x, t) = (r : ℝ) := by
    obtain ⟨a, b, hab⟩ := slice t
    obtain ⟨r, har, hrb⟩ := exists_rat_btwn hab
    refine ⟨r, ?_⟩
    exact intermediate_value_univ a b (hq.comp (continuous_id.prodMk continuous_const))
      ⟨har.le, hrb.le⟩
  choose r x h using hr
  apply uncountable_interval
  apply Set.Countable.of_preimage_singleton (f := r)
  intro a
  apply Set.MapsTo.countable_of_injOn (f := fun t : I ↦ (x t, t)) (t := q ⁻¹' {(a : ℝ)})
  · intro t ht
    change r t = a at ht
    exact (h t).trans (congrArg Rat.cast ht)
  · exact fun _ _ _ _ he ↦ congrArg Prod.snd he
  · exact hc _

/-- Any nonempty relatively open set in the unit square contains a closed embedded square. -/
private theorem square_in_open (U : Set (I × I)) (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ q : C(I × I, I × I), IsClosedEmbedding q ∧ range q ⊆ U := by
  obtain ⟨c, hc⟩ := hne
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hU c hc
  let s : I := ⟨min (δ / 2) (1 / 2), (lt_min (half_pos hδ) (by norm_num)).le,
    (min_le_right ..).trans (by norm_num)⟩
  have hs : 0 < s.val := lt_min (half_pos hδ) (by norm_num)
  have hd : s.val < δ := (min_le_left ..).trans_lt (half_lt_self hδ)
  let v (b z : I) := Set.Icc.convexComb b z s
  have cv (b : I) : Continuous (v b) := by
    apply Continuous.subtype_mk
    exact continuous_const.add (continuous_const.mul continuous_subtypeVal)
  let q : C(I × I, I × I) := ⟨fun z ↦ (v c.1 z.1, v c.2 z.2),
    ((cv _).comp continuous_fst).prodMk ((cv _).comp continuous_snd)⟩
  have inj (b : I) : Injective (v b) := by
    intro z w h
    have H := congrArg Subtype.val h
    change (1 - s.val) * b.val + s.val * z.val = (1 - s.val) * b.val + s.val * w.val at H
    exact Subtype.ext ((mul_left_cancel₀ hs.ne') (add_left_cancel H))
  refine ⟨q, q.continuous.isClosedEmbedding (fun _ _ h ↦
    Prod.ext (inj _ (congrArg Prod.fst h)) (inj _ (congrArg Prod.snd h))), ?_⟩
  have bound (b z : I) : dist (v b z) b < δ := by
    change |(1 - s.val) * b.val + s.val * z.val - b.val| < δ
    rw [show (1 - s.val) * b.val + s.val * z.val - b.val = s.val * (z.val - b.val) by ring,
      abs_mul, abs_of_pos hs]
    exact (mul_le_of_le_one_right hs.le (abs_le.mpr
      ⟨by linarith [b.prop.2, z.prop.1], by linarith [z.prop.2, b.prop.1]⟩)).trans_lt hd
  rintro _ ⟨z, rfl⟩
  exact hball (show max (dist (v c.1 z.1) c.1) (dist (v c.2 z.2) c.2) < δ from
    max_lt (bound _ _) (bound _ _))

/-- A countable collection of compact correspondences from the square to the
interval, single-valued in both directions, misses a point. -/
private theorem not_cover {J : Type} [Countable J] (R : J → Set (Y × I)) (cl : ∀ j, IsClosed (R j))
    (one : ∀ j y x z, (y, x) ∈ R j → (y, z) ∈ R j → x = z)
    (back : ∀ j x y z, (y, x) ∈ R j → (z, x) ∈ R j → y = z)
    (cover : ∀ y, ∃ j x, (y, x) ∈ R j) : False := by
  let K (j) := Prod.fst '' R j
  have hK (j) : IsClosed (K j) := isClosedMap_fst_of_compactSpace _ (cl j)
  have all : ⋃ j, K j = univ := eq_univ_of_forall (fun y ↦ by
    obtain ⟨j, x, h⟩ := cover y
    exact mem_iUnion.mpr ⟨j, ⟨y, x⟩, h, rfl⟩)
  obtain ⟨j, hi⟩ := nonempty_interior_of_iUnion_of_closed hK all
  obtain ⟨e, he, sub⟩ := square_in_open _ isOpen_interior hi
  have choose_x (y : Y) : ∃ x, (e y, x) ∈ R j := by
    obtain ⟨⟨u, x⟩, hx, hu⟩ := interior_subset (sub (mem_range_self y))
    exact ⟨x, hu ▸ hx⟩
  choose f hf using choose_x
  have cont : Continuous f := by
    apply continuous_of_isClosed_graph
    convert (cl j).preimage
      ((e.continuous.comp (continuous_fst (X := Y) (Y := I))).prodMk continuous_snd) using 1
    ext z
    change f z.1 = z.2 ↔ (e z.1, z.2) ∈ R j
    exact ⟨fun h ↦ h ▸ hf _, one _ _ _ _ (hf _)⟩
  obtain ⟨r, hr⟩ := exists_uncountable_fiber (fun y ↦ (f y).val) (continuous_subtypeVal.comp cont)
  have inj : Injective f := by
    intro y z h
    apply he.injective
    exact back j (f z) _ _ (h ▸ hf y) (hf z)
  exact hr ((countable_singleton r).preimage (Subtype.val_injective.comp inj))

/-- The pointwise function space of the square cannot be the image of a continuous map
from the interval function space admitting a continuous right inverse. -/
theorem no_continuous_section (H : CpSpace I → CpSpace (I × I)) (hH : Continuous H)
    (G : CpSpace (I × I) → CpSpace I) (hG : Continuous G) (hs : RightInverse G H) : False := by
  obtain ⟨R, cl, one, back, cover⟩ := closed_matching_cover H hH G hG hs
  exact not_cover R cl one back cover

/-- The pointwise function spaces of the interval and the square are not homeomorphic. -/
theorem disproved : ¬ CpIntervalHomeoCpSquare := by
  rintro ⟨e⟩
  exact no_continuous_section e e.continuous e.symm e.symm.continuous e.apply_symm_apply

end TopologyByExample.OpenProblems.Solutions.TbeOp0007
