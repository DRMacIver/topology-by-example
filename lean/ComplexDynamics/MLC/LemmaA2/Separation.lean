/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LemmaA2.Conclusions
public import MLC.LemmaA2.Dichotomy
public import MLC.LemmaA2.Frames

@[expose] public section

/-! # LemmaA2, Separation

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 13. The second case, Steps 1 and 2: the costs vanish, and separation at every point of `B` -/

section one
variable {T : CuspTheory} {c : ℂ} {p : ℕ} [NeZero p] {B : Cycle c p} {K ε : ℝ}

lemma window {g : ZMod p → ℝ} (hg : ∀ i, 0 ≤ g i) (i₀ : ZMod p) {k : ℕ} (hk : k ≤ p) :
    ∑ j ∈ Finset.range k, g (i₀ + j) ≤ ∑ i, g i := by
  have hinj : InjOn (fun j : ℕ => i₀ + (j : ZMod p)) (Finset.range k : Set ℕ) := fun a ha b hb hab => by
    have ha := Finset.mem_range.1 (Finset.mem_coe.1 ha)
    have hb := Finset.mem_range.1 (Finset.mem_coe.1 hb)
    have h1 := add_left_cancel hab
    rw [ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)] at h1
    exact h1
  rw [← Finset.sum_image (f := g) hinj]
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun i _ _ => hg i

open Classical in
/-- `E ⊇ B` and `E' ⊇ E ∪ f(E) ∪ {c}`: the situation of (2.3) and (A.2). -/
structure Step (B : Cycle c p) (E E' : Finset ℂ) : Prop where
  sub : bfin B ⊆ E
  le : E ⊆ E'
  crit : c ∈ E'
  inv : ∀ e ∈ E, f c e ∈ E'

lemma Step.mem {E E' : Finset ℂ} (h : Step B E E') (i : ZMod p) : B.b i ∈ E := h.sub ((mem_bfin B).2 (mem_range_self i))

lemma Step.two {E E' : Finset ℂ} (h : Step B E E') (hp : 2 ≤ p) : 2 ≤ E.card :=
  hp.trans ((card_bfin B).symm.le.trans (Finset.card_le_card h.sub))

lemma Step.pre {E E' : Finset ℂ} (h : Step B E E') : E ⊆ preim c E' := fun e he => mem_preim.2 (h.inv e he)

/-- One step along the cycle for the cusp radii (the second identity of (A.2)). -/
lemma Step.log_R (N : CuspLemmas T) (hp : 2 ≤ p) (hμ : B.mult ≠ 0) {E E' : Finset ℂ} (h : Step B E E') (i : ZMod p) :
    Real.log (T.R E (B.b (i + 1))) - T.cost E E' (B.b (i + 1)) =
      Real.log ‖2 * B.b i‖ + Real.log (T.R E (B.b i)) - T.cost E (preim c E') (B.b i) := by
  have hE := h.two hp
  have hE' : 2 ≤ E'.card := hE.trans (Finset.card_le_card h.le)
  have hP : 2 ≤ (preim c E').card := hE.trans (Finset.card_le_card h.pre)
  have h0 : B.b i ≠ 0 := B.b_ne hμ i
  have h1 : f c (B.b i) = B.b (i + 1) := (B.step i).symm
  have h2 := N.cover c E' hE' h.crit _ h0 (h.inv _ (h.mem i))
  rw [h1] at h2
  have r1 := CuspTheory.R_pos (T := T) hE (h.mem (i + 1))
  have r2 := CuspTheory.R_pos (T := T) hE' (h.le (h.mem (i + 1)))
  have r3 := CuspTheory.R_pos (T := T) hE (h.mem i)
  have r4 := CuspTheory.R_pos (T := T) hP (h.pre (h.mem i))
  have h3 : 0 < ‖2 * B.b i‖ := norm_pos_iff.2 (mul_ne_zero two_ne_zero h0)
  rw [CuspTheory.cost, CuspTheory.cost, Real.log_div r1.ne' r2.ne', Real.log_div r3.ne' r4.ne', ← h2,
    Real.log_mul h3.ne' r4.ne']
  ring

lemma sum_log (hμ : B.mult ≠ 0) : ∑ i, Real.log ‖2 * B.b i‖ = Real.log ‖B.mult‖ := by
  rw [Cycle.mult, norm_prod, Real.log_prod]
  exact fun i _ => (norm_pos_iff.2 (mul_ne_zero two_ne_zero (B.b_ne hμ i))).ne'

/-- The costs of the full preimage add up to `log |μ|` plus the costs of `E'`. -/
lemma Step.sum_pre (N : CuspLemmas T) (hp : 2 ≤ p) (hμ : B.mult ≠ 0) {E E' : Finset ℂ} (h : Step B E E') :
    ∑ i, T.cost E (preim c E') (B.b i) = Real.log ‖B.mult‖ + ∑ i, T.cost E E' (B.b i) := by
  have h1 : ∑ i : ZMod p, (Real.log (T.R E (B.b (i + 1))) - T.cost E E' (B.b (i + 1))) =
      ∑ i, (Real.log ‖2 * B.b i‖ + Real.log (T.R E (B.b i)) - T.cost E (preim c E') (B.b i)) :=
    Finset.sum_congr rfl fun i _ => h.log_R N hp hμ i
  have h2 : ∑ i : ZMod p, (Real.log (T.R E (B.b (i + 1))) - T.cost E E' (B.b (i + 1))) =
      ∑ i, (Real.log (T.R E (B.b i)) - T.cost E E' (B.b i)) :=
    _root_.Equiv.sum_comp (Equiv.addRight (1 : ZMod p)) fun i => Real.log (T.R E (B.b i)) - T.cost E E' (B.b i)
  rw [h2, Finset.sum_sub_distrib, Finset.sum_sub_distrib, Finset.sum_add_distrib, sum_log hμ] at h1
  linarith

/-- **Step 2**, for one member: (A.7) with an explicit constant. -/
theorem separation (N : CuspLemmas T) (hp : 2 ≤ p) (hμ : B.mult ≠ 0) (hμ2 : ‖B.mult‖ ≤ 2) (_hK : 1 ≤ K)
    (_hL : RatioLe B K) {C₀ C₂ : ℝ} (hC₀ : 1 ≤ C₀)
    (h21 : ∀ E e, 2 ≤ E.card → e ∈ E → esp E e ≤ T.R E e ∧ T.R E e ≤ C₀ * esp E e)
    (h24 : ∑ i, (T.cost (bfin B) (insert c (bfin B)) (B.b i) +
      T.cost (bfin B) (preim c (insert c (bfin B))) (B.b i)) ≤ Real.log ‖B.mult‖ + 4 * Real.log K + 2 * C₂)
    {Y Y' : Finset ℂ} (h : Step B Y Y') (hcost : ∑ i, T.cost Y Y' (B.b i) ≤ 1) (hε : 0 < ε) (hap : Apart B Y ε) (m : ℕ) :
    min 1 ε / C₀ ^ 2 * Real.exp (-(2 * Real.log 2 + 1 + 4 * Real.log K + 2 * C₂)) * sp B m ≤ esp Y (pt B m) := by
  classical
  have h0 : Step B (bfin B) (insert c (bfin B)) := ⟨subset_rfl, Finset.subset_insert _ _, Finset.mem_insert_self _ _,
    fun e he => Finset.mem_insert_of_mem ((mem_bfin B).2 (iter_mem ((mem_bfin B).1 he) 1))⟩
  have hE := h.two hp
  have hE0 := h0.two hp
  have hC : 0 < C₀ := by linarith
  have hlog : Real.log ‖B.mult‖ ≤ Real.log 2 := Real.log_le_log (norm_pos_iff.2 hμ) hμ2
  set d : ZMod p → ℝ := fun i => Real.log (T.R Y (B.b i)) - Real.log (T.R (bfin B) (B.b i))
  set C' : ZMod p → ℝ := fun i => T.cost Y (preim c Y') (B.b i)
  set κ : ZMod p → ℝ := fun i => T.cost (bfin B) (insert c (bfin B)) (B.b i)
  have p1 : ∀ i, 0 ≤ C' i := fun i => CuspTheory.cost_nonneg hE (h.mem i) h.pre
  have p2 : ∀ i, 0 ≤ κ i := fun i => CuspTheory.cost_nonneg hE0 (h0.mem i) h0.le
  have p3 : ∀ i, 0 ≤ T.cost (bfin B) (preim c (insert c (bfin B))) (B.b i) := fun i =>
    CuspTheory.cost_nonneg hE0 (h0.mem i) h0.pre
  have p4 : ∀ i, 0 ≤ T.cost Y Y' (B.b i) := fun i => CuspTheory.cost_nonneg hE (h.mem i) h.le
  have hstep : ∀ i, d i - C' i - κ (i + 1) ≤ d (i + 1) := fun i => by
    have a1 := h.log_R N hp hμ i
    have a2 := h0.log_R N hp hμ i
    have := p3 i
    have := p4 (i + 1)
    simp only [d, C', κ]; linarith
  obtain ⟨m₀, hm₀⟩ := hap
  have hchain : ∀ k : ℕ, d m₀ - ∑ j ∈ Finset.range k, C' (m₀ + j) - ∑ j ∈ Finset.range k, κ (m₀ + 1 + j) ≤ d (m₀ + k) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have := hstep (m₀ + k)
      rw [Finset.sum_range_succ, Finset.sum_range_succ]
      rw [show (m₀ : ZMod p) + ((k + 1 : ℕ) : ZMod p) = m₀ + k + 1 by push_cast; ring,
        show (m₀ : ZMod p) + 1 + k = m₀ + k + 1 by ring]
      linarith
  obtain ⟨k, hk, hkm⟩ : ∃ k ≤ p, (m₀ : ZMod p) + k = m := by
    refine ⟨((m : ZMod p) - m₀).val, (ZMod.val_lt _).le, ?_⟩
    rw [ZMod.natCast_zmod_val]; ring
  have h1 := hchain k
  rw [hkm] at h1
  have h2 := window p1 (m₀ : ZMod p) hk
  have h3 := window p2 ((m₀ : ZMod p) + 1) hk
  have h4 : ∑ i, C' i ≤ Real.log 2 + 1 := by
    have := h.sum_pre N hp hμ
    simp only [C']; linarith
  have h5 : ∑ i, κ i ≤ Real.log 2 + 4 * Real.log K + 2 * C₂ := by
    rw [Finset.sum_add_distrib] at h24
    have := Finset.sum_nonneg fun i (_ : i ∈ Finset.univ) => p3 i
    simp only [κ]; linarith
  -- the start
  have hs := sp_pos (B := B) hp m₀
  have hmem : ∀ m : ℕ, pt B m ∈ Y := fun m => h.mem _
  have h6 : min 1 ε * sp B m₀ ≤ esp Y (pt B m₀) := le_esp hE fun y hy hyb => by
    rw [norm_sub_rev]
    by_cases hyB : y ∈ pts B
    · exact (mul_le_of_le_one_left hs.le (min_le_left _ _)).trans (sp_le hyB hyb)
    · exact (mul_le_mul_of_nonneg_right (min_le_right _ _) hs.le).trans (hm₀ y hy hyB)
  have hm1 : 0 < min 1 ε := lt_min one_pos hε
  have b1 := (h21 Y _ hE (hmem m₀)).1
  have b2 := (h21 (bfin B) _ hE0 (h0.mem (m₀ : ZMod p))).2
  have b3 := (h21 Y _ hE (hmem m)).2
  have b4 := (h21 (bfin B) _ hE0 (h0.mem (m : ZMod p))).1
  change T.R (bfin B) (pt B m₀) ≤ C₀ * esp (bfin B) (pt B m₀) at b2
  change esp (bfin B) (pt B m) ≤ T.R (bfin B) (pt B m) at b4
  rw [esp_bfin] at b2 b4
  have r1 : 0 < T.R Y (pt B m₀) := CuspTheory.R_pos hE (hmem m₀)
  have r2 : 0 < T.R (bfin B) (pt B m₀) := CuspTheory.R_pos hE0 (h0.mem (m₀ : ZMod p))
  have r3 : 0 < T.R Y (pt B m) := CuspTheory.R_pos hE (hmem m)
  have r4 : 0 < T.R (bfin B) (pt B m) := CuspTheory.R_pos hE0 (h0.mem (m : ZMod p))
  set A := 2 * Real.log 2 + 1 + 4 * Real.log K + 2 * C₂
  have h7 : Real.log (min 1 ε / C₀) ≤ d m₀ := by
    change _ ≤ Real.log (T.R Y (pt B m₀)) - Real.log (T.R (bfin B) (pt B m₀))
    rw [← Real.log_div r1.ne' r2.ne']
    refine Real.log_le_log (by positivity) ?_
    rw [div_le_div_iff₀ hC r2]
    calc min 1 ε * T.R (bfin B) (pt B m₀) ≤ min 1 ε * (C₀ * sp B m₀) := by gcongr
      _ = C₀ * (min 1 ε * sp B m₀) := by ring
      _ ≤ C₀ * T.R Y (pt B m₀) := by gcongr; exact h6.trans b1
      _ = _ := by ring
  have h8 : Real.log (min 1 ε / C₀) + -A ≤ Real.log (T.R Y (pt B m) / T.R (bfin B) (pt B m)) := by
    rw [Real.log_div r3.ne' r4.ne']
    change _ ≤ d m
    simp only [A]; linarith
  have h9 := Real.exp_le_exp.2 h8
  rw [Real.exp_add, Real.exp_log (by positivity), Real.exp_log (by positivity), le_div_iff₀ r4] at h9
  have hsm := sp_pos (B := B) hp m
  have h10 : min 1 ε / C₀ * Real.exp (-A) * sp B m ≤ C₀ * esp Y (pt B m) :=
    (mul_le_mul_of_nonneg_left b4 (by positivity)).trans (h9.trans b3)
  rw [show min 1 ε / C₀ ^ 2 * Real.exp (-A) * sp B m = min 1 ε / C₀ * Real.exp (-A) * sp B m / C₀ by
    field_simp, div_le_iff₀ hC]
  linarith

end one

section seq
variable {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)}

open Classical in
/-- What Steps 1 and 2 give: sets `Y ⊇ B` in which the points of `B` keep a definite share of their spacing, and for
which the iterates of `f` are close to rotations in the cusp charts, (A.6). -/
structure Second (T : CuspTheory) (𝒰 : Ultrafilter ℕ) (B : ∀ n, Cycle (c n) (p n)) (Y : ℕ → Finset ℂ) (c₃ : ℝ) : Prop where
  pos : 0 < c₃
  sub : ∀ᶠ n in 𝒰, bfin (B n) ⊆ Y n ∧ (Y n).card ≤ 2 * p n
  sep : ∀ᶠ n in 𝒰, ∀ m, c₃ * sp (B n) m ≤ esp (Y n) (pt (B n) m)
  rot : ∀ h ε : ℝ, 0 < h → h < 1 → 0 < ε → ∀ᶠ n in 𝒰, ∀ m l, 1 ≤ l → l ≤ p n → ∃ (Φ : ℂ → ℂ) (ζ : ℂ), ‖ζ‖ = 1 ∧
      DifferentiableOn ℂ Φ (ball 0 h) ∧ InjOn Φ (ball 0 h) ∧ MapsTo Φ (ball 0 h) (ball 0 1) ∧
      (∀ t ∈ ball (0 : ℂ) h, (f (c n))^[l] (T.χ (Y n) (pt (B n) m) t) = T.χ (Y n) (pt (B n) (m + l)) (Φ t)) ∧
      (∀ t ∈ ball (0 : ℂ) h, ‖Φ t - ζ * t‖ + ‖deriv Φ t - ζ‖ ≤ ε) ∧
      (l = p n → ζ = (B n).mult / ‖(B n).mult‖)

theorem second_of_case {T : CuspTheory} (N : CuspLemmas T) (hp : ∀ n, 2 ≤ p n)
    (hμ : Tendsto (fun n => (B n).mult) 𝒰 (𝓝 1)) {K : ℝ} (hK : 1 ≤ K) (hL : ∀ n, RatioLe (B n) K)
    (h : SecondCase T 𝒰 B) : ∃ Y c₃, Second T 𝒰 B Y c₃ := by
  classical
  obtain ⟨ε, hε, Y, v, h1, h2⟩ := h
  obtain ⟨C₀, u, hC₀, -, -, h21⟩ := N.l21
  obtain ⟨C₂, h24⟩ := N.l24
  have hμ0 : ∀ᶠ n in 𝒰, (B n).mult ≠ 0 := hμ.eventually_ne one_ne_zero
  have hμn : Tendsto (fun n => ‖(B n).mult‖) 𝒰 (𝓝 1) := by simpa using hμ.norm
  have hstep : ∀ᶠ n in 𝒰, Step (B n) (Y n) (insert (v n) (Y n)) := h1.mono fun n ⟨g, _⟩ =>
    ⟨g.sub, Finset.subset_insert _ _, by rcases g.crit with h | h <;> simp [h], fun e he => by
      rcases g.inv e he with h | h <;> simp [h]⟩
  -- Step 1: the costs vanish
  have hcost : ∀ τ > 0, ∀ᶠ n in 𝒰, ∑ i, T.cost (Y n) (insert (v n) (Y n)) ((B n).b i) ≤ τ := fun τ hτ => by
    rcases h2 with h2 | ⟨h2, h3⟩
    · filter_upwards [h2, hstep] with n h4 h5
      rw [Finset.insert_eq_of_mem h4]
      refine (Finset.sum_eq_zero fun i _ => ?_).le.trans hτ.le
      rw [CuspTheory.cost, div_self (CuspTheory.R_pos (h5.two (hp n)) (h5.mem i)).ne', Real.log_one]
    · obtain ⟨a, ha0, ha1, h4⟩ := N.p32 τ hτ
      filter_upwards [h2, h3 a ha1, hstep] with n h5 h6 h7
      have h8 := h4 (Y n) (bfin (B n)) (v n) (h7.two (hp n)) h7.sub h5 fun e he t ht => by
        obtain ⟨m, -, rfl⟩ := exists_pt (B n) ((mem_bfin (B n)).1 he)
        exact h6 m t ht
      rw [bfin, Finset.sum_image fun i _ k _ hik => (B n).inj hik] at h8
      exact h8
  refine ⟨Y, min 1 ε / C₀ ^ 2 * Real.exp (-(2 * Real.log 2 + 1 + 4 * Real.log K + 2 * C₂)), ?_, ?_, ?_, ?_⟩
  · have : 0 < min 1 ε := lt_min one_pos hε
    have : 0 < C₀ := by linarith
    positivity
  · exact h1.mono fun n h => ⟨h.1.sub, h.1.card⟩
  · filter_upwards [hμ0, hμn.eventually_le_const one_lt_two, hstep, hcost 1 one_pos, h1] with n g0 g2 g3 g4 g5 m
    exact separation N (hp n) g0 g2 hK (hL n) hC₀ (fun E e a b => ⟨(h21 E e a b).1, (h21 E e a b).2.1⟩)
      (h24 _ _ (B n) K (hp n) g0 hK (hL n)) g3 g4 hε g5.2 m
  · intro h e hh hh1 he
    obtain ⟨τ, hτ, h34⟩ := N.p34 h e hh hh1 he
    filter_upwards [hstep, hcost τ hτ, hμn.eventually (ball_mem_nhds _ hτ)] with n g1 g2 g3 m l hl hlp
    exact h34 _ _ (B n) (Y n) _ (hp n) (by rw [← Real.dist_eq]; exact g3) g1.sub g1.le g1.crit g1.inv g2 m l hl hlp

end seq

end MLC.Ident
