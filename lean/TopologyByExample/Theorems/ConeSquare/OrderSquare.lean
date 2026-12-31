/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Join
public import TopologyByExample.Theorems.ConeSquare.Model
public import TopologyByExample.Theorems.ConeSquare.TaperSquare
import TopologyByExample.Theorems.ConeSquare.Apex
import TopologyByExample.Theorems.ConeSquare.OrderFactor
import TopologyByExample.Theorems.ConeSquare.Split

/-!
# Hilbert cube squares from acyclic finite orders

The cubical cone on the ordinal sum of two copies of the order is the
product of the two cubical cones. Contractibility of the join therefore
makes the pair of apices a Z-point. Shrinking the cube fibres over the
axes gives the desired homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open McCord

namespace OrderCone

variable {α : Type*} [PartialOrder α] [Fintype α] [Nonempty α]

/-- Acyclicity makes the pair of apices a Z-point of the square. -/
theorem apex_pair_isZ (h : AcyclicSpace (Realization α)) :
    Unknot.IsZSet ({(flags.origin univ, flags.origin univ)} : Set (OrderCone α × OrderCone α)) := by
  have : ContractibleSpace (Realization (α ⊕ₗ α)) := join_contractible h
  have : CompactSpace (Realization (α ⊕ₗ α)) := compactSpace_realization
  have hz := (presentation (α ⊕ₗ α)).apex_isZ
  simpa only [image_singleton, split_origin] using z_image hz (split α α)

/-- For every acyclic finite order complex, the cone on its product
with the Hilbert cube has square homeomorphic to the Hilbert cube. -/
theorem square (h : AcyclicSpace (Realization α)) : IsCube (Model α × Model α) :=
  Taper.square continuous_radius (orderCone_factor α) radius_zero (apex_pair_isZ h)

end OrderCone

end TopologyByExample.ConeSquare
