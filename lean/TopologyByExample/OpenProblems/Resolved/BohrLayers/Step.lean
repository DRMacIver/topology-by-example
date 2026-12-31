/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Choice
public import Mathlib.Data.Nat.Prime.Int

/-!
# Stability under coefficients prime to p

A representative chosen at maximal height controls every nonzero
multiple in the quotient of order p. Reducing by Bézout's identity
gives the bound needed when extending a graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D : Type} [AddCommGroup D] {p k : ℕ} {A : AddSubgroup D} {x : D}

theorem Choice.coefficient (h : Choice A p k x) (hp : p.Prime)
    {a : D} (ha : a ∈ A) {n : ℤ} (hn : ¬ (p : ℤ) ∣ n) :
    a + n • x ≠ 0 ∧ ∀ i, a + n • x ∈ multiplesOf D (p ^ i) → i ≤ k := by
  have hcop := (Nat.prime_iff_prime_int.mp hp).irreducible.coprime_iff_not_dvd.mpr hn
  obtain ⟨u, v, huv⟩ := hcop
  let a' := v • a - u • (p • x)
  have ha' : a' ∈ A := A.sub_mem (A.zsmul_mem ha v) (A.zsmul_mem h.times u)
  have hv : v • (a + n • x) = a' + x := by
    have he : v * n = 1 - u * p := eq_sub_of_add_eq' huv
    rw [smul_add, ← mul_smul, he, sub_smul, one_smul, mul_smul, natCast_zsmul]
    unfold a'
    abel
  refine ⟨fun he ↦ h.outside ?_, fun i hi ↦ h.maximal a' ha' i ?_⟩
  · rw [he, smul_zero] at hv
    rw [eq_neg_of_add_eq_zero_right hv.symm]
    exact A.neg_mem ha'
  rw [← hv]
  exact (multiplesOf D _).zsmul_mem hi v

end TopologyByExample.OpenProblems.Resolved.BohrLayers
