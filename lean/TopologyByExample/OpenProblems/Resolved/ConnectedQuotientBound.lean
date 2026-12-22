/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.Theorems.StronglyConnectedCovering
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Operators.CountablePower
import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# A bound on connected locally compact paracompact quotients

The example from the catalogue notes for TBE-OP-3471 is the countable power of
the real line. The obstruction is sigma-compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.ConnectedQuotientBound

/-- The connected metrizable space of real sequences cannot be such a quotient. -/
theorem no_quotient :
    ¬ Opit2Ch57To70.LinConnectedKSpaceQuotientConnectedParacompactLocallyCompact := by
  intro h
  have hk : IsKSpace (ℕ → ℝ) := by
    intro F hF
    refine (CompactlyGeneratedSpace.isClosed_iff_of_t2 F).mpr fun K hK ↦ ?_
    have hc := hK.isClosed.isClosedMap_subtypeVal _ (hF K hK)
    simpa [image_preimage_eq_inter_range] using hc
  obtain ⟨X, t, f, ht, hconn, hp, hl, hq⟩ := h (ℕ → ℝ) inferInstance inferInstance hk
  have : StronglyParacompactSpace X := strong_of_paracompact
  have : LindelofSpace X := SatM.lindelofSpace_of_preconnected_stronglyParacompact
  have : SigmaCompactSpace X := sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace
  have hs := sigmaCompactSpace_of_surjective hq.continuous hq.surjective
  have hn : ¬ CompactSpace ℝ := not_compactSpace_iff.mpr inferInstance
  exact hn (sigmaCompactSpace_pi_nat_iff.mp hs)

end TopologyByExample.OpenProblems.Resolved.ConnectedQuotientBound
