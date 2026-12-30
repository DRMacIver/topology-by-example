/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.FiniteModel
public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart03

/-!
# A nonhomogeneous compact metrizable square root of the Hilbert cube

Use the order complex of the 84-point finite model with Higman fundamental
group. Its homology makes the square a Hilbert cube. Its nontrivial
fundamental group distinguishes two kinds of punctures of the cone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open FinitePoset.Pi1Cert.Examples TopologicalSpace

namespace Higman

/-- The cone on the Higman order complex times the Hilbert cube. -/
abbrev Space := FiniteModel acyclic84Code.Space

/-- The cone point. -/
def vertex : Space := FiniteModel.apex _

/-- The concrete cone model is compact. -/
theorem compact : CompactSpace Space := FiniteModel.compact _

/-- The concrete cone model is metrizable. -/
theorem metrizable : MetrizableSpace Space := FiniteModel.metrizable _

/-- Radial contraction to the vertex. -/
theorem contractible : ContractibleSpace Space :=
  have := acyclic84_pathConnectedSpace.nonempty
  FiniteModel.contractible _

/-- Simple connectivity of the base would contradict the fundamental
group computation for the finite space. -/
theorem not_homogeneous : ¬HomogeneousSpace Space := by
  have := acyclic84_pathConnectedSpace.nonempty
  exact FiniteModel.not_homogeneous _ fun hs ↦
    Bool.false_ne_true (acyclic84_pi1Values.simplyConnected.mp hs)

/-- The square of this nonhomogeneous compactum is a Hilbert cube. -/
theorem square : Nonempty (Space × Space ≃ₜ Q) :=
  FiniteModel.square _ acyclic84_acyclic

end Higman

end TopologyByExample.ConeSquare
