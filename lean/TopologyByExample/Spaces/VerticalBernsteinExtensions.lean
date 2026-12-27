/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinMatching
public import TopologyByExample.Spaces.VerticalBernsteinInitial

/-!
# Extending a countable subgroup

Match two countable dense sets or prescribe a single pair off the hyperplane.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

variable {G : Subgroup Motion} [Countable G] {P Q : Set V}

/-- The subgroup is admissible and does not mix the two designated sets. -/
def Safe (G : Subgroup Motion) (P Q : Set V) : Prop := Admissible G ∧ Separate G P Q

theorem adjoin_matches (hG : Admissible G) (hP : P.Countable) (hQ : Q.Countable)
    (hs : Stable G Q) (hd : Disjoint P Q) {D E : Set V} (hc : D.Countable) (hdD : Dense D)
    (hc' : E.Countable) (hdE : Dense E) (hD : D ⊆ P) (hE : E ⊆ P) :
    ∃ f : Motion, f '' D = E ∧ Safe (enlarged G f) P Q := by
  have h : (matching D E).Countable := (hc.image _).union (hc'.image _)
  obtain ⟨f, _, _, hu, he⟩ := adjoin (m := .free) (T := ∅)
    hG hP hQ hs hd (Set.prod_mono hD hE) (Set.mem_univ (1 : Motion))
    (fun _ hp ↦ (Finset.notMem_empty _ hp).elim) (fun _ hp ↦ (Finset.notMem_empty _ hp).elim)
    h (matching_tasks hdD hdE)
  exact ⟨f, match_all hu, he⟩

theorem adjoin_pair (hG : Admissible G) (hP : P.Countable) (hQ : Q.Countable)
    (hs : Stable G Q) (hd : Disjoint P Q) {x y : V} (hx : x ∈ P) (hy : y ∈ P)
    (hx' : x ∈ H) (hy' : y ∈ H) :
    ∃ f : Motion, f x = y ∧ Vertical f ∧ Safe (enlarged G f) P Q := by
  obtain ⟨c, g, hg, hxy⟩ := initial hx' hy'
  have hf : Fits g {(x, y)} := by
    intro p hp
    rw [Finset.mem_singleton.mp hp]
    exact hxy
  have hl : Legal (P ×ˢ P) {(x, y)} := by
    intro p hp
    rw [Finset.mem_singleton.mp hp]
    exact ⟨hx, hy⟩
  obtain ⟨f, hu, he, _, hh⟩ := adjoin (m := .scale c) hG hP hQ hs hd
    subset_rfl hg hf hl Set.countable_empty (fun _ h ↦ h.elim)
  exact ⟨f, he _ (Finset.mem_singleton_self _), ⟨c, hu⟩, hh⟩

end TopologyByExample.VerticalBernstein
