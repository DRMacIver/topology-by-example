/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CenterArc
public import MLC.Cusps
public import MLC.DiskGeom
public import MLC.LoopLength
public import Mathlib.Analysis.Complex.BranchLogRoot
public import Mathlib.Analysis.SpecialFunctions.Log.Base

@[expose] public section

/-! # ArmLoop, Lifts

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartA

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate unitInterval ENNReal

namespace MLC.ArmLoop
open MLC.Cusp

section Disk

/-! ## 1. The hyperbolic distance of the unit disk -/

/-- the hyperbolic distance (curvature `-1`) of the unit disk -/
noncomputable def dd (a b : ℂ) : ℝ := Real.log ((1 + pd a b) / (1 - pd a b))

lemma mem_ball1 {u : ℂ} : u ∈ ball (0 : ℂ) 1 ↔ ‖u‖ < 1 := mem_ball_zero_iff

lemma pd_eq_φ (a b : ℂ) : ‖Pick.φ a b‖ = pd a b := by rw [Pick.φ, norm_div, pd, norm_sub_rev]

lemma ee_pos {a b : ℂ} (ha : ‖a‖ < 1) (hb : ‖b‖ < 1) : 1 ≤ (1 + pd a b) / (1 - pd a b) := by
  have h1 := pd_lt_one ha hb
  have h2 := pd_nonneg a b
  rw [le_div_iff₀ (by linarith)]; linarith

lemma exp_dd {a b : ℂ} (ha : ‖a‖ < 1) (hb : ‖b‖ < 1) : Real.exp (dd a b) = (1 + pd a b) / (1 - pd a b) :=
  Real.exp_log (by linarith [ee_pos ha hb])

lemma dd_nonneg {a b : ℂ} (ha : ‖a‖ < 1) (hb : ‖b‖ < 1) : 0 ≤ dd a b := Real.log_nonneg (ee_pos ha hb)

lemma dd_comm (a b : ℂ) : dd a b = dd b a := by rw [dd, dd, pd_comm]

lemma exp_dd_zero {u : ℂ} (hu : ‖u‖ < 1) : Real.exp (dd 0 u) = Pick.E u := by
  rw [exp_dd (by simp) hu, pd_zero, Pick.E]

lemma dd_self (a : ℂ) : dd a a = 0 := by simp [dd, pd]

/-- monotonicity in the pseudohyperbolic distance -/
lemma dd_le_dd {a b a' b' : ℂ} (ha' : ‖a'‖ < 1) (hb' : ‖b'‖ < 1) (h : pd a b ≤ pd a' b') : dd a b ≤ dd a' b' := by
  have h1 := pd_lt_one ha' hb'
  have h2 := pd_nonneg a b
  refine Real.log_le_log (div_pos (by linarith) (by linarith)) ?_
  rw [div_le_div_iff₀ (by linarith) (by linarith)]; nlinarith

lemma pd_le_of_dd {a b a' b' : ℂ} (ha : ‖a‖ < 1) (hb : ‖b‖ < 1) (ha' : ‖a'‖ < 1) (hb' : ‖b'‖ < 1) (h : dd a b ≤ dd a' b') :
    pd a b ≤ pd a' b' := by
  have h1 := pd_lt_one ha' hb'
  have h2 := pd_lt_one ha hb
  have h3 := Real.exp_le_exp.2 h
  rw [exp_dd ha hb, exp_dd ha' hb', div_le_div_iff₀ (by linarith) (by linarith)] at h3
  nlinarith

/-- Schwarz–Pick -/
lemma dd_map {F : ℂ → ℂ} (hF : DifferentiableOn ℂ F (ball 0 1)) (hm : MapsTo F (ball 0 1) (ball 0 1)) {a b : ℂ}
    (ha : ‖a‖ < 1) (hb : ‖b‖ < 1) : dd (F a) (F b) ≤ dd a b :=
  dd_le_dd ha hb (pd_le hF hm (mem_ball1.2 ha) (mem_ball1.2 hb))

lemma mob_neg_lt {a b : ℂ} (ha : ‖a‖ < 1) (hb : ‖b‖ < 1) : ‖mob (-a) b‖ < 1 := norm_mob_lt (by simpa using ha) hb

lemma dd_mob {a b : ℂ} : dd a b = dd 0 (mob (-a) b) := by rw [dd, dd, pd_zero, pd_eq]

lemma dd_tri {a b c : ℂ} (ha : ‖a‖ < 1) (hb : ‖b‖ < 1) (hc : ‖c‖ < 1) : dd a c ≤ dd a b + dd b c := by
  have hna : ‖-a‖ < 1 := by simpa using ha
  have h1 := Pick.E_tri (mob_neg_lt ha hc) (mob_neg_lt ha hb)
  rw [pd_eq_φ] at h1
  have h2 := pd_le (differentiableOn_mob hna) (mapsTo_mob hna) (mem_ball1.2 hb) (mem_ball1.2 hc)
  have h3 := pd_lt_one hb hc
  have h4 := pd_nonneg (mob (-a) b) (mob (-a) c)
  have h5 : Pick.E (mob (-a) c) ≤ Pick.E (mob (-a) b) * ((1 + pd b c) / (1 - pd b c)) := by
    refine h1.trans (mul_le_mul_of_nonneg_left ?_ (Pick.E_pos (mob_neg_lt ha hb)).le)
    rw [div_le_div_iff₀ (by linarith) (by linarith)]; nlinarith
  rw [← exp_dd_zero (mob_neg_lt ha hc), ← exp_dd_zero (mob_neg_lt ha hb), ← dd_mob, ← dd_mob, ← exp_dd hb hc, ← Real.exp_add,
    Real.exp_le_exp] at h5
  exact h5

/-- invariance under automorphisms -/
lemma dd_mob_mob {a x y : ℂ} (ha : ‖a‖ < 1) (hx : ‖x‖ < 1) (hy : ‖y‖ < 1) : dd (mob a x) (mob a y) = dd x y := by
  have hna : ‖-a‖ < 1 := by simpa using ha
  refine le_antisymm (dd_map (differentiableOn_mob ha) (mapsTo_mob ha) hx hy) ?_
  have := dd_map (differentiableOn_mob hna) (mapsTo_mob hna) (norm_mob_lt ha hx) (norm_mob_lt ha hy)
  have e : ∀ z : ℂ, ‖z‖ < 1 → mob (-a) (mob a z) = z := fun z hz => by
    have := mob_neg_mob (a := -a) (z := z) hna hz; rwa [neg_neg] at this
  rwa [e x hx, e y hy] at this

lemma dd_eq_zero {a b : ℂ} (ha : ‖a‖ < 1) (hb : ‖b‖ < 1) (h : dd a b ≤ 0) : a = b := by
  have h1 := pd_le_of_dd ha hb ha ha (by rwa [dd_self])
  have h2 : pd a a = 0 := by simp [pd]
  have h3 : pd a b = 0 := le_antisymm (h2 ▸ h1) (pd_nonneg _ _)
  rw [pd, div_eq_zero_iff] at h3
  rcases h3 with h3 | h3
  · exact sub_eq_zero.1 (norm_eq_zero.1 h3)
  · have := Pick.den_ne ha hb
    exact absurd (norm_eq_zero.1 h3) this

/-- points of a radius -/
lemma dd_real {s t : ℝ} (hs : 0 ≤ s) (hst : s ≤ t) (ht : t < 1) : dd 0 (t : ℂ) = dd 0 (s : ℂ) + dd (s : ℂ) (t : ℂ) := by
  have hs1 : s < 1 := by linarith
  have nt : ‖(t : ℂ)‖ < 1 := by rw [norm_real, Real.norm_of_nonneg (by linarith)]; exact ht
  have ns : ‖(s : ℂ)‖ < 1 := by rw [norm_real, Real.norm_of_nonneg hs]; exact hs1
  have h0 : ‖(0 : ℂ)‖ < 1 := by simp
  have hst1 : 0 < 1 - s * t := by nlinarith
  have hst2 : 1 - s * t ≠ 0 := hst1.ne'
  have hp : pd (s : ℂ) (t : ℂ) = (t - s) / (1 - s * t) := by
    rw [pd, conj_ofReal, norm_sub_rev]
    norm_cast
    rw [Real.norm_of_nonneg (by linarith), Real.norm_of_nonneg hst1.le]
  apply Real.exp_injective
  rw [Real.exp_add, exp_dd_zero nt, exp_dd_zero ns, exp_dd ns nt, hp, Pick.E, Pick.E, norm_real, norm_real,
    Real.norm_of_nonneg hs, Real.norm_of_nonneg (by linarith : 0 ≤ t)]
  have h1 : 1 - t ≠ 0 := by linarith
  have h2 : 1 - s ≠ 0 := by linarith
  have h3 : 1 - (t - s) / (1 - s * t) ≠ 0 := by
    have : 1 - (t - s) / (1 - s * t) = (1 - t) * (1 + s) / (1 - s * t) := by rw [eq_div_iff hst2, sub_mul, div_mul_cancel₀ _ hst2]; ring
    rw [this]; have : 0 < (1 - t) * (1 + s) := mul_pos (by linarith) (by linarith)
    positivity
  have h4 : (1 + (t - s) / (1 - s * t)) / (1 - (t - s) / (1 - s * t)) = (1 + t) * (1 - s) / ((1 - t) * (1 + s)) := by
    have e1 : 1 + (t - s) / (1 - s * t) = (1 + t) * (1 - s) / (1 - s * t) := by rw [eq_div_iff hst2, add_mul, div_mul_cancel₀ _ hst2]; ring
    have e2 : 1 - (t - s) / (1 - s * t) = (1 - t) * (1 + s) / (1 - s * t) := by rw [eq_div_iff hst2, sub_mul, div_mul_cancel₀ _ hst2]; ring
    rw [e1, e2, div_div_div_cancel_right₀ hst1.ne']
  have h5 : 1 + s ≠ 0 := by linarith
  rw [h4]; field_simp

lemma pd_continuousOn : ContinuousOn (fun x : ℂ × ℂ => pd x.1 x.2) (ball 0 1 ×ˢ ball 0 1) := by
  refine ContinuousOn.div (by fun_prop) (by fun_prop) fun x hx => norm_ne_zero_iff.2 (Pick.den_ne (mem_ball1.1 hx.1) (mem_ball1.1 hx.2))

lemma dd_continuousOn : ContinuousOn (fun x : ℂ × ℂ => dd x.1 x.2) (ball 0 1 ×ˢ ball 0 1) := by
  have h : ∀ x ∈ (ball (0 : ℂ) 1 ×ˢ ball (0 : ℂ) 1 : Set (ℂ × ℂ)), 1 - pd x.1 x.2 ≠ 0 := fun x hx => by
    have := pd_lt_one (mem_ball1.1 hx.1) (mem_ball1.1 hx.2); linarith
  refine ContinuousOn.log ((continuousOn_const.add pd_continuousOn).div (continuousOn_const.sub pd_continuousOn) h) fun x hx => ?_
  have := ee_pos (mem_ball1.1 hx.1) (mem_ball1.1 hx.2); linarith

/-- a bounded hyperbolic distance keeps away from the circle -/
lemma norm_le_of_dd {R S : ℝ} (hR : R < 1) : ∃ R' < 1, ∀ u v : ℂ, ‖u‖ ≤ R → ‖v‖ < 1 → dd u v ≤ S → ‖v‖ ≤ R' := by
  set M := (1 + max R 0) / (1 - max R 0) * Real.exp (max S 0) with hM
  have hR0 : max R 0 < 1 := max_lt hR one_pos
  have hR1 : 0 ≤ max R 0 := le_max_right _ _
  have hM0 : 0 < M := mul_pos (div_pos (by linarith) (by linarith)) (Real.exp_pos _)
  refine ⟨1 - 1 / (M + 1), by have : 0 < 1 / (M + 1) := by positivity
                              linarith, fun u v hu hv h => ?_⟩
  have hu1 : ‖u‖ < 1 := by linarith
  have h1 := dd_tri (a := 0) (by simp) hu1 hv
  have h2 := Real.exp_le_exp.2 h1
  rw [Real.exp_add, exp_dd_zero hv, exp_dd_zero hu1] at h2
  have h3 : Pick.E u ≤ (1 + max R 0) / (1 - max R 0) := by
    rw [Pick.E, div_le_div_iff₀ (by linarith) (by linarith)]; nlinarith [le_max_left R 0, norm_nonneg u]
  have h4 : Pick.E v ≤ M := h2.trans (mul_le_mul h3 (Real.exp_le_exp.2 (h.trans (le_max_left _ _))) (Real.exp_pos _).le
    (div_nonneg (by linarith) (by linarith)))
  rw [Pick.E, div_le_iff₀ (by linarith)] at h4
  rw [le_sub_comm, div_le_iff₀ (by linarith)]
  nlinarith [norm_nonneg v]

end Disk

section Lifts

/-! ## 2. Lifts through a universal covering -/

variable {X Y : Set ℂ} {P : ℂ → ℂ}

/-- a disk in `X` is evenly covered: a branch of the inverse through a given point -/
lemma _root_.MLC.Cusp.Univ.disk_section (h : Univ X P) {x : ℂ} {r : ℝ} (hr : 0 < r) (hb : ball x r ⊆ X) {z : ℂ} (hz : ‖z‖ < 1)
    (hzx : P z ∈ ball x r) : ∃ s : ℂ → ℂ, DifferentiableOn ℂ s (ball x r) ∧ MapsTo s (ball x r) (ball 0 1) ∧
      (∀ y ∈ ball x r, P (s y) = y) ∧ s (P z) = z := by
  have hr0 : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have hin : ∀ y ∈ ball x r, (y - x) / r ∈ ball (0 : ℂ) 1 := fun y hy => by
    rw [mem_ball_zero_iff, norm_div, Complex.norm_real, Real.norm_of_nonneg hr.le, div_lt_one hr, ← dist_eq_norm]
    exact hy
  have hback : ∀ y : ℂ, x + r * ((y - x) / r) = y := fun y => by field_simp; ring
  obtain ⟨F, h1, h2, h3, h4⟩ := h.lift (fun t => x + r * t) (by fun_prop) (fun t ht => hb (by
    rw [mem_ball, dist_eq_norm, add_sub_cancel_left, norm_mul, Complex.norm_real, Real.norm_of_nonneg hr.le]
    have := mem_ball_zero_iff.1 ht; nlinarith)) _ (hin _ hzx) z (mem_ball1.2 hz) (hback _).symm
  refine ⟨fun y => F ((y - x) / r), h1.comp (by fun_prop) hin, fun y hy => h2 (hin y hy), fun y hy => by
    rw [h3 _ (hin y hy), hback], h4⟩

/-- Uniqueness of lifts, for a map that is injective near each point of the first path. -/
lemma lift_eq {T : Type*} [TopologicalSpace T] {S : Set T} (hS : IsPreconnected S) {q : ℂ → ℂ} {f g : T → ℂ}
    (hf : ContinuousOn f S) (hg : ContinuousOn g S) (hq : ∀ t ∈ S, ∃ V, IsOpen V ∧ f t ∈ V ∧ InjOn q V)
    (he : ∀ t ∈ S, q (f t) = q (g t)) {t₀ : T} (ht₀ : t₀ ∈ S) (h0 : f t₀ = g t₀) : ∀ t ∈ S, f t = g t := by
  classical
  by_contra! hc
  obtain ⟨t₁, ht₁, hne⟩ := hc
  -- both sets are open in `S`
  have h1 : ∀ t ∈ S, f t = g t → ∀ᶠ s in 𝓝[S] t, f s = g s := fun t ht heq => by
    obtain ⟨V, hV, htV, hi⟩ := hq t ht
    filter_upwards [hf t ht (hV.mem_nhds htV), hg t ht (hV.mem_nhds (heq ▸ htV)), self_mem_nhdsWithin] with s h1 h2 h3
      using hi h1 h2 (he s h3)
  have h2 : ∀ t ∈ S, f t ≠ g t → ∀ᶠ s in 𝓝[S] t, f s ≠ g s := fun t ht hne =>
    ((hf t ht).prodMk_nhds (hg t ht)).eventually (isOpen_ne_fun continuous_fst continuous_snd |>.mem_nhds hne)
  have h3 : ∀ x ∈ S, ∀ y ∈ S, (f x = g x ↔ f y = g y) := by
    have key : IsLocallyConstant (fun x : S => (f x = g x : Prop)) := by
      rw [IsLocallyConstant.iff_eventually_eq]
      rintro ⟨x, hx⟩
      have : ∀ᶠ s in 𝓝[S] x, (f s = g s) = (f x = g x) := by
        by_cases h : f x = g x
        · filter_upwards [h1 x hx h] with s hs; simp [hs, h]
        · filter_upwards [h2 x hx h] with s hs; simp [hs, h]
      rw [nhdsWithin_eq_map_subtypeVal hx] at this
      exact this
    intro x hx y hy
    have := isPreconnected_iff_preconnectedSpace.1 hS
    exact iff_of_eq (key.apply_eq_of_preconnectedSpace ⟨x, hx⟩ ⟨y, hy⟩)
  exact hne ((h3 t₀ ht₀ t₁ ht₁).1 h0)

lemma _root_.MLC.Cusp.Univ.inj_near (h : Univ X P) {u : ℂ} (hu : ‖u‖ < 1) : ∃ V, IsOpen V ∧ u ∈ V ∧ InjOn P V := by
  obtain ⟨V, h1, h2, -, h3⟩ := h.local_inj (mem_ball1.2 hu)
  exact ⟨V, h1, h2, h3⟩

/-- Path lifting. -/
lemma _root_.MLC.Cusp.Univ.path_lift (h : Univ X P) (hX : IsOpen X) {γ : I → ℂ} (hγ : Continuous γ) (hγX : ∀ t, γ t ∈ X) {a : ℂ}
    (ha : ‖a‖ < 1) (haγ : P a = γ 0) : ∃ δ : I → ℂ, Continuous δ ∧ (∀ t, ‖δ t‖ < 1) ∧ (∀ t, P (δ t) = γ t) ∧ δ 0 = a := by
  classical
  choose! r hr hrX using fun x (hx : x ∈ X) => Metric.isOpen_iff.1 hX x hx
  obtain ⟨t, t0, tm, ⟨N, hN⟩, ht⟩ := exists_monotone_Icc_subset_open_cover_unitInterval (ι := X)
    (c := fun x => γ ⁻¹' ball x.1 (r x.1)) (fun x => isOpen_ball.preimage hγ)
    (fun s _ => mem_iUnion.2 ⟨⟨γ s, hγX s⟩, show γ s ∈ ball (γ s) (r (γ s)) from mem_ball_self (hr _ (hγX s))⟩)
  have key : ∀ m : ℕ, ∃ δ : I → ℂ, ContinuousOn δ (Icc 0 (t m)) ∧ (∀ s ∈ Icc 0 (t m), ‖δ s‖ < 1 ∧ P (δ s) = γ s) ∧ δ 0 = a := by
    intro m
    induction m with
    | zero => exact ⟨fun _ => a, continuousOn_const, fun s hs => by
        have : s = 0 := le_antisymm (t0 ▸ hs.2) hs.1
        rw [this]; exact ⟨ha, haγ⟩, rfl⟩
    | succ m ih =>
      obtain ⟨δ, h1, h2, h3⟩ := ih
      obtain ⟨x, hx⟩ := ht m
      have hm : t m ∈ Icc 0 (t m) := ⟨bot_le, le_rfl⟩
      have hmm : t m ≤ t (m + 1) := tm m.le_succ
      obtain ⟨s, k1, k2, k3, k4⟩ := h.disk_section (hr _ x.2) (hrX _ x.2) (h2 _ hm).1
        (by rw [(h2 _ hm).2]; exact hx ⟨le_rfl, hmm⟩)
      rw [(h2 _ hm).2] at k4
      refine ⟨fun u => if u ≤ t m then δ u else s (γ u), ?_, fun u hu => ?_, by simp [h3]⟩
      · have hsub : Icc 0 (t (m + 1)) = Icc 0 (t m) ∪ Icc (t m) (t (m + 1)) := (Icc_union_Icc_eq_Icc bot_le hmm).symm
        rw [hsub]
        refine ContinuousOn.union_of_isClosed ?_ ?_ isClosed_Icc isClosed_Icc
        · exact h1.congr fun u hu => ite_eq_left hu.2
        · have : ContinuousOn (fun u => s (γ u)) (Icc (t m) (t (m + 1))) := k1.continuousOn.comp hγ.continuousOn hx
          refine this.congr fun u hu => ?_
          rcases eq_or_lt_of_le hu.1 with h' | h'
          · simp only [← h', le_refl, ite_true, k4]
          · exact ite_eq_right (not_le.2 h')
      · by_cases hum : u ≤ t m
        · simp only [hum, ite_true]; exact h2 u ⟨hu.1, hum⟩
        · have hu' := hx ⟨(not_le.1 hum).le, hu.2⟩
          simp only [hum, ite_false]; exact ⟨mem_ball1.1 (k2 hu'), k3 _ hu'⟩
  obtain ⟨δ, h1, h2, h3⟩ := key N
  have hu : Icc 0 (t N) = univ := by rw [hN N le_rfl]; exact eq_univ_of_forall fun s => ⟨bot_le, le_top⟩
  rw [hu] at h1 h2
  exact ⟨δ, continuousOn_univ.1 h1, fun s => (h2 s (mem_univ _)).1, fun s => (h2 s (mem_univ _)).2, h3⟩

/-- Lifting a continuous map from a convex set, open or not. -/
theorem _root_.MLC.Cusp.Univ.lift_convex (h : Univ X P) (hX : IsOpen X) {K : Set ℂ} (hK : Convex ℝ K) {g : ℂ → ℂ} (hg : ContinuousOn g K)
    (hgX : MapsTo g K X) {y₀ a : ℂ} (hy₀ : y₀ ∈ K) (ha : ‖a‖ < 1) (hPa : P a = g y₀) :
    ∃ G : ℂ → ℂ, ContinuousOn G K ∧ (∀ y ∈ K, ‖G y‖ < 1) ∧ (∀ y ∈ K, P (G y) = g y) ∧ G y₀ = a := by
  classical
  have hmem : ∀ x : I × K, y₀ + ((x.1 : ℝ) : ℂ) * (x.2 - y₀) ∈ K := fun x => by
    have := hK hy₀ x.2.2 (sub_nonneg.2 x.1.2.2) x.1.2.1 (by ring)
    convert this using 1
    simp only [Complex.real_smul]; push_cast; ring
  have hc : Continuous fun x : I × K => g (y₀ + ((x.1 : ℝ) : ℂ) * (x.2 - y₀)) := hg.comp_continuous (by fun_prop) hmem
  choose δ h1 h2 h3 h4 using fun y : K => h.path_lift hX (γ := fun t : I => g (y₀ + ((t : ℝ) : ℂ) * (y - y₀)))
    (hc.comp (Continuous.prodMk_left y)) (fun t => hgX (hmem (t, y))) ha (by simp [hPa])
  -- the covering as a local homeomorphism
  let q : ball (0 : ℂ) 1 → ℂ := fun z => P z
  have hq : IsLocalHomeomorph q := by
    refine IsLocalHomeomorph.mk _ fun z => ?_
    have hs := (h.diff.analyticAt (isOpen_ball.mem_nhds z.2)).hasStrictDerivAt
    let e := (hs.hasStrictFDerivAt_equiv (h.deriv_ne z z.2)).toOpenPartialHomeomorph P
    let i := (isOpen_ball (x := (0 : ℂ)) (ε := 1)).isOpenEmbedding_subtypeVal.toOpenPartialHomeomorph (Subtype.val : ball (0 : ℂ) 1 → ℂ)
    exact ⟨i.trans e, by
      simp only [OpenPartialHomeomorph.trans_source, mem_inter_iff, mem_preimage]
      exact ⟨mem_univ _, HasStrictFDerivAt.mem_toOpenPartialHomeomorph_source _⟩, fun x _ => rfl⟩
  have hcont := hq.continuous_lift (T2Space.isSeparatedMap _) (A := K) ⟨_, hc⟩
    (g := fun x => ⟨δ x.2 x.1, mem_ball1.2 (h2 _ _)⟩) (by ext x; exact h3 _ _)
    (by
      have : (fun y : K => (⟨δ y 0, mem_ball1.2 (h2 _ _)⟩ : ball (0 : ℂ) 1)) = fun _ => ⟨a, mem_ball1.2 ha⟩ := funext fun y => Subtype.ext (h4 y)
      change Continuous (fun y : K => (⟨δ y 0, mem_ball1.2 (h2 _ _)⟩ : ball (0 : ℂ) 1))
      rw [this]; exact continuous_const) (fun y => (h1 y).subtype_mk _)
  let G : ℂ → ℂ := fun y => if hy : y ∈ K then δ ⟨y, hy⟩ 1 else 0
  have hG : ∀ y (hy : y ∈ K), G y = δ ⟨y, hy⟩ 1 := fun y hy => dite_eq_left hy
  refine ⟨G, ?_, fun y hy => by rw [hG y hy]; exact h2 _ _, fun y hy => by rw [hG y hy, h3]; simp, ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    have : K.domRestrict G = fun y => δ y 1 := funext fun y => hG y y.2
    rw [this]
    exact continuous_subtypeVal.comp (hcont.comp (Continuous.prodMk_right (1 : I)))
  · rw [hG y₀ hy₀, ← h4 ⟨y₀, hy₀⟩]
    have : (fun t : I => δ ⟨y₀, hy₀⟩ t) = fun _ => δ ⟨y₀, hy₀⟩ 0 := funext fun t =>
      lift_eq (S := univ) isPreconnected_univ (q := P) (h1 _).continuousOn continuousOn_const (fun t _ => h.inj_near (h2 _ _))
        (fun t _ => by simp only [h3]; simp) (mem_univ 0) rfl t (mem_univ _)
    exact congrFun this 1

/-- Two universal coverings of the same domain differ by an isometry. -/
lemma transfer {P Q : ℂ → ℂ} (hP : Univ X P) (hQ : Univ X Q) {a b : ℂ} (ha : ‖a‖ < 1) (hb : ‖b‖ < 1) (hab : Q b = P a) :
    ∃ T : ℂ → ℂ, DifferentiableOn ℂ T (ball 0 1) ∧ MapsTo T (ball 0 1) (ball 0 1) ∧ (∀ z : ℂ, ‖z‖ < 1 → Q (T z) = P z) ∧ T a = b ∧
      ∀ x y : ℂ, ‖x‖ < 1 → ‖y‖ < 1 → dd (T x) (T y) = dd x y := by
  obtain ⟨T, h1, h2, h3, h4⟩ := hQ.lift P hP.diff hP.maps a (mem_ball1.2 ha) b (mem_ball1.2 hb) hab
  obtain ⟨S, k1, k2, k3, k4⟩ := hP.lift Q hQ.diff hQ.maps b (mem_ball1.2 hb) a (mem_ball1.2 ha) hab.symm
  have hid : EqOn (fun z => S (T z)) (fun z => z) (ball 0 1) :=
    hP.lift_unique (F := fun z => S (T z)) (G := fun z => z) (k1.comp h1 h2) differentiableOn_id (fun z hz => k2 (h2 hz))
      (fun z hz => by rw [k3 _ (h2 hz), h3 z hz]) (mem_ball1.2 ha) (by simp only [h4, k4])
  refine ⟨T, h1, h2, fun z hz => h3 z (mem_ball1.2 hz), h4, fun x y hx hy => le_antisymm (dd_map h1 h2 hx hy) ?_⟩
  have := dd_map k1 k2 (mem_ball1.1 (h2 (mem_ball1.2 hx))) (mem_ball1.1 (h2 (mem_ball1.2 hy)))
  rwa [show S (T x) = x from hid (mem_ball1.2 hx), show S (T y) = y from hid (mem_ball1.2 hy)] at this

/-- Composition with the covering `z ↦ z² + c`, whose critical value is a puncture. -/
lemma univ_sq {c : ℂ} {F : Set ℂ} (hc : c ∈ F) (h : Univ (pre c F)ᶜ P) : Univ Fᶜ fun z => P z ^ 2 + c := by
  have hd : ∀ z : ℂ, ‖z‖ < 1 → HasDerivAt (fun z => P z ^ 2 + c) (2 * P z * deriv P z) z := fun z hz => by
    simpa using ((h.diff.differentiableAt (isOpen_ball.mem_nhds (mem_ball1.2 hz))).hasDerivAt.fun_pow 2).add_const c
  refine ⟨(h.diff.pow 2).add_const c, fun z hz hz' => h.maps hz hz', fun z hz => ?_, fun f hf hfm a ha b hb hab => ?_⟩
  · rw [(hd z (mem_ball1.1 hz)).deriv]
    refine mul_ne_zero (mul_ne_zero two_ne_zero fun h0 => h.maps hz ?_) (h.deriv_ne z hz)
    change P z ^ 2 + c ∈ F; rw [h0]; simpa using hc
  · obtain ⟨g, h1, -, h3, h4⟩ := (cov_sq c hc).lift isOpen_ball (convex_ball 0 1) hf hfm ha (mem_univ (P b)) hab
    obtain ⟨G, k1, k2, k3, k4⟩ := h.lift g h1 (fun z hz hz' => hfm hz (by rw [← h3 z hz]; exact hz')) a ha b hb h4.symm
    exact ⟨G, k1, k2, fun z hz => by rw [k3 z hz, h3 z hz], k4⟩

end Lifts
end MLC.ArmLoop

end PartA
