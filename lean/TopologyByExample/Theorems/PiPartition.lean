/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.PseudoProperties

/-!
# Partition spaces and chain conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set SeparationQuotient

namespace TopologyByExample.PartitionTopologySpace

variable {X : Type*} [TopologicalSpace X]

/-- Compact opens have closed image in the Hausdorff separation quotient. -/
theorem of_noetherian_r1 [NoetherianSpace X] [R1Space X] : PartitionTopologySpace X := by
  constructor
  intro U hU
  have hc := ((NoetherianSpace.isCompact U).image continuous_mk).isClosed
  exact preimage_image_mk_open hU ▸ hc.preimage continuous_mk

/-- A compact partition space has a finite discrete Kolmogorov quotient. -/
theorem finite_opens [CompactSpace X] [PartitionTopologySpace X] : Finite (Opens X) := by
  have := regular (X := X)
  have := alexandrov (X := X)
  have : AlexandrovDiscrete (SeparationQuotient X) := inferInstanceAs
    (AlexandrovDiscrete (Quotient (inseparableSetoid X)))
  have : DiscreteTopology (SeparationQuotient X) := inferInstance
  have : CompactSpace (SeparationQuotient X) :=
    Function.Surjective.compactSpace continuous_mk surjective_mk
  have : Finite (SeparationQuotient X) := finite_of_compact_of_discrete
  apply Finite.of_injective (fun U : Opens X ↦ SeparationQuotient.mk '' (U : Set X))
  intro U V he
  dsimp only at he
  apply SetLike.coe_injective
  rw [← preimage_image_mk_open U.isOpen, he, preimage_image_mk_open V.isOpen]

/-- Complementation interchanges the two chain conditions on a partition topology. -/
theorem compact_of_artinian [ArtinianSpace X] [PartitionTopologySpace X] : CompactSpace X := by
  let f (U : Opens X) : Opens X := ⟨(U : Set X)ᶜ, (closed _ U.isOpen).isOpen_compl⟩
  have hf : StrictAnti f := by
    intro U V h
    exact compl_lt_compl_iff_lt.mpr (show (U : Set X) < (V : Set X) from h)
  have : NoetherianSpace X := hf.wellFoundedGT
  infer_instance

end TopologyByExample.PartitionTopologySpace
