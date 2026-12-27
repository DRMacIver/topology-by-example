/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LemmaA2.NormalFamilies

@[expose] public section

/-! # LemmaA2, Automorphisms

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 16. Commuting automorphisms of the disk -/

/-- **The Riemann mapping theorem** (PROVED (`ParaJ.riemann`), textbook: Rudin, Real and Complex Analysis, 14.8 with 13.11) for a plane
domain that contains the filled hulls of its compact subsets; this is the form in which simple connectivity is
established in the proof of Lemma A.2, Step 3. Mathlib has the first two steps of the proof only. -/
def RiemannMapping : Prop := ∀ U : Set ℂ, IsOpen U → IsPreconnected U → U ≠ univ →
  (∀ K ⊆ U, IsCompact K → ∀ x ∉ K, Bornology.IsBounded (connectedComponentIn Kᶜ x) → x ∈ U) → ∀ a ∈ U,
  ∃ ψ χ : ℂ → ℂ, DifferentiableOn ℂ ψ (ball 0 1) ∧ MapsTo ψ (ball 0 1) U ∧ DifferentiableOn ℂ χ U ∧
    MapsTo χ U (ball 0 1) ∧ (∀ z ∈ ball (0 : ℂ) 1, χ (ψ z) = z) ∧ (∀ x ∈ U, ψ (χ x) = x) ∧ ψ 0 = a

/-- `φ` is an automorphism of the unit disk with inverse `φ'`. -/
structure Aut (φ φ' : ℂ → ℂ) : Prop where
  diff : DifferentiableOn ℂ φ (ball 0 1)
  maps : MapsTo φ (ball 0 1) (ball 0 1)
  diff' : DifferentiableOn ℂ φ' (ball 0 1)
  maps' : MapsTo φ' (ball 0 1) (ball 0 1)
  left : ∀ z ∈ ball (0 : ℂ) 1, φ' (φ z) = z
  right : ∀ z ∈ ball (0 : ℂ) 1, φ (φ' z) = z

lemma Pick_φ_self (w : ℂ) : Pick.φ w w = 0 := by simp [Pick.φ]
lemma Pick_φ_zero (w : ℂ) : Pick.φ w 0 = -w := by simp [Pick.φ]

/-- Automorphisms of the disk are Möbius maps. -/
lemma Aut.formula {φ φ' : ℂ → ℂ} (h : Aut φ φ') : ∃ ω : ℂ, ‖ω‖ = 1 ∧ ∀ z ∈ ball (0 : ℂ) 1,
    φ z * (1 + (starRingEnd ℂ) (φ 0) * (ω * z)) = ω * z + φ 0 := by
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  set w := φ 0 with hw
  have hw1 : ‖w‖ < 1 := by simpa using h.maps h00
  have hw1' : ‖-w‖ < 1 := by rwa [norm_neg]
  have hφ : ∀ z ∈ ball (0 : ℂ) 1, ‖φ z‖ < 1 := fun z hz => by simpa using h.maps hz
  set F : ℂ → ℂ := fun z => Pick.φ w (φ z) with hF
  have hF0 : F 0 = 0 := Pick_φ_self w
  have hFd : DifferentiableOn ℂ F (ball 0 1) := (Pick.φ_diff hw1).comp h.diff h.maps
  have hFm : MapsTo F (ball 0 1) (ball 0 1) := fun z hz => by simpa using Pick.φ_lt hw1 (hφ z hz)
  set F' : ℂ → ℂ := fun z => φ' (Pick.φ (-w) z) with hF'
  have hm1 : MapsTo (Pick.φ (-w)) (ball 0 1) (ball 0 1) := fun z hz => by simpa using Pick.φ_lt hw1' (by simpa using hz)
  have hF'0 : F' 0 = 0 := by simp only [hF', Pick_φ_zero, neg_neg]; rw [hw]; exact h.left 0 h00
  have hF'd : DifferentiableOn ℂ F' (ball 0 1) := h.diff'.comp (Pick.φ_diff hw1') hm1
  have hF'm : MapsTo F' (ball 0 1) (ball 0 1) := fun z hz => h.maps' (hm1 hz)
  have hFF : ∀ z ∈ ball (0 : ℂ) 1, F' (F z) = z := fun z hz => by
    simp only [hF, hF']; rw [Pick.φ_neg hw1 (hφ z hz)]; exact h.left z hz
  have hnorm : ∀ z ∈ ball (0 : ℂ) 1, ‖F z‖ = ‖z‖ := fun z hz => by
    refine le_antisymm (norm_le_norm_of_mapsTo_ball hFd (hFm.mono_right ball_subset_closedBall) hF0 (by simpa using hz)) ?_
    have := norm_le_norm_of_mapsTo_ball hF'd (hF'm.mono_right ball_subset_closedBall) hF'0 (z := F z) (by simpa using hFm hz)
    rwa [hFF z hz] at this
  have hz₀ : ((1 / 2 : ℝ) : ℂ) ∈ ball (0 : ℂ) 1 := by
    rw [mem_ball_zero_iff, norm_real, Real.norm_of_nonneg (by norm_num)]; norm_num
  obtain ⟨ω, hω, hE⟩ := affine_of_mapsTo_ball_of_exists_norm_dslope_eq_div' (R₂ := 1) hFd
    (by rw [hF0]; exact hFm.mono_right ball_subset_closedBall) ⟨_, hz₀, by
      rw [dslope_of_ne _ (by norm_num), slope_def_field, hF0, sub_zero, sub_zero, norm_div, hnorm _ hz₀, div_self (by norm_num),
        div_one]⟩
  refine ⟨ω, by rw [hω]; norm_num, fun z hz => ?_⟩
  have h1 : F z = ω * z := by have := hE hz; simp only [hF0] at this; rw [this]; simp [mul_comm]
  have h2 : φ z = Pick.φ (-w) (ω * z) := by rw [← h1]; exact (Pick.φ_neg hw1 (hφ z hz)).symm
  have h3 : ‖ω * z‖ < 1 := by rw [norm_mul, hω]; simpa using hz
  have h4 := Pick.den_ne hw1' h3
  rw [h2, Pick.φ, show 1 + (starRingEnd ℂ) w * (ω * z) = 1 - (starRingEnd ℂ) (-w) * (ω * z) by rw [map_neg]; ring,
    div_mul_cancel₀ _ h4]
  ring

/-- The closed sector `{r e^{iθ} : 0 ≤ r ≤ 1, θ₁ ≤ θ ≤ θ₂}`. -/
noncomputable def sector (θ₁ θ₂ : ℝ) : Set ℂ := (fun x : ℝ × ℝ => (x.1 : ℂ) * Complex.exp (x.2 * I)) '' (Icc 0 1 ×ˢ Icc θ₁ θ₂)

lemma isCompact_sector (θ₁ θ₂ : ℝ) : IsCompact (sector θ₁ θ₂) :=
  (isCompact_Icc.prod isCompact_Icc).image (by fun_prop)

lemma norm_expI (θ : ℝ) : ‖Complex.exp (θ * I)‖ = 1 := Complex.norm_exp_ofReal_mul_I θ

/-- **Finite overlap.** For a commuting family of automorphisms of the disk with a discrete orbit of `0` there is a
sector that meets its image under only finitely many members of the family. -/
theorem finite_overlap {ι : Type*} {φ φ' : ι → ℂ → ℂ} (ha : ∀ i, Aut (φ i) (φ' i))
    (hc : ∀ i k, ∀ z ∈ ball (0 : ℂ) 1, φ i (φ k z) = φ k (φ i z)) (hd : ∀ r < 1, {i | ‖φ i 0‖ ≤ r}.Finite) :
    ∃ θ₁ θ₂ : ℝ, θ₁ < θ₂ ∧ θ₂ < θ₁ + 1 ∧ {i | ∃ z ∈ ball (0 : ℂ) 1 ∩ sector θ₁ θ₂, φ i z ∈ sector θ₁ θ₂}.Finite := by
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  by_cases hid : ∀ i, φ i 0 = 0 ∧ ∀ z ∈ ball (0 : ℂ) 1, φ i z = z
  · refine ⟨0, 1 / 2, by norm_num, by norm_num, (hd 0 one_pos).subset fun i _ => ?_⟩
    simp [(hid i).1]
  push Not at hid
  obtain ⟨i₀, hi₀⟩ := hid
  choose ω hω hform using fun i => (ha i).formula
  set W := φ i₀ 0
  set O := ω i₀
  -- the fixed points
  set P : Polynomial ℂ := Polynomial.C ((starRingEnd ℂ) W * O) * Polynomial.X ^ 2 + Polynomial.C (1 - O) * Polynomial.X
    - Polynomial.C W with hP
  have hPe : ∀ z, P.eval z = z * (1 + (starRingEnd ℂ) W * (O * z)) - (O * z + W) := fun z => by simp [hP]; ring
  have hP0 : P ≠ 0 := fun h => by
    have e0 : W = 0 := by have := hPe 0; rw [h] at this; simp at this; exact this
    have e1 : O = 1 := by have := hPe 1; rw [h, e0] at this; simp at this; linear_combination this
    obtain ⟨z, hz, hz'⟩ := hi₀ e0
    refine hz' ?_
    have := hform i₀ z hz
    change φ i₀ z * (1 + (starRingEnd ℂ) W * (O * z)) = O * z + W at this
    rw [e0, e1] at this; simpa using this
  -- a sector that avoids the fixed points
  obtain ⟨θ₁, θ₂, h12, h12', hav⟩ : ∃ θ₁ θ₂ : ℝ, θ₁ < θ₂ ∧ θ₂ < θ₁ + 1 ∧ ∀ z ∈ sector θ₁ θ₂, ‖z‖ = 1 → P.eval z ≠ 0 := by
    have hbad : {θ : ℝ | θ ∈ Ioo (0 : ℝ) 1 ∧ P.eval (Complex.exp (θ * I)) = 0}.Finite := by
      refine Set.Finite.of_finite_image (f := fun θ : ℝ => Complex.exp (θ * I)) ((P.rootSet_finite ℂ).subset ?_) ?_
      · rintro _ ⟨θ, ⟨-, hθ⟩, rfl⟩
        rw [Polynomial.mem_rootSet]; exact ⟨hP0, by simpa using hθ⟩
      · rintro a ⟨ha, -⟩ b ⟨hb, -⟩ hab
        have h1 := congrArg Complex.arg hab
        have hpi := Real.pi_gt_three
        simp only at h1
        rwa [Complex.arg_exp_mul_I, Complex.arg_exp_mul_I, (toIocMod_eq_self _).2 ⟨by linarith [ha.1], by linarith [ha.2]⟩,
          (toIocMod_eq_self _).2 ⟨by linarith [hb.1], by linarith [hb.2]⟩] at h1
    have hop : IsOpen (Ioo (0 : ℝ) 1 \ {θ : ℝ | θ ∈ Ioo (0 : ℝ) 1 ∧ P.eval (Complex.exp (θ * I)) = 0}) :=
      isOpen_Ioo.sdiff hbad.isClosed
    obtain ⟨t, ht⟩ : (Ioo (0 : ℝ) 1 \ {θ : ℝ | θ ∈ Ioo (0 : ℝ) 1 ∧ P.eval (Complex.exp (θ * I)) = 0}).Nonempty :=
      ((Ioo_infinite one_pos).sdiff hbad).nonempty
    obtain ⟨e, he, heb⟩ := Metric.isOpen_iff.1 hop t ht
    refine ⟨t, t + min (e / 2) (1 / 2), by have : 0 < min (e / 2) (1 / 2) := by positivity
                                           linarith, by have := min_le_right (e / 2) (1 / 2 : ℝ); linarith, ?_⟩
    rintro _ ⟨⟨s, θ⟩, ⟨hs, hθ⟩, rfl⟩ h1 h2
    simp only [norm_mul, norm_expI, mul_one, norm_real, Real.norm_of_nonneg hs.1] at h1
    simp only [h1, ofReal_one, one_mul] at h2
    have h3 : θ ∈ ball t e := by
      have := min_le_left (e / 2) (1 / 2 : ℝ)
      rw [mem_ball, Real.dist_eq, abs_of_nonneg (by linarith [hθ.1])]; linarith [hθ.2]
    exact (heb h3).2 ⟨(heb h3).1, h2⟩
  refine ⟨θ₁, θ₂, h12, h12', ?_⟩
  by_contra hinf
  have hinf : {i | ∃ z ∈ ball (0 : ℂ) 1 ∩ sector θ₁ θ₂, φ i z ∈ sector θ₁ θ₂}.Infinite := hinf
  set i := hinf.natEmbedding
  have hi : ∀ k, ∃ z ∈ ball (0 : ℂ) 1 ∩ sector θ₁ θ₂, φ (i k).1 z ∈ sector θ₁ θ₂ := fun k => (i k).2
  choose z hz hz' using hi
  let 𝒱 : Ultrafilter ℕ := hyperfilter ℕ
  have hlt : ∀ i, ‖φ i 0‖ < 1 := fun i => by simpa using (ha i).maps h00
  -- limits
  obtain ⟨ξ, hξ, -⟩ := exists_lim (𝒰 := 𝒱) (u := fun k => φ (i k).1 0) (B := 1) (Eventually.of_forall fun k => (hlt _).le)
  obtain ⟨o, ho, -⟩ := exists_lim (𝒰 := 𝒱) (u := fun k => ω (i k).1) (B := 1) (Eventually.of_forall fun k => (hω _).le)
  have ho1 : ‖o‖ = 1 := tendsto_nhds_unique ho.norm (by simp only [hω]; exact tendsto_const_nhds)
  have hξ1 : ‖ξ‖ = 1 := by
    refine le_antisymm (le_of_tendsto hξ.norm (Eventually.of_forall fun k => (hlt _).le)) (le_of_forall_lt fun r hr => ?_)
    obtain ⟨r', h1, h2⟩ := exists_between hr
    refine h1.trans_le (ge_of_tendsto hξ.norm ?_)
    have h3 : {k | ‖φ (i k).1 0‖ ≤ r'}.Finite := (hd r' h2).preimage fun a _ b _ hab => i.injective (Subtype.ext hab)
    have h4 : ∀ᶠ k in (𝒱 : Filter ℕ), k ∉ {k | ‖φ (i k).1 0‖ ≤ r'} := by
      exact hyperfilter_le_cofinite h3.compl_mem_cofinite
    filter_upwards [h4] with k hk
    exact (not_le.1 hk).le
  have hξξ : (starRingEnd ℂ) ξ * ξ = 1 := by rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, hξ1]; norm_num
  have hξ' : Tendsto (fun k => (starRingEnd ℂ) (φ (i k).1 0)) 𝒱 (𝓝 ((starRingEnd ℂ) ξ)) :=
    (Complex.continuous_conj.tendsto ξ).comp hξ
  -- the limit of the relation `φ_k(x_k) = y_k`
  have key : ∀ (x y : ℕ → ℂ) (x₀ y₀ : ℂ), (∀ k, x k ∈ ball (0 : ℂ) 1) → (∀ k, φ (i k).1 (x k) = y k) →
      Tendsto x 𝒱 (𝓝 x₀) → Tendsto y 𝒱 (𝓝 y₀) → y₀ = ξ ∨ o * x₀ = -ξ := fun x y x₀ y₀ hx hxy h1 h2 => by
    have h3 : Tendsto (fun k => y k * (1 + (starRingEnd ℂ) (φ (i k).1 0) * (ω (i k).1 * x k))) 𝒱
        (𝓝 (y₀ * (1 + (starRingEnd ℂ) ξ * (o * x₀)))) := h2.mul (tendsto_const_nhds.add (hξ'.mul (ho.mul h1)))
    have h4 : Tendsto (fun k => ω (i k).1 * x k + φ (i k).1 0) 𝒱 (𝓝 (o * x₀ + ξ)) := (ho.mul h1).add hξ
    have h5 : y₀ * (1 + (starRingEnd ℂ) ξ * (o * x₀)) = o * x₀ + ξ := by
      refine tendsto_nhds_unique h3 (h4.congr fun k => ?_)
      rw [← hform _ _ (hx k), hxy]
    have h6 : (y₀ - ξ) * (ξ + o * x₀) = 0 := by
      linear_combination ξ * h5 - y₀ * o * x₀ * hξξ
    rcases mul_eq_zero.1 h6 with h7 | h7
    · exact Or.inl (sub_eq_zero.1 h7)
    · exact Or.inr (by linear_combination h7)
  set v := φ i₀ 0
  have hv : v ∈ ball (0 : ℂ) 1 := (ha i₀).maps h00
  -- fixed points of the member `i₀`
  have hfix : ∀ (x : ℕ → ℂ) (x₀ : ℂ), (∀ k, x k ∈ ball (0 : ℂ) 1) → Tendsto x 𝒱 (𝓝 x₀) →
      Tendsto (fun k => φ i₀ (x k)) 𝒱 (𝓝 x₀) → P.eval x₀ = 0 := fun x x₀ hx h1 h2 => by
    rw [hPe, sub_eq_zero]
    have h3 : Tendsto (fun k => φ i₀ (x k) * (1 + (starRingEnd ℂ) W * (O * x k))) 𝒱
        (𝓝 (x₀ * (1 + (starRingEnd ℂ) W * (O * x₀)))) :=
      h2.mul (tendsto_const_nhds.add (tendsto_const_nhds.mul (tendsto_const_nhds.mul h1)))
    refine tendsto_nhds_unique h3 (((tendsto_const_nhds.mul h1).add tendsto_const_nhds).congr fun k => ?_)
    exact (hform i₀ _ (hx k)).symm
  have lim_of : ∀ x : ℕ → ℂ, (∀ k, x k ∈ ball (0 : ℂ) 1) → ∃ x₀, Tendsto x 𝒱 (𝓝 x₀) := fun x hx => by
    obtain ⟨x₀, h, -⟩ := exists_lim (𝒰 := 𝒱) (u := x) (B := 1) (Eventually.of_forall fun k => by
      have := hx k; rw [mem_ball_zero_iff] at this; exact this.le)
    exact ⟨x₀, h⟩
  have hξΛ : P.eval ξ = 0 := by
    refine hfix (fun k => φ (i k).1 0) ξ (fun k => (ha _).maps h00) hξ ?_
    obtain ⟨y₀, hy₀⟩ := lim_of (fun k => φ i₀ (φ (i k).1 0)) fun k => (ha _).maps ((ha _).maps h00)
    rcases key (fun _ => v) (fun k => φ i₀ (φ (i k).1 0)) v y₀ (fun _ => hv) (fun k => hc _ _ 0 h00) tendsto_const_nhds hy₀
      with h1 | h1
    · rwa [h1] at hy₀
    · have := congrArg norm h1
      rw [norm_mul, ho1, one_mul, norm_neg, hξ1] at this
      rw [mem_ball_zero_iff] at hv; exact absurd this hv.ne
  have hη : ∀ x₀, o * x₀ = -ξ → ‖x₀‖ = 1 ∧ P.eval x₀ = 0 := fun x₀ hx₀ => by
    refine ⟨by have := congrArg norm hx₀; rwa [norm_mul, ho1, one_mul, norm_neg, hξ1] at this, ?_⟩
    have ho0 : o ≠ 0 := norm_pos_iff.1 (by rw [ho1]; exact one_pos)
    have hu : ∀ k, φ' (i k).1 0 ∈ ball (0 : ℂ) 1 := fun k => (ha _).maps' h00
    obtain ⟨u₀, hu₀⟩ := lim_of _ hu
    have e1 : u₀ = x₀ := by
      rcases key _ (fun _ => 0) u₀ 0 hu (fun k => (ha _).right 0 h00) hu₀ tendsto_const_nhds with h1 | h1
      · rw [← h1, norm_zero] at hξ1; exact absurd hξ1 zero_ne_one
      · exact mul_left_cancel₀ ho0 (h1.trans hx₀.symm)
    rw [e1] at hu₀
    refine hfix _ x₀ hu hu₀ ?_
    have hu' : ∀ k, φ i₀ (φ' (i k).1 0) ∈ ball (0 : ℂ) 1 := fun k => (ha _).maps (hu k)
    obtain ⟨y₀, hy₀⟩ := lim_of _ hu'
    rcases key _ (fun _ => v) y₀ v hu' (fun k => by rw [hc _ _ _ (hu k), (ha _).right 0 h00]) hy₀ tendsto_const_nhds
      with h1 | h1
    · rw [mem_ball_zero_iff, h1, hξ1] at hv; exact absurd hv (lt_irrefl _)
    · rwa [mul_left_cancel₀ ho0 (h1.trans hx₀.symm)] at hy₀
  -- the contradiction
  have hcl := (isCompact_sector θ₁ θ₂).isClosed
  obtain ⟨x₀, hx₀⟩ := lim_of z fun k => (hz k).1
  obtain ⟨y₀, hy₀⟩ := lim_of (fun k => φ (i k).1 (z k)) fun k => (ha _).maps (hz k).1
  have hx₀S := hcl.mem_of_tendsto hx₀ (Eventually.of_forall fun k => (hz k).2)
  have hy₀S := hcl.mem_of_tendsto hy₀ (Eventually.of_forall hz')
  rcases key z _ x₀ y₀ (fun k => (hz k).1) (fun k => rfl) hx₀ hy₀ with h1 | h1
  · exact hav y₀ hy₀S (by rw [h1, hξ1]) (by rw [h1]; exact hξΛ)
  · exact hav x₀ hx₀S (hη x₀ h1).1 (hη x₀ h1).2

end MLC.Ident
