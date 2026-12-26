/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Presented
public import TopologyByExample.Forcing.Capture.Steps.Wide.ConePanel
public import TopologyByExample.Forcing.Capture.Steps.Wide.ConeTest
public import TopologyByExample.Forcing.Capture.Steps.Wide.FanTest
public import TopologyByExample.Forcing.Capture.Steps.Wide.GoodCone
public import TopologyByExample.Forcing.Capture.Steps.Wide.GoodFan
public import TopologyByExample.Forcing.Capture.Steps.Wide.GoodTree
public import TopologyByExample.Forcing.Capture.Steps.Wide.GuideRowsLift
public import TopologyByExample.Forcing.Capture.Steps.Wide.Orders
public import TopologyByExample.Forcing.Capture.Steps.Wide.ResolutionLift

/-!
# Fans, trees and positive cones as steps of the iteration

Each order satisfies `Guides`. The original and enlarged preparations have the same
countable ground data. Their intermediate extensions agree about countable sets and
about the chain condition of old orders, so the same guides can be used for the
estimates after enlarging the preparation.

This file was written by Codex and Claude (AI models by OpenAI and Anthropic) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.Guides

open TransitiveModel

open CaptureTraces CaptureIteration CaptureBranch CaptureStart CaptureFrame

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}} {X S W : ZFSet.{u}}

/-- Fans of filters which measure the tests at every node. -/
theorem fan {m} (F : CaptureFan.System V.carrier) (hm : Numbering V.carrier m)
    (rows : GuideRows (aleph1In V.carrier) W fun d p ↦ p ∈ F.poset.P ∧ F.Stem p (apply m d))
    (nodes : ∀ s ∈ finSeqs ZFSet.omega,
      Capture.Trace.NodeFilter M V.carrier S (tests V.carrier X S) (F.fan s)) :
    Guides M V X S W F.poset where
  cover := CaptureFan.System.cover hm omega_subset_aleph1In rows
  small _ hw := .of_order aleph1In_mem hw (CaptureFan.System.cover hm omega_subset_aleph1In rows)
    (fun _ hd ↦ CaptureFan.System.nonempty hm rows hd) F.size_reals
  ccc _ := isSigmaCentredIn_implies_hasCCC _ F.isSigmaCentred
  transfer h a hv hn hb hf hl := by
    obtain ⟨J, -, r, f⟩ := rows.fan_system h a.toFixedCounts (hb.lift hv) hf.sections nodes
    exact ⟨_, .fan J hn (hb.lift h.sub) hl (hm.mono a.sub) omega_subset_aleph1In r f⟩

/-- Trees with countable levels, when the filters of the panel measure the tests. -/
theorem tree {U} (H : CaptureBranch.Data V.carrier (aleph1In V.carrier) U)
    (rows : GuideRows (aleph1In V.carrier) W (Valid V.carrier (aleph1In V.carrier) U))
    (panel : Panel V.carrier (aleph1In V.carrier) (apply U (aleph1In V.carrier))
      S (tests V.carrier X S) U)
    (lists : AllLists M V.carrier (aleph1In V.carrier) S (tests V.carrier X S) U)
    (trace : ∀ G, ∀ hg : IsGeneric H.poset G, TraceCCC (V.extend _ hg).carrier X) :
    Guides M V X S W H.poset where
  cover := H.cover rows
  small hc hw := .of_order aleph1In_mem hw (H.cover rows)
    (fun _ hd ↦ ⟨_, (rows hd).mpr (H.top hd)⟩) (H.system.size_reals hc)
  ccc _ := H.system.ccc
  transfer h a hv hn hb hf hl := by
    have b := hb.lift hv
    have k := a.toFixedCounts
    have J := H.lift a
    exact ⟨_, .tree J hn (hb.lift h.sub) hl (rows.tree_lift H k) (panel.lift_tests k b hf.sections)
      (lists.lift h k b hf.sections) (H.system.trace_lift a b.mem_X trace J.system)⟩

/-- Positive Borel sets of tuples from `X`. -/
theorem cone {n} (D : PositiveCone V.carrier X n) (hp : D.Panel M (aleph1In V.carrier) W) :
    Guides M V X S W D.poset where
  cover := hp.cover
  small hc _ := .cone hc hp
  ccc hf := D.ccc hf.ccc
  transfer h a hv hn hb _ hl := ⟨_, .cone (D.lift a.toFixedCounts) hn
    ((hb.lift h.sub).lift hn).reals hl (hp.lift h a.toFixedCounts hv hn)⟩

end TopologyByExample.Forcing.CaptureWide.Guides
