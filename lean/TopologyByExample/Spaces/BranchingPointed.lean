/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin013
public import Mathlib.Topology.Homotopy.Basic
public import Mathlib.Topology.Homotopy.Contractible

/-!
# Pointed contractions of the complete branching tree

To move from a point to its common initial segment with another point, cap
each coordinate at the larger of the other coordinate and a decreasing threshold.
The threshold on an edge of length `r` is `2 * (r - t)`. While an edge is active,
every shorter address still has its original value. Thus if any coordinate has
changed, the resulting point lies on the edge with the shortest changed address.
The thresholds are uniformly Lipschitz in time for the supremum norm.

At the final time the coordinates are the pairwise minima. Interchanging the
two arguments gives the same endpoint, so reversing the second motion completes
the contraction. Equal arguments stay fixed during both motions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

open Set unitInterval

namespace TopologyByExample.OpenProblems.Solutions.BranchingTree

private def cap (t : I) (x y : Space) (w : Word) : ℝ :=
  min (x.val w) (max (y.val w) (2 * (scale w - t)))

private theorem cap_nonneg (t : I) (x y : Space) (w : Word) : 0 ≤ cap t x y w :=
  le_min (bounds x w).1 (le_max_of_le_left (bounds y w).1)

private theorem cap_le (t : I) (x y : Space) (w : Word) : cap t x y w ≤ x.val w :=
  min_le_left _ _

private theorem active_of_cap {t : I} {x y : Space} {w : Word} (hw : cap t x y w ≠ 0) :
    x.val w ≠ 0 :=
  ((lt_of_le_of_ne (cap_nonneg t x y w) hw.symm).trans_le (cap_le t x y w)).ne'

private theorem prefix_of_cap {t : I} {x y : Space} {w j : Word} (hw : cap t x y w ≠ 0)
    (hj : j.length < w.length) : cap t x y j = x.val j := by
  have hp := lt_of_le_of_ne (cap_nonneg t x y w) hw.symm
  have hm : 0 < max (y.val w) (2 * (scale w - t)) := hp.trans_le (min_le_right _ _)
  apply min_eq_left
  rcases lt_max_iff.mp hm with hy | ht
  · have hjw : j ≠ w := fun h ↦ hj.ne (congrArg List.length h)
    apply le_max_of_le_left
    rw [low_match x (active_of_cap hw) hj.le, low_match y hy.ne' hj.le,
      edge_other _ _ hjw, edge_other _ _ hjw]
  · have hs : scale w ≤ scale j * (1 / 2) := by
      unfold scale
      rw [← pow_succ]
      exact pow_le_pow_of_le_one (by norm_num) (by norm_num) hj
    exact le_max_of_le_right ((bounds x j).2.trans (by linarith))

private def capped (t : I) (x y : Space) : E :=
  ⟨cap t x y, memℓp_infty ⟨1, by
    rintro _ ⟨w, rfl⟩
    change |cap t x y w| ≤ 1
    rw [abs_of_nonneg (cap_nonneg ..)]
    exact (cap_le ..).trans ((bounds x w).2.trans (scale_le_one w))⟩⟩

private theorem capped_mem (t : I) (x y : Space) : capped t x y ∈ closure skeleton := by
  classical
  by_cases h : ∃ n, ∃ w : Word, w.length = n ∧ cap t x y w ≠ x.val w
  · obtain ⟨w, hn, hw⟩ := Nat.find_spec h
    have hx : x.val w ≠ 0 := fun he ↦ hw (le_antisymm (cap_le ..)
      (he.le.trans (cap_nonneg ..)))
    let s : I := ⟨cap t x y w / scale w, div_nonneg (cap_nonneg ..) (scale_pos _).le,
      (div_le_one (scale_pos _)).mpr ((cap_le ..).trans (bounds x w).2)⟩
    refine subset_closure (mem_iUnion.mpr ⟨w, s, ?_⟩)
    ext j
    change edge w s j = cap t x y j
    by_cases hjw : j = w
    · subst j
      rw [edge_self]
      exact mul_div_cancel₀ _ (scale_pos _).ne'
    rcases lt_or_ge j.length w.length with hj | hj
    · have he : cap t x y j = x.val j := by
        by_contra hne
        exact Nat.find_min h (hj.trans_eq hn) ⟨j, rfl, hne⟩
      rw [he, low_match x hx hj.le, edge_other _ _ hjw, edge_other _ _ hjw]
    rw [edge_coord_zero _ hj hjw]
    by_contra hne
    rcases hj.eq_or_lt with he | hlt
    · exact active_of_cap (Ne.symm hne) ((low_match x hx he.ge).trans (edge_coord_zero _ hj hjw))
    · exact hw (prefix_of_cap (Ne.symm hne) hlt)
  · have he : capped t x y = x.val := by
      ext w
      exact by_contra fun hne ↦ h ⟨w.length, w, rfl, hne⟩
    exact he.symm ▸ x.property

private def slide (t : I) (x y : Space) : Space := ⟨capped t x y, capped_mem t x y⟩

private theorem coord_dist (x y : Space) (w : Word) : |x.val w - y.val w| ≤ dist x y := by
  rw [Subtype.dist_eq, dist_eq_norm]
  exact lp.norm_apply_le_norm (by simp) (x.val - y.val) w

private theorem continuous_slide :
    Continuous (fun p : I × Space × Space ↦ slide p.1 p.2.1 p.2.2) := by
  refine (LipschitzWith.of_dist_le_mul (K := 2) ?_).continuous
  rintro ⟨s, x, y⟩ ⟨t, u, v⟩
  let d := max (dist s t) (max (dist x u) (dist y v))
  have hd : 0 ≤ d := le_trans dist_nonneg (le_max_left _ _)
  have hd' : d ≤ 2 * d := by linarith
  rw [Subtype.dist_eq, dist_eq_norm]
  simp only [NNReal.coe_ofNat, Prod.dist_eq]
  refine lp.norm_le_of_forall_le (mul_nonneg zero_le_two hd) fun w ↦ ?_
  change |cap s x y w - cap t u v w| ≤ 2 * d
  unfold cap
  refine (abs_min_sub_min_le_max ..).trans (max_le ?_ ((abs_max_sub_max_le_max ..).trans
    (max_le ?_ ?_)))
  · exact (coord_dist x u w).trans ((le_max_of_le_right (le_max_left ..)).trans hd')
  · exact (coord_dist y v w).trans ((le_max_of_le_right (le_max_right ..)).trans hd')
  · rw [← mul_sub, sub_sub_sub_cancel_left, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2),
      abs_sub_comm, ← Real.dist_eq]
    exact mul_le_mul_of_nonneg_left (le_max_left (dist s t) _) zero_le_two

private theorem slide_zero (x y : Space) : slide 0 x y = x := by
  ext w
  change cap 0 x y w = x.val w
  refine min_eq_left (le_max_of_le_right ((bounds x w).2.trans ?_))
  change scale w ≤ 2 * (scale w - 0)
  linarith [scale_pos w]

private theorem slide_one (x y : Space) (w : Word) :
    (slide 1 x y).val w = min (x.val w) (y.val w) := by
  change min (x.val w) (max (y.val w) (2 * (scale w - 1))) = _
  rw [max_eq_left (le_trans (by linarith [scale_le_one w] : 2 * (scale w - 1) ≤ 0)
    (bounds y w).1)]

private theorem slide_self (t : I) (x : Space) : slide t x x = x := by
  ext w
  change cap t x x w = x.val w
  exact min_eq_left (le_max_left ..)

/-- The complete branching tree contracts to any chosen point while fixing it throughout. -/
public theorem homotopicRel_const (a : Space) :
    (ContinuousMap.id Space).HomotopicRel (ContinuousMap.const Space a) {a} := by
  let m : C(Space, Space) :=
    ⟨fun x ↦ slide 1 x a, continuous_slide.comp
      (continuous_const.prodMk (continuous_id.prodMk continuous_const))⟩
  have h₁ : (ContinuousMap.id Space).HomotopicRel m {a} := by
    refine ⟨{ toFun := fun p ↦ slide p.1 p.2 a
              continuous_toFun := continuous_slide.comp
                (continuous_fst.prodMk (continuous_snd.prodMk continuous_const))
              map_zero_left := fun x ↦ slide_zero x a
              map_one_left := fun _ ↦ rfl
              prop' := ?_ }⟩
    rintro t x (rfl : x = a)
    exact slide_self t x
  have h₂ : (ContinuousMap.const Space a).HomotopicRel m {a} := by
    refine ⟨{ toFun := fun p ↦ slide p.1 a p.2
              continuous_toFun := continuous_slide.comp
                (continuous_fst.prodMk (continuous_const.prodMk continuous_snd))
              map_zero_left := fun x ↦ slide_zero a x
              map_one_left := ?_
              prop' := ?_ }⟩
    · intro x
      change slide 1 a x = slide 1 x a
      ext w
      rw [slide_one, slide_one, min_comm]
    · rintro t x (rfl : x = a)
      exact slide_self t x
  exact h₁.trans h₂.symm

/-- Contract the tree to the origin on its root edge. -/
public theorem contractible : ContractibleSpace Space :=
  (contractible_iff_id_nullhomotopic _).mpr
    ⟨point [] 0, (homotopicRel_const (point [] 0)).homotopic⟩

end TopologyByExample.OpenProblems.Solutions.BranchingTree
