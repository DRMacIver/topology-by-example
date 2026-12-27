/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Visits.Passage

@[expose] public section

/-! # Visits, Phases

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Visits

open MLC.Near (Cyc Schottky)
open MLC.Near.Cyc (lim lim_k lim_s)
open MLC.Passage (V E X cover ell hq g)

/-! ## Proposition 16.5 in all phases -/

section
variable {C Λ : ℝ}

/-- the unit `e_{j,i} = u_{j,i'} - u_{j,i}`, `i' ≡ i + h (mod n)`, of the chart at the turn `j` in the phase `i` -/
noncomputable def ee (Z : Sat C Λ) (j i : ℕ) (v : ℂ) : ℂ := uu Z j (nx Z i) v - uu Z j i v

/-- the return `F` in the chart `z = u_{J,i} + e_{J,i} x` at the turn `J` in the phase `i` -/
noncomputable def rc (Z : Sat C Λ) (J i : ℕ) (v x : ℂ) : ℂ :=
  ((f (Z.ψ (exp v)))^[Z.n] (uu Z J i v + ee Z J i v * x) - uu Z J i v) / ee Z J i v

/-- the map `f^{i₁-i}` in the charts at the turn `J` in the phases `i` and `i₁` -/
noncomputable def pc (Z : Sat C Λ) (J i i₁ : ℕ) (v x : ℂ) : ℂ :=
  ((f (Z.ψ (exp v)))^[i₁ - i] (uu Z J i v + ee Z J i v * x) - uu Z J i₁ v) / ee Z J i₁ v

lemma ee_an (Z : Sat C Λ) (j i : ℕ) {v : ℂ} (hv : ‖v‖ < rad Λ) : AnalyticAt ℂ (ee Z j i) v :=
  (uu_an Z j _ hv).sub (uu_an Z j i hv)

lemma iter_entire (c : ℂ) (m : ℕ) : Differentiable ℂ (f c)^[m] := fun z => (hasDerivAt_iterate m c z).differentiableAt

lemma rc_entire (Z : Sat C Λ) (J i : ℕ) (v : ℂ) : Differentiable ℂ (rc Z J i v) := by
  have h := (iter_entire (Z.ψ (exp v)) Z.n).comp (by fun_prop : Differentiable ℂ fun x => uu Z J i v + ee Z J i v * x)
  exact (h.sub_const _).div_const _

lemma pc_entire (Z : Sat C Λ) (J i i₁ : ℕ) (v : ℂ) : Differentiable ℂ (pc Z J i i₁ v) := by
  have h := (iter_entire (Z.ψ (exp v)) (i₁ - i)).comp
    (by fun_prop : Differentiable ℂ fun x => uu Z J i v + ee Z J i v * x)
  exact (h.sub_const _).div_const _

lemma g_entire (a : ℂ) : Differentiable ℂ (g a) := by unfold g; fun_prop

/-- **Proposition 16.5(a)** of [Jas26b], formula (16.2), in every phase, with the derivatives of (c) -/
theorem prop_16_5_a (hC : 0 < C) (hS : Schottky) {ε : ℝ} (hε : 0 < ε) (hε' : ε < 2 * π) (R : ℝ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ k₀ J₀ : ℕ, 1 ≤ J₀ ∧ ∀ Z : Sat C Λ, k₀ ≤ Z.k → ∀ J : ℕ, J₀ ≤ J → ∀ v : ℂ, ‖J * v‖ ≤ 2 * π - ε → ∀ i < Z.n,
      ‖v‖ < rad Λ ∧ ee Z J i v ≠ 0 ∧ ∀ x : ℂ, ‖x‖ ≤ R → ‖J * (rc Z J i v x - x) - g (J * v) x‖ ≤ δ ∧
        ‖J * (deriv (rc Z J i v) x - 1) - deriv (g (J * v)) x‖ ≤ δ := by
  obtain ⟨k₀, J₀, hJ₀, h⟩ := Passage.prop_16_5a (passageHyp (C := C) (Λ := Λ) hC hS) hε hε' (R + 1) hδ
  refine ⟨k₀, J₀, hJ₀, fun Z hk J hJ v hv i hi => ?_⟩
  obtain ⟨h1, h2, h3⟩ := h ⟨Z, i, hi⟩ hk J hJ v hv
  rw [comp_e] at h2
  have h4 : ∀ x : ℂ, ‖x‖ ≤ R + 1 → ‖J * (rc Z J i v x - x) - g (J * v) x‖ ≤ δ := fun x hx => by
    have h5 := h3 x hx
    rw [Passage.Comp.D, Passage.Comp.ch, comp_u, comp_e] at h5
    have h6 : rc Z J i v x - x = ((f (Z.ψ (exp v)))^[Z.n] (uu Z J i v + ee Z J i v * x)
        - (uu Z J i v + ee Z J i v * x)) / ee Z J i v := by
      have h7 : ee Z J i v ≠ 0 := h2
      rw [rc]; field_simp; ring
    rw [h6]; exact h5
  refine ⟨h1, h2, fun x hx => ⟨h4 x (by linarith), ?_⟩⟩
  have hd1 := rc_entire Z J i v
  have hd2 := g_entire (J * v)
  have h5 := (MLC.Near.lip (h := fun x => J * (rc Z J i v x - x) - g (J * v) x)
    (((hd1.sub differentiable_id).const_mul _).sub hd2) h4).1 x hx
  have h6 : HasDerivAt (fun x => J * (rc Z J i v x - x) - g (J * v) x)
      (J * (deriv (rc Z J i v) x - 1) - deriv (g (J * v)) x) x :=
    (((hd1 x).hasDerivAt.sub (hasDerivAt_id' x)).const_mul _).sub (hd2 x).hasDerivAt
  rwa [h6.deriv] at h5

/-- the positions of the visits and the units on the circle `|Jv| = A` -/
lemma on_circle (hC : 0 < C) (hS : Schottky) {A : ℝ} (hA0 : 0 < A) (hA : A < 2 * π) {r : ℝ} (hr : 0 < r) (hr1 : r ≤ 1)
    {δ : ℝ} (hδ : 0 < δ) : ∃ k₀ J₀ : ℕ, 1 ≤ J₀ ∧ ∀ Z : Sat C Λ, k₀ ≤ Z.k → ∀ J : ℕ, J₀ ≤ J → ∀ v : ℂ, ‖J * v‖ = A →
      ∃ s : ℂ, exp s = v ∧ ‖v‖ < rad Λ ∧ s + Real.log J ∈ ann A A ∧ ∀ i < Z.n, ∀ j : ℕ, r * J ≤ j → j ≤ J →
        ‖ee Z j i v / Z.δ (i : ℕ) (br s) - 1‖ ≤ δ ∧ ‖vis Z.toCyc j i (br s) - X (s + Real.log j)‖ ≤ δ := by
  obtain ⟨k₀, J₀, h⟩ := Passage.e_div_d0 (passageHyp (C := C) (Λ := Λ) hC hS) (ann_compact A A) (ann_cover hA0 hA) hr hr1 hδ
  obtain ⟨J₁, hJ₁, h1⟩ := small_v (rad_pos (Λ := Λ))
  refine ⟨k₀, max J₀ J₁, hJ₁.trans (le_max_right _ _), fun Z hk J hJ v hv => ?_⟩
  have hJ1 : 1 ≤ J := hJ₁.trans ((le_max_right _ _).trans hJ)
  obtain ⟨-, h2, h3⟩ := log_mem hJ1 hA0 hv.ge hv.le
  have h4 := h1 J ((le_max_right _ _).trans hJ) v (by rw [hv]; exact hA.le)
  refine ⟨Complex.log v, h2, h4, h3, fun i hi j hj hjJ => ?_⟩
  have h5 := h ⟨Z, i, hi⟩ hk J ((le_max_left _ _).trans hJ) _ h3 j hj hjJ
  rw [comp_e, comp_u, h2] at h5
  rw [vis_uu Z (by rw [h2]; exact h4), h2]
  exact h5

/-- **Proposition 16.5(b)** of [Jas26b], with the derivatives of (c) -/
theorem prop_16_5_b (hC : 0 < C) (hS : Schottky) {ε : ℝ} (hε : 0 < ε) (hε' : ε < 2 * π) (R : ℝ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ k₀ J₀ : ℕ, ∀ Z : Sat C Λ, k₀ ≤ Z.k → ∀ J : ℕ, J₀ ≤ J → ∀ v : ℂ, ‖J * v‖ ≤ 2 * π - ε → ∀ i i₁ : ℕ, i < i₁ →
      i₁ < Z.n → ∀ x : ℂ, ‖x‖ ≤ R → ‖pc Z J i i₁ v x - x‖ ≤ δ ∧ ‖deriv (pc Z J i i₁ v) x - 1‖ ≤ δ := by
  set A := 2 * π - ε with hA
  have hA0 : 0 < A := by linarith
  have hA2 : A < 2 * π := by linarith
  set R' := |R| + 1 with hR'
  have hR0 : 0 < R' := by positivity
  set δ₁ := min (1 / 2) (δ / (2 * (3 + 2 * R'))) with hδ₁
  have hδ₁0 : 0 < δ₁ := by positivity
  have hδ₁1 : δ₁ ≤ 1 / 2 := min_le_left _ _
  have hδ₁2 : δ₁ * (2 * (3 + 2 * R')) ≤ δ := by
    have := min_le_right (1 / 2) (δ / (2 * (3 + 2 * R')))
    rwa [← hδ₁, le_div_iff₀ (by positivity)] at this
  obtain ⟨B, hB⟩ := ((ann_compact A A).image_of_continuousOn
    (Passage.X_contOn.mono (ann_cover hA0 hA2))).isBounded.exists_norm_le
  obtain ⟨k₁, J₁, hJ₁, h1⟩ := on_circle (C := C) (Λ := Λ) hC hS hA0 hA2 one_pos le_rfl hδ₁0
  obtain ⟨k₂, η, hη, hη', h2⟩ := eventually_v (Cyc.prop_15_5_a (C := C) (Λ := Λ) hC hS (A := |B| + 1 + 2 * R')
    (by linarith [abs_nonneg B]) hδ₁0)
  obtain ⟨J₂, hJ₂, h3⟩ := small_v hη
  obtain ⟨k₃, J₃, hJ₃, h4⟩ := prop_16_5_a (C := C) (Λ := Λ) hC hS hε hε' 0 one_pos
  refine ⟨max k₁ (max k₂ k₃), max J₁ (max J₂ J₃), fun Z hk J hJ v hv i i₁ hi hi₁ => ?_⟩
  simp only [max_le_iff] at hk hJ
  have hJ1 : 1 ≤ J := hJ₁.trans hJ.1
  have hJr : (0 : ℝ) < J := by exact_mod_cast hJ1
  have hn : ∀ v : ℂ, ‖(J : ℂ) * v‖ = J * ‖v‖ := fun v => by rw [norm_mul, Complex.norm_natCast]
  have hin : i < Z.n := hi.trans hi₁
  have hcirc : ∀ v : ℂ, ‖J * v‖ = A → ∀ x : ℂ, ‖x‖ ≤ R' → ‖pc Z J i i₁ v x - x‖ ≤ δ := by
    intro v hv x hx
    obtain ⟨s, hs, hvr, hK, h5⟩ := h1 Z hk.1 J hJ.1 v hv
    obtain ⟨a1, a2⟩ := h5 i hin J (by simp) le_rfl
    obtain ⟨b1, b2⟩ := h5 i₁ hi₁ J (by simp) le_rfl
    have hsr : ‖exp s‖ < rad Λ := by rw [hs]; exact hvr
    have hsΛ := br_lt hsr
    have h6 := h2 Z.toCyc hk.2.1 s (by rw [hs]; exact (h3 J hJ.2.1 v (by rw [hv]; exact hA2.le)).le) (i : ℕ) (i₁ - i)
      (show i₁ - i ≤ Z.n by omega)
    have h7 := (hB _ (mem_image_of_mem X hK)).trans (le_abs_self B)
    have hδi := Cyc.δ_ne (Z := Z.toCyc) hsΛ (i : ℕ)
    have hδi₁ := Cyc.δ_ne (Z := Z.toCyc) hsΛ (i₁ : ℕ)
    set y := vis Z.toCyc J i (br s) with hy
    set y₁ := vis Z.toCyc J i₁ (br s) with hy₁
    set ρ := ee Z J i v / Z.δ (i : ℕ) (br s) with hρ
    set ρ₁ := ee Z J i₁ v / Z.δ (i₁ : ℕ) (br s) with hρ₁
    have hρn : ‖ρ‖ ≤ 2 := by
      have := norm_le_norm_add_norm_sub' ρ 1
      rw [norm_one] at this; linarith
    have hρ₁n : 1 / 2 ≤ ‖ρ₁‖ := by
      have := norm_sub_norm_le (1 : ℂ) (1 - ρ₁)
      rw [sub_sub_cancel, norm_one, norm_sub_rev] at this; linarith
    have hρ₁0 : ρ₁ ≠ 0 := fun h => by rw [h, norm_zero] at hρ₁n; linarith
    have hYn : ‖y + ρ * x‖ ≤ |B| + 1 + 2 * R' := by
      have e1 := norm_add_le (y - X (s + Real.log J)) (X (s + Real.log J))
      rw [sub_add_cancel] at e1
      have e2 : ‖ρ * x‖ ≤ 2 * R' := by rw [norm_mul]; gcongr
      linarith [norm_add_le y (ρ * x)]
    have h8 := h6.2.2 _ hYn
    simp only at h8
    set z := Z.ret (i : ℕ) (i₁ - i) (br s) (y + ρ * x) with hz
    have hu : uu Z J i v = Z.w (i : ℕ) (br s) + Z.δ (i : ℕ) (br s) * y := by
      rw [hy, vis_uu Z hsr, hs, mul_div_cancel₀ _ hδi]; ring
    have hu₁ : uu Z J i₁ v = Z.w (i₁ : ℕ) (br s) + Z.δ (i₁ : ℕ) (br s) * y₁ := by
      rw [hy₁, vis_uu Z hsr, hs, mul_div_cancel₀ _ hδi₁]; ring
    have he : ee Z J i v = Z.δ (i : ℕ) (br s) * ρ := by rw [hρ, mul_div_cancel₀ _ hδi]
    have he₁ : ee Z J i₁ v = Z.δ (i₁ : ℕ) (br s) * ρ₁ := by rw [hρ₁, mul_div_cancel₀ _ hδi₁]
    have h9 : pc Z J i i₁ v x = (z - y₁) / ρ₁ := by
      have h10 := Cyc.phys (Z := Z.toCyc) hsΛ (i : ℕ) (i₁ - i) (y + ρ * x)
      rw [show ((i : ℕ) : ℤ) + ((i₁ - i : ℕ) : ℤ) = (i₁ : ℕ) by omega, c_br Z hsr, hs] at h10
      rw [pc, hu, he, show Z.w (i : ℕ) (br s) + Z.δ (i : ℕ) (br s) * y + Z.δ (i : ℕ) (br s) * ρ * x
        = Z.w (i : ℕ) (br s) + Z.δ (i : ℕ) (br s) * (y + ρ * x) by ring, ← h10, hu₁, he₁]
      field_simp; ring
    have h10 : pc Z J i i₁ v x - x = ((z - (y + ρ * x)) + (y - X (s + Real.log J)) - (y₁ - X (s + Real.log J))
        + (ρ - 1) * x - (ρ₁ - 1) * x) / ρ₁ := by rw [h9]; field_simp; ring
    rw [h10, norm_div, div_le_iff₀ (by linarith)]
    have e1 : ‖(ρ - 1) * x‖ ≤ δ₁ * R' := by rw [norm_mul]; gcongr
    have e2 : ‖(ρ₁ - 1) * x‖ ≤ δ₁ * R' := by rw [norm_mul]; gcongr
    have e3 := norm_sub_le ((z - (y + ρ * x)) + (y - X (s + Real.log J)) - (y₁ - X (s + Real.log J)) + (ρ - 1) * x)
      ((ρ₁ - 1) * x)
    have e4 := norm_add_le ((z - (y + ρ * x)) + (y - X (s + Real.log J)) - (y₁ - X (s + Real.log J))) ((ρ - 1) * x)
    have e5 := norm_sub_le ((z - (y + ρ * x)) + (y - X (s + Real.log J))) (y₁ - X (s + Real.log J))
    have e6 := norm_add_le (z - (y + ρ * x)) (y - X (s + Real.log J))
    have e7 : δ * (1 / 2) ≤ δ * ‖ρ₁‖ := by gcongr
    linarith
  have hall : ∀ x : ℂ, ‖x‖ ≤ R' → ‖pc Z J i i₁ v x - x‖ ≤ δ := by
    intro x hx
    refine maxp (G := fun v => pc Z J i i₁ v x - x) (A := A / J) (by positivity) (fun v hv => ?_) (fun v hv => ?_) ?_
    · rw [le_div_iff₀ hJr] at hv
      have hv' : ‖J * v‖ ≤ A := by rw [hn]; linarith
      obtain ⟨hvr, he, -⟩ := h4 Z hk.2.2 J hJ.2.2 v hv' i₁ hi₁
      have a1 := iter_an_comp Z (i₁ - i) hvr ((uu_an Z J i hvr).add ((ee_an Z J i hvr).mul (analyticAt_const (v := x))))
      exact (((a1.sub (uu_an Z J i₁ hvr)).div (ee_an Z J i₁ hvr) he).sub analyticAt_const).differentiableAt
    · exact hcirc v (by rw [hn, hv, mul_div_cancel₀ _ hJr.ne']) x hx
    · rw [le_div_iff₀ hJr]; rw [hn] at hv; linarith
  intro x hx
  have hx' : ‖x‖ ≤ |R| := hx.trans (le_abs_self R)
  refine ⟨hall x (by linarith), ?_⟩
  have hd := pc_entire Z J i i₁ v
  have h5 := (MLC.Near.lip (h := fun x => pc Z J i i₁ v x - x) (hd.sub differentiable_id) hall).1 x hx'
  have h6 : HasDerivAt (fun x => pc Z J i i₁ v x - x) (deriv (pc Z J i i₁ v) x - 1) x :=
    (hd x).hasDerivAt.sub (hasDerivAt_id' x)
  rwa [h6.deriv] at h5

/-- **Proposition 16.5(c)** of [Jas26b], last sentence: `u_{J+1,i}` has the coordinate `O_ε(1/J)` in the chart at the
turn `J`, and `e_{J+1,i}/e_{J,i} = 1 + O_ε(1/J)`. -/
theorem prop_16_5_c (hC : 0 < C) (hS : Schottky) {ε : ℝ} (hε : 0 < ε) (hε' : ε < 2 * π) :
    ∃ k₀ J₀ : ℕ, ∃ Cε : ℝ, ∀ Z : Sat C Λ, k₀ ≤ Z.k → ∀ J : ℕ, J₀ ≤ J → ∀ v : ℂ, ‖J * v‖ ≤ 2 * π - ε → ∀ i < Z.n,
      ‖(uu Z (J + 1) i v - uu Z J i v) / ee Z J i v‖ ≤ Cε / J ∧ ‖ee Z (J + 1) i v / ee Z J i v - 1‖ ≤ Cε / J := by
  obtain ⟨k₀, J₀, hJ₀, h⟩ := prop_16_5_a (C := C) (Λ := Λ) hC hS hε hε' 1 one_pos
  have hgc : ContinuousOn (fun p : ℂ × ℂ => g p.1 p.2) (closedBall 0 (2 * π - ε) ×ˢ closedBall 0 1) := by
    have h1 : ContinuousOn (fun p : ℂ × ℂ => Passage.kap p.1) (closedBall 0 (2 * π - ε) ×ˢ closedBall 0 1) :=
      (Passage.kap_diffOn.continuousOn.mono (closedBall_subset_ball (by linarith))).comp continuousOn_fst fun p hp => hp.1
    unfold g
    exact ((h1.mul (by fun_prop)).sub continuousOn_fst).div_const _
  obtain ⟨B, hB⟩ := (((isCompact_closedBall (0 : ℂ) (2 * π - ε)).prod
    (isCompact_closedBall (0 : ℂ) 1)).image_of_continuousOn hgc).isBounded.exists_norm_le
  refine ⟨k₀, J₀, 2 * (B + 1), fun Z hk J hJ v hv i hi => ?_⟩
  obtain ⟨hvr, he, h1⟩ := h Z hk J hJ v hv i hi
  have hJ0 : (0 : ℝ) < J := by exact_mod_cast hJ₀.trans hJ
  have hb : ∀ x : ℂ, ‖x‖ ≤ 1 → ‖rc Z J i v x - x‖ ≤ (B + 1) / J := fun x hx => by
    have h2 := (h1 x hx).1
    have h3 := hB _ (mem_image_of_mem _ (show ((J : ℂ) * v, x) ∈ closedBall (0 : ℂ) (2 * π - ε) ×ˢ closedBall (0 : ℂ) 1
      from ⟨by simpa using hv, by simpa using hx⟩))
    have h4 := norm_add_le (J * (rc Z J i v x - x) - g (J * v) x) (g (J * v) x)
    rw [sub_add_cancel, norm_mul, Complex.norm_natCast] at h4
    simp only at h3
    rw [le_div_iff₀ hJ0]; linarith
  have hstep : ∀ i, (f (Z.ψ (exp v)))^[Z.n] (uu Z J i v) = uu Z (J + 1) i v := fun i => by
    rw [uu, uu, ← Function.iterate_add_apply, show Z.n + (J * Z.n + i) = (J + 1) * Z.n + i by ring]
  have h0 := hb 0 (by simp)
  have h2 := hb 1 (by simp)
  have e0 : rc Z J i v 0 - 0 = (uu Z (J + 1) i v - uu Z J i v) / ee Z J i v := by
    rw [rc, mul_zero, add_zero, sub_zero, hstep]
  have e1 : rc Z J i v 1 = (uu Z (J + 1) (nx Z i) v - uu Z J i v) / ee Z J i v := by
    rw [rc, mul_one, show uu Z J i v + ee Z J i v = uu Z J (nx Z i) v by rw [ee]; ring, hstep]
  have hB1 : 0 ≤ (B + 1) / J := (norm_nonneg _).trans h0
  have hs : 2 * (B + 1) / J = (B + 1) / J + (B + 1) / J := by ring
  refine ⟨by rw [← e0, hs]; linarith, ?_⟩
  have e2 : ee Z (J + 1) i v / ee Z J i v - 1 = (rc Z J i v 1 - 1) - (rc Z J i v 0 - 0) := by
    rw [e0, e1, ee]; ring
  rw [e2, hs]
  exact (norm_sub_le _ _).trans (add_le_add h2 h0)

/-- `X(mv) - X(Jv) = -(1/2πi) log((1-e^{mv})/(1-e^{Jv}))`, with the logarithm that is real at `v = 0`: here
`(1-e^{mv})/(1-e^{Jv}) = (m/J) hq(mv)/hq(Jv)`, and `ell` is the logarithm of `hq` with `ell 0 = 0`. -/
noncomputable def dX (m J : ℕ) (v : ℂ) : ℂ :=
  -(1 / (2 * π * I)) * ((Real.log ((m : ℝ) / J) : ℝ) + ell (m * v) - ell (J * v))

/-- `dX` is the difference of the values of `X` -/
lemma dX_eq {m J : ℕ} (hm : 0 < m) (hJ : 0 < J) (s : ℂ) :
    dX m J (exp s) = X (s + Real.log m) - X (s + Real.log J) := by
  have h1 : (0 : ℝ) < m := by exact_mod_cast hm
  have h2 : (0 : ℝ) < J := by exact_mod_cast hJ
  unfold dX X
  rw [exp_add, exp_add, ← ofReal_exp, ← ofReal_exp, Real.exp_log h1, Real.exp_log h2, Real.log_div h1.ne' h2.ne',
    ofReal_natCast, ofReal_natCast, mul_comm (exp s), mul_comm (exp s)]
  push_cast; ring

/-- **Proposition 16.5(d)** of [Jas26b], formula (16.3), in every phase (the paper has the phase `0`). -/
theorem prop_16_5_d (hC : 0 < C) (hS : Schottky) {ε : ℝ} (hε : 0 < ε) (hε' : ε < 2 * π) {θ₁ θ₂ : ℝ} (hθ₁ : 0 < θ₁)
    (hθ₂ : 0 < θ₂) {δ : ℝ} (hδ : 0 < δ) :
    ∃ k₀ J₀ : ℕ, 1 ≤ J₀ ∧ ∀ Z : Sat C Λ, k₀ ≤ Z.k → ∀ J : ℕ, J₀ ≤ J → ∀ m : ℕ, θ₁ * J ≤ m → m ≤ θ₂ * J → ∀ v : ℂ,
      (max m J : ℕ) * ‖v‖ ≤ 2 * π - ε → ∀ i < Z.n, ‖(uu Z m i v - uu Z J i v) / ee Z J i v - dX m J v‖ ≤ δ := by
  set A := 2 * π - ε with hA
  have hA0 : 0 < A := by linarith
  have hA2 : A < 2 * π := by linarith
  set r := min 1 (min θ₁ (1 / θ₂)) with hr
  have hr0 : 0 < r := by positivity
  have hr1 : r ≤ 1 := min_le_left _ _
  have hrθ₁ : r ≤ θ₁ := (min_le_right _ _).trans (min_le_left _ _)
  have hrθ₂ : r * θ₂ ≤ 1 := by
    have := (min_le_right 1 (min θ₁ (1 / θ₂))).trans (min_le_right _ _)
    rwa [← hr, le_div_iff₀ hθ₂] at this
  -- the values of `X`
  set K₁ : Set ℂ := (fun p : ℂ × ℝ => p.1 + p.2) '' (ann A A ×ˢ Icc (Real.log r) 0) with hK₁
  have hK₁c : IsCompact K₁ := ((ann_compact A A).prod isCompact_Icc).image (by fun_prop)
  have hK₁s : K₁ ⊆ cover := by
    rintro _ ⟨⟨σ, t⟩, ⟨h1, h2⟩, rfl⟩
    have h3 : σ.re < Real.log (2 * π) := ann_cover hA0 hA2 h1
    show (σ + (t : ℂ)).re < Real.log (2 * π)
    rw [add_re, ofReal_re]; linarith [h2.2]
  obtain ⟨B', hB'⟩ := (hK₁c.image_of_continuousOn (Passage.X_contOn.mono hK₁s)).isBounded.exists_norm_le
  set B := |B'| with hB
  have hB0 : 0 ≤ B := abs_nonneg _
  set δ₁ := min (1 / 2) (δ / (2 * (2 + 2 * B))) with hδ₁
  have hδ₁0 : 0 < δ₁ := by positivity
  have hδ₁1 : δ₁ ≤ 1 / 2 := min_le_left _ _
  have hδ₁2 : δ₁ * (2 * (2 + 2 * B)) ≤ δ := by
    have := min_le_right (1 / 2) (δ / (2 * (2 + 2 * B)))
    rwa [← hδ₁, le_div_iff₀ (by positivity)] at this
  obtain ⟨k₁, J₁, hJ₁, h1⟩ := on_circle (C := C) (Λ := Λ) hC hS hA0 hA2 hr0 hr1 hδ₁0
  obtain ⟨k₃, J₃, hJ₃, h4⟩ := prop_16_5_a (C := C) (Λ := Λ) hC hS hε hε' 0 one_pos
  refine ⟨max k₁ k₃, max J₁ J₃, hJ₁.trans (le_max_left _ _), fun Z hk J hJ m hm1 hm2 v hv i hi => ?_⟩
  simp only [max_le_iff] at hk hJ
  have hJ1 : 1 ≤ J := hJ₁.trans hJ.1
  have hJr : (0 : ℝ) < J := by exact_mod_cast hJ1
  have hmr : (0 : ℝ) < m := lt_of_lt_of_le (by positivity) hm1
  have hm0 : 0 < m := by exact_mod_cast hmr
  set N := max m J with hN
  have hNJ : J ≤ N := le_max_right _ _
  have hNm : m ≤ N := le_max_left _ _
  have hN1 : 1 ≤ N := hJ1.trans hNJ
  have hNr : (0 : ℝ) < N := by exact_mod_cast hN1
  have hNJr : (J : ℝ) ≤ N := by exact_mod_cast hNJ
  have hNmr : (m : ℝ) ≤ N := by exact_mod_cast hNm
  have hrNm : r * N ≤ m := by
    rcases le_total m J with h | h
    · rw [hN, max_eq_right h]; exact (mul_le_mul_of_nonneg_right hrθ₁ hJr.le).trans hm1
    · rw [hN, max_eq_left h]; exact mul_le_of_le_one_left hmr.le hr1
  have hrNJ : r * N ≤ J := by
    rcases le_total m J with h | h
    · rw [hN, max_eq_right h]; exact mul_le_of_le_one_left hJr.le hr1
    · rw [hN, max_eq_left h]
      calc r * m ≤ r * (θ₂ * J) := by gcongr
        _ = r * θ₂ * J := by ring
        _ ≤ 1 * J := by gcongr
        _ = J := one_mul _
  have hn : ∀ (q : ℕ) (v : ℂ), ‖(q : ℂ) * v‖ = q * ‖v‖ := fun q v => by rw [norm_mul, Complex.norm_natCast]
  have hcirc : ∀ v : ℂ, ‖N * v‖ = A → ‖(uu Z m i v - uu Z J i v) / ee Z J i v - dX m J v‖ ≤ δ := by
    intro v hv
    obtain ⟨s, hs, hvr, hK, h5⟩ := h1 Z hk.1 N (hJ.1.trans hNJ) v hv
    obtain ⟨-, a2⟩ := h5 i hi m hrNm hNm
    obtain ⟨b1, b2⟩ := h5 i hi J hrNJ hNJ
    have hsr : ‖exp s‖ < rad Λ := by rw [hs]; exact hvr
    have hδi := Cyc.δ_ne (Z := Z.toCyc) (br_lt hsr) (i : ℕ)
    have hXb : ∀ q : ℕ, 0 < q → r * N ≤ q → q ≤ N → ‖X (s + Real.log q)‖ ≤ B := fun q hq h6 h7 => by
      refine (hB' _ (mem_image_of_mem X ?_)).trans (le_abs_self _)
      have h8 : (q : ℝ) ≤ N := by exact_mod_cast h7
      have h9 : (0 : ℝ) < q := by exact_mod_cast hq
      refine ⟨(s + Real.log N, Real.log ((q : ℝ) / N)), ⟨hK, ?_, ?_⟩, add_log_div hq hN1 s⟩
      · exact Real.log_le_log hr0 (by rw [le_div_iff₀ hNr]; exact h6)
      · exact Real.log_nonpos (by positivity) (div_le_one_of_le₀ h8 hNr.le)
    have c1 := hXb m hm0 hrNm hNm
    have c2 := hXb J hJ1 hrNJ hNJ
    set y := vis Z.toCyc m i (br s) with hy
    set y₁ := vis Z.toCyc J i (br s) with hy₁
    set ρ := ee Z J i v / Z.δ (i : ℕ) (br s) with hρ
    have hρn : 1 / 2 ≤ ‖ρ‖ := by
      have := norm_sub_norm_le (1 : ℂ) (1 - ρ)
      rw [sub_sub_cancel, norm_one, norm_sub_rev] at this; linarith
    have hρ0 : ρ ≠ 0 := fun h => by rw [h, norm_zero] at hρn; linarith
    have hu : uu Z m i v = Z.w (i : ℕ) (br s) + Z.δ (i : ℕ) (br s) * y := by
      rw [hy, vis_uu Z hsr, hs, mul_div_cancel₀ _ hδi]; ring
    have hu₁ : uu Z J i v = Z.w (i : ℕ) (br s) + Z.δ (i : ℕ) (br s) * y₁ := by
      rw [hy₁, vis_uu Z hsr, hs, mul_div_cancel₀ _ hδi]; ring
    have he : ee Z J i v = Z.δ (i : ℕ) (br s) * ρ := by rw [hρ, mul_div_cancel₀ _ hδi]
    have h9 : (uu Z m i v - uu Z J i v) / ee Z J i v - dX m J v = ((y - X (s + Real.log m)) - (y₁ - X (s + Real.log J))
        - (ρ - 1) * (X (s + Real.log m) - X (s + Real.log J))) / ρ := by
      rw [← hs, dX_eq hm0 hJ1, hs, hu, hu₁, he]; field_simp; ring
    rw [h9, norm_div, div_le_iff₀ (by linarith)]
    have e1 : ‖(ρ - 1) * (X (s + Real.log m) - X (s + Real.log J))‖ ≤ δ₁ * (2 * B) := by
      rw [norm_mul]; gcongr
      exact (norm_sub_le _ _).trans (by linarith)
    have e2 := norm_sub_le ((y - X (s + Real.log m)) - (y₁ - X (s + Real.log J)))
      ((ρ - 1) * (X (s + Real.log m) - X (s + Real.log J)))
    have e3 := norm_sub_le (y - X (s + Real.log m)) (y₁ - X (s + Real.log J))
    have e7 : δ * (1 / 2) ≤ δ * ‖ρ‖ := by gcongr
    linarith
  refine maxp (G := fun v => (uu Z m i v - uu Z J i v) / ee Z J i v - dX m J v) (A := A / N) (by positivity)
    (fun v hv => ?_) (fun v hv => ?_) ?_
  · rw [le_div_iff₀ hNr] at hv
    have hv1 : ‖(J : ℂ) * v‖ ≤ A := by rw [hn]; nlinarith [norm_nonneg v]
    have hv2 : ‖(m : ℂ) * v‖ ≤ A := by rw [hn]; nlinarith [norm_nonneg v]
    obtain ⟨hvr, he, -⟩ := h4 Z hk.2 J hJ.2 v hv1 i hi
    have a1 := ((uu_an Z m i hvr).sub (uu_an Z J i hvr)).div (ee_an Z J i hvr) he
    have hell : ∀ q : ℕ, ‖(q : ℂ) * v‖ ≤ A → DifferentiableAt ℂ (fun v => ell (q * v)) v := fun q hq =>
      DifferentiableAt.comp (g := ell) (f := fun v => (q : ℂ) * v) v
        (Passage.ell_diff.differentiableAt (isOpen_ball.mem_nhds (by rw [mem_ball_zero_iff]; linarith))) (by fun_prop)
    have a2 : DifferentiableAt ℂ (dX m J) v := (((hell m hv2).const_add _).sub (hell J hv1)).const_mul _
    exact a1.differentiableAt.sub a2
  · exact hcirc v (by rw [hn, hv, mul_div_cancel₀ _ hNr.ne'])
  · rw [le_div_iff₀ hNr]; linarith

end

end MLC.Visits
