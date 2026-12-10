/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2230.Construction

/-!
# TBE-OP-2682: compact-metrizable-valued usc images of `LΣ(≤ ω)`-spaces

We prove `disproved : ¬ Opit2Ch01To17.OkunevLSigmaOmegaCompactMetricValuedUscImage`, a negative
answer to Problem 14 of Okunev's chapter of *Open Problems in Topology II* (the variant of Question
7.5 of Kubiś, Okunev and Szeptycki, Topology Appl. 153 (2006), for maps with compact metrizable
values). The witness of TBE-OP-2230 (`TbeOp2230.Construction`) serves: its map has values with at
most two points, which are compact and metrizable.

No published source recording this answer was found; the argument is the agents' own and may well
be known.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2682

open TopologyByExample.OpenProblems.Opit2Ch01To17 TopologyByExample.OpenProblems.Solutions.TbeOp2230

/-- The image of an `LΣ(≤ ω)`-space under a compact-metrizable-valued upper semicontinuous map need
not be an `LΣ(≤ ω)`-space. -/
theorem disproved : ¬ OkunevLSigmaOmegaCompactMetricValuedUscImage := by
  intro h
  refine not_lSigma_Y (h Xsp Ysp inferInstance inferInstance lSigma_X
    ⟨Φ, iUnion_Φ, fun x => ⟨(Φ_finite x).isCompact, ?_⟩, Φ_usc⟩)
  have := (Φ_finite x).to_subtype
  infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp2682
