/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.DirectionEstimate

@[expose] public section

/-! # SiblingPassage, Ray Estimate

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part M6 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

lemma UU_ratio {b : ℝ} (hb : 0 < b) :
    Tendsto (fun x : ℝ => (1 + Real.log (2 * x) ^ 2) / x ^ b) atTop (𝓝 0) := by
  have h1 : Tendsto (fun x : ℝ => (1 + Real.log 2 ^ 2) / x ^ b) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_rpow_atTop hb)
  have h2 : Tendsto (fun x : ℝ => Real.log x / x ^ b) atTop (𝓝 0) :=
    (isLittleO_log_rpow_atTop hb).tendsto_div_nhds_zero
  have h3 : Tendsto (fun x : ℝ => Real.log x / x ^ (b / 2)) atTop (𝓝 0) :=
    (isLittleO_log_rpow_atTop (half_pos hb)).tendsto_div_nhds_zero
  have h4 := (h1.add (h2.const_mul (2 * Real.log 2))).add (h3.pow 2)
  simp only [mul_zero, add_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow] at h4
  refine h4.congr' ?_
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
  have e1 : Real.log (2 * x) = Real.log 2 + Real.log x := Real.log_mul (by norm_num) hx.ne'
  have e2 : x ^ b = (x ^ (b / 2)) ^ 2 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hx.le]; norm_num
  have e3 : 0 < x ^ (b / 2) := Real.rpow_pos_of_pos hx _
  rw [e1, e2]
  field_simp
  ring

section
variable {ι : Type*} {S : ι → Rec} {L : Filter ι}

/-- The hypothesis `Lg` holds for records with `q = ⌊p^{θ/2}⌋` (Section 14.1), `θ > 0`, along any filter on which
`p → ∞`. -/
lemma Lg.of_theta {θ : ℝ} (hθ : 0 < θ) (hq : ∀ i, (S i).q = ⌊((S i).p : ℝ) ^ (θ / 2)⌋₊)
    (hp : Tendsto (fun i => (S i).p) L atTop) : Lg S L := by
  have hp' : Tendsto (fun i => ((S i).p : ℝ)) L atTop := tendsto_natCast_atTop_atTop.comp hp
  have hy : Tendsto (fun i => ((S i).p : ℝ) ^ (θ / 2)) L atTop := (tendsto_rpow_atTop (half_pos hθ)).comp hp'
  refine ⟨?_, fun a ha => ?_⟩
  · have := (tendsto_nat_floor_atTop (α := ℝ)).comp hy
    refine this.congr fun i => ?_
    simp [hq i]
  · have hr := (UU_ratio (b := a * (θ / 2)) (by positivity)).comp hp'
    have hr2 := hr.const_mul ((2 : ℝ) ^ a)
    rw [mul_zero] at hr2
    refine squeeze_zero' (Eventually.of_forall fun i => by unfold UU; positivity) ?_ hr2
    filter_upwards [hy.eventually_ge_atTop 1, hp'.eventually_gt_atTop 0] with i a1 a2
    simp only [Function.comp]
    set y := ((S i).p : ℝ) ^ (θ / 2)
    have hfl : y / 2 ≤ (S i).q := by
      rw [hq i]
      have := Nat.lt_floor_add_one y
      have : (1 : ℝ) ≤ ⌊y⌋₊ := by exact_mod_cast Nat.one_le_iff_ne_zero.2 (by
        intro h; rw [Nat.floor_eq_zero] at h; linarith)
      linarith
    have hpow : (y / 2) ^ a ≤ ((S i).q : ℝ) ^ a := Real.rpow_le_rpow (by positivity) hfl ha.le
    have hy2 : (y / 2) ^ a = ((S i).p : ℝ) ^ (a * (θ / 2)) / 2 ^ a := by
      rw [Real.div_rpow (by positivity) (by norm_num), ← Real.rpow_mul a2.le, mul_comm]
    have hU : 0 ≤ UU (S i).p := by unfold UU; positivity
    have hpos : 0 < ((S i).p : ℝ) ^ (a * (θ / 2)) := Real.rpow_pos_of_pos a2 _
    have h2a : 0 < (2 : ℝ) ^ a := by positivity
    calc UU (S i).p / ((S i).q : ℝ) ^ a ≤ UU (S i).p / ((S i).p ^ (a * (θ / 2)) / 2 ^ a) := by
          rw [← hy2]; gcongr
      _ = 2 ^ a * ((1 + Real.log (2 * (S i).p) ^ 2) / (S i).p ^ (a * (θ / 2))) := by
          unfold UU; field_simp

/-- a concrete instance of the filter in `Lg`: any family with `q = ⌊p^{θ/2}⌋` indexed by `p` itself -/
example {θ : ℝ} (hθ : 0 < θ) (S : ℕ → Rec) (hS : ∀ p, (S p).p = p ∧ (S p).q = ⌊(p : ℝ) ^ (θ / 2)⌋₊) :
    Lg S atTop :=
  Lg.of_theta hθ (fun p => by rw [(hS p).1, (hS p).2]) (tendsto_id.congr fun p => (hS p).1.symm)

end

end MLC.SibP

/-! ### part M7 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

/-- **[Jas26b, Lemma 20.5] in the form of the field `Chains.Ray.lem205`**: along the parameter ray, at the depth
`nd`, `q - 4 ≤ d ≤ 2q - ρ`, the outgoing coordinate `b_l(z_{(q-l)n})` of the critical orbit is `o(l)`. Here (20.1)
with `m = 0`, `j = q - l` identifies `z_{(q-l)n}` with `ζ_l(d - q)`, and `lemma_20_5` (with its hypotheses `h194`,
`hcrit`) applies at `s = d - q`. The field `Ray.lem205` asks for the bound `ε(q) l` with a function `ε` of `q` alone;
here it is `κ l` for every `κ > 0`, eventually along `L`. -/
theorem lemma_20_5_ray (H : Fam S r) (hL : Lg S L)
    (h194 : ∀ κ > 0, ∀ᶠ i in L, ∀ v τ : ℂ, Tq (S i).q v τ → ‖τ‖ ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) →
      ∀ s ∈ Icc (-4 : ℝ) (ls (S i).q), (S i).G v 0 < (2 : ℝ) ^ (-((S i).n * ((ll (S i).q : ℝ) + s))) ∧
        pos (S i).comp (ll (S i).q) v ((S i).ze v (ll (S i).q) s) ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
        ‖(S i).comp.b (ll (S i).q) v ((S i).ze v (ll (S i).q) s)‖ ≤ κ * l1 (S i).q)
    (hcrit : ∃ c' > 0, ∃ Cκ : ℝ, ∀ᶠ i in L, ∀ (ρ : ℝ) (v τ : ℂ), On (S i) (1 / 1000) ρ v τ →
      ∀ j : ℕ, 1 ≤ j → (j : ℝ) ≤ c' * ll (S i).q → ∃ κ : ℂ, deriv ((S i).F v)^[ll (S i).q] κ = 0 ∧
        pos (S i).comp (ll (S i).q) v κ ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
        ‖(S i).comp.b (ll (S i).q) v κ + j‖ ≤ Cκ) :
    ∃ η > 0, η ≤ cw / 10 ∧ η ≤ 1 / 1000 ∧ ∀ κ > 0, ∀ᶠ i in L, ∀ ρ : ℝ,
      ((S i).q : ℝ) ^ (3 / 20 : ℝ) ≤ ρ → ρ ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) → ∀ d : ℝ, ((S i).q : ℝ) - 4 ≤ d →
      d ≤ 2 * (S i).q - ρ → ∀ v τ : ℂ, (S i).OnRay v d → Tq (S i).q v τ → ‖τ‖ ≤ η * ρ →
      ‖(S i).comp.b (ll (S i).q) v ((S i).z v ((S i).n * ((S i).q - ll (S i).q)))‖ ≤ κ * ll (S i).q := by
  obtain ⟨η, hη0, hηcw, hη1, h205⟩ := lemma_20_5 H hL h194 hcrit
  refine ⟨η, hη0, hηcw, hη1, fun κ hκ => ?_⟩
  filter_upwards [h205 κ hκ, hL.l_small, On.basic H hL] with i a1 a2 a3 ρ hlo hhi d hd1 hd2 v τ hR hT hτ
  have hq := H.q2 i
  have hlq : ll (S i).q < (S i).q := by
    have : (ll (S i).q : ℝ) < (S i).q := by linarith [a2.1, a2.2]
    exact_mod_cast this
  have hG : (S i).G v 0 ≤ (2 : ℝ) ^ (-((S i).n * ((S i).q - 4 : ℝ))) := by
    rw [hR.1]
    have : (1 : ℝ) ≤ (S i).n := by exact_mod_cast H.hn i
    exact Real.rpow_le_rpow_of_exponent_le (by norm_num) (by nlinarith)
  have hOn : On (S i) η ρ v τ := ⟨hT, hlo, hhi, hτ, hG⟩
  obtain ⟨-, -, -, -, -, -, T⟩ := a3 _ _ _ _ (hη1.trans (by norm_num)) hOn
  have hR' : (S i).OnRay v ((((0 : ℕ) : ℝ) + 1) * (S i).q + (d - (S i).q)) := by
    convert hR using 2; push_cast; ring
  have hz := Rec.z_eq_ze T (H.hn i) (m := 0) (j := (S i).q - ll (S i).q) (by omega) (by omega) hR' hq
  have e1 : (S i).q - ((S i).q - ll (S i).q) = ll (S i).q := by omega
  have e2 : 0 * (S i).q + ((S i).q - ll (S i).q) = (S i).q - ll (S i).q := by omega
  rw [e1, e2] at hz
  rw [hz]
  exact (a1 ρ v τ hOn (d - (S i).q) ⟨by linarith, by linarith⟩).2

end

end MLC.SibP
