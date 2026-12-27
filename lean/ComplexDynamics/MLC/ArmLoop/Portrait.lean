/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Sectors

@[expose] public section

/-! # ArmLoop, Portrait

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartO

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center MLC.LoopLength

/-- `φ` is a periodic angle, `φ ≠ 0` mod `1` -/
def Per (φ : ℝ) : Prop := (∃ q : ℕ, 0 < q ∧ ∃ m : ℤ, (2 ^ q - 1) * φ = m) ∧ ∀ m : ℤ, φ ≠ m

lemma per_right (φ : ℝ) {ε : ℝ} (hε : 0 < ε) : ∃ φ' ∈ Ioo φ (φ + ε), Per φ' := by
  set δ := min ε (⌊φ⌋ + 1 - φ) with hδ
  have hδ0 : 0 < δ := lt_min hε (by linarith [Int.lt_floor_add_one φ])
  obtain ⟨q, hq⟩ := pow_unbounded_of_one_lt (1 / δ + 2) (one_lt_two (α := ℝ))
  have hN : 0 < (2 : ℝ) ^ q - 1 := by have : 0 < 1 / δ := by positivity
                                      linarith
  have hNδ : 1 < ((2 : ℝ) ^ q - 1) * δ := by
    have h1 : 1 / δ < 2 ^ q - 1 := by linarith
    rwa [div_lt_iff₀ hδ0] at h1
  have hq0 : 0 < q := Nat.pos_of_ne_zero fun h => by rw [h] at hN; norm_num at hN
  set N := (2 : ℝ) ^ q - 1 with hNd
  have h1 := Int.lt_floor_add_one (N * φ)
  have h2 := Int.floor_le (N * φ)
  have h3 : φ < (⌊N * φ⌋ + 1) / N := by rw [lt_div_iff₀ hN]; linarith
  have h4 : (⌊N * φ⌋ + 1) / N < φ + δ := by rw [div_lt_iff₀ hN]; nlinarith
  refine ⟨(⌊N * φ⌋ + 1) / N, ⟨h3, h4.trans_le (by gcongr; exact min_le_left _ _)⟩, ⟨q, hq0, ⌊N * φ⌋ + 1, ?_⟩, fun m hm => ?_⟩
  · rw [mul_div_cancel₀ _ hN.ne']; push_cast; ring
  · rw [hm] at h3 h4
    have h5 : δ ≤ ⌊φ⌋ + 1 - φ := min_le_right _ _
    have h6 : (m : ℝ) < ⌊φ⌋ + 1 := by linarith
    have h7 : m < ⌊φ⌋ + 1 := by exact_mod_cast h6
    exact absurd (Int.lt_add_one_iff.1 h7) (not_le.2 (Int.floor_lt.2 h3))

lemma Per.neg {φ : ℝ} (h : Per φ) : Per (-φ) := by
  obtain ⟨⟨q, hq, m, hm⟩, h2⟩ := h
  exact ⟨⟨q, hq, -m, by push_cast; linarith⟩, fun m hm => h2 (-m) (by push_cast; linarith)⟩

lemma per_left (φ : ℝ) {ε : ℝ} (hε : 0 < ε) : ∃ φ' ∈ Ioo (φ - ε) φ, Per φ' := by
  obtain ⟨x, hx, h⟩ := per_right (-φ) hε
  exact ⟨-x, ⟨by linarith [hx.2], by linarith [hx.1]⟩, h.neg⟩

/-- the representative in `(-1/2, 1/2)` -/
lemma Per.repr {φ : ℝ} (h : Per φ) : ∃ φ' ∈ Ioo (-(1 / 2) : ℝ) (1 / 2), Per φ' ∧ ex φ' = ex φ := by
  obtain ⟨⟨q, hq, m, hm⟩, h2⟩ := h
  have h3 := abs_sub_round φ
  have hne : ∀ x : ℝ, (∃ m : ℤ, x = φ + m) → 2 * x ≠ 1 ∧ 2 * x ≠ -1 := by
    rintro x ⟨l, hl⟩
    obtain ⟨r, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hq.ne'
    have hx : 2 * x * (2 ^ (r + 1) - 1) = ((2 * (m + l * (2 ^ (r + 1) - 1)) : ℤ) : ℝ) := by
      simp only [Nat.succ_eq_add_one, pow_succ] at hm ⊢
      push_cast; rw [hl]; linear_combination 2 * hm
    constructor <;> intro h <;> rw [h] at hx
    · have h4 : (1 * (2 ^ (r + 1) - 1) : ℤ) = 2 * (m + l * (2 ^ (r + 1) - 1)) := by exact_mod_cast hx
      rw [pow_succ] at h4; omega
    · have h4 : (-1 * (2 ^ (r + 1) - 1) : ℤ) = 2 * (m + l * (2 ^ (r + 1) - 1)) := by exact_mod_cast hx
      rw [pow_succ] at h4; omega
  have h5 := hne (φ - round φ) ⟨-round φ, by push_cast; ring⟩
  rw [abs_le] at h3
  refine ⟨φ - round φ, ⟨lt_of_le_of_ne h3.1 fun h => h5.2 (by linarith), lt_of_le_of_ne h3.2 fun h => h5.1 (by linarith)⟩,
    ⟨⟨q, hq, m - round φ * (2 ^ q - 1), by push_cast; linear_combination hm⟩, fun l hl => h2 (l + round φ) (by push_cast; linarith)⟩,
    ex_eq.2 ⟨-round φ, by push_cast; ring⟩⟩

namespace Rays
variable {C p : ℝ} {G : Rays C p}

lemma exists_Y (G : Rays C p) (hU : Uniformization) (m : ℕ) : ∃ P, Univ (G.Wm m)ᶜ P := by
  have hw : G.w 0 ∈ G.Wm m := G.W_sub m ⟨0, rfl⟩
  obtain ⟨q, hq⟩ := hU.chart _ (G.Wm_finite m) (G.Wm_nontrivial m) _ hw
  obtain ⟨v, hv⟩ := (isPathConnected_compl (G.Wm_finite m)).nonempty
  obtain ⟨P, hP, -⟩ := hq.exists_univ (isPathConnected_compl (G.Wm_finite m)) hv
  exact ⟨P, hP⟩

/-- the ends do not depend on the representative of the external angle -/
lemma IsEnd.shift {φ ϑ ϑ' s : ℝ} {u : ℂ} (h : G.IsEnd φ ϑ s u) (he : ex ϑ' = ex ϑ) : G.IsEnd φ ϑ' s u := by
  obtain ⟨m, hm⟩ := ex_eq.1 he
  obtain ⟨B, h1, h2, h3, h4, h5⟩ := h
  have hs : ∀ y ∈ Hr, y - 2 * π * m * I ∈ Hr := fun y hy => by
    have : (y - 2 * π * m * I).re = y.re := by
      rw [show (2 * π * m * I : ℂ) = ((2 * π * m : ℝ) : ℂ) * I by push_cast; ring, sub_re, mul_I_re, ofReal_im]; ring
    rw [Hr, mem_ofPred_eq, this]; exact hy
  refine ⟨fun y => B (y - 2 * π * m * I), h1.comp (by fun_prop) hs, fun y hy => h2 _ (hs y hy), fun y hy => ?_, ?_, ?_⟩
  · rw [h3 _ (hs y hy), exp_sub, show (2 * π * m * I : ℂ) = m * (2 * π * I) by ring, exp_int_mul_two_pi_mul_I, div_one]
  · rw [← h4, hm]; push_cast; ring_nf
  · rw [h5, hm]; congr 1; push_cast; ring

lemma ψ_ex_tendsto {ι : Type*} {l : Filter ι} {ϑs : ι → ℝ} {ϑ : ℝ} (h : Tendsto ϑs l (𝓝 ϑ)) :
    Tendsto (fun j => G.ψ (ex (ϑs j))) l (𝓝 (G.ψ (ex ϑ))) :=
  (G.ψ_cont _ (show ex ϑ ∈ {z : ℂ | 1 ≤ ‖z‖} from (norm_ex _).ge)).tendsto.comp
    (tendsto_nhdsWithin_iff.2 ⟨(ex_cont.tendsto ϑ).comp h, Eventually.of_forall fun _ => (norm_ex _).ge⟩)

lemma β_ex_tendsto {ι : Type*} {l : Filter ι} {φs : ι → ℝ} {φ : ℝ} (i : ℤ) (h : Tendsto φs l (𝓝 φ)) :
    Tendsto (fun j => G.β i (ex (φs j))) l (𝓝 (G.β i (ex φ))) :=
  (G.β_cont i _ (show ex φ ∈ closedBall (0 : ℂ) 1 from mem_closedBall_zero_iff.2 (norm_ex _).le)).tendsto.comp
    (tendsto_nhdsWithin_iff.2 ⟨(ex_cont.tendsto φ).comp h, Eventually.of_forall fun _ => mem_closedBall_zero_iff.2 (norm_ex _).le⟩)

lemma ex_ne_one {x : ℝ} (h0 : 0 < x) (h1 : x < 1) : ex x ≠ 1 := fun h => by
  obtain ⟨l, rfl⟩ := ex_eq_one.1 h
  have h4 : 0 < l := by exact_mod_cast h0
  have h5 : l < 1 := by exact_mod_cast h1
  omega

/-- the limit of representatives in `[a, b]` of angles whose landing points tend to `α` is `a` or `b` -/
lemma limit_rep {a b : ℝ} (hc : G.Cons 1 a b) {lo hi : ℝ} (hsub : Icc lo hi ⊆ Icc a b) {ts θs ys : ℕ → ℝ} {t : ℝ}
    (ht : Tendsto ts atTop (𝓝 t)) (hy : Tendsto ys atTop (𝓝 0)) (hl : ∀ j, G.ψ (ex (ts j)) = G.β 1 (ex (ys j)))
    (hev : ∀ᶠ j in atTop, θs j ∈ Icc lo hi ∧ ex (θs j) = ex (ts j)) : ∃ θ ∈ Icc lo hi, ex θ = ex t ∧ (θ = a ∨ θ = b) := by
  obtain ⟨j₀, hj₀⟩ := eventually_atTop.1 hev
  obtain ⟨θ, hθ, τ, hτ, hlim⟩ := isCompact_Icc.tendsto_subseq (x := fun j => θs (j + j₀)) (fun j => (hj₀ _ (by omega)).1)
  have h2 : Tendsto (fun j => ex (ts (τ j + j₀))) atTop (𝓝 (ex t)) :=
    (ex_cont.tendsto t).comp (ht.comp ((tendsto_add_atTop_nat j₀).comp hτ.tendsto_atTop))
  have h3 : Tendsto (fun j => ex (θs (τ j + j₀))) atTop (𝓝 (ex θ)) := (ex_cont.tendsto θ).comp hlim
  have h4 : ex θ = ex t := tendsto_nhds_unique h3 (h2.congr fun j => ((hj₀ _ (by omega)).2).symm)
  refine ⟨θ, hθ, h4, ?_⟩
  have h8 := tendsto_nhds_unique (G.ψ_ex_tendsto ht) ((G.β_ex_tendsto 1 hy).congr fun j => (hl j).symm)
  rw [ex_zero, ← h4] at h8
  by_contra! hne
  have h9 := hsub hθ
  exact hc.no θ ⟨lt_of_le_of_ne h9.1 (Ne.symm hne.1), lt_of_le_of_ne h9.2 hne.2⟩ h8

/-- a reference ray in `S₁` -/
lemma exists_ref (hP : G.Portrait) {a b : ℝ} (hc : G.Cons 1 a b) (h1 : G.w 1 ∈ G.Sec a b) :
    ∃ θr ∈ Ioo a b, G.ψ (ex θr) = G.β 1 (ex (1 / 2)) := by
  obtain ⟨θr₀, hr₀⟩ := G.land 1 (1 / 2)
  obtain ⟨θr, hr, hr'⟩ := hc.inside hP h1 hr₀ (ex_ne_one (by norm_num) (by norm_num))
  exact ⟨θr, hr, by rw [hr']; exact hr₀⟩

lemma limit_right (hP : G.Portrait) {a b : ℝ} (hc : G.Cons 1 a b) (h1 : G.w 1 ∈ G.Sec a b) {ts ys : ℕ → ℝ} {t : ℝ}
    (ht : Tendsto ts atTop (𝓝 t)) (hy : Tendsto ys atTop (𝓝 0)) (hl : ∀ j, G.ψ (ex (ts j)) = G.β 1 (ex (ys j))) (hside : ∀ j, 0 < ys j) :
    ex t = ex a := by
  obtain ⟨θr, hr, hr₀⟩ := exists_ref hP hc h1
  have hex : ∀ j, ys j < 1 / 2 → ∃ θ ∈ Icc a θr, ex θ = ex (ts j) := fun j hj => by
    obtain ⟨θ, h2, h3⟩ := hc.inside hP h1 (hl j) (ex_ne_one (hside j) (by linarith))
    exact ⟨θ, ⟨h2.1.le, (hP.order a b hc h1 _ _ θ θr (hside j) hj (by norm_num) h2 hr (by rw [h3]; exact hl j) hr₀).le⟩, h3⟩
  choose! θs h2 h3 using hex
  obtain ⟨θ, h4, h5, h6⟩ := limit_rep hc (θs := θs) (Icc_subset_Icc_right hr.2.le) ht hy hl (by
    filter_upwards [hy.eventually_lt_const (show (0 : ℝ) < 1 / 2 by norm_num)] with j hj using ⟨h2 j hj, h3 j hj⟩)
  rcases h6 with h6 | h6
  · rw [← h5, h6]
  · exact absurd hr.2 (not_lt.2 (h6 ▸ h4.2))

lemma limit_left (hP : G.Portrait) {a b : ℝ} (hc : G.Cons 1 a b) (h1 : G.w 1 ∈ G.Sec a b) {ts ys : ℕ → ℝ} {t : ℝ}
    (ht : Tendsto ts atTop (𝓝 t)) (hy : Tendsto ys atTop (𝓝 0)) (hl : ∀ j, G.ψ (ex (ts j)) = G.β 1 (ex (ys j))) (hside : ∀ j, ys j < 0) :
    ex t = ex b := by
  obtain ⟨θr, hr, hr₀⟩ := exists_ref hP hc h1
  have hex : ∀ j, -(1 / 2) < ys j → ∃ θ ∈ Icc θr b, ex θ = ex (ts j) := fun j hj => by
    have h0 := hside j
    have hland' : G.ψ (ex (ts j)) = G.β 1 (ex (ys j + 1)) := by
      rw [hl j, ex_add, show ex 1 = 1 by simpa using ex_int 1, mul_one]
    obtain ⟨θ, h2, h3⟩ := hc.inside hP h1 hland' (ex_ne_one (by linarith) (by linarith))
    exact ⟨θ, ⟨(hP.order a b hc h1 (1 / 2) (ys j + 1) θr θ (by norm_num) (by linarith) (by linarith) hr h2 hr₀ (by rw [h3]; exact hland')).le, h2.2.le⟩, h3⟩
  choose! θs h2 h3 using hex
  obtain ⟨θ, h4, h5, h6⟩ := limit_rep hc (θs := θs) (Icc_subset_Icc_left hr.1.le) ht hy hl (by
    filter_upwards [hy.eventually_const_lt (show -(1 / 2 : ℝ) < 0 by norm_num)] with j hj using ⟨h2 j hj, h3 j hj⟩)
  rcases h6 with h6 | h6
  · exact absurd hr.1 (not_lt.2 (h6 ▸ h4.1))
  · rw [← h5, h6]

/-- **the angles of the rays that land at points `x(φ_j)`, `φ_j → φ` from one side**, [Jas26b, proof of Lemma 11.2(a)]. `2^m φ` is an integer. -/
lemma limit_angle (hP : G.Portrait) {a b : ℝ} (hc : G.Cons 1 a b) (h1 : G.w 1 ∈ G.Sec a b) {m : ℕ} {φ : ℝ} {M : ℤ} (hM : 2 ^ m * φ = M)
    {φs ϑs : ℕ → ℝ} {ϑ : ℝ} (hφ : Tendsto φs atTop (𝓝 φ)) (hϑ : Tendsto ϑs atTop (𝓝 ϑ)) (hl : ∀ j, G.ψ (ex (ϑs j)) = G.β 1 (ex (φs j))) :
    ((∀ j, φ < φs j) → ex (2 ^ (m * G.n) * ϑ) = ex a) ∧ ((∀ j, φs j < φ) → ex (2 ^ (m * G.n) * ϑ) = ex b) := by
  have hland : ∀ j, G.ψ (ex (2 ^ (m * G.n) * ϑs j)) = G.β 1 (ex (2 ^ m * (φs j - φ))) := fun j => by
    have h2 := G.ψ_iter (m * G.n) (z := ex (ϑs j)) (norm_ex _).ge
    rw [hl, G.F_iter m 1 (norm_ex _).le, ex_pow, ex_pow] at h2
    push_cast at h2
    rw [← h2, mul_sub, hM]; congr 1
    exact ex_eq.2 ⟨M, by ring⟩
  have hδ : Tendsto (fun j => 2 ^ m * (φs j - φ)) atTop (𝓝 0) := by
    have := (hφ.sub_const φ).const_mul ((2 : ℝ) ^ m); rwa [sub_self, mul_zero] at this
  have hm0 : (0 : ℝ) < 2 ^ m := by positivity
  exact ⟨fun hs => limit_right hP hc h1 (hϑ.const_mul _) hδ hland fun j => mul_pos hm0 (sub_pos.2 (hs j)),
    fun hs => limit_left hP hc h1 (hϑ.const_mul _) hδ hland fun j => mul_neg_of_pos_of_neg hm0 (sub_neg.2 (hs j))⟩

/-- `f^N` is injective near its regular points, so two rays with the same landing point and the same image coincide -/
lemma side_unique (hU : Uniformization) (N : ℕ) {ϑ ϑ' : ℝ} (h : G.ψ (ex ϑ) = G.ψ (ex ϑ')) (h' : ex (2 ^ N * ϑ) = ex (2 ^ N * ϑ')) :
    ex ϑ = ex ϑ' := by
  obtain ⟨P, hP⟩ := G.exists_Y hU N
  have hx : G.ψ (ex ϑ) ∈ (G.Wm N)ᶜ := fun hm => by
    rw [Dyn.Wm, mem_ofPred_eq, G.ψ_iter N (norm_ex _).ge] at hm
    exact G.ψ_W (by rw [norm_pow, norm_ex, one_pow]) hm
  obtain ⟨V, hVo, hxV, hVi⟩ := G.iter_inj_near N hP hx
  have hcont : ∀ θ : ℝ, G.ψ (ex θ) ∈ V → ∀ᶠ s in 𝓝[>] (0 : ℝ), G.ψ ((Real.exp s : ℂ) * ex θ) ∈ V := fun θ hθ => by
    have h1 : ContinuousOn (fun s : ℝ => G.ψ ((Real.exp s : ℂ) * ex θ)) (Ici 0) := G.ψ_cont.comp (by fun_prop) fun s hs => by
      rw [mem_ofPred_eq, norm_mul, norm_ex, mul_one, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]; exact Real.one_le_exp hs
    have h2 := (h1 0 (mem_Ici.2 le_rfl)).mono_left (nhdsWithin_mono _ Ioi_subset_Ici_self)
    refine h2 (hVo.mem_nhds ?_)
    simpa using hθ
  obtain ⟨s, h1, h2, h3⟩ := ((hcont ϑ hxV).and ((hcont ϑ' (h ▸ hxV)).and self_mem_nhdsWithin)).exists
  have hs : 1 < Real.exp s := Real.one_lt_exp_iff.2 h3
  have hn : ∀ θ : ℝ, 1 < ‖(Real.exp s : ℂ) * ex θ‖ := fun θ => by
    rw [norm_mul, norm_ex, mul_one, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]; exact hs
  have h4 := hVi h1 h2 (by
    rw [G.ψ_iter N (hn _).le, G.ψ_iter N (hn _).le, mul_pow, mul_pow, ex_pow, ex_pow]; push_cast; rw [h'])
  have h5 := G.ψ_inj (hn _) (hn _) h4
  exact mul_left_cancel₀ (by exact_mod_cast (Real.exp_pos s).ne') h5

/-- (11.1) and the distance from the lifted arm -/
def Good (G : Rays C p) (K : ℝ) (u : ℂ) : Prop :=
  dd 0 u ≤ Real.log G.D.k + K * √(Lp p) ∧ ∃ t ∈ Icc (0 : ℝ) (Real.log 2), dd u (G.A t) ≤ K * √(Lp p)

lemma dd_tendsto {ι : Type*} {l : Filter ι} {us : ι → ℂ} {u v : ℂ} (h : Tendsto us l (𝓝 u)) (hu : ‖u‖ < 1) (hv : ‖v‖ < 1) :
    Tendsto (fun i => dd v (us i)) l (𝓝 (dd v u)) := by
  have h1 : ContinuousAt (fun x => dd v x) u := by
    have h2 : ContinuousOn (fun x => dd v x) (ball 0 1) := dd_continuousOn.comp (f := fun x : ℂ => (v, x)) (by fun_prop)
      fun x hx => ⟨mem_ball1.2 hv, hx⟩
    exact h2.continuousAt (isOpen_ball.mem_nhds (mem_ball1.2 hu))
  exact h1.tendsto.comp h

lemma exists_nearest (G : Rays C p) {u : ℂ} (hu : ‖u‖ < 1) : ∃ t ∈ Icc (0 : ℝ) (Real.log 2), ∀ t' ∈ Icc (0 : ℝ) (Real.log 2),
    dd u (G.A t) ≤ dd u (G.A t') := by
  have hmr : MapsTo (fun t : ℝ => (t : ℂ)) (Icc 0 (Real.log 2)) Hr := fun t ht => real_Hr ht.1
  have hA : ContinuousOn (fun t : ℝ => G.A t) (Icc 0 (Real.log 2)) := G.A_cont.comp continuous_ofReal.continuousOn hmr
  have hd : ContinuousOn (fun x => dd u x) (ball 0 1) := dd_continuousOn.comp (f := fun x : ℂ => (u, x)) (by fun_prop)
    fun x hx => ⟨mem_ball1.2 hu, hx⟩
  have hc : ContinuousOn (fun t : ℝ => dd u (G.A t)) (Icc 0 (Real.log 2)) :=
    hd.comp hA fun t ht => mem_ball1.2 (G.A_lt (real_Hr ht.1))
  obtain ⟨t, ht, hmin⟩ := isCompact_Icc.exists_isMinOn ⟨0, ⟨le_rfl, Real.log_nonneg one_le_two⟩⟩ hc
  exact ⟨t, ht, fun t' ht' => hmin ht'⟩

lemma good_closed {ι : Type*} {l : Filter ι} [l.NeBot] {us : ι → ℂ} {u : ℂ} {K : ℝ} (h : Tendsto us l (𝓝 u)) (hu : ‖u‖ < 1)
    (hg : ∀ᶠ i in l, G.Good K (us i)) : G.Good K u := by
  refine ⟨le_of_tendsto (dd_tendsto h hu (by simp)) (hg.mono fun i hi => hi.1), ?_⟩
  obtain ⟨t, ht, hmin⟩ := G.exists_nearest hu
  refine ⟨t, ht, ?_⟩
  have h1 : Tendsto (fun i => dd u (us i) + K * √(Lp p)) l (𝓝 (dd u u + K * √(Lp p))) := (dd_tendsto h hu hu).add_const _
  rw [dd_self, zero_add] at h1
  refine ge_of_tendsto h1 ?_
  filter_upwards [hg, h.eventually (isOpen_ball.mem_nhds (mem_ball1.2 hu))] with i hi hi1
  obtain ⟨t', ht', h2⟩ := hi.2
  have h4 := dd_tri hu (mem_ball1.1 hi1) (G.A_lt (real_Hr ht'.1))
  linarith [hmin t' ht']

/-- periodic angles that tend to `φ` from the side of `σ`, with the angles of rays at their points -/
lemma exists_approx (G : Rays C p) {a b σ : ℝ} (hσ : σ = a ∨ σ = b) (φ : ℝ) : ∃ φs φr ϑs : ℕ → ℝ, Tendsto φs atTop (𝓝 φ) ∧
    ((σ = a ∧ ∀ j, φ < φs j) ∨ (σ = b ∧ ∀ j, φs j < φ)) ∧ (∀ j, φr j ∈ Ioo (-(1 / 2) : ℝ) (1 / 2) ∧ Per (φr j) ∧ ex (φr j) = ex (φs j)) ∧
      ∀ j, ϑs j ∈ Icc (0 : ℝ) 1 ∧ G.ψ (ex (ϑs j)) = G.β 1 (ex (φs j)) := by
  obtain ⟨φs, hφs, hper, hφside⟩ : ∃ φs : ℕ → ℝ, Tendsto φs atTop (𝓝 φ) ∧ (∀ j, Per (φs j)) ∧
      ((σ = a ∧ ∀ j, φ < φs j) ∨ (σ = b ∧ ∀ j, φs j < φ)) := by
    have h0 : Tendsto (fun j : ℕ => 1 / ((j : ℝ) + 1)) atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    rcases hσ with h | h
    · choose φs h2 h3 using fun j : ℕ => per_right φ (show (0 : ℝ) < 1 / ((j : ℝ) + 1) by positivity)
      refine ⟨φs, ?_, h3, Or.inl ⟨h, fun j => (h2 j).1⟩⟩
      have h4 := h0.const_add φ; rw [add_zero] at h4
      exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h4 (fun j => (h2 j).1.le) fun j => (h2 j).2.le
    · choose φs h2 h3 using fun j : ℕ => per_left φ (show (0 : ℝ) < 1 / ((j : ℝ) + 1) by positivity)
      refine ⟨φs, ?_, h3, Or.inr ⟨h, fun j => (h2 j).2⟩⟩
      have h4 := h0.const_sub φ; rw [sub_zero] at h4
      exact tendsto_of_tendsto_of_tendsto_of_le_of_le h4 tendsto_const_nhds (fun j => (h2 j).1.le) fun j => (h2 j).2.le
  choose φr hr using fun j => (hper j).repr
  have hang : ∀ j, ∃ θ ∈ Icc (0 : ℝ) 1, G.ψ (ex θ) = G.β 1 (ex (φs j)) := fun j => by
    obtain ⟨θ, h2⟩ := G.land 1 (φs j)
    refine ⟨Int.fract θ, ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩, ?_⟩
    have h3 : ex (Int.fract θ) = ex θ := ex_eq.2 ⟨-⌊θ⌋, by push_cast; exact (sub_eq_add_neg θ _)⟩
    rw [h3, h2]
  choose ϑs hϑ using hang
  exact ⟨φs, φr, ϑs, hφs, hφside, fun j => ⟨(hr j).1, (hr j).2.1, (hr j).2.2⟩, fun j => ⟨(hϑ j).1, (hϑ j).2⟩⟩

lemma ray0_Hr (θ : ℝ) : (2 * π * θ * I : ℂ) ∈ Hr := by have := ray_Hr (le_refl (0 : ℝ)) θ; simpa using this

/-- the ends of the lifted paths converge: near the limit the lifts are given by the same maps -/
lemma good_limit {K : ℝ} {φr ϑs : ℕ → ℝ} {φ' ϑ' s : ℝ} (hs : 0 ≤ s) (hφ : Tendsto φr atTop (𝓝 φ')) (hϑ : Tendsto ϑs atTop (𝓝 ϑ'))
    (hl : ∀ j, G.ψ (ex (ϑs j)) = G.β 1 (ex (φr j))) (hg : ∀ j u, G.IsEnd (φr j) (ϑs j) s u → G.Good K u) {u : ℂ} (hu : G.IsEnd φ' ϑ' s u) :
    G.Good K u := by
  obtain ⟨B, b1, b2, b3, b4, rfl⟩ := hu
  have c1 : Continuous fun θ : ℝ => (2 * π * θ * I : ℂ) := by fun_prop
  have c2 : Continuous fun θ : ℝ => (-(2 * π * θ * I) : ℂ) := by fun_prop
  have c3 : Continuous fun θ : ℝ => (s + 2 * π * θ * I : ℂ) := by fun_prop
  have hB : Tendsto (fun j => B (2 * π * ϑs j * I)) atTop (𝓝 (B (2 * π * ϑ' * I))) :=
    (b1 _ (ray0_Hr ϑ')).tendsto.comp (tendsto_nhdsWithin_iff.2 ⟨(c1.tendsto ϑ').comp hϑ, Eventually.of_forall fun j => ray0_Hr _⟩)
  have hA : Tendsto (fun j => G.A (-(2 * π * φr j * I))) atTop (𝓝 (G.A (-(2 * π * φ' * I)))) :=
    (G.A_cont _ (A_ray φ').1).tendsto.comp (tendsto_nhdsWithin_iff.2 ⟨(c2.tendsto φ').comp hφ, Eventually.of_forall fun j => (A_ray _).1⟩)
  obtain ⟨V, hVo, hxV, hVi⟩ := G.pr_univ.inj_near (b2 _ (ray0_Hr ϑ'))
  have hev : ∀ᶠ j in atTop, B (2 * π * ϑs j * I) = G.A (-(2 * π * φr j * I)) := by
    filter_upwards [hB.eventually (hVo.mem_nhds hxV), hA.eventually (hVo.mem_nhds (b4 ▸ hxV))] with j h2 h3
    refine hVi h2 h3 ?_
    rw [b3 _ (ray0_Hr _), G.A_pr (A_ray _).1, (A_ray _).2, ← hl]; rfl
  have hu : Tendsto (fun j => B (s + 2 * π * ϑs j * I)) atTop (𝓝 (B (s + 2 * π * ϑ' * I))) :=
    (b1 _ (ray_Hr hs ϑ')).tendsto.comp (tendsto_nhdsWithin_iff.2 ⟨(c3.tendsto ϑ').comp hϑ, Eventually.of_forall fun j => ray_Hr hs _⟩)
  exact good_closed hu (b2 _ (ray_Hr hs _)) (hev.mono fun j hj => hg j _ ⟨B, b1, b2, b3, hj, rfl⟩)

/-- the case `d = ∞` -/
lemma good_zero {K φ' ϑ' δ : ℝ} (hδ : 0 < δ) (hpos : ∀ s : ℝ, 0 < s → s ≤ δ → ∀ u, G.IsEnd φ' ϑ' s u → G.Good K u) {u : ℂ}
    (hu : G.IsEnd φ' ϑ' 0 u) : G.Good K u := by
  obtain ⟨B, b1, b2, b3, b4, rfl⟩ := hu
  have c : Continuous fun x : ℝ => (x + 2 * π * ϑ' * I : ℂ) := by fun_prop
  have hlim : Tendsto (fun x : ℝ => B (x + 2 * π * ϑ' * I)) (𝓝[>] 0) (𝓝 (B ((0 : ℝ) + 2 * π * ϑ' * I))) := by
    refine (b1 _ (ray_Hr le_rfl ϑ')).tendsto.comp (tendsto_nhdsWithin_iff.2 ⟨(c.tendsto 0).mono_left nhdsWithin_le_nhds, ?_⟩)
    filter_upwards [self_mem_nhdsWithin] with x hx using ray_Hr (le_of_lt hx) _
  refine good_closed hlim (b2 _ (ray_Hr le_rfl _)) ?_
  filter_upwards [Ioc_mem_nhdsGT hδ] with x hx
  exact hpos x hx.1 hx.2 _ ⟨B, b1, b2, b3, b4, rfl⟩

/-- **[Jas26b, Lemma 11.2(a)].** `φ` is dyadic (`2^m φ` an integer). The side rays `R_φ^±` are the rays that land at the point `x(φ)` of `∂D₁` with
internal angle `φ` and that `F^m`, which is conformal near `x(φ)` and maps the internal ray of angle `φ` to the arm, takes to `R^±`, whose
angles are `σ = a, b`. For each there is a representative `φ̂` of `φ`, which is `0` if `φ = 0`, such that the points `u^±(d)`, `2nL² ≤ d ≤ ∞`,
satisfy (11.1) and lie at distance at most `C √L` from the lifted arm between `0` and `x₀`. -/
theorem lemma_11_2a (hU : Uniformization) (hC : 1 ≤ C) : ∃ K₃ ps : ℝ, 1 ≤ K₃ ∧ 1 ≤ ps ∧ ∀ p : ℝ, ps ≤ p → ∀ G : Rays C p, G.Input → G.Portrait →
    ∀ a b : ℝ, G.Cons 1 a b → G.w 1 ∈ G.Sec a b → ∀ σ : ℝ, (σ = a ∨ σ = b) → ∀ (m : ℕ) (φ : ℝ) (M : ℤ), 2 ^ m * φ = M → ∀ ϑ : ℝ,
      G.ψ (ex ϑ) = G.β 1 (ex φ) → ex (2 ^ (m * G.n) * ϑ) = ex σ → ∃ φ' ∈ Icc (-(1 / 2) : ℝ) (1 / 2), ex φ' = ex φ ∧ (ex φ = 1 → φ' = 0) ∧
        ∀ s : ℝ, 0 ≤ s → s ≤ 2 ^ (-(2 * G.n * Lp p ^ 2)) → ∀ u, G.IsEnd φ' ϑ s u → G.Good K₃ u := by
  obtain ⟨K₃, ps, hK₃, hps, h11⟩ := lemma_11_1 hC
  refine ⟨K₃, ps, hK₃, hps, fun p hp G hI hP a b hc h1 σ hσ m φ M hM ϑ hl hside => ?_⟩
  obtain ⟨φs, φr, ϑs, hφs, hφside, hr, hϑ⟩ := G.exists_approx hσ φ
  have hl2 : ∀ j, G.ψ (ex (ϑs j)) = G.β 1 (ex (φr j)) := fun j => by rw [(hr j).2.2]; exact (hϑ j).2
  obtain ⟨⟨φ', ϑ'⟩, hmem, τ, hτ, hlim⟩ := (isCompact_Icc (a := (-(1 / 2) : ℝ)) (b := 1 / 2) |>.prod (isCompact_Icc (a := (0 : ℝ)) (b := 1))).tendsto_subseq
    (x := fun j => (φr j, ϑs j)) (fun j => ⟨Ioo_subset_Icc_self (hr j).1, (hϑ j).1⟩)
  have hφ' : Tendsto (fun j => φr (τ j)) atTop (𝓝 φ') := (continuous_fst.tendsto _).comp hlim
  have hϑ' : Tendsto (fun j => ϑs (τ j)) atTop (𝓝 ϑ') := (continuous_snd.tendsto _).comp hlim
  have hexφ : ex φ' = ex φ := tendsto_nhds_unique ((ex_cont.tendsto φ').comp hφ')
    (((ex_cont.tendsto φ).comp (hφs.comp hτ.tendsto_atTop)).congr fun j => ((hr (τ j)).2.2).symm)
  have hland' : G.ψ (ex ϑ') = G.β 1 (ex φ') :=
    tendsto_nhds_unique (G.ψ_ex_tendsto hϑ') ((G.β_ex_tendsto 1 hφ').congr fun j => (hl2 (τ j)).symm)
  have hang' := limit_angle hP hc h1 hM (hφs.comp hτ.tendsto_atTop) hϑ' (fun j => (hϑ (τ j)).2)
  have hside' : ex (2 ^ (m * G.n) * ϑ') = ex σ := by
    rcases hφside with ⟨h, h2⟩ | ⟨h, h2⟩
    · rw [h]; exact hang'.1 fun j => h2 _
    · rw [h]; exact hang'.2 fun j => h2 _
  have hϑeq : ex ϑ' = ex ϑ := side_unique hU (m * G.n) (by rw [hland', hexφ, hl]) (by rw [hside', hside])
  have hδ : (0 : ℝ) < 2 ^ (-(2 * G.n * Lp p ^ 2)) := by positivity
  have hpos : ∀ s : ℝ, 0 < s → s ≤ 2 ^ (-(2 * G.n * Lp p ^ 2)) → ∀ u, G.IsEnd φ' ϑ' s u → G.Good K₃ u := fun s hs hs' u hu => by
    refine good_limit hs.le hφ' hϑ' (fun j => hl2 _) (fun j v hv => ?_) hu
    have hd : (2 : ℝ) ^ (-(-Real.logb 2 s)) = s := by rw [neg_neg]; exact Real.rpow_logb two_pos (by norm_num) hs
    have h2 := (Real.logb_le_iff_le_rpow one_lt_two hs).2 hs'
    exact h11 p hp G hI (φr (τ j)) (ϑs (τ j)) ⟨(hr _).2.1.1, (hr _).2.1.2, hl2 _⟩ (hr _).1 (-Real.logb 2 s) (by linarith) v (by rw [hd]; exact hv)
  refine ⟨φ', hmem.1, hexφ, fun h => ?_, fun s hs hs' u hu => ?_⟩
  · obtain ⟨l, hl⟩ := ex_eq_one.1 (hexφ.trans h)
    have h2 := hmem.1
    simp only [hl] at h2
    have h3 : (-1 : ℝ) < l := by linarith [h2.1]
    have h4 : (l : ℝ) < 1 := by linarith [h2.2]
    have h3' : -1 < l := by exact_mod_cast h3
    have h4' : l < 1 := by exact_mod_cast h4
    have h5 : l = 0 := by omega
    rw [hl, h5]; simp
  · replace hu := hu.shift hϑeq
    rcases eq_or_lt_of_le hs with h0 | h0
    · rw [← h0] at hu; exact good_zero hδ hpos hu
    · exact hpos s h0 hs' u hu

end Rays
end MLC.ArmLoop

end PartO
