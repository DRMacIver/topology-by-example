/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Neighbours

@[expose] public section

/-! # SiblingPassage, Orbits

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part K2 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

lemma to_one {J : ι → ℕ} {d k : ι → ℂ} {C : ℝ} (hJ : Tendsto J L atTop)
    (h : Tendsto (fun i => J i * (d i - 1) - k i) L (𝓝 0)) (hk : ∀ᶠ i in L, ‖k i‖ ≤ C) : Tendsto d L (𝓝 1) := by
  have hJr : Tendsto (fun i => ((J i : ℕ) : ℝ)) L atTop := tendsto_natCast_atTop_atTop.comp hJ
  have h1 : Tendsto (fun i => (1 + C) / (J i : ℝ)) L (𝓝 0) := hJr.const_div_atTop _
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun i => norm_nonneg _) ?_ h1
  filter_upwards [Metric.tendsto_nhds.1 h 1 one_pos, hk, hJ.eventually_gt_atTop 0] with i a1 a2 a3
  have a4 : (0 : ℝ) < J i := by exact_mod_cast a3
  rw [dist_zero_right] at a1
  have a5 := norm_le_norm_add_norm_sub' (J i * (d i - 1)) (k i)
  rw [norm_mul, Complex.norm_natCast] at a5
  rw [le_div_iff₀ a4]; linarith

lemma ultra_bdd (U : Ultrafilter ι) (J : ι → ℕ) : Tendsto J U atTop ∨ ∃ B : ℕ, ∀ᶠ i in U, J i ≤ B := by
  by_cases h : ∃ B : ℕ, ∀ᶠ i in U, J i ≤ B
  · exact Or.inr h
  · push Not at h
    refine Or.inl (tendsto_atTop.2 fun B => ?_)
    exact (h B).mono fun i hi => hi.le

lemma kap_tendsto {a : ℂ} (ha : ‖a‖ < 2 * π) {x : ι → ℂ} (hx : Tendsto x L (𝓝 a)) :
    Tendsto (fun i => kap (x i)) L (𝓝 (kap a)) :=
  ((Passage.kap_diffOn.continuousOn.continuousAt (isOpen_ball.mem_nhds (by simpa using ha))).tendsto).comp hx

set_option maxHeartbeats 1000000 in
/-- The comparison in the proof of Lemma 20.4. `Q` is a point whose orbit stays in a bounded part of the chart at the
turn `m` for `Λ + 1` turns, `Λ/m → λ`, and `P` is a point `z_t`, `t ≤ ln`, of the critical orbit with
`|P + Q| = o(|e_m|)`. Then the scaled derivatives of `F` at the two orbits agree in the limit. -/
lemma cv_core (H : Fam S r) (U : Ultrafilter ι) (hL : Lg S U) {m Λ t : ι → ℕ} {v P Q : ι → ℂ} {a : ℂ} {lam R : ℝ}
    (hm : Tendsto m U atTop) (ha : Tendsto (fun i => (m i : ℂ) * v i) U (𝓝 a)) (ha2 : ‖a‖ < 2 * π) (hlam : 0 < lam)
    (hlam2 : lam * ‖a‖ < 2 * π) (hΛ : Tendsto (fun i => (Λ i : ℝ) / m i) U (𝓝 lam)) (hvr : ∀ᶠ i in U, ‖v i‖ < r)
    (hlv : Tendsto (fun i => (ll (S i).q : ℝ) * ‖v i‖) U (𝓝 0))
    (hP : ∀ᶠ i in U, P i = (S i).z (v i) (t i) ∧ t i ≤ ll (S i).q * (S i).n)
    (hQ : ∀ᶠ i in U, ∀ ν ≤ Λ i + 1, ‖pos (S i).comp (m i) (v i) (((S i).F (v i))^[ν] (Q i))‖ ≤ R)
    (hPQ : Tendsto (fun i => ‖P i + Q i‖ / ‖(S i).comp.e (m i) (v i)‖) U (𝓝 0)) :
    Tendsto (fun i => (m i : ℂ) * (deriv ((S i).F (v i)) (((S i).F (v i))^[Λ i + 1] (Q i)) - 1)) U
      (𝓝 (kap (lam * a) / lam)) := by
  have hk := hL.k_top H
  set ε := (2 * π - max ‖a‖ (lam * ‖a‖)) / 2 with hε
  have hmax : max ‖a‖ (lam * ‖a‖) < 2 * π := max_lt ha2 hlam2
  have hmax0 : 0 ≤ max ‖a‖ (lam * ‖a‖) := (norm_nonneg _).trans (le_max_left _ _)
  have hε0 : 0 < ε := by rw [hε]; linarith
  have hε2 : ε < 2 * π := by rw [hε]; linarith [Real.pi_pos]
  have hv : ∀ᶠ i in U, ‖(m i : ℂ) * v i‖ ≤ 2 * π - ε :=
    (ha.norm.eventually (gt_mem_nhds (show ‖a‖ < 2 * π - ε by
      have := le_max_left ‖a‖ (lam * ‖a‖); rw [hε]; linarith))).mono fun i h => h.le
  have he := seq_e H hk hε0 hε2 hm hv
  have hmr : Tendsto (fun i => ((m i : ℕ) : ℝ)) U atTop := tendsto_natCast_atTop_atTop.comp hm
  -- the starting distance
  have hst : ∀ᶠ i in U, ‖pos (S i).comp (m i) (v i) (-P i) - pos (S i).comp (m i) (v i) (Q i)‖
      = ‖P i + Q i‖ / ‖(S i).comp.e (m i) (v i)‖ := by
    filter_upwards with i
    rw [pos, pos, ← sub_div, norm_div]; congr 1
    rw [← norm_neg]; congr 1; ring
  -- the displacement bound
  obtain ⟨Cg, hCg, hgb⟩ := g_bdd (M := 2 * π - ε) (by linarith) (R + 2)
  obtain ⟨k₀, J₀, -, h165⟩ := Passage.prop_16_5a H.pass hε0 hε2 (R + 2) one_pos
  have hD : ∀ᶠ i in U, ∀ x : ℂ, ‖x‖ ≤ R + 2 → ‖(S i).comp.D (m i) (v i) x‖ ≤ (Cg + 1) / m i := by
    filter_upwards [hk.eventually_ge_atTop k₀, hm.eventually_ge_atTop J₀, hm.eventually_gt_atTop 0, hv]
      with i a1 a2 a3 a4 x hx
    have a5 : (0 : ℝ) < m i := by exact_mod_cast a3
    have a6 := (h165 i a1 _ a2 _ a4).2.2 x hx
    have a7 := (hgb _ x a4 hx).1
    have a8 := norm_le_norm_add_norm_sub' (m i * (S i).comp.D (m i) (v i) x) (g (m i * v i) x)
    rw [norm_mul, Complex.norm_natCast] at a8
    rw [le_div_iff₀ a5]; linarith
  set B := (Cg + 1) * (lam + 1) with hB
  have hKB : ∀ᶠ i in U, (Cg + 1) / m i * ((Λ i + 1 : ℕ) : ℝ) ≤ B := by
    have h1 : Tendsto (fun i => (Λ i : ℝ) / m i + 1 / m i) U (𝓝 (lam + 0)) := hΛ.add (hmr.const_div_atTop 1)
    filter_upwards [h1.eventually (gt_mem_nhds (show lam + 0 < lam + 1 by linarith))] with i a1
    have : (Cg + 1) / m i * ((Λ i + 1 : ℕ) : ℝ) = (Cg + 1) * ((Λ i : ℝ) / m i + 1 / m i) := by push_cast; ring
    rw [this, hB]; gcongr
  have hBl : Tendsto (fun i => Real.exp B * (‖P i + Q i‖ / ‖(S i).comp.e (m i) (v i)‖)) U (𝓝 0) := by
    simpa using hPQ.const_mul (Real.exp B)
  -- the two orbits after `Λ + 1` turns
  set X' : ι → ℂ := fun i => pos (S i).comp (m i) (v i) (((S i).F (v i))^[Λ i + 1] (Q i)) with hX'
  set Y' : ι → ℂ := fun i => pos (S i).comp (m i) (v i) (((S i).F (v i))^[Λ i + 1] (-P i)) with hY'
  have hXY : Tendsto (fun i => Y' i - X' i) U (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    refine squeeze_zero' (Eventually.of_forall fun i => norm_nonneg _) ?_ hBl
    filter_upwards [hvr, he, hD, hQ, hst, hKB, hBl.eventually (gt_mem_nhds zero_lt_one)] with i a1 a2 a3 a4 a5 a6 a7
    have hd := Passage.F_diff H.pass i a1
    have a8 := track hd a2.2 (K := (Cg + 1) / m i) (R := R) (by positivity) a3 (P := -P i) (Q := Q i)
      (N := Λ i + 1) a4 a5.le (by
        refine le_trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 a6) (by positivity)) a7.le) (Λ i + 1) le_rfl
    exact a8.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 a6) (by positivity))
  have hXb : ∀ᶠ i in U, ‖X' i‖ ≤ R := hQ.mono fun i h => h _ le_rfl
  have hYb : ∀ᶠ i in U, ‖Y' i‖ ≤ R + 1 := by
    filter_upwards [hXb, Metric.tendsto_nhds.1 hXY 1 one_pos] with i a1 a2
    rw [dist_zero_right] at a2
    have := norm_le_norm_add_norm_sub' (Y' i) (X' i); linarith
  have dX := seq_dF H hk hε0 hε2 hm hv hXb
  have dY := seq_dF H hk hε0 hε2 hm hv hYb
  have hexp : Tendsto (fun i => kap (m i * v i) * exp (2 * π * I * Y' i) - kap (m i * v i) * exp (2 * π * I * X' i))
      U (𝓝 0) := by
    have h1 : Tendsto (fun i => exp (2 * π * I * (Y' i - X' i)) - 1) U (𝓝 0) := by
      have h2 : Continuous fun z : ℂ => exp (2 * π * I * z) - 1 := by fun_prop
      have := (h2.tendsto 0).comp hXY
      simp only [mul_zero, Complex.exp_zero, sub_self] at this
      exact this
    refine squeeze_zero_norm' (a := fun i => Cg * ‖exp (2 * π * I * (Y' i - X' i)) - 1‖) ?_ (by simpa using h1.norm.const_mul Cg)
    filter_upwards [hv, hXb] with i a1 a2
    have a3 := (hgb _ (X' i) a1 (by linarith)).2
    have e : kap (m i * v i) * exp (2 * π * I * Y' i) - kap (m i * v i) * exp (2 * π * I * X' i)
        = kap (m i * v i) * exp (2 * π * I * X' i) * (exp (2 * π * I * (Y' i - X' i)) - 1) := by
      rw [mul_sub, mul_assoc (kap _), ← Complex.exp_add, mul_one]; congr 3; ring_nf
    rw [e, norm_mul]
    exact mul_le_mul_of_nonneg_right a3 (norm_nonneg _)
  -- the turn of `P` is bounded
  set J₁ : ι → ℕ := fun i => t i / (S i).n with hJ₁
  set i₀ : ι → ℕ := fun i => t i % (S i).n with hi₀
  have hi : ∀ᶠ i in U, i₀ i < (S i).n := Eventually.of_forall fun i => Nat.mod_lt _ (H.hn i)
  have ht : ∀ i, t i = J₁ i * (S i).n + i₀ i := fun i => by
    simp only [hJ₁, hi₀]; rw [mul_comm]; exact (Nat.div_add_mod _ _).symm
  have hJv : Tendsto (fun i => (J₁ i : ℂ) * v i) U (𝓝 0) := by
    refine squeeze_zero_norm' ?_ hlv
    filter_upwards [hP] with i a1
    rw [norm_mul, Complex.norm_natCast]
    refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
    exact_mod_cast Nat.div_le_of_le_mul (by rw [mul_comm]; exact a1.2)
  have hJ1b : ∃ B₁ : ℕ, ∀ᶠ i in U, J₁ i ≤ B₁ := by
    refine (ultra_bdd U J₁).resolve_left fun h => ?_
    have hv1 : ∀ᶠ i in U, ‖(J₁ i : ℂ) * v i‖ ≤ 2 * π - ε := by
      have := hJv.norm; rw [norm_zero] at this
      exact (this.eventually (gt_mem_nhds (show (0:ℝ) < 2 * π - ε by linarith))).mono fun i h => h.le
    have c1 := phase_dF H hk hε0 hε2 h hi hvr hv1
    have c2 : Tendsto (fun i => deriv ((S i).F (v i)) (P i)) U (𝓝 1) := by
      refine (to_one h c1 (C := Cg) ?_).congr' ?_
      · filter_upwards [hv1, hXb] with i a1 a2
        have := (hgb _ 0 a1 (by rw [norm_zero]; linarith [norm_nonneg (X' i)])).2
        simpa using this
      · filter_upwards [hP] with i a1; rw [a1.1, ← ht]
    have hy0 : ∀ᶠ i in U, ‖pos (S i).comp (m i) (v i) (-P i)‖ ≤ R + 1 := by
      filter_upwards [hQ, hst, hPQ.eventually (gt_mem_nhds zero_lt_one)] with i a1 a2 a3
      have := norm_le_norm_add_norm_sub' (pos (S i).comp (m i) (v i) (-P i)) (pos (S i).comp (m i) (v i) (Q i))
      have a4 := a1 0 (by omega)
      rw [a2] at this
      simp only [Function.iterate_zero, id] at a4
      linarith
    have c3 := to_one hm (seq_dF H hk hε0 hε2 hm hv hy0) (C := Cg) (by
      filter_upwards [hv, hy0] with i a1 a2 using (hgb _ _ a1 (by linarith)).2)
    have c4 : Tendsto (fun i => -deriv ((S i).F (v i)) (P i)) U (𝓝 1) := by
      refine c3.congr' ?_
      filter_upwards [he] with i a1
      rw [ch_pos a1.2, ← Rec.dF_odd (H.hn i), Rec.comp_F, Rec.F]
    have c5 := tendsto_nhds_unique c2.neg c4
    norm_num at c5
  obtain ⟨B₁, hB₁⟩ := hJ1b
  -- the critical orbit at the turn `J₂ = J₁ + 1 + Λ`
  set J₂ : ι → ℕ := fun i => J₁ i + (Λ i + 1) with hJ₂
  have hrat : Tendsto (fun i => (J₂ i : ℝ) / m i) U (𝓝 lam) := by
    have h1 : Tendsto (fun i => (J₁ i : ℝ) / m i) U (𝓝 0) := by
      refine squeeze_zero' (Eventually.of_forall fun i => by positivity) ?_ (hmr.const_div_atTop (B₁ : ℝ))
      filter_upwards [hB₁] with i a1
      have : (J₁ i : ℝ) ≤ B₁ := by exact_mod_cast a1
      gcongr
    have := h1.add (hΛ.add (hmr.const_div_atTop 1))
    rw [zero_add, add_zero] at this
    refine this.congr fun i => ?_
    simp only [hJ₂]; push_cast; ring
  have hmne : ∀ᶠ i in U, (m i : ℂ) ≠ 0 := (hm.eventually_gt_atTop 0).mono fun i h => by exact_mod_cast h.ne'
  have hJ2v : Tendsto (fun i => (J₂ i : ℂ) * v i) U (𝓝 (lam * a)) := by
    have := ((Complex.continuous_ofReal.tendsto lam).comp hrat).mul ha
    refine this.congr' ?_
    filter_upwards [hmne] with i a1
    simp only [Function.comp]; push_cast; field_simp
  have hJ2t : Tendsto J₂ U atTop := by
    rw [← tendsto_natCast_atTop_iff (R := ℝ)]
    have := hrat.pos_mul_atTop hlam hmr
    refine this.congr' ?_
    filter_upwards [hm.eventually_gt_atTop 0] with i a1
    have : (m i : ℝ) ≠ 0 := by exact_mod_cast a1.ne'
    field_simp
  have hla : ‖(lam * a : ℂ)‖ < 2 * π := by rwa [norm_mul, Complex.norm_real, Real.norm_of_nonneg hlam.le]
  have hv2 : ∀ᶠ i in U, ‖(J₂ i : ℂ) * v i‖ ≤ 2 * π - ε := by
    refine (hJ2v.norm.eventually (gt_mem_nhds (show ‖(lam * a : ℂ)‖ < 2 * π - ε by
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hlam.le, hε]
      have := le_max_right ‖a‖ (lam * ‖a‖); linarith))).mono fun i h => h.le
  have c1 := phase_dF H hk hε0 hε2 hJ2t hi hvr hv2
  have c2 := c1.add (kap_tendsto hla hJ2v)
  rw [zero_add] at c2
  have hlamC : (lam : ℂ) ≠ 0 := by exact_mod_cast hlam.ne'
  have c3 := c2.div ((Complex.continuous_ofReal.tendsto lam).comp hrat) hlamC
  -- compare
  have c4 := ((c3.add (dX.sub dY)).sub hexp)
  rw [sub_self, sub_zero, add_zero] at c4
  refine c4.congr' ?_
  filter_upwards [hmne, he, hP, hJ2t.eventually_gt_atTop 0] with i a1 a2 a3 a4
  have a5 : (J₂ i : ℂ) ≠ 0 := by exact_mod_cast a4.ne'
  have e1 : ((S i).F (v i))^[Λ i + 1] (-P i) = (S i).z (v i) (J₂ i * (S i).n + i₀ i) := by
    rw [Function.iterate_succ_apply, Rec.F_even (H.hn i), ← Function.iterate_succ_apply, a3.1, Rec.F_iter_z]
    have h1 := ht i
    congr 1; simp only [hJ₂]; linarith
  have e2 : (S i).comp.F (v i) = (S i).F (v i) := rfl
  simp only [Function.comp, hX', hY', Pi.div_apply]
  rw [ch_pos a2.2, ch_pos a2.2, e2, e1]
  push_cast
  field_simp
  ring

end

end MLC.SibP
