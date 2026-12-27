/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Interface.TreeRequest
public import TopologyByExample.Forcing.Capture.Iteration.Wide.ExhaustThrough

/-!
# From the ground calendar to the absence of Souslin trees

Adjoin a marker to any tree code from the full extension and find a
nonzero occurrence in the calendar. The old prefix and the prefix of
the full iteration compare at this coordinate. Projection through the
successor cut reads exactly the prescribed request, so a resolution
at that step suffices for the final model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan CaptureBranch

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {T d f τ : ZFSet.{u}}

/-- A calendar on any domain including the tree slots and a marker
suffices, provided each nonzero row discharges the marked requests. -/
theorem GroundCalendar.no_tree (h : GroundCalendar M.carrier T true d)
    (hCH : CHIn M.carrier) (ht : τ ∈ T) (hs : slots (aleph1In M.carrier) ⊆ T)
    (hg : IsGeneric (prep (aleph2In_mem (M := M.carrier)) true) G)
    (I : (widePlan hg isOrdinal_aleph2In).Iter f (aleph2In M.carrier))
    (rows : EarlierRows hg f (aleph2In M.carrier))
    (hc : HasCCC (M.extend _ hg).carrier I.poset)
    (hr : ∀ j, ∀ hj : j ∈ aleph2In M.carrier, ∅ ∈ j →
      let hjm := trans aleph2In_mem hj
      let hjs := isOrdinal_aleph2In.isTransitive _ hj
      let hjg := prep_project_generic hg hjm hjs
      ∀ K : (widePlan hjg (I.ord.mem hj)).Iter (restrict f j) j,
        Discharges K.poset j (apply f j)
          (slot K.poset T d j (genericSet (prep hjm true) (prep_project hjm G true))) τ)
    (hh : IsGeneric I.poset H) :
    ¬ ExistsBinarySouslinTreeIn ((M.extend _ hg).extend _ hh).carrier := by
  have hprep : ClosedOver M (M.extend _ hg) := ⟨_, chain_prep aleph2In_mem, _, hg, rfl⟩
  have hω := ccc_aleph1In_eq (M.extend _ hg) _ hc hh
  apply no_tree_of_resolved
  intro A ha hA
  rw [hω, hprep.fixed.aleph1] at hA
  have ht' := subset_genericExtension _ hh.one_mem (hprep.fixed.sub (trans h.labels ht))
  have hsub : insert τ A ⊆ T := fun _ hx ↦
    (ZFSet.mem_insert_iff.mp hx).elim (fun e ↦ e ▸ ht) (fun h ↦ hs (hA h))
  obtain ⟨j, hj, hj₀, c, hJ, he, hw, ho⟩ :=
    h.exhaust_through hCH hg I rows hc hh (insert_mem ht' ha) hsub
  have hjm := trans aleph2In_mem hj
  have hjs := I.ord.isTransitive _ hj
  have D := Division.cut aleph2In_mem hjm hjs
  have J := I.through j hj
  have K := D.earlierIter hg I.ord J.prev.ord J.prev (rows j hjm hjs J.prev.ord hjs)
  have hA' : A ⊆ slots (aleph1In (D.earlier hg).carrier) := by
    rw [(D.earlier_fixed hg).aleph1]
    exact hA
  exact (hr j hj hj₀ K J c rfl _ hJ A hA' he).mono hw ho

end TopologyByExample.Forcing.CaptureWide
