/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftClassifying
public import TopologyByExample.Theorems.LabelCovers
public import TopologyByExample.Theorems.LabelQuotient

/-!
# Finite labellings by the shift group

Nonempty finite partial sequences modulo left translation give a countable
metacompact classifying space for the shift extension. Its fundamental group
contains an involution, while its homology agrees with that of a circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

namespace FiniteLabels

variable {L : Type*}

/-- For a countable alphabet, a labelling is specified by one of countably many
finite lists of optional entries. -/
theorem total_countable [Countable L] : Countable (Total L) := by
  let T (N : ℕ) : Set (PartialLabels.Total L) := {x | ∀ n ≥ N, x.val n = none}
  suffices h : (⋃ N, T N).Countable by
    change {x : PartialLabels.Total L | {n | x.val n ≠ none}.Finite}.Countable
    refine h.mono fun x hx ↦ ?_
    obtain ⟨b, hb⟩ := (show {n | x.val n ≠ none}.Finite from hx).bddAbove
    refine mem_iUnion.mpr ⟨b + 1, fun n hn ↦ ?_⟩
    by_contra hne
    exact (Nat.not_le_of_lt hn) (hb hne)
  refine countable_iUnion fun N ↦ ?_
  let f (x : PartialLabels.Total L) (i : Fin N) := x.val i
  refine (mapsTo_univ f _).countable_of_injOn ?_ countable_univ
  intro x hx y hy he
  refine PartialLabels.Total.ext (funext fun n ↦ ?_)
  rcases lt_or_ge n N with hn | hn
  · exact congrFun he ⟨n, hn⟩
  · exact (hx n hn).trans (hy n hn).symm

/-- The orbits of finite labellings by a countable group are countable in number. -/
theorem countable [Group L] [Countable L] : Countable (Space L) := by
  have : Countable (Total L) := total_countable
  exact quotient_covering.surjective.countable

end FiniteLabels

namespace FiniteShiftLabels

open Copies Copies.Gates FiniteLabels

/-- Nonempty finite partial sequences of shift group elements, modulo left translation. -/
abbrev Space := FiniteLabels.Space G

/-- The orbit of a single identity entry is a point. -/
theorem nonempty : Nonempty Space := ⟨project (first G)⟩

/-- Each labelling uses only finitely many elements of a countable group. -/
theorem countable : Countable Space := by
  have := Gates.countable
  exact FiniteLabels.countable

/-- Finite prescriptions distinguish lifts on a sheet. -/
theorem t0 : T0Space Space := FiniteLabels.t0

/-- Prescribing every nonblank entry gives a least open neighbourhood. -/
theorem alexandrov : AlexandrovDiscrete Space := FiniteLabels.alexandrov

/-- The least open neighbourhoods form a countable basis. -/
theorem secondCountable : SecondCountableTopology Space := by
  have := countable
  have := alexandrov
  infer_instance

/-- An orbit has only finitely many restrictions. -/
theorem finite_closure (x : Space) : (closure {x}).Finite := FiniteLabels.finite_closure x

/-- The levels of constant point-closure size are discrete. -/
theorem countableDimensional : CountableDimensionalSpace Space := FiniteLabels.countableDimensional

/-- Finite point closures give continuity of compact-open group operations. -/
theorem compactOpen : CompactOpenHomeoGroup Space := FiniteLabels.compactOpen

/-- Choosing one cover member for each one-coordinate orbit suffices. -/
theorem lindelof : LindelofSpace Space := FiniteLabels.lindelof

/-- Least neighbourhoods of one-coordinate orbits give a point-finite refinement. -/
theorem metacompact : MetacompactSpace Space := FiniteLabels.metacompact

/-- Project paths from the contractible covering space. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := contractible (G := G)
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

/-- Any two orbits are joined by a path. -/
theorem path_connected : PathPreconnectedSpace Space := ⟨pathConnected.joined⟩

/-- The finite-support contraction of the covering space kills the higher homotopy groups. -/
theorem aspherical : AsphericalSpace Space :=
  LabelCover.aspherical_of_cover quotient_covering contractible

/-- Lifting loops identifies the fundamental group with the shift group. -/
theorem fundamentalGroup (x : Space) : Nonempty (G ≃* FundamentalGroup Space x) :=
  LabelCover.group_of_cover quotient_covering contractible x

/-- The shift and the two conditional permutations generate the fundamental group. -/
theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  Gates.fg_fundamentalGroup fundamentalGroup

/-- The conditional involution gives a nonidentity element of order two. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have := nonempty
  exact Gates.not_torsionFree fundamentalGroup

attribute [local instance] pathConnected aspherical

/-- The shift generates degree one, and higher integral homology vanishes. -/
theorem homology : Nonempty (SingularHomology ℤ Space 1 ≃ₗ[ℤ] ℤ) ∧
    ∀ n, Subsingleton (SingularHomology ℤ Space (n + 2)) :=
  Gates.circle_homology fundamentalGroup

private theorem properties : FinitelyGeneratedHomologySpace Space ∧
    TorsionFreeHomologySpace Space :=
  Gates.homology_properties fundamentalGroup

/-- A single generator suffices in each of degrees zero and one. -/
theorem finitelyGeneratedHomology : FinitelyGeneratedHomologySpace Space := properties.1

/-- The integral homology groups are all free abelian. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace Space := properties.2

/-- Only degrees zero and one have nonzero Betti numbers, and each contributes one. -/
theorem eulerZero : EulerCharacteristicZeroSpace Space :=
  CWComplexes.euler_of_circle_homology homology

end FiniteShiftLabels

end TopologyByExample
