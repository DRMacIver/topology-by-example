/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphOpposition
public import TopologyByExample.Spaces.JonesGraphStage
public import TopologyByExample.Spaces.JonesGraphAnalytic

/-!
# Assignments and exclusions for the matching construction

All tasks other than adjoining a matching transformation need at
most two fresh orbits. A prescribed dense set can be excluded by
choosing a different height over one of its first coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal CDHBernstein BernsteinRecursion

namespace Stage

variable {p : Stage}

/-- Countable stages are closed under a single orbit assignment. -/
theorem assign (hp : p.size ≤ ℵ₀) {a : Plane} (ha : a.1 ∉ domain p.graph) :
    ∃ q : Stage, p ≤ q ∧ q.size ≤ ℵ₀ ∧ a ∈ q.graph ∧
      domain q.graph ⊆ domain p.graph ∪ orbit p.maps a.1 := by
  obtain ⟨hg, hs⟩ := small_iff.mp hp
  obtain ⟨T, ht, h, hc, hm⟩ := p.stable.assign p.closed hg hs ha
  exact ⟨⟨_, T, p.closed, h⟩, ⟨Subset.rfl, ht⟩, small_iff.mpr ⟨hg, hc⟩, hm⟩

theorem total (hp : p.size ≤ ℵ₀) (x : ℝ) :
    ∃ q : Stage, p ≤ q ∧ q.size ≤ ℵ₀ ∧ x ∈ domain q.graph := by
  by_cases hx : x ∈ domain p.graph
  · exact ⟨p, le_rfl, hp, hx⟩
  obtain ⟨q, hq, hq', hm, -⟩ := assign hp (a := (x, 0)) hx
  exact ⟨q, hq, hq', _, hm, rfl⟩

theorem hit (hp : p.size ≤ ℵ₀) (C : Set Plane) :
    ∃ q : Stage, p ≤ q ∧ q.size ≤ ℵ₀ ∧
      (¬(Prod.fst '' C).Countable → (q.graph ∩ C).Nonempty) := by
  by_cases hx : Prod.fst '' C ⊆ domain p.graph
  · exact ⟨p, le_rfl, hp, fun h ↦ (h (((small_iff.mp hp).2.image _).mono hx)).elim⟩
  obtain ⟨_, ⟨a, ha, rfl⟩, hn⟩ := not_subset.mp hx
  obtain ⟨q, hq, hq', hm, -⟩ := assign hp (a := a) hn
  exact ⟨q, hq, hq', fun _ ↦ ⟨a, hm, ha⟩⟩

theorem oppose (hp : p.size ≤ ℵ₀) (R : Set (Plane × Plane)) :
    ∃ q : Stage, p ≤ q ∧ q.size ≤ ℵ₀ ∧ (Opposes R → Sealed q.graph R) := by
  by_cases h : Opposes R
  · obtain ⟨hg, hs⟩ := small_iff.mp hp
    obtain ⟨a, b, hab, ha, hb⟩ := h _ hg _ (hs.image Prod.fst)
    obtain ⟨q, hq, hq', hqa, hqb⟩ := assign hp (a := a) ha
    let z := (b.1, b.2 + 1)
    have hz : z.1 ∉ domain q.graph := fun he ↦ hb (hqb he)
    obtain ⟨r, hr, hr', hm, -⟩ := assign hq' hz
    refine ⟨r, hq.trans hr, hr', fun _ ↦ ⟨a, hr.2 hqa, b, hab, z, hm, rfl, ?_⟩⟩
    intro he
    have hh : b.2 + 1 = b.2 + 0 := (congrArg Prod.snd he).trans (add_zero _).symm
    exact one_ne_zero (add_left_cancel hh)
  exact ⟨p, le_rfl, hp, fun he ↦ (h he).elim⟩

end Stage

end TopologyByExample.JonesGraph
