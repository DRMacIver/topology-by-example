/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Reflect
public import TopologyByExample.Forcing.Capture.Steps.Branch.GuideRows
public import TopologyByExample.Forcing.Capture.Iteration.Pure.GuideAnswers
public import TopologyByExample.Forcing.Capture.Iteration.Pure.TreeValue

/-!
# Pure answers at a tree stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H K : Set ZFSet.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X a b c x t s T E F Y S L D : ZFSet.{u}}

namespace Link

variable {I : C.Iter f (insert j j)} (B : Link I U X)

open CaptureEvents

/-- At a marked tree, the tags represent the regions recognized by the guide. -/
theorem guideTags (hg : IsGeneric I.prev.poset G) (hk : k ∈ C.indices) :
    GuideTags I hg (B.system hg).poset (lastRegion M G X j) k
      (Marks (aleph1In M.carrier) (B.guide hg k)) :=
  (B.lastMap hg).guideTags hk (fun _ hξ ↦ (B.table.valid hg hk hξ).2)
    (fun _ hp hs ↦ B.table.tag hg hk hp hs)

/-- The pure value at the given guide is exactly the existence of a
matching successor condition forcing the event with prefix in the filter. -/
theorem value_iff (hg : IsGeneric I.prev.poset G) (hs : IsFunction s)
    (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code I.poset T E) :
    (B.system hg).Value (B.guide hg n) (B.pull hg T E) t ↔
    ∃ p ∈ I.poset.P, restrict p j ∈ G ∧ Matches j (insert j j) s p C.indices ∧
      CaptureEvents.Forces I.poset E p t :=
  (B.dense hg).value_iff (B.guideTags hg hn) hs hn hsn hT ht hE

/-- A marked region forcing a slice gives a matching witness. -/
theorem witness_of_value (hg : IsGeneric I.prev.poset G) (hs : IsFunction s)
    (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code I.augmented T E)
    (hy : y ∈ (C.sys.tail I.mem).P) (hys : y ⊆ s)
    (hv : (B.system hg).Value (B.guide hg n) (B.pull hg T (I.slice y T E)) t) :
    I.Witness j G s E t := by
  obtain ⟨p, hp, hu, hm, hf⟩ :=
    (B.value_iff hg hs hn hsn hT ht (I.slice_code hy hT hE)).mp hv
  exact ⟨p, hp, hu, hm, y, hy, hys, I.forces_of_slice hE hf⟩

include B in
/-- A tree row supplies pure answers over its preceding cut. -/
theorem answers (hc : C.Sound f (insert j j)) : Answers I.prev I := by
  refine Answers.of_guides hc fun G hg ↦ ⟨_, _, B.dense hg, fun n hn ↦ ?_⟩
  exact ⟨_, (B.table.tree.data _ hg).decisions hn, (B.guideTags hg hn).tag⟩

end Link


end TopologyByExample.Forcing.CaptureBranch
