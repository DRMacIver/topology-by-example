/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Charts

@[expose] public section

/-! # SiblingPassage, Cover

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part K6 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

/-! ## The cover of `[l_*, q - ρ]` -/

/-- a chain of `N` steps in the relation `G` from `a` to `b` -/
def Reach (G : ℝ → ℝ → Prop) (N : ℕ) (a b : ℝ) : Prop := ∃ x : ℕ → ℝ, x 0 = a ∧ x N = b ∧ ∀ j < N, G (x j) (x (j + 1))

lemma Reach.trans {G : ℝ → ℝ → Prop} {M N : ℕ} {a b c : ℝ} (h1 : Reach G M a b) (h2 : Reach G N b c) :
    Reach G (M + N) a c := by
  obtain ⟨x, x0, x1, x2⟩ := h1
  obtain ⟨y, y0, y1, y2⟩ := h2
  refine ⟨fun j => if j < M then x j else y (j - M), ?_, ?_, fun j hj => ?_⟩
  · by_cases h : 0 < M
    · simp [h, x0]
    · obtain rfl : M = 0 := by omega
      simp [y0, ← x1, x0]
  · simp [y1]
  · show G (if j < M then x j else y (j - M)) (if j + 1 < M then x (j + 1) else y (j + 1 - M))
    by_cases h : j + 1 < M
    · rw [ite_eq_left h, ite_eq_left (by omega)]; exact x2 j (by omega)
    · by_cases h' : j < M
      · have e : j + 1 = M := by omega
        have := x2 j h'
        rw [ite_eq_right h, ite_eq_left h', e, Nat.sub_self, y0]
        rwa [e, x1] at this
      · rw [ite_eq_right h, ite_eq_right h', show j + 1 - M = j - M + 1 by omega]
        exact y2 _ (by omega)

lemma Reach.mono {G G' : ℝ → ℝ → Prop} {N : ℕ} {a b : ℝ} (h : Reach G N a b) (hG : ∀ x y, G x y → G' x y) :
    Reach G' N a b := by
  obtain ⟨x, h0, h1, h2⟩ := h; exact ⟨x, h0, h1, fun j hj => hG _ _ (h2 j hj)⟩

/-- the points `a(1+δ)^ν` -/
lemma reach_geom {δ : ℝ} (hδ : 0 < δ) {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) :
    ∃ N : ℕ, (N : ℝ) ≤ 1 + Real.log (b / a) / Real.log (1 + δ) ∧
      Reach (fun x y => a ≤ x ∧ x ≤ y ∧ y ≤ b ∧ y ≤ (1 + δ) * x) N a b := by
  have h1 : 1 < 1 + δ := by linarith
  have hl : 0 < Real.log (1 + δ) := Real.log_pos h1
  have hb : 0 < b := ha.trans_le hab
  have h2 : 0 ≤ Real.log (b / a) := Real.log_nonneg (by rwa [one_le_div ha])
  have hN := Nat.le_ceil (Real.log (b / a) / Real.log (1 + δ))
  have hN' := Nat.ceil_lt_add_one (show 0 ≤ Real.log (b / a) / Real.log (1 + δ) by positivity)
  set N := ⌈Real.log (b / a) / Real.log (1 + δ)⌉₊
  have h3 : b ≤ a * (1 + δ) ^ N := by
    rw [div_le_iff₀ hl, ← Real.log_pow, Real.log_le_log_iff (by positivity) (by positivity), div_le_iff₀ ha] at hN
    linarith
  refine ⟨N, by linarith, fun j => min (a * (1 + δ) ^ j) b, by simpa using hab, by simpa using h3, fun j _ => ?_⟩
  have h4 : a ≤ a * (1 + δ) ^ j := le_mul_of_one_le_right ha.le (one_le_pow₀ h1.le)
  have h5 : a * (1 + δ) ^ j ≤ a * (1 + δ) ^ (j + 1) := by gcongr; exacts [h1.le, by omega]
  refine ⟨le_min h4 hab, min_le_min_right _ h5, min_le_right _ _, ?_⟩
  show min (a * (1 + δ) ^ (j + 1)) b ≤ (1 + δ) * min (a * (1 + δ) ^ j) b
  rcases min_cases (a * (1 + δ) ^ j) b with ⟨e, -⟩ | ⟨e, -⟩ <;> rw [e]
  · exact (min_le_left _ _).trans (le_of_eq (by ring))
  · exact (min_le_right _ _).trans (by nlinarith)

/-- the cover of `[l_*, q - ρ]` by at most `C₃ log(2q)` intervals -/
lemma reach_cover {ε δ : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1 / 1000) (hδ : 0 < δ) (hδ1 : δ ≤ 1) :
    ∃ C₃ : ℝ, 0 < C₃ ∧ ∀ (q : ℕ) (ρ : ℝ), 1 ≤ q → 1 ≤ ls q → (ls q : ℝ) ≤ (1 - ε / 2) * q → 1 ≤ ρ → ρ ≤ ε / 2 * q →
      ∃ N : ℕ, (N : ℝ) ≤ C₃ * Real.log (2 * q) ∧
        Reach (fun a b => a ≤ b ∧ ∀ s ∈ Icc a b, Pair q ε δ ρ a s) N (ls q) (q - ρ) := by
  have hl : 0 < Real.log (1 + δ) := Real.log_pos (by linarith)
  have hl2 : 0 < Real.log 2 := Real.log_pos one_lt_two
  refine ⟨2 / Real.log 2 + 2 / Real.log (1 + δ), by positivity, fun q ρ hq hls hls' hρ hρ' => ?_⟩
  have hq' : (1 : ℝ) ≤ q := by exact_mod_cast hq
  have hlsr : (1 : ℝ) ≤ ls q := by exact_mod_cast hls
  set S := (1 - ε / 2) * (q : ℝ) with hS
  have hqS : (q : ℝ) - S = ε / 2 * q := by rw [hS]; ring
  obtain ⟨N₁, hN₁, r₁⟩ := reach_geom hδ (a := ls q) (b := S) (by linarith) hls'
  obtain ⟨N₂, hN₂, x, x0, x1, x2⟩ := reach_geom hδ (a := ρ) (b := q - S) (by linarith) (by rw [hqS]; exact hρ')
  have r₂ : Reach (fun a b => a ≤ b ∧ ∀ s ∈ Icc a b, Pair q ε δ ρ a s) N₂ S (q - ρ) := by
    refine ⟨fun j => q - x (N₂ - j), by simp [x1], by simp [x0], fun j hj => ?_⟩
    have h := x2 (N₂ - (j + 1)) (by omega)
    rw [show N₂ - (j + 1) + 1 = N₂ - j by omega] at h
    simp only at h ⊢
    refine ⟨by linarith, fun s hs => ⟨by linarith, hs.1, by linarith [hs.2], ?_⟩⟩
    have h6 : (q : ℝ) - (q - x (N₂ - j)) ≤ (1 + δ) * (q - s) := by
      have : x (N₂ - (j + 1)) ≤ q - s := by linarith [hs.2]
      nlinarith
    by_cases h7 : S < q - x (N₂ - j)
    · exact Or.inr ⟨h7, h6⟩
    · have h8 : (q : ℝ) - x (N₂ - j) = S := by linarith
      refine Or.inl ⟨h8.le, ?_, ?_⟩ <;> rw [h8] at h6 <;> rw [hqS] at h6
      · rw [h8]
        have : s - S ≤ δ * (q - s) := by linarith
        have h9 : (q : ℝ) - s ≤ S := by linarith [hs.1, (by nlinarith : ε / 2 * q ≤ S)]
        nlinarith
      · have : ε / 2 * q ≤ 2 * (q - s) := by nlinarith [hs.2, h.1]
        linarith
  refine ⟨N₁ + N₂, ?_, (r₁.mono fun a b h => ⟨h.2.1, fun s hs => ⟨h.1, hs.1, ?_, Or.inl ⟨?_, ?_, ?_⟩⟩⟩).trans r₂⟩
  · have h2q : 0 < Real.log (2 * q) := Real.log_pos (by linarith)
    have a1 : Real.log (S / ls q) ≤ Real.log (2 * q) := by
      refine Real.log_le_log (div_pos (by nlinarith) (by linarith)) ?_
      rw [div_le_iff₀ (by linarith)]; nlinarith
    have a2 : Real.log ((q - S) / ρ) ≤ Real.log (2 * q) := by
      rw [hqS]
      refine Real.log_le_log (by positivity) ?_
      rw [div_le_iff₀ (by linarith)]; nlinarith
    have a3 : 1 ≤ 1 / Real.log 2 * Real.log (2 * q) := by
      rw [one_div_mul_eq_div, one_le_div hl2]; exact Real.log_le_log two_pos (by linarith)
    push_cast
    calc (N₁ : ℝ) + N₂ ≤ (1 + Real.log (S / ls q) / Real.log (1 + δ)) + (1 + Real.log ((q - S) / ρ) / Real.log (1 + δ)) :=
          add_le_add hN₁ hN₂
      _ ≤ (1 / Real.log 2 * Real.log (2 * q) + Real.log (2 * q) / Real.log (1 + δ))
          + (1 / Real.log 2 * Real.log (2 * q) + Real.log (2 * q) / Real.log (1 + δ)) := by gcongr
      _ = _ := by ring
  · nlinarith [hs.2, h.2.2.1]
  · linarith [hs.1, hs.2, h.2.2.1]
  · exact hs.2.trans h.2.2.2
  · have := hs.2.trans h.2.2.1
    nlinarith

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

/-- The critical values in Lemma 20.4: `c₃` and `η₀`. -/
lemma crit_far (H : Fam S r) (hL : Lg S L) {ε C : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1 / 1000)
    (h203 : ∀ᶠ i in L, C203 (S i) ε C) : ∃ c₃ > 0, ∃ η₀ > 0, η₀ ≤ 1 / 1000 ∧ ∀ᶠ i in L, ∀ (ρ s : ℝ) (v τ : ℂ) (t : ℕ),
      On (S i) η₀ ρ v τ → (ls (S i).q : ℝ) ≤ s → s ≤ (S i).q - ρ → t ≤ ll (S i).q * (S i).n →
        c₃ * ‖(S i).comp.e (mt (S i).q ε s) v‖ ≤ ‖(S i).z v t + (S i).w v s‖ := by
  have key : ∃ N : ℕ, ∀ᶠ i in L, ∀ x : ℝ × ℝ × ℂ × ℂ × ℕ,
      (On (S i) (min (1 / ((N : ℝ) + 1)) (1 / 1000)) x.1 x.2.2.1 x.2.2.2.1 ∧ (ls (S i).q : ℝ) ≤ x.2.1 ∧
        x.2.1 ≤ (S i).q - x.1 ∧ x.2.2.2.2 ≤ ll (S i).q * (S i).n) →
      1 / ((N : ℝ) + 1) * ‖(S i).comp.e (mt (S i).q ε x.2.1) x.2.2.1‖
        ≤ ‖(S i).z x.2.2.1 x.2.2.2.2 + (S i).w x.2.2.1 x.2.1‖ := by
    refine by_ultraN fun U hU1 hU2 x hx => ?_
    by_contra hneg
    have hneg' := Ultrafilter.eventually_not.2 hneg
    have H' := H.comp' (Prod.snd : ℕ × ι → ι)
    have hL' : Lg (S ∘ Prod.snd) (U : Filter (ℕ × ι)) := hL.comp' hU2
    have h203' : ∀ᶠ i in (U : Filter (ℕ × ι)), C203 ((S ∘ Prod.snd) i) ε C := hU2.eventually h203
    have hη0 : Tendsto (fun i : ℕ × ι => min (1 / ((i.1 : ℝ) + 1)) (1 / 1000)) (U : Filter (ℕ × ι)) (𝓝 0) := by
      have := (inv_top hU1).min (tendsto_const_nhds (x := (1 / 1000 : ℝ)))
      simpa using this
    have hη : ∀ᶠ i in (U : Filter (ℕ × ι)), min (1 / ((i.1 : ℝ) + 1)) (1 / 1000) ≤ (1 / 1000 : ℝ) :=
      Eventually.of_forall fun i => min_le_right _ _
    have hPQ : Tendsto (fun i : ℕ × ι => ‖(S i.2).z (x i).2.2.1 (x i).2.2.2.2 + (S i.2).w (x i).2.2.1 (x i).2.1‖
        / ‖(S i.2).comp.e (mt (S i.2).q ε (x i).2.1) (x i).2.2.1‖) U (𝓝 0) := by
      refine squeeze_zero' (Eventually.of_forall fun i => by positivity) ?_ (inv_top hU1)
      filter_upwards [hneg'] with i a1
      exact div_le_of_le_mul₀ (norm_nonneg _) (by positivity) (not_le.1 a1).le
    rcases U.em (fun i => (x i).2.1 ≤ (1 - ε / 2) * (S i.2).q) with hA | hB
    · refine cvA H' U hL' h0 (h1.trans (by norm_num)) (η := fun i => min (1 / ((i.1 : ℝ) + 1)) (1 / 1000))
        (ρ := fun i => (x i).1) (s := fun i => (x i).2.1) (v := fun i => (x i).2.2.1) (τ := fun i => (x i).2.2.2.1)
        (t := fun i => (x i).2.2.2.2) (hη.mono fun i h => h.trans (by norm_num)) (hx.mono fun i h => h.1) ?_
        (hx.mono fun i h => h.2.2.2) ?_
      · filter_upwards [hx, hA] with i a1 a2 using ⟨a1.2.1, a2⟩
      · refine hPQ.congr' ?_
        filter_upwards [hA] with i a1
        rw [mt, ite_eq_left a1]; rfl
    · refine cvB H' U hL' h0 h1 h203' (η := fun i => min (1 / ((i.1 : ℝ) + 1)) (1 / 1000))
        (ρ := fun i => (x i).1) (s := fun i => (x i).2.1) (v := fun i => (x i).2.2.1) (τ := fun i => (x i).2.2.2.1)
        (t := fun i => (x i).2.2.2.2) hη hη0 (hx.mono fun i h => h.1) ?_
        (hx.mono fun i h => h.2.2.2) ?_
      · filter_upwards [hx, hB] with i a1 a2 using ⟨not_le.1 a2, a1.2.2.1⟩
      · refine hPQ.congr' ?_
        filter_upwards [hB] with i a1
        rw [mt, ite_eq_right a1]; rfl
  obtain ⟨N, hN⟩ := key
  refine ⟨1 / ((N : ℝ) + 1), by positivity, min (1 / ((N : ℝ) + 1)) (1 / 1000), by positivity, min_le_right _ _, ?_⟩
  filter_upwards [hN] with i a1 ρ s v τ t b1 b2 b3 b4
  exact a1 (ρ, s, v, τ, t) ⟨b1, b2, b3, b4⟩

/-- The points `ζ_0(s)` in Lemma 20.4: `δ₀` and `η`. -/
lemma ze_near (H : Fam S r) (hL : Lg S L) {ε C : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1 / 1000)
    (h203 : ∀ᶠ i in L, C203 (S i) ε C) {c : ℝ} (hc : 0 < c) : ∃ δ₀ > 0, δ₀ ≤ 1 / 1000 ∧ ∀ᶠ i in L,
      ∀ (ρ a s : ℝ) (v τ : ℂ), On (S i) δ₀ ρ v τ → Pair (S i).q ε δ₀ ρ a s →
        ‖(S i).ze v 0 s + (S i).w v a‖ ≤ c * ‖(S i).comp.e (mt (S i).q ε a) v‖ := by
  have key : ∃ N : ℕ, ∀ᶠ i in L, ∀ x : ℝ × ℝ × ℝ × ℂ × ℂ,
      (On (S i) (min (1 / ((N : ℝ) + 1)) (1 / 1000)) x.1 x.2.2.2.1 x.2.2.2.2 ∧
        Pair (S i).q ε (min (1 / ((N : ℝ) + 1)) (1 / 1000)) x.1 x.2.1 x.2.2.1) →
      ‖(S i).ze x.2.2.2.1 0 x.2.2.1 + (S i).w x.2.2.2.1 x.2.1‖ ≤ c * ‖(S i).comp.e (mt (S i).q ε x.2.1) x.2.2.2.1‖ := by
    refine by_ultraN fun U hU1 hU2 x hx => ?_
    have H' := H.comp' (Prod.snd : ℕ × ι → ι)
    have hL' : Lg (S ∘ Prod.snd) (U : Filter (ℕ × ι)) := hL.comp' hU2
    have h203' : ∀ᶠ i in (U : Filter (ℕ × ι)), C203 ((S ∘ Prod.snd) i) ε C := hU2.eventually h203
    have hη0 : Tendsto (fun i : ℕ × ι => min (1 / ((i.1 : ℝ) + 1)) (1 / 1000)) (U : Filter (ℕ × ι)) (𝓝 0) := by
      have := (inv_top hU1).min (tendsto_const_nhds (x := (1 / 1000 : ℝ)))
      simpa using this
    have hη : ∀ᶠ i in (U : Filter (ℕ × ι)), min (1 / ((i.1 : ℝ) + 1)) (1 / 1000) ≤ (1 / 1000 : ℝ) :=
      Eventually.of_forall fun i => min_le_right _ _
    obtain ⟨c1, c2, -, c4, c5⟩ := pair_lim H' U hL' h0 h1 h203' (η := fun i => min (1 / ((i.1 : ℝ) + 1)) (1 / 1000))
      (δ := fun i => min (1 / ((i.1 : ℝ) + 1)) (1 / 1000))
      (ρ := fun i => (x i).1) (a := fun i => (x i).2.1) (s := fun i => (x i).2.2.1) (v := fun i => (x i).2.2.2.1)
      (τ := fun i => (x i).2.2.2.2) hη (Eventually.of_forall fun i => ⟨by positivity, (min_le_right _ _).trans (by norm_num)⟩)
      (hx.mono fun i h => h.1) (hx.mono fun i h => h.2)
    have c6 := c4.add (c5 hη0 hη0).norm
    rw [norm_zero, add_zero] at c6
    have hπ := Real.pi_gt_three
    have he := seq_e H' (hL'.k_top H') (ε := π * ε / 4) (by positivity) (by nlinarith) c1 c2
    filter_upwards [c6.eventually (gt_mem_nhds hc), he] with i a1 a2
    have a3 : 0 < ‖((S ∘ Prod.snd) i).comp.e (mt ((S ∘ Prod.snd) i).q ε (x i).2.1) (x i).2.2.2.1‖ := norm_pos_iff.2 a2.2
    exact ((div_le_iff₀ a3).1 (pos_sub_ratio.trans a1.le))
  obtain ⟨N, hN⟩ := key
  refine ⟨min (1 / ((N : ℝ) + 1)) (1 / 1000), by positivity, min_le_right _ _, ?_⟩
  filter_upwards [hN] with i a1 ρ a s v τ b1 b2
  exact a1 (ρ, a, s, v, τ) ⟨b1, b2⟩

/-- `F'(ζ_0(s)) = -1 + o(1)` -/
lemma dF_ze (H : Fam S r) (hL : Lg S L) {ε C : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1 / 1000)
    (h203 : ∀ᶠ i in L, C203 (S i) ε C) {κ : ℝ} (hκ : 0 < κ) : ∀ᶠ i in L,
      ∀ (ρ s : ℝ) (v τ : ℂ), On (S i) (1 / 1000) ρ v τ → (ls (S i).q : ℝ) ≤ s → s ≤ (S i).q - ρ →
        ‖deriv ((S i).F v) ((S i).ze v 0 s) + 1‖ ≤ κ := by
  have key : ∀ᶠ i in L, ∀ x : ℝ × ℝ × ℂ × ℂ,
      (On (S i) (1 / 1000) x.1 x.2.2.1 x.2.2.2 ∧ (ls (S i).q : ℝ) ≤ x.2.1 ∧ x.2.1 ≤ (S i).q - x.1) →
      ‖deriv ((S i).F x.2.2.1) ((S i).ze x.2.2.1 0 x.2.1) + 1‖ ≤ κ := by
    refine by_ultra fun U hU x hx => ?_
    have hL' := hL.mono hU
    have hπ := Real.pi_gt_three
    obtain ⟨c1, c2, ⟨R, c3⟩, c4, -⟩ := pair_lim H U hL' h0 h1 (h203.filter_mono hU) (η := fun _ => 1 / 1000)
      (δ := fun _ => 0) (ρ := fun i => (x i).1) (a := fun i => (x i).2.1) (s := fun i => (x i).2.1)
      (v := fun i => (x i).2.2.1) (τ := fun i => (x i).2.2.2) (Eventually.of_forall fun _ => le_rfl)
      (Eventually.of_forall fun _ => ⟨le_rfl, zero_le_one⟩) (hx.mono fun i h => h.1) (by
        filter_upwards [hx] with i a1
        refine ⟨a1.2.1, le_rfl, a1.2.2, ?_⟩
        have : (0 : ℝ) ≤ (S i).q := Nat.cast_nonneg _
        by_cases h : (x i).2.1 ≤ (1 - ε / 2) * (S i).q
        · exact Or.inl ⟨h, by linarith, by nlinarith⟩
        · exact Or.inr ⟨not_le.1 h, by linarith⟩)
    have hk := hL'.k_top H
    have hs : π * ε / 4 < 2 * π := by nlinarith
    have he := seq_e H hk (ε := π * ε / 4) (by positivity) hs c1 c2
    -- the point `-ζ_0(s)` in the chart
    have hR : ∀ᶠ i in U, ‖pos (S i).comp (mt (S i).q ε (x i).2.1) (x i).2.2.1 (-(S i).ze (x i).2.2.1 0 (x i).2.1)‖
        ≤ R + 1 := by
      filter_upwards [c3, c4.eventually (gt_mem_nhds one_pos)] with i a1 a2
      have e1 : ‖pos (S i).comp (mt (S i).q ε (x i).2.1) (x i).2.2.1 (-(S i).ze (x i).2.2.1 0 (x i).2.1)
          - pos (S i).comp (mt (S i).q ε (x i).2.1) (x i).2.2.1 ((S i).w (x i).2.2.1 (x i).2.1)‖
          = ‖(S i).ze (x i).2.2.1 0 (x i).2.1 + (S i).w (x i).2.2.1 (x i).2.1‖
            / ‖(S i).comp.e (mt (S i).q ε (x i).2.1) (x i).2.2.1‖ := by
        rw [pos, pos, ← sub_div, norm_div]; congr 1
        rw [← norm_neg]; congr 1; ring
      have := norm_le_norm_add_norm_sub' (pos (S i).comp (mt (S i).q ε (x i).2.1) (x i).2.2.1 (-(S i).ze (x i).2.2.1 0 (x i).2.1))
        (pos (S i).comp (mt (S i).q ε (x i).2.1) (x i).2.2.1 ((S i).w (x i).2.2.1 (x i).2.1))
      rw [e1] at this; linarith
    obtain ⟨Cg, hCg, hgb⟩ := g_bdd (M := 2 * π - π * ε / 4) (by linarith [show 0 < π * ε / 4 by positivity]) (R + 1)
    have c5 := to_one c1 (seq_dF H hk (by positivity) hs c1 c2 hR) (C := Cg) (by
      filter_upwards [c2, hR] with i a1 a2 using (hgb _ _ a1 a2).2)
    filter_upwards [Metric.tendsto_nhds.1 c5 κ hκ, he] with i a1 a2
    rw [ch_pos a2.2, Rec.comp_F, dist_eq_norm] at a1
    have e2 := Rec.dF_odd (v := (x i).2.2.1) (H.hn i) ((S i).ze (x i).2.2.1 0 (x i).2.1)
    rw [Rec.F] at e2 ⊢
    rw [e2] at a1
    rw [← norm_neg]
    refine le_trans (le_of_eq ?_) a1.le
    congr 1; ring
  filter_upwards [key] with i a1 ρ s v τ b1 b2 b3 using a1 (ρ, s, v, τ) ⟨b1, b2, b3⟩

/-- **[Jas26b, Lemma 20.4]** "There are absolute constants `η ∈ (0, c'_ω/10]`, `c₃ > 0` and `C₃` with the following
property for large `p`. Let `q^{3/20} ≤ ρ ≤ q^{1/4}` and `|τ| ≤ ηρ`. Then `F'(ζ₀(s)) = -1 + o(1)` for
`l_* ≤ s ≤ q - ρ`, and `[l_*, q - ρ]` is the union of at most `C₃ log(2q)` closed intervals `I`, each with a disk `D_I`
of radius `c₃|e_{m_{s_I}}|` about `-w(s_I)`, where `s_I` is the left end of `I`, such that `D_I` contains no critical
value of `F^l` and `ζ₀(s)` lies in the concentric disk of half the radius for every `s ∈ I`."

The intervals are `[x_j, x_{j+1}]`, `j < N`, with `x_0 = l_*`, `x_N = q - ρ`. The constants depend on the family `S` and
on the filter `L`; they are the same for all records of the family, so they do not depend on `q`, `m` or the
component. The paper has `c'_ω = cw`. -/
theorem lemma_20_4 (H : Fam S r) (hL : Lg S L) : ∃ ε η c₃ C₃ : ℝ, 0 < ε ∧ ε ≤ 1 / 1000 ∧ 0 < η ∧ η ≤ cw / 10 ∧
    η ≤ 1 / 1000 ∧ 0 < c₃ ∧ 0 < C₃ ∧ (∃ C, 0 < C ∧ ∀ᶠ i in L, C203 (S i) ε C) ∧
    (∀ κ > 0, ∀ᶠ i in L, ∀ (ρ s : ℝ) (v τ : ℂ), On (S i) η ρ v τ → (ls (S i).q : ℝ) ≤ s → s ≤ (S i).q - ρ →
      ‖deriv ((S i).F v) ((S i).ze v 0 s) + 1‖ ≤ κ) ∧
    ∀ᶠ i in L, ∀ (ρ : ℝ) (v τ : ℂ), On (S i) η ρ v τ → ∃ N : ℕ, (N : ℝ) ≤ C₃ * Real.log (2 * (S i).q) ∧
      Reach (fun a b => (ls (S i).q : ℝ) ≤ a ∧ a ≤ b ∧ b ≤ (S i).q - ρ ∧
        (∀ y : ℂ, deriv ((S i).F v)^[ll (S i).q] y = 0 →
          ((S i).F v)^[ll (S i).q] y ∉ ball (-(S i).w v a) (c₃ * ‖(S i).comp.e (mt (S i).q ε a) v‖)) ∧
        ∀ s ∈ Icc a b, (S i).ze v 0 s ∈ closedBall (-(S i).w v a) (c₃ * ‖(S i).comp.e (mt (S i).q ε a) v‖ / 2))
        N (ls (S i).q) ((S i).q - ρ) := by
  obtain ⟨ε, C, h0, h1, hC, h203⟩ := lemma_20_3 H
  have h203' : ∀ᶠ i in L, C203 (S i) ε C := h203 L hL (1 / 1000) le_rfl
  obtain ⟨c₃, hc₃, η₀, hη₀, hη₀', hcv⟩ := crit_far H hL h0 h1 h203'
  obtain ⟨δ₀, hδ₀, hδ₀', hnear⟩ := ze_near H hL h0 h1 h203' (half_pos hc₃)
  obtain ⟨C₃, hC₃, hcov⟩ := reach_cover h0 h1 hδ₀ (hδ₀'.trans (by norm_num))
  have hcw := Passage.cw_pos
  refine ⟨ε, min (min η₀ δ₀) (cw / 10), c₃, C₃, h0, h1, by positivity, min_le_right _ _,
    (min_le_left _ _).trans ((min_le_left _ _).trans hη₀'), hc₃, hC₃, ⟨C, hC, h203'⟩, fun κ hκ => ?_, ?_⟩
  · filter_upwards [dF_ze H hL h0 h1 h203' hκ, On.basic H hL] with i a1 a2 ρ s v τ b1
    have b2 : min (min η₀ δ₀) (cw / 10) ≤ 1 / 1000 := (min_le_left _ _).trans ((min_le_left _ _).trans hη₀')
    exact a1 ρ s v τ (b1.mono b2 (a2 _ _ _ _ (b2.trans (by norm_num)) b1).1.le)
  · filter_upwards [hcv, hnear, On.basic H hL, hL.q_top.eventually_ge_atTop 1, hL.ls_top.eventually_ge_atTop 1,
      hL.rpow_small (show (1 / 25 : ℝ) < 1 by norm_num) (show (0 : ℝ) < 1 / 2 by norm_num),
      hL.rpow_small (show (1 / 4 : ℝ) < 1 by norm_num) (show 0 < ε / 2 by positivity)]
      with i a1 a2 a3 a4 a5 a6 a7 ρ v τ b1
    have b2 : min (min η₀ δ₀) (cw / 10) ≤ 1 / 1000 := (min_le_left _ _).trans ((min_le_left _ _).trans hη₀')
    have hρ := (a3 _ _ _ _ (b2.trans (by norm_num)) b1).1
    rw [Real.rpow_one] at a6 a7
    have hq : (1 : ℝ) ≤ (S i).q := by exact_mod_cast a4
    have hρ1 : 1 ≤ ρ := (Real.one_le_rpow hq (by norm_num)).trans b1.lo
    obtain ⟨N, hN, hR⟩ := hcov (S i).q ρ a4 a5 ((ls_le _).trans (by nlinarith)) hρ1 (b1.hi.trans a7)
    refine ⟨N, hN, ?_⟩
    obtain ⟨x, x0, x1, x2⟩ := hR
    refine ⟨x, x0, x1, fun j hj => ?_⟩
    obtain ⟨c1, c2⟩ := x2 j hj
    have c3 := c2 (x j) ⟨le_rfl, c1⟩
    refine ⟨c3.1, c1, (c2 _ ⟨c1, le_rfl⟩).2.2.1, fun y hy => ?_, fun s hs => ?_⟩
    · obtain ⟨t, -, ht, e⟩ := Rec.crit_val hy
      rw [e, mem_ball, dist_eq_norm, sub_neg_eq_add, not_lt]
      exact a1 ρ _ v τ t (b1.mono ((min_le_left _ _).trans (min_le_left _ _)) hρ.le) c3.1 c3.2.2.1 ht
    · rw [mem_closedBall, dist_eq_norm, sub_neg_eq_add]
      refine (a2 ρ _ s v τ (b1.mono ((min_le_left _ _).trans (min_le_right _ _)) hρ.le) (c2 s hs)).trans (le_of_eq ?_)
      ring

end

end MLC.SibP
