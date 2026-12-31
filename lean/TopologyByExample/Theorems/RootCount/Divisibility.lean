/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RootCount.Orbit
public import Mathlib.LinearAlgebra.Trace

/-!
# The rank of an irreducible root system divides the number of roots

The reflection-invariant endomorphism has trace the number of roots. Its
scalar is integral, as can be seen on any simple root.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RootCount

open Finset RootPairing Module

variable {ι K M N : Type*} [Field K] [CharZero K] [AddCommGroup M] [Module K M]
  [AddCommGroup N] [Module K N] {P : RootPairing ι K M N}

variable [P.IsRootSystem] (b : P.Base)

theorem coord_integral (i : b.support) (j : ι) :
    ∃ n : ℤ, b.toWeightBasis.coord i (P.root j) = algebraMap ℤ K n := by
  obtain ⟨f, _, _, hf⟩ := b.exists_root_eq_sum_int j
  refine ⟨f i, ?_⟩
  rw [hf, map_sum, sum_eq_single_of_mem i.val i.property]
  · simp [Basis.coord_apply, map_zsmul]
  · intro k hk hne
    let l : b.support := ⟨k, hk⟩
    change b.toWeightBasis.coord i (f k • P.root l) = 0
    have hli : l ≠ i := fun e ↦ hne (congrArg Subtype.val e)
    simp [map_zsmul, Basis.coord_apply, hli]

variable [Fintype ι]

theorem scalar_integral [P.IsCrystallographic] (i : b.support) {c : K}
    (h : half b = c • LinearMap.id) : ∃ n : ℤ, c = algebraMap ℤ K n := by
  classical
  choose f hf using coord_integral b i
  refine ⟨∑ j ∈ univ.filter b.IsPos, P.pairingIn ℤ i j * f j, ?_⟩
  calc c = b.toWeightBasis.coord i (half b (P.root i)) := by
              rw [h, LinearMap.smul_apply, LinearMap.id_apply, map_smul]
              simp [Basis.coord_apply]
       _ = _ := by
              simp only [half, term, LinearMap.sum_apply, map_sum, LinearMap.smulRight_apply,
                map_smul, root_coroot'_eq_pairing, hf, smul_eq_mul, map_mul, algebraMap_pairingIn]

variable [FiniteDimensional K M]

omit [P.IsRootSystem] in
theorem trace_half : LinearMap.trace K M (half b) = Fintype.card ι := by
  apply mul_left_cancel₀ (two_ne_zero : (2 : K) ≠ 0)
  rw [two_mul, ← map_add, double_half, map_sum]
  simp only [term, LinearMap.trace_smulRight, root_coroot'_eq_pairing, pairing_same,
    sum_const, card_univ, nsmul_eq_mul, mul_comm]

include b

omit [P.IsRootSystem] in
theorem even : Even (Fintype.card ι) := by
  classical
  refine ⟨(univ.filter b.IsPos).card, ?_⟩
  apply Nat.cast_injective (R := K)
  rw [← trace_half b]
  simp only [half, map_sum, term, LinearMap.trace_smulRight, root_coroot'_eq_pairing,
    pairing_same, sum_const, nsmul_eq_mul, Nat.cast_add, mul_two]

/-- Integrality of the ratio of the number of roots to the rank. -/
theorem divides [P.IsCrystallographic] [P.IsIrreducible] : finrank K M ∣ Fintype.card ι := by
  have := IsIrreducible.nontrivial P
  have hr : 0 < finrank K M := finrank_pos
  rw [finrank_eq_card_basis b.toWeightBasis] at hr
  obtain ⟨i⟩ := Fintype.card_pos_iff.mp hr
  obtain ⟨c, hc⟩ := scalar b i
  obtain ⟨n, rfl⟩ := scalar_integral b i hc
  apply Int.natCast_dvd_natCast.mp
  refine ⟨n, ?_⟩
  apply FaithfulSMul.algebraMap_injective ℤ K
  rw [map_mul, map_natCast, map_natCast, ← trace_half b, hc, map_smul, LinearMap.trace_id,
    smul_eq_mul, mul_comm]

end TopologyByExample.RootCount
