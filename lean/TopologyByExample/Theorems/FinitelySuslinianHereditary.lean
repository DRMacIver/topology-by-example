/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FinitelySuslinianSubcontinua
import TopologyByExample.Theorems.DenseConnectedSubspaces
import TopologyByExample.Theorems.SparseTwin007

/-!
# Hereditary local connectedness from finite Suslinianity

The closure of a connected subset is a subcontinuum. It is locally
connected by finite Suslinianity, hence locally path connected by
completeness. The dense connected subset theorem then removes the
closedness hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {S T : Set X}

/-- A connected set with compact finitely Suslinian closure is locally
connected, even if the set itself is not closed. -/
theorem locallyConnectedSpace_of_isFinitelySuslinian_closure
    (h : IsFinitelySuslinian (closure T)) (hk : IsCompact (closure T))
    (hc : IsPreconnected T) : LocallyConnectedSpace T := by
  let : CompactSpace (closure T) := isCompact_iff_compactSpace.mp hk
  let : LocallyConnectedSpace (closure T) := h.locallyConnectedSpace hk hc.closure
  let : LocallyPathConnectedSpace (closure T) :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  let : PreconnectedSpace T := isPreconnected_iff_preconnectedSpace.mp hc
  exact locallyConnectedSpace_of_dense_finitelySuslinian h.univ
    (IsEmbedding.inclusion subset_closure).isInducing
    ((denseRange_inclusion_iff subset_closure).mpr Subset.rfl)

/-- Every connected subset of a compact finitely Suslinian space is
locally connected. -/
theorem IsFinitelySuslinian.locallyConnectedSpace_of_subset (h : IsFinitelySuslinian S)
    (hk : IsCompact S) (ht : T ⊆ S) (hc : IsPreconnected T) : LocallyConnectedSpace T := by
  have hs := closure_minimal ht hk.isClosed
  exact locallyConnectedSpace_of_isFinitelySuslinian_closure (h.mono hs)
    (hk.of_isClosed_subset isClosed_closure hs) hc

/-- The hereditary local connectedness assertion on the subtype. -/
theorem IsFinitelySuslinian.hereditarilyLocallyConnected (h : IsFinitelySuslinian S)
    (hk : IsCompact S) (A : Set S) (hc : IsPreconnected A) : LocallyConnectedSpace A := by
  let : CompactSpace S := isCompact_iff_compactSpace.mp hk
  exact h.univ.locallyConnectedSpace_of_subset isCompact_univ (subset_univ _) hc

end TopologyByExample
