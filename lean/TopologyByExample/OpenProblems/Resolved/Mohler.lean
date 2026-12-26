/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Spaces.Hoehn.Atriodic
import TopologyByExample.Spaces.Hoehn.Obstruction
import TopologyByExample.Spaces.Hoehn.Surjection
import TopologyByExample.Spaces.Hoehn.Tree

/-!
# Mohler's question on weakly chainable continua

TBE-OP-0342, Lewis, *Open Problems in Topology II*, Chapter 34, Question 7.
We use a five-arm variant of the construction of L. C. Hoehn, *A non-chainable
plane continuum with span zero*, Fund. Math. 211 (2011), 149–174.
The required weak chainability follows directly by synchronization of paths.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.HoehnExample

open Opit2Ch18To37 Hoehn

private theorem continuum : IsMetricContinuum Space :=
  ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

private theorem weakly_chainable : IsWeaklyChainableContinuum Space := by
  obtain ⟨g, f, hf⟩ := continuous_image
  let := intervalMetric g
  let : Nontrivial (IntervalLimit g) := hf.nontrivial
  refine ⟨continuum, IntervalLimit g, intervalMetric g, f,
    ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩, ?_⟩,
    f.continuous, hf⟩
  intro ε hε
  obtain ⟨q, hq, hs⟩ := interval_fibres g ε hε
  exact ⟨q, q.continuous, hq, fun _ x y hx hy ↦ hs x y (hx.trans hy.symm)⟩

private theorem no_triod : IsAtriodicContinuum Space := by
  refine ⟨continuum.1, ?_⟩
  rintro K hk hc ⟨_, C, U, V, W, _, hC, _, hU, hV, hW, hu, hv, hw, huv, huw, hvw, he⟩
  exact atriodic hk hc hC.isPreconnected hU hV hW hu hv hw huv huw hvw he

/-- A weakly chainable atriodic tree-like metric continuum need not be chainable. -/
theorem mohler : ¬ MohlerWeaklyChainableAtriodicTreeLikeIsChainable := by
  let := metric
  intro h
  have hc := h Space weakly_chainable no_triod ⟨continuum, tree_refinements⟩
  obtain ⟨ε, hε, hq⟩ := large_fibre
  obtain ⟨q, hq', _, hs⟩ := hc.2 ε hε
  obtain ⟨x, y, he, hxy⟩ := hq ⟨q, hq'⟩
  exact hxy.not_gt (hs (q y) x y he rfl)

end TopologyByExample.OpenProblems.Solutions.HoehnExample
