/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.Exhaustion
public import TopologyByExample.Forcing.Capture.Steps.Wide.EarlierExtension
public import TopologyByExample.Forcing.Capture.Steps.Wide.EarlierRows
import TopologyByExample.Forcing.Boolean.ChainCondition

/-!
# The actual task in the earlier preparation

A cofinal occurrence of a request can be used in the smaller model
where its row was constructed. Over that model the same projected
filter is generic for the earlier iteration. Its extension contains
the request and agrees with the larger prefix extension on countable
subsets of old sets and the chain condition of old ccc orders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {T d i A f : ZFSet.{u}}

/-- At every sufficiently supported occurrence the request is already
a name over the prefix order computed in its own preparation. -/
theorem GroundCalendar.exhaust_earlier (h : GroundCalendar M.carrier T true d)
    (hCH : CHIn M.carrier) (hg : IsGeneric (prep (aleph2In_mem (M := M.carrier)) true) G)
    (I : (widePlan hg isOrdinal_aleph2In).Iter f (aleph2In M.carrier))
    (rows : EarlierRows hg f (aleph2In M.carrier))
    (hc : HasCCC (M.extend _ hg).carrier I.poset) (hh : IsGeneric I.poset H)
    (ha : A ∈ ((M.extend _ hg).extend _ hh).carrier) (hs : A ⊆ T) (hi : i ∈ aleph2In M.carrier) :
    ∃ j, ∃ hj : j ∈ aleph2In M.carrier, i ⊆ j ∧
      let hjm := trans aleph2In_mem hj
      let hjs := isOrdinal_aleph2In.isTransitive _ hj
      let D := Division.cut aleph2In_mem hjm hjs
      let J := I.stage j hj
      let K := D.earlierIter hg I.ord J.ord J (rows j hjm hjs J.ord hjs)
      let L := (widePlan hg I.ord).project j H
      let B := genericSet (prep hjm true) (prep_project hjm G true)
      ∃ hk : IsGeneric K.poset L, A ∈ ((D.earlier hg).extend _ hk).carrier ∧
        Accurate ((D.earlier hg).extend _ hk).carrier
          ((M.extend _ hg).extend _ (I.project_generic J hjs hh)).carrier ∧
        val L (slot K.poset T d j B) = A := by
  obtain ⟨j, hj, hij, he⟩ := h.exhaust hCH hg I hc hh ha hs hi
  have hjm := trans aleph2In_mem hj
  have hjs := I.ord.isTransitive _ hj
  let D := Division.cut aleph2In_mem hjm hjs
  have J := I.stage j hj
  have hf := rows j hjm hjs J.ord hjs
  have K := D.earlierIter hg I.ord J.ord J hf
  have hjc := (I.inclusion J hjs).hasCCC hc
  obtain ⟨hk, hac⟩ := D.after hg I.ord J.ord J hf hjc (I.project_generic J hjs hh)
  rw [D.poset_eq_lift hg I.ord J.ord J hf] at he
  have hv := (D.earlier_fixed hg).sub
  have hb := genericSet_mem_genericExtension _ (D.first hg).toIsFilter
  exact ⟨j, hj, hij, hk, ⟨_, slot_mem K.poset (hv h.labels) (hv h.mem) (hv hjm) hb,
    slot_isName _ _ _ _ _, he⟩, hac, he⟩

end TopologyByExample.Forcing.CaptureWide
