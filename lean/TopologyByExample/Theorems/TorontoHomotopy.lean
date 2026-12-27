/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoHomotopyCurves
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.ExtremallyDisconnectedCovers
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.FiniteCovers
import TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Theorems.TorontoTypes
import TopologyByExample.Theorems.TorontoOrder
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Fundamental groups and local homotopy in Toronto spaces

In an infinite path connected Toronto space, semilocal simple connectivity
implies simple connectivity. In particular, a Toronto space satisfying the
semilocal loop condition always has finitely generated fundamental groups.
Both conclusions about local loops and finite generation hold without
further hypotheses in cardinalities at most ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.TorontoSpace

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X]

section Infinite

variable [Infinite X]

/-- An infinite Toronto space is path connected or totally path disconnected. -/
theorem pathConnected_or_totallyPathDisconnected :
    PathConnectedSpace X ∨ TotallyPathDisconnectedSpace X := by
  by_cases h : PathConnectedSpace X
  · exact Or.inl h
  exact Or.inr ⟨fun _ _ hp ↦ by_contra fun he ↦ h (pathConnected_of_joined he hp)⟩

/-- In either orientation of the well-order classifying non-T₁ Toronto
spaces, the minimum gives a contraction. -/
theorem contractible_of_not_t1 (h : ¬T1Space X) : ContractibleSpace X := by
  have hi := not_finite_iff_infinite.mpr (inferInstance : Infinite X)
  by_cases ht : T0Space X
  · obtain ⟨_, _, -, ho⟩ := TorontoOrder.classification h hi
    obtain ⟨x, -, hx⟩ := wellFounded_lt.has_min univ (univ_nonempty (α := X))
    apply SpecializationContractions.contractible_of_extremum x
    rcases ho with ho | ho
    · exact Or.inl fun y ↦ Topology.IsUpperSet.specializes_iff_le.mpr
        (not_lt.mp (hx y (mem_univ _)))
    · exact Or.inr fun y ↦ Topology.IsLowerSet.specializes_iff_le.mpr
        (not_lt.mp (hx y (mem_univ _)))
  have hind := indiscrete_of_not_t0 ht hi
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  exact SpecializationContractions.contractible_of_extremum x
    (Or.inl fun y ↦ ((indiscrete_iff_forall_inseparable.mp hind) y x).specializes)

variable [PathConnectedSpace X]

/-- In the T₁ case, all nonempty open sets have small complements,
so two of them always intersect. -/
theorem preirreducible_of_pathConnected [T1Space X] : PreirreducibleSpace X := by
  refine PreirreducibleSpace.of_forall_nonempty_inter fun U V hu hv hU hV ↦ ?_
  have h : #↥((U ∩ V)ᶜ : Set X) < #X := by
    rw [compl_inter]
    exact (mk_union_le _ _).trans_lt (add_lt_of_lt (aleph0_le_mk X)
      (small_compl_of_isOpen hu hU) (small_compl_of_isOpen hv hV))
  by_contra hn
  rw [not_nonempty_iff_eq_empty.mp hn, compl_empty, mk_univ] at h
  exact h.false

/-- In the T₁ case path connectedness implies local path connectedness. -/
theorem locallyPathConnected_of_pathConnected [T1Space X] :
    LocallyPathConnectedSpace X := by
  constructor
  intro x
  rw [Filter.hasBasis_self]
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact ⟨V, ho.mem_nhds hx, isPathConnected_of_isOpen ho ⟨x, hx⟩, hv⟩

/-- Semilocal simple connectivity is equivalent to simple connectivity
in an infinite path connected Toronto space. -/
theorem semiSimple_iff_simplyConnected :
    LocalHomotopy.SemiSimple X ↔ SimplyConnectedSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ LocalHomotopy.semiSimple_of_weak LocalHomotopy.weak_of_simple⟩
  by_cases ht : T1Space X
  · have := preirreducible_of_pathConnected (X := X)
    have := locallyPathConnected_of_pathConnected (X := X)
    exact ExtremallyDisconnectedCovers.simplyConnected h
  have := contractible_of_not_t1 ht
  infer_instance

/-- The semilocal condition also implies local simple connectivity
in an infinite path connected Toronto space. -/
theorem localSimple_of_semiSimple (h : LocalHomotopy.SemiSimple X) :
    LocalHomotopy.LocalSimple X := by
  by_cases ht : T1Space X
  · have := semiSimple_iff_simplyConnected.mp h
    intro x U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    have he : #V = #X := by
      simpa using mk_compl_of_infinite _ (small_compl_of_isOpen ho ⟨x, hx⟩)
    obtain ⟨e⟩ := out V (Cardinal.eq.mp he.symm)
    exact ⟨V, ho.mem_nhds hx, ho, hv, e.toHomotopyEquiv.simplyConnectedSpace_iff.mp this⟩
  have : AlexandrovDiscrete X := by
    by_cases h0 : T0Space X
    · exact TorontoOrder.alexandrov ht
    have := indiscrete_of_not_t0 h0 (not_finite_iff_infinite.mpr inferInstance)
    infer_instance
  exact LocalHomotopy.simple_of_local LocalHomotopy.local_of_alexandrov

/-- Up to cardinality ℵ₁ an infinite path connected Toronto space is
contractible without any separation hypothesis. -/
theorem contractible_of_small (h : #X ≤ ℵ₁) : ContractibleSpace X := by
  by_cases ht : T1Space X
  · exact contractible_of_le_aleph_one h
  exact contractible_of_not_t1 ht

end Infinite

/-- In every Toronto space semilocal simple connectivity implies finite
generation of all fundamental groups. -/
theorem fg_of_semiSimple (h : LocalHomotopy.SemiSimple X) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  rcases finite_or_infinite X with hf | hi
  · exact AlexandrovLoops.finiteFG
  rcases pathConnected_or_totallyPathDisconnected (X := X) with hp | hd
  · have := semiSimple_iff_simplyConnected.mp h
    exact CWComplexes.simplyConnected_finitelyGeneratedFundamentalGroup
  have : FiniteFundamentalGroupSpace X := TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace
  exact CWComplexes.finiteFundamentalGroup_finitelyGeneratedFundamentalGroup

/-- Every Toronto space of size at most ℵ₁ is semilocally simply connected. -/
theorem semiSimple_of_le_aleph_one (h : #X ≤ ℵ₁) : LocalHomotopy.SemiSimple X := by
  rcases finite_or_infinite X with hf | hi
  · exact LocalHomotopy.semiSimple_of_weak (LocalHomotopy.simple_of_weak
      (LocalHomotopy.weak_of_local LocalHomotopy.local_of_alexandrov))
  rcases pathConnected_or_totallyPathDisconnected (X := X) with hp | hd
  · have := contractible_of_small h
    exact semiSimple_iff_simplyConnected.mpr inferInstance
  exact LocalHomotopy.semiSimple_of_disconnected

/-- Every Toronto space of size at most ℵ₁ has finitely generated
fundamental groups. -/
theorem fg_of_le_aleph_one (h : #X ≤ ℵ₁) : FinitelyGeneratedFundamentalGroupSpace X :=
  fg_of_semiSimple (semiSimple_of_le_aleph_one h)

end TopologyByExample.TorontoSpace
