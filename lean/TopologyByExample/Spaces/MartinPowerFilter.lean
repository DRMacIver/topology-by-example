/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerRequests

/-!
# Simultaneous approximation from a generic filter

Choose an approximating sequence separately at each coordinate.
The filter need have no countable cofinal subset. Its directedness
compares the chosen states to one realising any prescribed pair.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.MartinPower

open Cardinal SetTheory

variable {D E I : Type} {Q : I → Slot D E} {r : I}

namespace Condition

variable {G : Set (Condition Q r)} (hG : IsGenericFilter (range (request Q r)) G)

/-- All pairs occurring in the filter. -/
def relation (G : Set (Condition Q r)) : Set (D × E) := {a | ∃ p ∈ G, a ∈ p.pairs}

include hG

theorem exists_at (i : I) (n : ℕ) : ∃ p ∈ G, i ∈ p.active ∧ n ≤ p.level := by
  obtain ⟨p, hp, hi⟩ := hG.2 _ (mem_range_self (f := request Q r) (.inl i))
  obtain ⟨q, hq, hn⟩ := hG.2 _ (mem_range_self (f := request Q r) (.inr (.inl n)))
  obtain ⟨s, hs, hps, hqs⟩ := hG.1.2.1 p hp q hq
  exact ⟨s, hs, hps.2.2.1 hi, le_trans hn hqs.1⟩

theorem approximates (i : I) : ∃ v, (Q i).Realizes (relation G) v := by
  choose p hp hi hn using exists_at hG i
  have agree (n : ℕ) (q : Condition Q r) (h : p n ≤ q) :
      (Q i).agree n ((p n).state i) (q.state i) :=
    (Q i).mono (hn n) (h.2.2.2 i (hi n))
  refine ⟨fun n ↦ (p n).state i, ?_, ?_⟩
  · intro n m h
    obtain ⟨q, _, hq, hq'⟩ := hG.1.2.1 _ (hp n) _ (hp m)
    exact (Q i).trans (agree n q hq) ((Q i).symm ((Q i).mono h (agree m q hq')))
  rintro a ⟨s, hs, ha⟩ n
  obtain ⟨q, _, hq, hsq⟩ := hG.1.2.1 _ (hp n) _ hs
  exact ⟨q.state i, agree n q hq, q.valid i (hq.2.2.1 (hi n)) a (hsq.2.1 ha)⟩

end Condition

open Condition

theorem Flexible.simultaneous [Countable D] [Countable E] {κ : Cardinal} (hf : Flexible Q r)
    (hκ : ℵ₀ ≤ κ) (hi : #I ≤ κ) (hc : #I ≤ 𝔠) (hma : MartinsAxiomSigmaCentred κ) :
    ∃ R : Set (D × E), (∀ d, ∃ e, (d, e) ∈ R) ∧ (∀ e, ∃ d, (d, e) ∈ R) ∧
      ∀ i, ∃ v, (Q i).Realizes R v := by
  obtain ⟨G, hG⟩ := generic Q r hκ hi hc hma hf
  refine ⟨relation G, ?_, ?_, approximates hG⟩
  · intro d
    obtain ⟨p, hp, e, he⟩ := hG.2 _ (mem_range_self (f := request Q r) (.inr (.inr (.inl d))))
    exact ⟨e, p, hp, he⟩
  intro e
  obtain ⟨p, hp, d, hd⟩ := hG.2 _ (mem_range_self (f := request Q r) (.inr (.inr (.inr e))))
  exact ⟨d, p, hp, hd⟩

end TopologyByExample.MartinPower
