/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeReduce
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Basic.Denumerable
import Mathlib.Tactic.LinearCombination
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Order.Compact

/-!
# The absorption property in the Hilbert cube

Let `Good p` be the set of points without end points as coordinates which tend to zero when `p`
tends to infinity. Let `h` be a homeomorphism of the Hilbert cube which respects the conditions
`Good p` and `Good p'` on a compact set `D`, and which does not change the coordinates in a set
`R`. Then `h` can be changed outside `D`, by as little as we like in the first coordinates and not
at all in the coordinates in `R`, to a continuous injective map which respects the conditions
everywhere.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CubeMatch

section Distance

private noncomputable def wdist (u v : Cube) : ℝ :=
  ∑' j : ℕ, (1 / 4) ^ (j + 1) * |(u j : ℝ) - v j|

private theorem abs_sub_le_two (s t : Seg) : |(s : ℝ) - t| ≤ 2 := by
  have h1 := s.property
  have h2 := t.property
  exact abs_le.2 ⟨by linarith [h1.1, h2.2], by linarith [h1.2, h2.1]⟩

private theorem summable_quarter : Summable fun j : ℕ ↦ (1 / 4 : ℝ) ^ (j + 1) :=
  (summable_nat_add_iff 1).2 (summable_geometric_of_lt_one (by norm_num) (by norm_num))

private theorem tsum_quarter : ∑' j : ℕ, (1 / 4 : ℝ) ^ (j + 1) = 1 / 3 := by
  simp only [pow_succ]
  rw [tsum_mul_right, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
  norm_num

private theorem term_le (u v : Cube) (j : ℕ) :
    (1 / 4 : ℝ) ^ (j + 1) * |(u j : ℝ) - v j| ≤ (1 / 4) ^ (j + 1) * 2 :=
  mul_le_mul_of_nonneg_left (abs_sub_le_two _ _) (by positivity)

private theorem summable_wdist (u v : Cube) :
    Summable fun j : ℕ ↦ (1 / 4 : ℝ) ^ (j + 1) * |(u j : ℝ) - v j| :=
  .of_nonneg_of_le (fun _ ↦ by positivity) (term_le u v) (summable_quarter.mul_right 2)

private theorem continuous_wdist : Continuous fun p : Cube × Cube ↦ wdist p.1 p.2 := by
  refine continuous_tsum (fun j ↦ ?_) (summable_quarter.mul_right 2) fun j p ↦ ?_
  · exact continuous_const.mul ((continuous_subtypeVal.comp ((continuous_apply j).comp
      continuous_fst)).sub (continuous_subtypeVal.comp ((continuous_apply j).comp
        continuous_snd))).abs
  · rw [Real.norm_of_nonneg (by positivity)]
    exact term_le _ _ j

private theorem wdist_nonneg (u v : Cube) : 0 ≤ wdist u v := tsum_nonneg fun _ ↦ by positivity

private theorem wdist_self (u : Cube) : wdist u u = 0 := by simp [wdist]

private theorem wdist_le (u v : Cube) : wdist u v ≤ 1 := by
  refine ((summable_wdist u v).tsum_le_tsum (term_le u v) (summable_quarter.mul_right 2)).trans ?_
  rw [tsum_mul_right, tsum_quarter]
  norm_num

private theorem eq_of_wdist {u v : Cube} (h : wdist u v = 0) : u = v := by
  have h1 := (hasSum_zero_iff_of_nonneg (f := fun j : ℕ ↦ (1 / 4 : ℝ) ^ (j + 1) *
    |(u j : ℝ) - v j|) fun _ ↦ by positivity).1
    (((summable_wdist u v).hasSum_iff).2 h)
  funext j
  have h2 := (mul_eq_zero.1 (congrFun h1 j)).resolve_left (by positivity)
  exact Subtype.ext (sub_eq_zero.1 (abs_eq_zero.1 h2))

/-- A continuous function which vanishes exactly on `D` and is small compared with the distance. -/
private theorem exists_radius (h : Cube ≃ₜ Cube) {D : Set Cube} (hD : IsCompact D)
    (hne : D.Nonempty) {ε : ℝ} (hε : 0 < ε) : ∃ r : Cube → ℝ, Continuous r ∧
      (∀ x, 0 ≤ r x ∧ r x ≤ ε ∧ r x ≤ 1 / 4) ∧ (∀ x, r x = 0 ↔ x ∈ D) ∧
      ∀ x, ∀ d ∈ D, 4 * r x ≤ wdist (h x) (h d) := by
  let ρ (x : Cube) : ℝ := sInf ((fun d ↦ wdist (h x) (h d)) '' D)
  have hρ : Continuous ρ := hD.continuous_sInf
    (continuous_wdist.comp ((h.continuous.comp continuous_fst).prodMk
      (h.continuous.comp continuous_snd)))
  have hbdd (x) : BddBelow ((fun d ↦ wdist (h x) (h d)) '' D) :=
    ⟨0, by rintro _ ⟨d, -, rfl⟩; exact wdist_nonneg _ _⟩
  have hle (x) (d) (hd : d ∈ D) : ρ x ≤ wdist (h x) (h d) := csInf_le (hbdd x) ⟨d, hd, rfl⟩
  have h0 (x) : 0 ≤ ρ x := le_csInf (hne.image _) (by rintro _ ⟨d, -, rfl⟩; exact wdist_nonneg _ _)
  have h1 (x) : ρ x = 0 ↔ x ∈ D := by
    constructor
    · intro hx
      have hc : Continuous fun d ↦ wdist (h x) (h d) :=
        continuous_wdist.comp (continuous_const.prodMk h.continuous)
      obtain ⟨d, hd, hd'⟩ := (hD.image hc).sInf_mem (hne.image _)
      rw [h.injective (eq_of_wdist (hd'.trans hx))]
      exact hd
    · exact fun hx ↦ le_antisymm ((hle x x hx).trans_eq (wdist_self _)) (h0 x)
  obtain ⟨d₀, hd₀⟩ := hne
  refine ⟨fun x ↦ min ε (ρ x / 4), continuous_const.min (hρ.div_const 4), fun x ↦
    ⟨le_min hε.le (by linarith [h0 x]), min_le_left _ _, (min_le_right _ _).trans ?_⟩,
    fun x ↦ ?_, fun x d hd ↦ ?_⟩
  · linarith [(hle x d₀ hd₀).trans (wdist_le _ _)]
  · rw [← h1 x]
    constructor
    · intro hx
      rcases min_choice ε (ρ x / 4) with h2 | h2
      · exact absurd (h2.symm.trans hx) hε.ne'
      · linarith [h2.symm.trans hx]
    · intro hx
      dsimp only
      rw [hx, zero_div, min_eq_right hε.le]
  · linarith [min_le_right ε (ρ x / 4), hle x d hd]

private theorem wdist_le_of {u v : Cube} {r : ℝ} (h : ∀ j, |(u j : ℝ) - v j| ≤ 3 * 2 ^ j * r) :
    wdist u v ≤ 3 / 2 * r := by
  have h1 : HasSum (fun j : ℕ ↦ (1 / 2 : ℝ) ^ j * (3 / 4 * r)) (2 * (3 / 4 * r)) :=
    hasSum_geometric_two.mul_right _
  have h2 (j : ℕ) : (1 / 4 : ℝ) ^ (j + 1) * |(u j : ℝ) - v j| ≤ (1 / 2) ^ j * (3 / 4 * r) := by
    refine (mul_le_mul_of_nonneg_left (h j) (by positivity)).trans_eq ?_
    rw [show (1 / 4 : ℝ) = 1 / 2 * (1 / 2) by norm_num, mul_pow, pow_succ]
    have h3 : (1 / 2 : ℝ) ^ j * 2 ^ j = 1 := by rw [← mul_pow]; norm_num
    linear_combination (3 / 4 * r * (1 / 2) ^ j) * h3
  refine ((summable_wdist u v).tsum_le_tsum h2 h1.summable).trans_eq ?_
  rw [h1.tsum_eq]
  ring

end Distance

private noncomputable def sep (n : ℕ) (x : Cube) : ℝ := (1 / 2) ^ (n + 1) * x n.unpair.1

private theorem abs_sep_le (n : ℕ) (x : Cube) : |sep n x| ≤ (1 / 2) ^ (n + 1) := by
  rw [sep, abs_mul, abs_of_nonneg (by positivity)]
  exact mul_le_of_le_one_right (by positivity) (abs_le.2 (x _).property)

private theorem finite_sep (x : Cube) {ε : ℝ} (hε : 0 < ε) : {n | ε ≤ |sep n x|}.Finite := by
  have h1 : Tendsto (fun m : ℕ ↦ (1 / 2 : ℝ) ^ (m + 1)) atTop (𝓝 0) :=
    (tendsto_add_atTop_iff_nat 1).2
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h1.eventually_lt_const hε)
  exact (finite_lt_nat N).subset fun m hm ↦ not_le.1 fun h ↦
    (hN m h).not_ge (le_trans hm (abs_sep_le m x))

private theorem finite_scale {t : ℝ} (ht : 0 < t) : {j : ℕ | min 1 (2 ^ j * t) ≠ 1}.Finite := by
  obtain ⟨N, hN⟩ := pow_unbounded_of_one_lt (1 / t) (one_lt_two (α := ℝ))
  refine (finite_lt_nat N).subset fun j hj ↦ show j < N from not_le.1 fun h ↦
    hj (min_eq_left ?_)
  rw [div_lt_iff₀ ht] at hN
  exact hN.le.trans (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ one_le_two h) ht.le)

private theorem near_bound {r l u g M : ℝ} (hr : 0 ≤ r) (hr1 : r ≤ 1 / 4) (hl : 0 ≤ l)
    (hlM : l ≤ M * r) (hM : 1 ≤ M) (hu : |u| ≤ 1) (hg : |g| ≤ 1 / 2) :
    |((1 - l) * ((1 - r) * u) + l * g) - u| ≤ 3 * M * r := by
  have h4 := abs_le.1 hg
  have h7 : (1 - l) * ((1 - r) * u) + l * g - u = -(r * u) + l * (g - (1 - r) * u) := by ring
  have h8 : |g - (1 - r) * u| ≤ 3 / 2 := by
    have h9 : |(1 - r) * u| ≤ 1 := by
      rw [abs_mul, abs_of_nonneg (show 0 ≤ 1 - r by linarith)]
      exact (mul_le_of_le_one_right (by linarith) hu).trans (by linarith)
    have h9 := abs_le.1 h9
    exact abs_le.2 ⟨by linarith, by linarith⟩
  rw [h7]
  refine (abs_add_le _ _).trans ?_
  rw [abs_neg, abs_mul, abs_mul, abs_of_nonneg hl, abs_of_nonneg hr]
  have h10 : r * |u| ≤ r := mul_le_of_le_one_right hr hu
  have h11 : l * |g - (1 - r) * u| ≤ M * r * (3 / 2) :=
    mul_le_mul hlM h8 (abs_nonneg _) (mul_nonneg (by linarith) hr)
  have h12 : r ≤ M * r := le_mul_of_one_le_left hr hM
  linarith

/-- The absorption property. -/
theorem exists_absorb {p p' : ℕ → ℕ} {R P : Set ℕ} (hP : P.Infinite) (hRP : Disjoint R P)
    (hpP : ∀ n, {j | j ∈ P ∧ p' j ≤ n}.Finite) (hpR : ∀ j ∈ R, p j = p' j) {D : Set Cube}
    (hD : IsCompact D) (hne : D.Nonempty) (h : Cube ≃ₜ Cube) (hR : ∀ x, ∀ j ∈ R, h x j = x j)
    (hgood : ∀ x ∈ D, x ∈ Good p ↔ h x ∈ Good p') {ε : ℝ} (hε : 0 < ε) :
    ∃ f : Cube → Cube, Continuous f ∧ (∀ x ∈ D, f x = h x) ∧ (∀ x, ∀ j ∈ R, f x j = h x j) ∧
      (∀ x j, |(f x j : ℝ) - h x j| ≤ 3 * 2 ^ j * ε) ∧ Function.Injective f ∧
      (∀ x, x ∈ Good p ↔ f x ∈ Good p') ∧ ∀ x ∉ D, ∀ j ∉ R, Inner (f x j) := by
  classical
  obtain ⟨γ, hγ, hγ01, hγp⟩ := exists_reduction p
  obtain ⟨r, hr, hr01, hr0, hrd⟩ := exists_radius h hD hne hε
  have : Infinite P := hP.to_subtype
  let q : ℕ ⊕ ℕ ≃ P := Classical.choice (nonempty_equiv_of_countable (α := ℕ ⊕ ℕ) (β := P))
  let g (j : ℕ) (x : Cube) : ℝ :=
    if hj : j ∈ P then Sum.elim (γ · x) (sep · x) (q.symm ⟨j, hj⟩) else 0
  have hgq (m : ℕ ⊕ ℕ) (x : Cube) : g (q m) x = Sum.elim (γ · x) (sep · x) m := by
    simp only [g, (q m).property, dite_true, Subtype.coe_eta, q.symm_apply_apply]
  have hg (j : ℕ) : Continuous (g j) := by
    by_cases hj : j ∈ P
    · simp only [g, hj, dite_true]
      rcases q.symm ⟨j, hj⟩ with n | n
      · exact hγ n
      · exact continuous_const.mul (continuous_subtypeVal.comp (continuous_apply _))
    · simp only [g, hj, dite_false]
      exact continuous_const
  have hg2 (j : ℕ) (x : Cube) : |g j x| ≤ 1 / 2 := by
    by_cases hj : j ∈ P
    · simp only [g, hj, dite_true]
      rcases q.symm ⟨j, hj⟩ with n | n
      · change |γ n x| ≤ 1 / 2
        rw [abs_of_nonneg (hγ01 n x).1]
        exact (hγ01 n x).2
      · refine (abs_sep_le n x).trans ?_
        rw [pow_succ]
        exact mul_le_of_le_one_left (by norm_num) (pow_le_one₀ (by norm_num) (by norm_num))
    · simp only [g, hj, dite_false, abs_zero]
      norm_num
  let lam (j : ℕ) (x : Cube) : ℝ := min 1 (2 ^ j * r x)
  have hlam0 (j x) : 0 ≤ lam j x := le_min zero_le_one (mul_nonneg (by positivity) (hr01 x).1)
  have hlam1 (j x) : lam j x ≤ 1 := min_le_left _ _
  have hlam (j) : Continuous (lam j) := continuous_const.min (continuous_const.mul hr)
  let a (x : Cube) (j : ℕ) : ℝ := (1 - lam j x) * ((1 - r x) * h x j) + lam j x * g j x
  have habs (x j) : |a x j| ≤ (1 - lam j x) * (1 - r x) + lam j x * (1 / 2) := by
    have h1 := hlam0 j x
    have h2 := hlam1 j x
    have h3 := hr01 x
    refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [abs_mul, abs_mul, abs_of_nonneg (sub_nonneg.2 h2),
        abs_of_nonneg (show 0 ≤ 1 - r x by linarith [h3.2.2])]
      have h4 : (1 - r x) * |(h x j : ℝ)| ≤ 1 - r x :=
        mul_le_of_le_one_right (by linarith [h3.2.2]) (abs_le.2 (h x j).property)
      exact mul_le_mul_of_nonneg_left h4 (by linarith)
    · rw [abs_mul, abs_of_nonneg h1]
      exact mul_le_mul_of_nonneg_left (hg2 j x) h1
  have ha1 (x j) : |a x j| ≤ 1 := by
    refine (habs x j).trans ?_
    nlinarith [hlam0 j x, hlam1 j x, (hr01 x).1, (hr01 x).2.2]
  have hainner {x : Cube} (hx : x ∉ D) (j : ℕ) : |a x j| < 1 := by
    have h3 : 0 < r x := (hr01 x).1.lt_of_ne' fun h ↦ hx ((hr0 x).1 h)
    refine (habs x j).trans_lt ?_
    rcases (hlam0 j x).eq_or_lt with h4 | h4
    · rw [← h4]
      linarith
    · nlinarith [hlam1 j x, (hr01 x).2.2]
  let f (x : Cube) (j : ℕ) : Seg := if j ∈ R then h x j else ⟨a x j, abs_le.1 (ha1 x j)⟩
  have hfR (x) {j} (hj : j ∈ R) : f x j = h x j := ite_eq_left hj
  have hfa (x) {j} (hj : j ∉ R) : (f x j : ℝ) = a x j := by simp only [f, hj, ite_false]
  have hfr (x j) : |(f x j : ℝ) - h x j| ≤ 3 * 2 ^ j * r x := by
    have h3 := hr01 x
    by_cases hj : j ∈ R
    · rw [hfR x hj, sub_self, abs_zero]
      exact mul_nonneg (by positivity) h3.1
    · rw [hfa x hj]
      exact near_bound h3.1 h3.2.2 (hlam0 j x) (min_le_right _ _) (one_le_pow₀ one_le_two)
        (abs_le.2 (h x j).property) (hg2 j x)
  have hfD : ∀ x ∈ D, f x = h x := fun x hx ↦ funext fun j ↦ Subtype.ext (by
    have h1 := hfr x j
    rw [(hr0 x).2 hx, mul_zero] at h1
    exact sub_eq_zero.1 (abs_nonpos_iff.1 h1))
  -- outside `D` only finitely many coordinates are not of the new form
  have hfin : ∀ x ∉ D, {j | j ∉ R ∧ (f x j : ℝ) ≠ g j x}.Finite := by
    intro x hx
    have hpos : 0 < r x := (hr01 x).1.lt_of_ne' fun h ↦ hx ((hr0 x).1 h)
    refine (finite_scale hpos).subset ?_
    rintro j ⟨hj, hj'⟩ h1
    refine hj' ?_
    have h1 : lam j x = 1 := h1
    rw [hfa x hj]
    simp only [a, h1, sub_self, zero_mul, zero_add, one_mul]
  have hqR (m : ℕ ⊕ ℕ) : (q m : ℕ) ∉ R := fun h ↦ disjoint_left.1 hRP h (q m).property
  have hfgood : ∀ x ∉ D, x ∈ Good p ↔ f x ∈ Good p' := by
    intro x hx
    constructor
    · intro hxg
      refine ⟨fun j ↦ ?_, fun δ hδ ↦ ?_⟩
      · by_cases hj : j ∈ R
        · rw [hfR x hj, hR x j hj]
          exact hxg.1 j
        · change |(f x j : ℝ)| < 1
          rw [hfa x hj]
          exact hainner hx j
      · obtain ⟨n, hn⟩ := hxg.2 δ hδ
        have h1 := ((hfin x hx).union (((((hγp x).1 hxg δ hδ).image fun n ↦ (q (.inl n) : ℕ))).union
          ((finite_sep x hδ).image fun n ↦ (q (.inr n) : ℕ))))
        obtain ⟨N, hN⟩ := (h1.image p').bddAbove
        refine ⟨max n (N + 1), fun j hj ↦ ?_⟩
        by_cases hjR : j ∈ R
        · rw [hfR x hjR, hR x j hjR]
          exact hn j (by rw [hpR j hjR]; exact (le_max_left _ _).trans hj)
        · by_contra hlt
          have hlt := not_le.1 hlt
          suffices h2 : p' j ≤ N by
            have := (le_max_right n _).trans hj
            omega
          refine hN ⟨j, ?_, rfl⟩
          by_cases h2 : (f x j : ℝ) = g j x
          · rw [h2] at hlt
            by_cases hjP : j ∈ P
            · obtain ⟨m, hm⟩ := q.surjective ⟨j, hjP⟩
              obtain rfl : (q m : ℕ) = j := congrArg Subtype.val hm
              rw [hgq] at hlt
              rcases m with m | m
              · refine .inr (.inl ⟨m, ?_, rfl⟩)
                change δ ≤ γ m x
                rw [Sum.elim_inl, abs_of_nonneg (hγ01 m x).1] at hlt
                exact hlt.le
              · exact .inr (.inr ⟨m, hlt.le, rfl⟩)
            · simp only [g, hjP, dite_false, abs_zero] at hlt
              exact absurd hlt hδ.not_gt
          · exact .inl ⟨hjR, h2⟩
    · intro hfx
      refine (hγp x).2 fun δ hδ ↦ ?_
      obtain ⟨n, hn⟩ := hfx.2 (δ / 2) (half_pos hδ)
      have h1 := (((hfin x hx).union (hpP n)).preimage (f := fun m ↦ (q (.inl m) : ℕ))
        (Subtype.val_injective.comp (q.injective.comp Sum.inl_injective)).injOn)
      refine h1.subset fun m hm ↦ ?_
      by_cases h2 : (f x (q (.inl m)) : ℝ) = g (q (.inl m)) x
      · refine .inr ⟨(q _).property, ?_⟩
        by_contra h3
        have h4 := hn _ (not_le.1 h3).le
        rw [h2, hgq, Sum.elim_inl, abs_of_nonneg (hγ01 m x).1] at h4
        have hm : δ ≤ γ m x := hm
        linarith
      · exact .inl ⟨hqR _, h2⟩
  refine ⟨f, continuous_pi fun j ↦ ?_, hfD, fun x j ↦ hfR x, fun x j ↦ (hfr x j).trans
    (mul_le_mul_of_nonneg_left (hr01 x).2.1 (by positivity)), ?_, fun x ↦ ?_, fun x hx j hj ↦ ?_⟩
  · by_cases hj : j ∈ R
    · simp only [f, hj, ite_true]
      exact (continuous_apply j).comp h.continuous
    · simp only [f, hj, ite_false]
      exact Continuous.subtype_mk (((continuous_const.sub (hlam j)).mul
        ((continuous_const.sub hr).mul (continuous_subtypeVal.comp
          ((continuous_apply j).comp h.continuous)))).add ((hlam j).mul (hg j))) _
  · -- injectivity
    have key : ∀ x ∈ D, ∀ y ∉ D, f x ≠ f y := by
      intro x hx y hy he
      have hpos : 0 < r y := (hr01 y).1.lt_of_ne' fun h ↦ hy ((hr0 y).1 h)
      have h1 : wdist (h y) (h x) ≤ 3 / 2 * r y := wdist_le_of fun j ↦ by
        rw [abs_sub_comm, ← hfD x hx, he]
        exact hfr y j
      linarith [hrd y x hx]
    intro x y he
    by_cases hxD : x ∈ D
    · by_cases hyD : y ∈ D
      · rw [hfD x hxD, hfD y hyD] at he
        exact h.injective he
      · exact absurd he (key x hxD y hyD)
    · by_cases hyD : y ∈ D
      · exact absurd he.symm (key y hyD x hxD)
      · funext j
        have hbad := (hfin x hxD).union (hfin y hyD)
        have hinf : (range fun l ↦ (q (.inr (Nat.pair j l)) : ℕ)).Infinite :=
          infinite_range_of_injective fun a b hab ↦
            (Nat.pair_eq_pair.1 (Sum.inr_injective (q.injective (Subtype.val_injective hab)))).2
        obtain ⟨_, ⟨l, rfl⟩, hl⟩ := (hinf.sdiff hbad).nonempty
        simp only [mem_union, mem_ofPred_eq, not_or, not_and, not_not] at hl
        have h1 := (hl.1 (hqR _)).symm.trans ((congrArg Subtype.val (congrFun he _)).trans
          (hl.2 (hqR _)))
        rw [hgq, hgq] at h1
        have h2 : sep (Nat.pair j l) x = sep (Nat.pair j l) y := h1
        rw [sep, sep, Nat.unpair_pair] at h2
        exact Subtype.ext (mul_left_cancel₀ (by positivity) h2)
  · by_cases hxD : x ∈ D
    · rw [hfD x hxD]
      exact hgood x hxD
    · exact hfgood x hxD
  · change |(f x j : ℝ)| < 1
    rw [hfa x hj]
    exact hainner hx j

end TopologyByExample.OpenProblems.Resolved.CubeMatch

end
