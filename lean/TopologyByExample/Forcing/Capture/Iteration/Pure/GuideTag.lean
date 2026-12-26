/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Tags
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideLink

/-!
# A table of tags for an arbitrary cover

The same entry has the same value over every condition of a fixed
prefix generic. The table represents exactly the conditions in the
corresponding member of the cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

open TransitiveModel CaptureEvents CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G : Set ZFSet.{u}}
  {j f A k s T t E : ZFSet.{u}} {J : C.Iter f (insert j j)} {W : J.prev.poset.Name}
  (B : GuideLink J W A) (hg : IsGeneric J.prev.poset G)
  {Q : ForcingPoset (M.extend _ hg).carrier} (hQ : GuideCover Q C.indices (W.eval hg))

/-- Each guide is exactly the set of values available at its tags. -/
theorem guideTags (hk : k ∈ C.indices) :
    GuideTags J hg Q (B.lastMap hg hQ).read k (fun p ↦ p ∈ apply (W.eval hg) k) :=
  (B.lastMap hg hQ).guideTags hk (fun _ hξ ↦ B.table.table.valid hk hξ hg)
    (fun _ _ hp ↦ B.table.tag hg hk hp)

/-- Forcing by a member of the guide is equivalent to the existence
of a matching witness. -/
theorem value_iff (hs : IsFunction s) (hk : k ∈ C.indices) (hsk : ZFSet.pair j k ∈ s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (he : Code J.poset T E) :
    (∃ p ∈ Q.P, p ∈ apply (W.eval hg) k ∧
      CaptureEvents.Forces Q ((B.lastMap hg hQ).dense.pull T E) p t) ↔
    ∃ q ∈ J.poset.P, restrict q j ∈ G ∧ Matches j (insert j j) s q C.indices ∧
      CaptureEvents.Forces J.poset E q t :=
  (B.lastMap hg hQ).dense.value_iff (B.guideTags hg hQ hk) hs hk hsk hT ht he

end TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink
