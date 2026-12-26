/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.Localizing
public import TopologyByExample.Forcing.Capture.Steps.Wide.PreserveLinks
public import TopologyByExample.Forcing.Capture.Iteration.Step.Successor

/-!
# Localization through fan and marked tree rows

Each choice supplies the two conclusions of the successor case in
the localization induction. For fans the same node filters give both
the Borel limits needed for projection and the list estimates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.Localizing

open TransitiveModel CaptureTraces CaptureFrame
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true} {j f X S U Y n : ZFSet.{u}}
  {I : C.Iter f (insert j j)}

/-- A fan with node filters supplies the successor case. -/
theorem fan (h : Localizing I.prev X) (p : Presentation I X) (B : Link I n U Y)
    (hb : Base M.carrier X S)
    (hn : ∀ G, ∀ hg : IsGeneric I.prev.poset G, ∀ s ∈ finSeqs ZFSet.omega,
      Capture.Trace.NodeFilter M.carrier (M.extend _ hg).carrier S
        (tests (M.extend _ hg).carrier X S) ((B.system hg).fan s)) :
    Preserved I X ∧ CaptureStep.LocalEstimate I X := by
  have ht := h.here
  refine ⟨ht.fan p B ?_, CaptureStep.fan B hb (fun _ hg ↦ (ht.full _ hg).toTraces) hn⟩
  intro G hg m hm
  exact CaptureRank.limits (hb.lift (subset_genericExtension _ hg.one_mem))
    (ht.full _ hg).sections hm fun _ hs ↦ (hn _ hg _ hs).limits

/-- A marked tree needs the guide panel, preservation of the trace
chain condition and the intrinsic list estimates at the guides. -/
theorem tree (h : Localizing I.prev X) (p : Presentation I X) (B : CaptureBranch.Link I U Y)
    (hb : Base M.carrier X S)
    (hp : ∀ G, ∀ hg : IsGeneric I.prev.poset G, CaptureBranch.Panel (M.extend _ hg).carrier
      (aleph1In M.carrier) (apply (val G U) (aleph1In M.carrier)) S
      (tests (M.extend _ hg).carrier X S) (val G U))
    (ht : ∀ G, ∀ hg : IsGeneric I.prev.poset G, ∀ L, ∀ he : IsGeneric (B.system hg).poset L,
      TraceCCC ((M.extend _ hg).extend _ he).carrier X)
    (hl : ∀ G, ∀ hg : IsGeneric I.prev.poset G,
      CaptureBranch.AllLists M.carrier (M.extend _ hg).carrier (aleph1In M.carrier) S
        (tests (M.extend _ hg).carrier X S) (val G U)) :
    Preserved I X ∧ CaptureStep.LocalEstimate I X :=
  ⟨h.here.tree p B hb hp ht,
    CaptureStep.tree B hb (fun _ hg ↦ (h.here.full _ hg).sections) hp hl⟩

end TopologyByExample.Forcing.CaptureWide.Localizing
