/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitTorusMaps

/-!
# The action on the leaves

A continuous map from the split torus to itself carries the leaf of height `t` to the leaf of height
`l * t + c` for constants `l` and `c`. If it carries the upper side of the origin to the upper side
of a point, then `l` is not negative.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SplitTorus

variable {α : ℝ} {f : Pt α → Pt α}

theorem same_leaf (hf : Continuous f) (i : Bool) {t t' s : ℝ} (h : up t = up t' + vec α s) :
    ∃ r, f (pt α (up t) i) = pt α ((f (pt α (up t') i)).1 + vec α r) (f (pt α (up t') i)).2 := by
  obtain ⟨θ, -, -, h1⟩ := exists_leaf_map hf (up t') i
  exact ⟨θ s, by rw [h, h1]⟩

theorem small_interval (hα : Irrational α) (hα' : |α| ≤ 1) (hf : Continuous f) :
    ∃ t₂ δ : ℝ, 0 < δ ∧ ∀ t, |t - t₂| < δ →
      ‖(f (pt α (up t) true)).1 - (f (pt α (up t₂) true)).1‖ ≤ 3 / 100 ∧
      ∃ j, |j| ≤ 2 / 100 ∧ (f (pt α (up t) false)).1 = (f (pt α (up t) true)).1 + vec α j := by
  obtain ⟨Z, hZ⟩ := exists_good hα' (continuous_proj.comp hf) (ε := 1 / 100) (by norm_num)
  obtain ⟨a, b, hab, h1⟩ := exists_interval hα Z
  have h2 (t : ℝ) (ht : t ∈ Ioo a b) : ∃ j, |j| ≤ 2 / 100 ∧
      (f (pt α (up t) false)).1 = (f (pt α (up t) true)).1 + vec α j := by
    obtain ⟨d, hd, h3⟩ := h1 t ht
    obtain ⟨j, h4, h5⟩ := displacement hα hα' hf (up t) hd
    exact ⟨j, by linarith [h5 (1 / 100) (by norm_num) (by norm_num) Z hZ h3], h4⟩
  obtain ⟨t₂, ht₂⟩ := exists_between hab
  obtain ⟨δ, hδ, h3⟩ := side_limit hf t₂ true (ε := 1 / 100) (by norm_num)
  obtain ⟨δ', hδ', h4⟩ := side_limit hf t₂ false (ε := 1 / 100) (by norm_num)
  refine ⟨t₂, min (min δ δ') (min (t₂ - a) (b - t₂)), lt_min (lt_min hδ hδ')
    (lt_min (by linarith [ht₂.1]) (by linarith [ht₂.2])), fun t ht ↦ ⟨?_, h2 t ?_⟩⟩
  · have h5 : |t - t₂| < δ := ht.trans_le ((min_le_left _ _).trans (min_le_left _ _))
    have h6 : |t - t₂| < δ' := ht.trans_le ((min_le_left _ _).trans (min_le_right _ _))
    rcases lt_trichotomy t t₂ with h | rfl | h
    · obtain ⟨j, hj, h7⟩ := h2 t₂ ht₂
      rw [abs_of_neg (by linarith)] at h6
      have h8 := (h4 (t₂ - t) (by linarith) (by linarith)).1
      rw [sg, neg_one_mul, neg_sub, add_sub_cancel, h7, ← sub_sub] at h8
      have h9 := norm_le_norm_add_norm_sub' ((f (pt α (up t) true)).1 -
        (f (pt α (up t₂) true)).1) (vec α j)
      linarith [norm_vec_le hα' j]
    · rw [sub_self, norm_zero]
      norm_num
    · rw [abs_of_pos (by linarith)] at h5
      have h8 := (h3 (t - t₂) (by linarith) (by linarith)).1
      rw [sg, one_mul, add_sub_cancel] at h8
      linarith
  · have h5 := abs_lt.mp (ht.trans_le ((min_le_right _ _).trans (min_le_left _ _)))
    have h6 := abs_lt.mp (ht.trans_le ((min_le_right _ _).trans (min_le_right _ _)))
    exact ⟨by linarith, by linarith⟩

/-- The vertical coordinate of the image is continuous on a short interval. -/
theorem exists_coordinate (hα : Irrational α) (hα' : |α| ≤ 1) (hf : Continuous f) :
    ∃ t₂ δ : ℝ, 0 < δ ∧ ∃ τ : ℝ → ℝ, ContinuousOn τ (Ioo (t₂ - δ) (t₂ + δ)) ∧
      (∀ t ∈ Ioo (t₂ - δ) (t₂ + δ), ∃ r, |r| ≤ 3 / 100 ∧ |τ t| ≤ 6 / 100 ∧
        (f (pt α (up t) true)).1 - (f (pt α (up t₂) true)).1 = vec α r + up (τ t)) ∧
      ∀ t ∈ Ioo (t₂ - δ) (t₂ + δ), (f (pt α (up t) true)).2 = true →
        ∃ δ' > 0, ∀ x, 0 < x → x < δ' → τ t ≤ τ (t + x) := by
  obtain ⟨t₂, δ, hδ, h1⟩ := small_interval hα hα' hf
  choose s τ hs hτ hsτ using fun t ↦ exists_combination hα'
    ((f (pt α (up t) true)).1 - (f (pt α (up t₂) true)).1)
  have hI {t : ℝ} (ht : t ∈ Ioo (t₂ - δ) (t₂ + δ)) : |t - t₂| < δ :=
    abs_lt.mpr ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hs' {t : ℝ} (ht : t ∈ Ioo (t₂ - δ) (t₂ + δ)) : |s t| ≤ 3 / 100 :=
    (hs t).trans (h1 t (hI ht)).1
  have hτ' {t : ℝ} (ht : t ∈ Ioo (t₂ - δ) (t₂ + δ)) : |τ t| ≤ 6 / 100 := by
    linarith [hτ t, (h1 t (hI ht)).1]
  refine ⟨t₂, δ, hδ, τ, ?_, fun t ht ↦ ⟨s t, hs' ht, hτ' ht, hsτ t⟩, fun t ht h2 ↦ ?_⟩
  · intro t ht
    refine ContinuousAt.continuousWithinAt (Metric.continuousAt_iff.mpr fun ε hε ↦ ?_)
    have hε' : 0 < min (ε / 3) (1 / 100) := lt_min (by linarith) (by norm_num)
    have he1 := min_le_left (ε / 3) (1 / 100)
    have he2 := min_le_right (ε / 3) (1 / 100)
    obtain ⟨a, ha, h3⟩ := side_limit hf t true hε'
    obtain ⟨b, hb, h4⟩ := side_limit hf t false hε'
    refine ⟨min (min a b) (min (t - (t₂ - δ)) (t₂ + δ - t)), lt_min (lt_min ha hb)
      (lt_min (by linarith [ht.1]) (by linarith [ht.2])), fun t' ht' ↦ ?_⟩
    rw [Real.dist_eq] at ht' ⊢
    have h5 : |t' - t| < a := ht'.trans_le ((min_le_left _ _).trans (min_le_left _ _))
    have h6 : |t' - t| < b := ht'.trans_le ((min_le_left _ _).trans (min_le_right _ _))
    have h7 := abs_lt.mp (ht'.trans_le ((min_le_right _ _).trans (min_le_left _ _)))
    have h8 := abs_lt.mp (ht'.trans_le ((min_le_right _ _).trans (min_le_right _ _)))
    have ht2 : t' ∈ Ioo (t₂ - δ) (t₂ + δ) := ⟨by linarith, by linarith⟩
    rcases lt_trichotomy t' t with h | rfl | h
    · rw [abs_of_neg (by linarith)] at h6
      have h9 := (h4 (t - t') (by linarith) (by linarith)).1
      rw [sg, neg_one_mul, neg_sub, add_sub_cancel] at h9
      obtain ⟨x, y, hx, hy, h10⟩ := exists_combination hα'
        ((f (pt α (up t') true)).1 - (f (pt α (up t) false)).1)
      obtain ⟨j, hj, h11⟩ := (h1 t (hI ht)).2
      have h12 := increment (hsτ t) (hsτ t') (x := x + j) (y := y) (by
        rw [h11] at h10
        rw [map_add]
        calc _ = ((f (pt α (up t') true)).1 - ((f (pt α (up t) true)).1 + vec α j)) +
              ((f (pt α (up t) true)).1 - (f (pt α (up t₂) true)).1) + vec α j := by abel
          _ = _ := by
            rw [h10]
            abel) (by
          linarith [hs' ht, hs' ht2, hτ' ht, hτ' ht2, abs_add_le x j])
      rw [h12]
      linarith
    · rwa [sub_self, abs_zero]
    · rw [abs_of_pos (by linarith)] at h5
      have h9 := (h3 (t' - t) (by linarith) (by linarith)).1
      rw [sg, one_mul, add_sub_cancel] at h9
      obtain ⟨x, y, hx, hy, h10⟩ := exists_combination hα'
        ((f (pt α (up t') true)).1 - (f (pt α (up t) true)).1)
      have h12 := increment (hsτ t) (hsτ t') (x := x) (y := y) (by
        calc _ = ((f (pt α (up t') true)).1 - (f (pt α (up t) true)).1) +
              ((f (pt α (up t) true)).1 - (f (pt α (up t₂) true)).1) := by abel
          _ = _ := by
            rw [h10]
            abel) (by
          linarith [hs' ht, hs' ht2, hτ' ht, hτ' ht2])
      rw [h12]
      linarith
  · obtain ⟨a, ha, h3⟩ := side_limit hf t true (ε := 1 / 100) (by norm_num)
    refine ⟨min a (t₂ + δ - t), lt_min ha (by linarith [ht.2]), fun x hx hx' ↦ ?_⟩
    have h4 : x < a := hx'.trans_le (min_le_left _ _)
    have h5 : x < t₂ + δ - t := hx'.trans_le (min_le_right _ _)
    have ht2 : t + x ∈ Ioo (t₂ - δ) (t₂ + δ) := ⟨by linarith [ht.1], by linarith⟩
    obtain ⟨x', y, hx', hy, hy', h6, -⟩ := (h3 x hx h4).2
    rw [h2, sg, one_mul, one_mul] at h6
    have h12 := increment (hsτ t) (hsτ (t + x)) (x := x') (y := y) (by
      rw [h6]
      abel) (by
        rw [abs_of_nonneg hy]
        linarith [hs' ht, hs' ht2, hτ' ht, hτ' ht2])
    linarith

theorem locally_affine (hα : Irrational α) (hα' : |α| ≤ 1) (hf : Continuous f) :
    ∃ t₂ u l c : ℝ, 0 < u ∧ ∀ t, |t - t₂| < u →
      (∃ r, (f (pt α (up t) true)).1 = up (l * t + c) + vec α r) ∧
      ((f (pt α (up t) true)).2 = true → 0 ≤ l) := by
  obtain ⟨t₂, δ, hδ, τ, h1, h2, h3⟩ := exists_coordinate hα hα' hf
  have hI {x : ℝ} (hx : |x| < δ) : t₂ + x ∈ Ioo (t₂ - δ) (t₂ + δ) := by
    have := abs_lt.mp hx
    exact ⟨by linarith, by linarith⟩
  have hJ {x : ℝ} (hx : x ∈ Ioo (-(δ / 2)) (δ / 2)) : |x| < δ / 2 := abs_lt.mpr hx
  have hτ {x : ℝ} : MapsTo (fun y ↦ t₂ + x + y) {y | |x + y| < δ} (Ioo (t₂ - δ) (t₂ + δ)) :=
    fun y hy ↦ by
      change t₂ + x + y ∈ _
      rw [add_assoc]
      exact hI hy
  -- the increments for heights are constant
  have h4 (x y : ℝ) (hx : |x| < δ / 2) (hy : |y| < δ / 2) (hyα : y ∈ heights α) :
      τ (t₂ + x + y) - τ (t₂ + x) = τ (t₂ + y) - τ t₂ := by
    have h5 := constant_of_countable (φ := fun x ↦ τ (t₂ + x + y) - τ (t₂ + x))
      (isPreconnected_Ioo (a := -(δ / 2)) (b := δ / 2)) ?_ (countable_heights (α := α)) ?_
      (abs_lt.mp hx) (show (0 : ℝ) ∈ _ from ⟨by linarith, by linarith⟩)
    · simpa using h5
    · refine (h1.comp (by fun_prop) fun x hx ↦ ?_).sub (h1.comp (by fun_prop) fun x hx ↦ ?_)
      · rw [add_assoc]
        exact hI (by linarith [abs_add_le x y, hJ hx])
      · exact hI (by linarith [hJ hx])
    · intro x hx
      have ha := hI (x := x) (by linarith [hJ hx])
      have hb : t₂ + x + y ∈ Ioo (t₂ - δ) (t₂ + δ) := by
        rw [add_assoc]
        exact hI (by linarith [abs_add_le x y, hJ hx])
      obtain ⟨r, -, -, hr⟩ := h2 _ ha
      obtain ⟨r', -, -, hr'⟩ := h2 _ hb
      obtain ⟨s, hs⟩ := up_of_mem hyα
      obtain ⟨k, hk⟩ := same_leaf hf true (t := t₂ + x + y) (t' := t₂ + x) (s := s)
        (by rw [map_add, hs])
      refine mem_of_up (α := α) (s := r + k - r') ?_
      rw [hk] at hr'
      change (f (pt α (up (t₂ + x)) true)).1 + vec α k - _ = _ at hr'
      rw [map_sub, map_sub, map_add, eq_sub_iff_add_eq, sub_add_eq_add_sub, sub_eq_iff_eq_add,
        add_comm (up _) (vec α r'), ← hr', add_right_comm, ← hr]
      abel
  have h5 (x y : ℝ) (hx : |x| < δ / 2) (hy : |y| < δ / 2) :
      τ (t₂ + x + y) = τ (t₂ + x) + (τ (t₂ + y) - τ t₂) := by
    have h6 : EqOn (fun y ↦ τ (t₂ + x + y)) (fun y ↦ τ (t₂ + x) + (τ (t₂ + y) - τ t₂))
        (Ioo (-(δ / 2)) (δ / 2) ∩ heights α) := fun y hy ↦ by
      have := h4 x y hx (hJ hy.1) hy.2
      change _ = _ + _
      linarith
    refine h6.of_subset_closure ?_ ?_ inter_subset_left
      ((dense_heights hα).open_subset_closure_inter isOpen_Ioo) (abs_lt.mp hy)
    · refine h1.comp (by fun_prop) fun y hy ↦ hτ ?_
      change |x + y| < δ
      linarith [abs_add_le x y, hJ hy]
    · refine continuousOn_const.add ((h1.comp (by fun_prop) fun y hy ↦ ?_).sub continuousOn_const)
      exact hI (by linarith [hJ hy])
  obtain ⟨l, hl⟩ := linear_of_additive (A := fun x ↦ τ (t₂ + x) - τ t₂) (half_pos hδ)
    ((h1.comp (by fun_prop) fun y hy ↦ hI (by linarith [hJ hy])).sub continuousOn_const)
    fun x y hx hy _ ↦ by
      have := h5 x y hx hy
      rw [← add_assoc, this]
      ring
  have hl' (t : ℝ) (ht : |t - t₂| ≤ δ / 2 / 2) : τ t = τ t₂ + l * (t - t₂) := by
    have h6 : τ (t₂ + (t - t₂)) - τ t₂ = _ := hl (t - t₂) ht
    rw [add_sub_cancel] at h6
    linarith
  obtain ⟨r₀, c₀, -, -, h7⟩ := exists_combination hα' (f (pt α (up t₂) true)).1
  refine ⟨t₂, δ / 2 / 2, l, c₀ + τ t₂ - l * t₂, by linarith, fun t ht ↦ ?_⟩
  have ht' : t ∈ Ioo (t₂ - δ) (t₂ + δ) := by
    have := hI (x := t - t₂) (by linarith)
    rwa [add_sub_cancel] at this
  refine ⟨?_, fun h ↦ ?_⟩
  · obtain ⟨r, -, -, hr⟩ := h2 t ht'
    refine ⟨r₀ + r, ?_⟩
    rw [sub_eq_iff_eq_add] at hr
    have h8 : l * t + (c₀ + τ t₂ - l * t₂) = c₀ + τ t := by
      rw [hl' t ht.le]
      ring
    rw [hr, h8, map_add, map_add]
    nth_rw 1 [h7]
    abel
  · obtain ⟨δ', hδ', h8⟩ := h3 t ht' h
    obtain ⟨x, hx, hx'⟩ := exists_between (lt_min hδ' (show 0 < δ / 2 / 2 - |t - t₂| by linarith))
    have h9 := h8 x hx (hx'.trans_le (min_le_left _ _))
    have h10 := hx'.trans_le (min_le_right _ _)
    rw [hl' t ht.le, hl' (t + x) (by
      have h11 : t + x - t₂ = t - t₂ + x := by ring
      rw [h11]
      linarith [abs_add_le (t - t₂) x, abs_of_pos hx])] at h9
    by_contra! hneg
    nlinarith [mul_neg_of_neg_of_pos hneg hx]

/-- Continuous maps act affinely on the leaves. -/
theorem affine (hα : Irrational α) (hα' : |α| ≤ 1) (hf : Continuous f) :
    ∃ l c : ℝ, (∀ t, ∃ r, (f (pt α (up t) true)).1 = up (l * t + c) + vec α r) ∧
      ((f (pt α (up 0) true)).2 = true → 0 ≤ l) := by
  obtain ⟨t₂, u, l, c, hu, h1⟩ := locally_affine hα hα' hf
  have hnear (t : ℝ) : ∃ y ∈ heights α, |t - y - t₂| < u := by
    obtain ⟨y, hy, hy'⟩ := (dense_heights hα).exists_dist_lt (t - t₂) hu
    refine ⟨y, hy, ?_⟩
    rw [Real.dist_eq] at hy'
    rwa [sub_right_comm]
  refine ⟨l, c, ?_, fun h ↦ ?_⟩
  · let D (t : ℝ) : T ⧸ (vec α).range :=
      QuotientAddGroup.mk ((f (pt α (up t) true)).1 - up (l * t + c))
    have h2 : IsLocallyConstant D := by
      refine (IsLocallyConstant.iff_exists_open _).mpr fun t₁ ↦ ?_
      obtain ⟨y, hy, hy'⟩ := hnear t₁
      obtain ⟨s, hs⟩ := up_of_mem hy
      have h3 (t : ℝ) (ht : |t - y - t₂| < u) : D t = QuotientAddGroup.mk (- up (l * y)) := by
        obtain ⟨r, hr⟩ := (h1 _ ht).1
        obtain ⟨k, hk⟩ := same_leaf hf true (t := t) (t' := t - y) (s := s)
          (by rw [← hs, ← map_add, sub_add_cancel])
        refine (QuotientAddGroup.eq).mpr ⟨- (r + k), ?_⟩
        rw [hk]
        change _ = - ((f (pt α (up (t - y)) true)).1 + vec α k - _) + _
        have h4 : l * (t - y) + c = l * t + c - l * y := by ring
        rw [hr, h4, map_sub, map_neg, map_add]
        abel
      refine ⟨{t | |t - y - t₂| < u}, isOpen_lt (by fun_prop) continuous_const, hy', fun t ht ↦ ?_⟩
      rw [h3 t ht, h3 t₁ hy']
    intro t
    have h3 : D t = D t₂ := h2.apply_eq_of_preconnectedSpace t t₂
    obtain ⟨r, hr⟩ := (h1 t₂ (by simpa)).1
    have h4 : D t₂ = 0 := (QuotientAddGroup.eq_zero_iff _).mpr ⟨r, by rw [hr, add_sub_cancel_left]⟩
    obtain ⟨r', hr'⟩ := (QuotientAddGroup.eq_zero_iff _).mp (h3.trans h4)
    exact ⟨r', by rw [hr', add_sub_cancel]⟩
  · obtain ⟨y, hy, hy'⟩ := hnear 0
    obtain ⟨s, hs⟩ := up_of_mem hy
    obtain ⟨k, hk⟩ := same_leaf hf true (t := 0 - y) (t' := 0) (s := -s)
      (by rw [map_sub, hs, map_neg, sub_eq_add_neg])
    refine (h1 _ hy').2 ?_
    rw [hk]
    exact h

end TopologyByExample.OpenProblems.Resolved.SplitTorus
