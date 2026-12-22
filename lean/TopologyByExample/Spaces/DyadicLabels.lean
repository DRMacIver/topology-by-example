/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicEuler
import TopologyByExample.Theorems.AsphericalComparison
import TopologyByExample.Theorems.HomologyLocalization
import TopologyByExample.Theorems.TinyBundle071

/-!
# Aspherical models of the dyadic double group

Comparison of the marked resolutions gives the same integral homology.
Localisation gives the same comparison over the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.DyadicLabels

open CWComplexes IndependentProjection

/-- Fix a basepoint on the common copy in the double. -/
noncomputable def point : DyadicDouble.Space := OpenDouble.bridge DyadicDouble.f DyadicDouble.y

/-- Labels in the group of the dyadic double. -/
abbrev G := FundamentalGroup DyadicDouble.Space point

theorem countable : Countable G := by
  obtain ⟨S, hS, hf⟩ := Group.fg_iff.mp
    (DyadicDouble.finitelyGeneratedFundamentalGroup.out point)
  have h := SatD.countable_closure_subgroup hf.countable
  rw [hS, Subgroup.coe_top] at h
  exact Set.countable_univ_iff.mp h

variable {Y : Type} [TopologicalSpace Y]
  (h : ∀ z : Y, Nonempty (G ≃* FundamentalGroup Y z))

include h

theorem fg : FinitelyGeneratedFundamentalGroupSpace Y := by
  have := DyadicDouble.finitelyGeneratedFundamentalGroup.out point
  refine ⟨fun z ↦ ?_⟩
  obtain ⟨e⟩ := h z
  exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

theorem torsionFree : TorsionFreeFundamentalGroupSpace Y := by
  refine ⟨fun z g n hn hg ↦ ?_⟩
  obtain ⟨e⟩ := h z
  apply e.symm.injective
  refine Eq.trans ?_ (map_one e.symm).symm
  exact DyadicDouble.torsionFreeFundamentalGroup.out _ _ _ hn
    (by exact (map_pow e.symm g n).symm.trans ((congrArg e.symm hg).trans (map_one _)))

variable [PathConnectedSpace Y] [AsphericalSpace Y]

private theorem integral (n : ℕ) :
    Nonempty (SingularHomology ℤ Y n ≃ₗ[ℤ] SingularHomology ℤ DyadicDouble.Space n) := by
  have := DyadicDouble.pathConnected
  have := DyadicDouble.aspherical
  obtain ⟨z⟩ := (inferInstance : Nonempty Y)
  exact Copies.asphericalComparison z point (h z).some.symm n

theorem trivialFirst : TrivialFirstHomologySpace Y := by
  have := DyadicDouble.trivialFirst.out
  exact ⟨(integral h 1).some.injective.subsingleton⟩

theorem torsionFreeHomology : TorsionFreeHomologySpace Y := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  obtain ⟨e⟩ := integral h n
  apply e.injective
  rw [map_zero]
  exact DyadicDouble.torsionFreeHomology.out _ _ k hk (by rw [← map_nsmul, hx, map_zero])

theorem infinite : ¬ FinitelyGeneratedHomologySpace Y := by
  intro hf
  obtain ⟨N, hN⟩ := hf.bounded
  refine DyadicDouble.infinite ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hN n hn
    exact (integral h n).some.symm.injective.subsingleton
  · have := hf.fg n
    exact Module.Finite.equiv (integral h n).some

private theorem rational (n : ℕ) :
    Nonempty (SingularHomology ℚ Y n ≃ₗ[ℚ] SingularHomology ℚ DyadicDouble.Space n) := by
  have := DyadicDouble.pathConnected
  cases n with
  | zero =>
    exact ⟨(pathConnectedSingularHomologyZeroEquiv ℚ).trans
      (pathConnectedSingularHomologyZeroEquiv ℚ).symm⟩
  | succ n => exact ⟨rationalHomologyEquivOfIntegral n (integral h (n + 1)).some⟩

theorem euler : IndependentProjection.HasEuler Y 2 := by
  obtain ⟨N, hv, hf, he⟩ := DyadicDouble.euler
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hv n hn
    exact (rational h n).some.injective.subsingleton
  · have := hf n
    exact Module.Finite.equiv (rational h n).some.symm
  · rw [← he]
    exact Finset.sum_congr rfl fun n _ ↦ by rw [(rational h n).some.finrank_eq]

theorem finiteRational : FiniteRationalHomology Y :=
  exists_hasEuler_iff.mp ⟨2, euler h⟩

end TopologyByExample.DyadicLabels
