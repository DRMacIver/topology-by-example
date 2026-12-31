/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Radial
public import TopologyByExample.Theorems.ConeSquare.TaperCone
public import TopologyByExample.Theorems.ConeSquare.Puncture
import TopologyByExample.Theorems.EmbeddingHeredity

/-!
# The cone on an order complex times the Hilbert cube

Barycentric directions give the finite part of the base. The Hilbert
cube provides the remaining coordinates. If the order complex does not
contract, the complement of the apex cannot contract either.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open McCord TopologicalSpace

namespace OrderCone

/-- A concrete model for the cone on the product of an order complex
with the Hilbert cube. -/
abbrev Model (α : Type*) [PartialOrder α] [Fintype α] := Taper (radius (α := α))

/-- The point at which the entire base is collapsed. -/
def apex (α : Type*) [PartialOrder α] [Fintype α] : Model α :=
  ConeMap.tip radius (flags.origin univ)

/-- Radial coordinates present the model as the topological cone on
the order complex times the Hilbert cube. -/
def modelCone (α : Type*) [PartialOrder α] [Fintype α] [Nonempty α] :
    ConeMap (Realization α × Q) (apex α) :=
  (presentation α).taper continuous_radius radius_zero

/-- Closed coordinate inequalities give a compact space. -/
theorem compact (α : Type*) [PartialOrder α] [Fintype α] : CompactSpace (Model α) :=
  Taper.compact continuous_radius

/-- The cone model is metrizable as a subspace of a countable cube. -/
theorem metrizable (α : Type*) [PartialOrder α] [Fintype α] : MetrizableSpace (Model α) :=
  MetrizableSpace.subtype {z : OrderCone α × Q | ∀ i, z.2 i ≤ radius z.1}

/-- The cone model contracts to its apex. -/
theorem contractible (α : Type*) [PartialOrder α] [Fintype α] [Nonempty α] :
    ContractibleSpace (Model α) := by
  have : CompactSpace (Realization α) := compactSpace_realization
  exact (modelCone α).contractible

/-- Homogeneity fails whenever the order complex does not contract. -/
theorem not_homogeneous {α : Type*} [PartialOrder α] [Fintype α] [Nonempty α]
    (h : ¬ContractibleSpace (Realization α)) : ¬HomogeneousSpace (Model α) := by
  have : CompactSpace (Realization α) := compactSpace_realization
  apply (modelCone α).not_homogeneous
  intro hc
  exact h (contractibleSpace_of_retract
    (⟨fun k ↦ (k, 0), continuous_id.prodMk continuous_const⟩ :
      C(Realization α, Realization α × Q)) ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl))

end OrderCone

end TopologyByExample.ConeSquare
