/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.FiniteOrbit

@[expose] public section

/-! # The potential, the filled Julia set and Böttcher data

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function

namespace MLC.LitRen
open MLC.FinOrb

lemma Gr_joint : Continuous fun x : ℂ × ℂ => Gr x.1 x.2 := by
  refine continuous_iff_continuousAt.2 fun x₀ => continuousAt_of_locally_uniform_approx_of_continuousAt fun U hU => ?_
  obtain ⟨ε, hε, hU⟩ := Metric.mem_uniformity_dist.1 hU
  set K := Real.log (2 + ‖x₀.1‖)
  obtain ⟨j, hj⟩ : ∃ j : ℕ, K / 2 ^ j < ε := by
    have : Tendsto (fun j : ℕ => K / 2 ^ j) atTop (𝓝 0) := tendsto_const_nhds.div_atTop (tendsto_pow_atTop_atTop_of_one_lt one_lt_two)
    exact (this.eventually (gt_mem_nhds hε)).exists
  refine ⟨{x | ‖x.1‖ < ‖x₀.1‖ + 1}, (isOpen_lt (by fun_prop) continuous_const).mem_nhds (by simp), fun x => Lp ((f x.1)^[j] x.2) / 2 ^ j, ?_, fun x hx => hU ?_⟩
  · have h1 : Continuous fun x : ℂ × ℂ => Lp ((f x.1)^[j] x.2) := by
      unfold Lp
      exact (continuous_const.max (FinOrb.contDiff_iter j).continuous.norm).log fun x => (lt_of_lt_of_le one_pos (le_max_left _ _)).ne'
    exact (h1.div_const _).continuousAt
  · have h1 := dist_le_of_le_geometric_two_of_tendsto (Gr_dist x.1 x.2) (Gr_tendsto x.1 x.2) j
    rw [dist_comm]
    refine h1.trans_lt (lt_of_le_of_lt ?_ hj)
    have hx : ‖x.1‖ < ‖x₀.1‖ + 1 := hx
    have h2 : Real.log (1 + ‖x.1‖) ≤ K := Real.log_le_log (by positivity) (by linarith)
    gcongr

end MLC.LitRen

namespace MLC.Two
open MLC.FinOrb

/-- The filled Julia set of `z² + c`. -/
def Kf (c : ℂ) : Set ℂ := {z | Bornology.IsBounded (range fun m : ℕ => (f c)^[m] z)}

end MLC.Two

namespace MLC.Centers
open MLC.FinOrb

lemma norm_le_of_Gr' {c z : ℂ} (h : Gr c z = 0) : ‖z‖ ≤ 1 + ‖c‖ := by
  have h1 := dist_le_of_le_geometric_two_of_tendsto₀ (Gr_dist c z) (Gr_tendsto c z)
  simp only [Function.iterate_zero, id, pow_zero, div_one, Real.dist_eq, h, sub_zero] at h1
  have h2 := (le_abs_self _).trans h1
  have h4 : Real.log ‖z‖ ≤ FinOrb.Lp z := by
    rcases (norm_nonneg z).eq_or_lt with h5 | h5
    · rw [← h5, Real.log_zero]; exact Lp_nonneg z
    · exact Real.log_le_log h5 (le_max_right _ _)
  rcases (norm_nonneg z).eq_or_lt with h5 | h5
  · rw [← h5]; positivity
  · exact (Real.log_le_log_iff h5 (by positivity)).1 (by linarith)

/-- **PROVED where used** (`Btt.ext`): facts on the Böttcher coordinate at `∞` ([Mil90, 6.7, 17.3 and Section 18]; Douady-Hubbard), as in `Delay.BoettcherMotion`: `Y w c`
is the point of `f_c` with Böttcher coordinate `w`; it is defined for `1 < |w|`, `G_c(0) < log |w|`. These properties
determine `Y` there. -/
structure Ext (Y : ℂ → ℂ → ℂ) : Prop where
  diff : ∀ w c : ℂ, 1 < ‖w‖ → Gr c 0 < Real.log ‖w‖ → DifferentiableAt ℂ (Y w) c
  diffw : ∀ w c : ℂ, 1 < ‖w‖ → Gr c 0 < Real.log ‖w‖ → DifferentiableAt ℂ (fun w => Y w c) w
  gr : ∀ w c : ℂ, 1 < ‖w‖ → Gr c 0 < Real.log ‖w‖ → Gr c (Y w c) = Real.log ‖w‖
  dyn : ∀ w c : ℂ, 1 < ‖w‖ → Gr c 0 < Real.log ‖w‖ → f c (Y w c) = Y (w ^ 2) c
  inj : ∀ w w' c : ℂ, 1 < ‖w‖ → Gr c 0 < Real.log ‖w‖ → 1 < ‖w'‖ → Gr c 0 < Real.log ‖w'‖ → Y w c = Y w' c → w = w'
  surj : ∀ c z : ℂ, Gr c 0 < Gr c z → ∃ w : ℂ, 1 < ‖w‖ ∧ Y w c = z
  norm : ∀ c : ℂ, Tendsto (fun w => Y w c / w) (Bornology.cobounded ℂ) (𝓝 1)
  cont : ContinuousOn (fun q : ℂ × ℂ => Y q.1 q.2) {q | 1 < ‖q.1‖ ∧ Gr q.2 0 < Real.log ‖q.1‖}

end MLC.Centers

namespace MLC.RootActual
open MLC.FinOrb MLC.Centers

lemma mem_Kf {c z : ℂ} : z ∈ Two.Kf c ↔ Gr c z = 0 := by
  constructor
  · intro h
    obtain ⟨B, hB⟩ := Bornology.IsBounded.exists_norm_le (show Bornology.IsBounded (range fun m : ℕ => (f c)^[m] z) from h)
    have hj : ∀ j : ℕ, Gr c z ≤ (Real.log (max 1 B) + Real.log (1 + ‖c‖)) / 2 ^ j := fun j => by
      have h2 := Gr_le c ((f c)^[j] z)
      have h3 : FinOrb.Lp ((f c)^[j] z) ≤ Real.log (max 1 B) :=
        Real.log_le_log (lt_of_lt_of_le one_pos (le_max_left _ _)) (max_le_max le_rfl (hB _ (mem_range_self j)))
      rw [Gr_iter] at h2
      rw [le_div_iff₀ (by positivity)]; linarith
    have h2 : Tendsto (fun j : ℕ => (Real.log (max 1 B) + Real.log (1 + ‖c‖)) / 2 ^ j) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop (tendsto_pow_atTop_atTop_of_one_lt one_lt_two)
    exact le_antisymm (ge_of_tendsto' h2 hj) (Gr_nonneg _ _)
  · intro h
    change Bornology.IsBounded (range fun m : ℕ => (f c)^[m] z)
    refine isBounded_iff_forall_norm_le.2 ⟨1 + ‖c‖, ?_⟩
    rintro _ ⟨j, rfl⟩
    exact norm_le_of_Gr' (by rw [Gr_iter, h, mul_zero])

lemma Kf_eq (c : ℂ) : Two.Kf c = {z | Gr c z = 0} := Set.ext fun _ => mem_Kf

end MLC.RootActual

namespace MLC.RecordWire
open MLC.FinOrb

/-- **PROVED where used** (`Btt.boe`; Böttcher; Douady-Hubbard; [Mil90, 6.7, 17.3 and Section 18]). `Y w c` is the point of `f_c` with the Böttcher coordinate `w` at `∞`. For every
`c ∈ ℂ` it is defined for `log |w| > G_c(0)`, where it is injective, conjugates `w ↦ w²` to `f_c` and has the potential `log |w|`; it is holomorphic in both variables
together. -/
structure Boe (Y : ℂ → ℂ → ℂ) : Prop where
  an : ∀ w c : ℂ, 1 < ‖w‖ → Gr c 0 < Real.log ‖w‖ → AnalyticAt ℂ (fun p : ℂ × ℂ => Y p.1 p.2) (w, c)
  gr : ∀ w c : ℂ, 1 < ‖w‖ → Gr c 0 < Real.log ‖w‖ → Gr c (Y w c) = Real.log ‖w‖
  dyn : ∀ w c : ℂ, 1 < ‖w‖ → Gr c 0 < Real.log ‖w‖ → f c (Y w c) = Y (w ^ 2) c
  inj : ∀ w w' c : ℂ, 1 < ‖w‖ → Gr c 0 < Real.log ‖w‖ → 1 < ‖w'‖ → Gr c 0 < Real.log ‖w'‖ → Y w c = Y w' c → w = w'

end MLC.RecordWire
