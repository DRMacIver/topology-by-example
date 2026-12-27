/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnicriticalDegrees
public import TopologyByExample.Theorems.UnicriticalEscape
public import TopologyByExample.Theorems.PlaneTopology.PolynomialEscapeBounds
import Mathlib.Topology.Algebra.Polynomial

/-!
# Compact parameter sets with polynomial markings

Let both the constant term and the initial point vary polynomially.
If the first power of the initial polynomial dominates the constant
term, testing the escape radius after the first iterate gives a
compact decreasing presentation of the boundedness locus.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Polynomial Function Metric

namespace TopologyByExample.Unicritical

/-- The set of points at which evaluating the two polynomials
gives a parameter and a starting point for a bounded orbit. -/
def polynomialLocus (d : ℕ) (P A : ℂ[X]) : Set ℂ :=
  {z | A.eval z ∈ boundedOrbitSet (fun w ↦ w ^ d + P.eval z)}

/-- The finite test starting at the first iterate. -/
def polynomialLevel (d : ℕ) (P A : ℂ[X]) (n : ℕ) : Set ℂ :=
  {z | ‖(orbitPoly d P A (n + 1)).eval z‖ ≤ max 2 ‖P.eval z‖}

variable {d : ℕ} {P A : ℂ[X]} {z : ℂ}

/-- The escape test in terms of the orbit polynomials. -/
theorem mem_polynomialLocus_iff (hd : 1 < d) :
    z ∈ polynomialLocus d P A ↔
      ∀ n, ‖(orbitPoly d P A n).eval z‖ ≤ max 2 ‖P.eval z‖ := by
  simp only [polynomialLocus, mem_ofPred_eq, mem_boundedOrbitSet_iff hd, eval_orbitPoly]

/-- The closed tests decrease with time. -/
theorem polynomialLevel_succ_subset (hd : 1 < d) (P A : ℂ[X]) (n : ℕ) :
    polynomialLevel d P A (n + 1) ⊆ polynomialLevel d P A n := by
  intro z hz
  change ‖(orbitPoly d P A (n + 1 + 1)).eval z‖ ≤ _ at hz
  rw [orbitPoly, eval_add, eval_pow] at hz
  exact le_of_norm_pow_add_le hd le_rfl hz

/-- The boundedness locus is the intersection of all positive-time
tests, since dropping the initial point does not affect boundedness. -/
theorem iInter_polynomialLevel (hd : 1 < d) (P A : ℂ[X]) :
    ⋂ n, polynomialLevel d P A n = polynomialLocus d P A := by
  ext z
  rw [mem_iInter, mem_polynomialLocus_iff hd]
  refine ⟨fun h n ↦ ?_, fun h n ↦ h (n + 1)⟩
  have ht : ‖(orbitPoly d P A (n + 1)).eval z‖ ≤ max 2 ‖P.eval z‖ := h n
  rw [orbitPoly, eval_add, eval_pow] at ht
  exact le_of_norm_pow_add_le hd le_rfl ht

namespace HasMonicGrowth

/-- Every positive-time test cuts out a compact subset of the plane. -/
theorem isCompact_level (h : HasMonicGrowth d P A) (n : ℕ) :
    IsCompact (polynomialLevel d P A n) := isCompact_setOf_norm_eval_le_max (h.lt_degree_succ n) 2

/-- The parameter locus for a marking with monic growth is compact. -/
theorem isCompact (h : HasMonicGrowth d P A) : IsCompact (polynomialLocus d P A) := by
  rw [← iInter_polynomialLevel h.one_lt]
  exact (h.isCompact_level 0).of_isClosed_subset
    (isClosed_iInter fun n ↦ (h.isCompact_level n).isClosed) (iInter_subset _ 0)

/-- All iterates admit a common bound on the entire parameter locus. -/
theorem exists_uniform_bound (h : HasMonicGrowth d P A) :
    ∃ R : ℝ, ∀ z ∈ polynomialLocus d P A, ∀ n, ‖(orbitPoly d P A n).eval z‖ ≤ R := by
  obtain ⟨R, hr⟩ := isBounded_iff_forall_norm_le.mp (h.isCompact.image P.continuous).isBounded
  refine ⟨max 2 R, fun z hz n ↦ ?_⟩
  exact ((mem_polynomialLocus_iff h.one_lt).mp hz n).trans
    (max_le_max le_rfl (hr _ (mem_image_of_mem _ hz)))

end HasMonicGrowth

end TopologyByExample.Unicritical
