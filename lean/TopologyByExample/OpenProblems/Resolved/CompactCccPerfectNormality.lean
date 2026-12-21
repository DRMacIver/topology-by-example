/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation

/-!
# Compact ccc `T₅` spaces: perfect normality versus hereditary paracompactness

For a compact Hausdorff space with the countable chain condition, perfect normality and
hereditary paracompactness coincide: a perfectly normal compact space is hereditarily
Lindelöf, so each subspace is regular Lindelöf and hence paracompact; conversely a
hereditarily paracompact normal ccc space is perfectly normal. Hence the two frontier
existence questions TBE-OP-4911 and TBE-OP-4912 are equivalent (with the same witnesses).

This file was written by Claude Fable (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open TopologicalSpace Topology Set

namespace TopologyByExample.OpenProblems.Resolved.CompactCccPerfectNormality

open FrontierMined

/-- A compact Hausdorff perfectly normal space is hereditarily paracompact. -/
private theorem hereditarilyParacompactSpace_of_compact_perfectlyNormal {X : Type}
    [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X := by
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  refine ⟨fun S ↦ ?_⟩
  have : LindelofSpace S := inferInstance
  exact paracompactSpace_of_regularSpace_of_lindelofSpace

/-- TBE-OP-4912 is equivalent to TBE-OP-4911: among compact Hausdorff ccc completely normal
spaces, failing hereditary paracompactness is the same as failing perfect normality. -/
public theorem op4912_iff_op4911 :
    CompactHausdorffFrontierCccT5NotHereditarilyParacompact ↔
      CompactHausdorffFrontierCccT5NotPerfectlyNormal := by
  constructor
  · rintro ⟨X, _, hc, ht, hccc, hn, hnot⟩
    refine ⟨X, _, hc, ht, hccc, hn, fun hp ↦ hnot ?_⟩
    exact hereditarilyParacompactSpace_of_compact_perfectlyNormal
  · rintro ⟨X, _, hc, ht, hccc, hn, hnot⟩
    refine ⟨X, _, hc, ht, hccc, hn, fun hp ↦ hnot ?_⟩
    exact CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal hccc

end TopologyByExample.OpenProblems.Resolved.CompactCccPerfectNormality
