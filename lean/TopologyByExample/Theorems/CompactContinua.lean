/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.DeltaSetSpaceCompact
public import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.ClosureSequences
import TopologyByExample.Theorems.Disconnectedness

/-!
# Compact connected subsets in k₁-Hausdorff spaces

For punctiformity it suffices to apply the Hausdorff criteria inside each
compact connected subspace. The cardinality bounds and the Δ property pass
to subspaces, while biconnectedness passes to connected subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.CompactTests.KOneHausdorff

variable {X : Type*} [TopologicalSpace X] [ht : KOneHausdorff X]

private theorem punctiform_of_compact_connected
    (h : ∀ K : Set X, IsCompact K → IsPreconnected K → T2Space K → PunctiformSpace K) :
    PunctiformSpace X := by
  constructor
  intro K hk hp
  have := isCompact_iff_compactSpace.mp hk
  have := Subtype.preconnectedSpace hp
  have := h K hk hp (ht.out K hk)
  exact K.subsingleton_coe.mp (subsingleton_of_univ_subsingleton
    (PunctiformSpace.out (univ : Set K) isCompact_univ isPreconnected_univ))

/-- The Δ property makes each compact Hausdorff subspace scattered. -/
theorem punctiform_of_deltaSetSpace (h : DeltaSetSpace X) : PunctiformSpace X := by
  apply punctiform_of_compact_connected
  intro K hk _ _
  have := isCompact_iff_compactSpace.mp hk
  have hd : DeltaSetSpace K :=
    DeltaSetSpace.of_injective continuous_subtypeVal Subtype.val_injective h
  have : ScatteredSpace K := hd.scattered
  exact PolishSpaces.totallyDisconnected_punctiform

/-- A nondegenerate compact Hausdorff continuum has size at least the continuum. -/
theorem punctiform_of_small (h : #X < 𝔠) : PunctiformSpace X :=
  punctiform_of_compact_connected fun K _ _ _ ↦
    ClosureSequences.small_punctiform ((mk_subtype_le (fun x : X ↦ x ∈ K)).trans_lt h)

/-- A compact subspace is countable and Hausdorff, so it is punctiform. -/
theorem punctiform_of_compactSetsCountable (h : CompactSetsCountable X) :
    PunctiformSpace X := by
  apply punctiform_of_compact_connected
  intro K hk _ _
  have : Countable K := (h K hk).to_subtype
  exact CompactSetsCountable.punctiform CompactSetsCountable.of_countable

/-- Each compact connected subspace is itself biconnected and Hausdorff. -/
theorem punctiform_of_biconnected [BiconnectedSpace X] : PunctiformSpace X := by
  apply punctiform_of_compact_connected
  intro K _ hp _
  have : BiconnectedSpace K := biconnectedSpace_of_isPreconnected hp
  exact PolishSpaces.biconnected_t2_punctiform

end TopologyByExample.CompactTests.KOneHausdorff
