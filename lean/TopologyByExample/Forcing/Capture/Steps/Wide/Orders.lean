/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Presented
public import TopologyByExample.Forcing.Capture.Steps.Wide.ConeTest
public import TopologyByExample.Forcing.Capture.Steps.Wide.FanTest

/-!
# The three guide families allowed at a mixed stage

This description is semantic. It records the lists and covers required
to transfer a step to a larger preparation, independently of the reason
the step was scheduled.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureTraces CaptureIteration CaptureBranch CaptureFrame

/-- The cases of the mixed iteration, indexed by the order realized by the guides. -/
inductive Guides (M : Set ZFSet.{u}) [TransitiveModel M] (V : CTM.{u})
    (X S W : ZFSet.{u}) : ForcingPoset V.carrier → Prop
  | fan {m} (F : CaptureFan.System V.carrier) (hm : Numbering V.carrier m)
      (rows : GuideRows (aleph1In V.carrier) W
        fun d p ↦ p ∈ F.poset.P ∧ F.Stem p (apply m d))
      (nodes : ∀ s ∈ finSeqs ZFSet.omega,
        Capture.Trace.NodeFilter M V.carrier S (tests V.carrier X S) (F.fan s)) :
      Guides M V X S W F.poset
  | tree {U} (H : Data V.carrier (aleph1In V.carrier) U)
      (rows : GuideRows (aleph1In V.carrier) W (Valid V.carrier (aleph1In V.carrier) U))
      (panel : Panel V.carrier (aleph1In V.carrier) (apply U (aleph1In V.carrier))
        S (tests V.carrier X S) U)
      (lists : AllLists M V.carrier (aleph1In V.carrier) S (tests V.carrier X S) U)
      (trace : ∀ G, ∀ hg : IsGeneric H.poset G, TraceCCC (V.extend _ hg).carrier X) :
      Guides M V X S W H.poset
  | cone {n} (D : PositiveCone V.carrier X n) (hp : D.Panel M (aleph1In V.carrier) W) :
      Guides M V X S W D.poset

namespace Guides

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X S W : ZFSet.{u}} {Q : ForcingPoset V.carrier}

/-- All three cases provide a cover closed under intersections within each guide. -/
theorem cover (h : Guides M V X S W Q) : GuideCover Q (aleph1In V.carrier) W := by
  cases h with
  | fan _ hm rows _ => exact CaptureFan.System.cover hm omega_subset_aleph1In rows
  | tree H rows _ _ _ => exact H.cover rows
  | cone _ hp => exact hp.cover

theorem small (h : Guides M V X S W Q) (hc : CHIn V.carrier) (hw : W ∈ V.carrier) :
    SmallCover V.carrier (aleph1In V.carrier) W := by
  have he := h.cover
  cases h with
  | fan F hm rows _ =>
    exact .of_order aleph1In_mem hw he (fun _ hd ↦ CaptureFan.System.nonempty hm rows hd)
      F.size_reals
  | tree H rows _ _ _ =>
    exact .of_order aleph1In_mem hw he (fun _ hd ↦ ⟨_, (rows hd).mpr (H.top hd)⟩)
      (H.system.size_reals hc)
  | cone _ hp => exact .cone hc hp

theorem ccc (h : Guides M V X S W Q) (hf : Full V.carrier X) : HasCCC V.carrier Q := by
  cases h with
  | fan F _ _ _ => exact isSigmaCentredIn_implies_hasCCC _ F.isSigmaCentred
  | tree H _ _ _ _ => exact H.system.ccc
  | cone D _ => exact D.ccc hf.ccc

end Guides

end TopologyByExample.Forcing.CaptureWide
