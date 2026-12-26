/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeReduce
public import TopologyByExample.OpenProblems.Resolved.CubeZset
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Order.Compact

/-!
# Absorbing pairs in the Hilbert cube

Let `J` be a set of coordinates and let `p` be a function on the coordinates. We consider the set
`Core` of all points of the Hilbert cube without coordinates `1` and `-1`, and the subset `Null J p`
of those points whose coordinates in `J` tend to zero when `p` tends to infinity. Let `h` be a
homeomorphism of the cube which respects these conditions for `p` and `p'` on a compact set `D` such
that `h '' D` is a `Z`-set. Then `h` can be changed outside `D`, by as little as we like, to an
embedding of the cube whose image is a `Z`-set and which respects the conditions everywhere. This is
the method of absorbing sets of M. Bestvina and J. Mogilski, in a simple case.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.CubeUnknot

open CubeMatch

/-- The points without end points of the interval as coordinates. -/
@[expose] def Core : Set Cube := {x | ∀ j, Inner (x j)}

/-- The points of the core whose coordinates in `J` tend to zero when `p` tends to infinity. -/
@[expose] def Null (J : Set ℕ) (p : ℕ → ℕ) : Set Cube :=
  {x | x ∈ Core ∧ ∀ ε > 0, ∃ n, ∀ j ∈ J, n ≤ p j → |(x j : ℝ)| ≤ ε}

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

private theorem finite_scale {t : ℝ} (ht : 0 < t) : {j : ℕ | min 1 (2 ^ j * t) ≠ 1}.Finite := by
  obtain ⟨N, hN⟩ := pow_unbounded_of_one_lt (1 / t) (one_lt_two (α := ℝ))
  refine (finite_lt_nat N).subset fun j hj ↦ show j < N from not_le.1 fun h ↦
    hj (min_eq_left ?_)
  rw [div_lt_iff₀ ht] at hN
  exact hN.le.trans (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ one_le_two h) ht.le)

private theorem near_bound {r l u g M : ℝ} (hr : 0 ≤ r) (hr1 : r ≤ 1 / 4) (hl : 0 ≤ l)
    (hlM : l ≤ M * r) (hM : 1 ≤ M) (hu : |u| ≤ 1) (hg : |g| ≤ 1) :
    |((1 - l) * ((1 - r) * u) + l * g) - u| ≤ 3 * M * r := by
  have h4 := abs_le.1 hg
  have h7 : (1 - l) * ((1 - r) * u) + l * g - u = -(r * u) + l * (g - (1 - r) * u) := by ring
  have h8 : |g - (1 - r) * u| ≤ 2 := by
    have h9 : |(1 - r) * u| ≤ 1 := by
      rw [abs_mul, abs_of_nonneg (show 0 ≤ 1 - r by linarith)]
      exact (mul_le_of_le_one_right (by linarith) hu).trans (by linarith)
    have h9 := abs_le.1 h9
    exact abs_le.2 ⟨by linarith, by linarith⟩
  rw [h7]
  refine (abs_add_le _ _).trans ?_
  rw [abs_neg, abs_mul, abs_mul, abs_of_nonneg hl, abs_of_nonneg hr]
  have h10 : r * |u| ≤ r := mul_le_of_le_one_right hr hu
  have h11 : l * |g - (1 - r) * u| ≤ M * r * 2 :=
    mul_le_mul hlM h8 (abs_nonneg _) (mul_nonneg (by linarith) hr)
  have h12 : r ≤ M * r := le_mul_of_one_le_left hr hM
  linarith

open Classical in
/-- The point with the coordinates outside `J` replaced by zero. -/
private noncomputable def cut (J : Set ℕ) (x : Cube) (j : ℕ) : Seg := if j ∈ J then x j else mid

private theorem continuous_cut (J : Set ℕ) : Continuous (cut J) := continuous_pi fun j ↦ by
  by_cases h : j ∈ J
  · simp only [cut, h, ite_true]
    exact continuous_apply j
  · simp only [cut, h, ite_false]
    exact continuous_const

private theorem cut_good {J : Set ℕ} {p : ℕ → ℕ} {x : Cube} (hx : x ∈ Core) :
    cut J x ∈ Good p ↔ x ∈ Null J p := by
  have h1 {j : ℕ} (h : j ∈ J) : cut J x j = x j := ite_eq_left h
  have h2 {j : ℕ} (h : j ∉ J) : cut J x j = mid := ite_eq_right h
  constructor
  · refine fun h ↦ ⟨hx, fun ε hε ↦ ?_⟩
    obtain ⟨n, hn⟩ := h.2 ε hε
    exact ⟨n, fun j hj hnj ↦ h1 hj ▸ hn j hnj⟩
  · refine fun h ↦ ⟨fun j ↦ ?_, fun ε hε ↦ ?_⟩
    · by_cases hj : j ∈ J
      · exact h1 hj ▸ hx j
      · exact h2 hj ▸ inner_mid
    · obtain ⟨n, hn⟩ := h.2 ε hε
      refine ⟨n, fun j hnj ↦ ?_⟩
      by_cases hj : j ∈ J
      · exact h1 hj ▸ hn j hj hnj
      · rw [h2 hj]
        simpa [mid] using hε.le

/-- An embedding is a `Z`-set if it is one on `D` and has many zero coordinates outside `D`. -/
private theorem zset_range {h f : Cube → Cube} {D : Set Cube} (hZ : Zset (h '' D))
    (hf : Continuous f) (hfD : ∀ x ∈ D, f x = h x) {r : Cube → ℝ} (hr : Continuous r)
    (hpos : ∀ x ∉ D, 0 < r x)
    (hzero : ∀ N, ∃ j ≥ N, ∀ x, 1 ≤ 2 ^ j * r x → (f x j : ℝ) = 0) : Zset (range f) := by
  refine ⟨(isCompact_range hf).isClosed, fun N δ hδ ↦ ?_⟩
  obtain ⟨g₁, hg₁c, hg₁n, hg₁D⟩ := hZ.2 N δ hδ
  obtain ⟨m, η, hη, hm⟩ := exists_margin (isCompact_range hg₁c) hZ.1 (by
    rintro _ ⟨x, rfl⟩
    exact hg₁D x)
  let T : Set Cube := Prod.snd '' {q : Cube × Cube | ∀ j < m, g₁ q.1 j = f q.2 j}
  have hT : IsClosed T := by
    refine isClosedMap_snd_of_compactSpace _ ?_
    simp only [ofPred_forall]
    exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ isClosed_eq
      ((continuous_apply j).comp (hg₁c.comp continuous_fst))
      ((continuous_apply j).comp (hf.comp continuous_snd))
  have hTD : ∀ x ∈ T, x ∉ D := by
    rintro _ ⟨⟨y, x⟩, hq, rfl⟩ hx
    refine hm _ ⟨y, rfl⟩ (h x) (fun j hj ↦ ?_) ⟨x, hx, rfl⟩
    rw [← hfD x hx, show g₁ y j = f x j from hq j hj, sub_self, abs_zero]
    exact hη.le
  obtain ⟨r₀, hr₀, hr₀T⟩ : ∃ r₀ > 0, ∀ x ∈ T, r₀ ≤ r x := by
    rcases T.eq_empty_or_nonempty with h1 | h1
    · exact ⟨1, one_pos, fun x hx ↦ (h1 ▸ hx : x ∈ (∅ : Set Cube)).elim⟩
    · obtain ⟨x, hx, hmin⟩ := hT.isCompact.exists_isMinOn h1 hr.continuousOn
      exact ⟨r x, hpos x (hTD x hx), fun y hy ↦ hmin hy⟩
  obtain ⟨M, hM⟩ := pow_unbounded_of_one_lt (1 / r₀) (one_lt_two (α := ℝ))
  obtain ⟨j, hl, hj⟩ := hzero (max M (max N m))
  refine ⟨fun x ↦ update (g₁ x) j ⟨1, by norm_num, le_rfl⟩, hg₁c.update j continuous_const,
    fun x i hi ↦ ?_, ?_⟩
  · have h1 : i ≠ j := by
      have := (le_max_left N m).trans ((le_max_right M _).trans hl)
      omega
    simp only [update_of_ne h1]
    exact hg₁n x i hi
  · rintro y ⟨x, hx⟩
    have hxT : x ∈ T := ⟨(y, x), fun i hi ↦ by
      have h1 : i ≠ j := by
        have := (le_max_right N m).trans ((le_max_right M _).trans hl)
        omega
      have h2 := congrFun hx i
      simp only [update_of_ne h1] at h2
      exact h2.symm, rfl⟩
    have h1 : 1 ≤ 2 ^ j * r x := by
      rw [div_lt_iff₀ hr₀] at hM
      have h2 : (2 : ℝ) ^ M ≤ 2 ^ j := pow_le_pow_right₀ one_le_two ((le_max_left _ _).trans hl)
      exact hM.le.trans (mul_le_mul h2 (hr₀T x hxT) hr₀.le (by positivity))
    have h2 := hj x h1
    have h3 := congrFun hx j
    simp only [update_self] at h3
    rw [h3] at h2
    exact one_ne_zero h2

/-- The absorption property. -/
theorem exists_fill {J P : Set ℕ} {p p' : ℕ → ℕ} (hPJ : P ⊆ J) (hP : P.Infinite)
    (hJ : Jᶜ.Infinite) (hpP : ∀ n, {j | j ∈ P ∧ p' j ≤ n}.Finite) {D : Set Cube}
    (hD : IsCompact D) (hne : D.Nonempty) (h : Cube ≃ₜ Cube) (hZ : Zset (h '' D))
    (hs : ∀ x ∈ D, x ∈ Core ↔ h x ∈ Core) (hA : ∀ x ∈ D, x ∈ Null J p ↔ h x ∈ Null J p') (n : ℕ)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ f : Cube → Cube, Continuous f ∧ Injective f ∧ (∀ x ∈ D, f x = h x) ∧
      (∀ x, Close n ε (f x) (h x)) ∧ (∀ x, x ∈ Core ↔ f x ∈ Core) ∧
        (∀ x, x ∈ Null J p ↔ f x ∈ Null J p') ∧ Zset (range f) := by
  classical
  obtain ⟨γ, hγ, hγ01, hγp⟩ := exists_reduction p
  obtain ⟨r, hr, hr01, hr0, hrd⟩ := exists_radius h hD hne (ε := ε / (3 * 2 ^ n)) (by positivity)
  have : Infinite P := hP.to_subtype
  have : Infinite ↥Jᶜ := hJ.to_subtype
  let q₁ : ℕ ≃ P := Classical.choice (nonempty_equiv_of_countable (α := ℕ) (β := P))
  let q₂ : ℕ ⊕ ℕ ≃ ↥Jᶜ := Classical.choice (nonempty_equiv_of_countable (α := ℕ ⊕ ℕ) (β := ↥Jᶜ))
  let g (j : ℕ) (x : Cube) : ℝ :=
    if hj : j ∈ P then γ (q₁.symm ⟨j, hj⟩) (cut J x) else
      if hj : j ∈ Jᶜ then Sum.elim (fun _ ↦ 0) (fun m ↦ (x m.unpair.1 : ℝ)) (q₂.symm ⟨j, hj⟩) else 0
  have hg₁ (m : ℕ) (x : Cube) : g (q₁ m) x = γ m (cut J x) := by
    simp only [g, (q₁ m).property, dite_true, Subtype.coe_eta, q₁.symm_apply_apply]
  have hq₂ (m : ℕ ⊕ ℕ) : (q₂ m : ℕ) ∉ P := fun h ↦ (q₂ m).property (hPJ h)
  have hg₂ (m : ℕ ⊕ ℕ) (x : Cube) :
      g (q₂ m) x = Sum.elim (fun _ ↦ 0) (fun m ↦ (x m.unpair.1 : ℝ)) m := by
    simp only [g, hq₂, (q₂ m).property, dite_true, dite_false, Subtype.coe_eta, q₂.symm_apply_apply]
  have hg₃ {j : ℕ} (hj : j ∉ P) (hj' : j ∈ J) (x : Cube) : g j x = 0 := by
    have hj'' : j ∉ Jᶜ := fun h ↦ h hj'
    simp only [g, hj, hj'', dite_false]
  have hcases (j : ℕ) : (∃ m, (q₁ m : ℕ) = j) ∨ (∃ m, (q₂ m : ℕ) = j) ∨ (j ∉ P ∧ j ∈ J) := by
    by_cases h1 : j ∈ P
    · exact .inl ⟨q₁.symm ⟨j, h1⟩, by rw [q₁.apply_symm_apply]⟩
    · by_cases h2 : j ∈ J
      · exact .inr (.inr ⟨h1, h2⟩)
      · exact .inr (.inl ⟨q₂.symm ⟨j, h2⟩, by rw [q₂.apply_symm_apply]⟩)
  have hg (j : ℕ) : Continuous (g j) := by
    rcases hcases j with ⟨m, rfl⟩ | ⟨m, rfl⟩ | ⟨h1, h2⟩
    · rw [show g (q₁ m) = _ from funext (hg₁ m)]
      exact (hγ m).comp (continuous_cut J)
    · rw [show g (q₂ m) = _ from funext (hg₂ m)]
      rcases m with m | m
      · exact continuous_const
      · exact continuous_subtypeVal.comp (continuous_apply _)
    · rw [show g j = _ from funext (hg₃ h1 h2)]
      exact continuous_const
  have hg1 (j : ℕ) (x : Cube) : |g j x| ≤ 1 := by
    rcases hcases j with ⟨m, rfl⟩ | ⟨m, rfl⟩ | ⟨h1, h2⟩
    · rw [hg₁, abs_of_nonneg (hγ01 m _).1]
      exact (hγ01 m _).2.trans (by norm_num)
    · rw [hg₂]
      rcases m with m | m
      · simp
      · exact abs_le.2 (x _).property
    · simp [hg₃ h1 h2]
  have hginner {x : Cube} (hx : x ∈ Core) (j : ℕ) : |g j x| < 1 := by
    rcases hcases j with ⟨m, rfl⟩ | ⟨m, rfl⟩ | ⟨h1, h2⟩
    · rw [hg₁, abs_of_nonneg (hγ01 m _).1]
      exact (hγ01 m _).2.trans_lt (by norm_num)
    · rw [hg₂]
      rcases m with m | m
      · simp
      · exact hx _
    · simp [hg₃ h1 h2]
  let lam (j : ℕ) (x : Cube) : ℝ := min 1 (2 ^ j * r x)
  have hlam0 (j x) : 0 ≤ lam j x := le_min zero_le_one (mul_nonneg (by positivity) (hr01 x).1)
  have hlam1 (j x) : lam j x ≤ 1 := min_le_left _ _
  have hlam (j) : Continuous (lam j) := continuous_const.min (continuous_const.mul hr)
  let a (x : Cube) (j : ℕ) : ℝ := (1 - lam j x) * ((1 - r x) * h x j) + lam j x * g j x
  have habs (x j) : |a x j| ≤ (1 - lam j x) * (1 - r x) + lam j x * |g j x| := by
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
  have ha1 (x j) : |a x j| ≤ 1 := by
    refine (habs x j).trans ?_
    have h1 := mul_le_mul_of_nonneg_left (hg1 j x) (hlam0 j x)
    have h2 : (1 - lam j x) * (1 - r x) ≤ (1 - lam j x) * 1 :=
      mul_le_mul_of_nonneg_left (by linarith [(hr01 x).1]) (by linarith [hlam1 j x])
    linarith
  let f (x : Cube) (j : ℕ) : Seg := ⟨a x j, abs_le.1 (ha1 x j)⟩
  have hfr (x j) : |(f x j : ℝ) - h x j| ≤ 3 * 2 ^ j * r x :=
    near_bound (hr01 x).1 (hr01 x).2.2 (hlam0 j x) (min_le_right _ _) (one_le_pow₀ one_le_two)
      (abs_le.2 (h x j).property) (hg1 j x)
  have hfD : ∀ x ∈ D, f x = h x := fun x hx ↦ funext fun j ↦ Subtype.ext (by
    have h1 := hfr x j
    rw [(hr0 x).2 hx, mul_zero] at h1
    exact sub_eq_zero.1 (abs_nonpos_iff.1 h1))
  have hpos {x : Cube} (hx : x ∉ D) : 0 < r x :=
    (hr01 x).1.lt_of_ne' fun h ↦ hx ((hr0 x).1 h)
  have hfg {x : Cube} {j : ℕ} (h1 : lam j x = 1) : (f x j : ℝ) = g j x := by
    change a x j = g j x
    simp only [a, h1, sub_self, zero_mul, zero_add, one_mul]
  -- outside `D` only finitely many coordinates are not of the new form
  have hfin : ∀ x ∉ D, {j | (f x j : ℝ) ≠ g j x}.Finite := fun x hx ↦
    (finite_scale (hpos hx)).subset fun j hj h1 ↦ hj (hfg h1)
  have hinf (j : ℕ) : (range fun l ↦ (q₂ (.inr (Nat.pair j l)) : ℕ)).Infinite :=
    infinite_range_of_injective fun a b hab ↦
      (Nat.pair_eq_pair.1 (Sum.inr_injective (q₂.injective (Subtype.val_injective hab)))).2
  have hval {x : Cube} {j l : ℕ} (h1 : (f x (q₂ (.inr (Nat.pair j l))) : ℝ) =
      g (q₂ (.inr (Nat.pair j l))) x) : f x (q₂ (.inr (Nat.pair j l))) = x j := by
    rw [hg₂] at h1
    have h2 : (f x (q₂ (.inr (Nat.pair j l))) : ℝ) = x (Nat.pair j l).unpair.1 := h1
    rw [Nat.unpair_pair] at h2
    exact Subtype.ext h2
  have hfcore : ∀ x ∉ D, x ∈ Core ↔ f x ∈ Core := by
    intro x hx
    refine ⟨fun hxc j ↦ (habs x j).trans_lt ?_, fun hfx j ↦ ?_⟩
    · have h1 : 0 < lam j x := lt_min one_pos (mul_pos (by positivity) (hpos hx))
      have h2 := mul_lt_mul_of_pos_left (hginner hxc j) h1
      have h3 : (1 - lam j x) * (1 - r x) ≤ (1 - lam j x) * 1 :=
        mul_le_mul_of_nonneg_left (by linarith [(hr01 x).1]) (by linarith [hlam1 j x])
      linarith
    · obtain ⟨_, ⟨l, rfl⟩, hl⟩ := ((hinf j).sdiff (hfin x hx)).nonempty
      exact hval (not_not.1 hl) ▸ hfx _
  have hfnull : ∀ x ∉ D, x ∈ Null J p ↔ f x ∈ Null J p' := by
    intro x hx
    constructor
    · intro hxn
      refine ⟨(hfcore x hx).1 hxn.1, fun δ hδ ↦ ?_⟩
      have h1 := (hfin x hx).union
        (((hγp _).1 ((cut_good hxn.1).2 hxn) δ hδ).image fun n ↦ (q₁ n : ℕ))
      obtain ⟨N, hN⟩ := (h1.image p').bddAbove
      refine ⟨N + 1, fun j hj hNj ↦ ?_⟩
      by_contra hlt
      have hlt := not_le.1 hlt
      suffices h2 : p' j ≤ N by omega
      refine hN ⟨j, ?_, rfl⟩
      by_cases h2 : (f x j : ℝ) = g j x
      · rw [h2] at hlt
        rcases hcases j with ⟨m, rfl⟩ | ⟨m, rfl⟩ | ⟨h3, h4⟩
        · refine .inr ⟨m, ?_, rfl⟩
          rw [hg₁, abs_of_nonneg (hγ01 m _).1] at hlt
          exact hlt.le
        · exact ((q₂ m).property hj).elim
        · rw [hg₃ h3 h4, abs_zero] at hlt
          exact absurd hlt hδ.not_gt
      · exact .inl h2
    · intro hfx
      have hxc := (hfcore x hx).2 hfx.1
      refine (cut_good hxc).1 ((hγp _).2 fun δ hδ ↦ ?_)
      obtain ⟨n, hn⟩ := hfx.2 (δ / 2) (half_pos hδ)
      have h1 := (((hfin x hx).union (hpP n)).preimage (f := fun m ↦ (q₁ m : ℕ))
        (Subtype.val_injective.comp q₁.injective).injOn)
      refine h1.subset fun m hm ↦ ?_
      by_cases h2 : (f x (q₁ m) : ℝ) = g (q₁ m) x
      · refine .inr ⟨(q₁ m).property, ?_⟩
        by_contra h3
        have h4 := hn _ (hPJ (q₁ m).property) (not_le.1 h3).le
        rw [h2, hg₁, abs_of_nonneg (hγ01 m _).1] at h4
        have hm : δ ≤ γ m (cut J x) := hm
        linarith
      · exact .inl h2
  have hfc : Continuous f := continuous_pi fun j ↦
    Continuous.subtype_mk (((continuous_const.sub (hlam j)).mul
      ((continuous_const.sub hr).mul (continuous_subtypeVal.comp
        ((continuous_apply j).comp h.continuous)))).add ((hlam j).mul (hg j))) _
  refine ⟨f, hfc, ?_, hfD, fun x j hj ↦ (hfr x j).trans ?_, fun x ↦ ?_, fun x ↦ ?_,
    zset_range hZ hfc hfD hr (fun x hx ↦ hpos hx) fun N ↦ ?_⟩
  · -- injectivity
    have key : ∀ x ∈ D, ∀ y ∉ D, f x ≠ f y := by
      intro x hx y hy he
      have h1 : wdist (h y) (h x) ≤ 3 / 2 * r y := wdist_le_of fun j ↦ by
        rw [abs_sub_comm, ← hfD x hx, he]
        exact hfr y j
      linarith [hrd y x hx, hpos hy]
    intro x y he
    by_cases hxD : x ∈ D
    · by_cases hyD : y ∈ D
      · rw [hfD x hxD, hfD y hyD] at he
        exact h.injective he
      · exact absurd he (key x hxD y hyD)
    · by_cases hyD : y ∈ D
      · exact absurd he.symm (key y hyD x hxD)
      · funext j
        obtain ⟨_, ⟨l, rfl⟩, hl⟩ :=
          ((hinf j).sdiff ((hfin x hxD).union (hfin y hyD))).nonempty
        simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hl
        rw [← hval hl.1, ← hval hl.2, he]
  · have h1 : (3 * 2 ^ j : ℝ) ≤ 3 * 2 ^ n :=
      mul_le_mul_of_nonneg_left (pow_le_pow_right₀ one_le_two hj.le) (by norm_num)
    refine (mul_le_mul h1 (hr01 x).2.1 (hr01 x).1 (by positivity)).trans_eq ?_
    field_simp
  · by_cases hx : x ∈ D
    · rw [hfD x hx]
      exact hs x hx
    · exact hfcore x hx
  · by_cases hx : x ∈ D
    · rw [hfD x hx]
      exact hA x hx
    · exact hfnull x hx
  · obtain ⟨_, ⟨l, rfl⟩, hl⟩ := ((infinite_range_of_injective (f := fun l ↦ (q₂ (.inl l) : ℕ))
      fun a b hab ↦ Sum.inl_injective (q₂.injective (Subtype.val_injective hab))).sdiff
        (finite_lt_nat N)).nonempty
    exact ⟨q₂ (.inl l), not_lt.1 hl, fun x hx ↦ (hfg (min_eq_left hx)).trans (hg₂ _ x)⟩

end TopologyByExample.OpenProblems.Resolved.CubeUnknot

end
