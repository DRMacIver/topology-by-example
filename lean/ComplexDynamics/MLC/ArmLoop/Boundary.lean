/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Powers

@[expose] public section

/-! # ArmLoop, Boundary

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartT

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center MLC.LoopLength

lemma pow_exp (m : ℕ) (y : ℂ) : exp ((2 : ℂ) ^ m * y) = exp y ^ 2 ^ m := by rw [← exp_natCast_mul]; push_cast; rfl

lemma two_pow_mul_Hr {m : ℕ} {y : ℂ} (hy : y ∈ Hr) : (2 : ℂ) ^ m * y ∈ Hr := by
  rw [Hr, mem_ofPred_eq, show (2 : ℂ) ^ m = ((2 ^ m : ℝ) : ℂ) by push_cast; rfl, re_ofReal_mul]; exact mul_nonneg (by positivity) hy

/-- the points over a point of the closed exterior, in polar coordinates -/
lemma polar_root {m : ℕ} {s θ : ℝ} {w : ℂ} (h : w ^ 2 ^ m = exp (s + 2 * π * θ * I)) :
    ∃ ϑ : ℝ, w = exp ((s / 2 ^ m : ℝ) + 2 * π * ϑ * I) ∧ ∃ k : ℤ, 2 ^ m * ϑ = θ + k := by
  have hM : 2 ^ m ≠ 0 := by positivity
  have hMr : (0 : ℝ) < 2 ^ m := by positivity
  have h1 : ‖w‖ = Real.exp (s / 2 ^ m) := by
    refine (pow_left_inj₀ (norm_nonneg _) (Real.exp_pos _).le hM).1 ?_
    rw [← norm_pow, h, Rays.exp_ray_norm, ← Real.exp_natCast_mul]; congr 1; push_cast; field_simp
  have hw0 : (‖w‖ : ℂ) ≠ 0 := by rw [h1]; exact_mod_cast (Real.exp_pos _).ne'
  obtain ⟨ϑ, hϑ⟩ := exists_ex (z := w / ‖w‖) (by rw [norm_div, norm_real, norm_norm, div_self (by exact_mod_cast hw0)])
  have h2 : w = exp ((s / 2 ^ m : ℝ) + 2 * π * ϑ * I) := by rw [exp_ray, hϑ, ← h1, mul_div_cancel₀ _ hw0]
  refine ⟨ϑ, h2, ex_eq.1 ?_⟩
  have h3 : exp ((s / 2 ^ m : ℝ) + 2 * π * ϑ * I) ^ 2 ^ m = exp (s + 2 * π * (2 ^ m * ϑ : ℝ) * I) := by
    rw [← exp_natCast_mul]; congr 1; push_cast; field_simp
  rw [← h2, h, exp_ray, exp_ray] at h3
  exact (mul_left_cancel₀ (by exact_mod_cast (Real.exp_pos s).ne') h3).symm

namespace Rays
variable {C p : ℝ} {G : Rays C p}

lemma IsPl.mem_bd {a b : ℝ} {g : ℂ → ℂ} {l : ℕ} {gl H : ℂ → ℂ} (h : G.IsPl a b g l gl H) {x : ℂ} :
    x ∈ frontier (G.Pl a b l) ↔ ∃ y : ℂ, y.re = 0 ∧ H y = x := by
  rw [← h.bd]; constructor
  · rintro ⟨z, hz, rfl⟩
    have hz1 := mem_sphere_zero_iff_norm.1 hz
    have hz0 : z ≠ 0 := fun h0 => by rw [h0, norm_zero] at hz1; norm_num at hz1
    obtain ⟨k1, k2, -⟩ := exists_pow_log l hz0 hz1.le
    refine ⟨_, ?_, by rw [h.Hgl _ k1, k2]⟩
    rw [show (2 : ℂ) ^ l = ((2 ^ l : ℝ) : ℂ) by push_cast; rfl, neg_re, re_ofReal_mul, Complex.log_re, hz1, Real.log_one, mul_zero, neg_zero]
  · rintro ⟨y, hy, rfl⟩
    refine ⟨exp (-y / 2 ^ l), ?_, (h.Hgl y hy.ge).symm⟩
    rw [mem_sphere_zero_iff_norm, norm_exp, show (-y / 2 ^ l : ℂ) = ((1 / 2 ^ l : ℝ) : ℂ) * -y by push_cast; ring, re_ofReal_mul, neg_re, hy]
    simp

/-- **lifting of paths in `∂P₀` to `Γ_l`** -/
lemma IsPl.path (hU : Uniformization) {a b : ℝ} {g : ℂ → ℂ} (hg : G.IsCap a b g) {l : ℕ} {gl H : ℂ → ℂ} (h : G.IsPl a b g l gl H) {ω : ℝ → ℂ}
    (hω : ContinuousOn ω (Icc 0 1)) (hωH : ∀ t ∈ Icc (0 : ℝ) 1, ω t ∈ Hr)
    (hs : ∀ t ∈ Icc (0 : ℝ) 1, G.ψ (exp (2 ^ (l * G.n) * ω t)) ∈ g '' sphere 0 1) {t₀ : ℝ} (ht₀ : t₀ ∈ Icc (0 : ℝ) 1)
    (h0 : G.ψ (exp (ω t₀)) ∈ frontier (G.Pl a b l)) : ∀ t ∈ Icc (0 : ℝ) 1, G.ψ (exp (ω t)) ∈ frontier (G.Pl a b l) := by
  have hq : ∀ t ∈ Icc (0 : ℝ) 1, (f G.c)^[l * G.n] (G.ψ (exp (ω t))) = G.ψ (exp (2 ^ (l * G.n) * ω t)) := fun t ht => by
    rw [G.ψ_iter _ (one_le_exp (hωH t ht)), pow_exp]
  obtain ⟨s, hsc, hsi⟩ := inv_cont (isCompact_closedBall 0 1) hg.cont hg.inj
  have hc1 : ContinuousOn (fun t => G.ψ (exp (2 ^ (l * G.n) * ω t))) (Icc 0 1) :=
    G.ψ_exp_cont.comp (f := fun t => (2 : ℂ) ^ (l * G.n) * ω t) (continuousOn_const.mul hω) fun t ht => two_pow_mul_Hr (hωH t ht)
  set J : ℝ → ℂ := fun t => s (G.ψ (exp (2 ^ (l * G.n) * ω t))) with hJ
  have hJc : ContinuousOn J (Icc 0 1) := hsc.comp hc1 fun t ht => image_mono sphere_subset_closedBall (hs t ht)
  have hJs : ∀ t ∈ Icc (0 : ℝ) 1, ‖J t‖ = 1 ∧ g (J t) = G.ψ (exp (2 ^ (l * G.n) * ω t)) := fun t ht => by
    obtain ⟨z, hz, hze⟩ := hs t ht
    have : J t = z := by rw [hJ]; simp only; rw [← hze, hsi z (sphere_subset_closedBall hz)]
    rw [this]; exact ⟨mem_sphere_zero_iff_norm.1 hz, hze⟩
  obtain ⟨Λ, hΛ, hΛe⟩ := exists_log_path hJc (q := 0) fun t ht h0 => by
    have := (hJs t ht).1; rw [h0, norm_zero] at this; norm_num at this
  simp only [sub_zero] at hΛe
  have hΛr : ∀ t ∈ Icc (0 : ℝ) 1, (Λ t).re = 0 := fun t ht => by
    have := (hJs t ht).1; rw [← hΛe t ht, norm_exp] at this; exact Real.exp_eq_one_iff _ |>.1 this
  obtain ⟨y₀, hy₀, hHy₀⟩ := h.mem_bd.1 h0
  have hex : exp (Λ t₀) = exp (-y₀) := by
    rw [hΛe t₀ ht₀]
    refine hg.inj (mem_closedBall_zero_iff.2 (hJs t₀ ht₀).1.le) (mem_closedBall_zero_iff.2 (by rw [norm_exp_neg, hy₀]; simp)) ?_
    rw [(hJs t₀ ht₀).2, ← hq t₀ ht₀, ← hHy₀, h.HF y₀ hy₀.ge]
  obtain ⟨k, hk⟩ := exp_eq_exp_iff_exists_int.1 hex
  set y : ℝ → ℂ := fun t => -Λ t + k * (2 * π * I) with hy
  have hyr : ∀ t ∈ Icc (0 : ℝ) 1, (y t).re = 0 := fun t ht => by
    rw [hy]; simp only
    rw [show (k * (2 * π * I) : ℂ) = ((k * (2 * π) : ℝ) : ℂ) * I by push_cast; ring, add_re, mul_I_re, ofReal_im, neg_re, hΛr t ht]; ring
  have hye : ∀ t ∈ Icc (0 : ℝ) 1, exp (-y t) = J t := fun t ht => by
    rw [← hΛe t ht, hy]; simp only
    rw [neg_add, neg_neg, exp_add, ← neg_mul, ← Int.cast_neg, exp_int_mul_two_pi_mul_I, mul_one]
  have hyH : ∀ t ∈ Icc (0 : ℝ) 1, y t ∈ Hr := fun t ht => (hyr t ht).ge
  have hy0 : y t₀ = y₀ := by rw [hy]; simp only; linear_combination -hk
  obtain ⟨P, hP⟩ := G.exists_Y hU (l * G.n)
  have key := lift_eq (convex_Icc (0 : ℝ) 1).isPreconnected (q := (f G.c)^[l * G.n]) (f := fun t => H (y t)) (g := fun t => G.ψ (exp (ω t)))
    (h.Hc.comp (hΛ.neg.add continuousOn_const) hyH) (G.ψ_exp_cont.comp hω hωH) (fun t ht => G.iter_inj_near _ hP (h.HY _ (hyH t ht)))
    (fun t ht => by rw [h.HF _ (hyH t ht), hye t ht, hq t ht, (hJs t ht).2]) ht₀ (by simp only [hy0, hHy₀])
  exact fun t ht => h.mem_bd.2 ⟨y t, hyr t ht, key t ht⟩

lemma ray_scale (m : ℕ) (s ϑ : ℝ) : (2 : ℂ) ^ m * ((s / 2 ^ m : ℝ) + 2 * π * ϑ * I) = s + 2 * π * (2 ^ m * ϑ : ℝ) * I := by
  have : (2 : ℂ) ^ m ≠ 0 := pow_ne_zero _ two_ne_zero
  push_cast; field_simp

lemma exp_congr_angle {s θ θ' : ℝ} (h : ex θ = ex θ') : exp (s + 2 * π * θ * I) = exp (s + 2 * π * θ' * I) := by rw [exp_ray, exp_ray, h]

/-- the points of `Γ_l` over `α` are the points `x (j / 2^l)` -/
lemma IsPl.vertex {a b : ℝ} (hc : G.Cons 1 a b) {g : ℂ → ℂ} (hg : G.IsCap a b g) {l : ℕ} {gl H : ℂ → ℂ} (h : G.IsPl a b g l gl H) :
    (∀ j : ℕ, G.β 1 (ex (j / 2 ^ l)) ∈ frontier (G.Pl a b l)) ∧
      ∀ x ∈ frontier (G.Pl a b l), (f G.c)^[l * G.n] x = G.β 1 1 → ∃ j : ℕ, j < 2 ^ l ∧ x = G.β 1 (ex (j / 2 ^ l)) := by
  classical
  have hMr : (0 : ℝ) < 2 ^ l := by positivity
  obtain ⟨ζ₀, hζ₀, hζe⟩ : G.β 1 1 ∈ g '' sphere 0 1 := by
    rw [hg.sphere]; exact ⟨0, ⟨le_rfl, zero_le_one⟩, a, ⟨le_rfl, hc.lt.le⟩, Or.inl rfl, by rw [exp_ray_zero, hc.land_a]⟩
  have hζ1 := mem_sphere_zero_iff_norm.1 hζ₀
  have hx : ∀ j : ℕ, ∃ x : ℂ, ‖x‖ = 1 ∧ x ^ 2 ^ l = ζ₀ ∧ gl x = G.β 1 (ex (j / 2 ^ l)) := fun j => by
    have h1 : G.β 1 (ex (j / 2 ^ l)) ∈ closure (G.Pl a b l) := by
      refine closure_mono h.basin ?_
      have h2 : ContinuousOn (G.β 1) (closure (Metric.ball 0 1)) := by rw [closure_ball (0 : ℂ) one_ne_zero]; exact G.β_cont 1
      refine h2.image_closure ⟨_, ?_, rfl⟩
      rw [closure_ball (0 : ℂ) one_ne_zero]; exact mem_closedBall_zero_iff.2 (norm_ex _).le
    rw [← h.closed] at h1
    obtain ⟨x, hx, hxe⟩ := h1
    have hx1 := mem_closedBall_zero_iff.1 hx
    have h3 : g (x ^ 2 ^ l) = g ζ₀ := by
      rw [← h.model x hx1, hxe, G.F_iter l 1 (norm_ex _).le, hζe, ex_pow]; congr 1
      exact ex_eq_one.2 ⟨j, by push_cast; field_simp⟩
    have h4 := hg.inj (mem_closedBall_zero_iff.2 (by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) hx1)) (sphere_subset_closedBall hζ₀) h3
    refine ⟨x, ?_, h4, hxe⟩
    rw [← h4, norm_pow] at hζ1
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) (by positivity)).1 hζ1
  choose x hx1 hx2 hx3 using hx
  refine ⟨fun j => by rw [← h.bd]; exact ⟨x j, mem_sphere_zero_iff_norm.2 (hx1 j), hx3 j⟩, fun z hz hzα => ?_⟩
  rw [← h.bd] at hz
  obtain ⟨z, hz, rfl⟩ := hz
  have hz1 := mem_sphere_zero_iff_norm.1 hz
  have hzζ : z ^ 2 ^ l = ζ₀ := by
    rw [h.model z hz1.le, ← hζe] at hzα
    exact hg.inj (mem_closedBall_zero_iff.2 (by rw [norm_pow, hz1, one_pow])) (sphere_subset_closedBall hζ₀) hzα
  have hinj : InjOn x (Finset.range (2 ^ l) : Set ℕ) := fun i hi j hj hij => by
    have h1 : ex (i / 2 ^ l) = ex (j / 2 ^ l) := G.β_inj 1 (mem_closedBall_zero_iff.2 (norm_ex _).le) (mem_closedBall_zero_iff.2 (norm_ex _).le)
      (by rw [← hx3, ← hx3, hij])
    obtain ⟨m, hm⟩ := ex_eq.1 h1
    have h2 : (i : ℝ) = j + m * 2 ^ l := by field_simp at hm; linarith
    have h3 : (i : ℤ) = j + m * 2 ^ l := by exact_mod_cast h2
    have h4 : (i : ℤ) < 2 ^ l := by exact_mod_cast Finset.mem_range.1 hi
    have h5 : (j : ℤ) < 2 ^ l := by exact_mod_cast Finset.mem_range.1 hj
    have h6 : m = 0 := by
      have h7 : (0 : ℤ) < 2 ^ l := by positivity
      by_contra hne
      rcases lt_or_gt_of_ne hne with h8 | h8
      · have : m * 2 ^ l ≤ -1 * 2 ^ l := by gcongr; omega
        omega
      · have : 1 * 2 ^ l ≤ m * 2 ^ l := by gcongr; omega
        omega
    rw [h6] at h3; omega
  have hsub : (Finset.range (2 ^ l)).image x ⊆ (Polynomial.nthRoots (2 ^ l) ζ₀).toFinset := fun y hy => by
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hy
    rw [Multiset.mem_toFinset, Polynomial.mem_nthRoots (by positivity)]; exact hx2 j
  have heq := Finset.eq_of_subset_of_card_le hsub (by
    rw [Finset.card_image_of_injOn hinj, Finset.card_range]
    exact (Multiset.toFinset_card_le _).trans (Polynomial.card_nthRoots _ _))
  have hzm : z ∈ (Polynomial.nthRoots (2 ^ l) ζ₀).toFinset := by
    rw [Multiset.mem_toFinset, Polynomial.mem_nthRoots (by positivity)]; exact hzζ
  rw [← heq] at hzm
  obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hzm
  exact ⟨j, Finset.mem_range.1 hj, hx3 j⟩

/-- the side with a point on it starts at a point `x (j / 2^l)` -/
lemma IsPl.side_start (hU : Uniformization) {a b : ℝ} (hc : G.Cons 1 a b) {g : ℂ → ℂ} (hg : G.IsCap a b g) {l : ℕ} {gl H : ℂ → ℂ}
    (h : G.IsPl a b g l gl H) {σ : ℝ} (hσ : σ = a ∨ σ = b) {s ϑ : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (hϑ : ex (2 ^ (l * G.n) * ϑ) = ex σ)
    (hx : G.ψ (exp ((s / 2 ^ (l * G.n) : ℝ) + 2 * π * ϑ * I)) ∈ frontier (G.Pl a b l)) :
    ∃ j : ℕ, j < 2 ^ l ∧ G.ψ (ex ϑ) = G.β 1 (ex (j / 2 ^ l)) := by
  have hσl : G.ψ (ex σ) = G.β 1 1 := by rcases hσ with rfl | rfl; exacts [hc.land_a, hc.land_b]
  have hσm : σ ∈ Icc a b := by rcases hσ with rfl | rfl; exacts [⟨le_rfl, hc.lt.le⟩, ⟨hc.lt.le, le_rfl⟩]
  have hσ' : ∀ s' : ℝ, σ = a ∨ σ = b ∨ s' = 1 := fun _ => hσ.elim Or.inl fun h => Or.inr (Or.inl h)
  have key := h.path hU hg (ω := fun t : ℝ => ((t * s / 2 ^ (l * G.n) : ℝ) + 2 * π * ϑ * I : ℂ)) (by fun_prop)
    (fun t ht => ray_Hr (by have := hs.1; have := ht.1; positivity) ϑ) (fun t ht => by
      rw [ray_scale, exp_congr_angle hϑ, hg.sphere]
      exact ⟨t * s, ⟨mul_nonneg ht.1 hs.1, by nlinarith [ht.1, ht.2, hs.1, hs.2]⟩, σ, hσm, hσ' _, rfl⟩) (t₀ := 1) ⟨zero_le_one, le_rfl⟩
    (by simpa only [one_mul] using hx) 0 ⟨le_rfl, zero_le_one⟩
  simp only [zero_mul, zero_div] at key
  rw [exp_ray_zero] at key
  refine (h.vertex hc hg).2 _ key ?_
  rw [G.ψ_iter _ (norm_ex _).ge, ex_pow]; push_cast; rw [hϑ, hσl]

/-- **[Jas26b, Lemma 11.5], second part**: the curve `Γ_l = ∂P_l` consists of the points `x (j / 2^l)`, of the arcs of the rays `R^±_{j/2^l}` from
these points up to the height `2^{-ln}`, and of arcs of the equipotential of this height, each of angular width `(b - a) / 2^{ln} < 2^{-ln}`, which
begin at the ends of the `2^l` rays `R^+_{j/2^l}`. The rays `R^±_φ` are the rays that land at `x (φ)` and that `F^l` maps to `R^±`. -/
theorem IsPl.boundary (hU : Uniformization) {a b : ℝ} (hc : G.Cons 1 a b) {g : ℂ → ℂ} (hg : G.IsCap a b g) {l : ℕ} {gl H : ℂ → ℂ}
    (h : G.IsPl a b g l gl H) (z : ℂ) : z ∈ frontier (G.Pl a b l) ↔ ∃ j : ℕ, j < 2 ^ l ∧ ∃ ϑ : ℝ, G.ψ (ex ϑ) = G.β 1 (ex (j / 2 ^ l)) ∧
      ∃ s ∈ Icc (0 : ℝ) 1, ((ex (2 ^ (l * G.n) * ϑ) = ex a ∨ ex (2 ^ (l * G.n) * ϑ) = ex b) ∧
          z = G.ψ (exp ((s / 2 ^ (l * G.n) : ℝ) + 2 * π * ϑ * I))) ∨
        (ex (2 ^ (l * G.n) * ϑ) = ex a ∧ z = G.ψ (exp ((1 / 2 ^ (l * G.n) : ℝ) + 2 * π * (ϑ + s * ((b - a) / 2 ^ (l * G.n)) : ℝ) * I))) := by
  set m := l * G.n with hm
  have hMr : (0 : ℝ) < 2 ^ m := by positivity
  have hab : 0 < b - a := by linarith [hc.lt]
  -- the path along a cap
  have cap : ∀ ϑ : ℝ, ex (2 ^ m * ϑ) = ex a → ∀ t₀ ∈ Icc (0 : ℝ) 1,
      G.ψ (exp ((1 / 2 ^ m : ℝ) + 2 * π * (ϑ + t₀ * ((b - a) / 2 ^ m) : ℝ) * I)) ∈ frontier (G.Pl a b l) → ∀ t ∈ Icc (0 : ℝ) 1,
      G.ψ (exp ((1 / 2 ^ m : ℝ) + 2 * π * (ϑ + t * ((b - a) / 2 ^ m) : ℝ) * I)) ∈ frontier (G.Pl a b l) := fun ϑ hϑ t₀ ht₀ h0 =>
    h.path hU hg (ω := fun t : ℝ => ((1 / 2 ^ m : ℝ) + 2 * π * (ϑ + t * ((b - a) / 2 ^ m) : ℝ) * I : ℂ)) (by fun_prop)
      (fun t ht => ray_Hr (by positivity) _) (fun t ht => by
        have e : ex (2 ^ m * (ϑ + t * ((b - a) / 2 ^ m))) = ex (a + t * (b - a)) := by
          rw [ex_add, ← hϑ, ← ex_add]; congr 1; field_simp
        rw [ray_scale, exp_congr_angle e, hg.sphere]
        exact ⟨1, ⟨zero_le_one, le_rfl⟩, _, ⟨by nlinarith [ht.1], by nlinarith [ht.2]⟩, Or.inr (Or.inr rfl), rfl⟩) ht₀ h0
  constructor
  · intro hz
    -- the image in `∂P₀`
    obtain ⟨y, hy, hyz⟩ := h.mem_bd.1 hz
    have h1 : (f G.c)^[m] z ∈ g '' sphere 0 1 := by
      rw [← hyz, h.HF y hy.ge]; exact ⟨_, mem_sphere_zero_iff_norm.2 (by rw [norm_exp_neg, hy]; simp), rfl⟩
    rw [hg.sphere] at h1
    obtain ⟨s, hs, θ, hθ, hcase, h2⟩ := h1
    obtain ⟨w, -, hw, rfl⟩ := G.ψ_root m (one_le_exp (ray_Hr hs.1 θ)) h2
    obtain ⟨ϑ, rfl, k, hk⟩ := polar_root hw
    have hϑ : ex (2 ^ m * ϑ) = ex θ := ex_eq.2 ⟨k, hk⟩
    rcases or_assoc.2 hcase with hθ' | rfl
    · obtain ⟨j, hj, h3⟩ := h.side_start hU hc hg hθ' hs hϑ hz
      exact ⟨j, hj, ϑ, h3, s, hs, Or.inl ⟨by rcases hθ' with rfl | rfl; exacts [Or.inl hϑ, Or.inr hϑ], rfl⟩⟩
    · set t := (θ - a) / (b - a) with ht
      have ht01 : t ∈ Icc (0 : ℝ) 1 := ⟨div_nonneg (by linarith [hθ.1]) hab.le, by rw [ht, div_le_one hab]; linarith [hθ.2]⟩
      set ϑa := ϑ + (a - θ) / 2 ^ m with hϑa
      have e1 : ϑ = ϑa + t * ((b - a) / 2 ^ m) := by rw [hϑa, ht]; field_simp; ring
      have e2 : ex (2 ^ m * ϑa) = ex a := by
        refine ex_eq.2 ⟨k, ?_⟩; rw [hϑa, mul_add, hk]; field_simp; ring
      have h4 := cap ϑa e2 t ht01 (by rw [← e1]; exact hz) 0 ⟨le_rfl, zero_le_one⟩
      rw [zero_mul, add_zero] at h4
      obtain ⟨j, hj, h5⟩ := h.side_start hU hc hg (Or.inl rfl) ⟨zero_le_one, le_rfl⟩ e2 h4
      exact ⟨j, hj, ϑa, h5, t, ht01, Or.inr ⟨e2, by rw [← e1]⟩⟩
  · rintro ⟨j, hj, ϑ, h1, s, hs, h2⟩
    have hstart : G.ψ (ex ϑ) ∈ frontier (G.Pl a b l) := by rw [h1]; exact (h.vertex hc hg).1 j
    have side : ∀ σ : ℝ, (σ = a ∨ σ = b) → ex (2 ^ m * ϑ) = ex σ → ∀ t ∈ Icc (0 : ℝ) 1,
        G.ψ (exp ((t / 2 ^ m : ℝ) + 2 * π * ϑ * I)) ∈ frontier (G.Pl a b l) := fun σ hσ hϑ => by
      have hσm : σ ∈ Icc a b := by rcases hσ with rfl | rfl; exacts [⟨le_rfl, hc.lt.le⟩, ⟨hc.lt.le, le_rfl⟩]
      refine h.path hU hg (ω := fun t : ℝ => ((t / 2 ^ m : ℝ) + 2 * π * ϑ * I : ℂ)) (by fun_prop)
        (fun t ht => ray_Hr (by have := ht.1; positivity) ϑ) (fun t ht => ?_) (t₀ := 0) ⟨le_rfl, zero_le_one⟩ ?_
      · rw [ray_scale, exp_congr_angle hϑ, hg.sphere]
        exact ⟨t, ht, σ, hσm, hσ.elim Or.inl fun h => Or.inr (Or.inl h), rfl⟩
      · simp only [zero_div]; rw [exp_ray_zero]; exact hstart
    rcases h2 with ⟨h3 | h3, rfl⟩ | ⟨h3, rfl⟩
    · exact side a (Or.inl rfl) h3 s hs
    · exact side b (Or.inr rfl) h3 s hs
    · refine cap ϑ h3 0 ⟨le_rfl, zero_le_one⟩ ?_ s hs
      rw [zero_mul, add_zero]
      exact side a (Or.inl rfl) h3 1 ⟨zero_le_one, le_rfl⟩

end Rays
end MLC.ArmLoop

end PartT
