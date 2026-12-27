/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticAccumulation
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
import Mathlib.Topology.Algebra.Module.Cardinality
import MLC.CriticalPolynomials

/-!
# Critical coincidences and multipliers

All coincidences between distinct times in the critical orbit
together give just a countable set of parameters. The two-point
difference quotient used for contraction evaluates to the derivative
on the diagonal and varies holomorphically along moving points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

/-- Parameters with an attracting periodic orbit of any positive period. -/
def quadraticAttractors : Set ℂ := {c | MLC.HasAttractingCycle c}

/-- Parameters where the critical orbit has a repeated point form
a countable set. -/
theorem countable_not_injective_quadraticOrbit :
    {c : ℂ | ¬ Injective (fun n : ℕ ↦ (quadraticMap c)^[n] 0)}.Countable := by
  let F := fun (p : ℕ × ℕ) ↦
    {c : ℂ | (quadraticMap c)^[p.1 + p.2.succ] 0 = (quadraticMap c)^[p.1] 0}
  have h : ∀ p, (F p).Countable := fun _ ↦
    (MLC.critical_coincidences_finite (Nat.lt_add_of_pos_right (Nat.succ_pos _))).countable
  refine (countable_iUnion h).mono ?_
  intro c hc
  have aux {l m : ℕ} (hl : l < m) (he : (quadraticMap c)^[l] 0 = (quadraticMap c)^[m] 0) :
      c ∈ ⋃ p, F p := by
    refine mem_iUnion.mpr ⟨(l, m - l - 1), ?_⟩
    change (quadraticMap c)^[l + (m - l - 1).succ] 0 = (quadraticMap c)^[l] 0
    rw [show l + (m - l - 1).succ = m by omega]
    exact he.symm
  by_contra hn
  apply hc
  intro i j hij
  exact le_antisymm (le_of_not_gt fun hgt ↦ hn (aux hgt hij.symm))
    (le_of_not_gt fun hgt ↦ hn (aux hgt hij))

/-- The marked orbit has pairwise distinct points on a dense parameter set. -/
theorem dense_injective_quadraticOrbit :
    Dense {c : ℂ | Injective (fun n : ℕ ↦ (quadraticMap c)^[n] 0)} := by
  simpa only [compl_ofPred, not_not] using countable_not_injective_quadraticOrbit.dense_compl ℝ

/-- Every centre has an attracting cycle with zero multiplier. -/
theorem quadraticCentres_subset_quadraticAttractors : quadraticCentres ⊆ quadraticAttractors := by
  rintro c ⟨p, hp, h⟩
  refine ⟨p, hp, 0, h, ?_⟩
  rw [(hasDerivAt_quadraticSlope c 0 p).deriv, quadraticSlope_zero c hp, norm_zero]
  exact zero_lt_one

end TopologyByExample
