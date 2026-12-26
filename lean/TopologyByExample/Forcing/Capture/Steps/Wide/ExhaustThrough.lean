/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.Comparison
public import TopologyByExample.Forcing.Capture.Steps.Wide.EarlierTask
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Link

/-!
# A nonzero occurrence of a calendar request

For a subset of the label set in the final extension, find a nonzero
coordinate where the slot decodes to it. Compare the earlier and full
preparations at the prefix and project the final generic through this
coordinate. The successor extension lies inside the final extension
and has the same first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {T d f A : ZFSet.{u}}

/-- Read a request at a nonzero stage with the original row and
the slot computed in the earlier preparation. -/
theorem GroundCalendar.exhaust_through (h : GroundCalendar M.carrier T true d)
    (hCH : CHIn M.carrier) (hg : IsGeneric (prep (aleph2In_mem (M := M.carrier)) true) G)
    (I : (widePlan hg isOrdinal_aleph2In).Iter f (aleph2In M.carrier))
    (rows : EarlierRows hg f (aleph2In M.carrier))
    (hc : HasCCC (M.extend _ hg).carrier I.poset) (hh : IsGeneric I.poset H)
    (ha : A ∈ ((M.extend _ hg).extend _ hh).carrier) (hs : A ⊆ T) :
    ∃ j, ∃ hj : j ∈ aleph2In M.carrier, ∅ ∈ j ∧
      let hjm := trans aleph2In_mem hj
      let hjs := I.ord.isTransitive _ hj
      let D := Division.cut aleph2In_mem hjm hjs
      let J := I.through j hj
      let K := D.earlierIter hg I.ord J.prev.ord J.prev (rows j hjm hjs J.prev.ord hjs)
      let B := genericSet (prep hjm true) (prep_project hjm G true)
      let L := (widePlan hg I.ord).project (insert j j) H
      Comparison K.poset J.prev.poset ∧ ∃ hJ : IsGeneric J.poset L,
        val ((widePlan hg I.ord).project j L) (slot K.poset T d j B) = A ∧
        ((M.extend _ hg).extend _ hJ).carrier ⊆ ((M.extend _ hg).extend _ hh).carrier ∧
        aleph1In ((M.extend _ hg).extend _ hh).carrier =
          aleph1In ((M.extend _ hg).extend _ hJ).carrier := by
  obtain ⟨j, hj, hj₀, _, _, _, he⟩ := h.exhaust_earlier hCH hg I rows hc hh ha hs
    (omega_subset_alephNatIn 2 (ZFSet.omega_succ ZFSet.omega_zero))
  have hjm := trans aleph2In_mem hj
  have hjs := I.ord.isTransitive _ hj
  have D := Division.cut aleph2In_mem hjm hjs
  have J := I.through j hj
  have hf := rows j hjm hjs J.prev.ord hjs
  have K := D.earlierIter hg I.ord J.prev.ord J.prev hf
  have c : Comparison K.poset J.prev.poset :=
    ⟨D.over hg, D.poset_eq_lift hg I.ord J.prev.ord J.prev hf,
      (I.inclusion J.prev hjs).hasCCC hc⟩
  have hJ := I.project_generic J J.sub hh
  have hω := ccc_aleph1In_eq (M.extend _ hg) _ hc hh
  have hω' := ccc_aleph1In_eq (M.extend _ hg) _ ((I.inclusion J J.sub).hasCCC hc) hJ
  refine ⟨j, hj, hj₀ (ZFSet.mem_insert _ _), c, hJ, ?_, I.project_subset J J.sub,
    hω.trans hω'.symm⟩
  rw [project_project _ (sub_succ j)]
  exact he

end TopologyByExample.Forcing.CaptureWide
