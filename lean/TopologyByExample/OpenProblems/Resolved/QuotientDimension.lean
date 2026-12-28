/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0316

/-!
# Dimensions of regular quotients of separable metrizable spaces

Such a quotient is Lindelöf, so its three dimensions satisfy
`dim ≤ ind ≤ Ind`. A single strict inequality between the extreme terms
detects every failure of coincidence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.QuotientDimension

open Solutions.TbeOp0316 Solutions.TbeOp1242

private theorem lindelof {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [SeparableSpace X] [MetrizableSpace X] {q : X → Y} (hq : IsQuotientMap q) :
    LindelofSpace Y := by
  let := metrizableSpaceMetric X
  have := UniformSpace.secondCountable_of_separable X
  exact LindelofSpace.of_continuous_surjective hq.continuous hq.surjective

/-- The counterexample sought in TBE-OP-2943 exists exactly if the uniform
dimension coincidence in TBE-OP-1221 fails. -/
public theorem op2943_iff_not_op1221 :
    RecentProgress2.DelistathisWatsonQuotientSeparableMetricDimNeqInd ↔
      ¬ Opit2Ch57To70.ChatyrkoQuotientSeparableMetricUid := by
  constructor
  · rintro ⟨X, Y, _, _, q, hs, hm, hr, ht, hq, n, hd, hi⟩ h
    have := lindelof hq
    obtain ⟨h₁, h₂⟩ := h X Y hs hm hr ht q hq
    exact hi ((h₂ n).mp ((h₁ n).mp (cozero_iff.mpr hd)))
  · intro h
    by_contra hn
    apply h
    intro X Y _ _ hs hm hr ht q hq
    have := lindelof hq
    have hle (n : ℕ) (hd : CoveringDimLe n Y) : LargeInductiveDimLe n Y := by
      by_contra hi
      exact hn ⟨X, Y, _, _, q, hs, hm, hr, ht, hq, n, hd, hi⟩
    constructor
    · intro n
      rw [cozero_iff]
      exact ⟨fun hd ↦ smallInductiveDimLe_of_largeInductiveDimLe (hle n hd), dim_of_small⟩
    · intro n
      exact ⟨fun hi ↦ hle n (dim_of_small hi), smallInductiveDimLe_of_largeInductiveDimLe⟩

end TopologyByExample.OpenProblems.Resolved.QuotientDimension
