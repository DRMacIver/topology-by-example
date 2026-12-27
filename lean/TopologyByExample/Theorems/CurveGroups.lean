/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CircleHomologyCodes
public import TopologyByExample.Theorems.LocalArgumentCurves
import TopologyByExample.Theorems.PeanoRecognitionLocal
import TopologyByExample.Theorems.SingularHomologyHurewicz
import all TopologyByExample.Theorems.HomologyLocalization
import Mathlib.RingTheory.Localization.Module

/-!
# A countability dichotomy for locally path connected curves

On a compact, path connected and locally path connected Hausdorff
space of covering dimension at most one with a countable neighbourhood
basis at each point, countability of any one of the fundamental group,
first integral homology and first rational homology is equivalent to
semilocal simple connectivity. In this case the fundamental group is
finitely generated. Otherwise all three groups contain at least as many
elements as the set of binary sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function TopologicalSpace

namespace TopologyByExample

open CWComplexes

/-- Localising a countable module at a countable submonoid leaves it countable. -/
theorem countable_of_localizedModule {R M N : Type*} [CommSemiring R]
    [AddCommMonoid M] [Module R M] [AddCommMonoid N] [Module R N]
    (S : Submonoid R) (f : M →ₗ[R] N) [IsLocalizedModule S f]
    [Countable M] [Countable S] : Countable N := by
  choose g hg using IsLocalizedModule.surj S f
  have hi : Injective g := by
    intro a b hab
    apply IsLocalizedModule.smul_injective f (g a).2
    exact (hg a).trans (by rw [hab]; exact (hg b).symm)
  exact hi.countable

variable {X : Type*} [TopologicalSpace X]

/-- Countable integral homology gives countable rational homology in the same
positive degree. -/
theorem countable_rat_homology_of_integral (n : ℕ)
    [Countable (SingularHomology ℤ X (n + 1))] : Countable (SingularHomology ℚ X (n + 1)) := by
  have := (singularHomologySuccEquivConcrete ℤ X n).surjective.countable
  have := localization X n
  have := countable_of_localizedModule (Submonoid.pos ℤ) (castHomology X n)
  exact (singularHomologySuccEquivConcrete ℚ X n).injective.countable

/-- The abelianisation of a countable fundamental group is countable. -/
theorem countable_firstHomology_of_countable_fundamentalGroup [PathConnectedSpace X] (x : X)
    [Countable (FundamentalGroup X x)] : Countable (SingularHomology ℤ X 1) := by
  have := (Group.Abelianization.surjective_of (FundamentalGroup X x)).countable
  exact (Multiplicative.toAdd.surjective.comp (hurewiczH1 x).surjective).countable

variable [LocallyPathConnectedSpace X] [T2Space X] [DimAtMostOneSpace X]

/-- On compact locally path connected curves finite generation and semilocal
simple connectivity are equivalent, without any global connectedness assumption. -/
theorem semiSimple_iff_fg_of_curve [FirstCountableTopology X] [CompactSpace X] :
    LocalHomotopy.SemiSimple X ↔ FinitelyGeneratedFundamentalGroupSpace X :=
  ⟨PolishSpaces.fg_of_compact_semiSimple,
    fun h ↦ (hasLocalArguments_of_fg_fundamentalGroup h).semiSimple⟩

variable [FirstCountableTopology X] [PathConnectedSpace X]

/-- Countable rational first homology suffices for semilocal simple connectivity
even when the curve is noncompact. -/
theorem semiSimple_of_countable_rat_firstHomology [NormalSpace X]
    (h : Countable (SingularHomology ℚ X 1)) : LocalHomotopy.SemiSimple X := by
  apply HasLocalArguments.semiSimple
  by_contra hn
  exact (uncountable_rat_firstHomology_of_not_hasLocalArguments hn).not_countable h

variable [CompactSpace X]

/-- Countability of a single fundamental group characterises semilocal simple
connectivity for compact locally path connected curves. -/
theorem semiSimple_iff_countable_fundamentalGroup_of_curve (x : X) :
    LocalHomotopy.SemiSimple X ↔ Countable (FundamentalGroup X x) :=
  ⟨fun h ↦ (PolishSpaces.fg_of_compact_semiSimple h).countable x, fun h ↦
    semiSimple_of_countable_rat_firstHomology (by
      have := countable_firstHomology_of_countable_fundamentalGroup x
      exact countable_rat_homology_of_integral 0)⟩

/-- Countable integral first homology is an equivalent criterion. -/
theorem semiSimple_iff_countable_firstHomology_of_curve :
    LocalHomotopy.SemiSimple X ↔ Countable (SingularHomology ℤ X 1) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  constructor
  · intro h
    have := (semiSimple_iff_countable_fundamentalGroup_of_curve x).mp h
    exact countable_firstHomology_of_countable_fundamentalGroup x
  · intro h
    exact semiSimple_of_countable_rat_firstHomology (countable_rat_homology_of_integral 0)

/-- Countable rational first homology is an equivalent criterion. -/
theorem semiSimple_iff_countable_rat_firstHomology_of_curve :
    LocalHomotopy.SemiSimple X ↔ Countable (SingularHomology ℚ X 1) := by
  refine ⟨fun h ↦ ?_, semiSimple_of_countable_rat_firstHomology⟩
  have := semiSimple_iff_countable_firstHomology_of_curve.mp h
  exact countable_rat_homology_of_integral 0

end TopologyByExample
