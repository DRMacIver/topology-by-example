/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4204.Speed

/-!
# A disc with a spiral: self-maps built from a disc formula

Fix a nonempty closed set `F ⊆ X` with speed `s`. Given a continuous *disc formula* `Δ : X → E`
which sends the centre to `γ (s 0)`, agrees with the rotation `z ↦ z e^{i s}` on the boundary
circle and sends disc points into `X`, we define `f : X → X` by `f p = Δ p` on the disc and
`f (γ t) = γ (t + s(γ t))` on the spiral. The spiral branch is written as `γ (T ‖z‖ + s p)`, where
`T = ρ⁻¹`.

Continuity of `f` is checked separately within the closed disc (where `f = Δ`) and within the
open spiral `x ≠ 0`. Spiral points satisfy `x = ‖z‖ (1 - ‖z‖)`, so the only disc points in the
closure of the spiral are the centre and the boundary circle. Near the centre the spiral branch
`γ (T ‖z‖ + s p)` is continuous and takes the value `γ (s 0) = Δ 0`. Near the boundary circle the
spiral branch equals `((1 - u) z/‖z‖ e^{is}, u (1 - u))` with `u = (1 - ‖z‖) e^{-s}`, which is
continuous where `z ≠ 0` and equals the rotation on the circle.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

section construction

variable (F : Set X)

/-- The spiral branch `γ (T ‖z‖ + s p)`. -/
def psi1 (p : X) : E := gam (T ‖(p : E).1‖ + spd F p)

/-- The spiral branch rewritten near the boundary circle: `((1 - u) z/‖z‖ e^{is}, u (1 - u))`
with `u = (1 - ‖z‖) e^{-s}`. -/
def psi2 (p : X) : E :=
  (((1 - (1 - ‖(p : E).1‖) * Real.exp (-spd F p) : ℝ) : ℂ) *
      ((p : E).1 / (‖(p : E).1‖ : ℂ)) * cis (spd F p),
    (1 - ‖(p : E).1‖) * Real.exp (-spd F p) * (1 - (1 - ‖(p : E).1‖) * Real.exp (-spd F p)))

/-- The map defined by a disc formula `Δ` on the disc and by advancing on the spiral. -/
def fE (Δ : X → E) (p : X) : E := if (p : E).2 = 0 then Δ p else psi1 F p

/-- The conditions on a disc formula. -/
structure DiscData (Δ : X → E) : Prop where
  cont : Continuous Δ
  centre : Δ c0 = gam (spd F c0)
  boundary : ∀ p : X, (p : E).2 = 0 → ‖(p : E).1‖ = 1 → Δ p = ((p : E).1 * cis (spd F p), 0)
  mem : ∀ p : X, (p : E).2 = 0 → Δ p ∈ XS

variable {F}

theorem T_zero : T 0 = 0 := by simp [T]

theorem psi1_gX {t : ℝ} (ht : 0 ≤ t) : psi1 F (gX t) = gam (G F t) := by
  simp only [psi1, G, gX_val ht, norm_gam_fst ht, T_rho]

theorem psi1_c0 : psi1 F c0 = gam (spd F c0) := by
  simp [psi1, c0, T_zero]

theorem fE_disc {Δ : X → E} {p : X} (hp : (p : E).2 = 0) : fE F Δ p = Δ p := ite_eq_left hp

theorem fE_gX {Δ : X → E} (hΔ : DiscData F Δ) {t : ℝ} (ht : 0 ≤ t) :
    fE F Δ (gX t) = gam (G F t) := by
  rcases eq_or_lt_of_le ht with h | h
  · subst h
    rw [gX_zero, fE_disc (by simp [c0]), hΔ.centre, G_zero]
  · rw [fE, ite_eq_right (gX_snd_pos h).ne', psi1_gX ht]

theorem G_nonneg {t : ℝ} (ht : 0 ≤ t) : 0 ≤ G F t := ht.trans (le_G t)

theorem fE_mem {Δ : X → E} (hΔ : DiscData F Δ) (p : X) : fE F Δ p ∈ XS := by
  rcases cases_point p with hp | ⟨t, ht, rfl⟩
  · rw [fE_disc hp]; exact hΔ.mem p hp
  · rw [fE_gX hΔ ht.le]; exact gam_mem_XS (G_nonneg ht.le)

/-- The self-map of `X` defined by a disc formula. -/
def fX {Δ : X → E} (hΔ : DiscData F Δ) (p : X) : X := ⟨fE F Δ p, fE_mem hΔ p⟩

theorem fX_val {Δ : X → E} (hΔ : DiscData F Δ) (p : X) : (fX hΔ p : E) = fE F Δ p := rfl

/-! ### Continuity -/

theorem sig_eq_rho (t : ℝ) : sig t = rho t * (1 - rho t) := by
  simp only [sig, rho]; ring

/-- Spiral points satisfy `x = ‖z‖ (1 - ‖z‖)`, hence so does every point of its closure. -/
theorem closure_spiral_subset :
    closure {q : X | (q : E).2 = 0}ᶜ ⊆ {q : X | (q : E).2 = ‖(q : E).1‖ * (1 - ‖(q : E).1‖)} := by
  refine closure_minimal ?_ (isClosed_eq (continuous_snd.comp continuous_subtypeVal) (by fun_prop))
  intro q hq
  rcases cases_point q with h | ⟨t, ht, rfl⟩
  · exact absurd h hq
  · change (gX t : E).2 = ‖(gX t : E).1‖ * (1 - ‖(gX t : E).1‖)
    rw [gX_val ht.le, norm_gam_fst ht.le, gam_snd, sig_eq_rho]

theorem continuousAt_psi1 {p : X} (hp : ‖(p : E).1‖ < 1) : ContinuousAt (psi1 F) p := by
  unfold psi1 T
  have hn : Continuous fun q : X ↦ ‖(q : E).1‖ := by fun_prop
  have hlog : ContinuousAt (fun q : X ↦ Real.log (1 - ‖(q : E).1‖)) p := by
    refine (Real.continuousAt_log (by linarith)).comp ?_
    exact (continuous_const.sub hn).continuousAt
  exact continuous_gam.continuousAt.comp (hlog.neg.add (continuous_spd F).continuousAt)

theorem continuousAt_psi2 {p : X} (hp : (p : E).1 ≠ 0) : ContinuousAt (psi2 F) p := by
  unfold psi2
  have hz : Continuous fun q : X ↦ (q : E).1 := by fun_prop
  have hn : Continuous fun q : X ↦ ‖(q : E).1‖ := by fun_prop
  have hs := continuous_spd F
  have hu : Continuous fun q : X ↦ (1 - ‖(q : E).1‖) * Real.exp (-spd F q) := by fun_prop
  have hdiv : ContinuousAt (fun q : X ↦ (q : E).1 / (‖(q : E).1‖ : ℂ)) p := by
    refine hz.continuousAt.div (Complex.continuous_ofReal.comp hn).continuousAt ?_
    simpa using hp
  refine ContinuousAt.prodMk ?_ ?_
  · refine ContinuousAt.mul (ContinuousAt.mul ?_ hdiv) (continuous_cis.comp hs).continuousAt
    exact (Complex.continuous_ofReal.comp (continuous_const.sub hu)).continuousAt
  · exact (hu.mul (continuous_const.sub hu)).continuousAt

theorem psi2_gX {t : ℝ} (ht : 0 < t) : psi2 F (gX t) = psi1 F (gX t) := by
  rw [psi1_gX ht.le]
  set s := spd F (gX t)
  have hr : 0 < rho t := rho_pos ht
  have hn : ‖(gX t : E).1‖ = rho t := by rw [gX_val ht.le, norm_gam_fst ht.le]
  have hu : (1 - rho t) * Real.exp (-s) = Real.exp (-(t + s)) := by
    rw [one_sub_rho, ← Real.exp_add]; ring_nf
  have hG : G F t = t + s := rfl
  unfold psi2
  rw [hn, hu, hG]
  refine Prod.ext ?_ ?_
  · change ((1 - Real.exp (-(t + s)) : ℝ) : ℂ) * ((gX t : E).1 / (rho t : ℂ)) * cis s =
      (rho (t + s) : ℂ) * cis (t + s)
    rw [gX_val ht.le, gam_fst, cis_add]
    have : (rho t : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
    rw [mul_div_cancel_left₀ (cis t) this]
    simp only [rho]; ring
  · change Real.exp (-(t + s)) * (1 - Real.exp (-(t + s))) = sig (t + s)
    rfl

theorem psi2_boundary {p : X} (h1 : ‖(p : E).1‖ = 1) :
    psi2 F p = ((p : E).1 * cis (spd F p), 0) := by
  unfold psi2
  rw [h1]
  simp

theorem continuous_fE {Δ : X → E} (hΔ : DiscData F Δ) : Continuous (fE F Δ) := by
  rw [continuous_iff_continuousAt]
  intro p
  set Dx : Set X := {q : X | (q : E).2 = 0} with hDx_def
  have hDx : IsClosed Dx := isClosed_eq (continuous_snd.comp continuous_subtypeVal)
    continuous_const
  rw [← continuousWithinAt_univ, ← union_compl_self Dx, continuousWithinAt_union]
  constructor
  · by_cases hp : p ∈ Dx
    · exact hΔ.cont.continuousWithinAt.congr (fun q hq ↦ ite_eq_left hq) (ite_eq_left hp)
    · exact continuousWithinAt_of_notMem_closure (by rwa [hDx.closure_eq])
  · by_cases hcl : p ∈ closure Dxᶜ
    swap
    · exact continuousWithinAt_of_notMem_closure hcl
    have hrel : (p : E).2 = ‖(p : E).1‖ * (1 - ‖(p : E).1‖) := closure_spiral_subset hcl
    by_cases h1 : ‖(p : E).1‖ < 1
    · refine (continuousAt_psi1 h1).continuousWithinAt.congr (fun q hq ↦ ite_eq_right hq) ?_
      by_cases hp2 : (p : E).2 = 0
      · have hz : ‖(p : E).1‖ = 0 := by
          rw [hp2] at hrel
          rcases mul_eq_zero.1 hrel.symm with h | h
          · exact h
          · exact absurd h (by linarith)
        have hp0 : p = c0 := Subtype.ext (Prod.ext (norm_eq_zero.1 hz) hp2)
        subst hp0
        rw [fE_disc hp2, hΔ.centre, psi1_c0]
      · exact ite_eq_right hp2
    · have hn : ‖(p : E).1‖ = 1 := le_antisymm (norm_le_one p) (not_lt.1 h1)
      have hp2 : (p : E).2 = 0 := by rw [hrel, hn]; ring
      have hz : (p : E).1 ≠ 0 := by
        intro h; rw [h, norm_zero] at hn; exact zero_ne_one hn
      refine (continuousAt_psi2 (F := F) hz).continuousWithinAt.congr (fun q hq ↦ ?_) ?_
      · rcases cases_point q with h | ⟨t, ht, rfl⟩
        · exact absurd h hq
        · rw [fE, ite_eq_right (gX_snd_pos ht).ne', psi2_gX ht]
      · rw [fE_disc hp2, hΔ.boundary p hp2 hn, psi2_boundary hn]

theorem continuous_fX {Δ : X → E} (hΔ : DiscData F Δ) : Continuous (fX hΔ) :=
  Continuous.subtype_mk (continuous_fE hΔ) (fE_mem hΔ)

end construction

end TopologyByExample.OpenProblems.Solutions.TbeOp4204
