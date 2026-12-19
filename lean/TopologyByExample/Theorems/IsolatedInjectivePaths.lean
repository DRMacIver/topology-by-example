/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.TinyBundle038
import TopologyByExample.Theorems.TinyBundle056

/-!
# Isolated points and injective paths

An isolated point is closed in a locally injectively path connected space,
even without a separation axiom. Local countability forces every point to be isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable neighbourhood contains an open injectively path connected neighbourhood,
which can only be a singleton. -/
theorem discrete_of_locallyCountable_locallyInjectivelyPathConnected
    [LocallyCountableSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨N, hN, hc⟩ := LocallyCountableSpace.out x
  obtain ⟨U, hU, hx, hsub, hi⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x
    (interior N) isOpen_interior (mem_interior_iff_mem_nhds.mpr hN)
  have : Countable U := hc.mono (hsub.trans interior_subset)
  have : LocallyCountableSpace U := LocallyCountableSpace.of_countable
  have : Subsingleton U := SatI.subsingleton_of_locallyCountable
  have he : U = {x} := Subset.antisymm (fun y hy ↦ congrArg Subtype.val
    (Subsingleton.elim (⟨y, hy⟩ : U) ⟨x, hx⟩)) (singleton_subset_iff.mpr hx)
  rwa [he] at hU

/-- An isolated point cannot be joined to any other point by an injective path. -/
theorem subsingleton_of_injectivelyPathConnected_isolated [InjectivelyPathConnectedSpace X]
    [HasIsolatedPoint X] : Subsingleton X := by
  rcases subsingleton_or_nontrivial X with h | h
  · exact h
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  have hn := nontrivial_open_of_injectivelyPathConnectedSpace hx (singleton_nonempty x)
  exact (hn.not_subsingleton subsingleton_singleton).elim

/-- Every isolated point in a locally injectively path connected space is closed. -/
theorem isClosed_singleton_of_locallyInjectivelyPathConnected
    [LocallyInjectivelyPathConnectedSpace X] {x : X} (hx : IsOpen ({x} : Set X)) :
    IsClosed ({x} : Set X) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  obtain ⟨V, ho, hyV, -, hi⟩ := LocallyInjectivelyPathConnectedSpace.exists_open
    y univ isOpen_univ (mem_univ _)
  refine ⟨V, ?_, ho, hyV⟩
  suffices x ∉ V from fun z hz he ↦ this ((mem_singleton_iff.mp he) ▸ hz)
  intro hz
  have : HasIsolatedPoint V := by
    refine ⟨⟨⟨x, hz⟩, ?_⟩⟩
    have he : (Subtype.val : V → X) ⁻¹' {x} = {⟨x, hz⟩} := by
      ext v
      exact ⟨fun hv ↦ Subtype.ext hv, fun hv ↦ congrArg Subtype.val hv⟩
    rw [← he]
    exact hx.preimage continuous_subtypeVal
  have : Subsingleton V := subsingleton_of_injectivelyPathConnected_isolated
  exact hy (congrArg Subtype.val (Subsingleton.elim (⟨y, hyV⟩ : V) ⟨x, hz⟩))

/-- An isolated point supplies a closed point under local injective path connectedness. -/
theorem hasClosedPoint_of_locallyInjectivelyPathConnected_isolated
    [LocallyInjectivelyPathConnectedSpace X] [HasIsolatedPoint X] : HasClosedPoint X := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact ⟨x, isClosed_singleton_of_locallyInjectivelyPathConnected hx⟩

/-- In the connected case a clopen singleton exhausts the space. -/
theorem subsingleton_of_connected_locallyInjectivelyPathConnected_isolated
    [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] [HasIsolatedPoint X] :
    Subsingleton X := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  have hc : IsClopen ({x} : Set X) :=
    ⟨isClosed_singleton_of_locallyInjectivelyPathConnected hx, hx⟩
  have hall := hc.eq_univ (singleton_nonempty x)
  have hs : ({x} : Set X).Subsingleton := subsingleton_singleton
  rw [hall] at hs
  exact subsingleton_univ_iff.mp hs

end TopologyByExample
