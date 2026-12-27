/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Words.Localizes
public import TopologyByExample.Forcing.Capture.Localize.Words.Pointwise
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Preserved

/-!
# Localization from preservation on all shorter prefixes

If all prefixes preserve the trace properties, the remaining
localization hypotheses reduce to the single-step list estimate
and ground localization. Both the exact comparison along a segment
and localization on all finite powers follow.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.Preserved

open TransitiveModel CaptureTraces CaptureWords
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true} {X j f : ZFSet.{u}} {G : Set ZFSet.{u}}
  {J : C.Iter f j} (h : Preserved J X)
  (prev : ∀ k, ∀ hk : k ∈ j, Preserved (J.stage _ hk) X)
  (step : ∀ k, ∀ K : C.Iter f (insert k k), insert k k ⊆ j → CaptureStep.LocalEstimate K X)

include h prev

/-- Every interval starting at the empty cut admits pure Borel projection. -/
theorem hypotheses : LocalizationHypotheses J ∅ X := by
  refine .of_wide h.presentation.vertices h.mixing h.sound ?_
    (fun _ K _ hk ↦ h.answers _ K hk)
  intro k K hk _
  rcases K.ord.eq_or_mem_of_subset J.ord hk with rfl | hkj
  · exact h.below
  exact (prev _ hkj).below

include step

/-- Exact discrepancy estimates on all subintervals. -/
theorem segments : Segments J X := by
  have I := J.initial (empty_mem _) ZFSet.isOrdinal_empty (ZFSet.empty_subset _)
  have hi : PrefixLocalizes I := by
    intro G hg
    rw [I.zero_extension hg]
    exact CreatureQSet.LocalizesIn.refl
  exact (segments_of_seed (h.hypotheses prev) h.presentation.vertices hi
    (fun _ K _ hk ↦ step _ K hk)).zero

/-- The one-step estimates for a preserved iteration yield simultaneous
localization of all Borel words in its generic extension. -/
theorem localizes (hl : Localizes M.carrier M.carrier X) (hg : IsGeneric J.poset G) :
    Localizes M.carrier (M.extend _ hg).carrier X := by
  have I := J.initial (empty_mem _) ZFSet.isOrdinal_empty (ZFSet.empty_subset _)
  have hs := h.segments prev step _ I (ZFSet.empty_subset _)
  exact hs.localizes (h.hypotheses prev) h.presentation.vertices hl h.descends hg (h.full _ hg).ccc

end TopologyByExample.Forcing.CaptureWide.Preserved
