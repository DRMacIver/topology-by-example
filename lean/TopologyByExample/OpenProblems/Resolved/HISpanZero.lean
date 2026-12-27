/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Theorems.HISpanZero.Chainable
import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37

/-!
# The two span-zero questions of Hoehn, Oversteegen and Tymchatyn

Theorem 1 of L. C. Hoehn and L. G. Oversteegen, A complete classification of
homogeneous plane continua, Acta Math. 216 (2016), settles the general case and
therefore the planar case of Problem 1.7. We apply the interval-map conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions

private theorem span_zero_of_equal_ranges {X : Type} [MetricSpace X]
    (h : RecentProgress3Part2.HasSpanZero X) : HISpanZero.SpanZero X := by
  intro Z hk hc he
  obtain ⟨p, hp⟩ := hc.nonempty
  obtain ⟨q, hq, hqp⟩ := he.ge (mem_image_of_mem _ hp)
  by_cases hne : q = p
  · exact ⟨p, hp, hne ▸ hqp⟩
  have : Nontrivial Z := ⟨⟨q, hq⟩, ⟨p, hp⟩, fun h ↦ hne (congrArg Subtype.val h)⟩
  have : CompactSpace Z := isCompact_iff_compactSpace.mp hk
  have : ConnectedSpace Z := isConnected_iff_connectedSpace.mp hc
  let v : Z → X × X := Subtype.val
  have hv : Continuous v := continuous_subtypeVal
  have hZ : IsMetricContinuum Z :=
    ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩
  have he' : range (Prod.fst ∘ v) = range (Prod.snd ∘ v) := by
    rw [range_comp, range_comp]
    simpa only [v, Subtype.range_coe] using he
  obtain ⟨a, ha⟩ := h.2 Z hZ _ _ (continuous_fst.comp hv) (continuous_snd.comp hv) he'
  exact ⟨a.val, a.property, ha⟩

open RecentProgress3Part2

/-- TBE-OP-0350. A hereditarily indecomposable metric continuum of span zero
is chainable. -/
theorem hoehnOversteegenTymchatynHereditarilyIndecomposableSpanZeroChainable :
    HoehnOversteegenTymchatynHereditarilyIndecomposableSpanZeroChainable := by
  intro X _ hn hs
  have := hn.1.1
  have := hn.1.2.1
  have := hn.1.2.2.1
  have hf := (HISpanZero.spanZero_iff_fineIntervals (Bellamy.nested_of_hi hn)).mp
    (span_zero_of_equal_ranges hs)
  refine ⟨hs.1, ?_⟩
  intro ε hε
  obtain ⟨g, hg, hg', hsmall⟩ := hf ε hε
  exact ⟨g, hg, hg', fun _ a b ha hb ↦ hsmall a b (ha.trans hb.symm)⟩

/-- TBE-OP-0516. The same conclusion holds in particular in the plane. -/
theorem hoehnOversteegenTymchatynPlanarHereditarilyIndecomposableSpanZeroChainable :
    HoehnOversteegenTymchatynPlanarHereditarilyIndecomposableSpanZeroChainable :=
  fun X _ _ ↦ hoehnOversteegenTymchatynHereditarilyIndecomposableSpanZeroChainable X

end TopologyByExample.OpenProblems.Solutions
