/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalLimits
public import TopologyByExample.Theorems.SmallDiagonalOrder
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Theorems.LindelofRemainders
public import TopologyByExample.Theorems.CountableCompactSubsets
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Countability tests for small diagonals

In a Noetherian space a minimal uncountable closed set converges along the
cocountable filter to each of its points. Removing the countable support of
specialization gives the same obstruction in any space without infinite
discrete subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X]

/-- If all neighbourhoods of one point omit only countably many points of
a set, that set is countable. -/
theorem countable_of_remainder (h : SmallDiagonal X) {S : Set X} {x : X}
    (hr : ∀ U, IsOpen U → x ∈ U → (S \ U).Countable) : S.Countable := by
  apply countable_coe_iff.mp
  refine countable_of_tendsto h (f := (Subtype.val : S → X)) (x := x) ?_ Subtype.val_injective
  refine (nhds_basis_opens x).tendsto_right_iff.mpr fun U hu ↦ mem_cocountable.mpr ?_
  have hc : ((Subtype.val : S → X) ⁻¹' (S \ U)).Countable :=
    (hr U hu.2 hu.1).preimage Subtype.val_injective
  apply Set.Countable.mono _ hc
  intro y hy
  exact ⟨y.property, hy⟩

/-- In a Noetherian space a small diagonal implies countability. -/
theorem countable_of_noetherian [NoetherianSpace X] (h : SmallDiagonal X) : Countable X := by
  by_contra hn
  obtain ⟨S, hu, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := Closeds X))
    {S : Closeds X | ¬ (S : Set X).Countable} ⟨⊤, fun hc ↦ hn (countable_univ_iff.mp hc)⟩
  change ¬ (S : Set X).Countable at hu
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp
    (show (S : Set X) ≠ ∅ from fun he ↦ hu (he.symm ▸ countable_empty))
  apply hu
  refine countable_of_remainder h (x := x) fun U ho hU ↦ ?_
  by_contra hc
  apply hmin (S ⊓ ⟨Uᶜ, ho.isClosed_compl⟩) hc
  exact lt_of_le_not_ge inf_le_left (fun he ↦ (he hx).2 hU)

/-- With no infinite discrete subspace the complement of the support of
specialization is Noetherian and hence countable. -/
theorem countable_of_noInfiniteDiscrete [NoInfiniteDiscreteSubspace X]
    (h : SmallDiagonal X) : Countable X := by
  obtain ⟨A, ha, hs⟩ := countable_support h
  have : T1Space (Aᶜ : Set X) := by
    refine t1Space_iff_specializes_imp_eq.mpr fun x y hxy ↦ Subtype.ext ?_
    by_contra hn
    exact x.property (hs _ _ hn (hxy.map continuous_subtypeVal)).1
  have : NoInfiniteDiscreteSubspace (Aᶜ : Set X) :=
    NoInfiniteDiscreteSubspace.of_embedding IsEmbedding.subtypeVal
  have : NoetherianSpace (Aᶜ : Set X) := NoInfiniteDiscreteSubspace.noetherian
  have hc : (Aᶜ : Set X).Countable := countable_coe_iff.mp
    (countable_of_noetherian (of_injective continuous_subtypeVal Subtype.val_injective h))
  rw [← countable_univ_iff, ← union_compl_self A]
  exact ha.union hc

/-- A Lindelöf neighbourhood of the exceptional point in an almost discrete
space with small diagonal is countable. -/
theorem locallyCountable_of_almostDiscrete [AlmostDiscreteSpace X] [LocallyLindelofSpace X]
    (h : SmallDiagonal X) : LocallyCountableSpace X := by
  obtain ⟨p, -, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  obtain ⟨S, hS, hr⟩ := (locallyLindelof_iff_of_isolated_compl hp).mp inferInstance
  constructor
  intro x
  by_cases he : x = p
  · subst x
    exact ⟨S, hS, countable_of_remainder h hr⟩
  exact ⟨{x}, (hp x he).mem_nhds rfl, countable_singleton _⟩

/-- One-point compactification reflects the small diagonal condition. -/
theorem of_onePoint (h : SmallDiagonal (OnePoint X)) : SmallDiagonal X :=
  of_injective OnePoint.continuous_coe OnePoint.coe_injective h

open scoped _root_.OnePoint

/-- At infinity, countability of compact sets gives the convergence obstruction. -/
theorem countable_of_onePoint (hk : CompactSetsCountable X) (h : SmallDiagonal (OnePoint X)) :
    Countable X := by
  refine countable_of_tendsto h (f := ((↑) : X → OnePoint X)) (x := ∞) ?_
    OnePoint.coe_injective
  refine (nhds_basis_opens ∞).tendsto_right_iff.mpr fun U hu ↦ mem_cocountable.mpr ?_
  exact hk _ ((OnePoint.isOpen_iff_of_mem hu.1).mp hu.2).2

end TopologyByExample.SmallDiagonal
