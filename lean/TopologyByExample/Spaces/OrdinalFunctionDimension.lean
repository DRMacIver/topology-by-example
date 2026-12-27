/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionDomain
public import TopologyByExample.Theorems.CpExtraVector
public import TopologyByExample.Theorems.CpExtraDimension
import TopologyByExample.Theorems.CpSigmaCompact

/-!
# Nonconstant paths in the target

An infinite compact ordinal domain and a nonconstant path in
the target give a closed Hilbert cube inside the function space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open PointwiseFunctionSpace

variable (α : Ordinal.{0}) (G : Type) [TopologicalSpace G]

theorem vector [RealVectorTopologySpace G] : RealVectorTopologySpace (Space α G) :=
  realVectorTopology inferInstance

theorem vector_has_path [RealVectorTopologySpace G] [Nontrivial G] :
    ¬ TotallyPathDisconnectedSpace G := by
  intro h
  have : ContractibleSpace G := contractible_of_vector
  have hs : Subsingleton G := TotallyPathDisconnectedSpace.subsingleton
  exact not_nontrivial_iff_subsingleton.mpr hs inferInstance

theorem domain_not_finite : ¬ Finite (Domain α) :=
  not_finite_iff_infinite.mpr
    (Infinite.of_injective (fun i : Index α ↦ (↑i : Domain α)) OnePoint.coe_injective)

variable [T2Space G] (hp : ¬ TotallyPathDisconnectedSpace G)

include hp

theorem not_sigmaCompact : ¬ SigmaCompactSpace (Space α G) := by
  have := (cutCode_embedding α).isEmbedding.t2Space
  intro hs
  have := (discrete_or_totallyPathDisconnected_of_sigmaCompact
    inferInstance inferInstance inferInstance hs).resolve_right hp
  exact domain_not_finite α finite_of_compact_of_discrete

theorem not_weaklyInfinite : ¬ WeaklyInfiniteDimensionalSpace (Space α G) := by
  have := (cutCode_embedding α).isEmbedding.t2Space
  intro hd
  exact hp ((finite_or_totallyPathDisconnected_of_weaklyInfinite
    inferInstance inferInstance inferInstance hd).resolve_left (domain_not_finite α))

theorem not_countableDimensional : ¬ CountableDimensionalSpace (Space α G) := by
  have := (cutCode_embedding α).isEmbedding.t2Space
  intro hd
  exact hp ((finite_or_totallyPathDisconnected_of_countableDimensional
    inferInstance inferInstance inferInstance hd).resolve_left (domain_not_finite α))

theorem not_finiteDimensional : ¬ FiniteDimensionalSpace (Space α G) := by
  have := (cutCode_embedding α).isEmbedding.t2Space
  intro hd
  exact hp ((finite_or_totallyPathDisconnected_of_finiteDimensional
    inferInstance inferInstance inferInstance hd).resolve_left (domain_not_finite α))

end TopologyByExample.OrdinalFunction
