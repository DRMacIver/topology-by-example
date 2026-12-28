/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.UncountableDuplicate
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.Subspaces.Compacta

/-!
# Duplicates with uncountable fibres and compact classes

The second coordinate of the duplicate takes values in an Eberlein
compactum. Both the Eberlein and Corson conditions pass to the
duplicate by taking products and compact subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.UncountableDuplicate

open CompactHausdorff

variable {X : Type*} [TopologicalSpace X]

/-- The duplicate is Eberlein compact exactly when the base is. -/
theorem eberlein_iff : EberleinCompactSpace (Space X) ↔ EberleinCompactSpace X := by
  constructor
  · intro h
    have : CompactSpace (Space X) := h.out.1
    have : CompactSpace X := embedding.compactSpace
    exact Subspaces.eberlein_of_compact embedding.isEmbedding
  · intro h
    have : CompactSpace X := h.out.1
    have : T2Space X := h.out.2.1
    have : CompactSpace (Space X) := compact
    have : EberleinCompactSpace (OnePoint (Tag X)) := fort_eberleinCompact
    have : EberleinCompactSpace (X × OnePoint (Tag X)) := eberleinCompactSpace_prod
    exact Subspaces.eberlein_of_compact IsEmbedding.subtypeVal

/-- The duplicate is Corson compact exactly when the base is. -/
theorem corson_iff : CorsonCompactSpace (Space X) ↔ CorsonCompactSpace X := by
  constructor
  · intro h
    have : CompactSpace (Space X) := h.out.1
    have : CompactSpace X := embedding.compactSpace
    exact Subspaces.corson_of_compact embedding.isEmbedding
  · intro h
    have : CompactSpace X := h.out.1
    have : T2Space X := h.out.2.1
    have : CompactSpace (Space X) := compact
    have : EberleinCompactSpace (OnePoint (Tag X)) := fort_eberleinCompact
    have : CorsonCompactSpace (OnePoint (Tag X)) := eberleinCompact_corsonCompact
    have : CorsonCompactSpace (X × OnePoint (Tag X)) := corsonCompactSpace_prod
    exact Subspaces.corson_of_compact IsEmbedding.subtypeVal

end TopologyByExample.UncountableDuplicate
