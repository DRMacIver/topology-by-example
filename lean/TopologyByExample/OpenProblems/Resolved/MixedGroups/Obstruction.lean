/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Supply
import TopologyByExample.Theorems.DispersionFedorchukMainClosures
import TopologyByExample.OpenProblems.Resolved.QagtPartQ3

/-!
# Obstructions from torsion

A countably compact Hausdorff abelian torsion group has bounded exponent.
Also a countably compact Hausdorff group cannot have a countably infinite
closed subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology Multiplicative

namespace TopologyByExample.OpenProblems.Resolved.MixedGroups

variable {G : Type} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [CountablyCompactSpace G]

theorem bounded_exponent (h : ∀ x : G, ∃ n : ℕ, 0 < n ∧ x ^ n = 1) :
    ∃ m : ℕ, 0 < m ∧ ∀ x : G, x ^ m = 1 := by
  let P (n : ℕ) := {x : G | x ^ (n + 1) = 1}
  have hc (n : ℕ) : IsClosed (P n) :=
    isClosed_eq (continuous_id.pow _) continuous_const
  have he : ⋃ n, P n = Set.univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨_ | n, hn, hx⟩ := h x
    · omega
    · exact mem_iUnion.mpr ⟨n, hx⟩
  have : BaireSpace G := DispersionFedorchukMainClosures.baireSpace_of_countablyCompact_regular
  obtain ⟨n, y, hy⟩ := nonempty_interior_of_iUnion_of_closed hc he
  have hy' : y ^ (n + 1) = 1 := interior_subset hy
  by_contra! hn
  choose s hs using fun i ↦ hn (Nat.factorial i) (Nat.factorial_pos _)
  obtain ⟨x, _, hx⟩ := isClosed_univ.isCountablyCompact.seq_clusterPt s (by simp)
  obtain ⟨m, hm, hxm⟩ := h x
  let F (z : G) := y * (x⁻¹ * z)
  have hF : F ⁻¹' P n ∈ 𝓝 x := by
    have hv : Continuous F := continuous_const.mul (continuous_const.mul continuous_id)
    exact hv.continuousAt (by simpa [F] using mem_interior_iff_mem_nhds.mp hy)
  obtain ⟨i, hi, hsi⟩ := frequently_atTop.mp (mapClusterPt_iff_frequently.mp hx _ hF)
    ((n + 1) * m)
  change (y * (x⁻¹ * s i)) ^ (n + 1) = 1 at hsi
  rw [mul_pow, hy', one_mul] at hsi
  have hpow : s i ^ ((n + 1) * m) = 1 := by
    have he : s i = x * (x⁻¹ * s i) := (mul_inv_cancel_left _ _).symm
    rw [he, mul_pow, pow_mul (x⁻¹ * s i), hsi, one_pow, mul_one, mul_comm, pow_mul, hxm, one_pow]
  obtain ⟨k, hk⟩ := Nat.dvd_factorial (by positivity) hi
  exact hs i (by rw [hk, pow_mul, hpow, one_pow])

theorem finite_closed_of_countable (H : Subgroup G) (hc : Countable H)
    (hclosed : IsClosed (H : Set G)) : Finite H := by
  have : CountablyCompactSpace H := isCountablyCompact_iff_countablyCompactSpace.mp
    hclosed.isCountablyCompact
  have : CompactSpace H := LindelofSpace.compactSpace
  exact Solutions.TbeOp0466.finite_of_countable H


end TopologyByExample.OpenProblems.Resolved.MixedGroups
