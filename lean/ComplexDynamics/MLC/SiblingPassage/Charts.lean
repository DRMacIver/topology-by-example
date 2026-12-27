/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Bounds

@[expose] public section

/-! # SiblingPassage, Charts

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part K5 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

section
variable {ι X : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

/-- a uniform statement from ultrafilters -/
lemma by_ultra [Nonempty X] {Q P : ι → X → Prop} (h : ∀ U : Ultrafilter ι, (U : Filter ι) ≤ L → ∀ x : ι → X,
    (∀ᶠ i in U, Q i (x i)) → ∀ᶠ i in U, P i (x i)) : ∀ᶠ i in L, ∀ x, Q i x → P i x := by
  refine ev_all fun x => ?_
  rw [Filter.Eventually, mem_iff_ultrafilter]
  intro U hU
  rcases U.em (fun i => Q i (x i)) with h1 | h1
  · exact (h U hU x h1).mono fun i hi _ => hi
  · exact h1.mono fun i hi h2 => absurd h2 hi

/-- a constant from ultrafilters: the constant is `1/(N+1)` -/
lemma by_ultraN [Nonempty X] {Q P : ℕ → ι → X → Prop} (h : ∀ U : Ultrafilter (ℕ × ι), Tendsto Prod.fst (U : Filter (ℕ × ι)) atTop →
    Tendsto Prod.snd (U : Filter (ℕ × ι)) L → ∀ x : ℕ × ι → X,
    (∀ᶠ i in U, Q i.1 i.2 (x i)) → ∀ᶠ i in U, P i.1 i.2 (x i)) : ∃ N, ∀ᶠ i in L, ∀ x, Q N i x → P N i x := by
  have h1 : ∀ᶠ i in (atTop : Filter ℕ) ×ˢ L, ∀ x, Q i.1 i.2 x → P i.1 i.2 x :=
    by_ultra (Q := fun i : ℕ × ι => Q i.1 i.2) (P := fun i : ℕ × ι => P i.1 i.2) fun U hU x hx =>
      h U (tendsto_fst.mono_left hU) (tendsto_snd.mono_left hU) x hx
  exact h1.curry.exists

lemma inv_top {κ : Type*} {M : Filter κ} {g : κ → ℕ} (hg : Tendsto g M atTop) :
    Tendsto (fun i => 1 / ((g i : ℝ) + 1)) M (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat.comp hg

lemma pos_sub_ratio {c : Comp} {m : ℕ} {v z w y : ℂ} :
    ‖z + w‖ / ‖c.e m v‖ ≤ ‖z + y‖ / ‖c.e m v‖ + ‖pos c m v y - pos c m v w‖ := by
  rw [pos, pos, ← sub_div, norm_div, ← add_div]
  gcongr
  calc ‖z + w‖ = ‖(z + y) - (y - c.u m v - (w - c.u m v))‖ := by congr 1; ring
    _ ≤ _ := norm_sub_le _ _

/-- (20.3) at the points `w(q - y + r)` with `η → 0`: the positions tend to `0`. -/
lemma pkgB0 (hL : Lg S L) {C : ℝ} {η ρ : ι → ℝ} {v τ z : ι → ℂ} {y : ι → ℕ} (hη0 : Tendsto η L (𝓝 0))
    (hOn : ∀ᶠ i in L, On (S i) (η i) (ρ i) (v i) (τ i)) (hρ0 : ∀ᶠ i in L, 0 < ρ i) (hy : ∀ᶠ i in L, ρ i / 2 ≤ y i)
    (hp : ∀ᶠ i in L, ‖pos (S i).comp (y i) (v i) (z i)‖ ≤ (η i * ρ i + C * ls (S i).q) / (π * y i)) :
    Tendsto (fun i => pos (S i).comp (y i) (v i) (z i)) L (𝓝 0) := by
  have hπ := Real.pi_gt_three
  have h2 : Tendsto (fun i => |η i| + |C| * ((ls (S i).q : ℝ) / ρ i)) L (𝓝 0) := by
    have h3 : Tendsto (fun i => (ls (S i).q : ℝ) / ρ i) L (𝓝 0) := by
      rw [Metric.tendsto_nhds]
      intro δ hδ
      filter_upwards [hL.rpow_small (show (1 / 25 : ℝ) < 3 / 20 by norm_num) (half_pos hδ), hOn, hρ0]
        with i a1 a2 a3
      rw [dist_zero_right, Real.norm_of_nonneg (by positivity), div_lt_iff₀ a3]
      have := ls_le (S i).q
      nlinarith [a2.lo]
    simpa using hη0.abs.add (h3.const_mul |C|)
  refine squeeze_zero_norm' ?_ h2
  filter_upwards [hp, hy, hρ0] with i a1 a2 a3
  refine a1.trans ?_
  have b2 : (0 : ℝ) < y i := by linarith
  have b3 : η i * ρ i + C * ls (S i).q ≤ (|η i| + |C| * ((ls (S i).q : ℝ) / ρ i)) * ρ i := by
    rw [add_mul, mul_assoc |C|, div_mul_cancel₀ _ a3.ne']
    gcongr <;> exact le_abs_self _
  have b4 : 0 ≤ |η i| + |C| * ((ls (S i).q : ℝ) / ρ i) := by positivity
  rw [div_le_iff₀ (by positivity)]
  refine b3.trans (mul_le_mul_of_nonneg_left ?_ b4)
  nlinarith

/-- `s` lies in an interval `I` of Lemma 20.4 with the left end `a` -/
def Pair (q : ℕ) (ε δ ρ a s : ℝ) : Prop := (ls q : ℝ) ≤ a ∧ a ≤ s ∧ s ≤ q - ρ ∧
  ((a ≤ (1 - ε / 2) * q ∧ s ≤ (1 + δ) * a ∧ s ≤ (1 - ε / 4) * q) ∨ ((1 - ε / 2) * q < a ∧ q - a ≤ (1 + δ) * (q - s)))

/-- The position of `w(s)` in the chart at the turn of the left end, along a sequence. -/
lemma pair_lim (H : Fam S r) (U : Ultrafilter ι) (hL : Lg S U) {ε C : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1 / 1000)
    (h203 : ∀ᶠ i in U, C203 (S i) ε C) {η δ ρ a s : ι → ℝ} {v τ : ι → ℂ} (hη : ∀ᶠ i in U, η i ≤ 1 / 1000)
    (hδ : ∀ᶠ i in U, 0 ≤ δ i ∧ δ i ≤ 1)
    (hOn : ∀ᶠ i in U, On (S i) (η i) (ρ i) (v i) (τ i)) (hP : ∀ᶠ i in U, Pair (S i).q ε (δ i) (ρ i) (a i) (s i)) :
    Tendsto (fun i => mt (S i).q ε (a i)) U atTop ∧
    (∀ᶠ i in U, ‖((mt (S i).q ε (a i) : ℕ) : ℂ) * v i‖ ≤ 2 * π - π * ε / 4) ∧
    (∃ R : ℝ, ∀ᶠ i in U, ‖pos (S i).comp (mt (S i).q ε (a i)) (v i) ((S i).w (v i) (s i))‖ ≤ R) ∧
    Tendsto (fun i => ‖(S i).ze (v i) 0 (s i) + (S i).w (v i) (s i)‖
      / ‖(S i).comp.e (mt (S i).q ε (a i)) (v i)‖) U (𝓝 0) ∧
    (Tendsto η U (𝓝 0) → Tendsto δ U (𝓝 0) →
      Tendsto (fun i => pos (S i).comp (mt (S i).q ε (a i)) (v i) ((S i).w (v i) (s i))
        - pos (S i).comp (mt (S i).q ε (a i)) (v i) ((S i).w (v i) (a i))) U (𝓝 0)) := by
  have hπ := Real.pi_gt_three
  have hη1 : ∀ᶠ i in U, η i ≤ 1 := hη.mono fun i h => h.trans (by norm_num)
  have hbas := On.basic H hL
  have hρ0 : ∀ᶠ i in U, 0 < ρ i := by
    filter_upwards [hbas, hOn, hη1] with i a2 a3 a4 using (a2 _ _ _ _ a4 a3).1
  have hOn1 : ∀ᶠ i in U, On (S i) 1 (ρ i) (v i) (τ i) := by
    filter_upwards [hOn, hη1, hρ0] with i a1 a2 a3 using a1.mono a2 a3.le
  have hsmall : π * ε / 4 < 2 * π := by nlinarith
  have hM : π * (2 - ε / 4) = 2 * π - π * ε / 4 := by ring
  have hMlt : π * (2 - ε / 4) < 2 * π := by rw [hM]; have : 0 < π * ε / 4 := by positivity
                                            linarith
  have hs0 : ∀ᶠ i in U, 0 ≤ s i := hP.mono fun i h => (Nat.cast_nonneg _).trans (h.1.trans h.2.1)
  rcases U.em (fun i => a i ≤ (1 - ε / 2) * (S i).q) with hA | hB
  · -- the first range
    have hmt : ∀ᶠ i in U, mt (S i).q ε (a i) = ⌊a i⌋₊ := hA.mono fun i h => ite_eq_left h
    have hP' : ∀ᶠ i in U, (ls (S i).q : ℝ) ≤ a i ∧ a i ≤ s i ∧ s i ≤ (1 + δ i) * a i ∧ s i ≤ (1 - ε / 4) * (S i).q := by
      filter_upwards [hP, hA] with i a1 a2
      rcases a1.2.2.2 with h | h
      · exact ⟨a1.1, a1.2.1, h.2.1, h.2.2⟩
      · linarith [h.1]
    obtain ⟨c1, c2, c3⟩ := pkgA H hL h0 (by linarith) hη1 hOn (hP'.and hA |>.mono fun i h => ⟨h.1.1, h.2⟩)
    have ha0 : ∀ᶠ i in U, 0 ≤ a i := hP'.mono fun i h => (Nat.cast_nonneg _).trans h.1
    have hrs : ∀ᶠ i in U, a i / 2 ≤ s i ∧ s i ≤ 2 * a i ∧ s i ≤ (1 - ε / 4) * (S i).q := by
      filter_upwards [hP', hδ, ha0] with i a1 a2 a3
      exact ⟨by linarith [a1.2.1], by nlinarith [a1.2.2.1, a2.2], a1.2.2.2⟩
    have hra : ∀ᶠ i in U, a i / 2 ≤ a i ∧ a i ≤ 2 * a i ∧ a i ≤ (1 - ε / 4) * (S i).q := by
      filter_upwards [hP', ha0] with i a1 a3
      exact ⟨by linarith, by linarith, by linarith [a1.2.1, a1.2.2.2]⟩
    obtain ⟨d1, -, d3⟩ := c3 s hrs
    obtain ⟨e1, -, e3⟩ := c3 a hra
    have hc1 : Tendsto (fun i => mt (S i).q ε (a i)) U atTop := c1.congr' (hmt.mono fun i h => h.symm)
    have hc2 : ∀ᶠ i in U, ‖((mt (S i).q ε (a i) : ℕ) : ℂ) * v i‖ ≤ 2 * π - π * ε / 4 := by
      filter_upwards [c2, hmt] with i a1 a2; rw [a2, ← hM]; exact a1
    obtain ⟨C', hC', hCb⟩ := pos_bdd (σ₀ := 1 / 2) (σ₁ := 3) (by norm_num) hMlt
    have hbd : ∀ᶠ i in U, ‖pos (S i).comp (mt (S i).q ε (a i)) (v i) ((S i).w (v i) (s i))‖ ≤ C' + 1 := by
      filter_upwards [d1, Metric.tendsto_nhds.1 d3 1 one_pos, hmt] with i a1 a2 a3
      rw [dist_zero_right] at a2
      rw [a3]
      have := norm_le_norm_add_norm_sub' (pos (S i).comp ⌊a i⌋₊ (v i) ((S i).w (v i) (s i)))
        (posW (s i / ⌊a i⌋₊) (⌊a i⌋₊ * v i))
      have b4 := (hCb _ a1).1
      simp only at b4
      linarith
    refine ⟨hc1, hc2, ⟨_, hbd⟩, ?_, fun hη0 hδ0 => ?_⟩
    · refine opp_small H hL (ε := π * ε / 4) (by positivity) hsmall le_rfl hc1 hOn1 hc2 hbd (c := ε / 8) (by positivity)
        (by linarith) hs0 ?_ (hP.mono fun i h => by linarith [h.2.2.1])
      filter_upwards [hP', hmt, ha0, (hL.qr.const_mul_atTop h0).eventually_ge_atTop 100] with i a1 a2 a3 a4
      rw [a2]
      have b1 : ((⌊a i⌋₊ : ℕ) : ℝ) ≤ (S i).q := by
        refine (Nat.floor_le a3).trans (a1.2.1.trans (a1.2.2.2.trans ?_))
        have : (0 : ℝ) ≤ (S i).q := Nat.cast_nonneg _
        nlinarith
      nlinarith [a1.2.2.2]
    · obtain ⟨α, hα1, hα⟩ := ulim U c2
      have hmr : Tendsto (fun i => ((⌊a i⌋₊ : ℕ) : ℝ)) U atTop := tendsto_natCast_atTop_atTop.comp c1
      have hinv : Tendsto (fun i => 1 / ((⌊a i⌋₊ : ℕ) : ℝ)) U (𝓝 0) := hmr.const_div_atTop 1
      have hr1 : Tendsto (fun i => a i / ((⌊a i⌋₊ : ℕ) : ℝ)) U (𝓝 1) := by
        refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
          (show Tendsto (fun i => 1 + 1 / ((⌊a i⌋₊ : ℕ) : ℝ)) U (𝓝 1) by simpa using hinv.const_add 1) ?_ ?_
        · filter_upwards [ha0, hmr.eventually_gt_atTop 0] with i a1 a2
          rw [le_div_iff₀ a2, one_mul]; exact Nat.floor_le a1
        · filter_upwards [ha0, hmr.eventually_gt_atTop 0] with i a1 a2
          rw [div_le_iff₀ a2]; have := Nat.lt_floor_add_one (a i); field_simp; linarith
      have hr2 : Tendsto (fun i => s i / ((⌊a i⌋₊ : ℕ) : ℝ)) U (𝓝 1) := by
        have h2 : Tendsto (fun i => (1 + δ i) * (a i / ((⌊a i⌋₊ : ℕ) : ℝ))) U (𝓝 1) := by
          simpa using (hδ0.const_add 1).mul hr1
        refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hr1 h2 ?_ ?_
        · filter_upwards [hP', hmr.eventually_gt_atTop 0] with i a1 a2
          gcongr; exact a1.2.1
        · filter_upwards [hP', hmr.eventually_gt_atTop 0] with i a1 a2
          rw [mul_div_assoc']; gcongr; exact a1.2.2.1
      have hα2 : ‖α‖ < 2 * π := hα1.trans_lt hMlt
      have hW := posW_cont (t := ((1 : ℝ), α)) one_pos hα2 (by simpa using hα2)
      have f1 := d3.add (hW.tendsto.comp (hr2.prodMk_nhds hα))
      have f2 := e3.add (hW.tendsto.comp (hr1.prodMk_nhds hα))
      have f3 := f1.sub f2
      rw [sub_self] at f3
      refine f3.congr' ?_
      filter_upwards [hmt] with i a1
      rw [a1]; simp only [Function.comp]; ring
  · -- the second range
    have hB' : ∀ᶠ i in U, (1 - ε / 2) * (S i).q < a i := hB.mono fun i h => not_le.1 h
    have hmt : ∀ᶠ i in U, mt (S i).q ε (a i) = ⌈(S i).q - a i⌉₊ := hB.mono fun i h => ite_eq_right h
    have hP' : ∀ᶠ i in U, a i ≤ s i ∧ s i ≤ (S i).q - ρ i ∧ (S i).q - a i ≤ (1 + δ i) * ((S i).q - s i) := by
      filter_upwards [hP, hB'] with i a1 a2
      rcases a1.2.2.2 with h | h
      · linarith [h.1]
      · exact ⟨a1.2.1, a1.2.2.1, h.2⟩
    obtain ⟨c1, c2, c3⟩ := pkgB H hL h0 h1 h203 hη hOn (hP'.and hB' |>.mono fun i h => ⟨h.2, by linarith [h.1.1, h.1.2.1]⟩)
    set m : ι → ℕ := fun i => ⌈(S i).q - a i⌉₊ with hm
    have hc1 : Tendsto (fun i => mt (S i).q ε (a i)) U atTop := c1.congr' (hmt.mono fun i h => h.symm)
    have hc2 : ∀ᶠ i in U, ‖((mt (S i).q ε (a i) : ℕ) : ℂ) * v i‖ ≤ 2 * π - π * ε / 4 := by
      filter_upwards [c2, hmt] with i a1 a2; rw [a2]; refine a1.trans ?_; nlinarith
    have hmr : Tendsto (fun i => ((m i : ℕ) : ℝ)) U atTop := tendsto_natCast_atTop_atTop.comp c1
    have hmb : ∀ᶠ i in U, (S i).q - a i ≤ m i ∧ (m i : ℝ) < (S i).q - a i + 1 := by
      filter_upwards [hP', hρ0] with i a1 a2
      exact ⟨Nat.le_ceil _, Nat.ceil_lt_add_one (by linarith [a1.1, a1.2.1])⟩
    -- the general point
    have hgen : ∀ t : ι → ℝ, (∀ᶠ i in U, a i ≤ t i ∧ t i ≤ (S i).q - ρ i ∧ (S i).q - a i ≤ (1 + δ i) * ((S i).q - t i)) →
        (∃ R : ℝ, ∀ᶠ i in U, ‖pos (S i).comp (m i) (v i) ((S i).w (v i) (t i))‖ ≤ R) ∧
        (Tendsto η U (𝓝 0) → Tendsto δ U (𝓝 0) →
          Tendsto (fun i => pos (S i).comp (m i) (v i) ((S i).w (v i) (t i))) U (𝓝 0)) := by
      intro t ht
      set y : ι → ℕ := fun i => ⌈(S i).q - t i⌉₊ with hy
      set x : ι → ℝ := fun i => t i - (S i).q + y i with hx
      have hyb : ∀ᶠ i in U, (S i).q - t i ≤ y i ∧ (y i : ℝ) < (S i).q - t i + 1 := by
        filter_upwards [ht, hρ0] with i a1 a2
        exact ⟨Nat.le_ceil _, Nat.ceil_lt_add_one (by linarith [a1.2.1])⟩
      have hpt : ∀ i, (S i).q - (y i : ℝ) + x i = t i := fun i => by simp only [hx]; ring
      have hrange : ∀ᶠ i in U, x i ∈ Icc (0 : ℝ) 1 ∧ ρ i / 2 ≤ y i ∧ (y i : ℝ) ≤ ε * (S i).q ∧
          1 / 3 * (m i : ℝ) ≤ y i ∧ (y i : ℝ) ≤ 3 * m i := by
        filter_upwards [ht, hρ0, hyb, hmb, hB', hδ, (hL.qr.const_mul_atTop h0).eventually_ge_atTop 2,
          hmr.eventually_ge_atTop 100] with i a1 a2 a3 a4 a5 a6 a7 a8
        have b1 : 0 ≤ (S i).q - t i := by linarith [a1.2.1]
        have b2 : (S i).q - a i ≤ 2 * ((S i).q - t i) := by nlinarith [a1.2.2, a6.2]
        refine ⟨⟨by simp only [hx]; linarith [a3.1], by simp only [hx]; linarith [a3.2]⟩, by linarith [a1.2.1, a3.1],
          by linarith [a3.2, a1.1], by linarith [a3.1, a4.2], by linarith [a3.2, a4.1, a1.1]⟩
      obtain ⟨-, -, b3, -, b5, b6, b7⟩ := c3 y x hrange
      obtain ⟨C', hC', hCb⟩ := pos_bdd (σ₀ := 1 / 3) (σ₁ := 3) (M := 1) (by norm_num) (by linarith)
      have e1 : ∀ p u y : ℂ, p = (p - u - y) + u + y := fun p u y => by ring
      constructor
      · refine ⟨C' + 2, ?_⟩
        filter_upwards [b3, b5, Metric.tendsto_nhds.1 b6 1 one_pos, Metric.tendsto_nhds.1 b7 (1 / 2) (by norm_num)]
          with i a1 a2 a3 a4
        rw [dist_zero_right] at a4
        rw [dist_eq_norm] at a3
        rw [hpt] at a2 a4
        have b8 := (hCb _ a1).2
        simp only at b8
        set z := pos (S i).comp (y i) (v i) ((S i).w (v i) (t i))
        set e := (S i).comp.e (y i) (v i) / (S i).comp.e (m i) (v i) with he
        have b9 : ‖e‖ ≤ 2 := by
          have := norm_le_norm_add_norm_sub' e 1; rw [norm_one] at this; linarith
        have b10 : ‖e * z‖ ≤ 1 / 2 := by
          rw [norm_mul]; nlinarith [norm_nonneg z, a2.1, norm_nonneg e]
        rw [e1 (pos (S i).comp (m i) (v i) _) (posU ((y i : ℝ) / m i) (m i * v i)) (e * z)]
        refine norm_add₃_le.trans ?_
        have a4' := a4.le
        linarith
      · intro hη0 hδ0
        have g3 := pkgB0 hL (z := fun i => (S i).w (v i) ((S i).q - y i + x i)) hη0 hOn hρ0
          (hrange.mono fun i h => h.2.1) (b5.mono fun i h => h.2)
        obtain ⟨α, hα1, hα⟩ := ulim U c2
        have hα2 : ‖α‖ < 2 * π := by linarith
        have hW := posU_cont (t := ((1 : ℝ), α)) one_pos hα2 (by simpa using hα2)
        have hr : Tendsto (fun i => (y i : ℝ) / m i) U (𝓝 1) := by
          have hinv : Tendsto (fun i => 1 / (m i : ℝ)) U (𝓝 0) := hmr.const_div_atTop 1
          have h2 : Tendsto (fun i => 1 + 1 / (m i : ℝ)) U (𝓝 1) := by simpa using hinv.const_add 1
          have h3 : Tendsto (fun i => (1 - 1 / (m i : ℝ)) / (1 + δ i)) U (𝓝 1) := by
            have := (hinv.const_sub 1).div (hδ0.const_add 1) (by norm_num)
            rw [show ((1 : ℝ) - 0) / (1 + 0) = 1 by norm_num] at this
            exact this
          refine tendsto_of_tendsto_of_tendsto_of_le_of_le' h3 h2 ?_ ?_
          · filter_upwards [ht, hyb, hmb, hδ, hmr.eventually_gt_atTop 0] with i a1 a2 a3 a4 a5
            have : 0 < 1 + δ i := by linarith [a4.1]
            rw [div_le_div_iff₀ this a5]
            field_simp
            nlinarith [a1.2.2, a2.1, a3.2]
          · filter_upwards [ht, hyb, hmb, hmr.eventually_gt_atTop 0] with i a1 a2 a3 a5
            rw [div_le_iff₀ a5]; field_simp
            linarith [a1.1, a2.2, a3.1]
        have g4 := (b7.add (hW.tendsto.comp (hr.prodMk_nhds hα))).add (b6.mul g3)
        rw [posU_one, mul_zero, add_zero, add_zero] at g4
        refine g4.congr fun i => ?_
        rw [hpt]; simp only [Function.comp]; ring
    obtain ⟨⟨R, g1⟩, g2⟩ := hgen s hP'
    have hbd : ∀ᶠ i in U, ‖pos (S i).comp (mt (S i).q ε (a i)) (v i) ((S i).w (v i) (s i))‖ ≤ R := by
      filter_upwards [g1, hmt] with i a1 a2; rw [a2]; exact a1
    refine ⟨hc1, hc2, ⟨_, hbd⟩, ?_, fun hη0 hδ0 => ?_⟩
    · refine opp_small H hL (ε := π * ε / 4) (by positivity) hsmall le_rfl hc1 hOn1 hc2 hbd (c := 1 / 4) (by positivity)
        (by norm_num) hs0 ?_ (hP.mono fun i h => by linarith [h.2.2.1])
      filter_upwards [hP', hmt, hmb, hmr.eventually_ge_atTop 100, hδ, hρ0] with i a1 a2 a3 a4 a5 a6
      rw [a2]
      have b1 : 0 ≤ (S i).q - s i := by linarith [a1.2.1]
      have b2 : (S i).q - a i ≤ 2 * ((S i).q - s i) := by nlinarith [a1.2.2, a5.2]
      simp only [hm] at a3 a4 ⊢
      linarith [a3.2]
    · have f := (g2 hη0 hδ0).sub ((hgen a (by
        filter_upwards [hP', hρ0, hδ] with i a1 a2 a3
        exact ⟨le_rfl, a1.1.trans a1.2.1, by nlinarith [a1.1, a1.2.1, a3.1]⟩)).2 hη0 hδ0)
      rw [sub_self] at f
      refine f.congr' ?_
      filter_upwards [hmt] with i a1
      rw [a1]

end

end MLC.SibP
