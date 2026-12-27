/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.Scales

@[expose] public section

/-! # CriticalOrbit, Estimates

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

namespace MLC.Crit

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real Polynomial ENNReal
open MLC.Cusp (CuspChart Uniformization Moduli Added orb spacing rad cost pre)

/-! ## 10. Proposition 5.1 -/

/-- Derivative bounds from the bounds in Lemma 2.5. -/
lemma compar_deriv {E : Set ℂ} {e₁ e₂ : ℂ} {q g : ℂ → ℂ} {ρ₀ C : ℝ} (hg : Cusp.Compar E e₁ e₂ q ρ₀ C g) (hρ : 0 < ρ₀)
    (hC : 1 ≤ C) (h1 : 0 < spacing E e₁) (h2 : 0 < spacing E e₂) :
    g e₁ = e₂ ∧ ∀ z ∈ ball e₁ (ρ₀ / 2 * spacing E e₁), (4096 * C)⁻¹ ≤ spacing E e₁ / spacing E e₂ * ‖deriv g z‖ ∧
      spacing E e₁ / spacing E e₂ * ‖deriv g z‖ ≤ 4096 * C := by
  set s₁ := spacing E e₁
  set s₂ := spacing E e₂
  have hC0 : 0 < C := by linarith
  have he : e₁ ∈ ball e₁ (ρ₀ * s₁) := mem_ball_self (by positivity)
  have hge : g e₁ = e₂ := by
    have h3 := (hg.bound e₁ he).2
    rw [sub_self, norm_zero, zero_div, mul_zero] at h3
    have h4 : ‖g e₁ - e₂‖ ≤ 0 := by
      by_contra hcon; push Not at hcon
      exact absurd h3 (not_le.2 (by positivity))
    exact sub_eq_zero.1 (norm_le_zero_iff.1 h4)
  have hd := (hg.diff.differentiableAt (isOpen_ball.mem_nhds he)).hasDerivAt
  have hsl := hd.tendsto_slope.norm
  have hev : ∀ᶠ z in 𝓝[≠] e₁, s₂ / (C * s₁) ≤ ‖slope g e₁ z‖ ∧ ‖slope g e₁ z‖ ≤ C * s₂ / s₁ := by
    filter_upwards [mem_nhdsWithin_of_mem_nhds (isOpen_ball.mem_nhds he), self_mem_nhdsWithin] with z hz hne
    have h3 : 0 < ‖z - e₁‖ := norm_pos_iff.2 (sub_ne_zero.2 hne)
    obtain ⟨h4, h5⟩ := hg.bound z hz
    rw [slope_def_field, hge, norm_div]
    constructor
    · rw [div_le_div_iff₀ (by positivity) h3]
      rw [inv_mul_le_iff₀ hC0, div_le_iff₀ h1] at h4
      calc s₂ * ‖z - e₁‖ ≤ s₂ * (C * (‖g z - e₂‖ / s₂) * s₁) := by gcongr
        _ = _ := by field_simp
    · rw [div_le_div_iff₀ h3 h1]
      rw [div_le_iff₀ h2] at h5
      calc ‖g z - e₂‖ * s₁ ≤ C * (‖z - e₁‖ / s₁) * s₂ * s₁ := by gcongr
        _ = _ := by field_simp
  have h3 := ge_of_tendsto hsl (hev.mono fun z hz => hz.1)
  have h4 := le_of_tendsto hsl (hev.mono fun z hz => hz.2)
  have h5 : ball e₁ (2 * (ρ₀ / 2 * s₁)) = ball e₁ (ρ₀ * s₁) := by congr 1; ring
  refine ⟨hge, fun z hz => ?_⟩
  have h6 : e₁ ∈ ball e₁ (ρ₀ / 2 * s₁) := mem_ball_self (by positivity)
  have h7 := (Quad.NT.koebe_two (by positivity : 0 < ρ₀ / 2 * s₁) (h5 ▸ hg.diff) (h5 ▸ hg.inj) h6 hz).1
  have h8 := (Quad.NT.koebe_two (by positivity : 0 < ρ₀ / 2 * s₁) (h5 ▸ hg.diff) (h5 ▸ hg.inj) hz h6).1
  constructor
  · have h9 := h3.trans h8
    rw [div_le_iff₀ (by positivity)] at h9
    rw [inv_le_iff_one_le_mul₀ (by positivity)]
    calc 1 = s₂ / s₂ := (div_self h2.ne').symm
      _ ≤ 4096 * ‖deriv g z‖ * (C * s₁) / s₂ := by gcongr
      _ = _ := by ring
  · calc s₁ / s₂ * ‖deriv g z‖ ≤ s₁ / s₂ * (4096 * (C * s₂ / s₁)) := by gcongr; exact h7.trans (by gcongr)
      _ = _ := by field_simp

/-- **Proposition 5.1** (`d = 2`). The constants depend on `K` only. `G` is the branch of `P^{-l}` that sends `b_{i+l}` to
`b_i`; the returns are the case `l = p`. -/
theorem prop_5_1 (hU : Uniformization) (K : ℝ) : ∃ ρ C : ℝ, 0 < ρ ∧ 1 ≤ C ∧ ∀ (δ ε : ℝ) (c : ℂ) (p : ℕ) (b : ℕ → ℂ),
    ε ≤ 1 / 2 → Hyp δ K ε c p b → ∀ i l, 1 ≤ l → l ≤ p →
      (InjOn (fun z => z ^ 2 + c)^[l] (ball (b i) (ρ * spacing (orb p b) (b i))) ∧
        MapsTo (fun z => z ^ 2 + c)^[l] (ball (b i) (ρ * spacing (orb p b) (b i)))
          (ball (b (i + l)) (spacing (orb p b) (b (i + l)) / 3)) ∧
        ∀ z ∈ ball (b i) (ρ * spacing (orb p b) (b i)),
          C⁻¹ ≤ spacing (orb p b) (b i) / spacing (orb p b) (b (i + l)) * ‖deriv (fun z => z ^ 2 + c)^[l] z‖ ∧
          spacing (orb p b) (b i) / spacing (orb p b) (b (i + l)) * ‖deriv (fun z => z ^ 2 + c)^[l] z‖ ≤ C) ∧
      ∃ G : ℂ → ℂ, DifferentiableOn ℂ G (ball (b (i + l)) (ρ * spacing (orb p b) (b (i + l)))) ∧
        (∀ z ∈ ball (b (i + l)) (ρ * spacing (orb p b) (b (i + l))), (fun z => z ^ 2 + c)^[l] (G z) = z) ∧
        G (b (i + l)) = b i ∧ InjOn G (ball (b (i + l)) (ρ * spacing (orb p b) (b (i + l)))) ∧
        MapsTo G (ball (b (i + l)) (ρ * spacing (orb p b) (b (i + l)))) (ball (b i) (spacing (orb p b) (b i) / 3)) ∧
        ∀ z ∈ ball (b (i + l)) (ρ * spacing (orb p b) (b (i + l))),
          C⁻¹ ≤ spacing (orb p b) (b (i + l)) / spacing (orb p b) (b i) * ‖deriv G z‖ ∧
          spacing (orb p b) (b (i + l)) / spacing (orb p b) (b i) * ‖deriv G z‖ ≤ C := by
  obtain ⟨S, hS0, hS⟩ := transport_cost hU K
  obtain ⟨ρ₀, C, h1, h2, h3, H⟩ := Cusp.lemma_2_5 hU hS0
  refine ⟨ρ₀ / 2, 4096 * C, by positivity, by linarith, fun δ ε c p b hε h i l h0 hl => ?_⟩
  obtain ⟨r', hr, -⟩ := h.mod
  have hC := h.cyc
  have hA := added_c hC h.two hr
  have hch : ∀ e, ∃ q, e ∈ orb p b → CuspChart (orb p b : Set ℂ) e q := fun e => by
    by_cases he : e ∈ orb p b
    · obtain ⟨q, hq⟩ := hU.chart _ hA.fin hA.nontriv e he; exact ⟨q, fun _ => hq⟩
    · exact ⟨id, fun h => absurd h he⟩
  choose pr hpr using hch
  have hs := spos hC h.two
  obtain ⟨h4, Ψ, h5, h6, h7⟩ := H c p b (orb p b) {c} pr hC hr.ne hA (fun i => hpr _ (Cusp.mem_orb hC))
    (hS δ ε c p b hε h) i l h0 hl
  have hsub : ∀ j, ball (b j) (ρ₀ / 2 * spacing (orb p b) (b j)) ⊆ ball (b j) (ρ₀ * spacing (orb p b) (b j)) := fun j =>
    ball_subset_ball (by have := hs j; nlinarith)
  exact ⟨⟨h4.inj.mono (hsub i), h4.maps'.mono_left (hsub i), (compar_deriv h4 h1 h3 (hs _) (hs _)).2⟩, Ψ, h5.diff.mono (hsub _),
    fun z hz => h7 z (hsub _ hz), h6, h5.inj.mono (hsub _), h5.maps'.mono_left (hsub _), (compar_deriv h5 h1 h3 (hs _) (hs _)).2⟩

/-! ## 11. The statements in the form used in `MLC.NoTwins` -/

section
variable {c : ℂ} {p : ℕ} [NeZero p] (B : Quad.Cycle c p)

/-- The cycle, indexed by `ℕ`, starting at the index `t`. -/
def seqc (t : ZMod p) (l : ℕ) : ℂ := B.b (t + l)

lemma seqc_cycle (t : ZMod p) : Cusp.Cycle c p (seqc B t) where
  pos := Nat.pos_of_ne_zero (NeZero.ne p)
  step i := by rw [seqc, Nat.cast_add, Nat.cast_one, ← add_assoc, B.step]; rfl
  per i := by simp [seqc]
  inj i hi j hj h := by
    have h1 := add_left_cancel (B.inj h)
    rw [ZMod.natCast_eq_natCast_iff] at h1
    exact Nat.ModEq.eq_of_lt_of_lt h1 hi hj

lemma seqc_val (t i : ZMod p) : seqc B t (i - t).val = B.b i := by
  rw [seqc, ZMod.natCast_val, ZMod.cast_id', id, add_sub_cancel]

lemma orb_seqc (t : ZMod p) : (orb p (seqc B t) : Set ℂ) = range B.b := by
  ext x
  rw [Finset.mem_coe, mem_orb_iff (seqc_cycle B t)]
  constructor
  · rintro ⟨i, rfl⟩; exact ⟨_, rfl⟩
  · rintro ⟨i, rfl⟩; exact ⟨_, (seqc_val B t i).symm⟩

lemma spacing_seqc (t : ZMod p) (i : ZMod p) : spacing (orb p (seqc B t)) (B.b i) = B.sp i := by
  rw [spacing, orb_seqc, Quad.Cycle.sp]
  congr 1
  ext x
  constructor
  · rintro ⟨⟨j, rfl⟩, hj⟩; exact ⟨j, fun h => hj (by rw [show j = i from h]; rfl), rfl⟩
  · rintro ⟨j, hj, rfl⟩; exact ⟨⟨j, rfl⟩, fun h => hj (B.inj h)⟩

lemma mult_seqc (t : ZMod p) : Cusp.mult p (seqc B t) = B.mult := by
  rw [Cusp.mult, Quad.Cycle.mult]
  symm
  refine Finset.prod_bij' (i := fun i _ => (i - t).val) (j := fun l _ => t + l) ?_ ?_ ?_ ?_ ?_
  · intro i _; exact Finset.mem_range.2 (ZMod.val_lt _)
  · intro l _; exact Finset.mem_univ _
  · intro i _; rw [ZMod.natCast_val, ZMod.cast_id', id, add_sub_cancel]
  · intro l hl; rw [add_sub_cancel_left, ZMod.val_natCast, Nat.mod_eq_of_lt (Finset.mem_range.1 hl)]
  · intro i _; rw [seqc_val]

lemma moduli_seqc (hp : 2 ≤ p) {t : ZMod p} (ht : ‖B.b t‖ = B.rad) (h0 : 0 < B.rad) : Moduli p (seqc B t) B.rad' := by
  have h00 : seqc B t 0 = B.b t := by simp [seqc]
  set S := (fun u : ZMod p × ZMod p => max ‖B.b u.1‖ ‖B.b u.2‖) '' {u | u.1 ≠ u.2} with hS
  have hfin : S.Finite := (Set.toFinite _).image _
  have hne : S.Nonempty := by
    have : Nontrivial (ZMod p) := ZMod.nontrivial_iff.2 (by omega)
    obtain ⟨j, hj⟩ := exists_ne t
    exact ⟨_, (t, j), hj.symm, rfl⟩
  have hlow : ∀ i, B.rad ≤ ‖B.b i‖ := B.rad_le
  have hsec : ∀ j, j ≠ t → B.rad' ≤ ‖B.b j‖ := fun j hj => by
    refine (csInf_le hfin.bddBelow ⟨(t, j), hj.symm, rfl⟩).trans ?_
    simp only [ht]; exact max_le (hlow j) le_rfl
  refine ⟨?_, fun i => ?_, ?_, fun j hj0 hj => hsec _ fun h => ?_⟩
  · rw [h00, ← norm_pos_iff, ht]; exact h0
  · rw [h00, ht]; exact hlow _
  · obtain ⟨u, hu, hu'⟩ := hne.csInf_mem hfin
    have key : ∀ j, j ≠ t → ‖B.b j‖ ≤ B.rad' → ∃ l, 0 < l ∧ l < p ∧ ‖seqc B t l‖ = B.rad' := fun j hj hle =>
      ⟨(j - t).val, Nat.pos_of_ne_zero fun h => hj (sub_eq_zero.1 ((ZMod.val_eq_zero _).1 h)), ZMod.val_lt _, by
        rw [seqc_val]; exact le_antisymm hle (hsec j hj)⟩
    have hu'' : max ‖B.b u.1‖ ‖B.b u.2‖ = B.rad' := hu'
    by_cases h1 : u.1 = t
    · exact key u.2 (fun h2 => hu (h1.trans h2.symm)) (hu'' ▸ le_max_right _ _)
    · exact key u.1 h1 (hu'' ▸ le_max_left _ _)
  · have h1 : (j : ZMod p) = 0 := by simpa using h
    rw [ZMod.natCast_eq_zero_iff] at h1
    exact absurd (Nat.le_of_dvd hj0 h1) (not_le.2 hj)

/-- `(H_ε)` in both notations. -/
lemma hyp_seqc {δ K ε : ℝ} (hε : ε ≤ 1 / 2) (h : B.H ε δ K) : ∃ t, ‖seqc B t 0‖ = B.rad ∧ Hyp δ K ε c p (seqc B t) := by
  obtain ⟨t, ht⟩ := B.exists_rad
  have h0 := B.rad_pos (B.mult_ne_zero_of_near (by linarith) h.near)
  have h00 : ‖seqc B t 0‖ = B.rad := by simp [seqc, ht]
  refine ⟨t, h00, seqc_cycle B t, h.two_le, ⟨_, moduli_seqc B h.two_le ht h0, ?_⟩, ?_, ?_⟩
  · rw [h00, ← div_le_iff₀ h0]; exact h.ratio_le
  · rw [mult_seqc]; exact h.near
  · rw [mult_seqc]; exact h.away

lemma sig_seqc (t : ZMod p) (j : ℕ) : sig c p (seqc B t) j = B.sig j := by
  rw [sig, orb_seqc]; rfl

end

/-- Corollary 4.2 in the form that is a hypothesis in `MLC.NoTwins`. -/
theorem cor42 (hU : Uniformization) (hS : Near.Schottky) : Quad.Cor42 := by
  intro δ K hδ _
  obtain ⟨ε, hε, α, hα, H⟩ := cor_4_2 hU hS hδ K
  refine ⟨min ε (1 / 2), α, lt_min hε (by norm_num), min_le_right _ _, hα, fun c p _ B hB q _ W hq hne i => ?_⟩
  obtain ⟨t, h0, h⟩ := hyp_seqc B (min_le_right _ _) hB
  have h1 := H c p _ (h.mono (min_le_left _ _)) q (seqc W 0) (seqc_cycle W 0) hq (fun h2 => hne (by
    rw [← orb_seqc W 0, ← orb_seqc B t, h2])) (i - 0).val
  rwa [h0, seqc_val] at h1

/-- Proposition 4.4 in the form that is a hypothesis in `MLC.NoTwins`. -/
theorem prop44 (hU : Uniformization) (hS : Near.Schottky) : Quad.Prop44 := by
  intro δ K hδ _
  obtain ⟨ε, hε, h, hh, C, hC, H⟩ := prop_4_4 hU hS hδ K
  refine ⟨min ε (1 / 2), h, C, lt_min hε (by norm_num), min_le_right _ _, hh, hC, fun c p _ B hB j hj1 hj => ?_⟩
  obtain ⟨t, h0, hy⟩ := hyp_seqc B (min_le_right _ _) hB
  obtain ⟨h1, h2, ⟨i, h3⟩, h4⟩ := H c p _ (hy.mono (min_le_left _ _)) j hj1 hj
  simp only [sig_seqc, h0] at h1 h3 h4
  refine ⟨h1, fun i => ?_, ⟨t + i, ?_⟩, h4⟩
  · have h5 := h2 (i - t).val
    rwa [seqc_val, spacing_seqc] at h5
  · rw [← spacing_seqc B t]; exact h3

/-- Proposition 5.1 in the form that is a hypothesis in `MLC.NoTwins`. -/
theorem prop51 (hU : Uniformization) : Quad.Prop51 := by
  intro K _
  obtain ⟨ρ, C, hρ, hC, H⟩ := prop_5_1 hU K
  refine ⟨ρ, C, hρ, hC, fun δ ε _ _ hε c p _ B hB i l hl hlp => ?_⟩
  obtain ⟨t, -, hy⟩ := hyp_seqc B hε hB
  have h1 := H δ ε c p _ hε hy (i - t).val l hl hlp
  have h2 : seqc B t ((i - t).val + l) = B.b (i + l) := by
    rw [seqc, Nat.cast_add, ZMod.natCast_val, ZMod.cast_id', id, ← add_assoc, add_sub_cancel]
  rw [h2, seqc_val, spacing_seqc, spacing_seqc] at h1
  exact h1

end MLC.Crit

end
