/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Words.Scalar
public import TopologyByExample.Forcing.Capture.Iteration.Step.Successor
public import TopologyByExample.Forcing.Capture.Steps.Branch.Mixing

/-!
# Localization through a sequence of wide guide steps

For ordinary localization each row needs mixing, pure decisions and
one list estimate. No projection hypothesis on Borel families occurs
in this statement. The same induction works with parameters if the
corresponding Borel projections are available.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces CaptureFrame CaptureBorel
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {X S U A n i j f : ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j}

/-- One-step data for the localization induction. -/
structure WideStep (K : C.Iter f (insert j j)) (X : ZFSet.{u}) : Prop where
  /-- Simultaneous mixing along the row. -/
  mixes : Mixes K.prev
  /-- One-step pure decisions. -/
  answers : C.Sound f (insert j j) → Answers K.prev K
  /-- A simultaneous word estimate in the previous extension. -/
  estimate : CaptureStep.LocalEstimate K X

namespace WideStep

variable {K : C.Iter f (insert j j)}

/-- The node filters supply the estimate at a fan row. -/
theorem fan (link : Link K n U A) (base : Base M.carrier X S)
    (traces : ∀ G, ∀ hg : IsGeneric K.prev.poset G, Traces (M.extend _ hg).carrier X)
    (nodes : ∀ G, ∀ hg : IsGeneric K.prev.poset G, ∀ s ∈ finSeqs ZFSet.omega,
      Capture.Trace.NodeFilter M.carrier (M.extend _ hg).carrier S
        (tests (M.extend _ hg).carrier X S) ((link.system hg).fan s)) :
    WideStep K X :=
  ⟨Mixes.of_fan link.table link.eq, link.answers, CaptureStep.fan link base traces nodes⟩

/-- The panel of guides supplies the estimate at a marked tree row. -/
theorem tree (link : CaptureBranch.Link K U A) (base : Base M.carrier X S)
    (sections : ∀ G, ∀ hg : IsGeneric K.prev.poset G, Sections (M.extend _ hg).carrier X)
    (panel : ∀ G, ∀ hg : IsGeneric K.prev.poset G, CaptureBranch.Panel (M.extend _ hg).carrier
      (aleph1In M.carrier) (apply (val G U) (aleph1In M.carrier)) S
      (tests (M.extend _ hg).carrier X S) (val G U))
    (lists : ∀ G, ∀ hg : IsGeneric K.prev.poset G,
      CaptureBranch.AllLists M.carrier (M.extend _ hg).carrier (aleph1In M.carrier) S
        (tests (M.extend _ hg).carrier X S) (val G U)) :
    WideStep K X :=
  ⟨link.table.mixes link.eq, link.answers, CaptureStep.tree link base sections panel lists⟩

/-- Forget the extra parameters. -/
theorem scalar (h : WideStep K X) (hx : X ∈ M.carrier) : WideStep K ∅ :=
  ⟨h.mixes, h.answers, h.estimate.scalar hx⟩

end WideStep

/-- The one-step statements on a specified interval. -/
def WideSteps (_J : C.Iter f j) (i X : ZFSet.{u}) : Prop :=
  ∀ k, ∀ K : C.Iter f (insert k k), i ⊆ k → insert k k ⊆ j → WideStep K X

namespace WideSteps

/-- Mixing on the initial part and on each new row suffices for the whole iteration. -/
theorem mixing (h : WideSteps J i X) (mix : Mixing I) : Mixing J := by
  intro k hk
  rcases (J.ord.mem hk).mem_or_subset I.ord with hi | hi
  · exact mix _ hi
  have hkj : insert k k ⊆ j := fun _ ha ↦ (ZFSet.mem_insert_iff.mp ha).elim
    (fun e ↦ e ▸ hk) (fun h ↦ J.ord.isTransitive _ hk h)
  exact (h _ (J.through k hk) hi hkj).mixes

/-- The interval hypotheses, with projections needed only from the initial cut on. -/
theorem hypotheses (h : WideSteps J i X) (mix : Mixing I) (hs : C.Sound f j)
    (proj : ∀ k, ∀ K : C.Iter f k, k ⊆ j → ∀ a, ∀ A : C.Iter f a,
      i ⊆ a → a ⊆ k → ProjectsBorel A K X) :
    LocalizationHypotheses J i X :=
  ⟨h.mixing mix, hs, fun _ K hi hk ↦ (h _ K hi hk).answers (hs.cut hk), proj⟩

/-- Exact bounds with any given parameter space admitting Borel projections. -/
theorem segments (h : WideSteps J i X) (mix : Mixing I) (hs : C.Sound f j)
    (hx : X ∈ M.carrier) (hl : PrefixLocalizes I)
    (proj : ∀ k, ∀ K : C.Iter f k, k ⊆ j → ∀ a, ∀ A : C.Iter f a,
      i ⊆ a → a ⊆ k → ProjectsBorel A K X) :
    SegmentsFrom J i X :=
  segments_of_seed (h.hypotheses mix hs proj) hx hl fun _ K hi hk ↦ (h _ K hi hk).estimate

/-- Scalar estimates with no Borel projection assumption. -/
theorem scalar (h : WideSteps J i X) (hx : X ∈ M.carrier) : WideSteps J i ∅ :=
  fun _ K hi hk ↦ (h _ K hi hk).scalar hx

/-- Simultaneously obtain scalar discrepancy estimates on all subintervals
and ordinary localization in every extension at the upper cut. -/
theorem localizes (h : WideSteps J i X) (hi : i ⊆ j) (mix : Mixing I) (hs : C.Sound f j)
    (hx : X ∈ M.carrier) (hl : PrefixLocalizes I) :
    SegmentsFrom J i ∅ ∧ PrefixLocalizes J := by
  have B := (h.scalar hx).hypotheses mix hs fun _ K _ _ A _ _ ↦ projectsBorel_scalar A K
  have bounds := segments_of_seed B (empty_mem M.carrier) hl
    fun _ K hi hk ↦ ((h _ K hi hk).scalar hx).estimate
  have hp := projection B I (fun _ ha ↦ ha) hi (empty_mem M.carrier)
  exact ⟨bounds, ((bounds _ I (fun _ ha ↦ ha) hi).pointwise hi hp
    ((hs.cut hi).stable rfl I) hl (hs.ccc J) (empty_mem _)).prefixLocalizes (empty_mem _)⟩

end WideSteps

end TopologyByExample.Forcing.CaptureWords
