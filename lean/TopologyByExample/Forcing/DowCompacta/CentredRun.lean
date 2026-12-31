/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Acceptance
public import TopologyByExample.Forcing.DowCompacta.Transport
public import TopologyByExample.Forcing.PnRows.CentredSchedule
import TopologyByExample.Forcing.TreeCentred.Absolute

/-!
# Lifting the neighbourhood system through an arbitrary ccc order

At the stages reserved for other orders use only σ-centred ones.
After forcing with a fixed ccc order the same names still define
an iteration of ccc orders. This follows by induction. Agreement of
the earlier orders transfers the instructions up to the current
stage, which suffices to redo the proof of acceptance there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel PnRows

variable {M : CTM.{u}} {p : Plan M.carrier} {b : Book M}

/-- Apply the σ-centred scheduling rule at the reserved stages. -/
structure CentredRun (p : Plan M.carrier) (b : Book M) : Prop where
  runs : Runs p b
  free : ∀ d, ∀ hd : d ∈ aleph2In M.carrier, d ∈ p.free →
    centredRule M b (apply p.raw d) (apply b.f d) d hd

theorem Plan.exists_centred (p : Plan M.carrier) : ∃ b : Book M, CentredRun p b := by
  obtain ⟨b, h, hf⟩ := p.exists_run followable_centred
  exact ⟨b, h, hf⟩

namespace CentredRun

variable (h : CentredRun p b)

include h

theorem good (d) (hd : d ∈ aleph2In M.carrier) : b.Good d := by
  by_cases ha : d ∈ p.free
  · exact (b.good_iff hd).mpr fun K hk ↦ (h.free d hd ha K hk).1.isCccOrder
  exact h.runs.good hd ha

theorem visits : b.Visits (centredRule M) := by
  intro F hF a ha
  obtain ⟨d, hd, had, hr, he⟩ := p.reserve F hF a ha
  exact ⟨d, hd, had, he ▸ h.free d hd hr⟩

variable {T : ForcingPoset M.carrier} {J : Set ZFSet.{u}}

private theorem accepted (hj : IsGeneric T J) {c : Book (M.extend T hj)}
    (hs : M.carrier ⊆ (M.extend T hj).carrier)
    (h1 : aleph1In (M.extend T hj).carrier = aleph1In M.carrier)
    (h2 : aleph2In (M.extend T hj).carrier = aleph2In M.carrier) (hf : c.f = b.f)
    {d : ZFSet.{u}} (hd : d ∈ aleph2In M.carrier) : c.Good d := by
  induction d using ZFSet.inductionOn with
  | _ d ih =>
  have hd' : d ∈ aleph2In (M.extend T hj).carrier := h2.symm ▸ hd
  have prev (a) (ha : a ∈ d) : c.Good a :=
    ih a ha (isOrdinal_aleph2In.isTransitive _ hd ha)
  have eq (a) (ha : a ∈ insert d d) (ha' : a ∈ aleph2In (M.extend T hj).carrier) :
      c.poset (c.index_lt ha') = (b.poset (b.index_lt (h2 ▸ ha'))).after hj := by
    have sub : a ⊆ d := by
      rcases ZFSet.mem_insert_iff.mp ha with rfl | ha
      · exact fun _ h ↦ h
      exact (isOrdinal_aleph2In.mem hd).isTransitive _ ha
    exact Book.poset_eq_of_good hj h1 hf _ _
      (fun _ hi ↦ h.good _ (isOrdinal_aleph2In.isTransitive _ hd (sub hi)))
      (fun _ hi ↦ prev _ (sub hi))
  by_cases hr : d ∈ p.free
  · refine (c.good_iff hd').mpr fun K hk ↦ ?_
    obtain ⟨hk', hu, -, he⟩ := commute_listed hj h1 (eq d (ZFSet.mem_insert _ _) hd') hk
    change Book.IsCccOrder _ _ (c.listed (c.index_lt hd') (apply c.f d) K)
    rw [hf, he, h1]
    exact ((h.free d hd hr K hk').1.mono hu).isCccOrder
  refine good_at (p := p.toLayout.over hs h1 h2) hd' hr ?_ (fun a ha _ ↦ prev a ha)
  intro a ha ha'
  exact (h.runs a (h2 ▸ ha')).over hj hs h1 h2 hf (eq a ha ha')

/-- The same names give the same iteration over any ccc extension. -/
theorem exists_lift (ht : HasCCC M.carrier T) (hj : IsGeneric T J) :
    ∃ c : Book (M.extend T hj), b.IsLift hj c := by
  let N := M.extend T hj
  have hs : M.carrier ⊆ N.carrier := subset_genericExtension _ hj.one_mem
  have h1 := ccc_aleph1In_eq M T ht hj
  have h2 := ccc_aleph2In_eq M T ht hj
  let c : Book N := ⟨b.f, hs b.mem, by
    rw [show aleph2In N.carrier = _ from h2]
    exact isFunc_mono b.func (fsNicePreorders_mono hs h1 h2)⟩
  refine ⟨c, h1, h2, rfl, fun a ha ha' ↦ Book.poset_eq_of_good hj h1 rfl ha ha' ?_ ?_⟩
  · exact fun _ hi ↦ h.good _ (b.index_subset ha hi)
  exact fun _ hi ↦ h.accepted hj hs h1 h2 rfl (b.index_subset ha hi)

end CentredRun

end TopologyByExample.Forcing.DowCompacta
