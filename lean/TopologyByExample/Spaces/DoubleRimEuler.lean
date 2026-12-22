/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRimComplex
public import TopologyByExample.Theorems.ProjectionEuler
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Homology and Euler characteristic of the double rim

Each rim contributes a single generator in degree three. Path connectedness
gives one generator in degree zero, so the Euler characteristic is negative one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.DoubleRim

open FinitePoset.HigmanAspherical CWComplexes

attribute [local instance] pathConnected

/-- The first integral homology group vanishes. -/
theorem trivialFirst : TrivialFirstHomologySpace Space :=
  ⟨(groups FreeRim.acyclic.vanish).2 1 le_rfl (by decide)⟩

/-- The only nonzero integral homology groups are free of ranks one and two. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace Space := by
  obtain ⟨⟨e⟩, hv⟩ := groups FreeRim.acyclic.vanish
  refine ⟨fun n x k hk hx ↦ ?_⟩
  by_cases hn : n = 0
  · subst n
    let e₀ := pathConnectedSingularHomologyZeroEquiv (X := Space) ℤ
    apply e₀.injective
    apply nsmul_right_injective hk
    simpa only [map_nsmul, map_zero, smul_zero] using congrArg e₀ hx
  by_cases ht : n = 3
  · subst n
    apply e.injective
    apply nsmul_right_injective hk
    simpa only [map_nsmul, map_zero, smul_zero] using congrArg e hx
  exact (hv n (by omega) ht).elim _ _

/-- The two rational Betti numbers in degrees zero and three contribute
with opposite signs. -/
theorem euler : IndependentProjection.HasEuler Space (-1) := by
  have := FreeRim.acyclic
  have hq : RationallyAcyclicSpace FreeRim.Model := acyclic_rationallyAcyclic
  obtain ⟨⟨e⟩, hv⟩ := groups hq.vanish
  let e₀ := pathConnectedSingularHomologyZeroEquiv (X := Space) ℚ
  refine ⟨4, fun n hn ↦ hv n (by omega) (by omega), ?_, ?_⟩
  · intro n
    by_cases hn : n = 0
    · subst n
      exact Module.Finite.equiv e₀.symm
    by_cases ht : n = 3
    · subst n
      exact Module.Finite.equiv e.symm
    have : Subsingleton (SingularHomology ℚ Space n) := hv n (by omega) ht
    exact ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩
  · have h₁ := hv 1 le_rfl (by decide)
    have h₂ := hv 2 (by decide) (by decide)
    norm_num [Finset.sum_range_succ, e₀.finrank_eq, e.finrank_eq, Module.finrank_prod,
      Module.finrank_self, Module.finrank_zero_of_subsingleton]

/-- A one-point space could not have nonzero third homology. -/
theorem nontrivial : Nontrivial Space := by
  by_contra hn
  have := not_nontrivial_iff_subsingleton.mp hn
  have : ContractibleSpace Space := nonempty_subsingleton_contractible
  have : Subsingleton (SingularHomology ℤ Space 3) :=
    contractible_singularHomology_subsingleton ℤ (by decide)
  obtain ⟨e⟩ := (groups FreeRim.acyclic.vanish).1
  exact zero_ne_one (e.toEquiv.symm.subsingleton.elim 0 1)

end TopologyByExample.DoubleRim
