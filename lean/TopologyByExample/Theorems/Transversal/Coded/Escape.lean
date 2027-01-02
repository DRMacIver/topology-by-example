/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Coded.Combine
public import TopologyByExample.Theorems.Transversal.Coded.Rows
public import TopologyByExample.Theorems.Transversal.Coded.Mad

/-!
# An infinite maximal almost disjoint family with escaping thinnings in ZFC

A different first splitting code for each generator suffices, even
if the family is much larger than the dominating number.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Coded

open CardinalCharacteristics
open Cardinal hiding univ

variable {ι : Type} [LinearOrder ι] [WellFoundedLT ι] {S : ι → Set ℕ}
  {M : Set (Set ℕ)}

/-- The infinite subrows can be chosen so every finite union misses
infinitely many of them. -/
theorem Different.thin (hd : Different S M) (hm : IsAlmostDisjointFamily M)
    (hι : ∀ i : ι, #(Iio i) < dominatingNumber) (hS : SplitsAll S)
    {b s : ℕ → Set ℕ} (hb : Injective b) (hbM : ∀ n, b n ∈ M)
    (hs : ∀ n, s n ⊆ b n ∧ (s n).Infinite) :
    ∃ t : ℕ → Set ℕ, (∀ n, t n ⊆ s n ∧ (t n).Infinite) ∧ DominatingMad.Protected M t := by
  obtain ⟨a, d, e, Z, hp, hi, hz, he⟩ := split_rows hS fun n ↦ (hs n).2
  exact combine hι hm hd hb hbM hs hp hi hz he

/-- Escape only asks to miss one subrow per finite union. -/
theorem Different.escapes (hd : Different S M) (hm : IsAlmostDisjointFamily M)
    (hι : ∀ i : ι, #(Iio i) < dominatingNumber) (hS : SplitsAll S) : Sliced.Escapes M := by
  intro b hb hm' s hs
  obtain ⟨t, ht, he⟩ := hd.thin hm hι hS hb hm' hs
  exact ⟨t, ht, fun C hc hC ↦ (he C hc hC).nonempty⟩

/-- No extra cardinal hypothesis is needed for the maximal family. -/
theorem exists_escaping_mad :
    ∃ M : Set (Set ℕ), IsMaximalAlmostDisjointFamily M ∧ M.Infinite ∧ Sliced.Escapes M := by
  obtain ⟨S, hs⟩ := simultaneous
  obtain ⟨M, hm, hi, hd⟩ := exists_mad hs
  exact ⟨M, hm, hi,
    hd.escapes hm.toIsAlmostDisjointFamily cardinal_initial_dominatingIndex hs⟩

end TopologyByExample.Alpha.Transversal.Coded
