/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicTelescope.Integral
public import TopologyByExample.Spaces.DyadicTelescope.Local

/-!
# Vanishing Euler characteristic of the telescope

Any two rational classes in degree five lift to the same sphere, so any
nonzero class spans. If all classes vanished, rational acyclicity and
torsion freeness would give integral acyclicity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.DyadicTelescope

open CWComplexes

private theorem positive : Nontrivial (SingularHomology ℚ Space 5) := by
  rcases subsingleton_or_nontrivial (SingularHomology ℚ Space 5) with h | h
  · have : RationallyAcyclicSpace Space := by
      refine ⟨pathConnected, fun d hd ↦ ?_⟩
      by_cases e : d = 5
      · exact e.symm ▸ h
      exact vanish ℚ d (by omega) e
    have := torsionFree
    have := rationallyAcyclic_torsionFreeHomology_acyclic (X := Space)
    exact (infinite acyclic_finitelyGeneratedHomology).elim
  exact h

private theorem rank_one : Nonempty (SingularHomology ℚ Space 5 ≃ₗ[ℚ] ℚ) := by
  have := positive
  obtain ⟨x, hx⟩ := exists_ne (0 : SingularHomology ℚ Space 5)
  let f := LinearMap.toSpanSingleton ℚ _ x
  refine ⟨(LinearEquiv.ofBijective f ⟨smul_left_injective ℚ hx, fun y ↦ ?_⟩).symm⟩
  obtain ⟨m, hm⟩ := lift ℚ 5 x
  obtain ⟨n, hn⟩ := lift ℚ 5 y
  obtain ⟨u, hu⟩ := hm (max m n) (le_max_left _ _)
  obtain ⟨v, hv⟩ := hn (max m n) (le_max_right _ _)
  have hne : u ≠ 0 := fun h ↦ hx (hu.symm.trans (h ▸ map_zero _))
  let e := singularHomologyEuclSphereTopEquiv ℚ 5 (by decide)
  obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_ne_zero' (K := ℚ) u hne).mp
    (e.finrank_eq.trans (Module.finrank_self ℚ)) v
  refine ⟨c, ?_⟩
  change c • x = y
  rw [← hu, ← hv, ← hc]
  exact ((singularHomologyMap ℚ (level (max m n)) 5).hom.map_smul c u).symm

/-- The only nonzero rational Betti numbers are one in degrees zero and five. -/
theorem euler : EulerCharacteristicZeroSpace Space := by
  have := pathConnected
  let e := pathConnectedSingularHomologyZeroEquiv ℚ (X := Space)
  obtain ⟨f⟩ := rank_one
  refine ⟨6, fun n hn ↦ vanish ℚ n (by omega) (by omega), fun n ↦ ?_, ?_⟩
  · by_cases h : n = 0
    · subst n
      exact Module.Finite.equiv e.symm
    by_cases h5 : n = 5
    · subst n
      exact Module.Finite.equiv f.symm
    have := vanish ℚ n h h5
    infer_instance
  · have hz (n : ℕ) (hn : n ≠ 0) (h5 : n ≠ 5) :
        Module.finrank ℚ (SingularHomology ℚ Space n) = 0 := by
      have := vanish ℚ n hn h5
      exact Module.finrank_zero_of_subsingleton
    rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
      Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_one,
      e.finrank_eq, f.finrank_eq, Module.finrank_self, hz 1 (by decide) (by decide),
      hz 2 (by decide) (by decide), hz 3 (by decide) (by decide), hz 4 (by decide) (by decide)]
    norm_num

end TopologyByExample.DyadicTelescope
