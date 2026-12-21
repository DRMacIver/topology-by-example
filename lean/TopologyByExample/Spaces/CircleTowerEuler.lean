/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CircleTowerHomology

/-!
# Rational homology of the homogeneous circle tower

Any two classes in degree one lift to the same circle. If the group were
zero, torsion freeness would give integral acyclicity, contradicting the
strict growth of the images from the individual circles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CircleTower

open CWComplexes

private theorem positive : Nontrivial (SingularHomology ℚ Space 1) := by
  rcases subsingleton_or_nontrivial (SingularHomology ℚ Space 1) with h | h
  · have : RationallyAcyclicSpace Space := by
      refine ⟨pathConnected, fun d hd ↦ ?_⟩
      by_cases e : d = 1
      · exact e.symm ▸ h
      exact vanish ℚ d (by omega)
    have := torsionFree
    have := rationallyAcyclic_torsionFreeHomology_acyclic (X := Space)
    exact (infinite acyclic_finitelyGeneratedHomology).elim
  exact h

private theorem rank_one : Nonempty (SingularHomology ℚ Space 1 ≃ₗ[ℚ] ℚ) := by
  have := positive
  obtain ⟨x, hx⟩ := exists_ne (0 : SingularHomology ℚ Space 1)
  let f := LinearMap.toSpanSingleton ℚ _ x
  refine ⟨(LinearEquiv.ofBijective f ⟨smul_left_injective ℚ hx, fun y ↦ ?_⟩).symm⟩
  obtain ⟨m, hm⟩ := lift ℚ 1 x
  obtain ⟨n, hn⟩ := lift ℚ 1 y
  obtain ⟨u, hu⟩ := hm (max m n) (le_max_left _ _)
  obtain ⟨v, hv⟩ := hn (max m n) (le_max_right _ _)
  have hne : u ≠ 0 := fun h ↦ hx (hu.symm.trans (h ▸ map_zero _))
  let e := (singularHomologyCircleEquiv ℚ).2.1
  obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_ne_zero' (K := ℚ) u hne).mp
    (e.finrank_eq.trans (Module.finrank_self ℚ)) v
  refine ⟨c, ?_⟩
  change c • x = y
  rw [← hu, ← hv, ← hc]
  exact ((singularHomologyMap ℚ (level ((max m n : ℕ) : ℤ)) 1).hom.map_smul c u).symm

/-- The two nonzero rational Betti numbers are one in degrees zero and one. -/
theorem euler : EulerCharacteristicZeroSpace Space := by
  have := pathConnected
  let e := pathConnectedSingularHomologyZeroEquiv ℚ (X := Space)
  obtain ⟨f⟩ := rank_one
  refine ⟨2, vanish ℚ, fun n ↦ ?_, ?_⟩
  · by_cases h : n = 0
    · subst n
      exact Module.Finite.equiv e.symm
    by_cases h1 : n = 1
    · subst n
      exact Module.Finite.equiv f.symm
    have := vanish ℚ n (by omega)
    infer_instance
  · rw [Finset.sum_range_succ, Finset.sum_range_one, e.finrank_eq, f.finrank_eq,
      Module.finrank_self]
    norm_num

end TopologyByExample.CircleTower
