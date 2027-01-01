/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.CompactTests
public import TopologyByExample.Theorems.AlphaCompactTestsSelection
public import TopologyByExample.Theorems.AlphaTypeThreeDelta
import TopologyByExample.Theorems.DeltaSetSpaceLocal
import TopologyByExample.Theorems.QuotientPointProperties

/-!
# The partial dichotomy from α₃ on compact subspaces

Hereditary realcompactness gives α₃ on every compact subspace.
The same works in completely normal R₀ Δ-spaces. In each case
the k-Menger strategy yields the partial dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.Alpha.Transversal

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A second route through compact tests, without any first countability
assumption on the compacta. -/
theorem CoversConvergence.partial_of_compact_three (h : CoversConvergence (X := X) IsCompact)
    (hk : ∀ K : Set X, IsCompact K → Space .three K) : PartialTransversalDichotomy X :=
  h.partialDichotomy.mpr fun K hi ↦ partial_of_three (hk K hi)

/-- Hereditary realcompactness supplies the local α₃ property. -/
theorem partial_of_realcompact [HereditarilyRealcompactSpace X]
    (h : Wins .compact .fin .history X) : PartialTransversalDichotomy X := by
  have : RealcompactSpace X := realcompact_of_hereditary
  apply (strategic_regular h).partial_of_compact_three
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : HereditarilyRealcompactSpace K := hereditaryRealcompact_of_embedding IsEmbedding.subtypeVal
  exact three_of_hereditary_realcompact_local

/-- Compact Δ-spaces of the indicated separation class have α₃ as well. -/
theorem partial_of_delta [CompletelyNormalSpace X] [R0Space X] (hd : DeltaSetSpace X)
    (h : Wins .compact .fin .history X) : PartialTransversalDichotomy X := by
  apply (strategic_regular h).partial_of_compact_three
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact three_of_delta_type (hd.subtype K) fun y ↦
    ⟨univ, mem_univ y, isCompact_univ, by rw [nhdsSet_univ]; infer_instance⟩

end TopologyByExample.Alpha.Transversal
