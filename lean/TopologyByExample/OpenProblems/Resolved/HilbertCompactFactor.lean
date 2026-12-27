/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactDualAction
import TopologyByExample.Theorems.Banach.CompactAction.HilbertFactor

/-!
# A compact metrizable factor of a Hilbert action

The weak Hilbert ball under the discrete orthogonal group has a factor
admitting no Hilbert model. The quotient collapses the closed ball of
radius 9/25.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.Banach TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Resolved.CompactAction

/-- TBE-OP-2406. Compact metrizable Hilbert-representable group spaces
are not closed under equivariant continuous surjections. -/
theorem op2406 : ¬ MegrelishviliHilbertRepCompactMetricGSpacesClosedUnderFactors := by
  intro h
  obtain ⟨G, X, Y, _, _, _, _, a, b, q, hg, ht, hx, mx, hy, my, ha, hm, hb, hq, hs, he, hn⟩ :=
    HilbertFactor.exists_factor
  have hX : IsHilbertCompactGSpace a := hilbertCompact_iff.mpr ⟨hx, inferInstance, ha, hm⟩
  have hY := h G X Y a b q hg ht mx my hy inferInstance hX hb hq hs he
  exact hn (hilbertCompact_iff.mp hY).2.2.2

end TopologyByExample.OpenProblems.Resolved.CompactAction
