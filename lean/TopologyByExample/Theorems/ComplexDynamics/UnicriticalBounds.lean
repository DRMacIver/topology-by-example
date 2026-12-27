/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.UnicriticalLoci
public import TopologyByExample.Theorems.PlaneTopology.LemniscateIntersection
import TopologyByExample.Theorems.PlaneTopology.HolomorphicHulls
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Analysis.Normed.Group.Bounded

/-!
# Polynomial bounds on unicritical parameter sets

Each compact test contains the unit lemniscate of the corresponding
monic orbit polynomial. This gives a lower bound for arbitrary test
polynomials on the limiting locus and even on its frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Polynomial Function Metric Bornology

namespace TopologyByExample.Unicritical.HasMonicGrowth

variable {d : ℕ} {P A : ℂ[X]}

/-- An arbitrary polynomial attains at least the modulus of
its leading coefficient somewhere on the marked locus. -/
theorem exists_norm_leadingCoeff_le (h : HasMonicGrowth d P A) (T : ℂ[X]) :
    ∃ z ∈ polynomialLocus d P A, ‖T.leadingCoeff‖ ≤ ‖T.eval z‖ := by
  rw [← iInter_polynomialLevel h.one_lt]
  refine exists_norm_leadingCoeff_le_of_iInter (h.isCompact_level 0)
    (fun n ↦ (h.isCompact_level n).isClosed)
    (polynomialLevel_succ_subset h.one_lt _ _) (fun n ↦ ?_) T
  refine ⟨_, (h.monic_degree (n + 1)).1, (Nat.zero_le _ |>.trans_lt
    (h.lt_degree_succ n)).ne', fun z hz ↦ ?_⟩
  exact hz.le.trans (one_le_two.trans (le_max_left _ _))

/-- Polynomial parameter loci with monic growth are nonempty. -/
theorem nonempty (h : HasMonicGrowth d P A) : (polynomialLocus d P A).Nonempty := by
  obtain ⟨z, hz, -⟩ := h.exists_norm_leadingCoeff_le 1
  exact ⟨z, hz⟩

/-- The same lower bound is attained on the frontier. -/
theorem exists_norm_leadingCoeff_le_frontier (h : HasMonicGrowth d P A) (T : ℂ[X]) :
    ∃ z ∈ frontier (polynomialLocus d P A), ‖T.leadingCoeff‖ ≤ ‖T.eval z‖ := by
  obtain ⟨z, hz, he⟩ := h.exists_norm_leadingCoeff_le T
  obtain ⟨w, hw, hm⟩ := Complex.exists_mem_frontier_isMaxOn_norm h.isCompact.isBounded h.nonempty
    (show DiffContOnCl ℂ T.eval _ from
      ⟨T.differentiable.differentiableOn, T.differentiable.continuous.continuousOn⟩)
  exact ⟨w, hw, he.trans (hm (subset_closure hz))⟩

/-- A uniform bound on all finite iterates over the locus gives
a family of holomorphic inequalities defining it. -/
theorem exists_radius (h : HasMonicGrowth d P A) :
    ∃ R : ℝ, ∀ z, z ∈ polynomialLocus d P A ↔ ∀ n, ‖(orbitPoly d P A n).eval z‖ ≤ R := by
  obtain ⟨R, hr⟩ := h.exists_uniform_bound
  refine ⟨R, fun z ↦ ⟨hr z, fun hz ↦ ?_⟩⟩
  change IsBounded (range fun n : ℕ ↦ (fun w ↦ w ^ d + P.eval z)^[n] (A.eval z))
  refine isBounded_iff_forall_norm_le.mpr ⟨R, ?_⟩
  rintro _ ⟨n, rfl⟩
  simpa only [eval_orbitPoly] using hz n

/-- The set of escaping parameters is connected. -/
theorem isConnected_compl (h : HasMonicGrowth d P A) :
    IsConnected (polynomialLocus d P A)ᶜ := by
  obtain ⟨R, hr⟩ := h.exists_radius
  exact isConnected_compl_of_forall_norm_le (F := fun n ↦ (orbitPoly d P A n).eval)
    (R := fun _ ↦ R) (fun n ↦ (orbitPoly d P A n).differentiable) hr h.isCompact.isBounded

end TopologyByExample.Unicritical.HasMonicGrowth
