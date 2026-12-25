/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitTorusPaths
public import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# The two sides of a leaf are asymptotic

For a continuous map from the split torus to the torus, the values on the two sides of a point are
near each other unless the point lies on one of finitely many short segments of leaves. Therefore
the images of the two sides of a leaf under a continuous map from the split torus to itself are
asymptotic, and they lie over the same leaf of the torus. For all points of a suitable vertical
interval, the images of the two sides differ only by a short motion along the leaf.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SplitTorus

variable {α : ℝ}

theorem vec_eq_zero (hα : Irrational α) {s : ℝ} (h : vec α s = 0) : s = 0 := by
  obtain ⟨m, n, hm, hn⟩ := combination_eq_zero (α := α) (s := s) (t := 0)
    (by rw [h, map_zero, add_zero])
  by_cases hm0 : m = 0
  · rw [← hm, hm0, Int.cast_zero]
  · have h1 : ((m : ℚ) : ℝ) ≠ 0 := by exact_mod_cast hm0
    refine absurd ⟨(n : ℚ) / m, ?_⟩ hα
    push_cast at h1 ⊢
    field_simp
    linarith

theorem vec_injective (hα : Irrational α) {s t : ℝ} (h : vec α s = vec α t) : s = t :=
  sub_eq_zero.mp (vec_eq_zero hα (by rw [map_sub, h, sub_self]))

theorem norm_vec_le (hα : |α| ≤ 1) (s : ℝ) : ‖vec α s‖ ≤ |s| := by
  have h (x : ℝ) : ‖(x : UnitAddCircle)‖ ≤ |x| := by
    rw [UnitAddCircle.norm_eq]
    simpa using round_le x 0
  refine max_le (h s) ((h (α * s)).trans ?_)
  rw [abs_mul]
  exact mul_le_of_le_one_left (abs_nonneg _) hα

theorem abs_le_norm_vec {s : ℝ} (hs : |s| ≤ 1 / 2) : |s| ≤ ‖vec α s‖ := by
  refine le_trans ?_ (norm_fst_le (vec α s))
  change |s| ≤ ‖(s : UnitAddCircle)‖
  rw [(AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).mpr (by rwa [abs_one])]

/-- The segments around the points of `Z` contain all points at which the sides have values of
distance at least `ε`. -/
@[expose] def Good (g : Pt α → T) (ε : ℝ) (Z : Finset T) : Prop :=
  ∀ z, (∀ y ∈ Z, ∀ s, |s| < 1 → z ≠ y + vec α s) → ‖g (pt α z false) - g (pt α z true)‖ < ε

theorem exists_good (hα : |α| ≤ 1) {g : Pt α → T} (hg : Continuous g) {ε : ℝ} (hε : 0 < ε) :
    ∃ Z, Good g ε Z := by
  have h1 (z : T) (i : Bool) : ∃ δ > 0, ∀ p ∈ box α z i δ, dist (g p) (g (pt α z i)) < ε / 2 :=
    isOpen_iff.mp (Metric.isOpen_ball.preimage hg) z i (Metric.mem_ball_self (half_pos hε))
  choose e he he' using h1
  choose N hN hN' using fun z : T ↦ exists_nhds hα z
    (lt_min (lt_min (he z true) (he z false)) one_pos)
  obtain ⟨Z, -, hZ⟩ := isCompact_univ.elim_nhds_subcover N fun z _ ↦ hN z
  refine ⟨Z, fun z hz ↦ ?_⟩
  obtain ⟨y, hy, hyz⟩ := mem_iUnion₂.mp (hZ (mem_univ z))
  rcases hN' y z hyz with ⟨s, hs, h⟩ | ⟨i, h⟩
  · exact absurd h (hz y hy s (hs.trans_le (min_le_right _ _)))
  · have h2 (j) : dist (g (pt α z j)) (g (pt α y i)) < ε / 2 := by
      refine he' y i _ (box_mono ((min_le_left _ _).trans ?_) (h j))
      cases i
      · exact min_le_right _ _
      · exact min_le_left _ _
    rw [← dist_eq_norm]
    linarith [dist_triangle_right (g (pt α z false)) (g (pt α z true)) (g (pt α y i)),
      h2 true, h2 false]

/-- A leaf stays outside finitely many short segments eventually. -/
theorem exists_bound (hα : Irrational α) (Z : Finset T) (z : T) :
    ∃ M, ∀ y ∈ Z, ∀ s s', |s'| < 1 → z + vec α s = y + vec α s' → |s| ≤ M := by
  classical
  induction Z using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | insert y Z _ ih =>
    obtain ⟨M, hM⟩ := ih
    by_cases h : ∃ s s', |s'| < 1 ∧ z + vec α s = y + vec α s'
    · obtain ⟨s₀, s₀', h0, h1⟩ := h
      refine ⟨max M (|s₀| + 2), fun y' hy' s s' hs' h2 ↦ ?_⟩
      rcases Finset.mem_insert.mp hy' with rfl | hy'
      · have h3 : vec α (s - s₀) = vec α (s' - s₀') := by
          rw [map_sub, map_sub]
          calc vec α s - vec α s₀ = (z + vec α s) - (z + vec α s₀) := by abel
            _ = _ := by
              rw [h2, h1]
              abel
        have h4 := vec_injective hα h3
        refine le_max_of_le_right ?_
        have h5 : s = s₀ + (s' - s₀') := by linarith
        rw [h5]
        linarith [abs_add_le s₀ (s' - s₀'), abs_sub s' s₀']
      · exact le_max_of_le_left (hM y' hy' s s' hs' h2)
    · refine ⟨M, fun y' hy' s s' hs' h2 ↦ ?_⟩
      rcases Finset.mem_insert.mp hy' with rfl | hy'
      · exact absurd ⟨s, s', hs', h2⟩ h
      · exact hM y' hy' s s' hs' h2

/-! ### Motions along a leaf that stay near a point -/

theorem track_step {η : ℝ → ℝ} (hη : Continuous η) {e : T} {ε S : ℝ} (hε : 0 < ε) (hε' : ε ≤ 1 / 4)
    (h : ∀ s ≥ S, ‖e + vec α (η s)‖ < ε) (s : ℝ) (hs : S ≤ s) : |η s - η S| < 2 * ε := by
  by_contra! hcon
  have h1 : ContinuousOn (fun x ↦ |η x - η S|) (Icc S s) :=
    (continuous_abs.comp (hη.sub continuous_const)).continuousOn
  obtain ⟨x, hx, hx'⟩ := intermediate_value_Icc hs h1
    (show 2 * ε ∈ _ from ⟨by simp only [sub_self, abs_zero]; linarith, hcon⟩)
  have hx' : |η x - η S| = 2 * ε := hx'
  have h2 := abs_le_norm_vec (α := α) (s := η x - η S) (by linarith)
  have h3 : vec α (η x - η S) = (e + vec α (η x)) - (e + vec α (η S)) := by
    rw [map_sub]
    abel
  rw [h3] at h2
  linarith [norm_sub_le (e + vec α (η x)) (e + vec α (η S)), h x hx.1, h S le_rfl]

theorem track {η : ℝ → ℝ} (hη : Continuous η) {e : T}
    (h : ∀ ε > 0, ∃ S, ∀ s ≥ S, ‖e + vec α (η s)‖ < ε) :
    ∃ L, e + vec α L = 0 ∧ ∀ ε > 0, ε ≤ 1 / 4 → (∀ s ≥ 0, ‖e + vec α (η s)‖ < ε) →
      |L - η 0| ≤ 2 * ε := by
  have h1 : CauchySeq η := by
    refine Metric.cauchySeq_iff'.mpr fun ε hε ↦ ?_
    have hε' : 0 < min (ε / 2) (1 / 4) := lt_min (by linarith) (by norm_num)
    obtain ⟨S, hS⟩ := h _ hε'
    refine ⟨S, fun s hs ↦ ?_⟩
    rw [Real.dist_eq]
    linarith [track_step hη hε' (min_le_right _ _) hS s hs, min_le_left (ε / 2) (1 / 4)]
  obtain ⟨L, hL⟩ := cauchySeq_tendsto_of_complete h1
  refine ⟨L, ?_, fun ε hε hε' h2 ↦ ?_⟩
  · have h2 : Tendsto (fun s ↦ e + vec α (η s)) atTop (𝓝 (e + vec α L)) :=
      tendsto_const_nhds.add (((continuous_vec α).tendsto L).comp hL)
    refine tendsto_nhds_unique h2 (Metric.tendsto_atTop.mpr fun ε hε ↦ ?_)
    obtain ⟨S, hS⟩ := h ε hε
    exact ⟨S, fun s hs ↦ by rw [dist_zero_right]; exact hS s hs⟩
  · have h3 : Tendsto (fun s ↦ |η s - η 0|) atTop (𝓝 |L - η 0|) :=
      (hL.sub tendsto_const_nhds).abs
    refine le_of_tendsto h3 ((eventually_ge_atTop 0).mono fun s hs ↦ ?_)
    exact (track_step hη hε hε' h2 s hs).le

/-- The images of the two sides of a point lie over the same leaf. The displacement is small if one
half of the leaf avoids all segments on which the sides have distant images. -/
theorem displacement (hα : Irrational α) (hα' : |α| ≤ 1) {f : Pt α → Pt α} (hf : Continuous f)
    (z : T) {d : ℝ} (hd : |d| = 1) :
    ∃ j, (f (pt α z false)).1 = (f (pt α z true)).1 + vec α j ∧
      ∀ ε > 0, ε ≤ 1 / 4 → ∀ Z, Good (fun p ↦ (f p).1) ε Z →
        (∀ s ≥ 0, ∀ y ∈ Z, ∀ s', |s'| < 1 → z + vec α (d * s) ≠ y + vec α s') → |j| ≤ 2 * ε := by
  obtain ⟨θ, h1, h2, h3⟩ := exists_leaf_map hf z false
  obtain ⟨κ, h4, h5, h6⟩ := exists_leaf_map hf z true
  have hη : Continuous fun s ↦ θ (d * s) - κ (d * s) :=
    (h1.comp (continuous_const.mul continuous_id)).sub
      (h4.comp (continuous_const.mul continuous_id))
  have key (s : ℝ) : (f (pt α z false)).1 - (f (pt α z true)).1 +
      vec α (θ (d * s) - κ (d * s)) =
        (f (pt α (z + vec α (d * s)) false)).1 - (f (pt α (z + vec α (d * s)) true)).1 := by
    rw [h3, h6, map_sub]
    simp only [pt]
    abel
  obtain ⟨L, h7, h8⟩ := track hη (e := (f (pt α z false)).1 - (f (pt α z true)).1)
    fun ε hε ↦ by
      obtain ⟨Z, hZ⟩ := exists_good hα' (continuous_proj.comp hf) hε
      obtain ⟨M, hM⟩ := exists_bound hα Z z
      refine ⟨|M| + 1, fun s hs ↦ ?_⟩
      rw [key]
      refine hZ _ fun y hy s' hs' h ↦ ?_
      have h9 := hM y hy _ s' hs' h
      rw [abs_mul, hd, one_mul] at h9
      linarith [le_abs_self s, le_abs_self M]
  refine ⟨-L, ?_, fun ε hε hε' Z hZ h ↦ ?_⟩
  · rw [map_neg, ← sub_eq_iff_eq_add']
    exact eq_neg_of_add_eq_zero_left h7
  · have h9 := h8 ε hε hε' fun s hs ↦ by
      rw [key]
      exact hZ _ (h s hs)
    rw [mul_zero, h2, h5, sub_self, sub_zero] at h9
    rwa [abs_neg]

/-! ### An interval without large displacements -/

theorem finite_reps (a b : ℝ) (c : UnitAddCircle) :
    {r : ℝ | a ≤ r ∧ r ≤ b ∧ (r : UnitAddCircle) = c}.Finite := by
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective c
  refine ((Set.finite_Icc ⌈a - x⌉ ⌊b - x⌋).image fun n : ℤ ↦ x + n).subset ?_
  rintro r ⟨h1, h2, h3⟩
  have h4 : ((r - x : ℝ) : UnitAddCircle) = 0 := by
    rw [AddCircle.coe_sub]
    exact sub_eq_zero.mpr h3
  obtain ⟨n, hn⟩ := coe_eq_zero.mp h4
  exact ⟨n, ⟨Int.ceil_le.mpr (by linarith), Int.le_floor.mpr (by linarith)⟩, by
    change x + (n : ℝ) = r
    linarith⟩

theorem finite_between (hα : Irrational α) (y y' : T) :
    {r : ℝ | r < 1 ∧ (r : UnitAddCircle) = - y.1 ∧
      ∃ r' > -1, y + vec α r = y' + vec α r'}.Finite := by
  rcases Set.eq_empty_or_nonempty {r : ℝ | r < 1 ∧ (r : UnitAddCircle) = - y.1 ∧
      ∃ r' > -1, y + vec α r = y' + vec α r'} with h | ⟨r₀, -, -, r₀', -, h0⟩
  · rw [h]
    exact finite_empty
  · refine (finite_reps (r₀ - r₀' - 1) 1 (- y.1)).subset ?_
    rintro r ⟨h1, h2, r', h3, h4⟩
    have h5 : vec α (r - r') = vec α (r₀ - r₀') := by
      rw [map_sub, map_sub]
      calc vec α r - vec α r' = (y + vec α r) - (y' + vec α r') + (y' - y) := by abel
        _ = (y + vec α r₀) - (y' + vec α r₀') + (y' - y) := by rw [h4, h0, sub_self, sub_self]
        _ = _ := by abel
    have h6 := vec_injective hα h5
    exact ⟨by linarith, h1.le, h2⟩

/-- There is a vertical interval such that for each of its points, one half of the leaf avoids given
segments. -/
theorem exists_interval (hα : Irrational α) (Z : Finset T) :
    ∃ a b : ℝ, a < b ∧ ∀ t ∈ Ioo a b, ∃ d : ℝ, |d| = 1 ∧
      ∀ s ≥ 0, ∀ y ∈ Z, ∀ s', |s'| < 1 → up t + vec α (d * s) ≠ y + vec α s' := by
  let F : Set UnitAddCircle := ⋃ y ∈ Z, ⋃ y' ∈ Z, (fun r ↦ (y + vec α r).2) ''
    {r : ℝ | r < 1 ∧ (r : UnitAddCircle) = - y.1 ∧ ∃ r' > -1, y + vec α r = y' + vec α r'}
  have hF : F.Finite := Z.finite_toSet.biUnion fun y _ ↦ Z.finite_toSet.biUnion fun y' _ ↦
    (finite_between hα y y').image _
  have h1 : IsOpen (((↑) : ℝ → UnitAddCircle) ⁻¹' F)ᶜ :=
    (hF.isClosed.preimage (AddCircle.continuous_mk' 1)).isOpen_compl
  have h2 : (((↑) : ℝ → UnitAddCircle) ⁻¹' F).Countable := by
    rw [← biUnion_preimage_singleton]
    refine hF.countable.biUnion fun c _ ↦ ?_
    obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective c
    refine (countable_range fun n : ℤ ↦ x + n).mono fun r hr ↦ ?_
    have h4 : ((r - x : ℝ) : UnitAddCircle) = 0 := by
      rw [AddCircle.coe_sub]
      exact sub_eq_zero.mpr hr
    obtain ⟨n, hn⟩ := coe_eq_zero.mp h4
    exact ⟨n, by
      change x + (n : ℝ) = r
      linarith⟩
  obtain ⟨x, hx⟩ := (h2.dense_compl ℝ).nonempty
  obtain ⟨a, b, hab, h3⟩ := mem_nhds_iff_exists_Ioo_subset.mp (h1.mem_nhds hx)
  refine ⟨a, b, hab.1.trans hab.2, fun t ht ↦ ?_⟩
  by_contra! hcon
  obtain ⟨s, hs, y, hy, u, hu, h4⟩ := hcon 1 abs_one
  obtain ⟨s', hs', y', hy', u', hu', h5⟩ := hcon (-1) (by simp)
  refine h3 ht (mem_iUnion₂.mpr ⟨y, hy, mem_iUnion₂.mpr ⟨y', hy', u - s, ⟨?_, ?_, u' + s', ?_, ?_⟩,
    ?_⟩⟩)
  · linarith [(abs_lt.mp hu).2]
  · have h6 : up t = y + vec α (u - s) := by
      rw [map_sub, ← add_sub_assoc, ← h4, one_mul, add_sub_cancel_right]
    have h7 : (0 : UnitAddCircle) = y.1 + ((u - s : ℝ) : UnitAddCircle) := congrArg Prod.fst h6
    exact (neg_eq_of_add_eq_zero_right h7.symm).symm
  · linarith [(abs_lt.mp hu').1]
  · rw [map_sub, map_add, ← add_sub_assoc, ← add_assoc, ← h4, ← h5, one_mul, neg_one_mul, map_neg]
    abel
  · change (y + vec α (u - s)).2 = (up t).2
    rw [map_sub, ← add_sub_assoc, ← h4, one_mul, add_sub_cancel_right]

end TopologyByExample.OpenProblems.Resolved.SplitTorus
