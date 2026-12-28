/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.ShortPaths

@[expose] public section

/-! # Centers, Motion

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
variable {x y z : ℂ} {U V : Set ℂ} {ρ : ℂ → ℝ}

/-! ## 10.4 Lengths under a motion -/

/-- `h` is a homeomorphism of the plane with dilatation at most `K`: it changes the modulus of a ring domain at most by the
factor `K`. (Geometric definition, [Lehto-Virtanen, Section I.7].) -/
def Qc (K : ℝ) (h : ℂ ≃ₜ ℂ) : Prop := ∀ (R R' : ℝ) (e e' : ℂ → ℂ), 1 < R → 1 < R' → DifferentiableOn ℂ e (Koebe.ann 1 R) →
  InjOn e (Koebe.ann 1 R) → DifferentiableOn ℂ e' (Koebe.ann 1 R') → InjOn e' (Koebe.ann 1 R') →
  h '' (e '' Koebe.ann 1 R) = e' '' Koebe.ann 1 R' → Real.log R ≤ K * Real.log R' ∧ Real.log R' ≤ K * Real.log R

lemma Qc.symm {K : ℝ} {h : ℂ ≃ₜ ℂ} (H : Qc K h) : Qc K h.symm := fun R R' e e' h1 h2 h3 h4 h5 h6 h7 => by
  refine (H R' R e' e h2 h1 h5 h6 h3 h4 ?_).symm
  rw [← h7, ← image_comp]; simp

/-- **PROVED** (`QcCompo.qSmall`; uniform quasisymmetry of quasiconformal maps of the plane, [Lehto-Virtanen, Section II.7]; from the
extremality of the Teichmüller ring). The smallest form that the proof of Lemma 10.5(a) uses, for dilatation `3`. -/
def QSmall : Prop := ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 ∧ ∀ h : ℂ ≃ₜ ℂ, Qc 3 h → ∀ a b z : ℂ, ‖z - a‖ ≤ δ * ‖b - a‖ →
  ‖h z - h a‖ ≤ ‖h b - h a‖ / 2

/-- **PROVED** (`Slod.motionExt`; [Sło91], extension of holomorphic motions, and [BR86, Theorem 1], the dilatation `(1+t)/(1-t)` at the
relative distance `t`; joint continuity is part of the λ-lemma). -/
def MotionExt : Prop := ∀ (A : Set ℂ) (μ₀ : ℂ) (R : ℝ) (F : ℂ → ℂ → ℂ), 0 < R →
  (∀ a ∈ A, DifferentiableOn ℂ (fun μ => F μ a) (ball μ₀ R)) → (∀ μ ∈ ball μ₀ R, InjOn (F μ) A) → (∀ a ∈ A, F μ₀ a = a) →
  ∃ H : ℂ → ℂ ≃ₜ ℂ, (∀ a ∈ A, ∀ μ ∈ ball μ₀ R, H μ a = F μ a) ∧ H μ₀ = Homeomorph.refl ℂ ∧
    ContinuousOn (fun p : ℂ × ℂ => H p.1 p.2) (ball μ₀ R ×ˢ univ) ∧
    ContinuousOn (fun p : ℂ × ℂ => (H p.1).symm p.2) (ball μ₀ R ×ˢ univ) ∧ ∀ μ : ℂ, ‖μ - μ₀‖ ≤ R / 2 → Qc 3 (H μ)

lemma ed_le_of_ball {E : Set ℂ} {c w : ℂ} (h : w ∈ ball c (3 / 4 * infDist c E)) :
    ed E w ≤ 3 / (3 / 4 * infDist c E) := by
  rw [mem_ball] at h
  have h1 := infDist_le_infDist_add_dist (s := E) (x := c) (y := w)
  rw [dist_comm] at h1
  have h0 : 0 < infDist c E := by by_contra h2; have := dist_nonneg (x := w) (y := c); linarith
  rw [ed, inv_eq_one_div, div_le_div_iff₀ (by linarith) (by positivity)]
  linarith

/-- **Lemma 10.5(a)** of [Jas26b]. `ϖ` is a rectifiable path in `ℂ \\ E` (parametrized as a locally Lipschitz function), and
`h(ϖ)` is homotopic in `ℂ \\ h(E)` to a path of `h(E)`-length at most `C (1 + ℓ_E(ϖ))`; `C` is absolute. -/
theorem lemma_10_5_a (hQ : QSmall) : ∃ C : ℝ, 1 ≤ C ∧ ∀ (h : ℂ ≃ₜ ℂ), Qc 3 h → ∀ E : Set ℂ, E.Finite → E.Nonempty →
    ∀ (x y : ℂ) (ϖ : Path x y), LocallyLipschitz ϖ.extend → (∀ t, ϖ t ∉ E) → ∀ ℓ : ℝ, 0 ≤ ℓ →
      len (ed E) ϖ.extend 0 1 ≤ ENNReal.ofReal ℓ → Short (h '' E)ᶜ (ed (h '' E)) (ϖ.map h.continuous) (C * (1 + ℓ)) := by
  obtain ⟨δ, hδ, hδ1, hq⟩ := hQ
  refine ⟨24 / δ, by rw [le_div_iff₀ hδ]; linarith, fun h hh E hEf hE x y ϖ hϖ hav ℓ hℓ hl => ?_⟩
  obtain ⟨N, hN, t, ht, h0, h1, hp⟩ := subdivide (measurable_ed E) hϖ hℓ (show 0 < δ / 4 by positivity) hl
  have hav' : ∀ s, ϖ.extend s ∉ E := fun s hs => by
    obtain ⟨r, hr⟩ : ϖ.extend s ∈ range ϖ := by rw [← ϖ.extend_range]; exact mem_range_self s
    exact hav r (hr ▸ hs)
  have hE' : (h '' E).Nonempty := hE.image h
  have hd0 : ∀ z, z ∉ E → 0 < infDist z E := fun z hz => (hEf.isClosed.notMem_iff_infDist_pos hE).1 hz
  have hd0' : ∀ z, z ∉ E → 0 < infDist (h z) (h '' E) := fun z hz =>
    ((hEf.image h).isClosed.notMem_iff_infDist_pos hE').1 (by rwa [h.injective.mem_set_image])
  have key := short_of_balls (U := (h '' E)ᶜ) (ρ := ed (h '' E)) (ϖ.map h.continuous) ht h0 h1
    (c := fun i => h (ϖ.extend (t i))) (r := fun i => 3 / 4 * infDist (h (ϖ.extend (t i))) (h '' E)) (M := 3) (by norm_num)
    (fun i _ w hw hwE => ?_) (fun i _ w hw => ed_le_of_ball hw) (fun i _ s hs => ?_)
  · refine key.mono ?_
    have h2 : ℓ / (δ / 4) + 1 ≤ 4 / δ * (1 + ℓ) := by
      rw [div_div_eq_mul_div, div_add_one hδ.ne', div_mul_eq_mul_div]
      gcongr; linarith
    calc 2 * 3 * (N : ℝ) ≤ 6 * (4 / δ * (1 + ℓ)) := by linarith
      _ = 24 / δ * (1 + ℓ) := by ring
  · have h2 := infDist_le_dist_of_mem hwE (x := h (ϖ.extend (t i)))
    rw [mem_ball, dist_comm] at hw
    have := hd0' _ (hav' (t i)); linarith
  · have h2 : (ϖ.map h.continuous).extend s = h (ϖ.extend s) := by
      simp only [Path.extend, IccExtend]; rfl
    rw [h2]
    set a := ϖ.extend (t i)
    set d := infDist a E with hd
    have hdp : 0 < d := hd0 _ (hav' _)
    have h3 := stay hϖ (a := t i) (b := t (i + 1)) (d := δ * d) (m := 1 / (2 * d)) (ρ := ed E) (by positivity)
      (fun w hw => ?_) ((hp i).trans_lt ?_) s hs
    · rw [mem_ball, dist_eq_norm] at h3 ⊢
      have h4 : ‖h (ϖ.extend s) - h a‖ ≤ infDist (h a) (h '' E) / 2 := by
        rw [le_div_iff₀ two_pos, le_infDist hE']
        rintro _ ⟨b, hb, rfl⟩
        have h5 := hq h hh a b (ϖ.extend s) (h3.le.trans (by
          have := infDist_le_dist_of_mem hb (x := a)
          rw [dist_comm, dist_eq_norm] at this
          gcongr))
        rw [dist_comm, dist_eq_norm]; linarith
      have := hd0' _ (hav' (t i)); change _ < 3 / 4 * infDist (h a) (h '' E); have : 0 < infDist (h a) (h '' E) := this; linarith
    · rw [mem_ball] at hw
      have h5 := infDist_le_infDist_add_dist (s := E) (x := w) (y := a)
      have h6 : infDist w E ≤ 2 * d := by nlinarith only [hδ1, hdp, hw, h5]
      have h7 := infDist_le_infDist_add_dist (s := E) (x := a) (y := w)
      rw [dist_comm] at h7
      rw [ed, inv_eq_one_div]
      rcases eq_or_lt_of_le hδ1 with h8 | h8
      · exact one_div_le_one_div_of_le (by nlinarith) h6
      · exact one_div_le_one_div_of_le (by nlinarith) h6
    · refine (ENNReal.ofReal_lt_ofReal_iff (by positivity)).2 ?_
      rw [show 1 / (2 * d) * (δ * d) = δ / 2 by field_simp]; linarith

/-- `Short` for a path given as a function: it is homotopic in `U`, with fixed endpoints, to a path of `ρ`-length at most `ℓ`. -/
def Cls (U : Set ℂ) (ρ : ℂ → ℝ) (g : I → ℂ) (ℓ : ℝ) : Prop := ∃ γ : Path (g 0) (g 1), (∀ t, γ t = g t) ∧ Short U ρ γ ℓ

lemma short_cast {x' y' : ℂ} (γ : Path x y) (hx : x' = x) (hy : y' = y) {ℓ : ℝ} :
    Short U ρ (γ.cast hx hy) ℓ ↔ Short U ρ γ ℓ := by subst hx hy; exact Iff.rfl

lemma cls_iff {g : I → ℂ} {ℓ : ℝ} (γ : Path x y) (h : ∀ t, γ t = g t) : Cls U ρ g ℓ ↔ Short U ρ γ ℓ := by
  have hx : g 0 = x := by rw [← h, γ.source]
  have hy : g 1 = y := by rw [← h, γ.target]
  have key : ∀ γ' : Path (g 0) (g 1), (∀ t, γ' t = g t) → γ' = γ.cast hx hy := fun γ' h' => by
    ext t; rw [h', Path.cast_coe, h]
  constructor
  · rintro ⟨γ', h1, h2⟩
    rwa [key γ' h1, short_cast] at h2
  · intro h2
    exact ⟨γ.cast hx hy, fun t => by rw [Path.cast_coe, h], (short_cast _ _ _).2 h2⟩

lemma Cls.mono {g : I → ℂ} {ℓ ℓ' : ℝ} (h : Cls U ρ g ℓ) (h' : ℓ ≤ ℓ') : Cls U ρ g ℓ' := by
  obtain ⟨γ, h1, h2⟩ := h
  exact ⟨γ, h1, h2.mono h'⟩

/-- The set of the values at `μ` of a finite family of points -/
def pts {ι : Type} (e : ι → ℂ → ℂ) (μ : ℂ) : Set ℂ := range fun i => e i μ

/-- **Lemma 10.5(b)**, in the form in which it is applied in Section 10.5: the parameter runs along any path `m` in
`D(μ₀, R)` that starts at the center and ends in `D(μ₀, R/2)`. The segment is the case of the paper, `lemma_10_5_b`. -/
theorem transport (hQ : QSmall) (hM : MotionExt) : ∃ C : ℝ, 1 ≤ C ∧ ∀ (ι : Type) [Finite ι] [Nonempty ι] (e : ι → ℂ → ℂ)
    (x y : ℂ → ℂ) (μ₀ : ℂ) (R : ℝ), 0 < R → (∀ i, DifferentiableOn ℂ (e i) (ball μ₀ R)) → DifferentiableOn ℂ x (ball μ₀ R) →
    DifferentiableOn ℂ y (ball μ₀ R) → (∀ μ ∈ ball μ₀ R, Function.Injective (fun i => e i μ) ∧ x μ ∉ pts e μ ∧ y μ ∉ pts e μ ∧
      x μ ≠ y μ) → ∀ (m : I → ℂ), Continuous m → (∀ s, m s ∈ ball μ₀ R) → m 0 = μ₀ → ‖m 1 - μ₀‖ ≤ R / 2 →
    ∀ G : I × I → ℂ, Continuous G → (∀ s, G (s, 0) = x (m s)) → (∀ s, G (s, 1) = y (m s)) → (∀ s t, G (s, t) ∉ pts e (m s)) →
    ∀ ℓ : ℝ, 0 ≤ ℓ →
      (Cls (pts e μ₀)ᶜ (ed (pts e μ₀)) (fun t => G (0, t)) ℓ →
        Cls (pts e (m 1))ᶜ (ed (pts e (m 1))) (fun t => G (1, t)) (C * (1 + ℓ))) ∧
      (Cls (pts e (m 1))ᶜ (ed (pts e (m 1))) (fun t => G (1, t)) ℓ →
        Cls (pts e μ₀)ᶜ (ed (pts e μ₀)) (fun t => G (0, t)) (C * (1 + ℓ))) := by
  obtain ⟨C, hC, h105⟩ := lemma_10_5_a hQ
  refine ⟨C, hC, fun ι _ _ e x y μ₀ R hR he hx hy hne m hm hmb hm0 hm1 G hG hGx hGy hGe ℓ hℓ => ?_⟩
  let γ₀ : Path (x μ₀) (y μ₀) := ⟨⟨fun t => G (0, t), by fun_prop⟩, by simp [hGx, hm0], by simp [hGy, hm0]⟩
  let γ₁ : Path (x (m 1)) (y (m 1)) := ⟨⟨fun t => G (1, t), by fun_prop⟩, by simp [hGx], by simp [hGy]⟩
  have h0 : ∀ t, γ₀ t = G (0, t) := fun t => rfl
  have h1 : ∀ t, γ₁ t = G (1, t) := fun t => rfl
  rw [cls_iff γ₀ h0, cls_iff γ₀ h0, cls_iff γ₁ h1, cls_iff γ₁ h1]
  let P : Option (Option ι) → ℂ → ℂ := fun o => o.elim x fun o => o.elim y e
  have hPd : ∀ o, DifferentiableOn ℂ (P o) (ball μ₀ R) := by
    rintro (_ | _ | i)
    exacts [hx, hy, he i]
  have hPi : ∀ μ ∈ ball μ₀ R, Function.Injective fun o => P o μ := by
    intro μ hμ
    obtain ⟨h2, h3, h4, h5⟩ := hne μ hμ
    rintro (_ | _ | i) (_ | _ | j) h
    · rfl
    · exact absurd h h5
    · exact absurd ⟨j, h.symm⟩ h3
    · exact absurd h.symm h5
    · rfl
    · exact absurd ⟨j, h.symm⟩ h4
    · exact absurd ⟨i, h⟩ h3
    · exact absurd ⟨i, h⟩ h4
    · rw [h2 h]
  have hμ₀ : μ₀ ∈ ball μ₀ R := mem_ball_self hR
  have hinv : ∀ o, Function.invFun (fun o => P o μ₀) (P o μ₀) = o := Function.leftInverse_invFun (hPi μ₀ hμ₀)
  obtain ⟨H, hH, hH0, hHc, hHs, hHq⟩ := hM (range fun o => P o μ₀) μ₀ R (fun μ a => P (Function.invFun (fun o => P o μ₀) a) μ) hR
    (by rintro _ ⟨o, rfl⟩; simp only [hinv]; exact hPd o)
    (by rintro μ hμ _ ⟨o, rfl⟩ _ ⟨o', rfl⟩ h; simp only [hinv] at h; rw [hPi μ hμ h])
    (by rintro _ ⟨o, rfl⟩; simp only [hinv])
  have hHP : ∀ o, ∀ μ ∈ ball μ₀ R, H μ (P o μ₀) = P o μ := fun o μ hμ => by
    rw [hH _ ⟨o, rfl⟩ μ hμ]; simp only [hinv]
  have hHE : ∀ μ ∈ ball μ₀ R, H μ '' pts e μ₀ = pts e μ := fun μ hμ => by
    unfold pts; rw [← range_comp]; congr 1; funext i; exact hHP (some (some i)) μ hμ
  have hfin : ∀ μ, (pts e μ).Finite := fun μ => finite_range _
  have hnon : ∀ μ, (pts e μ).Nonempty := fun μ => range_nonempty _
  have hb1 := hmb 1
  -- the homotopy in the plane at the parameter `μ₀`
  have hHx : ∀ s, (H (m s)).symm (x (m s)) = x μ₀ := fun s => by
    rw [Homeomorph.symm_apply_eq]; exact (hHP none _ (hmb s)).symm
  have hHy : ∀ s, (H (m s)).symm (y (m s)) = y μ₀ := fun s => by
    rw [Homeomorph.symm_apply_eq]; exact (hHP (some none) _ (hmb s)).symm
  let δ : Path (x μ₀) (y μ₀) := (γ₁.map (H (m 1)).symm.continuous).cast (hHx 1).symm (hHy 1).symm
  have hhom : HomIn (pts e μ₀)ᶜ γ₀ δ := by
    refine HomIn.of_family (fun p => (H (m p.1)).symm (G p)) ?_ (fun t => ?_) (fun t => ?_) (fun s => ?_) (fun s => ?_) fun p hp => ?_
    · exact hHs.comp_continuous (f := fun p : I × I => (m p.1, G p)) (by fun_prop) fun p => ⟨hmb _, mem_univ _⟩
    · simp only [hm0, hH0, h0]; rfl
    · simp only [δ, Path.cast_coe, Path.map_coe, Function.comp_apply, h1]
    · simp only [hGx, hHx]
    · simp only [hGy, hHy]
    · have h2 : H (m p.1) ((H (m p.1)).symm (G p)) ∈ H (m p.1) '' pts e μ₀ := mem_image_of_mem _ hp
      rw [Homeomorph.apply_symm_apply, hHE _ (hmb _)] at h2
      exact hGe p.1 p.2 h2
  have hmap : ∀ t, H (m 1) (δ t) = γ₁ t := fun t => by
    simp only [δ, Path.cast_coe, Path.map_coe, Function.comp_apply, Homeomorph.apply_symm_apply]
  constructor
  · rintro ⟨γ', h2, h3, h4⟩
    have h5 := h105 _ (hHq _ hm1) _ (hfin _) (hnon _) _ _ γ' h2 (fun t => h3.right t) ℓ hℓ h4
    rw [hHE _ hb1] at h5
    obtain ⟨γ'', h6, h7, h8⟩ := h5
    have ex : H (m 1) (x μ₀) = x (m 1) := hHP none _ hb1
    have ey : H (m 1) (y μ₀) = y (m 1) := hHP (some none) _ hb1
    refine ⟨γ''.cast ex.symm ey.symm, h6, ?_, h8⟩
    have h9 : HomIn (pts e (m 1))ᶜ γ₁ ((γ'.map (H (m 1)).continuous).cast ex.symm ey.symm) := by
      refine (hhom.symm.trans h3).image (V := (pts e (m 1))ᶜ) (g := H (m 1)) (H (m 1)).continuous.continuousOn (fun w hw hw' => ?_)
        (fun t => (hmap t).symm) (fun t => rfl)
      rw [← hHE _ hb1, (H (m 1)).injective.mem_set_image] at hw'
      exact hw hw'
    refine h9.trans ?_
    exact h7.image (g := id) continuousOn_id (fun w hw => hw) (fun t => rfl) (fun t => rfl)
  · rintro ⟨γ', h2, h3, h4⟩
    have h5 := h105 _ (hHq _ hm1).symm _ (hfin _) (hnon _) _ _ γ' h2 (fun t => h3.right t) ℓ hℓ h4
    have h50 : (H (m 1)).symm '' pts e (m 1) = pts e μ₀ := by rw [← hHE _ hb1, ← image_comp]; simp
    rw [h50] at h5
    obtain ⟨γ'', h6, h7, h8⟩ := h5
    refine ⟨γ''.cast (hHx 1).symm (hHy 1).symm, h6, ?_, h8⟩
    have h9 : HomIn (pts e μ₀)ᶜ δ ((γ'.map (H (m 1)).symm.continuous).cast (hHx 1).symm (hHy 1).symm) := by
      refine h3.image (V := (pts e μ₀)ᶜ) (g := (H (m 1)).symm) (H (m 1)).symm.continuous.continuousOn (fun w hw hw' => ?_)
        (fun t => rfl) (fun t => rfl)
      rw [← h50, (H (m 1)).symm.injective.mem_set_image] at hw'
      exact hw hw'
    refine (hhom.trans h9).trans ?_
    exact h7.image (g := id) continuousOn_id (fun w hw => hw) (fun t => rfl) (fun t => rfl)

/-- **Lemma 10.5(b)** of [Jas26b]: `E(μ)`, `x(μ)`, `y(μ)` are holomorphic on `D(μ₀, R)` with different values at each `μ`,
`|μ₁ - μ₀| ≤ R/2`, and `Γ_μ`, `μ ∈ [μ₀, μ₁]`, is a continuous family of paths from `x(μ)` to `y(μ)` in `ℂ \\ E(μ)`
(`G (s, ·)` is `Γ_μ` for `μ = μ₀ + s (μ₁ - μ₀)`). A bound `ℓ` for the class at one end gives `C (1 + ℓ)` at the other. -/
theorem lemma_10_5_b (hQ : QSmall) (hM : MotionExt) : ∃ C : ℝ, 1 ≤ C ∧ ∀ (ι : Type) [Finite ι] [Nonempty ι] (e : ι → ℂ → ℂ)
    (x y : ℂ → ℂ) (μ₀ μ₁ : ℂ) (R : ℝ), 0 < R → (∀ i, DifferentiableOn ℂ (e i) (ball μ₀ R)) → DifferentiableOn ℂ x (ball μ₀ R) →
    DifferentiableOn ℂ y (ball μ₀ R) → (∀ μ ∈ ball μ₀ R, Function.Injective (fun i => e i μ) ∧ x μ ∉ pts e μ ∧ y μ ∉ pts e μ ∧
      x μ ≠ y μ) → ‖μ₁ - μ₀‖ ≤ R / 2 →
    ∀ G : I × I → ℂ, Continuous G → (∀ s : I, G (s, 0) = x (μ₀ + (s : ℝ) * (μ₁ - μ₀))) →
    (∀ s : I, G (s, 1) = y (μ₀ + (s : ℝ) * (μ₁ - μ₀))) → (∀ s t : I, G (s, t) ∉ pts e (μ₀ + (s : ℝ) * (μ₁ - μ₀))) →
    ∀ ℓ : ℝ, 0 ≤ ℓ →
      (Cls (pts e μ₀)ᶜ (ed (pts e μ₀)) (fun t => G (0, t)) ℓ → Cls (pts e μ₁)ᶜ (ed (pts e μ₁)) (fun t => G (1, t)) (C * (1 + ℓ))) ∧
      (Cls (pts e μ₁)ᶜ (ed (pts e μ₁)) (fun t => G (1, t)) ℓ → Cls (pts e μ₀)ᶜ (ed (pts e μ₀)) (fun t => G (0, t)) (C * (1 + ℓ))) := by
  obtain ⟨C, hC, h⟩ := transport hQ hM
  refine ⟨C, hC, fun ι _ _ e x y μ₀ μ₁ R hR he hx hy hne h1 G hG hGx hGy hGe ℓ hℓ => ?_⟩
  have e1 : μ₀ + (((1 : I) : ℝ) : ℂ) * (μ₁ - μ₀) = μ₁ := by simp
  have := h ι e x y μ₀ R hR he hx hy hne (fun s => μ₀ + (s : ℝ) * (μ₁ - μ₀)) (by fun_prop) (fun s => ?_) (by simp) (by rwa [e1])
    G hG hGx hGy hGe ℓ hℓ
  · rwa [e1] at this
  · rw [mem_ball_iff_norm, add_sub_cancel_left, norm_mul, norm_real, Real.norm_of_nonneg s.2.1]
    have := s.2.2
    have := norm_nonneg (μ₁ - μ₀)
    nlinarith [s.2.1]

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal

namespace MLC.Centers

/-! ## Lemma 10.4(a) -/

/-- `Q_r (b) = b (r - b) / (1 - r b)` -/
noncomputable def Qr (r : ℝ) (b : ℂ) : ℂ := b * (r - b) / (1 - r * b)

/-- `r = (1 - s²) / (1 + s²)` -/
noncomputable def rs (q : ℝ) : ℝ := (1 - q ^ 2) / (1 + q ^ 2)

/-- `b(0) = (1 - |s|) / (1 + |s|)` -/
noncomputable def b0 (q : ℝ) : ℝ := (1 - q) / (1 + q)

/-- `χ` as a function of `b`: `v = i (1 - b) / (|s| (1 + b))`, `χ = (v - i) / (v + i)` -/
noncomputable def chi (q : ℝ) (b : ℂ) : ℂ := ((1 - b) - q * (1 + b)) / ((1 - b) + q * (1 + b))

lemma Qr_b0 {q : ℝ} (h0 : 0 < q) : Qr (rs q) (b0 q) = ((b0 q ^ 2 : ℝ) : ℂ) := by
  have h : Qr (rs q) (b0 q) = ((b0 q * (rs q - b0 q) / (1 - rs q * b0 q) : ℝ) : ℂ) := by rw [Qr]; push_cast; ring
  rw [h]; congr 1
  have h1 : 1 + q ≠ 0 := by positivity
  have h2 : 1 + q ^ 2 ≠ 0 := by positivity
  have h3 : 1 - rs q * b0 q = 2 * q / (1 + q ^ 2) := by rw [rs, b0]; field_simp; ring
  have h4 : rs q - b0 q = 2 * q * (1 - q) / ((1 + q ^ 2) * (1 + q)) := by rw [rs, b0]; field_simp; ring
  rw [h3, h4, b0]; field_simp

/-- distinct `k`-th roots of unity are at distance at least `4/k` -/
lemma root_dist {k : ℕ} {ξ : ℂ} (hξ : IsPrimitiveRoot ξ k) {j : ℕ} (hj : 0 < j) (hjk : j < k) : 4 / (k : ℝ) ≤ ‖1 - ξ ^ j‖ := by
  have hk : 0 < k := by omega
  have hkp : (0 : ℝ) < k := by exact_mod_cast hk
  have : NeZero k := ⟨hk.ne'⟩
  have h1 : (ξ ^ j) ^ k = 1 := by rw [← pow_mul, mul_comm, pow_mul, hξ.pow_eq_one, one_pow]
  have h2 : ξ ^ j ≠ 1 := hξ.pow_ne_one_of_pos_of_lt hj.ne' hjk
  obtain ⟨a, ha, h3⟩ := (Complex.isPrimitiveRoot_exp k hk.ne').eq_pow_of_pow_eq_one h1
  have ha0 : a ≠ 0 := by rintro rfl; exact h2 (by rw [← h3, pow_zero])
  have h4 : ξ ^ j = exp (Complex.I * ((2 * (π * a / k) : ℝ) : ℂ)) := by
    rw [← h3, ← Complex.exp_natCast_mul]; congr 1; push_cast; ring
  have hpi := Real.pi_pos
  have ha1 : (1 : ℝ) ≤ a := by exact_mod_cast Nat.one_le_iff_ne_zero.2 ha0
  have ha2 : (a : ℝ) + 1 ≤ k := by exact_mod_cast ha
  rw [h4, norm_sub_rev, Complex.norm_exp_I_mul_ofReal_sub_one, Real.norm_eq_abs, show 2 * (π * a / k) / 2 = π * a / k by ring]
  refine le_trans ?_ (le_abs_self _)
  have h5 : 2 / (k : ℝ) ≤ Real.sin (π * a / k) := by
    rcases le_total (π * a / k) (π / 2) with h6 | h6
    · refine le_trans ?_ (Real.mul_le_sin (by positivity) h6)
      rw [show 2 / π * (π * a / k) = 2 * a / k by field_simp]; gcongr; linarith
    · rw [← Real.sin_pi_sub]
      have h7 : π - π * a / k = π * (k - a) / k := by field_simp
      refine le_trans ?_ (Real.mul_le_sin (by rw [h7]; have : 0 ≤ (k : ℝ) - a := by linarith
                                              positivity) (by linarith))
      rw [h7, show 2 / π * (π * (k - a) / k) = 2 * (k - a) / k by field_simp]; gcongr; linarith
  calc 4 / (k : ℝ) = 2 * (2 / k) := by ring
    _ ≤ _ := by linarith

lemma norm_sub_le_one_sub {r : ℝ} (h0 : 0 ≤ r) (h1 : r ≤ 1) {b : ℂ} (hb : ‖b‖ ≤ 1) : ‖(r : ℂ) - b‖ ≤ ‖1 - r * b‖ := by
  refine le_of_sq_le_sq ?_ (norm_nonneg _)
  have h2 : ‖b‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg b]
  rw [Complex.sq_norm, normSq_apply] at h2
  simp only [Complex.sq_norm, normSq_apply, sub_re, sub_im, ofReal_re, ofReal_im, one_re, one_im, mul_re, mul_im]
  nlinarith [mul_nonneg (show 0 ≤ 1 - r ^ 2 by nlinarith) (show 0 ≤ 1 - (b.re * b.re + b.im * b.im) by linarith)]

lemma norm_Qr_le {r : ℝ} (h0 : 0 ≤ r) (h1 : r ≤ 1) {b : ℂ} (hb : ‖b‖ ≤ 1) : ‖Qr r b‖ ≤ ‖b‖ := by
  rw [Qr, norm_div, norm_mul, mul_div_assoc]
  exact mul_le_of_le_one_right (norm_nonneg _) (div_le_one_of_le₀ (norm_sub_le_one_sub h0 h1 hb) (norm_nonneg _))

lemma Qr_sub {r : ℝ} {b : ℂ} (h : 1 - r * b ≠ 0) : Qr r b = b + -(b * ((1 - r : ℝ) : ℂ) * (1 + b) / (1 - r * b)) := by
  rw [Qr, ← neg_div, ← sub_eq_iff_eq_add', div_sub' h, div_left_inj₀ h]; push_cast; ring

lemma chi_sub_one {q : ℝ} {b : ℂ} (h : (1 - b) + q * (1 + b) ≠ 0) :
    chi q b - 1 = -(2 * q * (1 + b)) / ((1 - b) + q * (1 + b)) := by rw [chi]; field_simp; ring

/-- the bound for `|χ - 1|` in the proof of Lemma 10.4(a) -/
lemma chi_near_one {k : ℝ} (hk : 2 ≤ k) {q : ℝ} (h0 : 0 < q) (hq : q * k ≤ 1 / 200) {b : ℂ} (hb : ‖b‖ ≤ 1) (h : 3 / k ≤ ‖1 - b‖) :
    ‖chi q b - 1‖ ≤ 2 * k * q := by
  have hkp : 0 < k := by linarith
  have h1 : ‖1 + b‖ ≤ 2 := (norm_add_le _ _).trans (by rw [norm_one]; linarith)
  have h2 : 2 / k ≤ ‖(1 - b) + q * (1 + b)‖ := by
    have h3 := norm_sub_le ((1 - b) + q * (1 + b)) (q * (1 + b))
    rw [add_sub_cancel_right, norm_mul, norm_real, Real.norm_of_nonneg h0.le] at h3
    have h4 : q * ‖1 + b‖ ≤ 1 / k := by
      rw [le_div_iff₀ hkp]
      nlinarith [mul_le_mul_of_nonneg_left h1 h0.le]
    have : 3 / k = 2 / k + 1 / k := by ring
    linarith
  have hne : (1 - b) + q * (1 + b) ≠ 0 := norm_pos_iff.1 (lt_of_lt_of_le (by positivity) h2)
  rw [chi_sub_one hne, norm_div, norm_neg, norm_mul, norm_mul, norm_real, Real.norm_of_nonneg h0.le, Complex.norm_two]
  calc 2 * q * ‖1 + b‖ / ‖(1 - b) + q * (1 + b)‖ ≤ 2 * q * 2 / (2 / k) := by gcongr
    _ = 2 * k * q := by field_simp

/-- `χ` near `β₁ = b(0)²` -/
lemma chi_zn {q : ℝ} (h0 : 0 < q) (hq1 : q ≤ 1 / 400) {e : ℂ} (h2 : ‖e‖ ≤ q / 50) :
    ‖chi q ((b0 q ^ 2 : ℝ) + e) - 1 / 3‖ ≤ 1 / 50 := by
  set β : ℝ := b0 q ^ 2 with hβ
  have hβ1 : 1 - β = 4 * q / (1 + q) ^ 2 := by rw [hβ, b0]; field_simp; ring
  have hβ2 : 1 + β = 2 * (1 + q ^ 2) / (1 + q) ^ 2 := by rw [hβ, b0]; field_simp; ring
  set D : ℝ := (1 - β) + q * (1 + β) with hD
  have hq2 : (1 + q) ^ 2 ≤ 11 / 10 := by nlinarith
  have hD1 : 4 * q ≤ D := by
    have h3 : 4 * q * (1 + q) ^ 2 ≤ 4 * q + q * (2 * (1 + q ^ 2)) := by nlinarith
    have : D = (4 * q + q * (2 * (1 + q ^ 2))) / (1 + q) ^ 2 := by rw [hD, hβ1, hβ2]; ring
    rw [this, le_div_iff₀ (by positivity)]; exact h3
  have hDb : 3 * q ≤ ‖(1 - (β + e)) + q * (1 + (β + e))‖ := by
    have h3 : (1 - (β + e)) + q * (1 + (β + e)) = (D : ℂ) - ((1 - q : ℝ) : ℂ) * e := by rw [hD]; push_cast; ring
    rw [h3]
    have h4 := norm_sub_norm_le (D : ℂ) (((1 - q : ℝ) : ℂ) * e)
    rw [norm_mul, norm_real, norm_real, Real.norm_of_nonneg (by linarith), Real.norm_of_nonneg (by linarith)] at h4
    have : (1 - q) * ‖e‖ ≤ 1 * (q / 50) := by gcongr; linarith
    linarith
  have hDne : (1 - (β + e)) + q * (1 + (β + e)) ≠ 0 := norm_pos_iff.1 (lt_of_lt_of_le (by positivity) hDb)
  have hDne' : (D : ℂ) ≠ 0 := by exact_mod_cast (by linarith : D ≠ 0)
  have h6 : chi q ((β + e)) - 1 / 3 = -(4 * q ^ 2 / (3 * (3 + q ^ 2)) : ℝ) - 4 * q * e / (((1 - (β + e)) + q * (1 + (β + e))) * D) := by
    have h7 : (D : ℝ) * (1 + q) ^ 2 = 2 * q * (3 + q ^ 2) := by
      rw [hD, hβ1, hβ2]; field_simp; ring
    have h8 : ((1 - β) - q * (1 + β)) * (1 + q) ^ 2 = 2 * q * (1 - q ^ 2) := by
      rw [hβ1, hβ2]; field_simp; ring
    have h9 : ((1 - β) - q * (1 + β)) / D - 1 / 3 = -(4 * q ^ 2 / (3 * (3 + q ^ 2))) := by
      have h10 : ((1 - β) - q * (1 + β)) / D = (1 - q ^ 2) / (3 + q ^ 2) := by
        rw [div_eq_div_iff (by linarith) (by positivity)]
        have h11 : (0:ℝ) < (1 + q) ^ 2 := by positivity
        have h12 : (((1 - β) - q * (1 + β)) * (3 + q ^ 2)) * (1 + q) ^ 2 = ((1 - q ^ 2) * D) * (1 + q) ^ 2 := by
          linear_combination (3 + q ^ 2) * h8 - (1 - q ^ 2) * h7
        exact mul_right_cancel₀ h11.ne' h12
      rw [h10]; field_simp; ring
    have h10 : chi q (β + e) = (((1 - β) - q * (1 + β) : ℝ) : ℂ) / D - 4 * q * e / (((1 - (β + e)) + q * (1 + (β + e))) * D) := by
      rw [chi, div_sub_div _ _ hDne' (mul_ne_zero hDne hDne'), div_eq_div_iff hDne (mul_ne_zero hDne' (mul_ne_zero hDne hDne'))]
      rw [hD]; push_cast; ring
    rw [h10, ← ofReal_neg, ← h9]; push_cast; ring
  rw [h6]
  refine (norm_sub_le _ _).trans ?_
  rw [norm_neg, norm_real, Real.norm_of_nonneg (by positivity), norm_div, norm_mul, norm_mul, norm_mul, norm_real, norm_real,
    Real.norm_of_nonneg h0.le, Real.norm_of_nonneg (by linarith : 0 ≤ D), Complex.norm_ofNat]
  have h7 : 4 * q * ‖e‖ / (‖(1 - (β + e)) + q * (1 + (β + e))‖ * D) ≤ 4 * q * (q / 50) / (3 * q * (4 * q)) := by gcongr
  have h8 : 4 * q * (q / 50) / (3 * q * (4 * q)) = 1 / 150 := by field_simp; norm_num
  have h9 : 4 * q ^ 2 / (3 * (3 + q ^ 2)) ≤ 1 / 100 := by rw [div_le_iff₀ (by positivity)]; nlinarith only [h0,
      hq1]
  linarith

theorem lemma_10_4_a_neg {k : ℕ} (hk : 2 ≤ k) {ξ : ℂ} (hξ : IsPrimitiveRoot ξ k) {q : ℝ} (h0 : 0 < q)
    (hq : q ≤ 1 / (100 * k ^ 2)) {b : ℕ → ℂ} (hb0 : b 0 = b0 q) (hb : ∀ j, b (j + 1) = ξ * Qr (rs q) (b j)) :
    (∀ j, 1 ≤ j → j ≤ k → ‖(ξ ^ j)⁻¹ * b j - (b0 q ^ 2 : ℝ)‖ ≤ 2 * k * (j - 1) * q ^ 2) ∧
    ‖chi q (b k) - 1 / 3‖ ≤ 1 / 50 ∧
    (∀ j, 0 < j → j < k → ‖chi q (b j) - 1‖ ≤ 2 * k * q) ∧ ‖chi q ξ⁻¹ - 1‖ ≤ 2 * k * q ∧ 2 * k * q ≤ 1 / 50 := by
  have hk0 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hkp : (0 : ℝ) < k := by linarith
  have hqk : q * (100 * k ^ 2) ≤ 1 := by rwa [le_div_iff₀ (by positivity)] at hq
  have hk4 : (4 : ℝ) ≤ (k : ℝ) ^ 2 := by nlinarith
  have hq1 : q ≤ 1 / 400 := by nlinarith [mul_le_mul_of_nonneg_left hk4 h0.le]
  have hqk1 : q * k ≤ 1 / 200 := by nlinarith
  have hξ0 : ξ ≠ 0 := hξ.ne_zero (by omega)
  have hξ1 : ‖ξ‖ = 1 := hξ.norm'_eq_one (by omega)
  have hξj : ∀ j : ℕ, ‖ξ ^ j‖ = 1 := fun j => by rw [norm_pow, hξ1, one_pow]
  set β : ℝ := b0 q ^ 2 with hβ
  have hb01 : 0 ≤ b0 q := by rw [b0]; exact div_nonneg (by linarith) (by linarith)
  have hβ1 : 1 - β = 4 * q / (1 + q) ^ 2 := by rw [hβ, b0]; field_simp; ring
  have hβ2 : 1 + β = 2 * (1 + q ^ 2) / (1 + q) ^ 2 := by rw [hβ, b0]; field_simp; ring
  have hβ3 : 1 - β ≤ 4 * q := by rw [hβ1]; exact div_le_self (by positivity) (by nlinarith only [h0])
  have hβ4 : 0 ≤ 1 - β := by rw [hβ1]; positivity
  have hr1 : 1 - rs q = 2 * q ^ 2 / (1 + q ^ 2) := by rw [rs]; field_simp; ring
  have hr2 : 1 - rs q ≤ 2 * q ^ 2 := by rw [hr1]; exact div_le_self (by positivity) (by nlinarith only [])
  have hr3 : 0 ≤ 1 - rs q := by rw [hr1]; positivity
  have hr4 : 0 ≤ rs q := by nlinarith only [hq1, hβ3, hβ4, hr2]
  have hle : ∀ j, ‖b j‖ ≤ 1 := fun j => by
    induction j with
    | zero =>
      rw [hb0, norm_real, Real.norm_of_nonneg hb01, b0]; exact div_le_one_of_le₀ (by linarith) (by linarith)
    | succ j ih => rw [hb, norm_mul, hξ1, one_mul]; exact (norm_Qr_le hr4 (by linarith) ih).trans ih
  have hroot : ∀ j, 0 < j → j < k → 4 / (k : ℝ) ≤ ‖1 - ξ ^ j‖ := fun j => root_dist hξ
  -- distance of `b j` from `ξ ^ j`
  have hnear : ∀ j : ℕ, 1 ≤ j → j ≤ k → ‖(ξ ^ j)⁻¹ * b j - (β : ℝ)‖ ≤ 2 * k * (j - 1) * q ^ 2 →
      ‖b j - ξ ^ j‖ ≤ 1 / k := fun j h1 h2 h3 => by
    have h4 : b j - ξ ^ j = ξ ^ j * ((ξ ^ j)⁻¹ * b j - (β : ℝ) - ((1 - β : ℝ) : ℂ)) := by
      have := pow_ne_zero j hξ0
      push_cast; field_simp; ring
    have h5 : ‖b j - ξ ^ j‖ ≤ 1 / k := by
      rw [h4, norm_mul, hξj, one_mul]
      refine (norm_sub_le _ _).trans ?_
      rw [norm_real, Real.norm_of_nonneg hβ4, le_div_iff₀ hkp]
      have hj : (j : ℝ) - 1 ≤ k := by have : (j : ℝ) ≤ k := by exact_mod_cast h2
                                      linarith
      have h6 : 2 * k * ((j : ℝ) - 1) * q ^ 2 ≤ 2 * k * k * q ^ 2 := by gcongr
      have h7 : 2 * k * k * q ^ 2 ≤ q / 50 := by nlinarith only [h0, hqk]
      nlinarith only [hqk1, hβ3, h3, h6, h7]
    exact h5
  have hfar : ∀ j : ℕ, 1 ≤ j → j < k → ‖b j - ξ ^ j‖ ≤ 1 / k → 3 / (k : ℝ) ≤ ‖1 - b j‖ := fun j h1 h2 h3 => by
    have h4 := hroot j h1 h2
    have h5 := norm_sub_le (1 - b j) (-(b j - ξ ^ j))
    rw [show 1 - b j - -(b j - ξ ^ j) = 1 - ξ ^ j by ring, norm_neg] at h5
    have : 4 / (k : ℝ) = 3 / k + 1 / k := by ring
    linarith
  have hest : ∀ j, 1 ≤ j → j ≤ k → ‖(ξ ^ j)⁻¹ * b j - (β : ℝ)‖ ≤ 2 * k * (j - 1) * q ^ 2 := by
    intro j h1
    induction j, h1 using Nat.le_induction with
    | base =>
      intro _
      rw [hb, hb0, Qr_b0 h0, pow_one, inv_mul_cancel_left₀ hξ0, sub_self]; simp
    | succ j h1 ih =>
      intro h2
      have h3 := ih (by omega)
      have h4 := hnear j h1 (by omega) h3
      have h6 := hfar j h1 (by omega) h4
      have hbj := hle j
      have hk1 : 1 / (k : ℝ) ≤ 1 / 2 := one_div_le_one_div_of_le two_pos hk0
      -- `|1 - r b| ≥ 2/k`
      have h7 : 2 / (k : ℝ) ≤ ‖1 - rs q * b j‖ := by
        have h8 := norm_sub_le (1 - rs q * b j) (((1 - rs q : ℝ) : ℂ) * b j)
        rw [show 1 - (rs q : ℂ) * b j - ((1 - rs q : ℝ) : ℂ) * b j = 1 - b j by push_cast; ring, norm_mul, norm_real,
          Real.norm_of_nonneg hr3] at h8
        have h9 : (1 - rs q) * ‖b j‖ ≤ 1 / k := by
          rw [le_div_iff₀ hkp]
          have : (1 - rs q) * ‖b j‖ ≤ 2 * q ^ 2 * 2 := by gcongr; linarith
          nlinarith only [h0, hq1, hqk1, this]
        have : 3 / (k : ℝ) = 2 / k + 1 / k := by ring
        linarith
      have hne : 1 - rs q * b j ≠ 0 := norm_pos_iff.1 (lt_of_lt_of_le (by positivity) h7)
      have h8 : (ξ ^ (j + 1))⁻¹ * b (j + 1) - (β : ℝ) = ((ξ ^ j)⁻¹ * b j - (β : ℝ)) +
          (ξ ^ j)⁻¹ * (-(b j * ((1 - rs q : ℝ) : ℂ) * (1 + b j) / (1 - rs q * b j))) := by
        rw [hb, Qr_sub hne, pow_succ, mul_inv, mul_assoc, inv_mul_cancel_left₀ hξ0]
        push_cast; ring
      rw [h8]
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul, norm_inv, hξj, inv_one, one_mul, norm_neg, norm_div, norm_mul, norm_mul, norm_real, Real.norm_of_nonneg hr3]
      have h9 : ‖b j‖ * (1 - rs q) * ‖1 + b j‖ / ‖1 - rs q * b j‖ ≤ 2 * k * q ^ 2 := by
        have h10 : ‖1 + b j‖ ≤ 2 := (norm_add_le _ _).trans (by rw [norm_one]; linarith)
        calc ‖b j‖ * (1 - rs q) * ‖1 + b j‖ / ‖1 - rs q * b j‖ ≤ 1 * (2 * q ^ 2) * 2 / (2 / k) := by gcongr
          _ = 2 * k * q ^ 2 := by field_simp
      push_cast; linarith
  refine ⟨hest, ?_, fun j h1 h2 => ?_, ?_, by linarith only [hqk1]⟩
  · -- `χ(z_n)`
    have h1 := hest k (by omega) le_rfl
    rw [hξ.pow_eq_one, inv_one, one_mul] at h1
    set e := b k - (β : ℝ) with he
    have h2 : ‖e‖ ≤ q / 50 := by
      refine h1.trans ?_
      have : 2 * k * ((k : ℝ) - 1) * q ^ 2 ≤ 2 * k * k * q ^ 2 := by gcongr; linarith
      nlinarith only [h0, hqk]
    have hb' : b k = β + e := by rw [he]; ring
    rw [hb']
    exact chi_zn h0 hq1 h2
  · refine chi_near_one hk0 h0 hqk1 (hle j) (hfar j h1 h2 (hnear j h1 h2.le (hest j h1 h2.le)))
  · refine chi_near_one hk0 h0 hqk1 (by rw [norm_inv, hξ1, inv_one]) ?_
    have h1 := hroot (k - 1) (by omega) (by omega)
    have h2 : ξ⁻¹ = ξ ^ (k - 1) := by
      refine inv_eq_of_mul_eq_one_right ?_
      rw [← pow_succ', Nat.sub_add_cancel (by omega), hξ.pow_eq_one]
    rw [h2]
    refine le_trans ?_ h1
    gcongr; norm_num

theorem lemma_10_4_a_pos {q : ℝ} (h0 : 0 < q) (hq : q ≤ 1 / Real.sqrt 3) :
    chi q (Qr (rs q) (b0 q)) = (((1 - q ^ 2) / (3 + q ^ 2) : ℝ) : ℂ) ∧ 1 / 5 ≤ (1 - q ^ 2) / (3 + q ^ 2) ∧
      (1 - q ^ 2) / (3 + q ^ 2) ≤ 1 / 3 := by
  have h3 : q ^ 2 ≤ 1 / 3 := by
    have := pow_le_pow_left₀ h0.le hq 2
    rwa [div_pow, one_pow, Real.sq_sqrt (by norm_num)] at this
  refine ⟨?_, ?_, ?_⟩
  · rw [Qr_b0 h0]
    have h : chi q ((b0 q ^ 2 : ℝ) : ℂ) = (((1 - b0 q ^ 2 - q * (1 + b0 q ^ 2)) / (1 - b0 q ^ 2 + q * (1 + b0 q ^ 2)) : ℝ) : ℂ) := by
      rw [chi]; push_cast; ring
    rw [h]; congr 1
    have h1 : 1 - b0 q ^ 2 = 4 * q / (1 + q) ^ 2 := by rw [b0]; field_simp; ring
    have h2 : 1 + b0 q ^ 2 = 2 * (1 + q ^ 2) / (1 + q) ^ 2 := by rw [b0]; field_simp; ring
    rw [h1, h2, show 4 * q / (1 + q) ^ 2 - q * (2 * (1 + q ^ 2) / (1 + q) ^ 2) = 2 * q * (1 - q ^ 2) / (1 + q) ^ 2 by ring,
      show 4 * q / (1 + q) ^ 2 + q * (2 * (1 + q ^ 2) / (1 + q) ^ 2) = 2 * q * (3 + q ^ 2) / (1 + q) ^ 2 by ring]
    field_simp
  · rw [div_le_div_iff₀ (by norm_num) (by positivity)]; linarith
  · rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith

end MLC.Centers
end
