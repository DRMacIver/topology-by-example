/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Powerset
import Mathlib.Order.Interval.Finset.Nat

/-!
# Counting connected subsets

In a connected finite graph on n vertices one can grow a connected set of any
size between one and n from any given vertex. Removing the last vertex of one
such growth sequence and arguing by induction leaves at least n new subsets
containing the removed vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RootCount

open Finset

variable {J : Type*} [DecidableEq J]

/-- Every proper nonempty subset has an edge to its complement in the given set. -/
def Linked (E : J → J → Prop) (s : Finset J) : Prop :=
  ∀ t ⊆ s, t.Nonempty → (∃ j ∈ s, j ∉ t) → ∃ i ∈ t, ∃ j ∈ s, j ∉ t ∧ E i j

/-- Sets obtained by successively adjoining neighbours, starting from one vertex. -/
inductive Built (E : J → J → Prop) : Finset J → Prop
  | single (i : J) : Built E {i}
  | grow {s : Finset J} {i j : J} (hs : Built E s) (hi : i ∈ s) (hj : j ∉ s)
      (e : E i j) : Built E (insert j s)

variable {E : J → J → Prop} {s : Finset J}

theorem Built.linked (hs : Built E s) (symm : ∀ i j, E i j → E j i) : Linked E s := by
  induction hs with
  | single i =>
    rintro t ht ⟨k, hk⟩ ⟨l, hl, hn⟩
    rw [mem_singleton.mp hl, ← mem_singleton.mp (ht hk)] at hn
    exact absurd hk hn
  | @grow s i j _ hi _ he ih =>
    rintro t ht ⟨u, hu⟩ ⟨v, hv, hn⟩
    by_cases h : (t ∩ s).Nonempty
    · by_cases k : ∃ z ∈ s, z ∉ t
      · obtain ⟨z, hz, hz'⟩ := k
        obtain ⟨x, hx, y, hy, hm, e⟩ :=
          ih (t ∩ s) inter_subset_right h ⟨z, hz, fun hz'' ↦ hz' (mem_inter.mp hz'').1⟩
        exact ⟨x, (mem_inter.mp hx).1, y, mem_insert_of_mem hy,
          fun hy' ↦ hm (mem_inter.mpr ⟨hy', hy⟩), e⟩
      · push Not at k
        have hvj := (mem_insert.mp hv).resolve_right fun hv' ↦ hn (k v hv')
        exact ⟨i, k i hi, v, hv, hn, hvj.symm ▸ he⟩
    · have huj := (mem_insert.mp (ht hu)).resolve_right fun hk ↦
        h ⟨u, mem_inter.mpr ⟨hu, hk⟩⟩
      exact ⟨j, huj ▸ hu, i, mem_insert_of_mem hi, fun hit ↦
        h ⟨i, mem_inter.mpr ⟨hit, hi⟩⟩, symm i j he⟩

theorem Linked.grow (hs : Linked E s) {u : J} (hu : u ∈ s)
    {k : ℕ} (hk : 0 < k) (hks : k ≤ s.card) :
    ∃ t ⊆ s, u ∈ t ∧ Built E t ∧ t.card = k := by
  induction k, hk using Nat.le_induction with
  | base => exact ⟨{u}, singleton_subset_iff.mpr hu, mem_singleton_self _, .single u,
      card_singleton _⟩
  | succ k _ ih =>
    obtain ⟨t, ht, hu', hb, hc⟩ := ih (by omega)
    obtain ⟨i, hi, j, hj, hj', e⟩ := hs t ht ⟨u, hu'⟩
      (exists_mem_notMem_of_card_lt_card (by omega))
    exact ⟨insert j t, insert_subset hj ht, mem_insert_of_mem hu', .grow hb hi hj' e,
      by rw [card_insert_of_notMem hj', hc]⟩

variable [DecidablePred (Built E)]

/-- Lower bound for the number of connected subsets. -/
theorem Linked.bound (hs : Linked E s) (symm : ∀ i j, E i j → E j i) :
    s.card * (s.card + 1) ≤ 2 * (s.powerset.filter (Built E)).card := by
  induction heq : s.card generalizing s with
  | zero => simp
  | succ n ih =>
    obtain ⟨t, ht, hc, hl⟩ : ∃ t ⊆ s, t.card = n ∧ Linked E t := by
      by_cases hn : n = 0
      · exact ⟨∅, empty_subset _, by simp [hn], by simp [Linked]⟩
      obtain ⟨x, hx⟩ := card_pos.mp (show 0 < s.card by omega)
      obtain ⟨t, ht, _, hb, hc⟩ := hs.grow hx (show 0 < n by omega) (by omega)
      exact ⟨t, ht, hc, hb.linked symm⟩
    obtain ⟨u, hu, hu'⟩ := exists_mem_notMem_of_card_lt_card
      (show t.card < s.card by omega)
    let A := t.powerset.filter (Built E)
    let B := (s.powerset.filter (Built E)).filter (u ∈ ·)
    have hsize : Icc 1 s.card ⊆ B.image card := by
      intro k hk
      obtain ⟨h1, h2⟩ := mem_Icc.mp hk
      obtain ⟨v, hv, hvu, hve, hvk⟩ := hs.grow hu h1 h2
      exact mem_image.mpr ⟨v, mem_filter.mpr ⟨mem_filter.mpr ⟨mem_powerset.mpr hv,
        hve⟩, hvu⟩, hvk⟩
    have hB := (card_le_card hsize).trans card_image_le
    rw [Nat.card_Icc, Nat.add_sub_cancel] at hB
    have hd : Disjoint A B := by
      refine disjoint_left.mpr fun v hv hv' ↦ ?_
      exact hu' ((mem_powerset.mp (mem_filter.mp hv).1) (mem_filter.mp hv').2)
    have hsub : A ∪ B ⊆ s.powerset.filter (Built E) := by
      intro v hv
      rcases mem_union.mp hv with h | h
      · exact mem_filter.mpr ⟨mem_powerset.mpr
          ((mem_powerset.mp (mem_filter.mp h).1).trans ht), (mem_filter.mp h).2⟩
      · exact (mem_filter.mp h).1
    have htotal := card_le_card hsub
    rw [card_union_of_disjoint hd] at htotal
    have hA : n * (n + 1) ≤ 2 * A.card := ih hl hc
    rw [Nat.mul_succ (n + 1), Nat.succ_mul n]
    omega

end TopologyByExample.RootCount
