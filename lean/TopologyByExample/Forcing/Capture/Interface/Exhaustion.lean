/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Interface.GroundCalendar
public import TopologyByExample.Forcing.Capture.Iteration.Wide.TaskReading
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed
import TopologyByExample.Forcing.Boolean.Reading.TwoReadings
import TopologyByExample.Forcing.Capture.Iteration.Wide.PrefixPool
import TopologyByExample.Forcing.Capture.Frame.Patterns.Chain

/-!
# Exhausting the requests in a prepared iteration

In either width, each condition of the iteration lies in a fixed set
from before the preparation. The double reading lemma therefore gives
a small ground relation for each subset of the label set in the final
extension. Find an occurrence on the calendar late enough to include
its two supports.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {wide : Bool} {G H : Set ZFSet.{u}} {T d i A f : ZFSet.{u}}

/-- Countable condition graphs are old as soon as their possible entries are old. -/
theorem pool_sub_candidates (h : CaptureStart.FixedCounts V W) (C : Plan W wide) :
    C.pool (aleph2In V) ⊆ candidates V wide := by
  intro p hp
  have hv := mem_pool.mp hp
  have he : entries W wide = entries V wide := by
    unfold entries
    rw [h.aleph1]
    cases wide
    · rfl
    exact congrArg (fun x ↦ ZFSet.prod x (aleph1In V)) h.aleph1
  have hs : p ⊆ ZFSet.prod (aleph2In V) (entries V wide) := by
    rw [← he]
    intro z hz
    obtain ⟨j, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hv.sub hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hv.bound (mem_dom.mpr ⟨x, hz⟩), hx⟩
  have hm := h.old_partial aleph2In_mem (entries_mem wide) hv.mem hs hv.fn hv.countable
  exact (mem_cntPartialFunsIn aleph2In_mem (entries_mem wide)).mpr
    ⟨hm, hs, hv.fn, h.down (dom_mem hm) hv.countable⟩

/-- Every subset in the extension occurs as a request arbitrarily late. -/
theorem GroundCalendar.exhaust (h : GroundCalendar M.carrier T wide d) (hCH : CHIn M.carrier)
    (hg : IsGeneric (prep (aleph2In_mem (M := M.carrier)) wide) G)
    {C : Plan (M.extend _ hg).carrier wide} (I : C.Iter f (aleph2In M.carrier))
    (hc : HasCCC (M.extend _ hg).carrier I.poset) (hh : IsGeneric I.poset H)
    (ha : A ∈ ((M.extend _ hg).extend _ hh).carrier) (hs : A ⊆ T) (hi : i ∈ aleph2In M.carrier) :
    ∃ j, ∃ hj : j ∈ aleph2In M.carrier, i ⊆ j ∧
      val (C.project j H) (slot (I.stage j hj).poset T d j
        (genericSet (prep (trans aleph2In_mem hj) wide)
          (prep_project (trans aleph2In_mem hj) G wide))) = A := by
  have hκ := aleph2In_mem (M := M.carrier)
  have hv : CaptureStart.FixedCounts M.carrier (M.extend _ hg).carrier :=
    ⟨subset_genericExtension _ hg.one_mem, CapturePatterns.noNew hκ wide _ hg⟩
  obtain ⟨R, hr, e⟩ := hg.read_after_ccc hh (prep_cc hCH hκ wide) hv.aleph1 hc
    (candidates_mem wide) (pool_sub_candidates hv C) h.labels h.small ha hs
  obtain ⟨j, hj, hij, he, hp, hq⟩ := h.after hr hi
  have hr' := ((mem_smallSubsetsIn (prod_mem (prep hκ wide).P_mem
    (prod_mem (candidates_mem wide) h.labels))).mp hr).2.1
  exact ⟨j, hj, hij, (slot_val_eq hg I hh hj hr' he hp hq).trans e⟩

end TopologyByExample.Forcing.CaptureWide
