/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Transport.Radial

@[expose] public section

/-! # Transport, Large

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate ENNReal

namespace MLC.Transport
open MLC.FinOrb

/-- **Lemma 12.4, large `k`** [Jas26b, p. 60]: along the steps of Section 12.2 the domains `π(𝔻_{a'})`, `a' = (B_δ B_δ^{C_E})^{C_E}`,
capture the sides, and on the half disk of the last step `π(𝔻_{a_L'})` captures them and misses the marks, at the turn
`J = ⌈2L² + C₁₇√L + C₁₇a'⌉ + (m + 1)⌈4a'/(c₈δ²)⌉ + ⌈4a_L''/(c₈δ²)⌉`. Hypotheses: (7.3) and (7.4) (`h73`, `h74`, NEW:
Lemma 7.3(a),(b)); the lifts `u` of the rays to the based disk at the center with Proposition 11.3(b) and Lemma 11.2(b)
(`hlift`, `h113`, `h112`, NEW); and Lemma 12.2 at `μ_*` for `a_L` (`h122`). -/
theorem capture_large {O : Obj} {Dm : Set ℂ} {N : ℕ} (B : Basic O Dm N) (hN : 1 ≤ N) (hS : Slodkowski)
    {ζ : ℂ} (hζ : ‖ζ‖ = 1) {δ c₈ : ℝ} (hc₈ : 0 < c₈) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hζδ : δ ≤ ‖1 - ζ‖)
    {ϵ : ℝ} (hϵ : 0 < ϵ) (hϵ1 : ϵ ≤ 1) (hϵc : ϵ ≤ c₈ * δ ^ 2) (hDm : ball (0 : ℂ) 1 ∪ ball ζ ϵ ⊆ Dm)
    {rs ρ₃ : ℝ} (hrs0 : 0 < rs) (hrs : rs ≤ 1 / 2) (hρ0 : 0 < ρ₃) (hρ : ρ₃ ≤ rs / 4)
    {πs Is : ℂ → ℂ → ℂ} {Bδ : ℝ} {CE : ℕ} (hCE : 1 ≤ CE) (hB1 : 1 ≤ Bδ) (hy : c₈ * δ ^ 2 / (2 * O.k) ≤ 1)
    (h73 : ∀ μ ∈ Pi c₈ ζ δ, DiskAt O μ (πs μ) (Is μ) (Bδ ^ CE) (1 - c₈ * δ ^ 2 / (2 * O.k)))
    (h74 : Eq74 O Dm (Pi c₈ ζ δ ∩ Dm) rs Bδ CE πs)
    {L C₁₇ : ℝ} (hC₁₇ : 0 ≤ C₁₇) {u : Bool → ℝ → ℂ} (hlift : ∀ σ, ∀ d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ), πs 0 (u σ d) = O.y σ d 0)
    (h113 : ∀ σ d (x : ℝ), 1 ≤ x → x < O.k / 2 → O.n * (2 * L ^ 2 + C₁₇ * √L + C₁₇ * x) ≤ d → u σ d ∈ Dk O.k x)
    (h112 : ∀ σ d, O.n * (2 * L ^ 2 + C₁₇ * √L) ≤ d → u σ (d + O.n) = Is 0 (u σ d))
    {M : ℕ} (hM : M + (N + 2) * O.n ≤ 4 * N * O.n) {aL : ℝ}
    (h122 : ∀ u ∈ Dk O.k aL, ∀ j : Fin M, πs (((1 - ϵ / 16 : ℝ) : ℂ) * ζ) u ≠ O.z (j + 1) (((1 - ϵ / 16 : ℝ) : ℂ) * ζ))
    (haL : Bδ ^ CE ≤ aL) (hk1 : 2 * (Bδ * Bδ ^ CE) ^ CE < O.k) (hk2 : 2 * (Bδ * (Bδ * aL) ^ CE) ^ CE < O.k) :
    ∃ m : ℕ, (m : ℝ) ≤ 1 + 8 / ρ₃ * max 0 (Real.log (16 / ϵ)) ∧
      ∀ J : ℕ, J = ⌈2 * L ^ 2 + C₁₇ * √L + C₁₇ * (Bδ * Bδ ^ CE) ^ CE⌉₊ + (m + 1) * ⌈4 * (Bδ * Bδ ^ CE) ^ CE / (c₈ * δ ^ 2)⌉₊ +
        ⌈4 * (Bδ * (Bδ * aL) ^ CE) ^ CE / (c₈ * δ ^ 2)⌉₊ → J ≤ N →
      ∀ s ∈ ball (0 : ℂ) (1 / 2), ∃ (U : Set ℂ) (g : ℂ → ℂ), (∀ j : Fin M, O.z (j + 1) (lastStep ζ ϵ s) ∉ U) ∧
        Captures (O.F (lastStep ζ ϵ s)) O.n (O.α (lastStep ζ ϵ s)) (fun σ d => O.y σ d (lastStep ζ ϵ s)) U J g := by
  obtain ⟨m, hm, C, h0, hlast⟩ := radial_chain hζ hδ hδ1 hζδ hϵ hϵ1 hϵc hDm hrs0 hrs hρ0 hρ
  have C' := C.inter
  refine ⟨m, hm, fun J hJ hJN s hs => ?_⟩
  have hk : 0 < O.k := by have := B.two_le; omega
  have hk' : (0 : ℝ) < O.k := by exact_mod_cast hk
  have hB0 : 0 ≤ Bδ := by linarith
  set a₁ := Bδ ^ CE with ha₁
  set a₁' := (Bδ * a₁) ^ CE with ha₁'
  set aL' := (Bδ * aL) ^ CE with haL'
  set aL'' := (Bδ * aL') ^ CE with haL''
  have e1 : 1 ≤ a₁ := one_le_pow₀ hB1
  obtain ⟨e2, e3⟩ := le_pow_mul hB1 e1 hCE
  have e4 : 1 ≤ aL := e1.trans haL
  obtain ⟨e5, e6⟩ := le_pow_mul hB1 e4 hCE
  obtain ⟨e7, e8⟩ := le_pow_mul hB1 e6 hCE
  have e9 : a₁' ≤ aL' := pow_le_pow_left₀ (by positivity) (by nlinarith) CE
  have hpos : 0 < c₈ * δ ^ 2 / (2 * O.k) := by positivity
  have hq0 : 0 ≤ 1 - c₈ * δ ^ 2 / (2 * O.k) := by linarith
  have hq1 : 1 - c₈ * δ ^ 2 / (2 * O.k) < 1 := by linarith
  have ha₀ : 0 ≤ a₁ := by linarith
  set T₁ := 2 * L ^ 2 + C₁₇ * √L + C₁₇ * a₁' with hT₁
  set ms := ⌈4 * a₁' / (c₈ * δ ^ 2)⌉₊ with hms
  set ml := ⌈4 * aL'' / (c₈ * δ ^ 2)⌉₊ with hml
  have hJ1 : ⌈T₁⌉₊ + (m + 1) * ms ≤ N := by omega
  -- the start at the center
  have h0Pi : (0 : ℂ) ∈ Pi c₈ ζ δ := Or.inl ⟨by simp, by simp; linarith⟩
  have h0D : (0 : ℂ) ∈ Dm := hDm (Or.inl (mem_ball_self one_pos))
  have hc0 := center_large B h0D (h73 0 h0Pi) hq0 hq1 ha₀ e2 (by linarith) hlift (T₁ := T₁)
    (fun σ d hd => h113 σ d a₁' e3 (by linarith) hd)
    (fun σ d hd => h112 σ d (le_trans (mul_le_mul_of_nonneg_left (by rw [hT₁]; nlinarith) (Nat.cast_nonneg _)) hd)) (by omega)
  have hs00 : steps ζ rs ρ₃ ϵ m 0 0 = 0 := by rw [h0]; simp
  rw [← hs00] at hc0
  -- along the chain
  have hch := chain_large B hN hS C' hc₈ hδ hy (fun μ hμ => h73 μ hμ.1) h74 hB0 e1 le_rfl e2 (by linarith) hJ1
    (Nat.le_ceil _) hc0
  have hμs : steps ζ rs ρ₃ ϵ m (m + 1) 0 = (((1 - ϵ / 16 : ℝ) : ℂ)) * ζ := by rw [hlast, lastStep_zero]
  have hμP := C'.start (m + 1)
  rw [hμs] at hch hμP
  -- more turns at `μ_*`
  have hsh := disk_shrink B hN hμP.2 hc₈ hδ hy (h73 _ hμP.1) ha₀ e2 (e9.trans e7) (by linarith)
    (j := ⌈T₁⌉₊ + (m + 1) * ms) (m := ml) (by omega) (Nat.le_ceil _) hch
  rw [show ⌈T₁⌉₊ + (m + 1) * ms + ml = J by omega] at hsh
  -- the last step
  have hst := C.step (m + 1)
  have hdom := C.dom (m + 1)
  have hhalf := C'.half (m + 1)
  rw [hlast] at hst hdom hhalf
  obtain ⟨H, hH⟩ := B.exists_motion hS hst.diff hdom hM (Or.inr (lastStep_ne hζ hϵ hϵ1 hst))
  have hstart : lastStep ζ ϵ 0 ∈ Pi c₈ ζ δ ∩ Dm := by rw [lastStep_zero]; exact hμP
  have h74s := h74 _ hst hstart H (Carries.marked hH)
  have hnorm : ∀ s ∈ ball (0 : ℂ) (1 / 2), ‖s‖ ≤ 1 / 2 := fun s hs => (mem_ball_zero_iff.1 hs).le
  rw [← lastStep_zero] at hsh h122
  have hcap := step_large B hN hst.diff hdom hH (ϖs := πs) (Is := Is) hq0 hq1 ha₀ (e2.trans e9) e7 (by linarith)
    (fun s hs => h73 _ (hhalf s hs).1) (fun s hs u hu => (h74s s (hnorm s hs) aL' e6).1 u hu) hJN hsh s hs
  have hmk := step_marks hH (fun s hs u hu => (h74s s (hnorm s hs) aL e4).2 u hu) h122 s hs
  refine ⟨_, _, fun j hj => ?_, hcap⟩
  obtain ⟨v, hv, he⟩ := hj
  exact hmk v hv j he

end MLC.Transport
