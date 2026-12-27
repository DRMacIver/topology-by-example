/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.ShortPaths

@[expose] public section

/-! # ArmLoop, No Winding

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartE

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp

section NoWind

/-- a shortest repetition of a locally injective path is a simple loop -/
lemma exists_simple_loop {J : ℝ → ℂ} (hJ : ContinuousOn J (Icc 0 1))
    (hloc : ∀ t ∈ Icc (0 : ℝ) 1, ∃ V, IsOpen V ∧ t ∈ V ∧ InjOn J (V ∩ Icc 0 1)) (hrep : ¬ InjOn J (Icc 0 1)) :
    ∃ s t : ℝ, 0 ≤ s ∧ s < t ∧ t ≤ 1 ∧ J s = J t ∧ InjOn J (Ico s t) := by
  choose! V hVo hV hVi using hloc
  obtain ⟨δ, hδ, hL⟩ := lebesgue_number_lemma_of_metric (s := Icc (0 : ℝ) 1) (c := fun i : Icc (0 : ℝ) 1 => V i) isCompact_Icc
    (fun i => hVo i i.2) (fun t ht => mem_iUnion.2 ⟨⟨t, ht⟩, hV t ht⟩)
  have hfar : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, J s = J t → s < t → δ ≤ t - s := fun s hs t ht h hst => by
    by_contra! hc
    obtain ⟨i, hi⟩ := hL s hs
    have := hVi i i.2 ⟨hi (mem_ball_self hδ), hs⟩ ⟨hi (by rw [mem_ball, Real.dist_eq, abs_of_pos] <;> linarith), ht⟩ h
    linarith
  let K : Set (ℝ × ℝ) := (Icc 0 1 ×ˢ Icc 0 1) ∩ (fun x => (J x.1 - J x.2, x.2 - x.1)) ⁻¹' ({0} ×ˢ Ici δ)
  have hK : IsCompact K := by
    have hc := isCompact_Icc (a := (0 : ℝ)) (b := 1) |>.prod (isCompact_Icc (a := (0 : ℝ)) (b := 1))
    refine hc.of_isClosed_subset (ContinuousOn.preimage_isClosed_of_isClosed ?_ hc.isClosed (isClosed_singleton.prod isClosed_Ici)) inter_subset_left
    have m1 : MapsTo Prod.fst (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) (Icc 0 1) := fun x hx => hx.1
    have m2 : MapsTo Prod.snd (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) (Icc 0 1) := fun x hx => hx.2
    exact ((hJ.comp continuousOn_fst m1).sub (hJ.comp continuousOn_snd m2)).prodMk (by fun_prop)
  have hmem : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, J s = J t → s < t → (s, t) ∈ K := fun s hs t ht h hst =>
    ⟨⟨hs, ht⟩, by simp [h], hfar s hs t ht h hst⟩
  have hne : K.Nonempty := by
    simp only [InjOn, not_forall] at hrep
    obtain ⟨s, hs, t, ht, h, hst⟩ := hrep
    rcases lt_or_gt_of_ne hst with h' | h'
    · exact ⟨_, hmem s hs t ht h h'⟩
    · exact ⟨_, hmem t ht s hs h.symm h'⟩
  obtain ⟨⟨s, t⟩, ⟨⟨hs, ht⟩, h1, h2⟩, hmin⟩ := hK.exists_isMinOn hne (f := fun x : ℝ × ℝ => x.2 - x.1) (by fun_prop)
  simp only [mem_singleton_iff, mem_Ici, sub_eq_zero] at h1 h2 hs ht
  refine ⟨s, t, hs.1, by linarith, ht.2, h1, fun x hx y hy hxy => ?_⟩
  have key : ∀ x ∈ Ico s t, ∀ y ∈ Ico s t, J x = J y → ¬ x < y := fun x hx y hy hxy hlt => by
    have := hmin (hmem x ⟨hs.1.trans hx.1, hx.2.le.trans ht.2⟩ y ⟨hs.1.trans hy.1, hy.2.le.trans ht.2⟩ hxy hlt)
    simp only [mem_ofPred_eq] at this
    linarith [hx.1, hy.2]
  exact le_antisymm (not_lt.1 (key y hy x hx hxy.symm)) (not_lt.1 (key x hx y hy hxy))

/-- two paths in sequence -/
noncomputable def cat (J₁ J₂ : ℝ → ℂ) (t : ℝ) : ℂ := if t ≤ 1 / 2 then J₁ (2 * t) else J₂ (2 * t - 1)

lemma cat_zero {J₁ J₂ : ℝ → ℂ} : cat J₁ J₂ 0 = J₁ 0 := by simp [cat]
lemma cat_one {J₁ J₂ : ℝ → ℂ} : cat J₁ J₂ 1 = J₂ 1 := by norm_num [cat]

lemma cat_cont {J₁ J₂ : ℝ → ℂ} (h₁ : ContinuousOn J₁ (Icc 0 1)) (h₂ : ContinuousOn J₂ (Icc 0 1)) (h : J₁ 1 = J₂ 0) :
    ContinuousOn (cat J₁ J₂) (Icc 0 1) := by
  have hI : Icc (0 : ℝ) 1 = Icc 0 (1 / 2) ∪ Icc (1 / 2) 1 := (Icc_union_Icc_eq_Icc (by norm_num) (by norm_num)).symm
  rw [hI]
  refine ContinuousOn.union_of_isClosed ?_ ?_ isClosed_Icc isClosed_Icc
  · refine (h₁.comp (f := fun t => 2 * t) (by fun_prop) fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩).congr fun t ht => ?_
    simp only [cat, Function.comp]; rw [ite_eq_left ht.2]
  · refine (h₂.comp (f := fun t => 2 * t - 1) (by fun_prop) fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩).congr fun t ht => ?_
    rcases eq_or_lt_of_le ht.1 with h3 | h3
    · rw [← h3]; norm_num [cat, h]
    · simp only [cat, Function.comp]; rw [ite_eq_right (by linarith)]

lemma cat_forall {J₁ J₂ : ℝ → ℂ} {p : ℝ → ℂ → Prop} (h₁ : ∀ t ∈ Icc (0 : ℝ) 1, p (t / 2) (J₁ t))
    (h₂ : ∀ t ∈ Icc (0 : ℝ) 1, p ((t + 1) / 2) (J₂ t)) : ∀ t ∈ Icc (0 : ℝ) 1, p t (cat J₁ J₂ t) := fun t ht => by
  rw [cat]; split_ifs with h
  · have := h₁ (2 * t) ⟨by linarith [ht.1], by linarith⟩
    rwa [mul_div_cancel_left₀ _ two_ne_zero] at this
  · have := h₂ (2 * t - 1) ⟨by linarith, by linarith [ht.2]⟩
    rwa [sub_add_cancel, mul_div_cancel_left₀ _ two_ne_zero] at this

lemma cat_exp {J₁ J₂ L₁ L₂ : ℝ → ℂ} {f : ℂ → ℂ} (h₁ : ∀ t ∈ Icc (0 : ℝ) 1, exp (L₁ t) = f (J₁ t))
    (h₂ : ∀ t ∈ Icc (0 : ℝ) 1, exp (L₂ t) = f (J₂ t)) : ∀ t ∈ Icc (0 : ℝ) 1, exp (cat L₁ L₂ t) = f (cat J₁ J₂ t) := fun t ht => by
  rw [cat, cat]; split_ifs with h
  · exact h₁ (2 * t) ⟨by linarith [ht.1], by linarith⟩
  · exact h₂ (2 * t - 1) ⟨by linarith, by linarith [ht.2]⟩

/-- two simple arcs with the same endpoints and disjoint interiors -/
lemma cat_inj {J₁ J₂ : ℝ → ℂ} (h₁ : InjOn J₁ (Icc 0 1)) (h₂ : InjOn J₂ (Icc 0 1)) (h : J₁ 1 = J₂ 0) (h' : J₂ 1 = J₁ 0)
    (hd : ∀ s ∈ Ioo (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, J₁ s ≠ J₂ t) : InjOn (cat J₁ J₂) (Ico 0 1) := by
  have h01 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have h11 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have hx : ∀ s ∈ Ico (0 : ℝ) 1, ∀ t ∈ Ico (0 : ℝ) 1, s ≤ 1 / 2 → 1 / 2 < t → cat J₁ J₂ s ≠ cat J₁ J₂ t := fun s hs t ht h3 h4 h5 => by
    rw [cat, cat, ite_eq_left h3, ite_eq_right (by linarith)] at h5
    have ht' : 2 * t - 1 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith [ht.2]⟩
    rcases eq_or_lt_of_le hs.1 with h6 | h6
    · rw [← h6, mul_zero, ← h'] at h5
      have := h₂ h11 ht' h5; linarith [ht.2]
    · rcases eq_or_lt_of_le h3 with h7 | h7
      · rw [h7, mul_div_cancel₀ _ (two_ne_zero' ℝ), h] at h5
        have := h₂ h01 ht' h5; linarith
      · exact hd (2 * s) ⟨by linarith, by linarith⟩ _ ht' h5
  intro s hs t ht hst
  rcases le_or_gt s (1 / 2) with h3 | h3 <;> rcases le_or_gt t (1 / 2) with h4 | h4
  · rw [cat, cat, ite_eq_left h3, ite_eq_left h4] at hst
    have := h₁ ⟨by linarith [hs.1], by linarith⟩ ⟨by linarith [ht.1], by linarith⟩ hst; linarith
  · exact absurd hst (hx s hs t ht h3 h4)
  · exact absurd hst.symm (hx t ht s hs h4 h3)
  · rw [cat, cat, ite_eq_right (by linarith), ite_eq_right (by linarith)] at hst
    have := h₂ ⟨by linarith, by linarith [hs.2]⟩ ⟨by linarith, by linarith [ht.2]⟩ hst; linarith

variable {X Y : Set ℂ} {q : Polynomial ℂ} {g : ℂ → ℂ} {M : ℕ} {w : ℂ}

lemma ray_in {R : ℝ} (hR0 : 0 ≤ R) (hR1 : R < 1) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    ‖(t : ℂ) * R‖ = t * R ∧ ‖(t : ℂ) * R‖ < 1 := by
  have : ‖(t : ℂ) * R‖ = t * R := by
    rw [norm_mul, norm_real, norm_real, Real.norm_of_nonneg ht.1, Real.norm_of_nonneg hR0]
  exact ⟨this, by rw [this]; nlinarith [ht.1, ht.2]⟩

/-- **Short paths do not wind**, [Jas26b, pp. 55-56]. If the ends of a path of `Y` of length at most `S` lie on `Σ_h`, and
`C e^S` is less than `2^h`, then the change of `log (z - w)` along the path is that along `D₁`. -/
theorem no_winding (hJI : JordanIndex) (H : WindData X Y q g M w) {r A S : ℝ} (hr0 : 0 < r) (hr1 : r ≤ 1)
    (hinj : ∀ b ∈ S₀, ∀ P : ℂ → ℂ, Univ X P → P 0 = g b → InjOn P (ball 0 r)) {P Φ ℓ : ℂ → ℂ} (hP : Univ Y P)
    (hΦ : ContinuousOn Φ (ball 0 1)) (hΦe : ∀ z : ℂ, ‖z‖ < 1 → exp (Φ z) = P z - w) (hℓ : ContinuousOn ℓ (closedBall 0 1))
    (hℓe : ∀ b : ℂ, ‖b‖ ≤ 1 → exp (ℓ b) = g b - w) (hA : ∀ b ∈ S₀, ∀ b' ∈ S₀, ‖ℓ b' - ℓ b‖ ≤ A)
    (hS : 32 / r * Real.exp S + A < 2 * π * M) {u v b b' : ℂ} (hu : ‖u‖ < 1) (hv : ‖v‖ < 1) (hb : b ∈ Sh M) (hb' : b' ∈ Sh M)
    (e : P u = g b) (e' : P v = g b') (huv : dd u v ≤ S) : Φ v - Φ u = ℓ b' - ℓ b := by
  by_contra hbad
  obtain ⟨Q, Θ, R, a, a', hQ, hΘ, hΘe, hR0, hR1, ha, ha', e0, eR, hbad', hd, hmin⟩ :=
    exists_shortest H hP hΦ hΦe hℓ hℓe hu hv hb hb' e e' hbad
  have hM := H.M_pos
  have hA0 : 0 ≤ A := (norm_nonneg _).trans (hA _ ha _ ha)
  have hRn : ‖(R : ℂ)‖ < 1 := by rwa [norm_real, Real.norm_of_nonneg hR0]
  have hRpos : 0 < R := by
    rcases eq_or_lt_of_le hR0 with h | h
    · exfalso; rw [← h] at eR hbad'
      have h1 : a = a' := H.gi (mem_closedBall_zero_iff.2 (Sh_norm hM ha).1) (mem_closedBall_zero_iff.2 (Sh_norm hM ha').1)
        (by rw [← e0, ← eR]; simp)
      exact hbad' (by simp [h1])
    · exact h
  have hz : ∀ t ∈ Icc (0 : ℝ) 1, ‖(t : ℂ) * R‖ < 1 := fun t ht => (ray_in hR0 hR1 ht).2
  have hzb : MapsTo (fun t : ℝ => (t : ℂ) * R) (Icc 0 1) (ball (0 : ℂ) 1) := fun t ht => mem_ball1.2 (hz t ht)
  -- lengths along the radius
  have hadd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, s ≤ t → dd ((s : ℂ) * R) ((t : ℂ) * R) = dd 0 ((t : ℂ) * R) - dd 0 ((s : ℂ) * R) :=
    fun s hs t ht hst => by
      have h1 : ∀ x ∈ Icc (0 : ℝ) 1, 0 ≤ x * R ∧ x * R < 1 := fun x hx =>
        ⟨mul_nonneg hx.1 hR0, by have := ray_in hR0 hR1 hx; rw [← this.1]; exact this.2⟩
      have := dd_real (s := s * R) (t := t * R) (h1 s hs).1 (by gcongr) (h1 t ht).2
      push_cast at this; linarith
  have hlt : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, s < t → 0 < dd ((s : ℂ) * R) ((t : ℂ) * R) := fun s hs t ht hst => by
    refine lt_of_le_of_ne (dd_nonneg (hz s hs) (hz t ht)) fun h0 => ?_
    have h1 := dd_eq_zero (hz s hs) (hz t ht) h0.ge
    have h2 : (s : ℂ) = t := mul_right_cancel₀ (by exact_mod_cast hRpos.ne') h1
    exact hst.ne (by exact_mod_cast h2)
  have h01 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have h11 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  -- the path
  set J₁ : ℝ → ℂ := fun t => Q (t * R) with hJ₁
  have hJ₁c : ContinuousOn J₁ (Icc 0 1) := hQ.diff.continuousOn.comp (by fun_prop) hzb
  have hJ₁0 : J₁ 0 = g a := by simp [hJ₁, e0]
  have hJ₁1 : J₁ 1 = g a' := by simp [hJ₁, eR]
  have hΘc : ContinuousOn (fun t : ℝ => Θ (t * R)) (Icc 0 1) := hΘ.comp (by fun_prop) hzb
  -- the image under `q`
  have hUX := H.univ Q hQ
  have hqw : ∀ z : ℂ, ‖z‖ < 1 → q.eval (Q z) ≠ w := fun z hz h => H.wX (h ▸ hUX.maps (mem_ball1.2 hz))
  obtain ⟨Ψ, hΨd, hΨe⟩ := exists_logP hUX H.wX
  have hΨc : ContinuousOn (fun t : ℝ => Ψ (t * R)) (Icc 0 1) :=
    ContinuousOn.comp (fun z hz => (hΨd z (mem_ball1.1 hz)).continuousAt.continuousWithinAt) (by fun_prop) hzb
  have haS : a ^ M ∈ S₀ := ha
  have haS' : a' ^ M ∈ S₀ := ha'
  have hgrow : ∀ t ∈ Icc (0 : ℝ) 1, ‖Ψ (t * R) - Ψ 0‖ ≤ 16 / r * Real.exp S := fun t ht => by
    have h1 := log_growth hUX hr0 hr1 (hinj _ haS _ hUX (by simp only [e0]; exact H.gq a (Sh_norm hM ha).1)) H.wX hΨd (hz t ht)
    refine h1.trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
    rw [← exp_dd_zero (hz t ht), Real.exp_le_exp]
    have h2 := hadd t ht 1 h11 ht.2
    have h3 := dd_nonneg (hz t ht) (hz 1 h11)
    simp only [ofReal_one, one_mul] at h2 h3
    linarith
  have hexp : 0 < 16 / r * Real.exp S := by positivity
  have h32 : 32 / r * Real.exp S = 16 / r * Real.exp S + 16 / r * Real.exp S := by ring
  by_cases hsimple : InjOn J₁ (Icc 0 1)
  · -- a simple arc; it meets `Σ_h` only at its ends
    have hint : ∀ t ∈ Ioo (0 : ℝ) 1, ∀ c ∈ Sh M, J₁ t ≠ g c := fun t ht c hc h => by
      have ht' := Ioo_subset_Icc_self ht
      have k1 := hadd t ht' 1 h11 ht'.2
      have k2 := hlt t ht' 1 h11 ht.2
      have k3 := hlt 0 h01 t ht' ht.1
      simp only [ofReal_one, one_mul, ofReal_zero, zero_mul] at k1 k2 k3
      by_cases h1 : Θ (t * R) - Θ 0 = ℓ c - ℓ a
      · have := hmin (t * R) R c a' (hz t ht') hRn hc ha' h eR fun h2 => hbad' (by linear_combination h1 + h2)
        linarith
      · have := hmin 0 (t * R) a c (by simp) (hz t ht') ha hc e0 h h1
        linarith
    set In : Set ℂ := {c | ‖c‖ ^ M < 1 / 2} with hIn
    have hInb : ∀ c ∈ In, ‖c‖ < 1 := fun c hc => by
      by_contra! h; have := one_le_pow₀ (n := M) h; have : ‖c‖ ^ M < 1 / 2 := hc; linarith
    have hInb' : ∀ c : ℂ, ‖c‖ ^ M ≤ 1 / 2 → ‖c‖ < 1 := fun c hc => by
      by_contra! h; have := one_le_pow₀ (n := M) h; linarith
    have hInS : ∀ c : ℂ, ‖c‖ ^ M ≤ 1 / 2 → c ∉ In → c ∈ Sh M := fun c h1 h2 => by
      left; rw [norm_pow]; exact le_antisymm h1 (not_lt.1 h2)
    by_cases hin : ∃ t ∈ Ioo (0 : ℝ) 1, J₁ t ∈ g '' In
    · -- the arc lies inside the circle
      obtain ⟨t₀, ht₀, hJt₀⟩ := hin
      have hInc : IsClosed {c : ℂ | ‖c‖ ^ M ≤ 1 / 2} := isClosed_le (by fun_prop) continuous_const
      have hKc : IsCompact {c : ℂ | ‖c‖ ^ M ≤ 1 / 2} := (isCompact_closedBall (0 : ℂ) 1).of_isClosed_subset hInc
        fun c hc => mem_closedBall_zero_iff.2 (hInb' c hc).le
      have hKs : {c : ℂ | ‖c‖ ^ M ≤ 1 / 2} ⊆ closedBall 0 1 := fun c hc => mem_closedBall_zero_iff.2 (hInb' c hc).le
      have hgK : IsClosed (g '' {c : ℂ | ‖c‖ ^ M ≤ 1 / 2}) := (hKc.image_of_continuousOn (H.gc.mono hKs)).isClosed
      have hIno : IsOpen In := isOpen_lt (by fun_prop) continuous_const
      have hgo : IsOpen (g '' In) := by
        have hgi := H.gi.mono (ball_subset_closedBall (x := (0 : ℂ)) (ε := 1))
        have := H.gd.analyticOnNhd isOpen_ball
        rcases this.is_constant_or_isOpen (convex_ball _ _).isPreconnected with ⟨c, hc⟩ | h
        · exfalso
          have k := hgi (mem_ball_self one_pos) (mem_ball1.2 (by norm_num : ‖(1 / 2 : ℂ)‖ < 1))
            ((hc _ (mem_ball_self one_pos)).trans (hc _ (mem_ball1.2 (by norm_num))).symm)
          norm_num at k
        · exact h In (fun c hc => mem_ball1.2 (hInb c hc)) hIno
      -- stays inside
      have hstay : ∀ t ∈ Ioo (0 : ℝ) 1, J₁ t ∈ g '' In := by
        have hpre : IsPreconnected (J₁ '' Ioo 0 1) := isPreconnected_Ioo.image _ (hJ₁c.mono Ioo_subset_Icc_self)
        have hle : In ⊆ {c : ℂ | ‖c‖ ^ M ≤ 1 / 2} := fun c hc => le_of_lt (show ‖c‖ ^ M < 1 / 2 from hc)
        have hsub := hpre.subset_left_of_subset_union hgo hgK.isOpen_compl
          (disjoint_left.2 fun y hy hy' => hy' (image_mono hle hy))
          (by rintro _ ⟨t, ht, rfl⟩
              by_cases h : J₁ t ∈ g '' {c : ℂ | ‖c‖ ^ M ≤ 1 / 2}
              · obtain ⟨c, hc, hct⟩ := h
                left; by_contra h2
                exact hint t ht c (hInS c hc fun h3 => h2 ⟨c, h3, hct⟩) hct.symm
              · exact Or.inr h) ⟨J₁ t₀, mem_image_of_mem J₁ ht₀, hJt₀⟩
        exact fun t ht => hsub ⟨t, ht, rfl⟩
      have hstay' : ∀ t ∈ Icc (0 : ℝ) 1, J₁ t ∈ g '' closedBall 0 1 := fun t ht => by
        rcases eq_or_lt_of_le ht.1 with h | h
        · rw [← h, hJ₁0]; exact ⟨a, mem_closedBall_zero_iff.2 (Sh_norm hM ha).1, rfl⟩
        rcases eq_or_lt_of_le ht.2 with h' | h'
        · rw [h', hJ₁1]; exact ⟨a', mem_closedBall_zero_iff.2 (Sh_norm hM ha').1, rfl⟩
        obtain ⟨c, hc, hct⟩ := hstay t ⟨h, h'⟩
        exact ⟨c, mem_closedBall_zero_iff.2 (hInb c hc).le, hct⟩
      obtain ⟨s, hs, hsg⟩ := inv_cont (isCompact_closedBall (0 : ℂ) 1) H.gc H.gi
      have hsm : MapsTo (fun t => s (J₁ t)) (Icc 0 1) (closedBall 0 1) := fun t ht => by
        obtain ⟨c, hc, hct⟩ := hstay' t ht
        simp only [← hct, hsg c hc]; exact hc
      have h1 := log_unique isPreconnected_Icc hΘc (L₂ := fun t => ℓ (s (J₁ t))) (hℓ.comp (hs.comp hJ₁c hstay') hsm)
        (fun t ht => by
          obtain ⟨c, hc, hct⟩ := hstay' t ht
          have h2 : s (J₁ t) = c := by rw [← hct, hsg c hc]
          simp only [h2]
          rw [hΘe _ (hz t ht), hℓe _ (mem_closedBall_zero_iff.1 hc), hct]) h01 h11
      simp only [hJ₁0, hJ₁1, hsg a (mem_closedBall_zero_iff.2 (Sh_norm hM ha).1), hsg a' (mem_closedBall_zero_iff.2 (Sh_norm hM ha').1),
        ofReal_one, one_mul, ofReal_zero, zero_mul] at h1
      exact hbad' h1
    · -- close the arc in `D₁`
      push Not at hin
      have haa : a' ≠ a := fun h => by
        have := hsimple h01 h11 (by rw [hJ₁0, hJ₁1, h]); norm_num at this
      obtain ⟨κ, hκc, hκ0, hκ1, hκi, hκr⟩ := exists_closing (Sh_norm hM ha).2 (Sh_norm hM ha').2 haa.symm
      have hκS : ∀ t ∈ Icc (0 : ℝ) 1, κ t ∈ Sh M ∨ κ t ∈ In := fun t ht => by
        obtain ⟨x, hx, h | h⟩ := hκr t ht
        · rw [h]; exact radius_Sh ha hx
        · rw [h]; exact radius_Sh ha' hx
      have hκb : MapsTo κ (Icc 0 1) (closedBall 0 1) := fun t ht => mem_closedBall_zero_iff.2 (by
        rcases hκS t ht with h | h
        · exact (Sh_norm hM h).1
        · exact (hInb _ h).le)
      have hκb' : ∀ t ∈ Icc (0 : ℝ) 1, ‖κ t‖ ≤ 1 := fun t ht => mem_closedBall_zero_iff.1 (hκb ht)
      have hκM : ∀ t ∈ Icc (0 : ℝ) 1, ‖κ t ^ M‖ ≤ 1 := fun t ht => by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) (hκb' t ht)
      set J₂ : ℝ → ℂ := fun t => g (κ t)
      have hJ₂c : ContinuousOn J₂ (Icc 0 1) := H.gc.comp hκc.continuousOn hκb
      have hj1 : J₁ 1 = J₂ 0 := by rw [hJ₁1]; simp only [J₂, hκ0]
      have hj2 : J₂ 1 = J₁ 0 := by rw [hJ₁0]; simp only [J₂, hκ1]
      have hLc : ContinuousOn (fun t => ℓ (κ t) + (Θ R - ℓ a')) (Icc 0 1) := (hℓ.comp hκc.continuousOn hκb).add continuousOn_const
      have hκMc : MapsTo (fun t => κ t ^ M) (Icc 0 1) (closedBall 0 1) := fun t ht => mem_closedBall_zero_iff.2 (hκM t ht)
      have hEa : exp (Θ R - ℓ a') = 1 := by
        rw [exp_sub, hΘe _ hRn, hℓe _ (Sh_norm hM ha').1, eR, div_self (sub_ne_zero.2 (H.gw _ (Sh_norm hM ha').1))]
      have hEb : exp (Ψ R - ℓ (a' ^ M)) = 1 := by
        have h1 : ‖a' ^ M‖ ≤ 1 := by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) (Sh_norm hM ha').1
        rw [exp_sub, hΨe _ hRn, hℓe _ h1, eR, H.gq _ (Sh_norm hM ha').1, div_self (sub_ne_zero.2 (H.gw _ h1))]
      have hw1 := wind_eq (J := cat J₁ J₂) (q := w) (cat_cont hΘc hLc (by simp [hκ0]))
        (cat_exp (f := fun z => z - w) (fun t ht => hΘe _ (hz t ht)) fun t ht => by
          rw [exp_add, hEa, mul_one, hℓe _ (hκb' t ht)])
      rw [cat_one, cat_zero, hκ1] at hw1
      refine jordan_contra hJI (J := cat J₁ J₂) H.ne H.mult hM (cat_cont hJ₁c hJ₂c hj1) (by rw [cat_zero, cat_one, hj2])
        (cat_inj hsimple (fun s hs t ht hst => hκi hs ht (H.gi (hκb hs) (hκb ht) hst)) hj1 hj2 fun s hs t ht h => ?_)
        (cat_forall (p := fun _ z => q.eval z ≠ w) (fun t ht => hqw _ (hz t ht)) fun t ht => ?_) (fun h0 => ?_)
        (Ψ := cat (fun t => Ψ (t * R)) fun t => ℓ (κ t ^ M) + (Ψ R - ℓ (a' ^ M)))
        (cat_cont hΨc ((hℓ.comp (by fun_prop) hκMc).add continuousOn_const) (by simp [hκ0]))
        (cat_exp (f := fun z => q.eval z - w) (fun t ht => hΨe _ (hz t ht)) fun t ht => ?_) ?_
      · rcases hκS t ht with h1 | h1
        · exact hint s hs _ h1 h
        · exact hin s hs ⟨_, h1, h.symm⟩
      · simp only [J₂]; rw [H.gq _ (hκb' t ht)]; exact H.gw _ (hκM t ht)
      · rw [h0, mul_zero] at hw1
        simp only [ofReal_zero, zero_mul] at hw1
        exact hbad' (by linear_combination hw1)
      · rw [exp_add, hEb, mul_one, hℓe _ (hκM t ht)]; simp only [J₂]; rw [H.gq _ (hκb' t ht)]
      · rw [cat_one, cat_zero, hκ1]
        have h1 := hgrow 1 h11
        simp only [ofReal_one, one_mul] at h1
        have h2 := hA _ haS' _ haS
        have h3 : ℓ (a ^ M) + (Ψ R - ℓ (a' ^ M)) - Ψ ((0 : ℝ) * R) = (ℓ (a ^ M) - ℓ (a' ^ M)) + (Ψ R - Ψ 0) := by simp; ring
        rw [h3]
        refine lt_of_le_of_lt (norm_add_le _ _) ?_
        linarith
  · -- a repetition
    obtain ⟨s, t, hs0, hst, ht1, hrep, hloop⟩ := exists_simple_loop hJ₁c (fun t ht => by
      obtain ⟨V, hVo, hzV, hVi⟩ := hQ.inj_near (hz t ht)
      refine ⟨(fun t : ℝ => (t : ℂ) * R) ⁻¹' V, hVo.preimage (by fun_prop), hzV, fun x hx y hy hxy => ?_⟩
      have h1 := hVi hx.1 hy.1 hxy
      have h2 : (x : ℂ) = y := mul_right_cancel₀ (by exact_mod_cast hRpos.ne') h1
      exact_mod_cast h2) hsimple
    have hs : s ∈ Icc (0 : ℝ) 1 := ⟨hs0, by linarith⟩
    have ht : t ∈ Icc (0 : ℝ) 1 := ⟨by linarith, ht1⟩
    by_cases hwz : Θ (t * R) = Θ (s * R)
    · -- remove the loop
      obtain ⟨γ, k1, k2, k3, k4, k5⟩ := transfer hQ hQ (hz t ht) (hz s hs) hrep
      have hγR := mem_ball1.1 (k2 (mem_ball1.2 hRn))
      have h1 : Θ (γ R) - Θ (γ (t * R)) = Θ R - Θ (t * R) :=
        log_unique (S := ball (0 : ℂ) 1) (convex_ball _ _).isPreconnected (L₁ := fun z => Θ (γ z)) (hΘ.comp k1.continuousOn k2) hΘ
          (fun z hz => by rw [hΘe _ (mem_ball1.1 (k2 hz)), hΘe _ (mem_ball1.1 hz), k3 z (mem_ball1.1 hz)])
          (mem_ball1.2 (hz t ht)) (mem_ball1.2 hRn)
      rw [k4, hwz] at h1
      have h2 := hmin 0 (γ R) a a' (by simp) hγR ha ha' e0 (by rw [k3 _ hRn, eR]) fun h => hbad' (by linear_combination h - h1)
      have h3 := dd_tri (a := 0) (b := (s : ℂ) * R) (c := γ R) (by simp) (hz s hs) hγR
      have h4 := k5 (t * R) R (hz t ht) hRn
      rw [k4] at h4
      have h5 := hadd t ht 1 h11 ht1
      have h6 := hadd s hs t ht hst.le
      have h7 := hlt s hs t ht hst
      simp only [ofReal_one, one_mul] at h5
      linarith
    · -- the loop winds
      set τ : ℝ → ℝ := fun x => s + (t - s) * x
      have hτ : MapsTo τ (Icc 0 1) (Icc 0 1) := fun x hx =>
        ⟨by have := mul_nonneg (sub_nonneg.2 hst.le) hx.1; simp only [τ]; linarith,
          by have := mul_le_mul_of_nonneg_left hx.2 (sub_nonneg.2 hst.le); simp only [τ]; linarith⟩
      have hτc : ContinuousOn τ (Icc 0 1) := by fun_prop
      have hτ0 : τ 0 = s := by simp [τ]
      have hτ1 : τ 1 = t := by simp [τ]
      have hw1 := wind_eq (J := fun x => J₁ (τ x)) (q := w) (L := fun x => Θ (τ x * R)) (hΘc.comp hτc hτ) fun x hx => hΘe _ (hz _ (hτ hx))
      simp only [hτ0, hτ1] at hw1
      refine jordan_contra hJI (J := fun x => J₁ (τ x)) H.ne H.mult hM (hJ₁c.comp hτc hτ) (by simp only [hτ0, hτ1, hrep])
        (fun x hx y hy hxy => ?_) (fun x hx => hqw _ (hz _ (hτ hx))) (fun h0 => ?_) (Ψ := fun x => Ψ (τ x * R))
        (hΨc.comp hτc hτ) (fun x hx => hΨe _ (hz _ (hτ hx))) ?_
      · have hm : ∀ x ∈ Ico (0 : ℝ) 1, τ x ∈ Ico s t := fun x hx =>
          ⟨by have := mul_nonneg (sub_nonneg.2 hst.le) hx.1; simp only [τ]; linarith,
            by have := mul_lt_mul_of_pos_left hx.2 (sub_pos.2 hst); simp only [τ]; linarith⟩
        have := hloop (hm x hx) (hm y hy) hxy
        simp only [τ] at this
        exact mul_left_cancel₀ (sub_pos.2 hst).ne' (by linarith)
      · rw [h0, mul_zero, sub_eq_zero] at hw1; exact hwz hw1
      · simp only [hτ0, hτ1]
        have h3 : Ψ (t * R) - Ψ (s * R) = (Ψ (t * R) - Ψ 0) - (Ψ (s * R) - Ψ 0) := by ring
        rw [h3]
        refine lt_of_le_of_lt (norm_sub_le _ _) ?_
        linarith [hgrow s hs, hgrow t ht]

end NoWind
end MLC.ArmLoop

end PartE
