/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Spaces.WidelyConnected.Complete

/-!
# A widely connected complete metric space

Lipham answered the Erdős–Cook question in *Widely-connected sets in the
bucket-handle continuum*, Theorem 4, arXiv:1608.00292. Here the endpoint-graph
method gives a Polish subspace of a compact suspension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions

/-- TBE-OP-1189. A complete compatible metric on the residual suspension. -/
theorem cookWidelyConnectedCompleteMetricSpace :
    HoustonAndNadlerContinua.CookWidelyConnectedCompleteMetricSpace := by
  let := upgradeIsCompletelyMetrizable LiphamSuspension.Space
  refine ⟨LiphamSuspension.Space, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩
  exact fun S hc hn ↦ WidelyConnectedSpace.dense_of_preconnected S hc.isPreconnected
    hn.not_subsingleton

end TopologyByExample.OpenProblems.Solutions
