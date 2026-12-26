/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.PreserveSuccessor
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Successors
public import TopologyByExample.Forcing.Capture.Steps.Branch.Chain
public import TopologyByExample.Forcing.Capture.Steps.Branch.Mixing
public import TopologyByExample.Forcing.Capture.Frame.Rank.FanTrace

/-!
# Preservation for fan and tree steps

For a fan only Borel limits at each stem are needed. For a marked tree
we use the panel for Borel projection, and the choice of this step must
ensure preservation of the trace chain condition by the tree forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.Preserved

open TransitiveModel CaptureTraces CaptureProjection CaptureLocate CaptureFrame
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true} {j f X S U Y n : ZFSet.{u}}
  {I : C.Iter f (insert j j)}

/-- A fan with Borel limits preserves the induction hypotheses. -/
theorem fan (h : Preserved I.prev X) (p : Presentation I X) (B : Link I n U Y)
    (hl : ∀ G, ∀ hg : IsGeneric I.prev.poset G, ∀ m ∈ ZFSet.omega,
      CaptureRank.Limits (B.system hg) X m) : Preserved I X := by
  have hx := p.vertices
  refine h.successor p (CaptureBranch.fan_ccc B h.ccc) (Mixes.of_fan B.table B.eq)
    B.answers ?_ (fan_detects B hx) ?_
  · exact fun hs m hm ↦ fan_projects B hs hx hm (fun _ hg ↦ (h.full _ hg).ccc)
      fun _ hg ↦ hl _ hg m hm
  intro G hg
  have hp := I.prev_generic hg
  have hv : M.carrier ⊆ (M.extend _ hp).carrier := subset_genericExtension _ hp.one_mem
  have ht := h.full _ hp
  have hr := CaptureFan.System.linkedProjection (hv hx) ht.ccc (hl _ hp)
  exact Full.of_eq (B.extension hg) (ht.linked (hv hx) hr (B.generic hg))

/-- A tree step is taken only when the tree preserves the trace chain condition. -/
theorem tree (h : Preserved I.prev X) (p : Presentation I X) (B : CaptureBranch.Link I U Y)
    (hb : Base M.carrier X S)
    (hl : ∀ G, ∀ hg : IsGeneric I.prev.poset G, CaptureBranch.Panel (M.extend _ hg).carrier
      (aleph1In M.carrier) (apply (val G U) (aleph1In M.carrier)) S
      (tests (M.extend _ hg).carrier X S) (val G U))
    (ht : ∀ G, ∀ hg : IsGeneric I.prev.poset G, ∀ L, ∀ he : IsGeneric (B.system hg).poset L,
      TraceCCC ((M.extend _ hg).extend _ he).carrier X) : Preserved I X := by
  have hx := p.vertices
  refine h.successor p B.ccc (B.table.mixes B.eq) B.answers ?_ (tree_detects B B.ccc hx) ?_
  · exact fun hs m hm ↦ tree_projects B hs hx hm
      (fun _ hg ↦ hb.lift (subset_genericExtension _ hg.one_mem))
      (fun _ hg ↦ (h.full _ hg).sections) hl
  intro G hg
  have hp := I.prev_generic hg
  have hv : M.carrier ⊆ (M.extend _ hp).carrier := subset_genericExtension _ hp.one_mem
  exact Full.of_eq (B.extension hg) ((h.full _ hp).fixed (hv hx)
    ((B.system hp).fixed (B.generic hg)) (ht _ hp _ (B.generic hg)))

end TopologyByExample.Forcing.CaptureWide.Preserved
