/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Coordinates

@[expose] public section

/-! # PropositionA3, First Step

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section stepA

lemma quad_second {F : ℂ → ℂ} (hF : Differentiable ℂ F) {μ κ : ℂ} {η : ℝ}
    (h : ∀ w : ℂ, ‖w‖ ≤ 1 → ‖F w - (μ * w + κ * w ^ 2)‖ ≤ η) : ‖deriv (deriv F) 0 - 2 * κ‖ ≤ 8 * η := by
  have dp : Differentiable ℂ fun w : ℂ => μ * w + κ * w ^ 2 := by fun_prop
  have dp1 : ∀ w, HasDerivAt (fun w : ℂ => μ * w + κ * w ^ 2) (μ + κ * (2 * w)) w := fun w => by
    have a1 := (hasDerivAt_id' w).const_mul μ
    have a2 : HasDerivAt (fun w : ℂ => w ^ 2) (2 * w) w := by simpa using hasDerivAt_pow 2 w
    simpa using a1.fun_add (a2.const_mul κ)
  have h4 := Quad.NT.second_deriv_le (F := fun w => F w - (μ * w + κ * w ^ 2)) (b := 0) (b' := 0)
    one_pos (hF.sub dp).differentiableOn (M := η) fun z hz => by
      rw [sub_zero]; exact h z (by rw [mem_ball_zero_iff] at hz; exact hz.le)
  have h5 : deriv (deriv fun w => F w - (μ * w + κ * w ^ 2)) 0 = deriv (deriv F) 0 - 2 * κ := by
    rw [show (deriv fun w => F w - (μ * w + κ * w ^ 2)) = fun w => deriv F w - (μ + κ * (2 * w)) from
      funext fun w => ((hF w).hasDerivAt.sub (dp1 w)).deriv]
    have a1 : DifferentiableAt ℂ (deriv F) 0 := (hF.contDiff (n := 2)).differentiable_deriv_two 0
    have a2 : HasDerivAt (fun w : ℂ => μ + κ * (2 * w)) (κ * 2) 0 := by
      simpa using (((hasDerivAt_id' (0 : ℂ)).const_mul (2 : ℂ)).const_mul κ).const_add μ
    rw [(a1.hasDerivAt.fun_sub a2).deriv]; ring
  rw [h5] at h4
  simpa using h4

set_option maxHeartbeats 1000000 in
/-- **A.3, "The two smallest moduli are comparable".** For stationary cycles with multipliers tending to `1` the ratio
`L` does not tend to infinity. `T` is a constant that only depends on `A`. -/
theorem stepA (_hU : Cusp.Uniformization) {A T₀ : ℝ} (hA : 0 < A)
    (hmodel : ∀ (T : ℝ) (c : ℂ) (p : ℕ) (b : ℕ → ℂ), T₀ ≤ T →
      Crit.Big T c p b → ∀ i, 1 ≤ i → i ≤ p → ∃ κ : ℂ, (‖κ‖ = ‖Cusp.mult p b‖ / 2 ∨ ‖κ‖ = ‖Cusp.mult p b‖ ^ 2 / 4) ∧
      ∀ w : ℂ, ‖w‖ ≤ 1 → ‖((fun z => z ^ 2 + c)^[p] (b i + Crit.ell c p b i * w) - b i) / Crit.ell c p b i -
        (Cusp.mult p b * w + κ * w ^ 2)‖ ≤ A / T)
    {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] (B : ∀ n, Cycle (c n) (p n))
    (hb : ∀ n, ‖(B n).b 0‖ = (B n).rad) (hμ : Tendsto (fun n => (B n).mult) atTop (𝓝 1)) (hμ1 : ∀ n, (B n).mult ≠ 1)
    (hμ' : ∀ n, ‖(B n).mult - 1‖ ≤ 1 / 2)
    (hd : ∀ n, (B n).dmult = 0) {T : ℝ} (hT₀ : T₀ ≤ T) (hT20 : 20 ≤ T) (hTA : 128 * A ≤ T)
    (hBig : ∀ n, Crit.Big T (c n) (p n) (Crit.seqc (B n) 0))
    (hBig' : ∀ T : ℝ, 1 ≤ T → ∀ᶠ n in atTop, Crit.Big T (c n) (p n) (Crit.seqc (B n) 0)) : False := by
  have hlow : ∀ n, 1 / 2 ≤ ‖(B n).mult‖ := fun n => by
    have := norm_sub_norm_le (1 : ℂ) (B n).mult; rw [norm_one, norm_sub_rev] at this; linarith [hμ' n]
  have hup : ∀ n, ‖(B n).mult‖ ≤ 3 / 2 := fun n => by
    have := norm_sub_norm_le (B n).mult 1; rw [norm_one] at this; linarith [hμ' n]
  have hm0 : ∀ n, (B n).mult ≠ 0 := fun n h => by have := hlow n; rw [h, norm_zero] at this; linarith
  have hu : ∀ n i, 0 < (B n).unit i := fun n i => (B n).unit_pos (hm0 n) i
  choose j hj using fun n => Finite.exists_min (B n).unit
  set l : ℕ → ℝ := fun n => (B n).unit (j n) with hl
  have hl0 : ∀ n, 0 < l n := fun n => hu n _
  have hlc : ∀ n, (l n : ℂ) ≠ 0 := fun n => Complex.ofReal_ne_zero.2 (hl0 n).ne'
  -- the model of the return
  have hret : ∀ n (T' : ℝ), T₀ ≤ T' → Crit.Big T' (c n) (p n) (Crit.seqc (B n) 0) → ∀ i : ZMod (p n), ∃ κ : ℂ,
      (‖κ‖ = ‖(B n).mult‖ / 2 ∨ ‖κ‖ = ‖(B n).mult‖ ^ 2 / 4) ∧ ∀ w : ℂ, ‖w‖ ≤ 1 →
        ‖(B n).ret i w - ((B n).mult * w + κ * w ^ 2)‖ ≤ A / T' := fun n T' hT' hn i => by
    obtain ⟨h1, h2, -⟩ := Crit.idx_spec i
    obtain ⟨κ, h3, h4⟩ := hmodel _ _ _ _ hT' hn (Crit.idx i) h1 h2
    rw [Crit.mult_seqc] at h3 h4
    rw [Crit.seqc_idx, ← Crit.unit_eq (B n) (hb n)] at h4
    exact ⟨κ, h3, h4⟩
  have hκ : ∀ n (κ : ℂ), (‖κ‖ = ‖(B n).mult‖ / 2 ∨ ‖κ‖ = ‖(B n).mult‖ ^ 2 / 4) → 1 / 16 ≤ ‖κ‖ ∧ ‖κ‖ ≤ 1 := fun n κ h => by
    have h1 := hlow n; have h2 := hup n
    rcases h with h | h <;> rw [h] <;> constructor <;> nlinarith
  -- separation
  have hdisj : ∀ n i k, i ≠ k → Disjoint (ball ((B n).b i) (1 * (B n).unit i)) (ball ((B n).b k) (1 * (B n).unit k)) := by
    intro n i k hik
    obtain ⟨h1, h2, h3⟩ := Crit.idx_spec i
    obtain ⟨h4, h5, h6⟩ := Crit.idx_spec k
    have h7 := (hBig n).disjoint le_rfl (by linarith) h1 h2 h4 h5 (fun h => hik (by rw [← h3, ← h6, h]))
    rw [Crit.seqc_idx, Crit.seqc_idx, ← Crit.unit_eq (B n) (hb n), ← Crit.unit_eq (B n) (hb n)] at h7
    exact h7
  have hsep : ∀ n i k, i ≠ k → 2 * l n ≤ ‖(B n).b i - (B n).b k‖ := by
    intro n i k hik
    have h1 := (disjoint_ball_ball_iff (by have := hu n i; positivity) (by have := hu n k; positivity)).1 (hdisj n i k hik)
    rw [dist_eq_norm] at h1
    have := hj n i; have := hj n k
    simp only [hl]; linarith
  -- second derivatives
  have hF : ∀ n, Differentiable ℂ (f (c n))^[p n] := fun n => (Quad.differentiable_f _).iterate _
  have hF' : ∀ n, Differentiable ℂ (deriv (f (c n))^[p n]) := fun n =>
    ((hF n).contDiff (n := 2)).differentiable_deriv_two
  have dret : ∀ n i w, HasDerivAt ((B n).ret i) (deriv (f (c n))^[p n] ((B n).b i + (B n).unit i * w)) w := by
    intro n i w
    have h1 : HasDerivAt (fun w : ℂ => (B n).b i + (B n).unit i * w) ((B n).unit i : ℂ) w := by
      simpa using ((hasDerivAt_id' w).const_mul ((B n).unit i : ℂ)).const_add ((B n).b i)
    have h2 := (((hF n _).hasDerivAt.comp w h1).sub_const ((B n).b i)).div_const ((B n).unit i : ℂ)
    have h3 : ((B n).unit i : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (hu n i).ne'
    rw [mul_div_assoc, div_self h3, mul_one] at h2
    exact h2
  have dret2 : ∀ n i, deriv (deriv ((B n).ret i)) 0 = (B n).unit i * deriv (deriv (f (c n))^[p n]) ((B n).b i) := by
    intro n i
    have h1 : HasDerivAt (fun w : ℂ => (B n).b i + (B n).unit i * w) ((B n).unit i : ℂ) 0 := by
      simpa using ((hasDerivAt_id' (0 : ℂ)).const_mul ((B n).unit i : ℂ)).const_add ((B n).b i)
    rw [show deriv ((B n).ret i) = fun w => deriv (f (c n))^[p n] ((B n).b i + (B n).unit i * w) from
      funext fun w => (dret n i w).deriv]
    have h2 := ((hF' n ((B n).b i + (B n).unit i * 0)).hasDerivAt.comp (0 : ℂ) h1).deriv
    rw [mul_zero, add_zero] at h2
    rw [mul_comm]; exact h2
  have hdiff : ∀ n i, Differentiable ℂ ((B n).ret i) := fun n i w => (dret n i w).differentiableAt
  have hT1 : 0 < T := by linarith
  have hAT : A / T ≤ 1 / 128 := by rw [div_le_iff₀ hT1]; linarith
  have hret2 : ∀ n i, 1 / 16 ≤ ‖deriv (deriv ((B n).ret i)) 0‖ ∧ ‖deriv (deriv ((B n).ret i)) 0‖ ≤ 3 := by
    intro n i
    obtain ⟨κ, h1, h2⟩ := hret n T hT₀ (hBig n) i
    have h3 := hκ n κ h1
    have h4 := quad_second (hdiff n i) h2
    have h6 := norm_sub_norm_le (2 * κ) (deriv (deriv ((B n).ret i)) 0)
    have h7 := norm_sub_norm_le (deriv (deriv ((B n).ret i)) 0) (2 * κ)
    rw [norm_sub_rev] at h6
    rw [norm_mul, Complex.norm_ofNat] at h6 h7
    constructor <;> linarith [h3.1, h3.2]
  -- the coefficients of `(1 - μ) Λ^* Q`
  set ω : ℕ → ℂ := fun n => 1 - (B n).mult with hω
  have hω0 : ∀ n, 1 - (B n).mult ≠ 0 := fun n => sub_ne_zero.2 (hμ1 n).symm
  have hcoef : ∀ n i, ω n * ((l n : ℂ) * (B n).a i) = (l n / (B n).unit i : ℂ) * (deriv (deriv ((B n).ret i)) 0 / (B n).mult) := by
    intro n i
    have h3 : ((B n).unit i : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (hu n i).ne'
    rw [dret2, Quad.Cycle.a, ((B n).hasDerivAt_return i).deriv]
    have := hω0 n; have := hm0 n
    simp only [hω]; field_simp
  have hcn : ∀ n i, ‖ω n * ((l n : ℂ) * (B n).a i)‖ ≤ 6 := by
    intro n i
    rw [hcoef, norm_mul, norm_div, norm_div, Complex.norm_real, Complex.norm_real, Real.norm_of_nonneg (hl0 n).le,
      Real.norm_of_nonneg (hu n i).le]
    have h1 : l n / (B n).unit i ≤ 1 := (div_le_one (hu n i)).2 (hj n i)
    have h2 : ‖deriv (deriv ((B n).ret i)) 0‖ / ‖(B n).mult‖ ≤ 6 := by
      rw [div_le_iff₀ (by linarith [hlow n])]; linarith [(hret2 n i).2, hlow n]
    have h3 : 0 ≤ l n / (B n).unit i := div_nonneg (hl0 n).le (hu n i).le
    have h4 := mul_le_mul h1 h2 (by positivity) zero_le_one
    linarith
  have hcj : ∀ n, 1 / 32 ≤ ‖ω n * ((l n : ℂ) * (B n).a (j n))‖ := by
    intro n
    rw [hcoef, div_self (hlc n), one_mul, norm_div, le_div_iff₀ (by linarith [hlow n])]
    linarith [(hret2 n (j n)).1, hup n]
  -- branches
  have hbr : ∀ n (i : ZMod (p n)) (k : ℕ), k ≤ p n → ∃ G : ℂ → ℂ, DifferentiableOn ℂ G (ball ((B n).b i) (1 / 2048 * (B n).unit i)) ∧
      (∀ z ∈ ball ((B n).b i) (1 / 2048 * (B n).unit i), (f (c n))^[k] (G z) = z) ∧ G ((B n).b i) = (B n).b (i - k) ∧
      MapsTo G (ball ((B n).b i) (1 / 2048 * (B n).unit i)) (ball ((B n).b (i - k)) ((B n).unit (i - k))) := by
    intro n i k hk
    obtain ⟨h1, h2, h3⟩ := Crit.idx_spec i
    obtain ⟨m, hj1, hj, hjk, G, g1, g2, g3, g4, g5⟩ := (hBig n).branch hT20 h1 h2 hk
    have h4 : i - (k : ZMod (p n)) = m := by
      rw [← h3]
      rcases hjk with h | h
      · rw [← h]; push_cast; ring
      · have : ((Crit.idx i + p n : ℕ) : ZMod (p n)) = Crit.idx i := by simp
        rw [← this, ← h]; push_cast; ring
    have h5 : Crit.seqc (B n) 0 m = (B n).b (i - k) := by rw [h4]; simp [Crit.seqc]
    have h6 : (B n).unit (i - k) = Crit.ell (c n) (p n) (Crit.seqc (B n) 0) m := by
      rw [h4, Crit.unit_eq (B n) (hb n), Crit.idx_eq hj1 hj]
    rw [Crit.seqc_idx, ← Crit.unit_eq (B n) (hb n)] at g1 g2 g5
    rw [Crit.seqc_idx, h5] at g3
    rw [h5, ← h6] at g5
    exact ⟨G, g1, g2, g3, g5⟩
  choose G g1 g2 g3 g4 using fun n (k : ℕ) (hk : k ≤ p n) => hbr n (j n) k hk
  set K : ℕ → ℂ → ℂ := fun n x => (G n (p n) le_rfl ((B n).b (j n) + l n * x) - (B n).b (j n)) / l n with hKdef
  have hmem : ∀ n, ∀ x ∈ ball (0 : ℂ) (1 / 2048), (B n).b (j n) + l n * x ∈ ball ((B n).b (j n)) (1 / 2048 * (B n).unit (j n)) := by
    intro n x hx
    rw [mem_ball_zero_iff] at hx
    rw [mem_ball_iff_norm, add_sub_cancel_left, norm_mul, Complex.norm_real, Real.norm_of_nonneg (hl0 n).le, mul_comm]
    exact mul_lt_mul_of_pos_right hx (hl0 n)
  have hKG : ∀ n x, (B n).b (j n) + l n * K n x = G n (p n) le_rfl ((B n).b (j n) + l n * x) := fun n x => by
    simp only [hKdef]; have := hlc n; field_simp; ring
  have hKr : ∀ n, ∀ x ∈ ball (0 : ℂ) (1 / 2048), (f (c n))^[p n] ((B n).b (j n) + l n * K n x) = (B n).b (j n) + l n * x :=
    fun n x hx => by rw [hKG]; exact g2 n _ le_rfl _ (hmem n x hx)
  have hKd : ∀ n, DifferentiableOn ℂ (K n) (ball 0 (1 / 2048)) := fun n =>
    (((g1 n _ le_rfl).comp (by fun_prop : Differentiable ℂ fun x : ℂ => (B n).b (j n) + l n * x).differentiableOn
      (hmem n)).sub_const _).div_const _
  have hK0 : ∀ n, K n 0 = 0 := fun n => by
    simp only [hKdef]; rw [mul_zero, add_zero, g3]; simp
  have hKb : ∀ n, ∀ x ∈ ball (0 : ℂ) (1 / 2048), ‖K n x‖ ≤ 1 := fun n x hx => by
    have h1 := g4 n _ le_rfl (hmem n x hx)
    rw [show j n - ((p n : ℕ) : ZMod (p n)) = j n by simp, ← hKG, mem_ball_iff_norm, add_sub_cancel_left, norm_mul,
      Complex.norm_real, Real.norm_of_nonneg (hl0 n).le] at h1
    have h2 : l n * ‖K n x‖ < l n * 1 := by rw [mul_one]; exact h1
    exact (lt_of_mul_lt_mul_left h2 (hl0 n).le).le
  have h0b : (0 : ℂ) ∈ ball (0 : ℂ) (1 / 2048) := mem_ball_self (by norm_num)
  have hK1 : ∀ n, deriv (K n) 0 = ((B n).mult)⁻¹ := fun n => by
    have h1 := ((hKd n).differentiableAt (isOpen_ball.mem_nhds h0b)).hasDerivAt
    have h2 : HasDerivAt (fun x => (B n).b (j n) + l n * K n x) (l n * deriv (K n) 0) 0 := (h1.const_mul _).const_add _
    have h3 : HasDerivAt (f (c n))^[p n] (B n).mult ((B n).b (j n) + l n * K n 0) := by
      rw [hK0, mul_zero, add_zero]; exact (B n).hasDerivAt_return _
    have h4 := h3.comp (0 : ℂ) h2
    have h5 : ((f (c n))^[p n] ∘ fun x => (B n).b (j n) + l n * K n x) =ᶠ[𝓝 0] fun x => (B n).b (j n) + l n * x :=
      eventually_of_mem (isOpen_ball.mem_nhds h0b) (hKr n)
    have h6 : HasDerivAt (fun x : ℂ => (B n).b (j n) + l n * x) (l n : ℂ) 0 := by
      simpa using ((hasDerivAt_id' (0 : ℂ)).const_mul (l n : ℂ)).const_add ((B n).b (j n))
    have h7 := (h5.hasDerivAt_iff.1 h4).unique h6
    have := hlc n; have := hm0 n
    field_simp
    have h8 : (l n : ℂ) * ((B n).mult * deriv (K n) 0 - 1) = 0 := by linear_combination h7
    have h9 := (mul_eq_zero.1 h8).resolve_left (hlc n)
    linear_combination h9
  -- the limit
  obtain ⟨𝒰, h𝒰⟩ : ∃ 𝒰 : Ultrafilter ℕ, (𝒰 : Filter ℕ) ≤ atTop := ⟨Ultrafilter.of atTop, Ultrafilter.of_le _⟩
  set e : ∀ n, ZMod (p n) → ℂ := fun n i => ((B n).b i - (B n).b (j n)) / l n with he
  have he0 : ∀ n, e n (j n) = 0 := fun n => by simp [he]
  have hes : ∀ n, ∀ i k, i ≠ k → (2 : ℝ) ≤ ‖e n i - e n k‖ := fun n i k hik => by
    simp only [he]
    rw [← sub_div, sub_sub_sub_cancel_right, norm_div, Complex.norm_real, Real.norm_of_nonneg (hl0 n).le, le_div_iff₀ (hl0 n)]
    exact hsep n i k hik
  obtain ⟨S, hS, hSc⟩ := ultra_locConv (𝒰 := 𝒰) fun n => range (e n)
  have h0S : (0 : ℂ) ∈ S := hSc.zero_mem hS fun n => ⟨j n, he0 n⟩
  have hSs := hSc.sep (σ := 2) (by
    rintro n _ ⟨i, rfl⟩ _ ⟨k, rfl⟩ hik; exact hes n i k fun h => hik (by rw [h]))
  obtain ⟨N, q, L⟩ := exists_plim (𝒰 := 𝒰) (e := e) (w := ω) (a := fun n i => ω n * ((l n : ℂ) * (B n).a i)) (S := S)
    (σ := 2) (C := 6) two_pos (by norm_num) j he0 hes (fun n => by
      simp only [hω]; rw [norm_sub_rev]; linarith [hμ' n]) hcn hS hSs hSc
  -- the masses
  have hmass : ∀ n, ∃ G : ℂ → ℝ, MeasureTheory.IntegrableOn G (ball 0 (1 / 2048) \ {0}) ∧
      ∫ x in ball 0 (1 / 2048) \ {0}, G x ≤ ‖ω n‖ * ((1 : ℕ) * (2 * π * Real.log ‖(B n).mult‖)) ∧
      ∀ x ∈ ball (0 : ℂ) (1 / 2048) \ {0}, ‖pfr (e n) (ω n) (fun i => ω n * ((l n : ℂ) * (B n).a i)) x -
          pfr (e n) (ω n) (fun i => ω n * ((l n : ℂ) * (B n).a i)) (K n x) * deriv (K n) x ^ 2‖ +
        ‖pfr (e n) (ω n) (fun i => ω n * ((l n : ℂ) * (B n).a i)) (K n x) * deriv (K n) x ^ 2‖ -
        ‖pfr (e n) (ω n) (fun i => ω n * ((l n : ℂ) * (B n).a i)) x‖ ≤ G x := by
    intro n
    refine defect_inv (B n) (hm0 n) (hμ1 n) (hd n) (isOpen_ball.sdiff isClosed_singleton) ((B n).b (j n)) (hlc n) (ω n)
      ((hKd n).mono sdiff_subset) (fun x hx => hKr n x hx.1) ?_ ?_
    · rintro x ⟨hx, hx0⟩ ⟨i, hi⟩
      have hx0 : x ≠ 0 := hx0
      rw [mem_ball_zero_iff] at hx
      by_cases hij : i = j n
      · rw [hij] at hi
        have h1 : (l n : ℂ) * x = 0 := by linear_combination -hi
        exact (mul_ne_zero (hlc n) hx0) h1
      · have h1 := hsep n i (j n) hij
        rw [hi, add_sub_cancel_left, norm_mul, Complex.norm_real, Real.norm_of_nonneg (hl0 n).le] at h1
        have := hl0 n; nlinarith
    · refine overlap_one (F := fun i => (f (c n))^[i] ∘ fun x => (B n).b (j n) + l n * K n x)
        (fun i => ball ((B n).b (j n + i)) (1 * (B n).unit (j n + i))) ?_ ?_
      · rintro i hi1 hi _ ⟨x, hx, rfl⟩
        have h1 := branch_eq (k := p n - i) (J₁ := fun z => (f (c n))^[i] (G n (p n) le_rfl z)) (J₂ := G n (p n - i) (Nat.sub_le _ _))
          (((Quad.differentiable_f _).iterate i).comp_differentiableOn (g1 n _ le_rfl)) (g1 n _ _)
          (fun z hz => by
            show (f (c n))^[p n - i] ((f (c n))^[i] _) = z
            rw [← Function.iterate_add_apply, Nat.sub_add_cancel hi]; exact g2 n _ le_rfl z hz) (g2 n _ _)
          (by
            show (f (c n))^[i] (G n (p n) le_rfl ((B n).b (j n))) = _
            rw [g3, g3, (B n).iterate_b, Nat.cast_sub hi]; congr 1; simp)
        have h2 := h1 (hmem n x hx.1)
        have h3 := g4 n (p n - i) (Nat.sub_le _ _) (hmem n x hx.1)
        rw [show j n - ((p n - i : ℕ) : ZMod (p n)) = j n + i by rw [Nat.cast_sub hi]; simp] at h3
        show (f (c n))^[i] ((B n).b (j n) + l n * K n x) ∈ _
        rw [hKG, one_mul]
        have h2 : (f (c n))^[i] (G n (p n) le_rfl ((B n).b (j n) + l n * x)) = _ := h2
        rw [h2]; exact h3
      · intro a b ha1 ha hb1 hb hab
        refine hdisj n _ _ fun h => hab ?_
        have h2 := add_left_cancel h
        rw [ZMod.natCast_eq_natCast_iff'] at h2
        rcases eq_or_lt_of_le ha with h3 | h3 <;> rcases eq_or_lt_of_le hb with h4 | h4
        · omega
        · rw [h3, Nat.mod_self, Nat.mod_eq_of_lt h4] at h2; omega
        · rw [h4, Nat.mod_self, Nat.mod_eq_of_lt h3] at h2; omega
        · rwa [Nat.mod_eq_of_lt h3, Nat.mod_eq_of_lt h4] at h2
  choose Gm m1 m2 m3 using hmass
  have hμn : Tendsto (fun n => (B n).mult) 𝒰 (𝓝 1) := hμ.mono_left h𝒰
  have hlog : Tendsto (fun n => Real.log ‖(B n).mult‖) 𝒰 (𝓝 0) := by
    have := (Real.continuousAt_log (by norm_num : ‖(1 : ℂ)‖ ≠ 0)).tendsto.comp hμn.norm
    simpa [Function.comp_def] using this
  have hωt : Tendsto ω 𝒰 (𝓝 0) := by simpa using hμn.const_sub 1
  have hId : IdAt (𝒰 : Filter ℕ) K 0 := by
    refine near_id L two_pos j he0 h0S hS hSs ⟨1 / 32, by norm_num, Eventually.of_forall fun n => Or.inr (hcj n)⟩
      (r := 1 / 2048) (by norm_num) (R := 1) (Eventually.of_forall fun n => ⟨hKd n, hKb n⟩) (Eventually.of_forall hK0)
      ?_ (G := Gm) (t := fun n => ‖ω n‖ * ((1 : ℕ) * (2 * π * Real.log ‖(B n).mult‖)))
      (Or.inr (Eventually.of_forall fun n => ⟨m1 n, m2 n, m3 n⟩)) ?_
    · simp only [hK1]; simpa using hμn.inv₀ one_ne_zero
    · simpa using hωt.norm.mul ((hlog.const_mul (2 * π)).const_mul (((1 : ℕ) : ℝ)))
  -- contradiction with the quadratic model
  obtain ⟨s, hs, hsε⟩ := hId
  set t : ℝ := min (s / 2) (1 / 4096) with ht
  have ht0 : 0 < t := by positivity
  have hts : (t : ℂ) ∈ ball (0 : ℂ) s := by
    rw [mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg ht0.le]
    have := min_le_left (s / 2) (1 / 4096); linarith
  have htr : (t : ℂ) ∈ ball (0 : ℂ) (1 / 2048) := by
    rw [mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg ht0.le]
    have := min_le_right (s / 2) (1 / 4096); linarith
  have ht1 : t ≤ 1 / 4096 := min_le_right _ _
  set ε := t ^ 2 / 1000
  have hε : 0 < ε := by positivity
  have hωε : ∀ᶠ n in (𝒰 : Filter ℕ), ‖(B n).mult - 1‖ < ε := by
    simpa [dist_eq_norm] using Metric.tendsto_nhds.1 hμn ε hε
  obtain ⟨n, h1, h2, h3⟩ := ((hsε ε hε).and (hωε.and ((hBig' (max T₀ (max 1 (A / ε))) ((le_max_left _ _).trans (le_max_right _ _))).filter_mono h𝒰))).exists
  obtain ⟨κ, h4, h5⟩ := hret n _ (le_max_left _ _) h3 (j n)
  have h6 := h1 t hts
  have h7 := h5 (K n t) (hKb n t htr)
  have h8 : (B n).ret (j n) (K n t) = t := by
    have := hKr n t htr
    rw [Quad.Cycle.ret]
    change ((f (c n))^[p n] ((B n).b (j n) + l n * K n t) - _) / (l n : ℂ) = t
    rw [this]; have := hlc n; field_simp; ring
  have h9 : A / max T₀ (max 1 (A / ε)) ≤ ε := by
    rw [div_le_iff₀ (lt_max_of_lt_right (lt_max_of_lt_left one_pos)), ← div_le_iff₀' hε]
    exact (le_max_right _ _).trans (le_max_right _ _)
  set y := K n t
  have hy1 : ‖y‖ ≤ 1 := hKb n t htr
  have hy2 : t / 2 ≤ ‖y‖ := by
    have := norm_sub_norm_le (t : ℂ) y
    rw [Complex.norm_real, Real.norm_of_nonneg ht0.le, norm_sub_rev] at this
    have : ε ≤ t / 2 := by simp only [ε]; nlinarith
    linarith
  rw [h8] at h7
  have h10 : ‖κ * y ^ 2‖ ≤ ‖(t : ℂ) - ((B n).mult * y + κ * y ^ 2)‖ + ‖y - t‖ + ‖((B n).mult - 1) * y‖ := by
    calc _ = ‖-((t : ℂ) - ((B n).mult * y + κ * y ^ 2)) - (y - t) - ((B n).mult - 1) * y‖ := by congr 1; ring
      _ ≤ _ := (norm_sub_le _ _).trans (add_le_add ((norm_sub_le _ _).trans (by rw [norm_neg])) le_rfl)
  have h11 : ‖((B n).mult - 1) * y‖ ≤ ε := by
    rw [norm_mul]
    calc _ ≤ ε * 1 := by gcongr
      _ = ε := mul_one ε
  have h12 : 1 / 16 * (t / 2) ^ 2 ≤ ‖κ * y ^ 2‖ := by
    rw [norm_mul, norm_pow]; have := (hκ n κ h4).1; gcongr
  have : 1 / 16 * (t / 2) ^ 2 ≤ 3 * ε := by linarith
  simp only [ε] at this
  nlinarith [pow_pos ht0 2]

end stepA

end MLC.Ident
