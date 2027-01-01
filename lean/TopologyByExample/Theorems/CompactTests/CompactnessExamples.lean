/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.MarkedCoarsening
public import TopologyByExample.Theorems.SparseTwin046
import TopologyByExample.Spaces.PrefixTree
import TopologyByExample.Theorems.TinyBundle015

/-!
# Two compact non-Hausdorff spaces and Fortissimo

A mark in Cantor space cannot be separated from any other point. The one-point
compactification of the rationals is weak Hausdorff but fails Hausdorff separation.
Fortissimo is Hausdorff but fails compactness because its compact subsets are finite.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.CondensedTopology

/-- If every nonempty open set is uncountable, any nonempty marking prevents
Hausdorff separation. A neighbourhood of another point disjoint from a neighbourhood
of the mark would be countable. -/
theorem not_t2Space_marked {X : Type*} [TopologicalSpace X]
    (large : ∀ U : Set X, IsOpen U → U.Nonempty → ¬ U.Countable)
    {A : Set X} (hA : A.Nonempty) : ¬ T2Space (MarkedCoarsening A) := by
  intro _
  obtain ⟨x, hx⟩ := hA
  obtain ⟨y, hy⟩ : ∃ y : X, y ≠ x := by
    by_contra! h
    exact large univ isOpen_univ ⟨x, mem_univ x⟩
      ((countable_singleton x).mono fun z _ ↦ h z)
  obtain ⟨U, V, hu, hv, hxU, hyV, hd⟩ :=
    t2_separation ((MarkedCoarsening.of A).injective.ne hy.symm)
  refine large _ hv.1 ⟨y, hyV⟩ ((hu.2 x hx hxU).mono ?_)
  exact fun _ hz he ↦ disjoint_left.mp hd he hz

/-- With any nonempty set of marks Cantor space is compact T₁ and non-Hausdorff. -/
theorem markedCantor_topology {A : Set (ℕ → Bool)} (hA : A.Nonempty) :
    CompactSpace (MarkedCoarsening A) ∧ T1Space (MarkedCoarsening A) ∧
      ¬ T2Space (MarkedCoarsening A) :=
  ⟨MarkedCoarsening.compact, inferInstance,
    not_t2Space_marked (fun _ ↦ PrefixTree.not_countable_of_isOpen) hA⟩

/-- Compact generation and KC of the rationals give KC of their one-point compactification. -/
theorem kcSpace_onePoint_rat : KCSpace (OnePoint ℚ) := by
  have : KCSpace ℚ := kcSpace_of_t2Space
  exact kcSpace_onePoint_of_compactlyGeneratedSpace

/-- The compactification is weak Hausdorff but cannot be Hausdorff, since the
rationals have no compact neighbourhoods. -/
theorem onePointRat_topology :
    CompactSpace (OnePoint ℚ) ∧ T1Space (OnePoint ℚ) ∧
      ¬ T2Space (OnePoint ℚ) ∧ WeakHausdorffSpace (OnePoint ℚ) := by
  have : KCSpace (OnePoint ℚ) := kcSpace_onePoint_rat
  have hw : WeakHausdorffSpace (OnePoint ℚ) := weakHausdorff_of_kc
  exact ⟨inferInstance, t1_of_weakHausdorff,
    fun _ ↦ Rationals.not_weaklyLocallyCompactSpace weaklyLocallyCompactSpace_of_t2Space_onePoint,
    hw⟩

/-- Fortissimo on the reals is Hausdorff and noncompact. -/
theorem fortissimo_topology : ¬ CompactSpace (Fortissimo ℝ) ∧ T2Space (Fortissimo ℝ) :=
  ⟨fun _ ↦ Set.infinite_univ (α := Fortissimo ℝ)
    (Fortissimo.isCompact_iff_finite.mp isCompact_univ), inferInstance⟩

end TopologyByExample.CondensedTopology
