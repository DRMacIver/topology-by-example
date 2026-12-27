/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpokedCircleGroups
public import TopologyByExample.Spaces.SpokedCircleHomology
import TopologyByExample.Theorems.RankOneHomology

/-!
# Algebraic properties of the spoked circle

Its fundamental group is infinite cyclic. Over any commutative coefficient
ring, the positive homology has one generator in degree one and vanishes
in all higher degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.SpokedCircle

/-- The fundamental groups are abelian. -/
theorem abelianFundamentalGroup : AbelianFundamentalGroupSpace Space := by
  refine ⟨fun x a b ↦ ?_⟩
  obtain ⟨e⟩ := fundamentalGroup x
  apply e.injective
  rw [map_mul, map_mul, mul_comm]

/-- The fundamental groups are finitely generated. -/
theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨e⟩ := fundamentalGroup x
  have : Group.FG (Multiplicative ℤ) := AddGroup.fg_iff_mul_fg.mp inferInstance
  exact Group.fg_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective

private theorem positive_homology (R : Type) [CommRing R] :
    RankOneHomology R Space {1} := by
  obtain ⟨-, h₁, hh⟩ := singularHomology R
  refine ⟨by simp, fun n hn ↦ ?_, fun n hn hne ↦ ?_⟩
  · obtain rfl := Finset.mem_singleton.mp hn
    exact h₁
  rw [Finset.mem_singleton] at hne
  exact hh n (by omega)

/-- All integral homology groups are torsion-free. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace Space := by
  let _ := pathConnected_space
  exact (positive_homology ℤ).torsionFree

/-- The total integral homology is finitely generated. -/
theorem finitelyGeneratedHomology : FinitelyGeneratedHomologySpace Space := by
  obtain ⟨⟨e₀⟩, ⟨e₁⟩, hh⟩ := singularHomology ℤ
  refine ⟨⟨2, hh⟩, fun n ↦ ?_⟩
  match n with
  | 0 => exact Module.Finite.equiv e₀.symm
  | 1 => exact Module.Finite.equiv e₁.symm
  | k + 2 =>
    have := hh (k + 2) (by omega)
    exact CWComplexes.module_finite_of_subsingleton

/-- The two nonzero Betti numbers cancel. -/
theorem eulerCharacteristicZero : EulerCharacteristicZeroSpace Space := by
  let _ := pathConnected_space
  exact (CWComplexes.HasEulerOver.zero_iff (positive_homology ℚ).euler).mpr (by simp)

end TopologyByExample.SpokedCircle
