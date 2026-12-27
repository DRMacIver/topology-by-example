/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.UnicriticalBounds
public import TopologyByExample.Theorems.UnicriticalDifferences
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Complex.Basic

/-!
# Uniqueness from a boundedness locus

Two polynomial families with monic marks of equal degree cannot
have nested boundedness loci unless they coincide. It suffices to
test inclusion on the frontier. The proof compares the geometric
growth of leading coefficients with uniform bounds on both orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Polynomial Set

namespace TopologyByExample.Unicritical.HasMonicGrowth

variable {d : ℕ} {P Q A B : ℂ[X]}

/-- Inclusion of the first frontier in the second locus bounds all
leading coefficients of the differences by one common constant. -/
theorem exists_bound_difference (hp : HasMonicGrowth d P A) (hq : HasMonicGrowth d Q B)
    (hs : frontier (polynomialLocus d P A) ⊆ polynomialLocus d Q B) :
    ∃ R : ℝ, ∀ n : ℕ, ‖(orbitPoly d P A n - orbitPoly d Q B n).leadingCoeff‖ ≤ R := by
  obtain ⟨R, hr⟩ := hp.exists_uniform_bound
  obtain ⟨S, ht⟩ := hq.exists_uniform_bound
  refine ⟨R + S, fun n ↦ ?_⟩
  obtain ⟨z, hz, he⟩ := hp.exists_norm_leadingCoeff_le_frontier
    (orbitPoly d P A n - orbitPoly d Q B n)
  rw [eval_sub] at he
  exact he.trans ((norm_sub_le _ _).trans
    (add_le_add (hr _ (hp.isCompact.isClosed.frontier_subset hz) n) (ht _ (hs hz) n)))

/-- Bounded differences in leading coefficients force exact
agreement at every positive time. -/
theorem orbitPoly_eq_of_bounded_difference (hp : HasMonicGrowth d P A) (hq : HasMonicGrowth d Q B)
    (he : A.natDegree = B.natDegree) {R : ℝ}
    (h : ∀ n : ℕ, ‖(orbitPoly d P A n - orbitPoly d Q B n).leadingCoeff‖ ≤ R)
    {k : ℕ} (hk : 1 ≤ k) : orbitPoly d P A k = orbitPoly d Q B k := by
  by_contra hn
  have ht := norm_pos_iff.mpr (leadingCoeff_ne_zero.mpr (sub_ne_zero.mpr hn))
  have hd : 1 < ‖(d : ℂ)‖ := by
    rw [Complex.norm_natCast]
    exact_mod_cast hp.one_lt
  obtain ⟨n, hs⟩ := pow_unbounded_of_one_lt
    (R / ‖(orbitPoly d P A k - orbitPoly d Q B k).leadingCoeff‖) hd
  have hb := h (k + n)
  rw [hp.leadingCoeff_difference_add hq he hk hn, norm_mul, norm_pow] at hb
  exact (div_lt_iff₀ ht).mp hs |>.not_ge <| hb

/-- Boundary inclusion for monic markings of the same degree
characterises equality of the defining polynomials. -/
theorem frontier_subset_iff (hp : HasMonicGrowth d P A) (hq : HasMonicGrowth d Q B)
    (he : A.natDegree = B.natDegree) :
    frontier (polynomialLocus d P A) ⊆ polynomialLocus d Q B ↔ P = Q ∧ A = B := by
  constructor
  · intro hs
    obtain ⟨R, hr⟩ := hp.exists_bound_difference hq hs
    exact hp.eq_of_first_two_eq hq he
      (hp.orbitPoly_eq_of_bounded_difference hq he hr le_rfl)
      (hp.orbitPoly_eq_of_bounded_difference hq he hr one_le_two)
  rintro ⟨rfl, rfl⟩
  exact hp.isCompact.isClosed.frontier_subset

/-- Boundedness loci of different polynomial data with monic
marks of equal degree are incomparable under inclusion. -/
theorem subset_iff (hp : HasMonicGrowth d P A) (hq : HasMonicGrowth d Q B)
    (he : A.natDegree = B.natDegree) :
    polynomialLocus d P A ⊆ polynomialLocus d Q B ↔ P = Q ∧ A = B := by
  refine ⟨fun hs ↦ (hp.frontier_subset_iff hq he).mp
    (hp.isCompact.isClosed.frontier_subset.trans hs), ?_⟩
  rintro ⟨rfl, rfl⟩
  exact Subset.rfl

end TopologyByExample.Unicritical.HasMonicGrowth
