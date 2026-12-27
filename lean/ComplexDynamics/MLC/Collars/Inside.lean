/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Collars.Multipliers

@[expose] public section

/-! # Collars, Inside

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near
namespace Cyc
variable {C Λ : ℝ} {Z : Cyc C Λ} {s : ℂ} {a c b : ℝ}

lemma dvd_of_dvd_mul {m : ℤ} (h : (Z.n : ℤ) ∣ m * Z.h) : (Z.k : ℤ) ∣ m := by
  have hk : (0 : ℤ) < Z.k := by have := Z.two_le; omega
  have e1 := Int.emod_nonneg m hk.ne'
  have e2 := Int.emod_lt_of_pos m hk
  rcases e1.eq_or_lt with h0 | h0
  · exact Int.dvd_of_emod_eq_zero h0.symm
  · exfalso
    refine Z.ord (m % Z.k).toNat (by omega) (by omega) ?_
    rw [Int.toNat_of_nonneg e1]
    have h1 : m % Z.k * (Z.h : ℤ) = m * Z.h - m / Z.k * (Z.k * Z.h) := by
      have := Int.emod_add_mul_ediv m Z.k; linear_combination (Z.h : ℤ) * this
    rw [h1]; exact dvd_sub h (Dvd.dvd.mul_left Z.kh _)

lemma par_period' (i m : ℤ) (s ω : ℂ) : Z.par i s (ω + 2 * π * (m * Z.k)) = Z.par i s ω := by
  have := par_shift (Z := Z) i (m * Z.k) s ω
  push_cast at this
  rw [this, par_congr (i := i)]
  rw [add_sub_cancel_left, mul_assoc]; exact Dvd.dvd.mul_left Z.kh _

/-- reduction of the parameter by the period `2πk`, to an interval that starts at `x` -/
lemma re_red_k (Z : Cyc C Λ) (x : ℝ) (ω : ℂ) : ∃ (m : ℤ) (ω₁ : ℂ), ω = ω₁ + 2 * π * (m * Z.k) ∧ ω₁.re ∈ Ico x (x + 2 * π * Z.k) ∧
    ω₁.im = ω.im := by
  have hk : (0 : ℝ) < Z.k := by have := Z.two_le; exact_mod_cast (by omega : 0 < Z.k)
  have hpi : 0 < 2 * π * Z.k := by positivity
  have hfl := Int.floor_le ((ω.re - x) / (2 * π * Z.k))
  have hfl2 := Int.lt_floor_add_one ((ω.re - x) / (2 * π * Z.k))
  rw [le_div_iff₀ hpi] at hfl
  rw [div_lt_iff₀ hpi] at hfl2
  set m := ⌊(ω.re - x) / (2 * π * Z.k)⌋
  have e : (2 * π * (m * Z.k) : ℂ) = ((m * (2 * π * Z.k) : ℝ) : ℂ) := by push_cast; ring
  refine ⟨m, ω - 2 * π * (m * Z.k), by ring, ?_, by rw [e, sub_im, ofReal_im, sub_zero]⟩
  rw [e, sub_re, ofReal_re]; constructor <;> linarith

namespace Good
variable (G : Good Z s a c b)
include G

lemma cont_line (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc a b) : Continuous fun χ : ℝ => Z.par i s (χ + lam * I) := by
  rw [← continuousOn_univ]
  exact (G.cont i).comp (by fun_prop) fun χ _ => by simpa using hl

lemma isCompact_curve (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc a b) : IsCompact (Z.curve i s lam) := by
  have : Z.curve i s lam = (fun χ : ℝ => Z.par i s (χ + lam * I)) '' Icc 0 (2 * π * Z.k) := by
    ext z
    constructor
    · rintro ⟨ω, hω, rfl⟩
      obtain ⟨m, ω₁, rfl, hre, him⟩ := re_red_k Z 0 ω
      rw [zero_add] at hre
      refine ⟨ω₁.re, ⟨hre.1, hre.2.le⟩, ?_⟩
      simp only
      rw [par_period']; congr 1
      apply Complex.ext
      · simp
      · rw [him, hω]; simp
    · rintro ⟨χ, -, rfl⟩; exact ⟨_, by simp, rfl⟩
  rw [this]; exact isCompact_Icc.image (G.cont_line i hl)

omit G in
lemma curve_nonempty (i : ℤ) (s : ℂ) (lam : ℝ) : (Z.curve i s lam).Nonempty := ⟨_, lam * I, by simp, rfl⟩

/-- the level is well defined -/
lemma level_unique {i j : ℤ} {ω : ℂ} {lam : ℝ} (hω : ω.im ∈ Icc a b) (hl : lam ∈ Icc a b)
    (h : Z.par i s ω ∈ Z.curve j s lam) : ω.im = lam ∧ Z.Same i j := by
  obtain ⟨ω', hω', he⟩ := h
  obtain ⟨m, hm, h1⟩ := G.inj i j ω ω' hω (by rwa [hω']) he
  exact ⟨by rw [h1, ← hω']; simp, m, hm⟩

omit G in
/-- the part of the collar above, below the level `lam` -/
lemma band_conn (G : Good Z s a c b) (i : ℤ) {S : Set ℝ} (hS : S.OrdConnected) (hS2 : S ⊆ Icc a b) :
    IsPreconnected (Z.par i s '' {ω | ω.im ∈ S}) := by
  refine IsPreconnected.image ?_ _ ((G.cont i).mono fun ω h => hS2 h)
  have : Convex ℝ {ω : ℂ | ω.im ∈ S} := hS.convex.linear_preimage imLm
  exact this.isPreconnected

lemma band_off (i : ℤ) {S : Set ℝ} (hS2 : S ⊆ Icc a b) {lam : ℝ} (hl : lam ∈ Icc a b) (hlS : lam ∉ S) (j : ℤ) :
    Z.par i s '' {ω | ω.im ∈ S} ⊆ (Z.curve j s lam)ᶜ := by
  rintro _ ⟨ω, hω, rfl⟩ h
  have hω' : ω.im ∈ S := hω
  have := (G.level_unique (hS2 hω') hl h).1
  exact hlS (this ▸ hω')

/-- every component of the complement of a curve contains points of the collar, just above or just below -/
lemma near_band (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) (hlb : lam < b) {z : ℂ} (hz : z ∉ Z.curve i s lam) :
    ∃ ω : ℂ, Z.par i s ω ∈ connectedComponentIn (Z.curve i s lam)ᶜ z ∧ (ω.im ∈ Ioc lam b ∨ ω.im ∈ Ico a lam) := by
  have hac := G.ac
  have hl' : lam ∈ Icc a b := ⟨by linarith [hl.1], hl.2⟩
  obtain ⟨p, ⟨ω, hω, rfl⟩, hp2⟩ := exists_frontier (G.isCompact_curve i hl').isClosed (curve_nonempty i s lam) hz
  obtain ⟨d, hd, H⟩ := G.inv i ω (by rwa [hω]) (min (c - a) (b - lam)) (lt_min (by linarith) (by linarith))
  obtain ⟨y, hy1, hy2⟩ := Metric.mem_closure_iff.1 hp2 d hd
  rw [dist_comm, dist_eq_norm_sub] at hy2
  obtain ⟨ω', h1, h2⟩ := H _ hy2
  rw [add_sub_cancel] at h2
  have h3 := (abs_im_le_norm _).trans_lt h1
  rw [sub_im, hω] at h3
  have h4 := abs_lt.1 (h3.trans_le (min_le_left _ _))
  have h5 := abs_lt.1 (h3.trans_le (min_le_right _ _))
  refine ⟨ω', h2 ▸ hy1, ?_⟩
  rcases lt_trichotomy ω'.im lam with h | h | h
  · exact Or.inr ⟨by linarith [hl.1, h4.1], h⟩
  · exact absurd ⟨ω', h, h2.symm⟩ (connectedComponentIn_subset _ _ hy1)
  · exact Or.inl ⟨h, by linarith [h5.2]⟩

open MLC.Sides (crosscut two_points arc_full) in
/-- the two sides of a curve are in different components -/
lemma sides (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) (hlb : lam < b) {ω₁ ω₂ : ℂ} (h1 : ω₁.im ∈ Ioc lam b) (h2 : ω₂.im ∈ Ico a lam) :
    Z.par i s ω₁ ∉ connectedComponentIn (Z.curve i s lam)ᶜ (Z.par i s ω₂) := by
  have hla : a < lam := G.ac.trans_le hl.1
  have hl' : lam ∈ Icc a b := ⟨hla.le, hl.2⟩
  obtain ⟨N, hN⟩ : ∃ N, N = 2 * π * Z.k := ⟨_, rfl⟩
  have hk : (2 : ℝ) ≤ Z.k := by exact_mod_cast Z.two_le
  have hN1 : 1 < N := by rw [hN]; nlinarith [Real.pi_gt_three]
  let g : ℝ → ℂ := fun χ => Z.par i s (χ + lam * I)
  have gc : Continuous g := G.cont_line i hl'
  have ginj : ∀ {χ χ'}, |χ - χ'| < N → g χ = g χ' → χ = χ' := fun {χ χ'} h e => by
    obtain ⟨m, hm, h3⟩ := G.inj i i _ _ (by simpa using hl') (by simpa using hl') e
    obtain ⟨m', rfl⟩ := dvd_of_dvd_mul (Z := Z) (m := m) (by rwa [show i - (i + m * (Z.h : ℤ)) = -(m * Z.h) by ring, dvd_neg] at hm)
    have h4 : χ - χ' = N * m' := by have := congrArg re h3; simp at this; rw [hN]; linarith
    have h5 : |(m' : ℝ)| < 1 := by rw [h4, abs_mul, abs_of_pos (by linarith)] at h; nlinarith
    rw [show m' = 0 from Int.abs_lt_one_iff.1 (by exact_mod_cast h5)] at h4; simpa [sub_eq_zero] using h4
  have g0 : g N = g 0 := by have := par_period' (Z := Z) i 1 s (0 + lam * I); simp only [g, hN]; push_cast at this ⊢; rw [← this]; ring_nf
  have hΓ : Z.curve i s lam = g '' Icc 1 N ∪ g '' Icc 0 1 := by
    rw [union_comm, ← image_union, Icc_union_Icc_eq_Icc zero_le_one hN1.le]
    refine Subset.antisymm ?_ (by rintro _ ⟨χ, -, rfl⟩; exact ⟨_, by simp, rfl⟩)
    rintro _ ⟨ω, hω, rfl⟩
    obtain ⟨m, ω', rfl, h3, h4⟩ := re_red_k Z 0 ω
    exact ⟨ω'.re, ⟨h3.1, by linarith [h3.2]⟩, by rw [par_period']; simp only [g]; congr 1; apply Complex.ext <;> simp [h4, hω]⟩
  have hup := G.band_off i (S := Ioc lam b) (fun x hx => ⟨by linarith [hx.1], hx.2⟩) hl' (by simp) i
  have hdn := G.band_off i (S := Ico a lam) (fun x hx => ⟨hx.1, by linarith [hx.2]⟩) hl' (by simp) i
  rw [hΓ] at hup hdn ⊢
  obtain ⟨U, V, X, XU, XV⟩ := crosscut RayL.janiszewski (isCompact_Icc.image gc) (isPreconnected_Icc.image _ gc.continuousOn)
    (arc_full hN1.le gc.continuousOn fun χ h χ' h' => ginj (abs_sub_lt_iff.2 ⟨by linarith [h.2, h'.1], by linarith [h.1, h'.2]⟩))
    (isCompact_Icc.image gc) (isPreconnected_Icc.image _ gc.continuousOn) (two_points (x := g 1) (y := g 0) (by
        rintro _ ⟨⟨χ, h, rfl⟩, χ', h', e⟩
        by_cases h3 : χ' - χ = -N
        · right; rw [show χ = N by linarith [h.2, h'.1]]; exact g0
        · left; rw [← ginj (abs_lt.2 ⟨lt_of_le_of_ne (by linarith [h.2, h'.1]) (Ne.symm h3), by linarith [h.1, h'.2]⟩) e, le_antisymm h'.2 (by rw [ginj (abs_lt.2 ⟨lt_of_le_of_ne (by linarith [h.2, h'.1]) (Ne.symm h3), by linarith [h.1, h'.2]⟩) e]; exact h.1)])
      ⟨⟨1, ⟨le_rfl, hN1.le⟩, rfl⟩, 1, by simp, rfl⟩ ⟨⟨N, ⟨hN1.le, le_rfl⟩, g0⟩, 0, by simp, rfl⟩ fun e => one_ne_zero (ginj (by simpa using hN1) e))
    (G.band_conn i ordConnected_Ioc fun x hx => ⟨by linarith [hx.1], hx.2⟩) (G.band_conn i ordConnected_Ico fun x hx => ⟨hx.1, by linarith [hx.2]⟩) ⟨_, mem_image_of_mem _ h1⟩ ⟨_, mem_image_of_mem _ h2⟩ hup hdn (by
      rintro _ ⟨χ, -, rfl⟩ -
      obtain ⟨d, hd, H⟩ := G.inv i (χ + lam * I) (by simpa using hl') (min (b - lam) (lam - a)) (lt_min (by linarith) (by linarith))
      filter_upwards [ball_mem_nhds _ hd] with z hz hoff
      obtain ⟨ω, h3, h4⟩ := H (z - g χ) (mem_ball_iff_norm.1 hz)
      have h5 : |ω.im - lam| < min (b - lam) (lam - a) := by have := (abs_im_le_norm _).trans_lt h3; simpa using this
      have h6 := abs_lt.1 (h5.trans_le (min_le_left _ _)); have h7 := abs_lt.1 (h5.trans_le (min_le_right _ _))
      obtain rfl : Z.par i s ω = z := by rw [h4]; exact add_sub_cancel _ _
      rcases lt_trichotomy ω.im lam with h | h | h
      exacts [.inr ⟨ω, ⟨by linarith, h⟩, rfl⟩, absurd (hΓ ▸ ⟨ω, h, rfl⟩) hoff, .inl ⟨ω, ⟨h, by linarith⟩, rfl⟩])
  exact fun hcon => X.no_cross isPreconnected_connectedComponentIn (connectedComponentIn_subset _ _) hcon (XU ⟨_, h1, rfl⟩) (mem_connectedComponentIn (hdn ⟨_, h2, rfl⟩)) (XV ⟨_, h2, rfl⟩)

lemma dn_off (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) (j : ℤ) :
    Z.par i s '' {ω | ω.im ∈ Ico a lam} ⊆ (Z.curve j s lam)ᶜ :=
  G.band_off i (S := Ico a lam) (fun _ hx => ⟨hx.1, by linarith [hx.2, hl.2]⟩) ⟨by linarith [hl.1, G.ac], hl.2⟩ (by simp) j

lemma up_off (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) (j : ℤ) :
    Z.par i s '' {ω | ω.im ∈ Ioc lam b} ⊆ (Z.curve j s lam)ᶜ :=
  G.band_off i (S := Ioc lam b) (fun _ hx => ⟨by linarith [hx.1, hl.1, G.ac], hx.2⟩) ⟨by linarith [hl.1, G.ac], hl.2⟩ (by simp) j

lemma dn_conn (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) : IsPreconnected (Z.par i s '' {ω | ω.im ∈ Ico a lam}) :=
  G.band_conn i ordConnected_Ico fun _ hx => ⟨hx.1, by linarith [hx.2, hl.2]⟩

lemma up_conn (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) : IsPreconnected (Z.par i s '' {ω | ω.im ∈ Ioc lam b}) :=
  G.band_conn i ordConnected_Ioc fun _ hx => ⟨by linarith [hx.1, hl.1, G.ac], hx.2⟩

/-- one turn lowers the level -/
lemma turn (i : ℤ) {ω : ℂ} (hω : ω.im ∈ Icc c b) :
    ∃ ω', (f (Z.c s))^[Z.n] (Z.par i s ω) = Z.par i s ω' ∧ ω'.im ∈ Ico a ω.im := by
  have hac := G.ac
  obtain ⟨κ, hκ, -, hκ2, hκe⟩ := G.real
  obtain ⟨ω', h1, h2⟩ := G.step i ω ⟨by linarith [hω.1], hω.2⟩ 1 (by simp)
  have h3 := (abs_im_le_norm _).trans h2
  have h4 : (ω' - ω - I * exp s * (1 : ℝ)).im = ω'.im - ω.im + κ := by rw [hκe]; simp
  have h5 : ‖exp s * (1 : ℝ)‖ = κ := by rw [hκe]; simp [abs_of_pos hκ]
  rw [h4, h5] at h3
  have h6 := abs_le.1 h3
  refine ⟨ω', by rw [h1]; push_cast; ring, by linarith [h6.1, hω.1], by linarith [h6.2]⟩

/-- the points of the cycle at the vertex are joined to the lower part of the collar -/
lemma w_joined (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) {ω : ℂ} (hω : ω.im ∈ Ico a lam) {j : ℤ} (hj : Z.Same i j) :
    Z.w j s ∈ connectedComponentIn (Z.curve i s lam)ᶜ (Z.par i s ω) := by
  obtain ⟨S, hS, hwS, ⟨ω', hω'S, h1, h2⟩, h3⟩ := G.low j
  obtain ⟨m, hm⟩ := hj
  have hS' : S ⊆ (Z.curve i s lam)ᶜ := fun z hz ⟨ω₁, h4, h5⟩ => h3 i ω₁ (by rwa [h4]) (h5 ▸ hz)
  have e : Z.par j s ω' = Z.par i s (ω' + 2 * π * m) := by rw [par_shift, par_congr hm]
  have h4 := (G.dn_conn i hl).subset_connectedComponentIn (mem_image_of_mem _ hω) (G.dn_off i hl i)
    (mem_image_of_mem _ (show (ω' + 2 * π * m).im ∈ Ico a lam by simpa using ⟨h1, h2.trans_le hl.1⟩))
  rw [← e] at h4
  rw [connectedComponentIn_eq h4]
  exact hS.subset_connectedComponentIn hω'S hS' hwS

/-- the lower side of a curve is the outside: else the return would map the bounded lower side into itself, with two attracting
fixed points in it. -/
lemma dn_out (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) {ω : ℂ} (hω : ω.im ∈ Ico a lam) :
    Z.par i s ω ∉ Z.inside i s lam := by
  intro hin
  have hl' : lam ∈ Icc a b := ⟨by linarith [hl.1, G.ac], hl.2⟩
  have hs := G.hs
  have hΓ := G.isCompact_curve i hl'
  set Γ := Z.curve i s lam
  set U := connectedComponentIn Γᶜ (Z.par i s ω)
  have hU : IsOpen U := hΓ.isClosed.isOpen_compl.connectedComponentIn
  have hUin : U ⊆ fill Γ := fill_conn isPreconnected_connectedComponentIn (connectedComponentIn_subset _ _)
    (mem_connectedComponentIn (G.dn_off i hl i (mem_image_of_mem _ hω))) hin
  have hdn : Z.par i s '' {ω | ω.im ∈ Ico a lam} ⊆ fill Γ :=
    fill_conn (G.dn_conn i hl) (G.dn_off i hl i) (mem_image_of_mem _ hω) hin
  set F := (f (Z.c s))^[Z.n]
  have hF : Differentiable ℂ F := fun z => (hasDerivAt_iterate Z.n _ z).differentiableAt
  have hwi : F (Z.w i s) = Z.w i s := by simp only [F]; rw [iter_w hs, Z.per]
  have hwh : F (Z.w (i + Z.h) s) = Z.w (i + Z.h) s := by simp only [F]; rw [iter_w hs, Z.per]
  have hne : Z.w i s ≠ Z.w (i + Z.h) s := (Z.ne _ _ s hs (by simpa using Z.not_dvd_h)).symm
  have hΓF : F '' Γ ⊆ fill Γ := by
    rintro _ ⟨_, ⟨ω₁, h1, rfl⟩, rfl⟩
    obtain ⟨ω', h2, h3⟩ := G.turn i (ω := ω₁) (by rwa [h1])
    simp only [F]; rw [h2]
    exact hdn (mem_image_of_mem _ (by rwa [h1] at h3))
  have hfill : MapsTo F (fill Γ) (fill Γ) := fun z hz => by
    refine fill_mono hΓF (fill_map hF ?_ hΓ (mem_image_of_mem _ hz))
    rintro ⟨w, hw⟩
    exact hne (by rw [← hwi, ← hwh, hw, hw])
  obtain ⟨R, hR⟩ := (isCompact_fill hΓ).isBounded.exists_norm_le
  obtain ⟨κ, hκ, hκ1, -, hκe⟩ := G.real
  refine one_attracting hF hU isPreconnected_connectedComponentIn (R := R)
    (fun m z hz => hR _ (hfill.iterate m (hUin hz))) (G.w_joined i hl hω (Same.refl i)) (G.w_joined i hl hω ⟨1, by simp⟩)
    hne hwi hwh (Z.mult i s hs) ?_
  rw [hκe, ← sub_eq_add_neg, ← ofReal_one, ← ofReal_sub, norm_real, Real.norm_of_nonneg (by linarith)]; linarith

/-- the upper side of a curve is the inside -/
lemma up_in (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) (hlb : lam < b) {ω : ℂ} (hω : ω.im ∈ Ioc lam b) :
    Z.par i s ω ∈ Z.inside i s lam := by
  by_contra hcon
  have hl' : lam ∈ Icc a b := ⟨by linarith [hl.1, G.ac], hl.2⟩
  have hac := G.ac
  have h2 : (lam * I - (lam - a) * I : ℂ).im ∈ Ico a lam := by
    have : (lam * I - (lam - a) * I : ℂ).im = a := by simp
    rw [this]; exact ⟨le_rfl, by linarith [hl.1]⟩
  have hd := G.dn_out i hl h2
  obtain ⟨r, hr⟩ := (G.isCompact_curve i hl').isBounded.subset_closedBall 0
  have key : ∀ z, z ∉ Z.inside i s lam → ∃ y, y ∈ connectedComponentIn (Z.curve i s lam)ᶜ z ∧ y ∈ (closedBall (0 : ℂ) r)ᶜ := by
    intro z hz
    by_contra hc
    push Not at hc
    exact hz (isBounded_closedBall.subset fun y hy => not_not.1 (hc y hy))
  obtain ⟨y₁, h3, h4⟩ := key _ hcon
  obtain ⟨y₂, h5, h6⟩ := key _ hd
  have h7 := (Sides.compl_closedBall 0 r).isPreconnected.subset_connectedComponentIn h4 (compl_subset_compl.2 hr) h6
  rw [← connectedComponentIn_eq h3] at h7
  refine G.sides i hl hlb hω h2 ?_
  rw [connectedComponentIn_eq h5, ← connectedComponentIn_eq h7]
  exact mem_connectedComponentIn (G.up_off i hl i (mem_image_of_mem _ hω))

/-- a point inside is joined to the upper part of the collar -/
lemma in_joined (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) (hlb : lam < b) {z : ℂ} (hz : z ∈ Z.inside i s lam)
    (hzΓ : z ∉ Z.curve i s lam) {ω : ℂ} (hω : ω.im ∈ Ioc lam b) :
    Z.par i s ω ∈ connectedComponentIn (Z.curve i s lam)ᶜ z := by
  obtain ⟨ω₁, h1, h2 | h2⟩ := G.near_band i hl hlb hzΓ
  · rw [connectedComponentIn_eq h1]
    exact (G.up_conn i hl).subset_connectedComponentIn (mem_image_of_mem _ h2) (G.up_off i hl i) (mem_image_of_mem _ hω)
  · exact absurd (fill_conn isPreconnected_connectedComponentIn (connectedComponentIn_subset _ _)
      (mem_connectedComponentIn hzΓ) hz h1) (G.dn_out i hl h2)

/-- a point outside is joined to the lower part of the collar -/
lemma out_joined (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) (hlb : lam < b) {z : ℂ} (hz : z ∉ Z.inside i s lam)
    {ω : ℂ} (hω : ω.im ∈ Ico a lam) : Z.par i s ω ∈ connectedComponentIn (Z.curve i s lam)ᶜ z := by
  have hzΓ : z ∉ Z.curve i s lam := fun h => hz (subset_fill _ h)
  obtain ⟨ω₁, h1, h2 | h2⟩ := G.near_band i hl hlb hzΓ
  · refine absurd (G.up_in i hl hlb h2) fun h => hz ?_
    exact fill_conn isPreconnected_connectedComponentIn (connectedComponentIn_subset _ _) h1 h (mem_connectedComponentIn hzΓ)
  · rw [connectedComponentIn_eq h1]
    exact (G.dn_conn i hl).subset_connectedComponentIn (mem_image_of_mem _ h2) (G.dn_off i hl i) (mem_image_of_mem _ hω)

/-- **Lemma 17.1(a)**: the closed inside contains no point of `W` of its own vertex -/
lemma w_out (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) {j : ℤ} (hj : Z.Same i j) : Z.w j s ∉ Z.inside i s lam := by
  intro hin
  have h2 : (a * I : ℂ).im ∈ Ico a lam := by simpa using G.ac.trans_le hl.1
  have h3 := G.w_joined i hl h2 hj
  refine G.dn_out i hl h2 ?_
  rw [connectedComponentIn_eq h3] at h3
  refine fill_conn isPreconnected_connectedComponentIn (connectedComponentIn_subset _ _) h3 hin ?_
  rw [← connectedComponentIn_eq h3]
  rw [← connectedComponentIn_eq (G.w_joined i hl h2 hj)]
  exact mem_connectedComponentIn (G.dn_off i hl i (mem_image_of_mem _ h2))

/-- a fixed point of the return is on no curve -/
lemma fixed_off (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) {z : ℂ} (hz : (f (Z.c s))^[Z.n] z = z) : z ∉ Z.curve i s lam := by
  rintro ⟨ω, hω, rfl⟩
  obtain ⟨ω', h1, h2⟩ := G.turn i (ω := ω) (by rwa [hω])
  rw [hz] at h1
  have := (G.level_unique (i := i) (j := i) (ω := ω) (lam := ω'.im) ⟨by linarith [hω, hl.1, G.ac], by linarith [hl.2]⟩
    ⟨h2.1, by linarith [h2.2, hl.2]⟩ ⟨ω', rfl, h1⟩).1
  exact h2.2.ne' this

/-- the return has a fixed point inside every curve; this replaces the winding number of `Γ_R` about `α` -/
lemma exists_fixed (i : ℤ) {lam : ℝ} (hl : lam ∈ Icc c b) (hlb : lam < b) :
    ∃ z ∈ Z.inside i s lam, (f (Z.c s))^[Z.n] z = z := by
  have hl' : lam ∈ Icc a b := ⟨by linarith [hl.1, G.ac], hl.2⟩
  let P : Polynomial ℂ := (Polynomial.X ^ 2 + Polynomial.C (Z.c s)).comp^[Z.n] Polynomial.X
  have hP : P.eval = (f (Z.c s))^[Z.n] := by
    funext x
    have h1 : (fun x => (Polynomial.X ^ 2 + Polynomial.C (Z.c s)).eval x) = f (Z.c s) := by funext x; simp [f]
    have h2 := Polynomial.iterate_comp_eval (p := Polynomial.X ^ 2 + Polynomial.C (Z.c s)) (q := Polynomial.X) Z.n x
    rw [h1] at h2; exact h2.trans (by rw [Polynomial.eval_X])
  have hg : ∀ z, (P - Polynomial.X).eval z = (f (Z.c s))^[Z.n] z - z := fun z => by
    rw [Polynomial.eval_sub, Polynomial.eval_X, ← hP]
  obtain ⟨κ, hκ, hκ1, -, hκe⟩ := G.real
  obtain ⟨z, hz, h0⟩ := exists_zero_fill (G.isCompact_curve i hl') (curve_nonempty i s lam) (P - Polynomial.X) (by
    rintro _ ⟨ω, hω, rfl⟩
    have hb0 : 0 < b - lam := by linarith
    filter_upwards [Ioo_mem_nhdsGT (show (0 : ℝ) < min 1 ((b - lam) / (2 * κ)) by positivity)] with t ht
    obtain ⟨ω', h1, h2⟩ := G.step i ω (by rwa [hω]) (-t) (by
      rw [abs_neg, abs_of_pos ht.1]; exact (ht.2.trans_le (min_le_left _ _)).le)
    have h3 := (abs_im_le_norm _).trans h2
    have h4 : (ω' - ω - I * exp s * (-t : ℝ)).im = ω'.im - lam - κ * t := by rw [hκe]; simp [hω]
    have h5 : ‖exp s * (-t : ℝ)‖ = κ * t := by rw [hκe]; simp [abs_of_pos hκ, abs_of_pos ht.1]
    rw [h4, h5] at h3
    have h6 := abs_le.1 h3
    have h7 := ht.2.trans_le (min_le_right _ _)
    rw [lt_div_iff₀ (by positivity)] at h7
    have h8 : 0 < κ * t := mul_pos hκ ht.1
    have e : Z.par i s ω - t * (P - Polynomial.X).eval (Z.par i s ω) = Z.par i s ω' := by rw [h1, hg]; push_cast; ring
    rw [e]
    exact G.up_in i hl hlb ⟨by linarith [h6.1], by linarith [h6.2]⟩)
  exact ⟨z, hz, by rw [hg] at h0; exact sub_eq_zero.1 h0⟩

end Good
end Cyc
end MLC.Near
