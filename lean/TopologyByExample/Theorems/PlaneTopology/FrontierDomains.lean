/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierTorhorst
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import TauCetiPlane.Analysis.Normed.Module.FilledHull

/-!
# Planar sets with finitely many complementary domains

For a closed set with bounded frontier and finitely many complementary
domains, local connectedness is equivalent to local connectedness of its
frontier. No connectedness hypothesis on the set is needed. The proof
applies Torhorst's theorem componentwise and uses the two ways of gluing
locally connected pieces.

A consequence is that every complementary domain of a compact locally
connected planar set has locally connected frontier, even when the original
set has infinitely many complementary domains or is disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Set TauCeti

namespace TopologyByExample

variable {K : Set ℂ}

/-- For a preconnected set, finite gluing applies to the frontiers of
its complementary domains. -/
theorem locallyConnectedSpace_frontier_of_preconnected_finite_complementary_domains
    (hk : IsClosed K) (hb : IsBounded (frontier K)) (hc : IsPreconnected K)
    (hf : (connectedComponentIn Kᶜ '' Kᶜ).Finite) [LocallyConnectedSpace K] :
    LocallyConnectedSpace (frontier K) := by
  rw [← frontier_compl]
  refine locallyConnectedSpace_frontier_of_finite_components hk.isOpen_compl hf fun x hx ↦ ?_
  have := locallyConnectedSpace_compl_connectedComponentIn_compl hk x
  have hb' : IsBounded (frontier Kᶜ) := by rwa [frontier_compl]
  exact locallyConnectedSpace_frontier_of_isOpen hk.isOpen_compl.connectedComponentIn
    isPreconnected_connectedComponentIn
    (hb'.subset (frontier_connectedComponentIn_subset_frontier _ _))
    (isPreconnected_compl_connectedComponentIn_compl hc hx)

/-- The finite complementary domain criterion, allowing disconnected
closed sets. Only the frontier must be bounded. -/
theorem locallyConnectedSpace_frontier_of_finite_complementary_domains
    (hk : IsClosed K) (hb : IsBounded (frontier K))
    (hf : (connectedComponentIn Kᶜ '' Kᶜ).Finite) [LocallyConnectedSpace K] :
    LocallyConnectedSpace (frontier K) := by
  refine locallyConnectedSpace_frontier_of_forall_components hk fun x hx ↦ ?_
  have := locallyConnectedSpace_connectedComponentIn_of_mem hx
  exact locallyConnectedSpace_frontier_of_preconnected_finite_complementary_domains
    hk.connectedComponentIn (hb.subset (frontier_connectedComponentIn_subset_frontier _ _))
    isPreconnected_connectedComponentIn
    (finite_complementary_components_connectedComponentIn hk hf hx)

/-- Local connectedness of a closed planar set with bounded frontier and
finitely many complementary domains is equivalent to that of its frontier. -/
theorem locallyConnectedSpace_iff_frontier_of_finite_complementary_domains
    (hk : IsClosed K) (hb : IsBounded (frontier K))
    (hf : (connectedComponentIn Kᶜ '' Kᶜ).Finite) :
    LocallyConnectedSpace K ↔ LocallyConnectedSpace (frontier K) :=
  ⟨fun _ ↦ locallyConnectedSpace_frontier_of_finite_complementary_domains hk hb hf,
    fun _ ↦ locallyConnectedSpace_of_frontier hk⟩

/-- A closed locally connected planar set with bounded frontier and
preconnected complement has locally connected frontier. -/
theorem locallyConnectedSpace_frontier_of_isPreconnected_compl_of_bounded_frontier
    (hk : IsClosed K) (hb : IsBounded (frontier K)) (hu : IsPreconnected Kᶜ)
    [LocallyConnectedSpace K] : LocallyConnectedSpace (frontier K) := by
  apply locallyConnectedSpace_frontier_of_finite_complementary_domains hk hb
  refine (finite_singleton Kᶜ).subset ?_
  rintro _ ⟨x, hx, rfl⟩
  exact hu.connectedComponentIn hx

/-- Torhorst's local connectedness conclusion for possibly disconnected
closed sets with bounded frontier, with no finiteness hypothesis. -/
theorem locallyConnectedSpace_frontier_connectedComponentIn_compl_of_bounded_frontier
    (hk : IsClosed K) (hb : IsBounded (frontier K)) [LocallyConnectedSpace K] (x : ℂ) :
    LocallyConnectedSpace (frontier (connectedComponentIn Kᶜ x)) := by
  have := locallyConnectedSpace_compl_connectedComponentIn_compl hk x
  have hb' : IsBounded (frontier Kᶜ) := by rwa [frontier_compl]
  rw [← frontier_compl]
  exact locallyConnectedSpace_frontier_of_isPreconnected_compl_of_bounded_frontier
    hk.isOpen_compl.connectedComponentIn.isClosed_compl
    (by rw [frontier_compl]; exact hb'.subset (frontier_connectedComponentIn_subset_frontier _ _))
    (by rw [compl_compl]; exact isPreconnected_connectedComponentIn)

/-- The outer boundary of any locally connected compact planar set is
locally connected. -/
theorem locallyConnectedSpace_frontier_filledHull (hk : IsCompact K)
    [LocallyConnectedSpace K] : LocallyConnectedSpace (frontier (filledHull K)) := by
  have := locallyConnectedSpace_filledHull hk.isClosed
  exact locallyConnectedSpace_frontier_of_isPreconnected_compl_of_bounded_frontier
    hk.isClosed.isClosed_filledHull
    (hk.isBounded.subset ((frontier_filledHull_subset_frontier hk.isClosed).trans
      hk.isClosed.frontier_subset))
    (isConnected_compl_filledHull
      (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) hk.isBounded).isPreconnected

/-- For a compact preconnected planar set, the outer boundary is
preconnected. -/
theorem isPreconnected_frontier_filledHull (hk : IsCompact K) (hc : IsPreconnected K) :
    IsPreconnected (frontier (filledHull K)) :=
  (isPreconnected_frontier_iff_closures _).mpr
    ⟨(isPreconnected_filledHull hk.isClosed hc).closure,
      (isConnected_compl_filledHull
        (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two)
        hk.isBounded).isPreconnected.closure⟩

end TopologyByExample
