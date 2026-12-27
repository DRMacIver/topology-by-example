/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDynamics
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import TopologyByExample.Theorems.EscapingOrbits
import MLC.Green

/-!
# Escape rates of quadratic polynomials

The Green function is the escape rate in the dynamical plane.
Its zero set is the filled Julia set and all its sublevel sets are
compact. Joint continuity includes points of the connectedness locus
and its complement. We use the estimates proved in Kaarel Kurik's
formalisation of the Mandelbrot theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology Filter

namespace TopologyByExample

/-- The Green function of a centred monic quadratic. -/
noncomputable def quadraticPotential (c z : ℂ) : ℝ :=
  limUnder atTop fun n : ℕ ↦ Real.log (max 1 ‖(quadraticMap c)^[n] z‖) / 2 ^ n

/-- The defining sequence actually converges. -/
theorem tendsto_quadraticPotential (c z : ℂ) :
    Tendsto (fun n : ℕ ↦ Real.log (max 1 ‖(quadraticMap c)^[n] z‖) / 2 ^ n)
      atTop (𝓝 (quadraticPotential c z)) :=
  MLC.FinOrb.Gr_tendsto c z

/-- Escape rate depends continuously on the parameter and starting point. -/
theorem continuous_quadraticPotential :
    Continuous (fun x : ℂ × ℂ ↦ quadraticPotential x.1 x.2) :=
  MLC.LitRen.Gr_joint

/-- Continuity in the dynamical plane. -/
theorem continuous_quadraticPotential_right (c : ℂ) : Continuous (quadraticPotential c) := by
  have e : quadraticPotential c =
      (fun x : ℂ × ℂ ↦ quadraticPotential x.1 x.2) ∘ (fun z : ℂ ↦ (c, z)) := rfl
  rw [e]
  exact continuous_quadraticPotential.comp (continuous_const.prodMk continuous_id)

/-- Escape rates are nonnegative. -/
theorem quadraticPotential_nonneg (c z : ℂ) : 0 ≤ quadraticPotential c z :=
  MLC.FinOrb.Gr_nonneg c z

/-- The escape rate vanishes precisely on bounded orbits. -/
theorem mem_filledJuliaSet_iff_potential_eq_zero {c z : ℂ} :
    z ∈ filledJuliaSet c ↔ quadraticPotential c z = 0 :=
  MLC.RootActual.mem_Kf

/-- The filled set is also the closed zero sublevel. -/
theorem mem_filledJuliaSet_iff_potential_nonpos {c z : ℂ} :
    z ∈ filledJuliaSet c ↔ quadraticPotential c z ≤ 0 :=
  mem_filledJuliaSet_iff_potential_eq_zero.trans
    ⟨fun h ↦ h.le, fun h ↦ le_antisymm h (quadraticPotential_nonneg c z)⟩

/-- The rate doubles at each step. -/
theorem quadraticPotential_iterate (c z : ℂ) (n : ℕ) :
    quadraticPotential c ((quadraticMap c)^[n] z) = 2 ^ n * quadraticPotential c z :=
  MLC.FinOrb.Gr_iter c z n

/-- For every quadratic, an unbounded orbit tends to infinity. -/
theorem tendsto_quadraticMap_cobounded_iff {c z : ℂ} :
    Tendsto (fun n : ℕ ↦ (quadraticMap c)^[n] z) atTop (Bornology.cobounded ℂ) ↔
      z ∉ filledJuliaSet c := by
  refine ⟨fun h ↦ notMem_boundedOrbitSet_of_tendsto h, fun hz ↦ ?_⟩
  exact tendsto_iterate_of_escape_rate (continuous_quadraticPotential_right c) one_lt_two
    (quadraticPotential_iterate c z) (lt_of_not_ge fun h ↦
      hz (mem_filledJuliaSet_iff_potential_nonpos.mpr h))

/-- Uniform comparison with the initial logarithmic size. -/
theorem abs_log_sub_quadraticPotential_le (c z : ℂ) :
    |Real.log (max 1 ‖z‖) - quadraticPotential c z| ≤ Real.log (1 + ‖c‖) := by
  have h := dist_le_of_le_geometric_two_of_tendsto₀
    (MLC.FinOrb.Gr_dist c z) (MLC.FinOrb.Gr_tendsto c z)
  change |Real.log (max 1 ‖z‖) - MLC.FinOrb.Gr c z| ≤ _
  simpa [Real.dist_eq, MLC.FinOrb.Lp] using h

/-- Every sublevel of the quadratic Green function is compact. -/
theorem isCompact_sublevel_quadraticPotential (c : ℂ) (r : ℝ) :
    IsCompact {z | quadraticPotential c z ≤ r} := by
  refine isCompact_iff_isClosed_bounded.mpr ⟨isClosed_le (continuous_quadraticPotential_right c)
    continuous_const, ?_⟩
  refine isBounded_iff_forall_norm_le.mpr ⟨Real.exp (r + Real.log (1 + ‖c‖)), ?_⟩
  intro z hz
  have h₀ : 0 < max 1 ‖z‖ := zero_lt_one.trans_le (le_max_left _ _)
  refine (le_max_right _ _).trans ((Real.log_le_iff_le_exp h₀).mp ?_)
  exact (sub_le_iff_le_add'.mp (abs_le.mp (abs_log_sub_quadraticPotential_le c z)).2).trans
    (add_le_add_left (show quadraticPotential c z ≤ r from hz) _)

end TopologyByExample
