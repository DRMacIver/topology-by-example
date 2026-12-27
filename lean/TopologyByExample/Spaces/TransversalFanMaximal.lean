/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanBasic
public import Mathlib.Order.Zorn

/-!
# Maximal families of partial transversals

A chain union preserves the bound on pairwise intersections.
The maximal family contains every small transversal and meets
every large one in a large set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans

open Set

variable {K : Type}

/-- A saturated level with pairwise small intersections. -/
structure Saturated (small : Set (ℕ → K) → Prop) (n : ℕ)
    (S : Set (Set (ℕ → K))) : Prop where
  /-- All members are partial transversals on this level. -/
  valid : ∀ A ∈ S, Transversal n A
  /-- Intersections of distinct members are small. -/
  pairwise : S.Pairwise fun A B ↦ small (A ∩ B)
  /-- Any partial transversal compatible with all members is present. -/
  closed : ∀ B, Transversal n B → (∀ A ∈ S, small (B ∩ A)) → B ∈ S

theorem saturated_exists (small : Set (ℕ → K) → Prop) (n : ℕ) :
    ∃ S, Saturated small n S := by
  let admissible (S : Set (Set (ℕ → K))) :=
    (∀ A ∈ S, Transversal n A) ∧ S.Pairwise fun A B ↦ small (A ∩ B)
  obtain ⟨S, hp, hm⟩ := zorn_subset {S | admissible S} (by
    intro c hc hchain
    have hs {S} (h : S ∈ c) : admissible S := hc h
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
    · rintro A ⟨s, hs', ha⟩
      exact (hs hs').1 A ha
    rintro A ⟨s, hs', ha⟩ B ⟨t, ht, hb⟩ hne
    rcases hchain.total hs' ht with h | h
    · exact (hs ht).2 (h ha) hb hne
    exact (hs hs').2 ha (h hb) hne)
  have hp' : admissible S := hp
  refine ⟨S, hp'.1, hp'.2, fun B hb hi ↦ ?_⟩
  have hi' : admissible (insert B S) := by
    constructor
    · rintro A (rfl | ha)
      · exact hb
      exact hp'.1 A ha
    rintro A (rfl | ha) C (rfl | hc) hne
    · exact (hne rfl).elim
    · exact hi C hc
    · rw [inter_comm]
      exact hi A ha
    exact hp'.2 ha hc hne
  exact (hm hi' (subset_insert _ _)) (mem_insert _ _)

theorem Saturated.hits {small : Set (ℕ → K) → Prop} {n : ℕ}
    {S : Set (Set (ℕ → K))} (h : Saturated small n S)
    {B} (hb : Transversal n B) (hi : ¬small B) : ∃ A ∈ S, ¬small (B ∩ A) := by
  by_contra! hn
  exact hi (by simpa using hn B (h.closed B hb hn))

end TopologyByExample.TransversalFans
