/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TripleCells
import Mathlib.Tactic

/-!
# An irreducible cell

Let `X` be a dendrite, and let `J j` be disjoint arcs through `m` points `x j` which are not
vertices of simple triods. The cell of all sets with at most three points in the arc `J j` and one
point in every other arc is irreducible (`isIrr_triCell`): the sets with exactly three points in
`J j` form a connected dense open part of the cell, and by the invariance of domain the
intersection with any other cell is open and closed in this part near the centre.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Metric TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X] {m n : ℕ}

/-- The points of the arcs which belong to a set near the centre have small parameters. -/
public theorem IsArcSystem.eventually_small {J : Fin m → ℝ → X} {x : Fin m → X}
    (h : IsArcSystem J x) {A : SymmetricProductSpace X n} (hA : pts A = range x) {ε : ℝ}
    (hε : 0 < ε) : ∀ᶠ B in 𝓝 A, ∀ j t, J j t ∈ pts B → |t| < ε := by
  obtain ⟨U, hU, hJU, hd⟩ := h.sep
  choose N hN hNo hxN using fun j ↦ _root_.mem_nhds_iff.1 ((h.arc j).near ε hε)
  have h1 : pts A ⊆ ⋃ j, N j ∩ U j := by
    rw [hA]
    rintro _ ⟨j, rfl⟩
    exact mem_iUnion.2 ⟨j, hxN j, (h.arc j).zero ▸ hJU j 0⟩
  filter_upwards [(isOpen_subset (isOpen_iUnion fun j ↦ (hNo j).inter (hU j))).mem_nhds h1]
    with B hB j t ht
  obtain ⟨i, hi, hiU⟩ := mem_iUnion.1 (hB ht)
  have hij : i = j := by
    by_contra hij
    exact disjoint_left.1 (hd i j hij) hiU (hJU j t)
  subst hij
  exact hN i hi t rfl

/-- The sets near the centre which lie in the union of the arcs meet each arc. -/
public theorem IsArcSystem.eventually_meets {J : Fin m → ℝ → X} {x : Fin m → X}
    (h : IsArcSystem J x) {A : SymmetricProductSpace X n} (hA : pts A = range x) :
    ∀ᶠ B in 𝓝 A, pts B ⊆ ⋃ j, range (J j) → ∀ j, ∃ t, J j t ∈ pts B := by
  obtain ⟨U, hU, hJU, hd⟩ := h.sep
  have h1 : ∀ j, ∀ᶠ B in 𝓝 A, (pts B ∩ U j).Nonempty := fun j ↦
    (isOpen_meets (hU j)).mem_nhds ⟨x j, hA ▸ mem_range_self j, (h.arc j).zero ▸ hJU j 0⟩
  filter_upwards [eventually_all.2 h1] with B hB hBJ j
  obtain ⟨y, hy, hyU⟩ := hB j
  obtain ⟨i, t, rfl⟩ := mem_iUnion.1 (hBJ hy)
  have hij : i = j := by
    by_contra hij
    exact disjoint_left.1 (hd i j hij) (hJU i t) hyU
  exact ⟨t, hij ▸ hy⟩

/-- The points of the cell with three different points in the chosen arc. -/
def triPart (m : ℕ) (r : ℝ) : Set (Fin (m + 2) → ℝ) :=
  {z | ‖z‖ < r ∧ ¬ (z 1 = 0 ∧ 0 ≤ z 0)}

theorem isPreconnected_triPart {r : ℝ} (hr : 0 < r) : IsPreconnected (triPart m r) := by
  let w : Fin (m + 2) → ℝ := Pi.single 0 (-(r / 2))
  have hw0 : w 0 = -(r / 2) := Pi.single_eq_same ..
  have hw1 : w 1 = 0 := Pi.single_eq_of_ne (by simp) _
  have hwn : ‖w‖ < r := by
    rw [Pi.norm_single, Real.norm_eq_abs, abs_neg, abs_of_pos (half_pos hr)]
    linarith
  have h1 : StarConvex ℝ w (triPart m r) := by
    rintro y ⟨hy, hy'⟩ a b ha hb hab
    refine ⟨?_, ?_⟩
    · have h2 := (convex_ball (0 : Fin (m + 2) → ℝ) r) (mem_ball_zero_iff.2 hwn)
        (mem_ball_zero_iff.2 hy) ha hb hab
      exact mem_ball_zero_iff.1 h2
    · rintro ⟨h2, h3⟩
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hw0, hw1, mul_zero, zero_add] at h2 h3
      rcases mul_eq_zero.1 h2 with h4 | h4
      · have h5 : a = 1 := by linarith
        rw [h4, h5] at h3
        linarith
      · have h5 : y 0 < 0 := lt_of_not_ge fun h5 ↦ hy' ⟨h4, h5⟩
        have h6 : a * (r / 2) ≥ 0 := by positivity
        have h7 : b * y 0 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hb h5.le
        have h8 : a = 0 := by
          by_contra h9
          have : 0 < a := lt_of_le_of_ne ha (Ne.symm h9)
          have : 0 < a * (r / 2) := by positivity
          linarith
        have h9 : b = 1 := by linarith
        rw [h8, h9] at h3
        linarith
  exact (h1.isPathConnected ⟨hwn, fun h ↦ by rw [hw0] at h; linarith [h.2]⟩).isConnected.2

theorem frequently_triPart {r : ℝ} {z : Fin (m + 2) → ℝ} (hz : ‖z‖ < r) :
    ∃ᶠ w in 𝓝 z, w ∈ triPart m r := by
  have h1 : Tendsto (fun t : ℝ ↦ Function.update z 1 (z 1 + t)) (𝓝[>] 0) (𝓝 z) := by
    have h2 : Continuous fun t : ℝ ↦ Function.update z 1 (z 1 + t) :=
      continuous_const.update 1 (by fun_prop)
    have h3 := h2.tendsto 0
    rw [add_zero, Function.update_eq_self] at h3
    exact h3.mono_left nhdsWithin_le_nhds
  refine h1.frequently (Eventually.frequently ?_)
  have h3 : ∀ᶠ t : ℝ in 𝓝[>] 0, z 1 + t ≠ 0 := by
    rcases lt_or_ge (z 1) 0 with h4 | h4
    · filter_upwards [nhdsWithin_le_nhds (Iio_mem_nhds (neg_pos.2 h4))] with t ht
      have : t < -z 1 := ht
      linarith
    · filter_upwards [self_mem_nhdsWithin] with t ht
      have : 0 < t := ht
      linarith
  filter_upwards [h3, h1.eventually ((isOpen_lt continuous_norm continuous_const).mem_nhds hz)]
    with t ht ht'
  exact ⟨ht', fun h ↦ ht (by rw [← h.1, Function.update_self])⟩

/-- Near a set with three points in the arc `J j` all sets in the union of the arcs belong to the
cell. -/
theorem eventually_exists_triCell [T2Space X] {J : Fin m → ℝ → X} {x : Fin m → X}
    (h : IsArcSystem J x) (j : Fin m) {z : Fin (m + 2) → ℝ} (hz : ¬ (z 1 = 0 ∧ 0 ≤ z 0)) :
    ∀ᶠ B in 𝓝 (triCell J j z), pts B ⊆ ⋃ j, range (J j) → ∃ a b c, J j a ∈ pts B ∧
      J j b ∈ pts B ∧ J j c ∈ pts B ∧ a ≠ b ∧ b ≠ c ∧ a ≠ c := by
  obtain ⟨U, hU, hJU, hd⟩ := h.sep
  obtain ⟨h1, h2⟩ := mid_mem_Ioo hz
  let u := z j.succ.succ
  let v : Fin 3 → ℝ := ![u, u + mid (z 0) (z 1), u + (|z 0| + |z 1|)]
  have hv : Function.Injective v := by
    intro i k hik
    fin_cases i <;> fin_cases k <;> simp [v] at hik ⊢ <;> linarith
  have hvp : ∀ i, J j (v i) ∈ pts (triCell J j z) := by
    intro i
    rw [triCell, pts_triple]
    refine mem_iUnion.2 ⟨j, v i, ?_, rfl⟩
    rw [tripleSet, ite_eq_left rfl]
    fin_cases i <;> simp [v, u]
  obtain ⟨O, hO, hOd⟩ := (finite_range fun i ↦ J j (v i)).t2_separation
  have h3 : ∀ i, ∀ᶠ B in 𝓝 (triCell J j z), (pts B ∩ (O (J j (v i)) ∩ U j)).Nonempty := fun i ↦
    (isOpen_meets ((hO _).2.inter (hU j))).mem_nhds ⟨_, hvp i, (hO _).1, hJU j _⟩
  filter_upwards [eventually_all.2 h3] with B hB hBJ
  have h4 : ∀ i, ∃ t, J j t ∈ pts B ∧ J j t ∈ O (J j (v i)) := fun i ↦ by
    obtain ⟨y, hy, hyO, hyU⟩ := hB i
    obtain ⟨k, t, rfl⟩ := mem_iUnion.1 (hBJ hy)
    have hkj : k = j := by
      by_contra hkj
      exact disjoint_left.1 (hd k j hkj) (hJU k t) hyU
    subst hkj
    exact ⟨t, hy, hyO⟩
  choose t ht htO using h4
  have h5 : ∀ i k, i ≠ k → t i ≠ t k := fun i k hik h6 ↦ by
    have h7 : J j (v i) ≠ J j (v k) := fun h8 ↦ hik (hv ((h.arc j).inj h8))
    exact disjoint_left.1 (hOd (mem_range_self i) (mem_range_self k) h7) (htO i) (h6 ▸ htO k)
  exact ⟨t 0, t 1, t 2, ht 0, ht 1, ht 2, h5 0 1 (by decide), h5 1 2 (by decide),
    h5 0 2 (by decide)⟩

/-- A shifted cell. -/
theorem IsCell.shift {F : Type} [TopologicalSpace F] {f : (Fin n → ℝ) → F} {p : F}
    (h : IsCell f p) (z : Fin n → ℝ) : IsCell (fun w ↦ f (z + w)) (f z) :=
  ⟨h.continuous.comp (continuous_const.add continuous_id),
    fun _ _ hvw ↦ add_left_cancel (h.inj hvw), by rw [add_zero]⟩

/-- The cell of the sets with at most three points in one arc is irreducible. -/
public theorem isIrr_triCell [T2Space X] (hX : DendriteSpace X) {J : Fin m → ℝ → X} {x : Fin m → X}
    (h : IsArcSystem J x) (hxv : ∀ j, ¬ IsVertex (x j)) (j : Fin m)
    {A : SymmetricProductSpace X (m + 2)} (hA : pts A = range x) : IsIrr (triCell J j) A := by
  have := hX.1
  have := hX.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric (SymmetricProductSpace X (m + 2))
  have hf := isCell_triCell h j hA
  refine ⟨hf, fun g hg ↦ ?_⟩
  let f := triCell J j
  obtain ⟨δ, hδ, hgJ⟩ := Metric.eventually_nhds_iff_ball.1
    (eventually_subset_arcs hX hg hA.symm hxv h.arc)
  have h1 : ∀ᶠ z in 𝓝 0, (∀ᶠ B in 𝓝 (f z), (∀ j t, J j t ∈ pts B → |t| < 1 / 8) ∧
      (pts B ⊆ ⋃ j, range (J j) → ∀ j, ∃ t, J j t ∈ pts B)) ∧
      ∀ w ∈ closedBall 0 1, g w = f z → w ∈ ball 0 (min δ 1) := by
    have h2 : Tendsto f (𝓝 0) (𝓝 A) := by
      have := hf.continuous.tendsto 0
      rwa [hf.zero] at this
    exact h2.eventually ((((h.eventually_small hA (by norm_num : (0 : ℝ) < 1 / 8)).and
      (h.eventually_meets hA)).eventually_nhds).and
        (hg.eventually_mem (ball_mem_nhds 0 (lt_min hδ one_pos))))
  obtain ⟨r', hr', h2⟩ := Metric.eventually_nhds_iff_ball.1 h1
  let r := min r' (1 / 2)
  have hr : 0 < r := lt_min hr' (by norm_num)
  have hr2 : r ≤ 1 / 2 := min_le_right _ _
  have hball : ∀ z : Fin (m + 2) → ℝ, ‖z‖ < r → z ∈ ball 0 r' := fun z hz ↦
    mem_ball_zero_iff.2 (hz.trans_le (min_le_left _ _))
  -- the intersection is open
  have hopen : ∀ z ∈ triPart m r, f z ∈ body g → ∀ᶠ w in 𝓝 z, f w ∈ body g := by
    rintro z ⟨hz, hz'⟩ ⟨w, hw, hwz⟩
    obtain ⟨h3, h4⟩ := h2 z (hball z hz)
    have hw' := mem_ball_zero_iff.1 (h4 w hw hwz)
    have h5 : IsCell (fun v ↦ g (w + v)) (f z) := hwz ▸ hg.shift w
    have h6 : Tendsto (fun v ↦ g (w + v)) (𝓝 0) (𝓝 (f z)) := by
      have := h5.continuous.tendsto 0
      rwa [h5.zero] at this
    have h7 : ∀ᶠ v in 𝓝 (0 : Fin (m + 2) → ℝ), ‖w + v‖ < min δ 1 := by
      refine (isOpen_lt (continuous_const.add continuous_id).norm continuous_const).mem_nhds ?_
      change ‖w + 0‖ < _
      rwa [add_zero]
    have h8 : ∀ᶠ v in 𝓝 0, g (w + v) ∈ body fun v ↦ f (z + v) := by
      filter_upwards [h7, h6.eventually h3, h6.eventually (eventually_exists_triCell h j hz')]
        with v hv hv1 hv2
      have h9 := hgJ (w + v) (mem_ball_zero_iff.2 (hv.trans_le (min_le_left _ _)))
      obtain ⟨a, b, c, ha, hb, hc, hab, hbc, hac⟩ := hv2 h9
      obtain ⟨y, hy, hyn⟩ := exists_triCell h j (hv1.2 h9) hv1.1 ha hb hc hab hbc hac
      refine ⟨y - z, mem_closedBall_zero_iff.2 ((norm_sub_le _ _).trans (by linarith)), ?_⟩
      dsimp only
      rw [add_sub_cancel]
      exact hy
    have h9 := h5.eventually_mem_image (hf.shift z) h8 (V := {v | ‖w + v‖ < min δ 1}) h7
    have h10 : Tendsto (fun v ↦ v - z) (𝓝 z) (𝓝 0) := tendsto_sub_nhds_zero_iff.2 tendsto_id
    filter_upwards [h10.eventually h9] with v hv
    obtain ⟨y, hy, hyv⟩ := hv
    rw [add_sub_cancel] at hyv
    exact ⟨w + y, mem_closedBall_zero_iff.2 ((lt_of_lt_of_le hy (min_le_right _ _)).le), hyv⟩
  have hgc := (isCompact_body hg.continuous).isClosed
  have hzball : ∀ᶠ z : Fin (m + 2) → ℝ in 𝓝 0, ‖z‖ < r := by
    filter_upwards [ball_mem_nhds (0 : Fin (m + 2) → ℝ) hr] with z hz
    exact mem_ball_zero_iff.1 hz
  by_cases hall : ∀ z ∈ triPart m r, f z ∈ body g
  · refine Or.inl (hzball.mono fun z hz ↦ ?_)
    exact (hgc.preimage hf.continuous).mem_of_frequently_of_tendsto
      ((frequently_triPart hz).mono hall) tendsto_id
  · refine Or.inr (hzball.mono fun z hz ↦ (frequently_triPart hz).mono fun w hw hwg ↦ hall ?_)
    push Not at hall
    obtain ⟨v, hv, hvg⟩ := hall
    exfalso
    obtain ⟨y, hy, hy1, hy2⟩ := isPreconnected_triPart hr {z | ∀ᶠ w in 𝓝 z, f w ∈ body g}
      {z | f z ∉ body g} isOpen_setOfPred_eventually_nhds
      (hgc.isOpen_compl.preimage hf.continuous) (fun z hz ↦ by
        by_cases h3 : f z ∈ body g
        · exact Or.inl (hopen z hz h3)
        · exact Or.inr h3) ⟨w, hw, hopen w hw hwg⟩ ⟨v, hv, hvg⟩
    exact hy2 hy1.self_of_nhds

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
