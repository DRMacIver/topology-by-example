/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TwoCoords.Coverings

@[expose] public section

/-! # TwoCoords, Turns

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real UpperHalfPlane

namespace MLC.Two

open MLC.Passage

/-! ## The charts at the turns, at the root -/

/-- What the passage estimates of Section 16 give for one component at the root (`v = 0`), with constants `C`, `j₀`:
the estimates of Lemma 16.7 (`est`), the incoming and outgoing transitions of Lemma 16.8 (`inn`, `out`), the change of
the origin from `u_j` to `u_{j+1}` (`shift`), and the contraction of one turn towards the positions `0` and `1`. -/
structure Base (c : Comp) (C : ℝ) (j₀ : ℕ) : Prop where
  C_pos : 0 < C
  big : 2000 * C0 ≤ j₀
  est : ∀ j, j₀ ≤ j → Est c j 0 (1 / 400)
  inn : ∀ j, j₀ ≤ j → ∀ x ∈ ball (0 : ℂ) (1 / 200),
    ‖c.A (j + 1) 0 (c.F 0 (c.ch j 0 x)) - c.Ax j 0 x‖ ≤ C / j ^ 2
  out : ∀ j, j₀ ≤ j → ∀ x ∈ ball (-1 / 2 : ℂ) (1 / 200),
    (∃ y ∈ ball (-1 / 2 : ℂ) (1 / 50), c.F 0 (c.ch (j + 1) 0 x) = c.ch j 0 y) ∧
      ‖c.b j 0 (c.F 0 (c.ch (j + 1) 0 x)) - c.bx (j + 1) 0 x‖ ≤ C / j ^ 2
  shift : ∀ j, j₀ ≤ j → ∀ x : ℂ, ‖x‖ < 1 / 50 ∨ ‖x - (-1 / 2)‖ < 1 / 50 →
    ‖c.A j 0 (c.ch j 0 x) - c.A (j + 1) 0 (c.ch j 0 x) - 1‖ ≤ C / j ^ 2
  contr : ∀ j, j₀ ≤ j → ∀ p : ℂ, p = 0 ∨ p = 1 → ∀ x : ℂ, ‖x - p‖ ≤ 1 / 50 →
    ∃ y, c.F 0 (c.ch j 0 x) = c.ch (j + 1) 0 y ∧ ‖y - p‖ ≤ (1 - 1 / (2 * j)) * ‖x - p‖

lemma C0_ge : 1 ≤ C0 := by unfold C0; linarith [Real.exp_pos (2 * π)]

lemma D_diff {c : Comp} {j : ℕ} (hF : Differentiable ℂ (c.F 0)) : Differentiable ℂ (c.D j 0) := by
  have h1 : Differentiable ℂ (c.ch j 0) := fun x => (c.ch_deriv j 0 x).differentiableAt
  exact ((hF.comp h1).sub h1).div_const _

lemma g_shift (s : ℂ) (hs : ‖s‖ ≤ 1 / 50) : ‖g 0 s - g 0 0 + s‖ ≤ 0.127 * ‖s‖ := by
  have h1 : ‖(2 * π * I * s : ℂ)‖ = 2 * π * ‖s‖ := by rw [norm_mul, norm_tpi]
  have hpi := Real.pi_lt_d2
  have hpi' := Real.pi_gt_three
  have h2 := Complex.norm_exp_sub_one_sub_id_le (x := 2 * π * I * s) (by rw [h1]; nlinarith [norm_nonneg s])
  have hne := tpi_ne
  have e : g 0 s - g 0 0 + s = -(exp (2 * π * I * s) - 1 - 2 * π * I * s) / (2 * π * I) := by
    rw [g_zero, g_zero, mul_zero, Complex.exp_zero]; field_simp; ring
  rw [e, norm_div, norm_neg, norm_tpi, div_le_iff₀ (by positivity)]
  refine h2.trans ?_
  rw [h1]
  have : 2 * π * ‖s‖ ≤ 0.126 := by nlinarith [norm_nonneg s]
  nlinarith [norm_nonneg s, mul_nonneg Real.pi_pos.le (norm_nonneg s)]

lemma contr_aux {c : Comp} {j : ℕ} {δ : ℝ} (h : Est c j 0 δ) (hj : (1 : ℝ) ≤ j)
    (hD : ∀ x : ℂ, ‖x‖ ≤ 2 → ‖j * c.D j 0 x - g 0 x‖ ≤ 1 / 1000) {p : ℂ} (hp : p = 0 ∨ p = 1) {x : ℂ}
    (hx : ‖x - p‖ ≤ 1 / 50) :
    ∃ y, c.F 0 (c.ch j 0 x) = c.ch (j + 1) 0 y ∧ ‖y - p‖ ≤ (1 - 1 / (2 * j)) * ‖x - p‖ := by
  have hj0 : (0 : ℝ) < j := by linarith
  have hjc : (j : ℂ) ≠ 0 := by exact_mod_cast hj0.ne'
  have hp1 : ‖p‖ ≤ 1 := by rcases hp with rfl | rfl <;> simp
  set D := c.D j 0 with hDdef
  set η := D 1 - D 0 with hη
  have hgper : g 0 1 = g 0 0 := by
    rw [g_zero, g_zero, mul_one, mul_zero, Complex.exp_two_pi_mul_I, Complex.exp_zero]
  -- the error term
  set E : ℂ → ℂ := fun x => j * D x - g 0 x with hE
  have hgd : Differentiable ℂ (g 0) := by unfold g; fun_prop
  have hEd : Differentiable ℂ E := ((D_diff h.diff).const_mul _).sub hgd
  have hEs : ‖E x - E p‖ ≤ 2 / 1000 * ‖x - p‖ := by
    have hm : MapsTo E (ball p 1) (closedBall (E p) (2 / 1000)) := fun z hz => by
      have h1 : ‖z‖ ≤ 2 := by
        rw [mem_ball, dist_eq_norm] at hz
        have := norm_le_norm_add_norm_sub' z p; linarith
      rw [mem_closedBall, dist_eq_norm]
      calc ‖E z - E p‖ ≤ ‖E z‖ + ‖E p‖ := norm_sub_le _ _
        _ ≤ 1 / 1000 + 1 / 1000 := add_le_add (hD z h1) (hD p (by linarith))
        _ = _ := by norm_num
    have := Complex.dist_le_div_mul_dist_of_mapsTo_ball hEd.differentiableOn hm
      (z := x) (by rw [mem_ball, dist_eq_norm]; linarith)
    rwa [dist_eq_norm, dist_eq_norm, div_one] at this
  have hηs : ‖η‖ ≤ 2 / 1000 / j := by
    rw [le_div_iff₀ hj0]
    have e : (j : ℂ) * η = E 1 - E 0 := by simp only [hE, hη, hgper]; ring
    have e2 : ‖η‖ * j = ‖E 1 - E 0‖ := by rw [← e, norm_mul, Complex.norm_natCast, mul_comm]
    rw [e2]
    calc _ ≤ ‖E 1‖ + ‖E 0‖ := norm_sub_le _ _
      _ ≤ 1 / 1000 + 1 / 1000 := add_le_add (hD 1 (by simp)) (hD 0 (by simp))
      _ = _ := by norm_num
  set s := x - p with hs
  have hgs : g 0 x - g 0 p = g 0 s - g 0 0 := by
    rcases hp with rfl | rfl
    · rw [hs, sub_zero]
    · have : 2 * π * I * x = 2 * π * I * s + 2 * π * I := by rw [hs]; ring
      rw [hgper, g_zero, g_zero s, this, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
  set θ := (g 0 s - g 0 0 + s) + (E x - E p) with hθ
  have hθs : ‖θ‖ ≤ 0.129 * ‖s‖ := by
    refine (norm_add_le _ _).trans ?_
    have := g_shift s hx
    linarith
  have hDx : D x - D p = (-s + θ) / j := by
    rw [eq_div_iff hjc]
    have : (j : ℂ) * (D x - D p) = (g 0 x - g 0 p) + (E x - E p) := by simp only [hE]; ring
    rw [mul_comm, this, hgs, hθ]; ring
  have hpη : D p - D 0 = p * η := by rcases hp with rfl | rfl <;> simp [hη]
  have h1η : (1 + η) ≠ 0 := by
    intro h0
    have h1 : η = -1 := by linear_combination h0
    rw [h1, norm_neg, norm_one, le_div_iff₀ hj0] at hηs
    linarith
  have hη1 : 1 - 2 / 1000 / j ≤ ‖1 + η‖ := by
    have := norm_sub_le (1 + η) η
    rw [add_sub_cancel_right, norm_one] at this; linarith
  refine ⟨(x + D x - D 0) / (1 + η), ?_, ?_⟩
  · rw [h.F_ch, h.ch_succ]
    congr 1
    have e : 1 + c.D j 0 1 - c.D j 0 0 = 1 + η := by rw [hη]; ring
    rw [e, mul_div_cancel₀ _ h1η]; ring
  · have e : (x + D x - D 0) / (1 + η) - p = (s * (1 - 1 / j) + θ / j) / (1 + η) := by
      rw [div_sub' h1η]
      congr 1
      have : D x = D p + (-s + θ) / j := by rw [← hDx]; ring
      have h2 : D p = D 0 + p * η := by rw [← hpη]; ring
      rw [this, h2]; field_simp; rw [hs]; ring
    have hji : 1 / (j : ℝ) ≤ 1 := by rw [div_le_iff₀ hj0]; linarith
    have hji0 : 0 < 1 / (j : ℝ) := by positivity
    have h3 : ‖s * (1 - 1 / j) + θ / j‖ ≤ (1 - 0.871 * (1 / j)) * ‖s‖ := by
      refine (norm_add_le _ _).trans ?_
      have e1 : (1 - 1 / j : ℂ) = ((1 - 1 / j : ℝ) : ℂ) := by push_cast; ring
      rw [norm_mul, e1, Complex.norm_real, Real.norm_of_nonneg (by linarith), norm_div, Complex.norm_natCast]
      have : ‖θ‖ / j ≤ 0.129 * ‖s‖ * (1 / j) := by
        rw [div_eq_mul_one_div]; exact mul_le_mul_of_nonneg_right hθs hji0.le
      nlinarith
    have hη2 : 1 - 2 / 1000 * (1 / j) ≤ ‖1 + η‖ := by
      have : (2 / 1000 / j : ℝ) = 2 / 1000 * (1 / j) := by ring
      linarith
    have h4 : 0 < ‖1 + η‖ := by linarith
    rw [e, norm_div, div_le_iff₀ h4]
    refine h3.trans ?_
    have e5 : 1 - 1 / (2 * (j : ℝ)) = 1 - 1 / 2 * (1 / j) := by field_simp
    rw [e5]
    set q := 1 / (j : ℝ)
    have h6 : (1 - 0.871 * q) ≤ (1 - 1 / 2 * q) * ‖1 + η‖ := by
      have : (1 - 1 / 2 * q) * (1 - 2 / 1000 * q) ≤ (1 - 1 / 2 * q) * ‖1 + η‖ :=
        mul_le_mul_of_nonneg_left hη2 (by linarith)
      nlinarith
    calc _ ≤ ((1 - 1 / 2 * q) * ‖1 + η‖) * ‖s‖ := mul_le_mul_of_nonneg_right h6 (norm_nonneg _)
      _ = _ := by ring

/-- The constants of `Base` are uniform over the family. -/
theorem exists_base {ι : Type*} {S : ι → Comp} {r : ℝ} (H : PassageHyp S r) :
    ∃ C : ℝ, ∃ j₀ k₀ : ℕ, 0 < C ∧ 2000 * C0 ≤ j₀ ∧ ∀ i, k₀ ≤ (S i).k → Base (S i) C j₀ := by
  obtain ⟨C, hC, h6⟩ := lemma_16_6
  obtain ⟨k₁, j₁, hj₁, h1⟩ := exists_est H (δ := 1 / 400) (by norm_num)
  obtain ⟨k₂, j₂, hj₂, h2⟩ := prop_16_5a H Real.pi_pos (by linarith [Real.pi_pos]) 2 (δ := 1 / 1000) (by norm_num)
  obtain ⟨j₃, hj₃⟩ := exists_nat_gt (2000 * C0)
  have hC0 := C0_ge
  have h3 : (2000 * C0 : ℝ) ≤ (max j₁ (max j₂ j₃) : ℕ) :=
    hj₃.le.trans (by exact_mod_cast (le_max_right _ _).trans (le_max_right _ _))
  refine ⟨128 * C * C0 ^ 2, max j₁ (max j₂ j₃), max k₁ k₂, by positivity, h3, fun i hi => ?_⟩
  have hest : ∀ j, max j₁ (max j₂ j₃) ≤ j → Est (S i) j 0 (1 / 400) := fun j hj =>
    (h1 i ((le_max_left _ _).trans hi) j ((le_max_left _ _).trans hj) 0 (by simp [cw_pos.le])).2
  have hbig : ∀ j, max j₁ (max j₂ j₃) ≤ j → 2000 * C0 ≤ j := fun j hj => h3.trans (by exact_mod_cast hj)
  refine ⟨by positivity, h3, hest, fun j hj x hx => ?_, fun j hj x hx => ?_, fun j hj x hx => ?_, fun j hj p hp x hx => ?_⟩
  · have hb := hbig j hj
    exact ((hest j hj).step_in (hest (j + 1) (by omega)) h6 (by linarith) hb hx).2
  · have hb := hbig j hj
    exact (hest j hj).step_out h6 (by linarith) hb hx
  · have hb := hbig j hj
    have hj0 : (0 : ℝ) < j := by linarith
    have h := hest j hj
    obtain ⟨Φ, -, hΦ⟩ := h.exists_prim
    have hxN : x ∈ Nn := by rcases hx with hx | hx
                            · exact mem_zero (by linarith)
                            · exact mem_half (by linarith)
    have m1 : (S i).ch j 0 x ∈ (S i).ch j 0 '' Nn := mem_image_of_mem _ hxN
    have m3 : (S i).u (j + 1) 0 ∈ (S i).ch j 0 '' Nn := by
      rw [h.u_succ]; exact mem_image_of_mem _ (mem_zero (by linarith [h.small_D hj0 hb (x := 0) (by simp)]))
    have i2 := h.step_int h6 hj0 (by linarith) zero_mem_Nn
    have hFu : (S i).F 0 ((S i).ch j 0 0) = (S i).u (j + 1) 0 := by
      rw [Est.ch_zero, Comp.u, Comp.u, Function.iterate_succ_apply']
    rw [hFu, Est.ch_zero, hΦ _ Est.u_mem _ m3] at i2
    rw [Comp.A, Comp.A, hΦ _ Est.u_mem _ m1, hΦ _ m3 _ m1]
    have e : Φ ((S i).ch j 0 x) - Φ ((S i).u j 0) - (Φ ((S i).ch j 0 x) - Φ ((S i).u (j + 1) 0)) - 1
        = Φ ((S i).u (j + 1) 0) - Φ ((S i).u j 0) - 1 := by ring
    rw [e]
    refine i2.trans ?_
    gcongr; norm_num
  · have hb := hbig j hj
    refine contr_aux (hest j hj) (by linarith) (fun x hx => ?_) hp hx
    have := (h2 i ((le_max_right _ _).trans hi) j ((le_max_left _ _).trans ((le_max_right _ _).trans hj)) 0
      (by simp; linarith [Real.pi_pos])).2.2 x hx
    simpa using this

/-! ## The setting of Section 18 -/

/-- A satellite component at its root: `k` the last denominator, `n` the period, `h` the shift of Section 15.3, and
`c = r_H = ψ_H(1)`. -/
structure Root where
  k : ℕ
  n : ℕ
  h : ℕ
  c : ℂ

namespace Root
variable (R : Root)
/-- The critical orbit `z_m = f^m(0)`. -/
def z (m : ℕ) : ℂ := (f R.c)^[m] 0
/-- The return `F_* = f^n`. -/
def F : ℂ → ℂ := (f R.c)^[R.n]
/-- `D_m`, the component of the interior of the filled Julia set that contains `z_m`. -/
noncomputable def D (m : ℕ) : Set ℂ := connectedComponentIn (interior (Kf R.c)) (R.z m)
end Root

/-- The immediate basins at the root, as far as they are quoted. PROVED where used (`RootActual.basins_of`; Leau-Fatou theory, [Mil90, Theorem 7.2 and
Corollary 7.10]): each attracting direction has an immediate basin `B t`, a component of the interior of the filled
Julia set that `F_*` maps into itself, on which the iterates of `F_*` tend to the parabolic point `β t`, and which
contains a critical point of `F_*`; different directions have different basins. From Lemma 15.1 (NEW, a count of petals):
there are `k` directions at each of the `n₋ = n/k` vertices, so `n` in all, and `f^h` fixes the vertices because `h` is a
multiple of `n₋`. -/
def Basins (R : Root) : Prop :=
  ∃ (B : Fin R.n → Set ℂ) (β : Fin R.n → ℂ), Function.Injective B ∧ ∀ t,
    (∃ y ∈ interior (Kf R.c), B t = connectedComponentIn (interior (Kf R.c)) y) ∧ MapsTo R.F (B t) (B t) ∧
    (∃ y ∈ B t, deriv R.F y = 0) ∧
    TendstoLocallyUniformlyOn (fun m => R.F^[m]) (fun _ => β t) atTop (B t) ∧ (f R.c)^[R.h] (β t) = β t

/-- **Hypotheses of Section 18** for a family `R` of satellite components at their roots. `S i m` is the component `i`
seen from the phase `m`, as in `Passage.Comp`: `z0 = z_m`, `zh = z_{m+h}`, `w0 = w_m`, `wh = w_{m+h}`, `w2h = w_{m+2h}`
(indices mod `n`).
* `passage`: the inputs of Section 16 (`PassageHyp`, all NEW), uniformly in the component and in the phase.
* `k_eq`, `F_root`, `z0_root`, `zh_root`, `w_link`: notation.
* `basins`: ACCEPTED, with the count of petals from Lemma 15.1.
* `lemma_10_2b`: Lemma 10.2(b) (NEW): a conformal map `Φ₀` of the half-plane onto `D₀` with `Φ₀(i) = 0` conjugates
  `g(ζ) = ζ - 1/ζ` to `F_*`.
PROVED where used (`RootActual.rootHyp`); the labels give the origin. -/
structure RootHyp {ι : Type*} (R : ι → Root) (S : ι → ℕ → Comp) (r : ℝ) : Prop where
  h_pos : ∀ i, 0 < (R i).h
  h_lt : ∀ i, (R i).h < (R i).n
  passage : PassageHyp (fun p : {p : ι × ℕ // p.2 < (R p.1).n} => S p.1.1 p.1.2) r
  k_eq : ∀ i m, (S i m).k = (R i).k
  F_root : ∀ i m, (S i m).F 0 = (R i).F
  z0_root : ∀ i m, (S i m).z0 0 = (R i).z m
  zh_root : ∀ i m, (S i m).zh 0 = (R i).z ((m + (R i).h) % (R i).n)
  w_link : ∀ i s, (S i ((R i).n - (R i).h)).wh s = (S i 0).w0 s ∧ (S i ((R i).n - (R i).h)).w2h s = (S i 0).wh s
  basins : ∀ i, Basins (R i)
  lemma_10_2b : ∀ i, ∃ Φ, Conf Φ ((R i).D 0) ∧ Φ I = 0 ∧ ∀ ζ ∈ Hp, (R i).F (Φ ζ) = Φ (ζ - 1 / ζ)

/-! ## Polynomials -/

lemma f_cont (c : ℂ) : Continuous (f c) := by unfold f; fun_prop
lemma f_diff (c : ℂ) : Differentiable ℂ (f c) := by unfold f; fun_prop

/-- `f^m` as a polynomial. -/
noncomputable def itP (c : ℂ) (m : ℕ) : Polynomial ℂ := (Polynomial.X ^ 2 + Polynomial.C c).comp^[m] Polynomial.X

lemma itP_eval (c : ℂ) (m : ℕ) (z : ℂ) : (itP c m).eval z = (f c)^[m] z := by
  rw [itP, Polynomial.iterate_comp_eval, Polynomial.eval_X]
  congr 1; funext w; simp [f]

lemma itP_succ (c : ℂ) (m : ℕ) : itP c (m + 1) = (itP c m) ^ 2 + Polynomial.C c := by
  rw [itP, Function.iterate_succ_apply', ← itP]; simp

lemma itP_natDegree (c : ℂ) (m : ℕ) : (itP c m).natDegree = 2 ^ m := by
  induction m with
  | zero => simp [itP]
  | succ m ih => rw [itP_succ, Polynomial.natDegree_add_C, Polynomial.natDegree_pow, ih, pow_succ]; ring

/-- A critical point of `f^m` is mapped to `0` before the time `m`. -/
lemma itP_crit (c : ℂ) (m : ℕ) (z : ℂ) (h : (itP c m).derivative.eval z = 0) : ∃ i < m, (f c)^[i] z = 0 := by
  induction m with
  | zero => simp [itP] at h
  | succ m ih =>
    rw [itP_succ] at h
    have h2 : (itP c m).eval z * (itP c m).derivative.eval z = 0 := by
      have h3 : 2 * ((itP c m).eval z * (itP c m).derivative.eval z) = 0 := by
        rw [← h]; simp [Polynomial.derivative_pow]; ring
      simpa using h3
    rcases mul_eq_zero.1 h2 with h3 | h3
    · exact ⟨m, by omega, by rw [← itP_eval]; exact h3⟩
    · obtain ⟨i, hi, h4⟩ := ih h3
      exact ⟨i, by omega, h4⟩

lemma iter_mul_n (c : ℂ) (n j : ℕ) : ((f c)^[n])^[j] = (f c)^[n * j] := (Function.iterate_mul _ _ _).symm

/-! ## The filled Julia set -/

lemma Kf_iff {c z : ℂ} (m : ℕ) : (f c)^[m] z ∈ Kf c ↔ z ∈ Kf c := by
  have e : range (fun i : ℕ => (f c)^[i] ((f c)^[m] z)) = (fun i => (f c)^[i] z) '' Ici m := by
    ext y; constructor
    · rintro ⟨i, rfl⟩; exact ⟨i + m, by simp, Function.iterate_add_apply _ _ _ _⟩
    · rintro ⟨i, hi, rfl⟩
      exact ⟨i - m, by dsimp only; rw [← Function.iterate_add_apply, Nat.sub_add_cancel hi]⟩
  have e2 : range (fun i : ℕ => (f c)^[i] z) = (fun i => (f c)^[i] z) '' Iio m ∪ (fun i => (f c)^[i] z) '' Ici m := by
    rw [← image_union, Iio_union_Ici, image_univ]
  constructor
  · intro h
    change Bornology.IsBounded (range fun i : ℕ => (f c)^[i] ((f c)^[m] z)) at h
    rw [e] at h
    change Bornology.IsBounded (range fun i : ℕ => (f c)^[i] z)
    rw [e2]; exact ((finite_Iio m).image _).isBounded.union h
  · intro h
    change Bornology.IsBounded (range fun i : ℕ => (f c)^[i] z) at h
    change Bornology.IsBounded (range fun i : ℕ => (f c)^[i] ((f c)^[m] z))
    rw [e]; exact h.subset (image_subset_range _ _)

lemma it_cont (c : ℂ) (m : ℕ) : Continuous (f c)^[m] := (f_cont c).iterate m
lemma it_diff (c : ℂ) (m : ℕ) : Differentiable ℂ (f c)^[m] := (f_diff c).iterate m

lemma it_open (c : ℂ) (m : ℕ) : IsOpenMap (f c)^[m] := by
  have h1 : IsOpenMap (f c) := by
    intro U hU
    have h2 : AnalyticOnNhd ℂ (f c) univ := fun z _ => (f_diff c).analyticAt z
    rcases h2.is_constant_or_isOpen isPreconnected_univ with h3 | h3
    · obtain ⟨w, hw⟩ := h3
      have h4 := hw 0 (mem_univ _)
      have h5 := hw 1 (mem_univ _)
      simp only [f] at h4 h5
      have : (1 : ℂ) = 0 := by linear_combination h5 - h4
      exact absurd this one_ne_zero
    · exact h3 U (subset_univ _) hU
  induction m with
  | zero => exact IsOpenMap.id
  | succ m ih => rw [Function.iterate_succ]; exact ih.comp h1

lemma int_iff {c z : ℂ} (m : ℕ) : (f c)^[m] z ∈ interior (Kf c) ↔ z ∈ interior (Kf c) := by
  constructor
  · intro h
    refine mem_interior.2 ⟨(f c)^[m] ⁻¹' interior (Kf c), fun x hx => (Kf_iff m).1 (interior_subset hx),
      isOpen_interior.preimage (it_cont c m), h⟩
  · intro h
    refine mem_interior.2 ⟨(f c)^[m] '' interior (Kf c), ?_, it_open c m _ isOpen_interior, mem_image_of_mem _ h⟩
    rintro _ ⟨x, hx, rfl⟩; exact (Kf_iff m).2 (interior_subset hx)

/-- The filled Julia set is bounded. -/
lemma Kf_bdd (c : ℂ) : Bornology.IsBounded (Kf c) := by
  refine (isBounded_closedBall (x := (0 : ℂ)) (r := ‖c‖ + 3)).subset fun z hz => ?_
  rw [mem_closedBall_zero_iff]
  by_contra h
  push Not at h
  have h1 : ∀ m : ℕ, ‖c‖ + 3 + m ≤ ‖(f c)^[m] z‖ := by
    intro m
    induction m with
    | zero => simp; exact h.le
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      set w := (f c)^[m] z
      have h2 : ‖w‖ ^ 2 - ‖c‖ ≤ ‖f c w‖ := by
        have := norm_sub_le (f c w) c
        rw [f, add_sub_cancel_right, norm_pow] at this
        rw [f]; linarith
      push_cast
      have h3 := norm_nonneg c
      have h4 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
      nlinarith
  have hz' : Bornology.IsBounded (range fun m : ℕ => (f c)^[m] z) := hz
  obtain ⟨M, hM⟩ := hz'.exists_norm_le
  obtain ⟨m, hm⟩ := exists_nat_gt M
  have h2 := hM _ (mem_range_self m)
  have := h1 m
  linarith [norm_nonneg c]

namespace Root
variable {R : Root}

lemma F_cont : Continuous R.F := it_cont _ _
lemma F_iter (j : ℕ) : R.F^[j] = (f R.c)^[R.n * j] := iter_mul_n _ _ _

lemma F_z (j m : ℕ) : R.F^[j] (R.z m) = R.z (j * R.n + m) := by
  rw [F_iter, z, z, ← Function.iterate_add_apply, mul_comm]

end Root

end MLC.Two
