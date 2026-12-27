/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Arguments

@[expose] public section

/-! # ArmLoop, Nets

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartK

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center

namespace Dyn
variable {C : ℝ} (G : Dyn C)

/-! ### The net of `Σ_h` -/

/-- the points `y` over `Σ₀`: the arm and the circle -/
def Yl : Set ℂ := {y | (∃ t ∈ Icc (0 : ℝ) (Real.log 2), y = t) ∨ ∃ θ ∈ Icc (0 : ℝ) (2 * π), y = Real.log 2 - θ * I}

lemma circ_re (θ : ℝ) : ((Real.log 2 : ℂ) - θ * I).re = Real.log 2 := by
  rw [sub_re, ofReal_re, mul_I_re, ofReal_im]; ring

lemma Yl_Hr {y : ℂ} (hy : y ∈ Yl) : y ∈ Hr := by
  rcases hy with ⟨t, ht, rfl⟩ | ⟨θ, -, rfl⟩
  · exact real_Hr ht.1
  · have := Real.log_pos (one_lt_two (α := ℝ)); simp only [Hr, mem_ofPred_eq]
    rw [circ_re]; exact this.le

lemma norm_exp_circle (θ : ℝ) : ‖exp (-((Real.log 2 : ℂ) - θ * I))‖ = 1 / 2 := by
  rw [norm_exp]
  have : (-((Real.log 2 : ℂ) - θ * I)).re = -Real.log 2 := by
    rw [neg_re, circ_re]
  rw [this, Real.exp_neg, Real.exp_log two_pos, one_div]

lemma Yl_S₀ {y : ℂ} (hy : y ∈ Yl) : exp (-y) ∈ S₀ := by
  rcases hy with ⟨t, ht, rfl⟩ | ⟨θ, -, rfl⟩
  · exact exp_S₀ ht.1 ht.2
  · left; exact norm_exp_circle θ

lemma exists_Yl {b : ℂ} (hb : b ∈ S₀) : ∃ y ∈ Yl, exp (-y) = b := by
  rcases hb with h | ⟨t, ht, rfl⟩
  · -- the argument in `[0, 2π)`
    have hb0 : b ≠ 0 := fun h0 => by rw [h0] at h; norm_num at h
    obtain ⟨θ, hθ, hθ'⟩ : ∃ θ ∈ Icc (0 : ℝ) (2 * π), exp (θ * I) = exp (arg b * I) := by
      have h1 := neg_pi_lt_arg b
      have h2 := arg_le_pi b
      rcases le_or_gt 0 (arg b) with h3 | h3
      · exact ⟨arg b, ⟨h3, by linarith [Real.pi_pos]⟩, rfl⟩
      · refine ⟨arg b + 2 * π, ⟨by linarith, by linarith⟩, ?_⟩
        push_cast; rw [add_mul, exp_add, exp_two_pi_mul_I, mul_one]
    refine ⟨_, Or.inr ⟨θ, hθ, rfl⟩, ?_⟩
    rw [neg_sub, sub_eq_add_neg, exp_add, hθ', ← ofReal_neg, ← ofReal_exp, Real.exp_neg, Real.exp_log two_pos, ← one_div, ← h,
      mul_comm]
    exact norm_mul_exp_arg_mul_I b
  · have ht0 : 0 < t := by linarith [ht.1]
    refine ⟨_, Or.inl ⟨-Real.log t, ⟨neg_nonneg.2 (Real.log_nonpos ht0.le ht.2), ?_⟩, rfl⟩, ?_⟩
    · have := Real.log_le_log (by norm_num) ht.1
      rw [one_div, Real.log_inv] at this; linarith
    · rw [← ofReal_neg, neg_neg, ← ofReal_exp, Real.exp_log ht0]

/-- nearby points of the circle -/
lemma dd_circle {θ θ' : ℝ} (h : |θ - θ'| ≤ 1 / 2) : dd (G.A (Real.log 2 - θ * I)) (G.A (Real.log 2 - θ' * I)) ≤ 1 := by
  have hl := Real.log_two_gt_d9
  have hre : ∀ x : ℝ, ((Real.log 2 : ℂ) - x * I).re = Real.log 2 := circ_re
  have hl0 : 0 < Real.log 2 := by linarith
  set y : ℂ := Real.log 2 - θ * I with hy
  set y' : ℂ := Real.log 2 - θ' * I with hy'
  have hw : 0 < y.re := by rw [hre]; exact hl0
  have hw' : 0 < y'.re := by rw [hre]; exact hl0
  have hyH : y ∈ Hr := hw.le
  -- a holomorphic lift
  have hpd : ∀ z : ℂ, ‖z‖ < 1 → hp y z ∈ Hr := fun z hz => (hp_re hw hz).le
  have hd : DifferentiableOn ℂ (fun z => G.β 1 (exp (-hp y z))) (ball 0 1) :=
    (G.β_diff 1).comp (fun z hz => ((hasDerivAt_hp y (mem_ball1.1 hz)).differentiableAt.neg.cexp).differentiableWithinAt)
      fun z hz => by
        rw [mem_ball1, norm_exp, Real.exp_lt_one_iff, neg_re]; exact neg_neg_of_pos (hp_re hw (mem_ball1.1 hz))
  obtain ⟨B, k1, k2, k3, k4⟩ := G.pr_univ.lift _ hd (fun z hz => G.β_w 1 _ (exp_Hr (hpd z (mem_ball1.1 hz))) (exp_ne_zero _)) 0 (by simp)
    (G.A y) (mem_ball1.2 (G.A_lt hyH)) (by rw [G.A_pr hyH, hp_zero])
  have hcont : ContinuousOn (fun z => G.A (hp y z)) (ball 0 1) :=
    G.A_cont.comp (fun z hz => (hasDerivAt_hp y (mem_ball1.1 hz)).continuousAt.continuousWithinAt) fun z hz => hpd z (mem_ball1.1 hz)
  have heq := lift_eq (S := ball (0 : ℂ) 1) (convex_ball _ _).isPreconnected (q := G.pr) k1.continuousOn hcont
    (fun z hz => G.pr_univ.inj_near (mem_ball1.1 (k2 hz))) (fun z hz => by rw [k3 z hz, G.A_pr (hpd z (mem_ball1.1 hz))])
    (mem_ball_self one_pos) (by rw [k4, hp_zero])
  have hz := hpi_lt hw hw'
  have h1 := heq _ (mem_ball1.2 hz)
  rw [hp_hpi hw hw'] at h1
  have h2 := dd_map k1 k2 (a := 0) (b := hpi y y') (by simp) hz
  rw [k4, h1] at h2
  refine h2.trans ?_
  have h3 : ‖hpi y y'‖ ≤ 1 / 4 / Real.log 2 := by
    have e1 : ‖y' - y‖ ≤ 1 / 2 := by
      have : y' - y = ((θ - θ' : ℝ) : ℂ) * I := by rw [hy, hy']; push_cast; ring
      rw [this, norm_mul, norm_I, mul_one, norm_real]; exact h
    have e2 : 2 * Real.log 2 ≤ ‖y' + conj y‖ := by
      refine le_trans ?_ (re_le_norm _)
      rw [add_re, conj_re, hre, hre]; linarith
    rw [hpi, norm_div, div_div, div_le_div_iff₀ (by linarith) (by positivity)]
    nlinarith
  have h4 : ‖hpi y y'‖ ≤ 0.37 := h3.trans (by rw [div_le_iff₀ hl0]; linarith)
  rw [← Real.exp_le_exp, exp_dd_zero hz, Pick.E, div_le_iff₀ (by linarith)]
  nlinarith [Real.exp_one_gt_d9]

/-- nearby points of the arm -/
lemma dd_arm' {s s' : ℝ} (hs : 0 < s) (hss : s ≤ s') : dd (G.A ((2 * π * s : ℝ) : ℂ)) (G.A ((2 * π * s' : ℝ) : ℂ)) ≤ ∫ t in s..s', G.D.vel 1 t := by
  rw [G.A_arm hs, G.A_arm (hs.trans_le hss)]; exact dd_arm G.D hs hss

/-- a `1`-net of `Σ₀` in the based disk, with `C log (10 k)` points -/
lemma net₀ (hC : 1 ≤ C) : ∃ K₁ : ℝ, 1 ≤ K₁ ∧ ∀ G : Dyn C, ∃ Ys : Finset ℂ, (Ys : Set ℂ) ⊆ Yl ∧ (Ys.card : ℝ) ≤ K₁ * Real.log (10 * G.D.k) ∧
    ∀ y ∈ Yl, ∃ y' ∈ Ys, dd (G.A y) (G.A y') ≤ 1 := by
  classical
  obtain ⟨K, hK, hI⟩ := arm_int hC
  refine ⟨K + 17, by linarith, fun G => ?_⟩
  have hpi := Real.pi_pos
  have hk2 : (2 : ℝ) ≤ G.D.k := by exact_mod_cast G.D.two_le
  have hlog : 1 ≤ Real.log (10 * G.D.k) := by
    rw [Real.le_log_iff_exp_le (by positivity)]; linarith [Real.exp_one_lt_d9]
  set V : ℝ → ℝ := fun s => ∫ t in s..s₀, G.D.vel 1 t with hV
  have hV0 : ∀ s, 0 < s → s ≤ s₀ → 0 ≤ V s := fun s hs hs' =>
    intervalIntegral.integral_nonneg hs' fun t ht => G.D.vel_nonneg 1 (hs.trans_le ht.1)
  have hVd : ∀ s s', 0 < s → s ≤ s' → s' ≤ s₀ → dd (G.A ((2 * π * s : ℝ) : ℂ)) (G.A ((2 * π * s' : ℝ) : ℂ)) ≤ V s - V s' := fun s s' h1 h2 h3 => by
    refine (G.dd_arm' h1 h2).trans (le_of_eq ?_)
    have := intervalIntegral.integral_add_adjacent_intervals (vel_int G.D h1 h2) (vel_int G.D (h1.trans_le h2) h3)
    simp only [hV]; linarith
  set m := ⌊K * Real.log (10 * G.D.k)⌋₊ with hm
  -- one point in each class
  let S : ℕ → Set ℝ := fun j => {s | 0 < s ∧ s ≤ s₀ ∧ ⌊V s⌋₊ = j}
  let pt : ℕ → ℝ := fun j => if h : (S j).Nonempty then h.choose else 0
  have hpt : ∀ j, (S j).Nonempty → pt j ∈ S j := fun j h => by simp only [pt, dite_eq_left h]; exact h.choose_spec
  have hpt0 : ∀ j, 0 ≤ pt j ∧ pt j ≤ s₀ := fun j => by
    by_cases h : (S j).Nonempty
    · exact ⟨(hpt j h).1.le, (hpt j h).2.1⟩
    · simp only [pt, dite_eq_right h]; exact ⟨le_rfl, s₀_pos.le⟩
  set Y₁ : Finset ℂ := (Finset.range (m + 1)).image fun j => ((2 * π * pt j : ℝ) : ℂ)
  set Y₂ : Finset ℂ := (Finset.range 14).image fun j : ℕ => (Real.log 2 : ℂ) - ((min (j / 2 : ℝ) (2 * π) : ℝ) : ℂ) * I
  refine ⟨insert 0 (Y₁ ∪ Y₂), ?_, ?_, ?_⟩
  · intro y hy
    rw [Finset.mem_coe, Finset.mem_insert, Finset.mem_union] at hy
    rcases hy with rfl | hy | hy
    · exact Or.inl ⟨0, ⟨le_rfl, Real.log_nonneg one_le_two⟩, by simp⟩
    · obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hy
      refine Or.inl ⟨_, ⟨by have := (hpt0 j).1; positivity, ?_⟩, rfl⟩
      rw [← two_pi_s₀]; have := (hpt0 j).2; gcongr
    · obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hy
      exact Or.inr ⟨_, ⟨by positivity, min_le_right _ _⟩, rfl⟩
  · have h1 : (insert 0 (Y₁ ∪ Y₂)).card ≤ (m + 1) + 14 + 1 := by
      have a1 := Finset.card_insert_le (0 : ℂ) (Y₁ ∪ Y₂)
      have a2 := Finset.card_union_le Y₁ Y₂
      have a3 : Y₁.card ≤ m + 1 := Finset.card_image_le.trans (by rw [Finset.card_range])
      have a4 : Y₂.card ≤ 14 := Finset.card_image_le.trans (by rw [Finset.card_range])
      omega
    have h2 : (m : ℝ) ≤ K * Real.log (10 * G.D.k) := Nat.floor_le (by positivity)
    have h3 : ((insert 0 (Y₁ ∪ Y₂)).card : ℝ) ≤ (m + 1) + 14 + 1 := by exact_mod_cast h1
    nlinarith
  · rintro y (⟨t, ht, rfl⟩ | ⟨θ, hθ, rfl⟩)
    · rcases eq_or_lt_of_le ht.1 with h | h
      · exact ⟨0, Finset.mem_insert_self _ _, by rw [← h, ofReal_zero, dd_self]; exact zero_le_one⟩
      · set s := t / (2 * π) with hs
        have hs0 : 0 < s := by positivity
        have e : 2 * π * s = t := by rw [hs]; field_simp
        have hs1 : s ≤ s₀ := by rw [hs, s₀]; have := ht.2; gcongr
        have hmem : s ∈ S ⌊V s⌋₊ := ⟨hs0, hs1, rfl⟩
        obtain ⟨p1, p2, p3⟩ := hpt _ ⟨s, hmem⟩
        have hr : ⌊V s⌋₊ ∈ Finset.range (m + 1) := by
          rw [Finset.mem_range, Nat.lt_succ_iff]; exact Nat.floor_le_floor (hI G.D s s₀ hs0 hs1 le_rfl)
        refine ⟨((2 * π * pt ⌊V s⌋₊ : ℝ) : ℂ), Finset.mem_insert_of_mem (Finset.mem_union_left _ (Finset.mem_image.2 ⟨_, hr, rfl⟩)), ?_⟩
        rw [← e]
        have q1 := Nat.floor_le (hV0 s hs0 hs1)
        have q2 := Nat.lt_floor_add_one (V s)
        have q3 := Nat.floor_le (hV0 _ p1 p2)
        have q4 := Nat.lt_floor_add_one (V (pt ⌊V s⌋₊))
        rw [p3] at q3 q4
        rcases le_total s (pt ⌊V s⌋₊) with h' | h'
        · exact (hVd _ _ hs0 h' p2).trans (by linarith)
        · rw [dd_comm]; exact (hVd _ _ p1 h' hs1).trans (by linarith)
    · have h1 : ⌊2 * θ⌋₊ < 14 := by
        rw [Nat.floor_lt (by linarith [hθ.1])]; have := Real.pi_lt_d2; push_cast; linarith [hθ.2]
      have h2 := Nat.floor_le (show 0 ≤ 2 * θ by linarith [hθ.1])
      have h3 := Nat.lt_floor_add_one (2 * θ)
      refine ⟨_, Finset.mem_insert_of_mem (Finset.mem_union_right _ (Finset.mem_image.2 ⟨⌊2 * θ⌋₊, Finset.mem_range.2 h1, rfl⟩)), ?_⟩
      refine G.dd_circle ?_
      rw [min_eq_left (by linarith [hθ.2]), abs_le]; constructor <;> linarith

/-- **the net of `Σ_h`**: `C 2^h log (10 k)` points, counted over `Σ₀` with at most `2^h` preimages at each point -/
theorem net (hC : 1 ≤ C) : ∃ K₁ : ℝ, 1 ≤ K₁ ∧ ∀ (G : Dyn C) (h : ℕ), ∃ N : Finset ℂ, (N : Set ℂ) ⊆ Sh (2 ^ h) ∧
    (N.card : ℝ) ≤ 2 ^ h * (K₁ * Real.log (10 * G.D.k)) ∧
      ∀ P : ℂ → ℂ, Univ (G.Wm (h * G.n))ᶜ P → ∀ b ∈ Sh (2 ^ h), ∃ b' ∈ N, Near P 1 (G.β 1 b) (G.β 1 b') := by
  classical
  obtain ⟨K₁, hK₁, hnet⟩ := net₀ hC
  refine ⟨K₁, hK₁, fun G h => ?_⟩
  obtain ⟨Ys, h1, h2, h3⟩ := hnet G
  have hM : 0 < 2 ^ h := by positivity
  set R : Finset ℂ := (Polynomial.nthRoots (2 ^ h) (1 : ℂ)).toFinset with hR
  have hRmem : ∀ ζ : ℂ, ζ ∈ R ↔ ζ ^ 2 ^ h = 1 := fun ζ => by rw [hR, Multiset.mem_toFinset, Polynomial.mem_nthRoots hM]
  have hRc : R.card ≤ 2 ^ h := (Multiset.toFinset_card_le _).trans (Polynomial.card_nthRoots _ _)
  have hpow : ∀ ζ y : ℂ, ζ ^ 2 ^ h = 1 → (ζ * exp (-y / 2 ^ h)) ^ 2 ^ h = exp (-y) := fun ζ y hζ => by
    rw [mul_pow, hζ, one_mul, ← exp_natCast_mul]; congr 1; push_cast; field_simp
  refine ⟨(R ×ˢ Ys).image fun x => x.1 * exp (-x.2 / 2 ^ h), fun b hb => ?_, ?_, fun P hP b hb => ?_⟩
  · obtain ⟨⟨ζ, y⟩, hx, rfl⟩ := Finset.mem_image.1 hb
    obtain ⟨hx1, hx2⟩ := Finset.mem_product.1 hx
    rw [Sh, mem_ofPred_eq, hpow _ _ ((hRmem _).1 hx1)]; exact Yl_S₀ (h1 hx2)
  · refine le_trans (Nat.cast_le.2 Finset.card_image_le) ?_
    rw [Finset.card_product, Nat.cast_mul]
    have : (R.card : ℝ) ≤ 2 ^ h := by exact_mod_cast hRc
    gcongr
  · obtain ⟨y, hy, hyb⟩ := exists_Yl (show b ^ 2 ^ h ∈ S₀ from hb)
    set ζ := b / exp (-y / 2 ^ h) with hζ
    have hζb : ζ * exp (-y / 2 ^ h) = b := div_mul_cancel₀ _ (exp_ne_zero _)
    have hζ1 : ζ ^ 2 ^ h = 1 := by
      have : exp (-y / 2 ^ h) ^ 2 ^ h = exp (-y) := by have := hpow 1 y (one_pow _); rwa [one_mul] at this
      rw [hζ, div_pow, this, hyb, div_self (pow_ne_zero _ (Sh_norm hM hb).2)]
    obtain ⟨y', hy', hd⟩ := h3 y hy
    obtain ⟨T, t1, -, -, t4, t5⟩ := G.spoke h hP hζ1
    have hy'' := Yl_Hr (h1 hy')
    refine ⟨_, Finset.mem_image.2 ⟨(ζ, y'), Finset.mem_product.2 ⟨(hRmem _).2 hζ1, hy'⟩, rfl⟩, T (G.A y), T (G.A y'),
      t1 _ (G.A_lt (Yl_Hr hy)), t1 _ (G.A_lt hy''), by rw [t5 _ (Yl_Hr hy), hζb], t5 _ hy'', ?_⟩
    rw [t4 _ _ (G.A_lt (Yl_Hr hy)) (G.A_lt hy'')]; exact hd

/-! ### The distance of the disks `Δ_i` -/

/-- **the disks `Δ_i` are far from `Σ_h`**: `d_Y(Δ_i ∩ Y, Σ_h) ≥ h log 2 - C`. -/
theorem sep (hU : Uniformization) (hC : 1 ≤ C) {i : ℤ} {h : ℕ} {P : ℂ → ℂ} (hP : Univ (G.Wm (h * G.n))ᶜ P) {S : ℝ}
    {z b : ℂ} (hz : z ∈ G.Δ i) (hb : b ∈ Sh (2 ^ h)) (hS : Near P S z (G.β 1 b)) : 2 ^ h * Real.log 2 ≤ 4 * π * C * Real.exp S := by
  obtain ⟨b₁, hb₁, rfl⟩ := G.disk i hz
  obtain ⟨u, v, hu, hv, hPu, hPv, hd⟩ := hS
  have hb₁n := mem_ball_zero_iff.1 hb₁
  have hM : 0 < 2 ^ h := by positivity
  have hπ := Real.pi_pos
  have hC0 : 0 < C := by linarith
  have hb0 : b₁ ≠ 0 := fun h0 => by
    have h1 := hP.maps (mem_ball1.2 hu)
    rw [hPu, h0, G.β_zero] at h1
    exact h1 (G.W_sub _ ⟨i, rfl⟩)
  obtain ⟨p, hpc⟩ := hU.chart G.W G.W_finite G.W_nontrivial (G.w i) ⟨i, rfl⟩
  obtain ⟨Fc, c1, c2, c3, c4, -, c6, -⟩ := hpc.compare ⟨i, rfl⟩ (G.β_diff i) (G.β_zero i)
    fun x hx hx0 => G.β_w i x (mem_ball1.1 hx).le hx0
  set x := b₁ ^ 2 ^ h with hx
  have hx1 : ‖x‖ ≤ (1 / 2) ^ 2 ^ h := by rw [hx, norm_pow]; gcongr
  have hx1' : ‖x‖ < 1 := lt_of_le_of_lt hx1 (pow_lt_one₀ (by norm_num) (by norm_num) hM.ne')
  have hx0 : x ≠ 0 := pow_ne_zero _ hb0
  set t := Fc x with ht
  have ht0 : t ≠ 0 := c3 x (mem_ball1.2 hx1') hx0
  have htn : ‖t‖ ≤ (1 / 2) ^ 2 ^ h := (c6 x (mem_ball1.2 hx1')).trans hx1
  -- the height of the first end
  set y₁ := -log t with hy₁
  have hy₁e : exp (-y₁) = t := by rw [hy₁, neg_neg, exp_log ht0]
  have hy₁r : 2 ^ h * Real.log 2 ≤ y₁.re := by
    rw [hy₁, neg_re, log_re]
    have := Real.log_le_log (norm_pos_iff.2 ht0) htn
    rw [Real.log_pow, one_div, Real.log_inv] at this
    push_cast at this; linarith
  have hl2 := Real.log_pos (one_lt_two (α := ℝ))
  have hy₁0 : 0 < y₁.re := lt_of_lt_of_le (by positivity) hy₁r
  have hq1 : (fun z => (G.Q (h * G.n)).eval (P z)) u = p (exp (-hp y₁ 0)) := by
    simp only []; rw [G.Q_eval, hPu, G.F_iter h i (by linarith), hp_zero, hy₁e, ht, c4 x (mem_ball1.2 hx1')]
  obtain ⟨T, k1, k2, k3, k4, k5⟩ := transfer (G.univ_Q _ hP) (hpc.univ hy₁0) hu (b := 0) (by simp) hq1.symm
  have hv' := mem_ball1.1 (k2 (mem_ball1.2 hv))
  have hd' : dd 0 (T v) ≤ S := by rw [← k4, k5 _ _ hu hv]; exact hd
  -- the height of the second end
  set y₂ := hp y₁ (T v) with hy₂
  have hy₂0 : 0 < y₂.re := hp_re hy₁0 hv'
  have hp2 : p (exp (-y₂)) = G.β 1 (b ^ 2 ^ h) := by
    rw [hy₂, k3 v hv, G.Q_eval, hPv, G.F_iter h 1 (Sh_norm hM hb).1]
  have hinj := G.inj_at_arm hC hb (hpc.univ hy₂0) (by simp only [hp_zero]; exact hp2)
  have hy₂b : y₂.re ≤ 4 * π * C := by
    set y₃ := y₂ + 2 * π * I with hy₃
    have hy₃r : y₃.re = y₂.re := by simp [hy₃]
    have hy₃0 : 0 < y₃.re := by rw [hy₃r]; exact hy₂0
    have hlt := hpi_lt hy₂0 hy₃0
    have hne : hpi y₂ y₃ ≠ 0 := by
      rw [hpi]
      refine div_ne_zero ?_ (hpi_den hy₂0 hy₃0)
      rw [hy₃, add_sub_cancel_left]; exact two_pi_I_ne_zero
    have hge : 1 / (4 * C) ≤ ‖hpi y₂ y₃‖ := by
      by_contra! hc
      refine hne (hinj (mem_ball_zero_iff.2 hc) (mem_ball_self (by positivity)) ?_)
      simp only [hp_hpi hy₂0 hy₃0, hp_zero]
      rw [hy₃, neg_add, exp_add, exp_neg (2 * π * I), exp_two_pi_mul_I, inv_one, mul_one]
    have h1 : ‖hpi y₂ y₃‖ ≤ 2 * π / (2 * y₂.re) := by
      rw [hpi, norm_div, hy₃, add_sub_cancel_left]
      have e1 : ‖(2 * π * I : ℂ)‖ = 2 * π := by simp [abs_of_pos hπ]
      rw [e1]
      refine div_le_div_of_nonneg_left (by positivity) (by positivity) ((le_of_eq ?_).trans (re_le_norm _))
      simp; ring
    have h2 := hge.trans h1
    rw [div_le_div_iff₀ (by positivity) (by positivity)] at h2
    linarith
  -- comparison of the heights
  have hE : y₁.re ≤ y₂.re * Pick.E (T v) := by
    have h1 : y₁.re * (1 - ‖T v‖) / (1 + ‖T v‖) ≤ y₂.re := by
      have h2 := normSq_pos.2 (one_sub_ne hv')
      have h3 : y₂.re = y₁.re * (1 - ‖T v‖ ^ 2) / normSq (1 - T v) := by
        rw [hy₂, hp, div_re, ← add_div, Complex.sq_norm, normSq_apply (T v)]
        congr 1
        simp only [add_re, add_im, mul_re, mul_im, conj_re, conj_im, sub_re, sub_im, one_re, one_im]
        ring
      have h4 : normSq (1 - T v) ≤ (1 + ‖T v‖) ^ 2 := by
        rw [normSq_eq_norm_sq]
        have := norm_sub_le 1 (T v); rw [norm_one] at this; gcongr
      have h5 := norm_nonneg (T v)
      rw [h3, div_le_div_iff₀ (by positivity) h2]
      calc y₁.re * (1 - ‖T v‖) * normSq (1 - T v) ≤ y₁.re * (1 - ‖T v‖) * (1 + ‖T v‖) ^ 2 := by
            have : 0 ≤ 1 - ‖T v‖ := by linarith
            gcongr
        _ = _ := by ring
    have h5 := norm_nonneg (T v)
    have h6 : 0 < 1 - ‖T v‖ := by linarith
    rw [div_le_iff₀ (by positivity)] at h1
    rw [Pick.E, ← mul_div_assoc, le_div_iff₀ h6]; exact h1
  have hES : Pick.E (T v) ≤ Real.exp S := by rw [← exp_dd_zero hv']; exact Real.exp_le_exp.2 hd'
  have hE0 := Pick.E_pos hv'
  calc _ ≤ y₁.re := hy₁r
    _ ≤ y₂.re * Pick.E (T v) := hE
    _ ≤ _ := by gcongr

end Dyn
end MLC.ArmLoop

end PartK
