/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LemmaA2.Dichotomy

@[expose] public section

/-! # LemmaA2, Frames

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 11. The first case, Steps 1 to 4, for one member of the sequence -/

/-- A holomorphic function on the unit disk that omits `0` and `1` and is small at `0` is small near `0`
(from Schottky's theorem, by compactness and Hurwitz's theorem). -/
lemma small_of_omit (hS : Near.Schottky) {ε : ℝ} (hε : 0 < ε) : ∃ δ > 0, ∀ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 1) →
    (∀ z ∈ ball (0 : ℂ) 1, g z ≠ 0 ∧ g z ≠ 1) → ‖g 0‖ ≤ δ → ∀ z : ℂ, ‖z‖ ≤ 1 / 4 → ‖g z‖ ≤ ε := by
  by_contra hcon
  push Not at hcon
  have h1 := fun n : ℕ => hcon (1 / ((n : ℝ) + 1)) (by positivity)
  choose g hg h01 hg0 z hz hgz using h1
  obtain ⟨S, hS⟩ := hS 1
  let 𝒰 : Ultrafilter ℕ := hyperfilter ℕ
  have h𝒰 : (𝒰 : Filter ℕ) ≤ atTop := by rw [← Nat.cofinite_eq_atTop]; exact hyperfilter_le_cofinite
  have hb : ∀ n, ∀ w ∈ ball (0 : ℂ) (1 / 2), ‖g n w‖ ≤ S := fun n w hw => by
    refine hS (g n) (hg n) (h01 n) ((hg0 n).trans ?_) w (by simpa using (mem_ball_zero_iff.1 hw).le)
    rw [div_le_one (by positivity)]; linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  have hsub : ball (0 : ℂ) (1 / 2) ⊆ ball 0 1 := ball_subset_ball (by norm_num)
  have hloc : ∀ x ∈ ball (0 : ℂ) (1 / 2), ∃ r > 0, ball x r ⊆ ball 0 (1 / 2) := fun x hx =>
    Metric.isOpen_iff.1 isOpen_ball x hx
  obtain ⟨G, hG, hgG⟩ := montel (𝒰 := 𝒰) (isOpen_ball (x := (0 : ℂ)) (ε := 1 / 2)) (F := g) fun x hx => by
    obtain ⟨r, hr, hrs⟩ := hloc x hx
    exact ⟨r, hr, S, Eventually.of_forall fun n => ⟨(hg n).mono (hrs.trans hsub), fun w hw => hb n w (hrs hw)⟩⟩
  have hG0 : G 0 = 0 := by
    refine tendsto_nhds_unique (hgG.tendsto_at (mem_ball_self (by norm_num))) ?_
    exact squeeze_zero_norm hg0 (tendsto_one_div_add_atTop_nhds_zero_nat.mono_left h𝒰)
  have hz0 : ∀ x ∈ ball (0 : ℂ) (1 / 2), G x = 0 := by
    refine (hurwitz isOpen_ball (convex_ball _ _).isPreconnected hgG hG fun x hx => ?_).resolve_left
      fun h => h 0 (mem_ball_self (by norm_num)) hG0
    obtain ⟨r, hr, hrs⟩ := hloc x hx
    exact ⟨r, hr, Eventually.of_forall fun n => ⟨(hg n).mono (hrs.trans hsub), fun w hw => (h01 n w (hsub (hrs hw))).1⟩⟩
  have hu := (tendstoLocallyUniformlyOn_iff_forall_isCompact isOpen_ball).1 hgG (closedBall 0 (1 / 4))
    (closedBall_subset_ball (by norm_num)) (isCompact_closedBall _ _)
  rw [Metric.tendstoUniformlyOn_iff] at hu
  obtain ⟨n, hn⟩ := (hu ε hε).exists
  have h2 := hn (z n) (by simpa using hz n)
  rw [hz0 _ (by rw [mem_ball_zero_iff]; linarith [hz n]), dist_zero_left] at h2
  exact absurd h2 (not_lt.2 (hgz n).le)

section one
variable {c : ℂ} {p : ℕ} [NeZero p] {B : Cycle c p} {K : ℝ}

lemma pt_ne {m k : ℕ} (hm : m < p) (hk : k < p) (h : m ≠ k) : pt B m ≠ pt B k := fun he => h (pt_inj B hm hk he)

lemma exists_other (hp : 2 ≤ p) (m : ℕ) : ∃ z ∈ pts B, z ≠ pt B m := by
  refine ⟨pt B (m + 1), pt_mem B _, fun h => ?_⟩
  rw [pt_eq_iff] at h
  have : (m + 1) ≡ m + 0 [MOD p] := h
  have h2 := Nat.ModEq.add_left_cancel' m this
  rw [Nat.ModEq, Nat.zero_mod, Nat.mod_eq_of_lt (by omega)] at h2
  exact one_ne_zero h2

lemma sp_pos (hp : 2 ≤ p) (m : ℕ) : 0 < sp B m := by
  obtain ⟨z, hz, hzm⟩ := exists_other (B := B) hp m
  have hf : (pts B \ {pt B m}).Finite := (pts_finite B).subset sdiff_subset
  exact (hf.isClosed.notMem_iff_infDist_pos ⟨z, hz, hzm⟩).1 fun h => h.2 rfl

lemma sp_le {m : ℕ} {z : ℂ} (hz : z ∈ pts B) (hzm : z ≠ pt B m) : sp B m ≤ ‖z - pt B m‖ := by
  rw [← dist_eq_norm, dist_comm]; exact infDist_le_dist_of_mem ⟨hz, hzm⟩

/-- **(A.1)**: `s_m ≤ (1 + K)|b_m|`. -/
lemma sp_le_norm (hK : 0 ≤ K) (h : RatioLe B K) (m : ℕ) : sp B m ≤ (1 + K) * ‖pt B m‖ := by
  obtain ⟨i, k, hik, hi, hk⟩ := h
  have key : ∀ i', B.b i' ≠ pt B m → ‖B.b i'‖ ≤ K * ‖pt B m‖ ∨ ‖B.b i'‖ ≤ ‖pt B m‖ → sp B m ≤ (1 + K) * ‖pt B m‖ ∨
      sp B m ≤ 2 * ‖pt B m‖ := fun i' h1 h2 => by
    have h3 := (sp_le (mem_range_self i') h1).trans (norm_sub_le _ _)
    rcases h2 with h2 | h2
    · left; linarith
    · right; linarith
  have h0 := norm_nonneg (pt B m)
  by_cases h1 : B.b i = pt B m
  · -- `b_m` has the smallest modulus: compare with `b_k`
    have h2 : B.b k ≠ pt B m := fun h => hik (B.inj (h1.trans h.symm))
    have h3 := (sp_le (mem_range_self k) h2).trans (norm_sub_le _ _)
    rw [h1] at hk; linarith
  · have h3 := (sp_le (mem_range_self i) h1).trans (norm_sub_le _ _)
    have h4 : ‖B.b i‖ ≤ ‖pt B m‖ := hi _
    have h5 : ‖B.b i‖ ≤ ‖B.b k‖ := hi _
    rcases le_total 1 K with h | h
    · nlinarith
    · -- `K < 1` forces `B.b i = 0`
      have h6 : (1 - K) * ‖B.b i‖ ≤ 0 := by linarith
      rcases h.lt_or_eq with h7 | h7
      · have : ‖B.b i‖ ≤ 0 := by
          by_contra h8; push Not at h8; nlinarith
        nlinarith
      · rw [h7]; linarith

end one

section one
variable {T : CuspTheory} {c : ℂ} {p : ℕ} [NeZero p] {B : Cycle c p} {K ρ₀ C r : ℝ}

/-- One member of the sequence with its constants; `r` is the smallest modulus on `B`. -/
structure Frame (B : Cycle c p) (K ρ₀ C r : ℝ) : Prop where
  hp : 2 ≤ p
  mult_ne : B.mult ≠ 0
  hK : 1 ≤ K
  ratio : RatioLe B K
  tr : Transport B ρ₀ C
  hρ : 0 < ρ₀
  hρ3 : ρ₀ < 1 / 3
  hC : 1 ≤ C
  r_pos : 0 < r
  r_le : ∀ m, r ≤ ‖pt B m‖
  r_eq : ∃ m, ‖pt B m‖ = r

lemma exists_r (B : Cycle c p) (h : B.mult ≠ 0) : ∃ r : ℝ, 0 < r ∧ (∀ m, r ≤ ‖pt B m‖) ∧ ∃ m, ‖pt B m‖ = r := by
  obtain ⟨i, hi⟩ := Finite.exists_min fun i => ‖B.b i‖
  refine ⟨‖B.b i‖, norm_pos_iff.2 (B.b_ne h i), fun m => hi _, i.val, ?_⟩
  rw [pt, ZMod.natCast_zmod_val]

/-- Lemma 2.3 with fixed constants, for `|t| ≤ a`. -/
def Seen (T : CuspTheory) (a C' k : ℝ) : Prop := ∀ E e, 2 ≤ E.card → e ∈ E → ∀ t : ℂ, ‖t‖ ≤ a →
  ‖T.χ E e t - e‖ ≤ C' * esp E e ∧ ∀ e' ∈ E, e' ≠ e → k * ‖e - e'‖ ≤ ‖T.χ E e t - e'‖

lemma esp_le {E : Finset ℂ} {e z : ℂ} (hz : z ∈ E) (h : z ≠ e) : esp E e ≤ ‖e - z‖ := by
  rw [← dist_eq_norm]; exact infDist_le_dist_of_mem ⟨hz, h⟩

lemma exists_ne_of_card {E : Finset ℂ} (hE : 2 ≤ E.card) (e : ℂ) : ∃ z ∈ E, z ≠ e :=
  Finset.exists_mem_ne (by omega) e

lemma le_esp {E : Finset ℂ} {e : ℂ} (hE : 2 ≤ E.card) {d : ℝ} (h : ∀ z ∈ E, z ≠ e → d ≤ ‖e - z‖) : d ≤ esp E e := by
  obtain ⟨z, hz, hze⟩ := exists_ne_of_card hE e
  have hne : ((E : Set ℂ) \ {e}).Nonempty := ⟨z, hz, hze⟩
  exact (le_infDist hne).2 fun w hw => by rw [dist_eq_norm]; exact h w hw.1 hw.2

lemma esp_pos {E : Finset ℂ} {e : ℂ} (hE : 2 ≤ E.card) : 0 < esp E e := by
  obtain ⟨z, hz, hze⟩ := exists_ne_of_card hE e
  have hf : ((E : Set ℂ) \ {e}).Finite := E.finite_toSet.subset sdiff_subset
  exact (hf.isClosed.notMem_iff_infDist_pos ⟨z, hz, hze⟩).1 fun h => h.2 rfl

variable (F : Frame B K ρ₀ C r)
include F

lemma Frame.C_pos : 0 < C := zero_lt_one.trans_le F.hC

lemma Frame.sp_pos (m : ℕ) : 0 < sp B m := Ident.sp_pos F.hp m

/-- `|c - b| ≥ r²` for `b ∈ B`, because `b` is the image of a point of `B`. -/
lemma Frame.dist_c (m : ℕ) : r ^ 2 ≤ ‖c - pt B m‖ := by
  have h1 : pt B m = f c (pt B (m + p - 1)) := by
    rw [← pt_step, ← pt_add_p B m]; congr 1; have := F.hp; omega
  rw [h1, Quad.f_eq, show c - (pt B (m + p - 1) ^ 2 + c) = -pt B (m + p - 1) ^ 2 by ring, norm_neg, norm_pow]
  exact pow_le_pow_left₀ F.r_pos.le (F.r_le _) 2

/-- If an iterate `f^l(y)`, `1 ≤ l ≤ p`, is at relative distance at least `h` from all points of the cycle, then so
is `y`, up to a constant. -/
lemma Frame.apart_back {y : ℂ} {l : ℕ} (hl : 1 ≤ l) (hlp : l ≤ p) {h : ℝ}
    (hy : ∀ m, h * sp B m ≤ ‖(f c)^[l] y - pt B m‖) (m : ℕ) : min ρ₀ (h / C) * sp B m ≤ ‖y - pt B m‖ := by
  by_contra hcon
  push Not at hcon
  have hs := F.sp_pos m
  have hs' := F.sp_pos (m + l)
  have h1 : y ∈ ball (pt B m) (ρ₀ * sp B m) := by
    rw [mem_ball_iff_norm]; exact hcon.trans_le (by gcongr; exact min_le_left _ _)
  have h2 := (F.tr.bound m l hl hlp y h1).2.2
  have h3 : ‖y - pt B m‖ / sp B m < h / C := by
    rw [div_lt_iff₀ hs]; exact hcon.trans_le (by gcongr; exact min_le_right _ _)
  have h4 : C * (‖y - pt B m‖ / sp B m) < h := by
    calc _ < C * (h / C) := by gcongr; exact F.C_pos
      _ = h := mul_div_cancel₀ _ F.C_pos.ne'
  have h5 := (div_le_iff₀ hs').1 (h2.trans h4.le)
  have h6 := hy (m + l)
  have h7 := (le_div_iff₀ hs').2 h6
  linarith

/-- A point outside `B` whose image `f^l(y)` belongs to `B`, `l ≤ p`, keeps its distance from `B`. -/
lemma Frame.apart_of_hit {y : ℂ} (hy : y ∉ pts B) {l : ℕ} (hl : 1 ≤ l) (hlp : l ≤ p) (h : (f c)^[l] y ∈ pts B)
    (m : ℕ) : min ρ₀ C⁻¹ * sp B m ≤ ‖y - pt B m‖ := by
  by_contra hcon
  push Not at hcon
  have hs := F.sp_pos m
  have hs' := F.sp_pos (m + l)
  have h1 : y ∈ ball (pt B m) (ρ₀ * sp B m) := by
    rw [mem_ball_iff_norm]; exact hcon.trans_le (by gcongr; exact min_le_left _ _)
  have h2 := (F.tr.bound m l hl hlp y h1).2.2
  have h3 : ‖y - pt B m‖ / sp B m < C⁻¹ := by
    rw [div_lt_iff₀ hs]; exact hcon.trans_le (by gcongr; exact min_le_right _ _)
  have h4 : ‖(f c)^[l] y - pt B (m + l)‖ < sp B (m + l) := by
    have : ‖(f c)^[l] y - pt B (m + l)‖ / sp B (m + l) < 1 := by
      calc _ ≤ _ := h2
        _ < C * C⁻¹ := by gcongr; exact F.C_pos
        _ = 1 := mul_inv_cancel₀ F.C_pos.ne'
    rwa [div_lt_one hs'] at this
  have h5 : (f c)^[l] y = pt B (m + l) := by
    by_contra hne
    exact absurd (sp_le h hne) (not_le.2 h4)
  have h6 := F.tr.inj m l hl hlp h1 (mem_ball_self (mul_pos F.hρ hs)) (by rw [h5, iter_pt])
  exact hy (h6 ▸ pt_mem B m)

open Classical in
/-- **Step 1: preimages of `B` near `0`.** -/
theorem Frame.step1 {ε' C' k α : ℝ} (hF : FirstAt T B (min ρ₀ C⁻¹) ε') (hS : Seen T (1 - ε') C' k)
    (hC' : 1 ≤ C') (hα : 0 < α) (hα1 : α < 1) (hαk : C' * α ^ 2 < k) {x : ℂ} (hx : ‖x‖ < α * r) :
    ∀ l ≤ p, (f c)^[l] x ∉ pts B := by
  intro l hl hlB
  have hex : ∃ l, (f c)^[l] x ∈ pts B := ⟨l, hlB⟩
  set l₁ := Nat.find hex
  have h1 : (f c)^[l₁] x ∈ pts B := Nat.find_spec hex
  have h2 : ∀ k < l₁, (f c)^[k] x ∉ pts B := fun k hk => Nat.find_min hex hk
  have h3 : l₁ ≤ p := (Nat.find_min' hex hlB).trans hl
  have hr := F.r_pos
  have hxr : ‖x‖ < r := hx.trans (by nlinarith)
  have h4 : l₁ ≠ 0 := fun h0 => by
    rw [h0] at h1
    obtain ⟨m, -, hm⟩ := exists_pt B h1
    have := F.r_le m
    rw [hm] at this; exact absurd hxr (not_lt.2 this)
  have hfx : ‖f c x - c‖ = ‖x‖ ^ 2 := by rw [Quad.f_eq, add_sub_cancel_right, norm_pow]
  have h5 : l₁ ≠ 1 := fun h0 => by
    rw [h0] at h1
    obtain ⟨m, -, hm⟩ := exists_pt B h1
    have := F.dist_c m
    rw [hm, Function.iterate_one, norm_sub_rev, hfx] at this
    nlinarith [norm_nonneg x]
  set Tx : Finset ℂ := (Finset.range l₁).image fun k => (f c)^[k] x
  set Y := bfin B ∪ Tx
  have hTx : ∀ y ∈ Tx, ∃ k < l₁, (f c)^[k] x = y := fun y hy => by simpa [Tx] using hy
  have hYT : ∀ y ∈ Y, y ∉ pts B → y ∈ Tx := fun y hy hyB =>
    (Finset.mem_union.1 hy).resolve_left fun h => hyB ((mem_bfin B).1 h)
  have hadd : Adds B Y c := by
    refine ⟨Finset.subset_union_left, ?_, fun y hy => Or.inr ?_, Or.inl rfl⟩
    · refine (Finset.card_union_le _ _).trans ?_
      have : Tx.card ≤ l₁ := Finset.card_image_le.trans (Finset.card_range _).le
      rw [card_bfin]; omega
    · by_cases hyB : y ∈ pts B
      · exact Finset.mem_union_left _ ((mem_bfin B).2 (iter_mem hyB 1))
      · obtain ⟨k, hk, rfl⟩ := hTx y (hYT y hy hyB)
        rw [← Function.iterate_succ_apply' (f c)]
        rcases (Nat.succ_le_of_lt hk).lt_or_eq with h | h
        · exact Finset.mem_union_right _ (Finset.mem_image.2 ⟨k + 1, Finset.mem_range.2 h, rfl⟩)
        · rw [h]; exact Finset.mem_union_left _ ((mem_bfin B).2 h1)
  have hap : Apart B Y (min ρ₀ C⁻¹) := ⟨0, fun y hy hyB => by
    obtain ⟨k, hk, rfl⟩ := hTx y (hYT y hy hyB)
    refine F.apart_of_hit hyB (l := l₁ - k) (by omega) (by omega) ?_ 0
    rw [← Function.iterate_add_apply, Nat.sub_add_cancel hk.le]; exact h1⟩
  obtain ⟨hcY, m, t, ht, htc⟩ := hF Y c hadd hap
  have hYc : 2 ≤ Y.card := F.hp.trans ((card_bfin B).symm.le.trans (Finset.card_le_card hadd.sub))
  have hbY : pt B m ∈ Y := hadd.sub ((mem_bfin B).2 (pt_mem B m))
  obtain ⟨h6, h7⟩ := hS Y _ hYc hbY t ht
  rw [htc] at h6 h7
  have hfxT : f c x ∈ Y := Finset.mem_union_right _ (Finset.mem_image.2 ⟨1, Finset.mem_range.2 (by omega), rfl⟩)
  have hfxm : f c x ≠ pt B m := fun h => h2 1 (by omega) (by rw [Function.iterate_one, h]; exact pt_mem B m)
  have h8 := h7 _ hfxT hfxm
  have h9 := esp_le hfxT hfxm
  have h10 := F.dist_c m
  rw [norm_sub_rev c, hfx] at h8
  have hk0 : 0 < k := lt_of_le_of_lt (by positivity) hαk
  have h11 : ‖x‖ ^ 2 ≤ α ^ 2 * r ^ 2 := by rw [← mul_pow]; gcongr
  have h12 : r ^ 2 ≤ C' * ‖pt B m - f c x‖ := h10.trans (h6.trans (by gcongr))
  have h13 : k * r ^ 2 ≤ C' * α ^ 2 * r ^ 2 := by
    calc k * r ^ 2 ≤ k * (C' * ‖pt B m - f c x‖) := by gcongr
      _ = C' * (k * ‖pt B m - f c x‖) := by ring
      _ ≤ C' * (α ^ 2 * r ^ 2) := mul_le_mul_of_nonneg_left (h8.trans h11) (by linarith)
      _ = _ := by ring
  have := le_of_mul_le_mul_right h13 (by positivity)
  linarith

/-- The critical orbit `z_l = f^l(0)`. -/
lemma Frame.zero_apart (m : ℕ) : (1 + K)⁻¹ * sp B m ≤ ‖0 - pt B m‖ := by
  rw [zero_sub, norm_neg, inv_mul_le_iff₀ (by linarith [F.hK])]
  exact sp_le_norm (by linarith [F.hK]) F.ratio m

/-- Fewer than `p` points leave some point of the cycle alone. -/
lemma Frame.exists_free {l : ℕ} (hl : l ≤ p) (z : ℕ → ℂ) :
    ∃ m, ∀ k, 1 ≤ k → k < l → 1 / 3 * sp B m ≤ ‖z k - pt B m‖ := by
  by_contra hcon
  push Not at hcon
  choose k hk1 hkl hk using hcon
  have hinj : InjOn k (Finset.range p : Set ℕ) := fun m hm m' hm' he => by
    by_contra hne
    have hm := Finset.mem_range.1 (Finset.mem_coe.1 hm)
    have hm' := Finset.mem_range.1 (Finset.mem_coe.1 hm')
    have h1 := sp_le (B := B) (m := m) (pt_mem B m') (pt_ne hm' hm (Ne.symm hne))
    have h2 := sp_le (B := B) (m := m') (pt_mem B m) (pt_ne hm hm' hne)
    have h3 := hk m
    have h4 := hk m'
    rw [← he] at h4
    have h5 := norm_sub_le_norm_sub_add_norm_sub (pt B m') (z (k m)) (pt B m)
    rw [norm_sub_rev (pt B m') (z (k m))] at h5
    rw [norm_sub_rev (pt B m) (pt B m')] at h2
    have := F.sp_pos m
    linarith
  have h1 := Finset.card_le_card_of_injOn (s := Finset.range p) (t := Finset.Ico 1 l) k
    (fun m _ => Finset.mem_Ico.2 ⟨hk1 m, hkl m⟩) hinj
  rw [Finset.card_range, Nat.card_Ico] at h1
  have := F.hp
  omega

open Classical in
/-- The set `Y = B ∪ {z_0, …, z_{l-1}}` with the point `v = z_l`. -/
noncomputable def Frame.Yl (_ : Frame B K ρ₀ C r) (l : ℕ) : Finset ℂ :=
  bfin B ∪ (Finset.range l).image fun k => (f c)^[k] 0

lemma Frame.mem_Yl {l : ℕ} {y : ℂ} : y ∈ F.Yl l ↔ y ∈ pts B ∨ ∃ k < l, (f c)^[k] 0 = y := by
  classical
  simp [Frame.Yl, mem_bfin]

lemma Frame.adds {l : ℕ} (hl : 1 ≤ l) (hlp : l ≤ p) : Adds B (F.Yl l) ((f c)^[l] 0) := by
  classical
  have hstep : ∀ k < l, (f c)^[k + 1] 0 = (f c)^[l] 0 ∨ (f c)^[k + 1] 0 ∈ F.Yl l := fun k hk => by
    rcases (Nat.succ_le_of_lt hk).lt_or_eq with h | h
    · exact Or.inr (F.mem_Yl.2 (Or.inr ⟨k + 1, h, rfl⟩))
    · exact Or.inl (by rw [← h])
  refine ⟨fun y hy => F.mem_Yl.2 (Or.inl ((mem_bfin B).1 hy)), ?_, fun y hy => ?_, ?_⟩
  · refine (Finset.card_union_le _ _).trans ?_
    have : ((Finset.range l).image fun k => (f c)^[k] 0).card ≤ l := Finset.card_image_le.trans (Finset.card_range _).le
    rw [card_bfin]; omega
  · rcases F.mem_Yl.1 hy with h | ⟨k, hk, rfl⟩
    · exact Or.inr (F.mem_Yl.2 (Or.inl (iter_mem h 1)))
    · rw [← Function.iterate_succ_apply' (f c)]; exact hstep k hk
  · have := hstep 0 (by omega)
    have h0 : (f c)^[0 + 1] 0 = c := by simp [Quad.f_eq]
    rwa [h0] at this

/-- **Step 2: no early repetition.** -/
theorem Frame.step2 {ε' : ℝ} (hF : FirstAt T B (min (1 / 3) (1 + K)⁻¹) ε')
    {l : ℕ} (hl : 1 ≤ l) (hlp : l ≤ p) {k : ℕ} (hk : k < l) : (f c)^[l] 0 ≠ (f c)^[k] 0 := by
  obtain ⟨m, hm⟩ := F.exists_free hlp fun k => (f c)^[k] 0
  have hap : Apart B (F.Yl l) (min (1 / 3) (1 + K)⁻¹) := ⟨m, fun y hy hyB => by
    obtain ⟨k, hk, rfl⟩ := (F.mem_Yl.1 hy).resolve_left hyB
    have hs := F.sp_pos m
    rcases Nat.eq_zero_or_pos k with rfl | hk0
    · exact (mul_le_mul_of_nonneg_right (min_le_right _ _) hs.le).trans (F.zero_apart m)
    · exact (mul_le_mul_of_nonneg_right (min_le_left _ _) hs.le).trans (hm k hk0 hk)⟩
  exact fun h => (hF _ _ (F.adds hl hlp) hap).1 (F.mem_Yl.2 (Or.inr ⟨k, hk, h.symm⟩))

/-- `Π_l = (f^{l-1})'(c)`, so that `f^l(z) = z_l + Π_l z² + O(z⁴)`. -/
noncomputable def Pil (c : ℂ) (l : ℕ) : ℂ := ∏ i ∈ Finset.range (l - 1), 2 * (f c)^[i + 1] 0

omit [NeZero p] F in
lemma Pil_eq (c : ℂ) (l : ℕ) : HasDerivAt (f c)^[l - 1] (Pil c l) c := by
  have h := Quad.hasDerivAt_iterate c c (l - 1)
  have h0 : ∀ i, (f c)^[i] c = (f c)^[i + 1] 0 := fun i => by
    rw [Function.iterate_succ_apply]; congr 1; simp [Quad.f_eq]
  simp_rw [h0] at h
  exact h

open Classical in
/-- **Step 3: separation gives the scales.** If `z_l` keeps the relative distance `h₁` from the cycle, it has a
definite distance from the earlier points of the critical orbit, and `|Π_l| r²` is at least a constant times the
distance from `z_l` to `B`. The constants are `h₂` and `c'`. -/
theorem Frame.step3 (N : CuspLemmas T) {ε' C' k h₁ : ℝ} (hh₁ : 0 < h₁)
    (hF : FirstAt T B (min (min ρ₀ (h₁ / C)) (1 + K)⁻¹) ε') (hF2 : FirstAt T B (min (1 / 3) (1 + K)⁻¹) ε')
    (hS : Seen T (1 - ε') C' k) (hC' : 1 ≤ C') (hk : 0 < k)
    {C₀ C₁ : ℝ} (hC₀ : 1 ≤ C₀) (_hC₁ : 0 ≤ C₁)
    (h21 : ∀ E e, 2 ≤ E.card → e ∈ E → esp E e ≤ T.R E e ∧ T.R E e ≤ C₀ * esp E e)
    (h22 : ∀ (E : Finset ℂ) (v e' : ℂ), 2 ≤ E.card → v ∉ E → e' ∈ E → (∀ e ∈ E, ‖v - e'‖ ≤ ‖v - e‖) →
      ∑ e ∈ E.erase e', T.cost E (insert v E) e ≤ C₁ ∧
      T.cost E (insert v E) e' ≤ max 0 (Real.log (esp E e' / ‖v - e'‖)) + C₁)
    {l : ℕ} (hl : 1 ≤ l) (hlp : l ≤ p) (hz : ∀ m, h₁ * sp B m ≤ ‖(f c)^[l] 0 - pt B m‖) :
    (∀ i < l, ∃ m, k * (min (min ρ₀ (h₁ / C)) (1 + K)⁻¹ * sp B m) ≤ ‖(f c)^[l] 0 - (f c)^[i] 0‖) ∧
    ∀ D, (∀ m, D ≤ ‖(f c)^[l] 0 - pt B m‖) →
      min k h₁ / C' / (C₀ ^ 2 * Real.exp (Real.log (2 * C' / min k h₁) + 2 * C₁)) * D ≤ ‖Pil c l‖ * r ^ 2 := by
  set z : ℕ → ℂ := fun i => (f c)^[i] 0 with hzdef
  set ε := min (min ρ₀ (h₁ / C)) (1 + K)⁻¹
  set Y := F.Yl l
  have hK := F.hK
  have hε : 0 < ε := lt_min (lt_min F.hρ (div_pos hh₁ F.C_pos)) (by positivity)
  have hε1 : ε ≤ 1 := (min_le_left _ _).trans ((min_le_left _ _).trans (by linarith [F.hρ3]))
  -- all points of `Y` outside `B` keep their distance
  have hfar : ∀ i < l, ∀ m, ε * sp B m ≤ ‖z i - pt B m‖ := fun i hi m => by
    have hs := (F.sp_pos m).le
    rcases Nat.eq_zero_or_pos i with rfl | hi0
    · exact (mul_le_mul_of_nonneg_right (min_le_right _ _) hs).trans (F.zero_apart m)
    · refine (mul_le_mul_of_nonneg_right (min_le_left _ _) hs).trans
        (F.apart_back (l := l - i) (by omega) (by omega) (fun m => ?_) m)
      simp only [z]
      rw [← Function.iterate_add_apply, Nat.sub_add_cancel hi.le]; exact hz m
  have hadd := F.adds hl hlp
  have hap : Apart B Y ε := ⟨0, fun y hy hyB => by
    obtain ⟨i, hi, rfl⟩ := (F.mem_Yl.1 hy).resolve_left hyB
    exact hfar i hi 0⟩
  obtain ⟨hzY, m, t, ht, htz⟩ := hF Y _ hadd hap
  have hY2 : 2 ≤ Y.card := F.hp.trans ((card_bfin B).symm.le.trans (Finset.card_le_card hadd.sub))
  have hbY : pt B m ∈ Y := F.mem_Yl.2 (Or.inl (pt_mem B m))
  obtain ⟨h6, h7⟩ := hS Y _ hY2 hbY t ht
  rw [htz] at h6 h7
  -- the spacing `s'` of `b_m` in `Y`
  set s' := esp Y (pt B m)
  have hs'pos : 0 < s' := esp_pos hY2
  have hs'1 : ε * sp B m ≤ s' := le_esp hY2 fun y hy hyb => by
    rw [norm_sub_rev]
    by_cases hyB : y ∈ pts B
    · exact (mul_le_of_le_one_left (F.sp_pos m).le hε1).trans (sp_le hyB hyb)
    · obtain ⟨i, hi, rfl⟩ := (F.mem_Yl.1 hy).resolve_left hyB
      exact hfar i hi m
  have hs'2 : s' ≤ sp B m := by
    obtain ⟨w, hw, hwb⟩ := exists_other (B := B) F.hp m
    refine (le_infDist (show (pts B \ {pt B m}).Nonempty from ⟨w, hw, hwb⟩)).2 fun w hw => ?_
    rw [dist_eq_norm]; exact esp_le (F.mem_Yl.2 (Or.inl hw.1)) hw.2
  set κ := min k h₁
  have hκ : 0 < κ := lt_min hk hh₁
  have hzdist : ∀ y ∈ Y, κ * s' ≤ ‖z l - y‖ := fun y hy => by
    by_cases hyb : y = pt B m
    · rw [hyb]
      calc κ * s' ≤ h₁ * sp B m := by gcongr; exact min_le_right _ _
        _ ≤ _ := hz m
    · calc κ * s' ≤ k * ‖pt B m - y‖ := by gcongr; exacts [min_le_left _ _, esp_le hy hyb]
        _ ≤ _ := h7 y hy hyb
  refine ⟨fun i hi => ⟨m, ?_⟩, fun D hD => ?_⟩
  · have hib : z i ≠ pt B m := fun h => by
      have := hfar i hi m
      rw [h, sub_self, norm_zero] at this
      exact absurd this (not_le.2 (mul_pos hε (F.sp_pos m)))
    have h8 := h7 (z i) (F.mem_Yl.2 (Or.inr ⟨i, hi, rfl⟩)) hib
    refine le_trans ?_ h8
    rw [norm_sub_rev]; gcongr; exact hfar i hi m
  -- the covering argument
  set E' := insert (z l) Y with hE'
  have hYE' : Y ⊆ E' := Finset.subset_insert _ _
  have hE'2 : 2 ≤ E'.card := hY2.trans (Finset.card_le_card hYE')
  have hcE' : c ∈ E' := by
    rcases hadd.crit with h | h
    · rw [h]; exact Finset.mem_insert_self _ _
    · exact hYE' h
  have hpre : Y ⊆ preim c E' := fun y hy => mem_preim.2 (by
    rcases hadd.inv y hy with h | h
    · rw [h]; exact Finset.mem_insert_self _ _
    · exact hYE' h)
  have hzi : ∀ i < l, z i ∈ Y := fun i hi => F.mem_Yl.2 (Or.inr ⟨i, hi, rfl⟩)
  have hzE : ∀ i ≤ l, z i ∈ E' := fun i hi => by
    rcases hi.lt_or_eq with h | h
    · exact hYE' (hzi i h)
    · rw [h]; exact Finset.mem_insert_self _ _
  have hz0 : z 0 = 0 := rfl
  have hzs : ∀ i, z (i + 1) = f c (z i) := fun i => Function.iterate_succ_apply' _ _ _
  have hz1 : z 1 = c := by rw [show (1 : ℕ) = 0 + 1 from rfl, hzs, hz0, Quad.f_eq]; ring
  have hstep2 : ∀ i ≤ l, ∀ k < i, z i ≠ z k := fun i hi k hk =>
    F.step2 hF2 (l := i) (by omega) (hi.trans hlp) hk
  -- `V_{i+1} ≤ U_0² ∏ |2 z_i| exp(costs)`
  have hind : ∀ i, i + 1 ≤ l → T.R E' (z (i + 1)) ≤ T.R Y 0 ^ 2 * (∏ q ∈ Finset.range i, ‖2 * z (q + 1)‖) *
      Real.exp (∑ q ∈ Finset.range i, T.cost Y E' (z (q + 1))) := fun i => by
    induction i with
    | zero =>
      intro h
      rw [Finset.range_zero, Finset.prod_empty, Finset.sum_empty, Real.exp_zero, mul_one, mul_one, zero_add, hz1,
        ← N.cover_zero c E' hE'2 hcE']
      have h1 : T.R (preim c E') 0 ≤ T.R Y 0 := CuspTheory.R_mono hY2 (hzi 0 (by omega)) hpre
      have h2 : 0 ≤ T.R (preim c E') 0 := norm_nonneg _
      gcongr
    | succ i ih =>
      intro h
      have h1 := ih (by omega)
      have h2 : z (i + 1) ≠ 0 := hstep2 (i + 1) (by omega) 0 (by omega)
      have h3 := N.cover c E' hE'2 hcE' (z (i + 1)) h2 (by rw [← hzs]; exact hzE _ h)
      rw [← hzs] at h3
      have h4 : T.R (preim c E') (z (i + 1)) ≤ T.R Y (z (i + 1)) := CuspTheory.R_mono hY2 (hzi _ (by omega)) hpre
      rw [CuspTheory.R_eq_cost hY2 (hzi _ (by omega)) hYE'] at h4
      rw [← h3, Finset.prod_range_succ, Finset.sum_range_succ, Real.exp_add]
      calc ‖2 * z (i + 1)‖ * T.R (preim c E') (z (i + 1))
          ≤ ‖2 * z (i + 1)‖ * (T.R E' (z (i + 1)) * Real.exp (T.cost Y E' (z (i + 1)))) := by gcongr
        _ ≤ ‖2 * z (i + 1)‖ * ((T.R Y 0 ^ 2 * (∏ q ∈ Finset.range i, ‖2 * z (q + 1)‖) *
              Real.exp (∑ q ∈ Finset.range i, T.cost Y E' (z (q + 1)))) * Real.exp (T.cost Y E' (z (i + 1)))) := by
            gcongr
        _ = _ := by ring
  have hfin := hind (l - 1) (by omega)
  rw [Nat.sub_add_cancel hl] at hfin
  have hPi : ∏ q ∈ Finset.range (l - 1), ‖2 * z (q + 1)‖ = ‖Pil c l‖ := by rw [Pil, norm_prod]
  rw [hPi] at hfin
  -- the costs are bounded
  obtain ⟨e', he', hmin⟩ := Finset.exists_min_image Y (fun e => ‖z l - e‖) ⟨_, hbY⟩
  have hcost0 : ∀ e ∈ Y, 0 ≤ T.cost Y E' e := fun e he => CuspTheory.cost_nonneg hY2 he hYE'
  obtain ⟨h8, h9⟩ := h22 Y (z l) e' hY2 hzY he' hmin
  have hsum : ∑ q ∈ Finset.range (l - 1), T.cost Y E' (z (q + 1)) ≤ ∑ e ∈ Y, T.cost Y E' e := by
    have hinj : InjOn (fun q => z (q + 1)) (Finset.range (l - 1) : Set ℕ) := fun a ha b hb hab => by
      have ha := Finset.mem_range.1 (Finset.mem_coe.1 ha)
      have hb := Finset.mem_range.1 (Finset.mem_coe.1 hb)
      by_contra hne
      rcases Nat.lt_or_gt_of_ne hne with h | h
      · exact hstep2 (b + 1) (by omega) (a + 1) (by omega) hab.symm
      · exact hstep2 (a + 1) (by omega) (b + 1) (by omega) hab
    rw [← Finset.sum_image (f := fun e => T.cost Y E' e) hinj]
    refine Finset.sum_le_sum_of_subset_of_nonneg (fun e he => ?_) fun e he _ => hcost0 e he
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 he
    exact hzi _ (by have := Finset.mem_range.1 hq; omega)
  have hpos : 0 < ‖z l - e'‖ := lt_of_lt_of_le (by positivity) (hzdist e' he')
  have hesp : esp Y e' ≤ 2 * C' * s' := by
    by_cases he : e' = pt B m
    · rw [he]; nlinarith
    · refine (esp_le hbY (Ne.symm he)).trans ?_
      have h10 := norm_sub_le_norm_sub_add_norm_sub e' (z l) (pt B m)
      rw [norm_sub_rev e' (z l)] at h10
      have := hmin _ hbY
      linarith
  have hlog : max 0 (Real.log (esp Y e' / ‖z l - e'‖)) ≤ Real.log (2 * C' / κ) := by
    have hκ1 : κ ≤ 2 * C' := by
      -- `k ≤ C'` follows from comparing the two bounds at a point of `Y`
      obtain ⟨y, hy, hyb⟩ := exists_ne_of_card hY2 (pt B m)
      have h10 := hzdist _ hbY
      have := h10.trans h6
      have := le_of_mul_le_mul_right this hs'pos
      linarith
    have h11 : 1 ≤ 2 * C' / κ := (one_le_div hκ).2 hκ1
    refine max_le (Real.log_nonneg h11) (Real.log_le_log (div_pos (esp_pos hY2) hpos) ?_)
    rw [div_le_div_iff₀ hpos hκ]
    calc esp Y e' * κ ≤ 2 * C' * s' * κ := by gcongr
      _ = 2 * C' * (κ * s') := by ring
      _ ≤ 2 * C' * ‖z l - e'‖ := by gcongr; exact hzdist e' he'
  have hS2 : ∑ q ∈ Finset.range (l - 1), T.cost Y E' (z (q + 1)) ≤ Real.log (2 * C' / κ) + 2 * C₁ := by
    refine hsum.trans ?_
    rw [← Finset.sum_erase_add _ _ he']
    linarith
  have hU0 : T.R Y 0 ≤ C₀ * r := by
    refine (h21 Y 0 hY2 (hzi 0 (by omega))).2.trans ?_
    obtain ⟨m', hm'⟩ := F.r_eq
    have h10 : pt B m' ≠ 0 := fun h => by rw [h, norm_zero] at hm'; exact F.r_pos.ne hm'
    have := esp_le (E := Y) (e := 0) (F.mem_Yl.2 (Or.inl (pt_mem B m'))) h10
    rw [zero_sub, norm_neg, hm'] at this
    gcongr
  have hVl : κ * s' ≤ T.R E' (z l) := by
    refine le_trans ?_ (h21 E' (z l) hE'2 (hzE l le_rfl)).1
    refine le_esp hE'2 fun y hy hyz => hzdist y ((Finset.mem_insert.1 hy).resolve_left hyz)
  have hDs : D ≤ C' * s' := (hD m).trans h6
  set M := Real.exp (Real.log (2 * C' / κ) + 2 * C₁)
  have hM : 0 < M := Real.exp_pos _
  have hU00 : 0 ≤ T.R Y 0 := norm_nonneg _
  have h12 : κ * s' ≤ (C₀ * r) ^ 2 * ‖Pil c l‖ * M := by
    refine hVl.trans (hfin.trans ?_)
    gcongr
    exact Real.exp_le_exp.2 hS2
  have h13 : κ / C' * D ≤ κ * s' := by
    rw [div_mul_eq_mul_div, div_le_iff₀ (by linarith)]
    calc κ * D ≤ κ * (C' * s') := by gcongr
      _ = _ := by ring
  rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
  calc _ ≤ _ := h13.trans h12
    _ = _ := by ring

end one

end MLC.Ident
