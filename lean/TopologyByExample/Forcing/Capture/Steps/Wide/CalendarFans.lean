/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.ExhaustThrough
public import TopologyByExample.Forcing.Capture.Steps.Wide.FanStage
public import TopologyByExample.Forcing.Capture.Steps.Wide.RequestDomain

/-!
# Exhausting the ordinary requests

A calendar on a domain containing the pairs of natural numbers and
the countable ordinals schedules every ordinary request. The task at
the selected nonzero row supplies a fan extension witnessing it in
the final model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {T d f : ZFSet.{u}} {R : FanTask.{u}}

/-- A witness at every nonzero row ensures witnesses for all ordinary requests. -/
theorem GroundCalendar.fans (h : GroundCalendar M.carrier T true d)
    (hCH : CHIn M.carrier) (hs : requests M.carrier ⊆ T)
    (hg : IsGeneric (prep (aleph2In_mem (M := M.carrier)) true) G)
    (I : (widePlan hg isOrdinal_aleph2In).Iter f (aleph2In M.carrier))
    (rows : EarlierRows hg f (aleph2In M.carrier))
    (hc : HasCCC (M.extend _ hg).carrier I.poset)
    (hr : ∀ j, ∀ hj : j ∈ aleph2In M.carrier, ∅ ∈ j →
      let hjm := trans aleph2In_mem hj
      let hjs := isOrdinal_aleph2In.isTransitive _ hj
      let hjg := prep_project_generic hg hjm hjs
      ∀ K : (widePlan hjg (I.ord.mem hj)).Iter (restrict f j) j,
        FanStage K.poset j (apply f j)
          (slot K.poset T d j (genericSet (prep hjm true) (prep_project hjm G true))) R)
    (hh : IsGeneric I.poset H) :
    FanRuns M.carrier ((M.extend _ hg).extend _ hh).carrier R := by
  have hprep : ClosedOver M (M.extend _ hg) := ⟨_, chain_prep aleph2In_mem, _, hg, rfl⟩
  refine ⟨hprep.fixed.sub.trans (subset_genericExtension _ hh.one_mem),
    (ccc_aleph1In_eq _ _ hc hh).trans hprep.fixed.aleph1, ?_⟩
  intro Y hy hY
  obtain ⟨j, hj, hj₀, c, hJ, he, hw, -⟩ :=
    h.exhaust_through hCH hg I rows hc hh hy (fun _ h ↦ hs (hY h))
  have hjm := trans aleph2In_mem hj
  have hjs := I.ord.isTransitive _ hj
  have D := Division.cut aleph2In_mem hjm hjs
  have J := I.through j hj
  have K := D.earlierIter hg I.ord J.prev.ord J.prev (rows j hjm hjs J.prev.ord hjs)
  have hY' : Y ⊆ requests (D.earlier hg).carrier := by
    rw [requests_eq (D.earlier_fixed hg).aleph1]
    exact hY
  exact ⟨j, (hr j hj hj₀ K J c rfl _ hJ Y hY' he).mono (D.earlier_fixed hg).sub hw⟩

end TopologyByExample.Forcing.CaptureWide
