/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Solutions.TbeOp0153

/-!
# TBE-OP-0421: Michael's selection theorem fails for convex `G_δ` targets

Filippov's counterexample (Comment. Math. Univ. Carolin. 45 (2004), 735–737), in the
product-of-simplices variant formalized in `Solutions/TbeOp0153.lean`, refutes both
`MichaelSelectionConvexGDelta` and its compact-metric variant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0421

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.TbeOp0153

/-- Convexity in the `t • x + (1 - t) • y` form, from the `(1 - t) • x + t • y` form. -/
theorem convex_swap {V : Type} [AddCommGroup V] [Module ℝ V] {C : Set V}
    (h : RecentProgress2.IsRealConvex C) : Opit1GeneralContinuaAlgCp.IsRealConvex C := by
  intro x hx y hy t h0 h1
  have := h x hx y hy (1 - t) (by linarith) (by linarith)
  simpa [sub_sub_cancel] using this

/-- Verified resolution of TBE-OP-0421. -/
public theorem disproved : ¬ Opit1GeneralContinuaAlgCp.MichaelSelectionConvexGDelta := by
  intro h
  exact not_exists_selection (h simplexProd B inferInstance inferInstance inferInstance Y
    (convex_swap isRealConvex_Y) isGδ_Y Φ isLscMultimap_Φ
    fun x => ⟨Φ_nonempty x, isClosed_Φ x, convex_swap (isRealConvex_Φ x)⟩)

/-- The compact metrizable variant (Remark 3.5) fails by the same example. -/
public theorem disproved_compactMetric :
    ¬ Opit1GeneralContinuaAlgCp.MichaelSelectionConvexGDeltaCompactMetric := by
  intro h
  exact not_exists_selection (h simplexProd B inferInstance inferInstance inferInstance Y
    (convex_swap isRealConvex_Y) isGδ_Y Φ isLscMultimap_Φ
    fun x => ⟨Φ_nonempty x, isClosed_Φ x, convex_swap (isRealConvex_Φ x)⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0421
