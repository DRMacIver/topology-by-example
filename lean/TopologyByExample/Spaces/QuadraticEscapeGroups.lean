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
import TopologyByExample.Theorems.CountableHomology
public import TopologyByExample.Theorems.ComplexDynamics.EscapeTori
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Countable groups and two Betti numbers of the escaping pairs

The winding numbers and the countability argument for open sets match exactly.
Both first and second homology have countably infinite rank for every countable
nonzero commutative coefficient ring.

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

/-- All degrees are countable with countable coefficients. -/
theorem countable_homology (R : Type) [CommRing R] [Countable R] (n : ℕ) :
    Countable (SingularHomology R QuadraticEscapePairs n) :=
  countable_singularHomology_of_isOpen R isClosed_graph_filledJuliaSet.isOpen_compl n

/-- Countability in degree one. -/
theorem countable_first_homology : Countable (SingularHomology ℤ QuadraticEscapePairs 1) :=
  countable_homology ℤ 1

/-- Sharp rank bounds from the independent circles and tori. -/
theorem rank_homology (R : Type) [CommRing R] [Nontrivial R] [Countable R] {n : ℕ}
    (hn : n = 1 ∨ n = 2) : Module.rank R (SingularHomology R QuadraticEscapePairs n) = ℵ₀ := by
  have hs : ∃ u : (ℕ →₀ R) →ₗ[R] SingularHomology R QuadraticEscapePairs n,
      ∃ v : SingularHomology R QuadraticEscapePairs n →ₗ[R] (ℕ →₀ R), LeftInverse v u := by
    rcases hn with rfl | rfl
    · exact split_first_homology_escape R
    exact split_second_homology_escape R
  obtain ⟨u, _, h⟩ := hs
  have := countable_homology R n
  refine le_antisymm ((rank_le_card _ _).trans mk_le_aleph0) ?_
  simpa only [rank_finsupp_self', mk_nat] using u.rank_le_of_injective h.injective

/-- Winding detects the exact rank of first homology. -/
theorem rank_first_homology (R : Type) [CommRing R] [Nontrivial R] [Countable R] :
    Module.rank R (SingularHomology R QuadraticEscapePairs 1) = ℵ₀ :=
  rank_homology R (Or.inl rfl)

/-- The integral group has rank exactly aleph zero. -/
theorem rank_first_homology_int :
    Module.rank ℤ (SingularHomology ℤ QuadraticEscapePairs 1) = ℵ₀ :=
  rank_first_homology ℤ

/-- The first Betti number is countably infinite. -/
theorem rank_first_homology_rat :
    Module.rank ℚ (SingularHomology ℚ QuadraticEscapePairs 1) = ℵ₀ :=
  rank_first_homology ℚ

/-- The second Betti number is countably infinite too. -/
theorem rank_second_homology_rat :
    Module.rank ℚ (SingularHomology ℚ QuadraticEscapePairs 2) = ℵ₀ :=
  rank_homology ℚ (Or.inr rfl)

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
