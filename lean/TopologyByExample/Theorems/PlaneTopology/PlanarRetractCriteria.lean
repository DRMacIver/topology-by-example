/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetract
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractComplement
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractEmbedding
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractFullNeighbourhood
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractSemilocal
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Local contractibility of compact planar sets

A compact planar set is locally contractible exactly when it is locally
connected and has finitely many complementary components. For necessity
the local hypothesis can be weakened to local connectedness and the
existence of common argument neighbourhoods. For sufficiency we obtain
a basis of contractible open sets.

The proof applies to disconnected sets. A small full Peano neighbourhood
at each point admits a monotone retraction of the plane, so it has a
basis of contractible open sets. This passes to the original compactum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TauCeti Topology

namespace TopologyByExample

variable {K : Set ℂ}

/-- A compact locally connected planar set with finitely many
complementary components has a basis of open contractible sets. -/
theorem localContractible_of_finite_connectedComponents_compl
    (hk : IsCompact K) [LocallyConnectedSpace K] [Finite (ConnectedComponents ↥(Kᶜ))] :
    LocalHomotopy.LocalContractible K := by
  apply LocalHomotopy.localContractible_of_embeddings.{0}
  intro x
  obtain ⟨A, hs, -, hn, ha, hc, hl, hf⟩ :=
    exists_full_compact_connected_nhds hk x Filter.univ_mem
  have hu : IsConnected Aᶜ := by
    rw [← hf]
    exact isConnected_compl_filledHull
      (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) ha.isBounded
  refine ⟨A, inferInstance, inclusion hs, .inclusion hs, ?_,
    localContractible_of_isPreconnected_compl ha hc hu.isPreconnected⟩
  rw [range_inclusion]
  exact hn

/-- On compact planar sets the classical relative notion of local
contractibility implies a basis of open contractible neighbourhoods. -/
theorem localContractible_iff_locallyContractibleSpace (hk : IsCompact K) :
    LocalHomotopy.LocalContractible K ↔ LocallyContractibleSpace K := by
  refine ⟨LocalHomotopy.lc_of_local, fun h ↦ ?_⟩
  have := LocalHomotopy.locallyPathConnectedSpace_of_locallyContractibleSpace h
  have := (hasLocalArguments_of_semiContractible
    (LocalHomotopy.semi_of_lc h)).finite_connectedComponents_compl hk
  exact localContractible_of_finite_connectedComponents_compl hk

/-- The intrinsic and complementary conditions characterising local
contractibility of compact planar sets. -/
theorem localContractible_iff_locallyConnectedSpace_finite_compl (hk : IsCompact K) :
    LocalHomotopy.LocalContractible K ↔
      LocallyConnectedSpace K ∧ Finite (ConnectedComponents ↥(Kᶜ)) := by
  constructor
  · intro h
    have := h.stronglyLocallyContractibleSpace
    exact ⟨inferInstance, (hasLocalArguments_of_semiContractible
      (LocalHomotopy.semi_of_lc (LocalHomotopy.lc_of_local h))).finite_connectedComponents_compl hk⟩
  · rintro ⟨_, _⟩
    exact localContractible_of_finite_connectedComponents_compl hk

/-- For a locally connected compact planar set, semilocal simple
connectivity already detects finiteness of the complementary domains. -/
theorem semiSimple_iff_finite_connectedComponents_compl (hk : IsCompact K)
    [LocallyConnectedSpace K] :
    LocalHomotopy.SemiSimple K ↔ Finite (ConnectedComponents ↥(Kᶜ)) := by
  constructor
  · intro h
    have := isCompact_iff_compactSpace.mp hk
    have : LocallyPathConnectedSpace K := LocallyConnectedPaths.locallyPathConnectedSpace
    exact (hasLocalArguments_of_semiSimple h).finite_connectedComponents_compl hk
  · intro _
    exact LocalHomotopy.semiSimple_of_one (LocalHomotopy.one_of_simple
      (LocalHomotopy.simple_of_local (localContractible_of_finite_connectedComponents_compl hk)))

end TopologyByExample
