/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodDowkerNormal

/-!
# The two stationary subsets obstruct complete normality

The first nonisolated level contains two disjoint stationary subsets. They are
separated sets because every neighbourhood meets its own level only at its
centre. Every open neighbourhood of either stationary set meets the lowest
level uncountably, and club guessing makes that trace accumulate at a point of
the other set. Thus these separated sets admit no disjoint open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics

variable (G : ClubGuessingStarSequence) (S : StationaryLevels)

/-- Disjoint subsets of a single level are separated sets in the whole space. -/
theorem disjoint_closure_of_level {H K : Set (Space G S.level)} (n : ℕ)
    (hH : ∀ x ∈ H, S.level x = n) (hK : ∀ x ∈ K, S.level x = n)
    (hd : Disjoint H K) : Disjoint (closure H) K := by
  apply disjoint_left.2
  intro x hx hKx
  obtain ⟨y, hyB, hyH⟩ := mem_closure_iff.1 hx (basicSet G S.level x 0)
    (isOpen_basicSet G S.level x 0) (mem_basic G S.level x 0)
  rcases eq_or_level_lt_of_mem_basic G S.level hyB with h | h
  · subst y
    exact disjoint_left.1 hd hyH hKx
  · rw [hH y hyH, hK x hKx] at h
    exact h.false

/-- An open neighbourhood of a stationary part of level one meets level zero uncountably. -/
theorem uncountable_open_trace {H : Set OmegaOne} (hH : IsStationary H)
    (hHlev : ∀ a ∈ H, S.level a = 1) {U : Set (Space G S.level)} (hU : IsOpen U)
    (hHU : ∀ a ∈ H, ofOrdinal G S.level a ∈ U) :
    ¬{x ∈ U | S.level x = 0}.Countable := by
  intro hc
  obtain ⟨b, hb⟩ := exists_bound_of_countable hc
  obtain ⟨C, hC, hCS⟩ := G.guesses {a | S.level a = 0}
    (uncountable_of_isStationary (S.stationary 0))
  obtain ⟨a, haH, haC, hba⟩ := hH (hC.inter omegaOne_cof_ne_aleph0 (isClub_Ioi b))
  obtain ⟨halim, hh⟩ := hCS a haC
  have hcl : ofOrdinal G S.level a ∈ closure {x : Space G S.level | S.level x = 0} :=
    mem_closure_of_hits G S ⟨a, halim⟩ 0 (hHlev a haH) (fun _ hx ↦ hx) hh
  obtain ⟨x, hx, hx0⟩ := mem_closure_iff.1 hcl
    (U ∩ {x : Space G S.level | b < x}) (hU.inter (isOpen_tail G S.level b))
      ⟨hHU a haH, hba⟩
  exact (not_lt_of_ge (show b ≤ (x : OmegaOne) from hx.2.le))
    (show (x : OmegaOne) < b from hb ⟨hx.1, hx0⟩)

/-- Open neighbourhoods of two stationary subsets of level one must intersect. -/
theorem open_neighbourhoods_intersect {H K : Set OmegaOne}
    (hH : IsStationary H) (hK : IsStationary K)
    (hHlev : ∀ a ∈ H, S.level a = 1) (hKlev : ∀ a ∈ K, S.level a = 1)
    {U V : Set (Space G S.level)} (hU : IsOpen U) (hV : IsOpen V)
    (hHU : ∀ a ∈ H, ofOrdinal G S.level a ∈ U)
    (hKV : ∀ a ∈ K, ofOrdinal G S.level a ∈ V) : (U ∩ V).Nonempty := by
  have hA := uncountable_open_trace G S hH hHlev hU hHU
  obtain ⟨C, hC, hCA⟩ := G.guesses {x ∈ U | S.level x = 0} hA
  obtain ⟨a, haK, haC⟩ := hK hC
  obtain ⟨halim, hh⟩ := hCA a haC
  have hcl := mem_closure_of_hits G S (A := {x ∈ U | S.level x = 0})
    ⟨a, halim⟩ 0 (hKlev a haK) (fun _ hx ↦ hx.2) hh
  obtain ⟨x, hxV, hxU, _⟩ := mem_closure_iff.1 hcl V hV (hKV a haK)
  exact ⟨x, hxU, hxV⟩

/-- Good's ordinal Dowker space is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace (Space G S.level) := by
  intro h
  let := h
  obtain ⟨T, hT, hdis⟩ := exists_stationary_sequence (S.stationary 1)
  let H : Set (Space G S.level) := T 0
  let K : Set (Space G S.level) := T 1
  have hHlev : ∀ x ∈ H, S.level x = 1 := (hT 0).2
  have hKlev : ∀ x ∈ K, S.level x = 1 := (hT 1).2
  have hd : Disjoint H K := hdis (by decide : (0 : ℕ) ≠ 1)
  have hsep : SeparatedNhds H K := separatedNhds_iff_disjoint.2
    (completely_normal (disjoint_closure_of_level G S 1 hHlev hKlev hd)
      (disjoint_closure_of_level G S 1 hKlev hHlev hd.symm).symm)
  obtain ⟨U, V, hU, hV, hHU, hKV, hUV⟩ := hsep
  obtain ⟨x, hxU, hxV⟩ := open_neighbourhoods_intersect G S (hT 0).1 (hT 1).1
    (hT 0).2 (hT 1).2 hU hV hHU hKV
  exact disjoint_left.1 hUV hxU hxV

end TopologyByExample.GoodDowker
