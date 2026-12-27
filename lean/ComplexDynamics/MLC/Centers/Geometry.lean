/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Green
public import MLC.Centers.Corrections

@[expose] public section

/-! # Centers, Geometry

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers

variable {x y z x' y' : ℂ} {U V : Set ℂ} {ρ : ℂ → ℝ}

/-! ## Lemma 10.6: the geometric core -/

lemma short_of_eq {γ : Path x y} {γ' : Path x' y'} {ℓ : ℝ} (h : ∀ t, γ t = γ' t) (hs : Short U ρ γ ℓ) : Short U ρ γ' ℓ :=
  (cls_iff (g := fun t => γ' t) γ' fun _ => rfl).1 ((cls_iff (g := fun t => γ' t) γ h).2 hs)

lemma symm_ap (γ : Path x y) (s : I) : γ.symm s = γ (σ s) := rfl

lemma clip_sub (s s' : ℝ) : |max 0 (min 1 s) - max 0 (min 1 s')| ≤ |s - s'| := by
  rw [max_def, max_def, min_def, min_def]
  split_ifs <;> rw [abs_le] <;> constructor <;> cases abs_cases (s - s') <;> linarith

/-- the partition `i/N` -/
noncomputable def unif (N : ℕ) (i : ℕ) : ℝ := min 1 (i / N)

lemma unif_mono (N : ℕ) : Monotone (unif N) := fun i j h => by
  unfold unif; gcongr

lemma unif_zero (N : ℕ) : unif N 0 = 0 := by simp [unif]

lemma unif_self {N : ℕ} (hN : 0 < N) : unif N N = 1 := by
  have : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  simp [unif, this]

lemma unif_diff {N : ℕ} (hN : 0 < N) (i : ℕ) {s : ℝ} (hs : s ∈ Icc (unif N i) (unif N (i + 1))) : |s - unif N i| ≤ 1 / N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  rw [abs_of_nonneg (by linarith [hs.1])]
  have h1 := hs.2
  have h2 : unif N (i + 1) ≤ unif N i + 1 / N := by
    unfold unif
    rw [min_add]
    refine le_min ((min_le_left _ _).trans (by have : 0 ≤ 1 / (N : ℝ) := by positivity
                                               linarith)) ((min_le_right _ _).trans (le_of_eq ?_))
    push_cast; ring
  linarith

/-- modulus of continuity of a concatenation -/
lemma trans_mod (γ : Path x y) (γ' : Path y z) {δ ω : ℝ} (h : ∀ s s' : ℝ, |s - s'| ≤ 2 * δ → ‖γ.extend s - γ.extend s'‖ ≤ ω)
    (h' : ∀ s s' : ℝ, |s - s'| ≤ 2 * δ → ‖γ'.extend s - γ'.extend s'‖ ≤ ω) (s s' : ℝ) (hs : |s - s'| ≤ δ) :
    ‖(γ.trans γ').extend s - (γ.trans γ').extend s'‖ ≤ 2 * ω := by
  have h1 : (γ.trans γ').extend = fun t => γ.extend (2 * t) + γ'.extend (2 * t - 1) - y := by
    funext t
    rw [extend_trans]
    split_ifs with h
    · rw [Path.extend_of_le_zero γ' (by linarith)]; ring
    · rw [Path.extend_of_one_le γ (by linarith)]; ring
  have e : ∀ a : ℝ, |2 * s - a - (2 * s' - a)| ≤ 2 * δ := fun a => by
    rw [show 2 * s - a - (2 * s' - a) = 2 * (s - s') by ring, abs_mul, abs_two]; linarith
  have h2 := h (2 * s) (2 * s') (by simpa using e 0)
  have h3 := h' (2 * s - 1) (2 * s' - 1) (e 1)
  rw [h1]
  calc _ = ‖(γ.extend (2 * s) - γ.extend (2 * s')) + (γ'.extend (2 * s - 1) - γ'.extend (2 * s' - 1))‖ := by congr 1; ring
    _ ≤ _ := (norm_add_le _ _).trans (by linarith)

/-- `Ψ` is a conformal map of the disk onto a Jordan domain, extended to the closed disk -/
structure JordanChart (Ψ : ℂ → ℂ) : Prop where
  cont : ContinuousOn Ψ (closedBall 0 1)
  inj : InjOn Ψ (closedBall 0 1)
  diff : DifferentiableOn ℂ Ψ (ball 0 1)

lemma JordanChart.inj' {Ψ : ℂ → ℂ} (h : JordanChart Ψ) : InjOn Ψ (ball 0 1) := h.inj.mono ball_subset_closedBall

/-- **PROVED** (`Mori.qcDisk`; Mori's theorem: normalized `K`-quasiconformal maps of the disk are uniformly Hölder continuous,
[Lehto-Virtanen, Theorem II.3.2]; [Ahlfors, Lectures, Section III.C]; conformal invariance of the dilatation; and compactness for the
normalization with points of modulus at most `1/3` instead of `0`). This is the "compact family" in the proof of Lemma 10.6. -/
def QcDisk : Prop := ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧ ∀ h : ℂ ≃ₜ ℂ, Qc 3 h → ∀ Ψ Ψ' : ℂ → ℂ, JordanChart Ψ → JordanChart Ψ' →
  h '' (Ψ '' closedBall 0 1) = Ψ' '' closedBall 0 1 → ∀ p p' : ℂ, ‖p‖ ≤ 1 / 3 → ‖p'‖ ≤ 1 / 3 → h (Ψ p) = Ψ' p' →
    ∀ a ∈ closedBall (0 : ℂ) 1, ∀ b ∈ closedBall (0 : ℂ) 1, ∀ a' ∈ closedBall (0 : ℂ) 1, ∀ b' ∈ closedBall (0 : ℂ) 1,
      h (Ψ a) = Ψ' a' → h (Ψ b) = Ψ' b' → ‖a - b‖ ≤ δ → ‖a' - b'‖ ≤ ε

/-- the radius of argument `u` from modulus `q` to modulus `1` -/
noncomputable def rd (q : ℝ) (u : ℂ) (t : ℝ) : ℂ := ((q + (1 - q) * t : ℝ) : ℂ) * u

lemma rd_zero (q : ℝ) (u : ℂ) : rd q u 0 = q * u := by simp [rd]
lemma rd_one (q : ℝ) (u : ℂ) : rd q u 1 = u := by simp [rd]

lemma rd_norm {q : ℝ} (hq : 0 ≤ q) (hq1 : q ≤ 1) {u : ℂ} (hu : ‖u‖ = 1) {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) : q ≤ ‖rd q u t‖ ∧ ‖rd q u t‖ ≤ 1 := by
  have h1 : 0 ≤ (1 - q) * t := mul_nonneg (by linarith) ht.1
  rw [rd, norm_mul, hu, mul_one, norm_real, Real.norm_of_nonneg (by linarith)]
  exact ⟨by linarith, by nlinarith [ht.2]⟩

lemma rd_mem {q : ℝ} (hq : 0 ≤ q) (hq1 : q ≤ 1) {u : ℂ} (hu : ‖u‖ = 1) (t : I) : rd q u t ∈ closedBall (0 : ℂ) 1 :=
  mem_closedBall_zero_iff.2 (rd_norm hq hq1 hu t.2).2

lemma rd_sub {q : ℝ} (hq : 0 ≤ q) (hq1 : q ≤ 1) {u : ℂ} (hu : ‖u‖ = 1) (s s' : ℝ) : ‖rd q u s - rd q u s'‖ ≤ |s - s'| := by
  have : rd q u s - rd q u s' = (((1 - q) * (s - s') : ℝ) : ℂ) * u := by simp only [rd]; push_cast; ring
  rw [this, norm_mul, hu, mul_one, norm_real, Real.norm_eq_abs, abs_mul, abs_of_nonneg (by linarith : 0 ≤ 1 - q)]
  exact mul_le_of_le_one_left (abs_nonneg _) (by linarith)

/-- the image of a radius in the closed chart -/
noncomputable def JordanChart.rad {Ψ : ℂ → ℂ} (h : JordanChart Ψ) {q : ℝ} (hq : 0 ≤ q) (hq1 : q ≤ 1) {u : ℂ} (hu : ‖u‖ = 1) :
    Path (Ψ (q * u)) (Ψ u) :=
  ⟨⟨fun t => Ψ (rd q u t), h.cont.comp_continuous (by unfold rd; fun_prop) (rd_mem hq hq1 hu)⟩, by simp [rd_zero], by simp [rd_one]⟩

/-- **Lemma 10.6, geometric core.** `h` has dilatation at most `3` and takes the closed chart `Ψ'` to the closed chart `Ψ''`, the marks `E` to
`h(E)`, the only mark `Ψ'(p')` in the first chart to `Ψ''(p'')`, `|p'|, |p''| ≤ 1/3`, and the landing point to the landing point. -/
theorem core_10_6 (hQ : QSmall) (hD : QcDisk) : ∃ C : ℝ, 1 ≤ C ∧ ∀ h : ℂ ≃ₜ ℂ, Qc 3 h → ∀ (Ψ Ψ' : ℂ → ℂ) (hΨ : JordanChart Ψ)
    (hΨ' : JordanChart Ψ'), h '' (Ψ '' ball 0 1) = Ψ' '' ball 0 1 → h '' (Ψ '' closedBall 0 1) = Ψ' '' closedBall 0 1 →
    ∀ p p' : ℂ, ‖p‖ ≤ 1 / 3 → ‖p'‖ ≤ 1 / 3 → h (Ψ p) = Ψ' p' → ∀ E : Set ℂ, E.Finite → Ψ p ∈ E →
    (∀ b ∈ closedBall (0 : ℂ) 1, b ≠ p → Ψ b ∉ E) → ∀ (u u' : ℂ) (hu : ‖u‖ = 1) (hu' : ‖u'‖ = 1), h (Ψ u) = Ψ' u' →
    ∀ (y : ℂ) (R : Path (Ψ u) y) (R' : Path (Ψ' u') (h y)), (∀ t, R' t = h (R t)) → (∀ t, R t ∉ E) → ∀ ℓ : ℝ, 0 ≤ ℓ →
      Short Eᶜ (ed E) ((hΨ.rad (q := 1 / 2) (by norm_num) (by norm_num) hu).trans R) ℓ →
        Short (h '' E)ᶜ (ed (h '' E)) ((hΨ'.rad (q := 1 / 2) (by norm_num) (by norm_num) hu').trans R') (C * (1 + ℓ)) := by
  obtain ⟨C, hC, h105⟩ := lemma_10_5_a hQ
  obtain ⟨δ₀, hδ₀, hm0⟩ := hD (1 / 7) (by norm_num)
  set η := min δ₀ (1 / 6) with hη
  have hη0 : 0 < η := by positivity
  have hη6 : η ≤ 1 / 6 := min_le_right _ _
  have hηδ : η ≤ δ₀ := min_le_left _ _
  obtain ⟨δ₁, hδ₁, hm1⟩ := hD (η / 128) (by positivity)
  set δ := min δ₁ (η / 128) with hδ
  have hδ0 : 0 < δ := by positivity
  obtain ⟨N, hN⟩ := exists_nat_gt (2 / δ)
  have hN0 : (0 : ℝ) < N := lt_trans (by positivity) hN
  have hN' : 0 < N := by exact_mod_cast hN0
  have hNδ : 2 * (1 / (N : ℝ)) ≤ δ := by rw [div_lt_iff₀ hδ0] at hN; rw [mul_one_div, div_le_iff₀ hN0]; linarith
  refine ⟨16 * N + C, by linarith, ?_⟩
  intro h hh Ψ Ψ' hΨ hΨ' hb hcb p p' hp hp' hpp E hEf hpE hE u u' hu hu' huu y R R' hR hRE ℓ hℓ hS
  have hE'n : (h '' E).Nonempty := ⟨_, mem_image_of_mem h hpE⟩
  have hp1 : p ∈ closedBall (0 : ℂ) 1 := mem_closedBall_zero_iff.2 (by linarith)
  have hp1' : p' ∈ closedBall (0 : ℂ) 1 := mem_closedBall_zero_iff.2 (by linarith)
  -- the map `g` in the charts
  have hg : ∀ b, ∃ b', b ∈ closedBall (0 : ℂ) 1 → b' ∈ closedBall (0 : ℂ) 1 ∧ h (Ψ b) = Ψ' b' := fun b => by
    by_cases hb1 : b ∈ closedBall (0 : ℂ) 1
    · have : h (Ψ b) ∈ Ψ' '' closedBall 0 1 := hcb ▸ mem_image_of_mem h (mem_image_of_mem Ψ hb1)
      obtain ⟨b', h1, h2⟩ := this
      exact ⟨b', fun _ => ⟨h1, h2.symm⟩⟩
    · exact ⟨0, fun h => absurd h hb1⟩
  choose g hg using hg
  have hgm := fun b hb => (hg b hb).1
  have hge := fun b hb => (hg b hb).2
  have hu1 : u ∈ closedBall (0 : ℂ) 1 := mem_closedBall_zero_iff.2 hu.le
  have hgu : g u = u' := hΨ'.inj (hgm u hu1) (mem_closedBall_zero_iff.2 hu'.le) (by rw [← hge u hu1, huu])
  have hmod : ∀ a ∈ closedBall (0 : ℂ) 1, ∀ b ∈ closedBall (0 : ℂ) 1, ‖a - b‖ ≤ δ₁ → ‖g a - g b‖ ≤ η / 128 := fun a ha b hb' =>
    hm1 h hh Ψ Ψ' hΨ hΨ' hcb p p' hp hp' hpp a ha b hb' _ (hgm a ha) _ (hgm b hb') (hge a ha) (hge b hb')
  have hcb' : h.symm '' (Ψ' '' closedBall 0 1) = Ψ '' closedBall 0 1 := by rw [← hcb, ← image_comp]; simp
  have hinv : ∀ a ∈ closedBall (0 : ℂ) 1, ∀ b ∈ closedBall (0 : ℂ) 1, ∀ a' ∈ closedBall (0 : ℂ) 1, ∀ b' ∈ closedBall (0 : ℂ) 1,
      h (Ψ a) = Ψ' a' → h (Ψ b) = Ψ' b' → ‖a' - b'‖ ≤ δ₀ → ‖a - b‖ ≤ 1 / 7 := fun a ha b hb' a' ha' b'' hb'' h1 h2 h3 =>
    hm0 h.symm hh.symm Ψ' Ψ hΨ' hΨ hcb' p' p hp' hp (by rw [← hpp]; simp) a' ha' b'' hb'' a ha b hb' (by rw [← h1]; simp)
      (by rw [← h2]; simp) h3
  have hgc : ContinuousOn g (closedBall 0 1) := by
    refine Metric.continuousOn_iff.2 fun b hb' ε hε => ?_
    obtain ⟨δ', hδ', h1⟩ := hD (ε / 2) (by positivity)
    refine ⟨δ', hδ', fun a ha hab => ?_⟩
    rw [dist_eq_norm] at hab ⊢
    have := h1 h hh Ψ Ψ' hΨ hΨ' hcb p p' hp hp' hpp a ha b hb' _ (hgm a ha) _ (hgm b hb') (hge a ha) (hge b hb') hab.le
    linarith
  have hq0 : (0 : ℝ) ≤ 1 / 2 := by norm_num
  have hq1 : (1 / 2 : ℝ) ≤ 1 := by norm_num
  -- the correction in the second chart
  let κ₁ : Path (((1 / 2 : ℝ) : ℂ) * u') u' := ⟨⟨fun t => rd (1 / 2) u' t, by unfold rd; fun_prop⟩, by simp [rd_zero], by simp [rd_one]⟩
  let κ₂ : Path (g (((1 / 2 : ℝ) : ℂ) * u)) u' := ⟨⟨fun t => g (rd (1 / 2) u t),
    hgc.comp_continuous (by unfold rd; fun_prop) (rd_mem hq0 hq1 hu)⟩, by simp [rd_zero], by simp [rd_one, hgu]⟩
  have hκ₁ : ∀ t : I, κ₁ t = rd (1 / 2) u' t := fun t => rfl
  have hκ₂ : ∀ t : I, κ₂ t = g (rd (1 / 2) u t) := fun t => rfl
  have hfar : ∀ q ∈ closedBall (0 : ℂ) 1, 1 / 2 ≤ ‖q‖ → η ≤ ‖g q - p'‖ := fun q hq hq2 => by
    by_contra! hcon
    have h1 := hinv q hq p hp1 _ (hgm q hq) _ hp1' (hge q hq) hpp (hcon.le.trans hηδ)
    have h2 := norm_sub_norm_le q p
    linarith
  have hκm : ∀ t, η ≤ ‖(κ₁.trans κ₂.symm) t - p'‖ ∧ (κ₁.trans κ₂.symm) t ∈ closedBall (0 : ℂ) 1 := fun t => by
    rw [Path.trans_apply]
    split_ifs with h1
    · rw [hκ₁]
      refine ⟨?_, rd_mem hq0 hq1 hu' _⟩
      have h2 := (rd_norm hq0 hq1 hu' (⟨2 * (t : ℝ), (unitInterval.mul_pos_mem_iff two_pos).2 ⟨t.2.1, h1⟩⟩ : I).2).1
      have h3 := norm_sub_norm_le (rd (1 / 2) u' (⟨2 * (t : ℝ), (unitInterval.mul_pos_mem_iff two_pos).2 ⟨t.2.1, h1⟩⟩ : I)) p'
      linarith
    · rw [symm_ap, hκ₂]
      exact ⟨hfar _ (rd_mem hq0 hq1 hu _) (rd_norm hq0 hq1 hu (σ _).2).1, hgm _ (rd_mem hq0 hq1 hu _)⟩
  have hκm' : ∀ t, (κ₁.trans κ₂.symm) t ∈ closedBall (0 : ℂ) 1 \ {p'} := fun t => ⟨(hκm t).2, fun h1 => by
    have h2 := (hκm t).1
    rw [mem_singleton_iff.1 h1, sub_self, norm_zero] at h2; linarith⟩
  have hhalf : ((1 / 2 : ℝ) : ℂ) * u ∈ closedBall (0 : ℂ) 1 := by
    have := rd_mem hq0 hq1 hu 0; rwa [Icc.coe_zero, rd_zero] at this
  have hend : ‖g (((1 / 2 : ℝ) : ℂ) * u)‖ ≤ 1 - η / 2 := by
    by_contra! hcon
    set q := g (((1 / 2 : ℝ) : ℂ) * u) with hq
    have hq2 : 0 < ‖q‖ := by linarith
    have hqm : ‖q‖ ≤ 1 := mem_closedBall_zero_iff.1 (hgm _ hhalf)
    -- the point of the circle on the radius of `q`
    have hv1 : ‖rad' 1 q‖ = 1 := norm_rad' zero_le_one (norm_pos_iff.1 hq2)
    have hv2 : ‖q - rad' 1 q‖ ≤ δ₀ := by
      have h1 : q - rad' 1 q = (((‖q‖ - 1) / ‖q‖ : ℝ) : ℂ) * q := by
        have : (‖q‖ : ℂ) ≠ 0 := by exact_mod_cast hq2.ne'
        rw [rad']; push_cast; field_simp
      rw [h1, norm_mul, norm_real, Real.norm_eq_abs, abs_div, abs_of_pos hq2, div_mul_cancel₀ _ hq2.ne', abs_of_nonpos (by linarith)]
      linarith
    have hv3 : rad' 1 q ∈ closedBall (0 : ℂ) 1 := mem_closedBall_zero_iff.2 hv1.le
    have h2 : Ψ' (rad' 1 q) ∈ h '' (Ψ '' closedBall 0 1) := by rw [hcb]; exact mem_image_of_mem _ hv3
    obtain ⟨_, ⟨v, hv, rfl⟩, h3⟩ := h2
    have hvn : 1 ≤ ‖v‖ := by
      by_contra! h4
      have h5 : Ψ' (rad' 1 q) ∈ Ψ' '' ball 0 1 := by
        rw [← hb, ← h3]; exact mem_image_of_mem h (mem_image_of_mem Ψ (mem_ball_zero_iff.2 h4))
      obtain ⟨v', hv', h6⟩ := h5
      rw [hΨ'.inj (ball_subset_closedBall hv') hv3 h6, mem_ball_zero_iff, hv1] at hv'
      exact lt_irrefl _ hv'
    have h7 := hinv _ hhalf v hv _ (hgm _ hhalf) _ hv3 (hge _ hhalf) h3 hv2
    have h8 := norm_sub_norm_le v (((1 / 2 : ℝ) : ℂ) * u)
    rw [norm_mul, hu, norm_real, norm_sub_rev] at h8
    norm_num at h8
    norm_num at h7
    linarith
  have hproj : ∀ s : ℝ, ∃ t : I, (∀ (a b : ℂ) (γ : Path a b), γ.extend s = γ t) ∧ (t : ℝ) = max 0 (min 1 s) := fun s =>
    ⟨projIcc 0 1 zero_le_one s, fun a b γ => rfl, rfl⟩
  have hprojd := clip_sub
  have hmod' := trans_mod κ₁ κ₂.symm (δ := 1 / N) (ω := η / 128) (fun s s' hs => by
      obtain ⟨t, h1, h2⟩ := hproj s
      obtain ⟨t', h1', h2'⟩ := hproj s'
      rw [h1, h1', hκ₁, hκ₁]
      refine (rd_sub hq0 hq1 hu' _ _).trans ?_
      rw [h2, h2']
      exact (hprojd s s').trans (hs.trans (hNδ.trans (min_le_right _ _)))) (fun s s' hs => by
      rw [Path.extend_symm_apply, Path.extend_symm_apply]
      obtain ⟨t, h1, h2⟩ := hproj (1 - s)
      obtain ⟨t', h1', h2'⟩ := hproj (1 - s')
      rw [h1, h1', hκ₂, hκ₂]
      refine hmod _ (rd_mem hq0 hq1 hu _) _ (rd_mem hq0 hq1 hu _) ((rd_sub hq0 hq1 hu _ _).trans ?_)
      rw [h2, h2']
      refine (hprojd _ _).trans (le_trans (le_of_eq ?_) (hs.trans (hNδ.trans (min_le_left _ _))))
      rw [show 1 - s - (1 - s') = -(s - s') by ring, abs_neg])
  have hEE : ∀ b ∈ closedBall (0 : ℂ) 1, b ≠ p' → Ψ' b ∉ h '' E := by
    rintro b hb' hbp ⟨e, he, h1⟩
    have h2 : h e ∈ h '' (Ψ '' closedBall 0 1) := by rw [hcb, h1]; exact mem_image_of_mem _ hb'
    obtain ⟨_, ⟨q, hq, rfl⟩, h3⟩ := h2
    have h4 := h.injective h3
    by_cases hqp : q = p
    · subst hqp
      exact hbp (hΨ'.inj hb' hp1' (by rw [← h1, ← h3, hpp]))
    · exact hE q hq hqp (h4 ▸ he)
  have key := disk_short hΨ'.cont hΨ'.diff hΨ'.inj' hE'n (P := {p'}) hEE (κ₁.trans κ₂.symm) hκm' hη0 (by linarith)
    (by rintro t _ rfl; exact (hκm t).1)
    (by rw [norm_mul, hu', norm_real]; norm_num; linarith) hend (unif_mono N) (unif_zero N) (unif_self hN') fun i _ s hs => by
      have := hmod' s (unif N i) (unif_diff hN' i hs); linarith
  -- the image of the first path
  let α : Path (h (Ψ (((1 / 2 : ℝ) : ℂ) * u))) (Ψ' u') := ((hΨ.rad hq0 hq1 hu).map h.continuous).cast rfl huu.symm
  have hα : ∀ t, α t = h (Ψ (rd (1 / 2) u t)) := fun t => rfl
  have key2 : Short (h '' E)ᶜ (ed (h '' E)) ((hΨ'.rad hq0 hq1 hu').trans α.symm) (16 * N) := by
    refine short_of_eq (fun t => ?_) key
    change Ψ' ((κ₁.trans κ₂.symm) t) = _
    rw [Path.trans_apply, Path.trans_apply]
    split_ifs with h1
    · rfl
    · rw [symm_ap, symm_ap, hκ₂, hα, hge _ (rd_mem hq0 hq1 hu _)]
  have hmap : ∀ t, ((hΨ.rad hq0 hq1 hu).trans R).map h.continuous t = α.trans R' t := fun t => by
    rw [Path.map_coe, Function.comp_apply, Path.trans_apply, Path.trans_apply]
    split_ifs
    · rfl
    · rw [hR]
  have hmaps : MapsTo h Eᶜ (h '' E)ᶜ := fun w hw hw' => hw (h.injective.mem_set_image.1 hw')
  have key3 : Short (h '' E)ᶜ (ed (h '' E)) (α.trans R') (C * (1 + ℓ)) := by
    obtain ⟨ϖ, h1, h2, h3⟩ := hS
    refine short_of_eq hmap ((h105 h hh E hEf ⟨_, hpE⟩ _ _ ϖ h1 h2.right ℓ hℓ h3).congr ?_)
    exact h2.image h.continuous.continuousOn hmaps (fun t => rfl) fun t => rfl
  have hav1 : ∀ t : I, Ψ (rd (1 / 2) u t) ∉ E := fun t => hE _ (rd_mem hq0 hq1 hu t) fun h1 => by
    have := (rd_norm hq0 hq1 hu t.2).1; rw [h1] at this; linarith
  refine (key2.change key3 (by positivity) (by positivity) (fun t => ?_) (fun t => hmaps (hav1 t)) fun t => ?_).mono ?_
  · refine hEE _ (rd_mem hq0 hq1 hu' t) fun h1 => ?_
    have := (rd_norm hq0 hq1 hu' t.2).1; rw [h1] at this; linarith
  · rw [hR]; exact hmaps (hRE t)
  · nlinarith

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## The Böttcher coordinate at infinity and Lemma 10.6 -/

/-- holomorphic motions given by an indexed family -/
theorem motion_idx (hM : MotionExt) {J : Type} [Nonempty J] (P : J → ℂ → ℂ) {μ₀ : ℂ} {R : ℝ} (hR : 0 < R)
    (hd : ∀ o, DifferentiableOn ℂ (P o) (ball μ₀ R)) (hi : ∀ μ ∈ ball μ₀ R, Function.Injective fun o => P o μ) :
    ∃ H : ℂ → ℂ ≃ₜ ℂ, (∀ o, ∀ μ ∈ ball μ₀ R, H μ (P o μ₀) = P o μ) ∧ ∀ μ : ℂ, ‖μ - μ₀‖ ≤ R / 2 → Qc 3 (H μ) := by
  have hinv : ∀ o, Function.invFun (fun o => P o μ₀) (P o μ₀) = o := Function.leftInverse_invFun (hi μ₀ (mem_ball_self hR))
  obtain ⟨H, hH, -, -, -, hHq⟩ := hM (range fun o => P o μ₀) μ₀ R (fun μ a => P (Function.invFun (fun o => P o μ₀) a) μ) hR
    (by rintro _ ⟨o, rfl⟩; simp only [hinv]; exact hd o)
    (by rintro μ hμ _ ⟨o, rfl⟩ _ ⟨o', rfl⟩ h; simp only [hinv] at h; rw [hi μ hμ h])
    (by rintro _ ⟨o, rfl⟩; simp only [hinv])
  exact ⟨H, fun o μ hμ => by rw [hH _ ⟨o, rfl⟩ μ hμ]; simp only [hinv], hHq⟩

/-- the interior of the filled Julia set -/
noncomputable def intK (c : ℂ) : Set ℂ := interior {z | Gr c z = 0}

/-- **The situation of Lemma 10.6 at one parameter** `c`: `Ψ` is the closed chart of the immediate basin of `0`, `E` the set of marks, of which
exactly one, `Ψ(p)`, lies in the basin, with `|p| ≤ 1/3`; `Ψ(u)` is the landing point of the external ray and `R` runs along this ray from `Ψ(u)` to
its point `y`; `w t` is the Böttcher coordinate of `R t`. -/
structure Lay (Y : ℂ → ℂ → ℂ) (c : ℂ) (E : Set ℂ) (w : I → ℂ) (Ψ : ℂ → ℂ) (p u y : ℂ) (R : Path (Ψ u) y) : Prop where
  chart : JordanChart Ψ
  img : Ψ '' ball 0 1 = basin c 0
  hp : ‖p‖ ≤ 1 / 3
  pE : Ψ p ∈ E
  fin : E.Finite
  int : E ⊆ intK c
  only : ∀ e ∈ E, e ∈ basin c 0 → e = Ψ p
  hu : ‖u‖ = 1
  ray : ∀ t : I, 0 < t → R t = Y (w t) c

/-- the class of `β_c` has a representative of `E`-length at most `ℓ` -/
def Lay.S {Y : ℂ → ℂ → ℂ} {c : ℂ} {E : Set ℂ} {w : I → ℂ} {Ψ : ℂ → ℂ} {p u y : ℂ} {R : Path (Ψ u) y} (L : Lay Y c E w Ψ p u y R) (ℓ : ℝ) : Prop :=
  Short Eᶜ (ed E) ((L.chart.rad (q := 1 / 2) (by norm_num) (by norm_num) L.hu).trans R) ℓ

namespace Lay
variable {Y : ℂ → ℂ → ℂ} {c : ℂ} {E : Set ℂ} {w : I → ℂ} {Ψ : ℂ → ℂ} {p u y : ℂ} {R : Path (Ψ u) y}

lemma closed_img (L : Lay Y c E w Ψ p u y R) : Ψ '' closedBall 0 1 = closure (Ψ '' ball 0 1) := by
  refine Subset.antisymm ?_ (closure_minimal (image_mono ball_subset_closedBall)
    ((isCompact_closedBall _ _).image_of_continuousOn L.chart.cont).isClosed)
  rw [← closure_ball (0 : ℂ) one_ne_zero]
  exact ContinuousOn.image_closure (by rw [closure_ball (0 : ℂ) one_ne_zero]; exact L.chart.cont)

/-- the interior of the filled Julia set meets the closed basin only in the basin -/
lemma mem_ball_of (L : Lay Y c E w Ψ p u y R) {b : ℂ} (hb : b ∈ closedBall (0 : ℂ) 1) (h : Ψ b ∈ intK c) : b ∈ ball (0 : ℂ) 1 := by
  have h0 : basin c 0 = connectedComponentIn (intK c) (Ψ p) := by
    have hpb : Ψ p ∈ basin c 0 := by
      rw [← L.img]; exact mem_image_of_mem _ (mem_ball_zero_iff.2 (by linarith [L.hp]))
    exact connectedComponentIn_eq hpb
  have hpb : p ∈ ball (0 : ℂ) 1 := mem_ball_zero_iff.2 (by linarith [L.hp])
  have h1 : IsPreconnected (insert (Ψ b) (Ψ '' ball 0 1)) := by
    refine IsPreconnected.subset_closure (s := Ψ '' ball 0 1) ?_ (subset_insert _ _) (insert_subset ?_ subset_closure)
    · exact ((convex_ball (0 : ℂ) 1).isPreconnected).image _ L.chart.diff.continuousOn
    · rw [← L.closed_img]; exact mem_image_of_mem _ hb
  have h2 : insert (Ψ b) (Ψ '' ball 0 1) ⊆ connectedComponentIn (intK c) (Ψ p) :=
    h1.subset_connectedComponentIn (mem_insert_of_mem _ (mem_image_of_mem _ hpb))
      (insert_subset h (by rw [L.img, h0]; exact connectedComponentIn_subset _ _))
  have h3 := h2 (mem_insert _ _)
  rw [← h0, ← L.img] at h3
  obtain ⟨b', hb', h4⟩ := h3
  rwa [← L.chart.inj (ball_subset_closedBall hb') hb h4]

lemma marks_only (L : Lay Y c E w Ψ p u y R) {b : ℂ} (hb : b ∈ closedBall (0 : ℂ) 1) (hbp : b ≠ p) : Ψ b ∉ E := fun h => by
  have h1 := L.mem_ball_of hb (L.int h)
  have h2 := L.only _ h (by rw [← L.img]; exact mem_image_of_mem _ h1)
  exact hbp (L.chart.inj hb (mem_closedBall_zero_iff.2 (by linarith [L.hp])) h2)

lemma ray_notMem (L : Lay Y c E w Ψ p u y R) (hY : Ext Y) (h0 : Gr c 0 = 0) (hw : ∀ t : I, 0 < t → 1 < ‖w t‖) (t : I) : R t ∉ E := by
  rcases eq_or_ne t 0 with rfl | ht
  · rw [R.source]
    refine L.marks_only (mem_closedBall_zero_iff.2 L.hu.le) fun h => ?_
    have := L.hp; rw [← h, L.hu] at this; norm_num at this
  · have ht' : 0 < t := lt_of_le_of_ne unitInterval.nonneg' ht.symm
    intro h
    have h1 : Gr c (R t) = 0 := interior_subset (L.int h)
    have h2 := Real.log_pos (hw t ht')
    rw [L.ray t ht', hY.gr _ _ (hw t ht') (by rw [h0]; exact h2)] at h1
    linarith

end Lay

/-- the step of Lemma 10.6 in one direction -/
lemma transfer (hQ : QSmall) (hD : QcDisk) : ∃ C : ℝ, 1 ≤ C ∧ ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ (h : ℂ ≃ₜ ℂ), Qc 3 h → ∀ (c c' : ℂ), Gr c 0 = 0 → Gr c' 0 = 0 →
    (∀ v : ℂ, 1 < ‖v‖ → h (Y v c) = Y v c') → ∀ (E : Set ℂ) (w : I → ℂ), (∀ t : I, 0 < t → 1 < ‖w t‖) →
    ∀ (Ψ Ψ' : ℂ → ℂ) (p u y p' u' y' : ℂ) (R : Path (Ψ u) y) (R' : Path (Ψ' u') y') (L : Lay Y c E w Ψ p u y R)
      (L' : Lay Y c' (h '' E) w Ψ' p' u' y' R'), h (Ψ p) = Ψ' p' → ∀ ℓ : ℝ, 0 ≤ ℓ → L.S ℓ → L'.S (C * (1 + ℓ)) := by
  obtain ⟨C, hC, core⟩ := core_10_6 hQ hD
  refine ⟨C, hC, ?_⟩
  intro Y hY h hh c c' h0 h0' hext E w hw Ψ Ψ' p u y p' u' y' R R' L L' hpp ℓ hℓ hS
  have hlog : ∀ v : ℂ, 1 < ‖v‖ → Gr c 0 < Real.log ‖v‖ ∧ Gr c' 0 < Real.log ‖v‖ := fun v hv => by
    rw [h0, h0']; exact ⟨Real.log_pos hv, Real.log_pos hv⟩
  -- `h` maps the filled Julia set to the filled Julia set
  have hK : h '' {z | Gr c z = 0} = {z | Gr c' z = 0} := by
    ext z
    constructor
    · rintro ⟨z, hz, rfl⟩
      by_contra hne
      have h1 : 0 < Gr c' (h z) := lt_of_le_of_ne (Gr_nonneg _ _) (Ne.symm hne)
      obtain ⟨v, hv, h2⟩ := hY.surj c' (h z) (by rwa [h0'])
      rw [← hext v hv] at h2
      have h3 := h.injective h2
      have h4 := hY.gr v c hv (hlog v hv).1
      rw [h3, show Gr c z = 0 from hz] at h4
      linarith [Real.log_pos hv]
    · intro hz
      obtain ⟨z', rfl⟩ := h.surjective z
      refine mem_image_of_mem _ ?_
      by_contra hne
      have h1 : 0 < Gr c z' := lt_of_le_of_ne (Gr_nonneg _ _) (Ne.symm hne)
      obtain ⟨v, hv, h2⟩ := hY.surj c z' (by rwa [h0])
      have h4 := hY.gr v c' hv (hlog v hv).2
      rw [← hext v hv, h2, show Gr c' (h z') = 0 from hz] at h4
      linarith [Real.log_pos hv]
  have hI : h '' intK c = intK c' := by unfold intK; rw [h.image_interior, hK]
  have hpb : Ψ p ∈ basin c 0 := by
    rw [← L.img]; exact mem_image_of_mem _ (mem_ball_zero_iff.2 (by linarith [L.hp]))
  have hpb' : Ψ' p' ∈ basin c' 0 := by
    rw [← L'.img]; exact mem_image_of_mem _ (mem_ball_zero_iff.2 (by linarith [L'.hp]))
  have hb : h '' (Ψ '' ball 0 1) = Ψ' '' ball 0 1 := by
    rw [L.img, L'.img, show basin c 0 = connectedComponentIn (intK c) (Ψ p) from connectedComponentIn_eq hpb,
      show basin c' 0 = connectedComponentIn (intK c') (Ψ' p') from connectedComponentIn_eq hpb',
      h.image_connectedComponentIn (L.int L.pE), hI, hpp]
  have hcb : h '' (Ψ '' closedBall 0 1) = Ψ' '' closedBall 0 1 := by
    rw [L.closed_img, L'.closed_img, h.image_closure, hb]
  have hR : ∀ t : I, R' t = h (R t) := by
    have h1 : ∀ t : I, t ∈ Ioi (0 : I) → R' t = h (R t) := fun t ht => by rw [L'.ray t ht, L.ray t ht, hext _ (hw t ht)]
    have h2 : Dense (Ioi (0 : I)) := by
      intro t
      rcases eq_or_ne t 0 with rfl | ht
      · rw [closure_Ioi' ⟨1, zero_lt_one⟩]; exact self_mem_Ici
      · exact subset_closure (unitInterval.pos_iff_ne_zero.2 ht)
    exact fun t => congrFun (Continuous.ext_on h2 R'.continuous (h.continuous.comp R.continuous) h1) t
  have huu : h (Ψ u) = Ψ' u' := by have := hR 0; rw [R.source, R'.source] at this; exact this.symm
  have hyy : y' = h y := by have := hR 1; rwa [R.target, R'.target] at this
  subst hyy
  exact core h hh Ψ Ψ' L.chart L'.chart hb hcb p p' L.hp L'.hp hpp E L.fin L.pE (fun b hb hbp => L.marks_only hb hbp) u u' L.hu L'.hu huu y R R'
    hR (L.ray_notMem hY h0 hw) ℓ hℓ hS

/-- **Lemma 10.6** of [Jas26b]. `ψ` is the chart of a hyperbolic component (`G(0) = 0` for `|μ| < 1`), `|μ₂ - μ₁| ≤ (1 - |μ₁|)/2`,
and the points `e i μ` of `E(μ)` are holomorphic on `D(μ₁, 1 - |μ₁|)`, with different values at each `μ`, in the interior of the
filled Julia set. `L₁`, `L₂` describe `β_{c'}` and `β_{c''}`. A bound `ℓ` for one gives `C (1 + ℓ)` for the other. -/
theorem lemma_10_6 (hQ : QSmall) (hM : MotionExt) (hD : QcDisk) : ∃ C : ℝ, 1 ≤ C ∧ ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ ψ : ℂ → ℂ, DifferentiableOn ℂ ψ (ball 0 1) →
    (∀ μ ∈ ball (0 : ℂ) 1, Gr (ψ μ) 0 = 0) → ∀ μ₁ μ₂ : ℂ, ‖μ₁‖ < 1 → ‖μ₂ - μ₁‖ ≤ (1 - ‖μ₁‖) / 2 →
    ∀ (ι : Type) (e : ι → ℂ → ℂ), (∀ i, DifferentiableOn ℂ (e i) (ball μ₁ (1 - ‖μ₁‖))) →
    (∀ μ ∈ ball μ₁ (1 - ‖μ₁‖), Function.Injective fun i => e i μ) → (∀ μ ∈ ball μ₁ (1 - ‖μ₁‖), ∀ i, e i μ ∈ intK (ψ μ)) →
    ∀ w : I → ℂ, (∀ t : I, 0 < t → 1 < ‖w t‖) → ∀ (Ψ₁ Ψ₂ : ℂ → ℂ) (p₁ u₁ y₁ p₂ u₂ y₂ : ℂ) (R₁ : Path (Ψ₁ u₁) y₁) (R₂ : Path (Ψ₂ u₂) y₂)
      (L₁ : Lay Y (ψ μ₁) (pts e μ₁) w Ψ₁ p₁ u₁ y₁ R₁) (L₂ : Lay Y (ψ μ₂) (pts e μ₂) w Ψ₂ p₂ u₂ y₂ R₂) (i₀ : ι),
      e i₀ μ₁ = Ψ₁ p₁ → e i₀ μ₂ = Ψ₂ p₂ → ∀ ℓ : ℝ, 0 ≤ ℓ → (L₁.S ℓ → L₂.S (C * (1 + ℓ))) ∧ (L₂.S ℓ → L₁.S (C * (1 + ℓ))) := by
  obtain ⟨C, hC, tr⟩ := transfer hQ hD
  refine ⟨C, hC, ?_⟩
  intro Y hY ψ hψ hG μ₁ μ₂ h1 h12 ι e he hei heK w hw Ψ₁ Ψ₂ p₁ u₁ y₁ p₂ u₂ y₂ R₁ R₂ L₁ L₂ i₀ hi1 hi2 ℓ hℓ
  have hr : 0 < 1 - ‖μ₁‖ := by linarith
  have hsub : ball μ₁ (1 - ‖μ₁‖) ⊆ ball (0 : ℂ) 1 := ball_subset_ball' (by rw [dist_zero_right]; linarith)
  have hm1 : μ₁ ∈ ball μ₁ (1 - ‖μ₁‖) := mem_ball_self hr
  have hm2 : μ₂ ∈ ball μ₁ (1 - ‖μ₁‖) := by rw [mem_ball_iff_norm]; linarith
  have hlog : ∀ μ ∈ ball μ₁ (1 - ‖μ₁‖), ∀ v : ℂ, 1 < ‖v‖ → Gr (ψ μ) 0 < Real.log ‖v‖ := fun μ hμ v hv => by
    rw [hG μ (hsub hμ)]; exact Real.log_pos hv
  have : Nonempty (ι ⊕ {v : ℂ // 1 < ‖v‖}) := ⟨Sum.inl i₀⟩
  obtain ⟨H, hH, hHq⟩ := motion_idx hM (J := ι ⊕ {v : ℂ // 1 < ‖v‖}) (fun o μ => Sum.elim (fun i => e i μ) (fun v => Y v (ψ μ)) o) hr
    (by
      rintro (i | v)
      · exact he i
      · intro μ hμ
        have h2 : DifferentiableAt ℂ ψ μ := hψ.differentiableAt (isOpen_ball.mem_nhds (hsub hμ))
        exact ((hY.diff v (ψ μ) v.2 (hlog μ hμ v v.2)).comp μ h2).differentiableWithinAt)
    (by
      have key : ∀ μ ∈ ball μ₁ (1 - ‖μ₁‖), ∀ i, ∀ v : {v : ℂ // 1 < ‖v‖}, e i μ ≠ Y v (ψ μ) := fun μ hμ i v h => by
        have h2 : Gr (ψ μ) (e i μ) = 0 := interior_subset (heK μ hμ i)
        rw [h, hY.gr _ _ v.2 (hlog μ hμ v v.2)] at h2
        linarith [Real.log_pos v.2]
      rintro μ hμ (i | v) (j | v') h
      · rw [hei μ hμ h]
      · exact absurd h (key μ hμ i v')
      · exact absurd h.symm (key μ hμ j v)
      · rw [Subtype.ext (hY.inj v v' (ψ μ) v.2 (hlog μ hμ v v.2) v'.2 (hlog μ hμ v' v'.2) h)])
  have hHe : ∀ i, H μ₂ (e i μ₁) = e i μ₂ := fun i => hH (Sum.inl i) μ₂ hm2
  have hHv : ∀ v : ℂ, 1 < ‖v‖ → H μ₂ (Y v (ψ μ₁)) = Y v (ψ μ₂) := fun v hv => hH (Sum.inr ⟨v, hv⟩) μ₂ hm2
  have hE : H μ₂ '' pts e μ₁ = pts e μ₂ := by unfold pts; rw [← range_comp]; congr 1; funext i; exact hHe i
  have hE' : (H μ₂).symm '' pts e μ₂ = pts e μ₁ := by rw [← hE, ← image_comp]; simp
  have hq := hHq μ₂ h12
  have hpp : H μ₂ (Ψ₁ p₁) = Ψ₂ p₂ := by rw [← hi1, ← hi2, hHe]
  have g1 := hG μ₁ (hsub hm1)
  have g2 := hG μ₂ (hsub hm2)
  constructor
  · intro hS
    have := tr Y hY (H μ₂) hq (ψ μ₁) (ψ μ₂) g1 g2 hHv (pts e μ₁) w hw Ψ₁ Ψ₂ p₁ u₁ y₁ p₂ u₂ y₂ R₁ R₂ L₁
    rw [hE] at this
    exact this L₂ hpp ℓ hℓ hS
  · intro hS
    have := tr Y hY (H μ₂).symm hq.symm (ψ μ₂) (ψ μ₁) g2 g1 (fun v hv => by rw [Homeomorph.symm_apply_eq, hHv v hv]) (pts e μ₂) w hw
      Ψ₂ Ψ₁ p₂ u₂ y₂ p₁ u₁ y₁ R₂ R₁ L₂
    rw [hE'] at this
    exact this L₁ (by rw [Homeomorph.symm_apply_eq, hpp]) ℓ hℓ hS

end MLC.Centers
end
