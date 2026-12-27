/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Coordinates

@[expose] public section

/-! # SiblingPassage, Records

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part B -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp ell g kap hq cover X tpi_ne)
open MLC.Chains (UU ll JJ)

/-! ## The setting of Section 14 -/

/-- A record of (1.2) with the component `H` of period `n`, attached with the denominator `k`, the period `p` of the
record, the denominator `q` of the sibling `S`, and the binary words `A < B` of the angles `ϑ₀`, `ϑ₁` of `H`.
`c v = ψ_H(e^v)`; `w0, wh, w2h` are as in `Passage.Comp`; `Bo v` and `G v` are the inverse Böttcher coordinate and the
Green function at the parameter `c v`. -/
structure Rec where
  k : ℕ
  n : ℕ
  h : ℕ
  p : ℕ
  q : ℕ
  A : ℕ
  B : ℕ
  c : ℂ → ℂ
  w0 : ℂ → ℂ
  wh : ℂ → ℂ
  w2h : ℂ → ℂ
  Bo : ℂ → ℂ → ℂ
  G : ℂ → ℂ → ℝ

namespace Rec
variable (R : Rec)

/-- the return map `F = f_c^n` at `c = ψ_H(e^v)` -/
def F (v : ℂ) : ℂ → ℂ := (f (R.c v))^[R.n]
/-- the critical orbit `z_l = f_c^l(0)` -/
def z (v : ℂ) (l : ℕ) : ℂ := (f (R.c v))^[l] 0
/-- `H` as a component of Section 16 -/
def comp : Comp where
  k := R.k
  F := R.F
  z0 := fun _ => 0
  zh := fun v => R.z v R.h
  w0 := R.w0
  wh := R.wh
  w2h := R.w2h

/-- the angle `ϑ₀` -/
noncomputable def th0 : ℝ := R.A / ((2 : ℝ) ^ R.n - 1)
/-- the angle `γ_d`, with `γ = γ_q` (Proposition 14.1(c)) -/
noncomputable def ga (d : ℕ) : ℝ := Sib.gam R.n R.A R.B R.q d
/-- the point `y_d(s)` of depth `n(d+s) - 1` on the external ray of angle `γ_d` (Section 19) -/
noncomputable def y (v : ℂ) (d : ℕ) (s : ℝ) : ℂ := R.Bo v (dp (R.ga d) (R.n * (d + s) - 1))
/-- the point `ζ_j(s)` of depth `n(j+s)` on the external ray of angle `2^{(q-j)n-1} γ` (Section 19.3) -/
noncomputable def ze (v : ℂ) (j : ℕ) (s : ℝ) : ℂ :=
  R.Bo v (dp (2 ^ (R.n * (R.q - j) - 1) * R.ga R.q) (R.n * (j + s)))
/-- the point `w(s) = w⁺(s)` of depth `ns` on the external ray of angle `2^{n-1} ϑ₀` (Section 20.3) -/
noncomputable def w (v : ℂ) (s : ℝ) : ℂ := R.Bo v (dp (2 ^ (R.n - 1) * R.th0) (R.n * s))
/-- the parameter `c v` is the point of depth `nd` on the parameter ray of angle `γ`: then `G_c(0) = 2^{-nd}`, and the
critical value `c` has the external angle `γ` and the height `2^{1-nd}` [Mil00b, Appendix A] (Section 20.1) -/
def OnRay (v : ℂ) (d : ℝ) : Prop :=
  R.G v 0 = (2 : ℝ) ^ (-(R.n * d)) ∧ R.c v = R.Bo v (dp (R.ga R.q) (R.n * d - 1))

lemma comp_u (j : ℕ) (v : ℂ) : R.comp.u j v = R.z v (R.n * j) := by
  rw [Comp.u, z, Function.iterate_mul]; rfl
lemma comp_F (v : ℂ) : R.comp.F v = (f (R.c v))^[R.n] := rfl
lemma comp_uh (j : ℕ) (v : ℂ) : R.comp.uh j v = R.z v (R.n * j + R.h) := by
  rw [Comp.uh, z, Function.iterate_add_apply, Function.iterate_mul]; rfl
end Rec

/-- The right side of (17.2) for `w⁺`: `-1/2 - (1/(2πi)) log((e^{-σa} - 1)/(1 - e^a))` with the logarithm real at
`a = 0` (`exp_posW`). -/
noncomputable def posW (σ : ℝ) (a : ℂ) : ℂ :=
  -(1 / 2) - 1 / (2 * π * I) * (Real.log σ + ell (-σ * a) - ell a)

lemma posW_zero {σ : ℝ} : posW σ 0 = -(1 / 2) - 1 / (2 * π * I) * Real.log σ := by
  simp [posW, Passage.ell_zero]

/-- **Hypotheses from Sections 14, 16 and 17**, for a family `S` of records. All `o(1)` terms are cutoffs.
* `pass`: NEW, the hypotheses of `MLC.Passage` (Section 16).
* `kn` : `n = k n₋` (Section 14.1); `hAB`, `hB`, `odd`: Proposition 14.1(a); `kq`: `k ≥ q²` (Section 14.1).
* `bot`: ACCEPTED, the Böttcher coordinate, at the parameters `|v| < r`.
* `h164`: NEW, [Jas26b, Lemma 16.4].
* `h165`: NEW, [Jas26b, Proposition 16.5(a)] in every phase `i₀`; `Passage.prop_16_5a` proves the phase `0`.
* `h1710`: NEW, [Jas26b, Proposition 17.10, (17.2)] for `w⁺`, which is the portrait ray of angle `2^{n-1} ϑ₀` by
  [Jas26b, Proposition 17.12]. "`k → ∞`, `J/U → ∞`" is the cutoff `k ≥ k₀`, `J ≥ C U`.
PROVED where used (`Sib19.fam`); the labels give the origin. -/
structure Fam {ι : Type*} (S : ι → Rec) (r : ℝ) : Prop where
  pass : PassageHyp (fun i => (S i).comp) r
  kn : ∀ i, (S i).k ≤ (S i).n
  hn : ∀ i, 1 ≤ (S i).n
  hAB : ∀ i, (S i).A < (S i).B
  hB : ∀ i, (S i).B < 2 ^ (S i).n - 1
  odd : ∀ i, Odd (((S i).B : ℤ) - (S i).A)
  q2 : ∀ i, 2 ≤ (S i).q
  kq : ∀ i, (S i).q ^ 2 ≤ (S i).k
  bot : ∀ i v, ‖v‖ < r → Bot ((S i).c v) ((S i).Bo v) ((S i).G v)
  h164 : ∀ ε : ℝ, 0 < ε → ε < 2 * π → ∃ k₀ J₀ : ℕ, ∃ C : ℝ, ∀ i, k₀ ≤ (S i).k → ∀ J : ℕ, J₀ ≤ J →
    ∀ v : ℂ, ‖J * v‖ ≤ 2 * π - ε →
      (∀ a ≤ J * (S i).n, ∀ b ≤ J * (S i).n, (S i).z v a = (S i).z v b → a = b) ∧
      (S i).G v 0 ≤ C * (2 : ℝ) ^ (-((J : ℝ) * (S i).n))
  h165 : ∀ ε : ℝ, 0 < ε → ε < 2 * π → ∀ R δ : ℝ, 0 < δ → ∃ k₀ J₀ : ℕ, ∀ i, k₀ ≤ (S i).k → ∀ J : ℕ, J₀ ≤ J →
    ∀ v : ℂ, ‖J * v‖ ≤ 2 * π - ε → ∀ i₀ < (S i).n,
      let u := (S i).z v (J * (S i).n + i₀)
      let e := (S i).z v (J * (S i).n + (i₀ + (S i).h) % (S i).n) - u
      e ≠ 0 ∧ ∀ x : ℂ, ‖x‖ ≤ R → ‖J * (((S i).F v (u + e * x) - (u + e * x)) / e) - g (J * v) x‖ ≤ δ
  h1710 : ∀ K : Set (ℝ × ℂ), IsCompact K → K ⊆ {t | 0 < t.1 ∧ ‖t.2‖ * max 1 t.1 < 2 * π} → ∀ δ : ℝ, 0 < δ →
    ∃ k₀ : ℕ, ∃ C : ℝ, ∀ i, k₀ ≤ (S i).k → ∀ J : ℕ, C * UU (S i).p ≤ J → ∀ (s : ℝ) (v : ℂ),
      (s / J, (J : ℂ) * v) ∈ K → (S i).G v 0 < (2 : ℝ) ^ (-((S i).n * s)) ∧
        ‖((S i).w v s - (S i).comp.u J v) / (S i).comp.e J v - posW (s / J) (J * v)‖ ≤ δ

/-- `l_* = ⌊q^{1/25}⌋` -/
noncomputable def ls (q : ℕ) : ℕ := ⌊(q : ℝ) ^ (1 / 25 : ℝ)⌋₊
/-- `l₁ = ⌈q^{3/50}⌉` -/
noncomputable def l1 (q : ℕ) : ℕ := ⌈(q : ℝ) ^ (3 / 50 : ℝ)⌉₊

/-- "`p → ∞`" along the filter `L`: `q → ∞` and `U = o(q^a)` for every `a > 0` (Section 14.1). For the records with a
fixed `θ` and `q = ⌊p^{θ/2}⌋` this holds for the filter `comap p atTop` (`Lg.of_theta`). -/
structure Lg {ι : Type*} (S : ι → Rec) (L : Filter ι) : Prop where
  q_top : Tendsto (fun i => (S i).q) L atTop
  U_small : ∀ a : ℝ, 0 < a → Tendsto (fun i => UU (S i).p / ((S i).q : ℝ) ^ a) L (𝓝 0)

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ}

lemma Fam.comp' (H : Fam S r) {κ : Type*} (g : κ → ι) : Fam (S ∘ g) r where
  pass :=
    { r_pos := H.pass.r_pos
      analytic := fun i => H.pass.analytic (g i)
      analytic_z0 := fun i => H.pass.analytic_z0 (g i)
      analytic_zh := fun i => H.pass.analytic_zh (g i)
      fixed := fun i => H.pass.fixed (g i)
      mult := fun i => H.pass.mult (g i)
      d0_ne := fun i => H.pass.d0_ne (g i)
      lemma_16_4 := fun ε h h' => by
        obtain ⟨a, b, h1⟩ := H.pass.lemma_16_4 ε h h'; exact ⟨a, b, fun i => h1 (g i)⟩
      prop_15_5b := fun δ h => by
        obtain ⟨a, b, h0, h1⟩ := H.pass.prop_15_5b δ h; exact ⟨a, b, h0, fun i => h1 (g i)⟩
      prop_15_6a := fun A δ h => by
        obtain ⟨a, b, h0, h1⟩ := H.pass.prop_15_6a A δ h; exact ⟨a, b, h0, fun i => h1 (g i)⟩
      prop_16_3 := fun K h h' r' h2 h3 δ h4 => by
        obtain ⟨a, b, h1⟩ := H.pass.prop_16_3 K h h' r' h2 h3 δ h4; exact ⟨a, b, fun i => h1 (g i)⟩ }
  kn := fun i => H.kn (g i)
  hn := fun i => H.hn (g i)
  hAB := fun i => H.hAB (g i)
  hB := fun i => H.hB (g i)
  odd := fun i => H.odd (g i)
  q2 := fun i => H.q2 (g i)
  kq := fun i => H.kq (g i)
  bot := fun i => H.bot (g i)
  h164 := fun ε h h' => by obtain ⟨a, b, C, h1⟩ := H.h164 ε h h'; exact ⟨a, b, C, fun i => h1 (g i)⟩
  h165 := fun ε h h' R δ h2 => by
    obtain ⟨a, b, h1⟩ := H.h165 ε h h' R δ h2; exact ⟨a, b, fun i => h1 (g i)⟩
  h1710 := fun K h h' δ h2 => by
    obtain ⟨a, b, h1⟩ := H.h1710 K h h' δ h2; exact ⟨a, b, fun i => h1 (g i)⟩

lemma Lg.comp' {L : Filter ι} (hL : Lg S L) {κ : Type*} {g : κ → ι} {M : Filter κ} (hg : Tendsto g M L) :
    Lg (S ∘ g) M := ⟨hL.q_top.comp hg, fun a ha => (hL.U_small a ha).comp hg⟩

lemma Lg.mono {L M : Filter ι} (hL : Lg S L) (h : M ≤ L) : Lg S M := hL.comp' (g := id) h

/-- a statement uniform in `x` is a statement about all selections `x i` -/
lemma ev_all {X : Type*} [Nonempty X] {L : Filter ι} {P : ι → X → Prop}
    (h : ∀ x : ι → X, ∀ᶠ i in L, P i (x i)) : ∀ᶠ i in L, ∀ x, P i x := by
  classical
  have h1 : ∀ i, ∃ x, P i x → ∀ x, P i x := fun i => by
    by_cases h : ∀ x, P i x
    · exact ⟨Classical.arbitrary X, fun _ => h⟩
    · push Not at h; obtain ⟨x, hx⟩ := h; exact ⟨x, fun h => absurd h hx⟩
  choose x hx using h1
  exact (h x).mono fun i hi => hx i hi

end

/-! ## The points at the angles -/

namespace Rec
variable {R : Rec} {v : ℂ}

lemma two_pow_pos' (hn : 1 ≤ R.n) : (0 : ℝ) < 2 ^ R.n - 1 := by
  have : (2 : ℝ) ^ 1 ≤ 2 ^ R.n := pow_le_pow_right₀ (by norm_num) hn
  linarith

lemma dom_iff {x d : ℝ} : R.G v 0 < (dp x d).re ↔ R.G v 0 < (2 : ℝ) ^ (-d) := by rw [dp_re]

/-- points of the same depth at angles that differ by an integer are equal -/
lemma Bo_congr (T : Bot (R.c v) (R.Bo v) (R.G v)) {x x' d d' : ℝ} (hd : d = d') (hG : R.G v 0 < (2 : ℝ) ^ (-d))
    (h : ∃ m : ℤ, x = x' + m) : R.Bo v (dp x d) = R.Bo v (dp x' d') := by
  subst hd
  obtain ⟨m, rfl⟩ := h
  rw [dp_add_int, T.per_int (dom_iff.2 hG)]

lemma f_iter_Bo (T : Bot (R.c v) (R.Bo v) (R.G v)) {x d : ℝ} (hG : R.G v 0 < (2 : ℝ) ^ (-d)) (N : ℕ) :
    (f (R.c v))^[N] (R.Bo v (dp x d)) = R.Bo v (dp (2 ^ N * x) (d - N)) := by
  rw [T.iter (dom_iff.2 hG), dp_mul]

lemma lower (_T : Bot (R.c v) (R.Bo v) (R.G v)) {d : ℝ} (hG : R.G v 0 < (2 : ℝ) ^ (-d)) {d' : ℝ} (h : d' ≤ d) :
    R.G v 0 < (2 : ℝ) ^ (-d') :=
  hG.trans_le (Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith))

/-- `F(w(s)) = w(s-1)` -/
lemma F_w (T : Bot (R.c v) (R.Bo v) (R.G v)) (hn : 1 ≤ R.n) {s : ℝ} (hG : R.G v 0 < (2 : ℝ) ^ (-(R.n * s))) :
    R.F v (R.w v s) = R.w v (s - 1) := by
  rw [F, w, f_iter_Bo T hG, w]
  refine Bo_congr T (by ring) (lower T hG (by simp)) ⟨2 ^ (R.n - 1) * R.A, ?_⟩
  have h := (two_pow_pos' hn).ne'
  rw [th0]; push_cast; field_simp; ring

/-- `F^m(w(s)) = w(s-m)` -/
lemma F_iter_w (T : Bot (R.c v) (R.Bo v) (R.G v)) (hn : 1 ≤ R.n) {s : ℝ}
    (hG : R.G v 0 < (2 : ℝ) ^ (-(R.n * s))) (m : ℕ) : (R.F v)^[m] (R.w v s) = R.w v (s - m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Function.iterate_succ_apply', ih, F_w T hn]
    · congr 1; push_cast; ring
    · refine lower T hG ?_
      have : (0 : ℝ) ≤ R.n * m := by positivity
      nlinarith

/-- (19.6), first identity: `ζ_j(s) = f^{n-1}(y_{j+1}(s))` -/
lemma ze_eq_y (T : Bot (R.c v) (R.Bo v) (R.G v)) (hn : 1 ≤ R.n) {j : ℕ} (hj : j < R.q) {s : ℝ}
    (hG : R.G v 0 < (2 : ℝ) ^ (-(R.n * ((j + 1 : ℕ) + s) - 1))) :
    R.ze v j s = (f (R.c v))^[R.n - 1] (R.y v (j + 1) s) := by
  have hc : ((R.n - 1 : ℕ) : ℝ) = R.n - 1 := by rw [Nat.cast_sub hn]; simp
  rw [y, f_iter_Bo T hG, ze]
  obtain ⟨m, hm⟩ := Sib.gam_double (A := R.A) (B := R.B) hn (show j + 1 ≤ R.q by omega)
  refine Bo_congr T (by rw [hc]; push_cast; ring) (lower T hG ?_) ⟨2 ^ (R.n - 1) * m, ?_⟩
  · push_cast
    have : (1 : ℝ) ≤ R.n := by exact_mod_cast hn
    linarith
  · have e1 : (2 : ℝ) ^ (R.n * (R.q - j) - 1) = 2 ^ (R.n - 1) * 2 ^ (R.n * (R.q - (j + 1))) := by
      rw [← pow_add]; congr 1
      rw [show R.q - j = R.q - (j + 1) + 1 by omega, mul_add, mul_one]; omega
    rw [ga, e1, mul_assoc, hm, ga]; push_cast; ring

/-- (19.6), second identity -/
lemma F_ze (T : Bot (R.c v) (R.Bo v) (R.G v)) (hn : 1 ≤ R.n) {j : ℕ} (hj : j + 1 < R.q) {s : ℝ}
    (hG : R.G v 0 < (2 : ℝ) ^ (-(R.n * ((j + 1 : ℕ) + s)))) : R.F v (R.ze v (j + 1) s) = R.ze v j s := by
  rw [F, ze, f_iter_Bo T hG, ze]
  refine Bo_congr T (by push_cast; ring) (lower T hG (by simp)) ⟨0, ?_⟩
  have e1 : (2 : ℝ) ^ (R.n * (R.q - j) - 1) = 2 ^ R.n * 2 ^ (R.n * (R.q - (j + 1)) - 1) := by
    rw [← pow_add]; congr 1
    have : 1 ≤ R.n * (R.q - (j + 1)) := Nat.mul_pos hn (by omega)
    rw [show R.q - j = R.q - (j + 1) + 1 by omega, mul_add, mul_one]; omega
  rw [e1]; push_cast; ring

lemma F_iter_ze (T : Bot (R.c v) (R.Bo v) (R.G v)) (hn : 1 ≤ R.n) {j : ℕ} {s : ℝ} (m : ℕ) (hj : j + m < R.q)
    (hG : R.G v 0 < (2 : ℝ) ^ (-(R.n * ((j + m : ℕ) + s)))) : (R.F v)^[m] (R.ze v (j + m) s) = R.ze v j s := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [Function.iterate_succ_apply, show j + (m + 1) = j + m + 1 by ring, F_ze (j := j + m) T hn (by omega) hG]
    refine ih (by omega) (lower T hG ?_)
    have : (0 : ℝ) ≤ R.n := by positivity
    push_cast; nlinarith

/-- (20.1): `z_{(mq+j)n} = ζ_{q-j}(s)` at the point of depth `nd`, `d = (m+1)q + s`, of the parameter ray -/
lemma z_eq_ze (T : Bot (R.c v) (R.Bo v) (R.G v)) (hn : 1 ≤ R.n) {m j : ℕ} (h1 : 1 ≤ j) (hj : j ≤ R.q) {s : ℝ}
    (h : R.OnRay v ((m + 1) * R.q + s)) (hq : 2 ≤ R.q) :
    R.z v (R.n * (m * R.q + j)) = R.ze v (R.q - j) s := by
  obtain ⟨hG0, hc⟩ := h
  have hN : 1 ≤ R.n * (m * R.q + j) := Nat.mul_pos hn (by omega)
  set N := R.n * (m * R.q + j) with hNdef
  have hz : R.z v N = (f (R.c v))^[N - 1] (R.c v) := by
    have h0 : f (R.c v) 0 = R.c v := by simp [f]
    have h00 : (f (R.c v))^[N - 1] (R.c v) = (f (R.c v))^[N - 1] (f (R.c v) 0) := by rw [h0]
    rw [h00, ← Function.iterate_succ_apply, z]; congr 2; omega
  have hG : R.G v 0 < (2 : ℝ) ^ (-(R.n * ((m + 1) * R.q + s) - 1)) := by
    rw [hG0]; exact Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by linarith)
  have hNc : ((N - 1 : ℕ) : ℝ) = R.n * (m * R.q + j) - 1 := by
    rw [Nat.cast_sub hN, hNdef]; push_cast; ring
  have hjc : ((R.q - j : ℕ) : ℝ) = R.q - j := by rw [Nat.cast_sub hj]
  rw [hz.trans (congrArg (fun x => (f (R.c v))^[N - 1] x) hc)]
  rw [f_iter_Bo T hG, ze]
  -- the angle
  have hq1 : 1 ≤ R.q := by omega
  have h0 := Sib.two_pow_sub_pos hn hq1
  obtain ⟨a, ha⟩ : ((2 : ℤ) ^ (R.n * R.q) - 1) ∣ 2 ^ (R.n * R.q * m) - 1 := by
    rw [pow_mul _ (R.n * R.q) m]; simpa only [one_pow] using sub_dvd_pow_sub_pow ((2 : ℤ) ^ (R.n * R.q)) 1 m
  have ha' : (2 : ℝ) ^ (R.n * R.q * m) - 1 = (2 ^ (R.n * R.q) - 1) * a := by exact_mod_cast ha
  -- `(2^{nq} - 1) γ` is an integer
  obtain ⟨b, hb⟩ : ∃ b : ℤ, ((2 : ℝ) ^ (R.n * R.q) - 1) * R.ga R.q = b := by
    obtain ⟨e, he⟩ : ((2 : ℤ) ^ R.n - 1) ∣ 2 ^ (R.n * R.q) - 1 := by
      rw [pow_mul]; simpa using sub_dvd_pow_sub_pow ((2 : ℤ) ^ R.n) 1 R.q
    have he' : (2 : ℝ) ^ (R.n * R.q) - 1 = (2 ^ R.n - 1) * e := by exact_mod_cast he
    refine ⟨e * R.A + (R.B - R.A), ?_⟩
    have h2 := (two_pow_pos' hn).ne'
    rw [ga, Sib.gam, Nat.sub_self, mul_zero, pow_zero, one_mul, mul_add, mul_div_cancel₀ _ h0.ne']
    nth_rewrite 1 [he']
    push_cast; field_simp
  refine Bo_congr T ?_ ?_ ⟨2 ^ (R.n * j - 1) * a * b, ?_⟩
  · rw [hNc, hjc]; ring
  · rw [hG0]
    refine Real.rpow_lt_rpow_of_exponent_lt (by norm_num) ?_
    rw [hNc]
    have h3 : (1 : ℝ) ≤ R.n := by exact_mod_cast hn
    have h4 : (1 : ℝ) ≤ j := by exact_mod_cast h1
    have h5 : (0 : ℝ) ≤ m * R.q := by positivity
    nlinarith
  · have hnj : 1 ≤ R.n * j := Nat.mul_pos hn h1
    have e1 : (2 : ℝ) ^ (N - 1) = 2 ^ (R.n * j - 1) * 2 ^ (R.n * R.q * m) := by
      rw [← pow_add]; congr 1
      have : N = R.n * j + R.n * R.q * m := by rw [hNdef]; ring
      omega
    rw [show R.q - (R.q - j) = j by omega, e1]
    have e2 : (2 : ℝ) ^ (R.n * R.q * m) = 1 + (2 ^ (R.n * R.q) - 1) * a := by linarith
    rw [e2]; push_cast; rw [← hb]; ring

end Rec
end MLC.SibP
