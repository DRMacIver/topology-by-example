/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsExpand
public import TopologyByExample.Spaces.FiniteLevelsFailures
public import TopologyByExample.Spaces.FiniteLevelsSize
public import TopologyByExample.Theorems.Door

/-!
# A full-sized closed discrete set of vertices

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

open Cardinal

variable {D : Type} [Uncountable D] {k n : ℕ}

theorem vertices (hp : 0 < k) (h : k < n) :
    ∃ S : Set (Point D k n), IsClosed S ∧ IsDiscrete S ∧ #S = #D := by
  obtain ⟨s, _, he⟩ := (infinite_univ (α := D)).exists_subset_card_eq (k - 1)
  let E := cone s (k := k) (by rw [he, Nat.sub_add_cancel hp]) h
  exact ⟨_, E.closed_range, E.discrete,
    (mk_range_eq E.v E.inj).trans (mk_compl_finset_of_infinite s)⟩

theorem big_discrete (hp : 0 < k) (h : k < n) (hd : 𝔠 ≤ #D) :
    ∃ S : Set (Point D k n), IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S := by
  obtain ⟨S, hs, ht, he⟩ := vertices (D := D) hp h
  exact ⟨S, hs, ht, hd.trans_eq he.symm⟩

theorem not_collectionwise (hp : 0 < k) (h : k < n) :
    ¬CollectionwiseHausdorffSpace (Point D k n) := by
  obtain ⟨s, _, he⟩ := (infinite_univ (α := D)).exists_subset_card_eq (k - 1)
  have := uncountable_outside s
  exact (cone s (k := k) (by rw [he, Nat.sub_add_cancel hp]) h).not_collectionwise

theorem not_toronto (hp : 0 < k) (h : k < n) : ¬TorontoSpace (Point D k n) := by
  intro ht
  obtain ⟨S, _, hs, he⟩ := vertices (D := D) hp h
  obtain ⟨e⟩ := ht.out S (Cardinal.eq.mp
    ((sizes h.le (hp.trans h)).1.trans he.symm))
  have := e.discreteTopology_iff.mpr (isDiscrete_iff_discreteTopology.mp hs)
  exact not_normal (D := D) hp h inferInstance

end Point

end TopologyByExample.FiniteLevels
