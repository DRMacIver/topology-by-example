/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureStep.Present
public import TopologyByExample.Forcing.CaptureStep.GuideTrees
public import TopologyByExample.Forcing.CaptureBranch.Answers
public import TopologyByExample.Forcing.CaptureFrame.Frame

/-!
# A slalom for the passage from a prefix to its successor

For each family of Borel words on the successor forcing and a fixed
pattern, one slalom in the prefix model suffices for all tuples.
It may be replaced by any ground slalom covering all but finitely many
of its relevant pairs. The resulting implications hold for every
column on a cone at the prescribed guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep

open TransitiveModel CaptureTraces CaptureFrame CaptureBorel
open CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X S A U Z n j d f : ZFSet.{u}} {J : C.Iter f (insert j j)}

/-- Fan stages supply the required slalom from the node filters at
each stem, for either choice of guide width. -/
theorem fan (link : Link J n U A) (base : Base M.carrier X S)
    (traces : ∀ G, ∀ hG : IsGeneric J.prev.poset G, Traces (M.extend _ hG).carrier X)
    (nodes : ∀ G, ∀ hG : IsGeneric J.prev.poset G, ∀ s ∈ finSeqs ZFSet.omega,
      Capture.Trace.NodeFilter M.carrier (M.extend _ hG).carrier S
        (tests (M.extend _ hG).carrier X S) ((link.system hG).fan s)) :
    LocalEstimate J X := by
  refine LocalEstimate.of_guides base.mem_X fun G hG ↦ ⟨_, _, link.dense hG, fun k hk ↦ ?_⟩
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have ht := traces _ hG
  refine ⟨_, GuideEstimate.fan (link.system hG) hv (base.lift hv) ht.ccc ht.sections
    (nodes _ hG) (link.table.numbering.stem_at k), fun p hp hs ↦ ?_⟩
  obtain ⟨ξ, hξ, eq⟩ := link.table.tag hG hk hp hs
  have hent := (mem_entries (V := M.carrier) (wide := wide)).mpr ⟨hk, hξ⟩
  exact ⟨_, hξ, fun u hu ↦
    (lastTree_push (J.prev.mem_iff.mp (hG.subset hu)) J.last_mem hent).trans eq⟩

/-- Marked regions use the same comparison with a tag. The intrinsic
word estimate comes from the family of guides on the tree. -/
theorem tree {C : Plan M.carrier true} {J : C.Iter f (insert j j)}
    (link : CaptureBranch.Link J U A) (base : Base M.carrier X S)
    (sections : ∀ G, ∀ hG : IsGeneric J.prev.poset G, Sections (M.extend _ hG).carrier X)
    (panel : ∀ G, ∀ hG : IsGeneric J.prev.poset G, CaptureBranch.Panel (M.extend _ hG).carrier
      (aleph1In M.carrier) (apply (val G U) (aleph1In M.carrier)) S
      (tests (M.extend _ hG).carrier X S) (val G U))
    (lists : ∀ G, ∀ hG : IsGeneric J.prev.poset G,
      CaptureBranch.AllLists M.carrier (M.extend _ hG).carrier (aleph1In M.carrier) S
        (tests (M.extend _ hG).carrier X S) (val G U)) :
    LocalEstimate J X := by
  refine LocalEstimate.of_guides base.mem_X fun G hG ↦ ⟨_, _, link.dense hG, fun k hk ↦ ?_⟩
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  refine ⟨_, GuideEstimate.tree (link.system hG) hv (base.lift hv) (sections _ hG)
    (panel _ hG) (lists _ hG) hk, fun p hp hs ↦ ?_⟩
  obtain ⟨ξ, hξ, eq⟩ := link.table.tag hG hk hp hs
  have hent := (mem_entries (V := M.carrier) (wide := true)).mpr ⟨hk, hξ⟩
  exact ⟨_, hξ, fun u hu ↦
    (CaptureBranch.last_push (J.prev.mem_iff.mp (hG.subset hu)) J.last_mem hent).trans eq⟩

/-- The estimate for a scheduled fan step. -/
theorem successor {C : Plan M.carrier} {R : Requirement.{u}}
    (a : Criterion M X S R Z) (o : Origin C X) (B : C.Built R Z d f (insert j j)) :
    LocalEstimate B.iter X := by
  obtain ⟨n, U, A, hserved, link⟩ := B.link
  have ht G (hG : IsGeneric B.iter.prev.poset G) := a.traces o (B.stage j (ZFSet.mem_insert _ _)) hG
  exact fan link a.base ht fun G hG ↦ a.filters link hserved hG (ht G hG)

end TopologyByExample.Forcing.CaptureStep
