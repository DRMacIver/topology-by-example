/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.CWManifoldBase

/-!
# Detecting simple connectivity from rational acyclicity

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

namespace TopologyByExample

/-- For torsion-free abelian fundamental groups, rational acyclicity gives simple connectivity. -/
theorem simplyConnected_of_rationallyAcyclic_of_abelian_of_torsionFree
    {X : Type*} [TopologicalSpace X] [hr : RationallyAcyclicSpace X]
    [AbelianFundamentalGroupSpace X] [ht : TorsionFreeFundamentalGroupSpace X] :
    SimplyConnectedSpace X := by
  have := hr.pathConnected
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  let e := (CWComplexes.abelianFundamentalGroupMulEquivH1 x).symm
  have hz (a : SingularHomology ℤ X 1) : a = 0 := by
    obtain ⟨k, hk, ha⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp
      (CWComplexes.rationallyAcyclic_homology_torsion 0 a)
    have hpow : (Multiplicative.ofAdd a) ^ k = 1 := ha
    apply Multiplicative.ofAdd.injective
    apply e.injective
    change e (Multiplicative.ofAdd a) = e 1
    rw [map_one]
    exact ht.out x _ k hk.ne' (by rw [← map_pow, hpow, map_one])
  have : TrivialFirstHomologySpace X := ⟨⟨fun a b ↦ (hz a).trans (hz b).symm⟩⟩
  exact pathConnected_abelianFundamentalGroup_trivialFirstHomology_simplyConnected

end TopologyByExample
