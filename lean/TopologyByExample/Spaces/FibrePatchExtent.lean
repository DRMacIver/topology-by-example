/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchCarrier
public import TopologyByExample.Spaces.FibrePatchSquare
public import TopologyByExample.Theorems.TinyBundle026
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SeparableCompressionSum

/-!
# Countable extent on the carrier and its square

The closed embeddings pass both extent bounds to the carrier.
Consequently any submetrization also yields a separable compression.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.Carrier

open Set Cardinal Topology TopologicalSpace Filter

variable {Y : Type} [TopologicalSpace Y] [Countable Y] [Nontrivial Y]
  [FirstCountableTopology Y] (D : Carrier Y)

theorem extent (h : D.system.Rich) :
    ∀ A : Set D.Space, ¬A.Countable → ∃ x, AccPt x (𝓟 A) :=
  countableExtent_of_isClosedEmbedding D.embedding h.extent

theorem square (h : D.system.Rich) :
    ∀ A : Set (D.Space × D.Space), ¬A.Countable → ∃ x, AccPt x (𝓟 A) :=
  countableExtent_of_isClosedEmbedding (D.embedding.prodMap D.embedding) h.square

theorem compression (h : D.system.Rich) (hm : SubmetrizableSpace D.Space) :
    SeparableCompression D.Space := by
  refine SeparableCompression.of_no_closed_discrete_continuum ?_
  rintro ⟨A, hc, hd, he⟩
  exact aleph0_lt_continuum.not_ge
    (he.trans (countableExtent_iff.mp (D.extent h) A hc hd).le_aleph0)

end TopologyByExample.FibrePatches.Carrier
