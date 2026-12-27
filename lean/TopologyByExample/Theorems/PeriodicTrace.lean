/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCharacterSpectrum

/-!
# Finite-dimensional unitary representations of connected torsion groups

By David R. MacIver's trace argument in `CompactCharacterSpectrum`, a connected
family of unitary matrices containing the identity and some other matrix has
an eigenvalue of infinite order. The power computation below follows that in
his `CompactCharacterArc`, written by Codex (OpenAI's AI model) under his
direction. It rules out this eigenvalue for a periodic action.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Matrix

namespace TopologyByExample.HomeoGroups.PeriodicGroup

/-- Every continuous unitary representation of a connected torsion group
in finite dimension is trivial. -/
public theorem unitary_trivial {G : Type*} [Group G] [TopologicalSpace G] [PreconnectedSpace G]
    {n : Type*} [Fintype n] [DecidableEq n]
    (period : ∀ g : G, ∃ k : ℕ, 0 < k ∧ g ^ k = 1)
    (ρ : G →* unitaryGroup n ℂ) (hc : Continuous ρ) (g : G) : ρ g = 1 := by
  by_contra hg
  obtain ⟨x, -, w, v, hw, hv, he⟩ := CompactGroup.exists_infinite_eigenvalue ρ hc
    isPreconnected_univ (mem_univ 1) (mem_univ g) (map_one ρ) hg
  have hp (k : ℕ) : (ρ (x ^ k)).val *ᵥ v = ((w ^ k : Circle) : ℂ) • v := by
    induction k with
    | zero =>
      rw [pow_zero, map_one, pow_zero, UnitaryGroup.one_val, one_mulVec, Circle.coe_one, one_smul]
    | succ k ih =>
      rw [pow_succ', map_mul, UnitaryGroup.mul_val, ← mulVec_mulVec, ih, mulVec_smul, he,
        smul_smul, pow_succ, Circle.coe_mul]
  obtain ⟨k, hk, hx⟩ := period x
  apply hw
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨k, hk, Circle.ext ?_⟩
  apply smul_left_injective ℂ hv
  change ((w ^ k : Circle) : ℂ) • v = ((1 : Circle) : ℂ) • v
  rw [← hp, hx, map_one, UnitaryGroup.one_val, one_mulVec, Circle.coe_one, one_smul]

end TopologyByExample.HomeoGroups.PeriodicGroup
