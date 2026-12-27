/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.QuadraticGraphs
public import TopologyByExample.Theorems.ComplexDynamics.EscapeHomology
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.OpenHomotopyCountability
import TopologyByExample.Theorems.ComplexDynamics.QuadraticGraph
import TopologyByExample.Theorems.CurveGroups
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Countable groups and the first Betti number of the escaping pairs

The winding numbers and the countability argument for open sets match exactly.
Both integral and rational first homology have countably infinite rank.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal Function

namespace TopologyByExample

namespace QuadraticEscapePairs

/-- The fundamental group is countably infinite at each point. -/
theorem cardinal_fundamentalGroup (x : QuadraticEscapePairs) :
    #(FundamentalGroup QuadraticEscapePairs x) = ℵ₀ := by
  have : Countable (FundamentalGroup QuadraticEscapePairs x) :=
    OpenHomotopy.countable_fundamentalGroup isClosed_graph_filledJuliaSet.isOpen_compl x
  have : Infinite (FundamentalGroup QuadraticEscapePairs x) := by
    refine ⟨fun _ ↦ not_fg_fundamental_group_escape x ?_⟩
    exact Group.fg_iff_monoid_fg.mpr Monoid.fg_of_finite
  exact le_antisymm mk_le_aleph0 (aleph0_le_mk _)

/-- Countability also holds in all higher degrees. -/
theorem countable_homotopyGroup (x : QuadraticEscapePairs) (n : ℕ) :
    Countable (HomotopyGroup (Fin n) QuadraticEscapePairs x) :=
  OpenHomotopy.countable_homotopyGroup isClosed_graph_filledJuliaSet.isOpen_compl x _

/-- Infinitely many generators are needed. -/
theorem not_finitelyGeneratedFundamentalGroupSpace :
    ¬ FinitelyGeneratedFundamentalGroupSpace QuadraticEscapePairs := by
  obtain ⟨x⟩ := nonempty
  exact fun h ↦ not_fg_fundamental_group_escape x (h.out x)

/-- The upper and lower bounds on rank agree for every coefficient ring
for which the first homology is countable. -/
theorem rank_first_homology (R : Type) [CommRing R] [Nontrivial R]
    [Countable (SingularHomology R QuadraticEscapePairs 1)] :
    Module.rank R (SingularHomology R QuadraticEscapePairs 1) = ℵ₀ := by
  obtain ⟨u, _, h⟩ := split_first_homology_escape R
  refine le_antisymm ((rank_le_card _ _).trans mk_le_aleph0) ?_
  simpa only [rank_finsupp_self', mk_nat] using u.rank_le_of_injective h.injective

/-- First homology is countable by abelianisation. -/
theorem countable_first_homology : Countable (SingularHomology ℤ QuadraticEscapePairs 1) := by
  obtain ⟨x⟩ := nonempty
  have := pathConnectedSpace
  have := mk_le_aleph0_iff.mp (cardinal_fundamentalGroup x).le
  exact countable_firstHomology_of_countable_fundamentalGroup x

/-- The integral group has rank exactly aleph zero. -/
theorem rank_first_homology_int :
    Module.rank ℤ (SingularHomology ℤ QuadraticEscapePairs 1) = ℵ₀ := by
  have := countable_first_homology
  exact rank_first_homology ℤ

/-- The first Betti number is countably infinite. -/
theorem rank_first_homology_rat :
    Module.rank ℚ (SingularHomology ℚ QuadraticEscapePairs 1) = ℵ₀ := by
  have := countable_first_homology
  have := countable_rat_homology_of_integral (X := QuadraticEscapePairs) 0
  exact rank_first_homology ℚ

/-- Integral homology fails finite generation already in degree one. -/
theorem not_finitelyGeneratedHomologySpace :
    ¬ FinitelyGeneratedHomologySpace QuadraticEscapePairs :=
  fun h ↦ not_finite_first_homology_escape ℤ (h.fg 1)

/-- The ordinary finite Euler characteristic is undefined. -/
theorem not_eulerCharacteristicZeroSpace :
    ¬ EulerCharacteristicZeroSpace QuadraticEscapePairs := by
  rintro ⟨⟨_, -, h, -⟩⟩
  exact not_finite_first_homology_escape ℚ (h 1)

end QuadraticEscapePairs

end TopologyByExample
