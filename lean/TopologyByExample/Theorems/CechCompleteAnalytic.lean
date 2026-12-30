/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CechCompleteCoordinates
public import TopologyByExample.Theorems.CompactlyAnalyticGroupable
import Mathlib.Topology.MetricSpace.Polish

/-!
# Lindelöf Čech-complete spaces are K-analytic

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open unitInterval

namespace TopologyByExample

/-- A Lindelöf Čech-complete space embeds as a closed subspace of the
product of a Polish space with a compact cube. -/
theorem CompactlyAnalytic.of_cechComplete_lindelof {X : Type*} [TopologicalSpace X]
    [CechCompleteSpace X] [LindelofSpace X] : CompactlyAnalytic X := by
  obtain ⟨f, hf⟩ := CechCompleteSpace.exists_closedEmbedding X
  have h := CompactlyAnalytic.of_polish (X := ℕ → ℝ) ⟨inferInstance, inferInstance⟩
  exact (h.prod (CompactlyAnalytic.of_sigmaCompact (X := C(X, I) → I))).of_isClosedEmbedding hf

end TopologyByExample
