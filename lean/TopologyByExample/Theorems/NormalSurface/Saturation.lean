/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Coordinate

/-!
# How a projection detects closure beyond a countable stage

Keep countably many representatives whose projections are dense in
the projected set. Once the representatives are old and their sequence
has been listed, every subsequent chart meets the corresponding request.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open SpecialAronszajn Cardinal Filter Topology

namespace Plan

theorem representatives (A : Set Point) :
    ∃ D ⊆ A, D.Countable ∧ closure (collapse '' A) ⊆ closure (collapse '' D) := by
  obtain ⟨S, hc, hs, ha⟩ := TopologicalSpace.exists_countable_dense_subset (collapse '' A)
  have := hc.to_subtype
  have hl (s : S) : ∃ p ∈ A, collapse p = s := hs s.property
  choose f hf he using hl
  refine ⟨range f, range_subset_iff.mpr hf, countable_range _, ?_⟩
  apply closure_minimal _ isClosed_closure
  apply ha.trans (closure_mono _)
  exact fun s h ↦ ⟨f ⟨s, h⟩, mem_range_self _, he ⟨s, h⟩⟩

variable (e : Plan)

-- Point has a different topology for each enumeration, with no preferred global instance.
set_option linter.concreteInstances false

variable [t : TopologicalSpace Point] (h : t = e.space)

include h

theorem late (D : Set Point) (hd : D.Countable) :
    ∃ i : Stage, ∀ p ∉ (e.row i).domain, collapse p ∈ closure (collapse '' D) → p ∈ closure D := by
  rcases D.eq_empty_or_nonempty with rfl | hn
  · exact ⟨e.rank 0, by simp⟩
  obtain ⟨a, ha⟩ := e.listed hd hn
  obtain ⟨b, hb⟩ := e.bound hd
  refine ⟨max a b, fun p hp hc ↦ ?_⟩
  rw [(e.entry _).domain] at hp
  obtain ⟨hy, hx⟩ := not_or.mp hp
  have hy' : 0 ≤ p.y := le_of_not_gt hy
  have hj := lt_of_not_ge hx
  let j := e.rank p.x
  have ha' : a < j := lt_of_le_of_lt (le_max_left _ _) hj
  have hb' (q) (hq : q ∈ D) : e.rank q.x < j :=
    (hb q hq).trans ((le_max_right a b).trans_lt hj)
  have he : e.rank.symm j = p.x := e.rank.symm_apply_apply _
  have ho : D ⊆ e.prior j := fun q hq ↦ Or.inr (hb' q hq)
  have hv : ∀ q ∈ D, q.x ≠ e.rank.symm j := by
    intro q hq hq'
    exact (hb' q hq).ne (congrArg e.rank (hq'.trans he))
  have hec : (e.rank.symm j, 1) ∈ closure (collapse '' D) := by rwa [he, ← edge hy']
  have hc' := (e.entry j).captures D ⟨a, ha', ha.symm⟩ ho hv hec p.y hy'
  rw [he] at hc'
  apply e.transfer h j (e.covers p) _ hc'
  rw [(e.entry j).domain]
  exact fun q hq ↦ Or.inr (hb' q hq).le

theorem saturation (A : Set Point) :
    ∃ D ⊆ A, D.Countable ∧ ∃ i : Stage, ∀ p ∉ (e.row i).domain,
      collapse p ∈ closure (collapse '' A) → p ∈ closure D := by
  obtain ⟨D, hd, hc, hl⟩ := representatives A
  obtain ⟨i, hi⟩ := e.late h D hc
  exact ⟨D, hd, hc, i, fun p hp he ↦ hi p hp (hl he)⟩

end Plan

end TopologyByExample.NormalSurface
