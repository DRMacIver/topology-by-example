/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Collars.Portrait

@[expose] public section

/-! # Collars, Edges

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near
open Cyc (E)
namespace Cyc
variable {C Λ : ℝ} {Z : Cyc C Λ} {s : ℂ} {a b : ℝ}

/-! ## Proposition 17.9(b), (d): the edge of a ray -/

/-- the point `w_ρ(tJ)` of the ray `j` is within `ε` (in the parameter of the collar) of the middle at level `t` of the edge
`(w_i, w_{i+h})`, an edge at `α_j` -/
def Sat.AtMid (X : Sat C Λ) (J t ε : ℝ) (j i : ℤ) : Prop :=
  X.Z.Same j i ∧ ∃ ω : ℂ, ‖ω - (π + t * I)‖ ≤ ε ∧ X.p J t j = X.Z.par i (sJ J) ω

lemma Sat.AtMid.mono {X : Sat C Λ} {J t ε ε' : ℝ} {j i : ℤ} (h : X.AtMid J t ε j i) (hε : ε ≤ ε') : X.AtMid J t ε' j i := by
  obtain ⟨h1, ω, h2, h3⟩ := h; exact ⟨h1, ω, h2.trans hε, h3⟩

lemma same_congr {i j i' j' : ℤ} (hi : (Z.n : ℤ) ∣ i' - i) (hj : (Z.n : ℤ) ∣ j' - j) (h : Z.Same j i) : Z.Same j' i' := by
  obtain ⟨m, hm⟩ := h
  refine ⟨m, ?_⟩
  rw [show i' - (j' + m * Z.h) = (i' - i) + (i - (j + m * Z.h)) - (j' - j) by ring]
  exact ((hi.add hm).sub hj)

lemma Sat.AtMid.congr {X : Sat C Λ} {J t ε : ℝ} {j i j' i' : ℤ} (h : X.AtMid J t ε j i) (hi : (X.Z.n : ℤ) ∣ i' - i)
    (hj : (X.Z.n : ℤ) ∣ j' - j) : X.AtMid J t ε j' i' := by
  obtain ⟨h1, ω, h2, h3⟩ := h
  refine ⟨same_congr hi hj h1, ω, h2, ?_⟩
  rw [par_congr hi, ← h3, Sat.p, Sat.p, pt_congr X.R hj]

/-- the edge is unique -/
lemma Sat.AtMid.unique {X : Sat C Λ} {J t ε a c b : ℝ} {j i i' : ℤ} (G : Good X.Z (sJ J) a c b) (hε : ε ≤ 1) (h1 : a + ε ≤ t)
    (h2 : t + ε ≤ b) (h : X.AtMid J t ε j i) (h' : X.AtMid J t ε j i') : (X.Z.n : ℤ) ∣ i' - i := by
  obtain ⟨-, ω, h3, h4⟩ := h
  obtain ⟨-, ω', h5, h6⟩ := h'
  have him : ∀ ω : ℂ, ‖ω - (π + t * I)‖ ≤ ε → ω.im ∈ Icc a b := fun ω hω => by
    have := abs_le.1 ((abs_im_le_norm _).trans hω)
    have e : (ω - (π + t * I)).im = ω.im - t := by simp
    rw [e] at this; constructor <;> linarith
  obtain ⟨m, hm, he⟩ := G.inj i i' ω ω' (him ω h3) (him ω' h5) (h4.symm.trans h6)
  have h7 : ‖ω - ω'‖ ≤ 2 := by
    have := norm_sub_le (ω - (π + t * I)) (ω' - (π + t * I))
    rw [sub_sub_sub_cancel_right] at this; linarith
  have h8 : m = 0 := by
    have h9 := (abs_re_le_norm _).trans h7
    have e : (ω - ω').re = 2 * π * m := by rw [he]; simp
    rw [e] at h9
    have hpi := Real.pi_gt_three
    have h10 := abs_le.1 h9
    have h11 : (m : ℝ) < 1 := by
      by_contra h; push Not at h
      have := mul_le_mul_of_nonneg_left h (by linarith : 0 ≤ 2 * π)
      linarith [h10.2]
    have h12 : (-1 : ℝ) < m := by
      by_contra h; push Not at h
      have := mul_le_mul_of_nonneg_left h (by linarith : 0 ≤ 2 * π)
      linarith [h10.1]
    have h11' : m < 1 := by exact_mod_cast h11
    have h12' : -1 < m := by exact_mod_cast h12
    omega
  rw [h8] at hm; simpa using hm

lemma sJ_cont {J : ℝ} (hJ : 0 < J) : ContinuousAt sJ J := by
  have h1 : ContinuousAt (fun J : ℝ => Real.log (1 - Real.exp (-1 / J))) J := by
    refine ContinuousAt.log ?_ (kap_pos hJ).ne'
    exact continuousAt_const.sub (Real.continuous_exp.continuousAt.comp (continuousAt_const.div continuousAt_id hJ.ne'))
  exact (continuous_ofReal.continuousAt.comp h1).add continuousAt_const

/-- the point depends continuously on `(J, t)` -/
lemma Sat.p_cont (X : Sat C Λ) (j : ℤ) {q : ℝ × ℝ} (hq : 0 < q.1) : ContinuousAt (fun q : ℝ × ℝ => X.p q.1 q.2 j) q := by
  have h1 : IsOpen {p : ℝ × ℂ | ‖p.2‖ < 1} := isOpen_lt (by fun_prop) continuous_const
  have h2 := one_add_exp_sJ hq
  rw [h2.1] at h2
  have h3 := (X.R.cont j).continuousAt (h1.mem_nhds (show ((X.Z.n * q.2 * q.1, (Real.exp (-1 / q.1) : ℂ)) : ℝ × ℂ) ∈
    {p : ℝ × ℂ | ‖p.2‖ < 1} from h2.2))
  have h4 : ContinuousAt (fun q : ℝ × ℝ => ((X.Z.n * q.2 * q.1, (Real.exp (-1 / q.1) : ℂ)) : ℝ × ℂ)) q := by
    refine ContinuousAt.prodMk (by fun_prop) (continuous_ofReal.continuousAt.comp ?_)
    exact Real.continuous_exp.continuousAt.comp (continuousAt_const.div continuousAt_fst hq.ne')
  exact ContinuousAt.comp_of_eq (f := fun q : ℝ × ℝ => ((X.Z.n * q.2 * q.1, (Real.exp (-1 / q.1) : ℂ)) : ℝ × ℂ)) h3 h4 rfl

/-- **Proposition 17.9(b)**: the edge does not depend on `J` and `t`. -/
lemma edge_const (hC : 0 < C) (hS : Schottky) {𝓒 : Set (Sat C Λ)} (hE : Entry 𝓒) {ε : ℝ} (ha : 0 < a) (hε : 0 < ε) :
    ∃ (N : ℕ) (K : ℝ), ∀ X ∈ 𝓒, N ≤ X.Z.k → ∀ j, ∃ i, ∀ J, K * X.U ≤ J → ∀ t ∈ Icc a b, X.AtMid J t ε j i := by
  have hpi := Real.pi_gt_three
  rcases lt_or_ge b a with hba | hab
  · exact ⟨0, 0, fun X _ _ j => ⟨0, fun J _ t ht => absurd (ht.1.trans ht.2) (not_le.2 hba)⟩⟩
  set η := min ε (min 1 a) / 6
  have hm : 0 < min 1 a := lt_min one_pos ha
  have hη : 0 < η := by positivity
  have hη1 : 6 * η ≤ ε := by simp only [η]; linarith [min_le_left ε (min 1 a)]
  have hη2 : 6 * η ≤ 1 := by simp only [η]; linarith [min_le_right ε (min 1 a), min_le_left 1 a]
  have hη3 : 6 * η ≤ a := by simp only [η]; linarith [min_le_right ε (min 1 a), min_le_right 1 a]
  have h1 := position hC hS hE (a := a) (b := b) ha hη
  have h2 := sat_of_real (𝓒 := 𝓒) (good_real (C := C) (Λ := Λ) hC hS (a := a / 4) (c := a / 2) (b := b + 1) (by linarith) (by linarith)
    (by linarith))
  obtain ⟨d, hd, H⟩ := par_near (C := C) (Λ := Λ) hC hS (a := a / 4) (b := b + 1) (ε := η) (by linarith) hη
  have h3 := sat_of_real (𝓒 := 𝓒) (p := fun Z J => ∀ i : ℤ, ∀ ω : ℂ, ω.re ∈ Icc 0 (2 * π) → ω.im ∈ Icc (a / 4) (b + 1) → ∀ z,
    ‖Z.chart i (sJ J) z - Z.chart i (sJ J) (Z.par i (sJ J) ω)‖ ≤ d → ∃ ω', Z.par i (sJ J) ω' = z ∧ ‖ω' - ω‖ ≤ η) (real_cutoff H)
  obtain ⟨N, K, Hall⟩ := eventually_sat.1 (h1.and (h2.and (h3.and (sat_s.and (sat_J 1)))))
  refine ⟨N, K, fun X hX hk j => ?_⟩
  have Hall := Hall X hX hk
  simp only at Hall
  set P : Set (ℝ × ℝ) := Ici (K * X.U) ×ˢ Icc a b
  have hex : ∀ q : ℝ × ℝ, ∃ i, q ∈ P → X.AtMid q.1 q.2 η j i := fun q => by
    by_cases hq : q ∈ P
    · obtain ⟨i, h4, ω, h5, h6⟩ := (Hall q.1 hq.1).1 q.2 hq.2 j
      exact ⟨i, fun _ => ⟨h4, ω, h5, h6⟩⟩
    · exact ⟨0, fun h => absurd h hq⟩
  choose e he using hex
  -- the edge is locally constant
  have hloc : ∀ q ∈ P, ∀ᶠ q' in 𝓝[P] q, (X.Z.n : ℤ) ∣ e q' - e q := by
    intro q hq
    have hJ0 : 0 < q.1 := by linarith [(Hall q.1 hq.1).2.2.2.2]
    have hs := (Hall q.1 hq.1).2.2.2.1
    obtain ⟨i₀, hi₀⟩ : ∃ i₀, i₀ = e q := ⟨_, rfl⟩
    have hq0 := he q hq
    rw [← hi₀] at hq0 ⊢
    obtain ⟨h4, ω, h5, h6⟩ := hq0
    have hre : ω.re ∈ Icc 0 (2 * π) := by
      have := abs_le.1 ((abs_re_le_norm _).trans h5)
      have e : (ω - (π + q.2 * I)).re = ω.re - π := by simp
      rw [e] at this; constructor <;> linarith
    have him : ω.im ∈ Icc (a / 4) (b + 1) := by
      have := abs_le.1 ((abs_im_le_norm _).trans h5)
      have e : (ω - (π + q.2 * I)).im = ω.im - q.2 := by simp
      rw [e] at this; have := hq.2.1; have := hq.2.2; constructor <;> linarith
    have hsc : ContinuousAt (fun q : ℝ × ℝ => sJ q.1) q := ContinuousAt.comp_of_eq (sJ_cont hJ0) continuousAt_fst rfl
    have hw : ContinuousAt (fun q : ℝ × ℝ => X.Z.w i₀ (sJ q.1)) q :=
      ContinuousAt.comp_of_eq (X.Z.w_diff i₀ _ hs).continuousAt hsc rfl
    have hδ : ContinuousAt (fun q : ℝ × ℝ => X.Z.δ i₀ (sJ q.1)) q :=
      ContinuousAt.comp_of_eq (δ_diff hs i₀).continuousAt hsc rfl
    have hpar : ContinuousAt (fun q : ℝ × ℝ => X.Z.par i₀ (sJ q.1) ω) q := ContinuousAt.comp_of_eq (par_cont_s hs i₀ ω) hsc rfl
    have hφ : ContinuousAt (fun q : ℝ × ℝ => X.Z.chart i₀ (sJ q.1) (X.p q.1 q.2 j) -
        X.Z.chart i₀ (sJ q.1) (X.Z.par i₀ (sJ q.1) ω)) q := by
      unfold chart
      exact (((X.p_cont j hJ0).sub hw).div hδ (δ_ne hs i₀)).sub ((hpar.sub hw).div hδ (δ_ne hs i₀))
    have h7 : ∀ᶠ q' in 𝓝 q, ‖X.Z.chart i₀ (sJ q'.1) (X.p q'.1 q'.2 j) - X.Z.chart i₀ (sJ q'.1) (X.Z.par i₀ (sJ q'.1) ω)‖ < d :=
      hφ.norm.eventually_lt continuousAt_const (by rw [h6, sub_self, norm_zero]; exact hd)
    have h8 : ∀ᶠ q' : ℝ × ℝ in 𝓝 q, |q'.2 - q.2| < η := by
      have : ContinuousAt (fun q' : ℝ × ℝ => |q'.2 - q.2|) q := by fun_prop
      exact this.eventually_lt continuousAt_const (by simpa using hη)
    filter_upwards [nhdsWithin_le_nhds h7, nhdsWithin_le_nhds h8, self_mem_nhdsWithin] with q' h7 h8 hq'
    obtain ⟨-, G, hpn, -⟩ := Hall q'.1 hq'.1
    obtain ⟨ω', h9, h10⟩ := hpn i₀ ω hre him _ h7.le
    have h11 : X.AtMid q'.1 q'.2 (3 * η) j i₀ := by
      refine ⟨h4, ω', ?_, h9.symm⟩
      have e1 : ω' - (π + q'.2 * I) = (ω' - ω) + (ω - (π + q.2 * I)) + ((q.2 - q'.2 : ℝ) : ℂ) * I := by push_cast; ring
      rw [e1]
      refine (norm_add₃_le).trans ?_
      have : ‖((q.2 - q'.2 : ℝ) : ℂ) * I‖ ≤ η := by
        rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_eq_abs, abs_sub_comm]; exact h8.le
      linarith
    exact h11.unique G (by linarith) (by linarith [hq'.2.1]) (by linarith [hq'.2.2]) ((he q' hq').mono (by linarith))
  have hPc : IsPreconnected P := isPreconnected_Ici.prod isPreconnected_Icc
  have hgc : ContinuousOn (fun q => e q % (X.Z.n : ℤ)) P := fun q hq => by
    refine (tendsto_const_nhds (x := e q % (X.Z.n : ℤ))).congr' ?_
    filter_upwards [hloc q hq] with q' h
    exact Int.modEq_iff_dvd.2 h
  have hq₀ : ((K * X.U, a) : ℝ × ℝ) ∈ P := ⟨mem_Ici.2 le_rfl, le_rfl, hab⟩
  refine ⟨e (K * X.U, a), fun J hJ t ht => ?_⟩
  have hq : ((J, t) : ℝ × ℝ) ∈ P := ⟨hJ, ht⟩
  have h4 := hPc.constant hgc hq₀ hq
  have h5 : (X.Z.n : ℤ) ∣ e (K * X.U, a) - e (J, t) := Int.modEq_iff_dvd.1 (h4.symm)
  exact ((he _ hq).mono (by linarith)).congr h5 (by simp)

/-- **Proposition 17.9(d)**, the images of a ray: `f^l`, `0 ≤ l ≤ n`, takes a ray with the edge `(w_i, w_{i+h})` to a ray with the edge
`(w_{i+l}, w_{i+l+h})`. -/
lemma rotate (hC : 0 < C) (hS : Schottky) (𝓒 : Set (Sat C Λ)) {ε : ℝ} (ha : 0 < a) (hε : 0 < ε) :
    ∀ᶠ x in satLim 𝓒, ∀ t ∈ Icc a b, ∀ ε₀, ε₀ ≤ 1 → ε₀ ≤ a / 2 → ∀ j i, ∀ l ≤ x.1.Z.n, x.1.AtMid x.2 t ε₀ j i →
      x.1.AtMid x.2 (t - l / (x.1.Z.n * x.2)) (ε₀ + 2 * ε) (j + l) (i + l) := by
  have hpi := Real.pi_gt_three
  obtain ⟨d, hd, H⟩ := par_near (C := C) (Λ := Λ) hC hS (a := a / 2) (b := b + a) (ε := ε) (by linarith) hε
  obtain ⟨B, hB, HB⟩ := X₀_bound (a := a / 2) (b := b + a) (B := 2 * π) (by linarith) (by positivity)
  set e := min 1 (d / 3)
  have he : 0 < e := by positivity
  have he1 : e ≤ 1 := min_le_left _ _
  have he2 : 3 * e ≤ d := by linarith [min_le_right 1 (d / 3)]
  have hcut := (H.and (par_close (C := C) (Λ := Λ) hC hS (a := a / 2) (b := b + a) (by linarith) he 1)).and
    (prop_15_5_a (C := C) (Λ := Λ) hC hS (A := B + 1) (ε := e) (by linarith) he)
  obtain ⟨N, J₀, h1, Hc⟩ := real_cutoff hcut
  have hcut' := sat_of_real (𝓒 := 𝓒) (p := fun Z J => N ≤ Z.k ∧ J₀ ≤ J) ⟨N, J₀, h1, fun Z hk J hJ => ⟨hk, hJ⟩⟩
  filter_upwards [hcut', sat_s, sat_J 1, sat_J (1 / ε)] with x hx hs hJ1 hJε t ht ε₀ hε₀ hε₀a j i l hl hnear
  obtain ⟨X, J⟩ := x
  simp only at hx hs hJ1 hJε hl hnear ⊢
  have hJ0 : 0 < J := by linarith
  have hn : (0 : ℝ) < X.Z.n := by exact_mod_cast X.Z.n_pos
  obtain ⟨hsame, ω, h2, h3⟩ := hnear
  have hre : ω.re ∈ Icc 0 (2 * π) := by
    have := abs_le.1 ((abs_re_le_norm _).trans h2)
    have e : (ω - (π + t * I)).re = ω.re - π := by simp
    rw [e] at this; constructor <;> linarith
  have him : ω.im ∈ Icc (a / 2) (b + a) := by
    have := abs_le.1 ((abs_im_le_norm _).trans h2)
    have e : (ω - (π + t * I)).im = ω.im - t := by simp
    rw [e] at this; have := ht.1; have := ht.2; constructor <;> linarith
  have hre' : |ω.re| ≤ 2 * π * (1 : ℕ) := by rw [abs_of_nonneg hre.1]; simpa using hre.2
  obtain ⟨⟨-, c1⟩, r1⟩ := Hc X.Z hx.1 J hx.2 i
  obtain ⟨⟨n2, c2⟩, -⟩ := Hc X.Z hx.1 J hx.2 (i + l)
  have c1 := c1.1 ω hre' him
  have c2 := c2.1 ω hre' him
  simp only at c1 c2 n2 r1
  set y := X.Z.chart i (sJ J) (X.Z.par i (sJ J) ω)
  have hy : ‖y‖ ≤ B + 1 := by
    have := norm_add_le (y - X₀ ω) (X₀ ω)
    rw [sub_add_cancel] at this
    linarith [HB ω him.1 him.2 (by simpa using hre')]
  have r2 := (r1 l hl).2.2 y hy
  have e1 : X.Z.ret i l (sJ J) y = X.Z.chart (i + l) (sJ J) ((f (X.Z.c (sJ J)))^[l] (X.p J t j)) := by
    rw [ret, of_chart hs, h3]; rfl
  have hsJ := one_add_exp_sJ hJ0
  have e2 : (f (X.Z.c (sJ J)))^[l] (X.p J t j) = X.p J (t - l / (X.Z.n * J)) (j + l) := by
    have := X.R.iter j (X.Z.n * t * J) hs hsJ.2 l
    rw [hsJ.1] at this
    rw [Sat.p, this, Sat.p]; congr 1; field_simp
  rw [e1, e2] at r2
  obtain ⟨ω', h4, h5⟩ := n2 ω hre him (X.p J (t - l / (X.Z.n * J)) (j + l)) (by
    have t1 := norm_add₃_le (a := X.Z.chart (i + l) (sJ J) (X.p J (t - l / (X.Z.n * J)) (j + l)) - y) (b := y - X₀ ω)
      (c := X₀ ω - X.Z.chart (i + l) (sJ J) (X.Z.par (i + l) (sJ J) ω))
    rw [sub_add_sub_cancel, sub_add_sub_cancel, norm_sub_rev (X₀ ω)] at t1
    linarith)
  refine ⟨?_, ω', ?_, h4.symm⟩
  · obtain ⟨m, hm⟩ := hsame
    exact ⟨m, by rw [show i + l - (j + l + m * X.Z.h) = i - (j + m * X.Z.h) by ring]; exact hm⟩
  · have e3 : ω' - (π + (t - l / (X.Z.n * J) : ℝ) * I) = (ω' - ω) + (ω - (π + t * I)) + ((l / (X.Z.n * J) : ℝ) : ℂ) * I := by
      push_cast; ring
    rw [e3]
    refine (norm_add₃_le).trans ?_
    have : ‖((l / (X.Z.n * J) : ℝ) : ℂ) * I‖ ≤ ε := by
      rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg (by positivity), div_le_iff₀ (by positivity)]
      rw [div_le_iff₀ hε] at hJε
      have h6 : (l : ℝ) ≤ X.Z.n := by exact_mod_cast hl
      nlinarith
    linarith

/-- the number of the edge of the ray `0`: the edge of the point at level about `1` for all large `J` -/
noncomputable def Sat.edge (X : Sat C Λ) : ℤ := by
  classical
  exact if h : ∃ i, ∀ᶠ J in atTop, X.AtMid J 1 (1 / 4) 0 i then h.choose else 0

/-- **Proposition 17.9 (levels)**, (a), (b) and (d). The edge of the portrait ray `j` is `(w_{e+j}, w_{e+j+h})`, with a number
`e = X.edge` that depends on the component only (it does not depend on `J`, on the interval, on `t = s/J`, or on `ε`). For `k ≥ N`,
`J ≥ K U` and `t` in the interval, the point `w_ρ(s)`, `s = tJ`, of the ray `j` has a level within `ε` of `t`, and it is within `ε` of the
middle at level `t` of the edge, in its chart; the edge is an edge at the vertex `α_j` of the ray. The map `j ↦ e + j` of `ℤ/n` is a
bijection, and `f^l` adds `l` on both sides; this is (d). `N` and `K` depend on the class `𝓒` (through the entry hypothesis), on the
interval and on `ε`, not on the component. -/
theorem prop_17_9 (hC : 0 < C) (hS : Schottky) {𝓒 : Set (Sat C Λ)} (hE : Entry 𝓒) {a b ε : ℝ} (ha : 0 < a) (hε : 0 < ε) :
    ∃ (N : ℕ) (K : ℝ), ∀ X ∈ 𝓒, N ≤ X.Z.k → ∀ J, K * X.U ≤ J → ∀ t ∈ Icc a b, ∀ j : ℤ,
      X.Z.Same j (X.edge + j) ∧
      (∃ ω : ℂ, ‖ω - (π + t * I)‖ ≤ ε ∧ X.p J t j = X.Z.par (X.edge + j) (sJ J) ω) ∧
      ‖X.Z.chart (X.edge + j) (sJ J) (X.p J t j) - X.Z.chart (X.edge + j) (sJ J) (X.Z.par (X.edge + j) (sJ J) (π + t * I))‖ ≤ ε := by
  have hpi := Real.pi_gt_three
  -- an interval that contains `1`
  set a' := min a 1
  set b' := max b 1
  have ha' : 0 < a' := lt_min ha one_pos
  have ha1 : a' ≤ 1 := min_le_right _ _
  have hb1 : 1 ≤ b' := le_max_right _ _
  -- the constant of the chart distance
  set L := 1 / (1 - Real.exp (-(a' / 2))) + 1
  have hL : 0 < 1 - Real.exp (-(a' / 2)) := by
    have : Real.exp (-(a' / 2)) < 1 := by rw [Real.exp_lt_one_iff]; linarith
    linarith
  have hL1 : 1 ≤ L := by simp only [L]; linarith [one_div_pos.2 hL]
  set η := min (ε / L) (a' / 16)
  have hη : 0 < η := by positivity
  have hη1 : L * η ≤ ε := by
    have := min_le_left (ε / L) (a' / 16); rw [le_div_iff₀ (by linarith)] at this; linarith
  have hη1' : η ≤ ε := by nlinarith
  have hη2 : 16 * η ≤ a' := by linarith [min_le_right (ε / L) (a' / 16)]
  obtain ⟨N₁, K₁, H1⟩ := edge_const hC hS hE (a := a' / 2) (b := b') (by linarith) hη
  obtain ⟨N₂, K₂, H2⟩ := eventually_sat.1 ((rotate hC hS 𝓒 (a := a') (b := b') ha' hη).and
    ((sat_of_real (𝓒 := 𝓒) (good_real (C := C) (Λ := Λ) hC hS (a := a' / 8) (c := a' / 4) (b := b' + 1) (by linarith) (by linarith)
      (by linarith))).and ((sat_J (2 / a')).and (sat_J 1))))
  have hcl := real_cutoff (par_close (C := C) (Λ := Λ) hC hS (a := a' / 2) (b := b' + 1) (ε := 1) (by linarith) one_pos 1)
  obtain ⟨N₃, K₃, H3⟩ := eventually_sat.1 (sat_of_real (𝓒 := 𝓒) (p := fun Z J => ∀ i : ℤ, _) hcl)
  refine ⟨max N₁ (max N₂ N₃), max K₁ (max K₂ K₃), fun X hX hk J hJ t ht j => ?_⟩
  simp only [max_le_iff] at hk
  have hU := X.one_le
  have hU0 : 0 ≤ X.U := by linarith
  have q1 : K₁ * X.U ≤ J := (mul_le_mul_of_nonneg_right (le_max_left _ _) hU0).trans hJ
  have q2 : K₂ * X.U ≤ J := (mul_le_mul_of_nonneg_right ((le_max_left _ _).trans (le_max_right _ _)) hU0).trans hJ
  have q3 : K₃ * X.U ≤ J := (mul_le_mul_of_nonneg_right ((le_max_right _ _).trans (le_max_right _ _)) hU0).trans hJ
  have H1 := H1 X hX hk.1
  obtain ⟨hrot, G, hJa, hJ1⟩ := H2 X hX hk.2.1 J q2
  simp only at hrot G hJa hJ1
  have hJ0 : 0 < J := by linarith
  have ht' : t ∈ Icc a' b' := ⟨(min_le_left _ _).trans ht.1, ht.2.trans (le_max_left _ _)⟩
  have hn : (0 : ℝ) < X.Z.n := by exact_mod_cast X.Z.n_pos
  -- the edge of the ray `0`
  obtain ⟨i₀, hi₀⟩ := H1 0
  have hedge : (X.Z.n : ℤ) ∣ X.edge - i₀ := by
    have hex : ∃ i, ∀ᶠ J in atTop, X.AtMid J 1 (1 / 4) 0 i := ⟨i₀, by
      filter_upwards [eventually_ge_atTop (K₁ * X.U)] with J' hJ'
      exact (hi₀ J' hJ' 1 ⟨by linarith, hb1⟩).mono (by linarith)⟩
    have h4 : X.edge = hex.choose := by unfold Sat.edge; exact dite_eq_left hex
    have h5 := hex.choose_spec
    rw [← h4] at h5
    obtain ⟨J', h6, h7, h8⟩ := (h5.and ((eventually_ge_atTop (K₁ * X.U)).and (eventually_ge_atTop (K₂ * X.U)))).exists
    have G' := (H2 X hX hk.2.1 J' h8).2.1
    simp only at G'
    exact ((hi₀ J' h7 1 ⟨by linarith, hb1⟩).mono (by linarith)).unique G' (by norm_num) (by linarith) (by linarith) h6
  -- the edge of the ray `j`
  obtain ⟨l, hl, hd⟩ := exists_phase X.Z j 0
  rw [zero_add] at hd
  obtain ⟨i₁, hi₁⟩ := H1 l
  have h4 := hrot 1 ⟨ha1, hb1⟩ η (by linarith) (by linarith) 0 i₀ l hl.le (hi₀ J q1 1 ⟨by linarith, hb1⟩)
  rw [zero_add] at h4
  have hlJ : (l : ℝ) / (X.Z.n * J) ≤ a' / 2 := by
    rw [div_le_iff₀ (by positivity)]
    rw [div_le_iff₀ ha'] at hJa
    have h6 : (l : ℝ) ≤ X.Z.n := by exact_mod_cast hl.le
    nlinarith
  have hlJ0 : 0 ≤ (l : ℝ) / (X.Z.n * J) := by positivity
  have h5 := hi₁ J q1 (1 - l / (X.Z.n * J)) ⟨by linarith, by linarith⟩
  have h6 := (h5.mono (by linarith)).unique G (by linarith) (by linarith) (by linarith) h4
  have h7 : (X.Z.n : ℤ) ∣ X.edge + j - i₁ := by
    rw [show X.edge + j - i₁ = (X.edge - i₀) + (j - l) + (i₀ + l - i₁) by ring]
    exact (hedge.add hd).add h6
  have h8 := (hi₁ J q1 t ⟨by linarith [ht'.1], ht'.2⟩).congr h7 hd
  obtain ⟨h9, ω, h10, h11⟩ := h8
  refine ⟨h9, ⟨ω, h10.trans hη1', h11⟩, ?_⟩
  -- the distance in the chart
  have hre := abs_le.1 ((abs_re_le_norm _).trans h10)
  have him := abs_le.1 ((abs_im_le_norm _).trans h10)
  have e1 : (ω - (π + t * I)).re = ω.re - π := by simp
  have e2 : (ω - (π + t * I)).im = ω.im - t := by simp
  rw [e1] at hre; rw [e2] at him
  have e3 : ((π : ℂ) + t * I).im = t := by simp
  have e4 : ((π : ℂ) + t * I).re = π := by simp
  have c1 := (H3 X hX hk.2.2 J q3 (X.edge + j)).2 ω (π + t * I) (by rw [abs_le]; push_cast; constructor <;> linarith)
    (by rw [e4, abs_le]; push_cast; constructor <;> linarith) ⟨by linarith [ht'.1], by linarith [ht'.2]⟩
    (by rw [e3]; exact ⟨by linarith [ht'.1], by linarith [ht'.2]⟩)
  simp only at c1
  have c2 := X₀_lip (a := a' / 2) (by linarith) (ω := ω) (ω' := π + t * I) (by linarith [ht'.1]) (by rw [e3]; linarith [ht'.1])
  rw [h11]
  set u := X.Z.chart (X.edge + j) (sJ J) (X.Z.par (X.edge + j) (sJ J) ω)
  set v := X.Z.chart (X.edge + j) (sJ J) (X.Z.par (X.edge + j) (sJ J) (π + t * I))
  have c3 := norm_add_le ((u - X₀ ω) - (v - X₀ (π + t * I))) (X₀ ω - X₀ (π + t * I))
  rw [show (u - X₀ ω) - (v - X₀ (π + t * I)) + (X₀ ω - X₀ (π + t * I)) = u - v by ring] at c3
  calc _ ≤ _ := c3
    _ ≤ L * ‖ω - (π + t * I)‖ := by simp only [L]; linarith
    _ ≤ L * η := by gcongr
    _ ≤ ε := hη1

/-- the middles have real part `1/2` -/
lemma X₀_mid_re {t : ℝ} (ht : 0 < t) : (X₀ (π + t * I)).re = 1 / 2 := by
  have hpi := Real.pi_pos
  have h1 : 1 + exp (I * (π + t * I)) = ((1 - Real.exp (-t) : ℝ) : ℂ) := by
    rw [show I * (π + t * I) = π * I + (-t : ℝ) by push_cast; linear_combination (t : ℂ) * I_sq, exp_add, exp_pi_mul_I, ← ofReal_exp]
    push_cast; ring
  have h2 : 0 ≤ 1 - Real.exp (-t) := by
    have : Real.exp (-t) < 1 := by rw [Real.exp_lt_one_iff]; linarith
    linarith
  have h3 : X₀ (π + t * I) = ((1 / 2 : ℝ) : ℂ) + (((t + Real.log (1 - Real.exp (-t))) / (2 * π) : ℝ) : ℂ) * I := by
    rw [X₀, h1, ← ofReal_log h2]
    have : (π : ℂ) ≠ 0 := by exact_mod_cast hpi.ne'
    push_cast; field_simp; ring
  rw [h3, add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]

/-- **Proposition 17.9(c)**: the disks of radius `1/8` about the middles of different edges at levels in the interval, each in the chart of
its edge, are disjoint. (The levels may be different.) -/
theorem prop_17_9_c (hC : 0 < C) (hS : Schottky) {a b : ℝ} (ha : 0 < a) : ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k →
    ∀ J, J₀ ≤ J → ∀ t ∈ Icc a b, ∀ t' ∈ Icc a b, ∀ i i' : ℤ, ¬ (Z.n : ℤ) ∣ i' - i →
      Disjoint {z | ‖Z.chart i (sJ J) z - Z.chart i (sJ J) (Z.par i (sJ J) (π + t * I))‖ ≤ 1 / 8}
        {z | ‖Z.chart i' (sJ J) z - Z.chart i' (sJ J) (Z.par i' (sJ J) (π + t' * I))‖ ≤ 1 / 8} := by
  have hpi := Real.pi_gt_three
  obtain ⟨K, hK, HK⟩ := X₀_bound (a := a) (b := b) (B := 2 * π) ha (by positivity)
  set e := 1 / (16 * (K + 3))
  have he : 0 < e := by positivity
  have he1 : e * (K + 3) = 1 / 16 := by simp only [e]; field_simp
  have hev : ∀ᶠ x in lim C Λ, ∀ m ∈ Finset.Icc (-(⌈2 * (K + 3) + 1⌉₊ : ℤ)) ⌈2 * (K + 3) + 1⌉₊, ‖x.1.pos x.2.2 m x.2.1 - (m : ℂ)‖ < e ∧
      ‖x.1.δ (x.2.2 + m * x.1.h) x.2.1 / x.1.δ x.2.2 x.2.1 - 1‖ < e := by
    refine (Filter.eventually_all_finset _).2 fun m _ => ?_
    filter_upwards [Metric.tendsto_nhds.1 (pos_tendsto (C := C) (Λ := Λ) hC hS m) e he,
      Metric.tendsto_nhds.1 (ratio_int (C := C) (Λ := Λ) hC hS m) e he] with x h1 h2
    rw [dist_eq_norm_sub] at h1 h2
    exact ⟨h1, h2⟩
  obtain ⟨N, J₀, h1, H⟩ := real_cutoff (((prop_15_6_c (C := C) (Λ := Λ) hC hS (A := K + 3) (by linarith)).and hev).and
    ((par_close (C := C) (Λ := Λ) hC hS (a := a) (b := b) ha he 1).and (lim_s Λ)))
  refine ⟨N, J₀, h1, fun Z hk J hJ t ht t' ht' i i' hii => ?_⟩
  rw [Set.disjoint_left]
  intro z hz hz'
  rw [mem_ofPred_eq] at hz hz'
  obtain ⟨⟨hc, hm⟩, hcl, hs⟩ := H Z hk J hJ i
  have hcl' := (H Z hk J hJ i').2.1.1
  simp only at hc hm hs hcl hcl'
  have hre : ∀ t : ℝ, ((π : ℂ) + t * I).re = π := fun t => by simp
  have him : ∀ t : ℝ, ((π : ℂ) + t * I).im = t := fun t => by simp
  have hr : ∀ t : ℝ, |((π : ℂ) + t * I).re| ≤ 2 * π * (1 : ℕ) := fun t => by
    rw [hre, abs_of_pos (by linarith)]; push_cast; linarith
  have b1 := hcl.1 (π + t * I) (hr t) (by rw [him]; exact ht)
  have b2 := hcl' (π + t' * I) (hr t') (by rw [him]; exact ht')
  have b3 : ‖X₀ (π + t * I)‖ ≤ K := HK _ (by rw [him]; exact ht.1) (by rw [him]; exact ht.2) (by simpa using hr t)
  have b4 : ‖X₀ (π + t' * I)‖ ≤ K := HK _ (by rw [him]; exact ht'.1) (by rw [him]; exact ht'.2) (by simpa using hr t')
  set x := Z.chart i (sJ J) z
  set x' := Z.chart i' (sJ J) z
  have d1 : ‖x - X₀ (π + t * I)‖ ≤ 1 / 8 + e := by
    have := norm_sub_le_norm_sub_add_norm_sub x (Z.chart i (sJ J) (Z.par i (sJ J) (π + t * I))) (X₀ (π + t * I)); linarith
  have d2 : ‖x' - X₀ (π + t' * I)‖ ≤ 1 / 8 + e := by
    have := norm_sub_le_norm_sub_add_norm_sub x' (Z.chart i' (sJ J) (Z.par i' (sJ J) (π + t' * I))) (X₀ (π + t' * I)); linarith
  have he2 : e ≤ 1 / 48 := by nlinarith
  have d3 : ‖x‖ < K + 3 := by have := norm_add_le (x - X₀ (π + t * I)) (X₀ (π + t * I)); rw [sub_add_cancel] at this; linarith
  have d4 : ‖x'‖ < K + 3 := by have := norm_add_le (x' - X₀ (π + t' * I)) (X₀ (π + t' * I)); rw [sub_add_cancel] at this; linarith
  have hδ : 0 < ‖Z.δ i (sJ J)‖ := norm_pos_iff.2 (δ_ne hs i)
  have hδ' : 0 < ‖Z.δ i' (sJ J)‖ := norm_pos_iff.2 (δ_ne hs i')
  have e1 := of_chart (Z := Z) hs i z
  have e2 := of_chart (Z := Z) hs i' z
  obtain ⟨m, hm1, hm2⟩ := hc i' (by
    have e3 : Z.w i' (sJ J) - Z.w i (sJ J) = Z.δ i (sJ J) * x - Z.δ i' (sJ J) * x' := by linear_combination e2 - e1
    rw [e3]
    refine (norm_sub_le _ _).trans_lt ?_
    rw [norm_mul, norm_mul, mul_comm (K + 3), mul_comm (K + 3)]
    exact add_lt_add (mul_lt_mul_of_pos_left d3 hδ) (mul_lt_mul_of_pos_left d4 hδ'))
  have hm3 : m ∈ Finset.Icc (-(⌈2 * (K + 3) + 1⌉₊ : ℤ)) ⌈2 * (K + 3) + 1⌉₊ := by
    rw [Finset.mem_Icc, ← abs_le]
    have := hm1.trans (Nat.le_ceil _)
    exact_mod_cast this
  obtain ⟨p1, p2⟩ := hm m hm3
  rw [← δ_congr hm2] at p2
  rw [pos, ← w_congr hm2] at p1
  have h0 := δ_ne (Z := Z) hs i
  set q := (Z.w i' (sJ J) - Z.w i (sJ J)) / Z.δ i (sJ J)
  set ρ := Z.δ i' (sJ J) / Z.δ i (sJ J)
  have e3 : x = q + ρ * x' := by
    simp only [q, ρ]; field_simp; linear_combination e1 - e2
  have e4 : (m : ℂ) = (x - X₀ (π + t * I)) - (x' - X₀ (π + t' * I)) - (q - m) - (ρ - 1) * x' + (X₀ (π + t * I) - X₀ (π + t' * I)) := by
    rw [e3]; ring
  have e5 := congrArg re e4
  rw [add_re, sub_re (X₀ _), X₀_mid_re (ha.trans_le ht.1), X₀_mid_re (ha.trans_le ht'.1), sub_self, add_zero, intCast_re] at e5
  have e6 : ‖(ρ - 1) * x'‖ ≤ 1 / 16 := by
    rw [norm_mul, ← he1]; gcongr
  have e7 : |(m : ℝ)| < 1 := by
    rw [e5]
    refine (abs_re_le_norm _).trans_lt ?_
    have t1 := norm_sub_le ((x - X₀ (π + t * I)) - (x' - X₀ (π + t' * I)) - (q - m)) ((ρ - 1) * x')
    have t2 := norm_sub_le ((x - X₀ (π + t * I)) - (x' - X₀ (π + t' * I))) (q - m)
    have t3 := norm_sub_le (x - X₀ (π + t * I)) (x' - X₀ (π + t' * I))
    linarith
  have e8 : m = 0 := by
    have : |m| < 1 := by exact_mod_cast e7
    rw [abs_lt] at this; omega
  rw [e8] at hm2
  exact hii (by simpa using hm2)

end Cyc
end MLC.Near
