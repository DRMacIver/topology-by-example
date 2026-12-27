/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCircleAccumulation
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticGroups
import TopologyByExample.Theorems.WeakNoCircle

/-!
# Homotopy types of quadratic Julia sets

Any homotopy equivalence from a space of dimension at most one
with arbitrarily small circles everywhere to a quadratic Julia set
is a homeomorphism, without assuming local connectedness of either
space. Among locally connected quadratic Julia sets, passing to
homotopy type identifies all dendrites and otherwise retains the
homeomorphism types.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology TauCeti
open scoped ContinuousMap

namespace TopologyByExample

variable {c d : ℂ}

attribute [local instance] dimAtMostOneSpace_juliaSet

/-- Equivalences from spaces with small circles everywhere to Julia
sets are homeomorphisms, even when local connectedness is unknown. -/
theorem isHomeomorph_homotopyEquiv_juliaSet {X : Type*} [TopologicalSpace X]
    [Nonempty X] [T2Space X] [NormalSpace X] [DimAtMostOneSpace X]
    (h : ∀ x : X, ∀ U ∈ 𝓝 x, ¬NoSimpleClosedCurve U)
    (e : X ≃ₕ juliaSet c) : IsHomeomorph e := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have he : (circleAccumulation (juliaSet c)).Nonempty :=
    ⟨(circleAccumulationHomeomorph e ⟨x, h x⟩).val,
      (circleAccumulationHomeomorph e ⟨x, h x⟩).property⟩
  have hj (y : juliaSet c) : y ∈ circleAccumulation (juliaSet c) := by
    rw [circleAccumulation_juliaSet_eq_univ he]
    exact mem_univ _
  exact (homeomorphOfSmallCircles h hj e).isHomeomorph

/-- All homotopy equivalences out of a quadratic Julia set where
semilocal simple connectivity fails, into any other quadratic Julia
set, are actual homeomorphisms. -/
theorem isHomeomorph_of_not_semiSimple_juliaSet (hc : ¬LocalHomotopy.SemiSimple (juliaSet c))
    (e : juliaSet c ≃ₕ juliaSet d) : IsHomeomorph e := by
  have := (nontrivial_juliaSet c).nonempty.to_subtype
  exact isHomeomorph_homotopyEquiv_juliaSet (small_circles_juliaSet_of_not_semiSimple hc) e

/-- Failure of semilocal simple connectivity implies total separation
of the compact-open homeomorphism group of a quadratic Julia set. -/
theorem totallySeparated_homeomorphs_juliaSet (hc : ¬LocalHomotopy.SemiSimple (juliaSet c)) :
    let := compactOpenHomeoTopology (juliaSet c)
    TotallySeparatedSpace (juliaSet c ≃ₜ juliaSet c) :=
  totallySeparatedSpace_homeomorphs_of_small_circles
    (small_circles_juliaSet_of_not_semiSimple hc)

variable [LocallyConnectedSpace (juliaSet c)] [LocallyConnectedSpace (juliaSet d)]

private theorem jordan_of_semiSimple_of_not_contractible
    (hs : LocalHomotopy.SemiSimple (juliaSet c)) (hn : ¬ContractibleSpace (juliaSet c)) :
    IsJordanCurve (juliaSet c) := by
  apply (semiSimple_juliaSet_iff_dendrite_or_jordan.mp hs).resolve_left
  intro hd
  exact hn (contractibleSpace_juliaSet_iff.mpr ((dendriteSpace_juliaSet_iff c).mp hd).2)

/-- Two locally connected quadratic Julia sets have the same homotopy
type exactly when they are homeomorphic or both dendrites. -/
theorem homotopyEquiv_juliaSet_iff :
    Nonempty (juliaSet c ≃ₕ juliaSet d) ↔ Nonempty (juliaSet c ≃ₜ juliaSet d) ∨
      (DendriteSpace (juliaSet c) ∧ DendriteSpace (juliaSet d)) := by
  constructor
  · rintro ⟨e⟩
    by_cases ht : ContractibleSpace (juliaSet c)
    · right
      exact ⟨(dendriteSpace_juliaSet_iff c).mpr ⟨inferInstance,
        contractibleSpace_juliaSet_iff.mp ht⟩, (dendriteSpace_juliaSet_iff d).mpr ⟨inferInstance,
        contractibleSpace_juliaSet_iff.mp (e.contractibleSpace_iff.mp ht)⟩⟩
    left
    by_cases hs : LocalHomotopy.SemiSimple (juliaSet c)
    · obtain ⟨u⟩ := isJordanCurve_iff.mp (jordan_of_semiSimple_of_not_contractible hs ht)
      obtain ⟨v⟩ := isJordanCurve_iff.mp (jordan_of_semiSimple_of_not_contractible
        (DendriteCriteria.semiSimple_of_homotopyEquiv e.symm hs)
        (fun h ↦ ht (e.contractibleSpace_iff.mpr h)))
      exact ⟨u.trans v.symm⟩
    · obtain ⟨u, _⟩ := isHomeomorph_iff_exists_homeomorph.mp
        (isHomeomorph_of_not_semiSimple_juliaSet hs e)
      exact ⟨u⟩
  · rintro (⟨⟨u⟩⟩ | ⟨hc, hd⟩)
    · exact ⟨u.toHomotopyEquiv⟩
    have := contractibleSpace_juliaSet_iff.mpr ((dendriteSpace_juliaSet_iff c).mp hc).2
    have := contractibleSpace_juliaSet_iff.mpr ((dendriteSpace_juliaSet_iff d).mp hd).2
    exact ContractibleSpace.hequiv _ _

end TopologyByExample
