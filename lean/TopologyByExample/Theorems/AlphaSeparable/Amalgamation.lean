/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSeparable.Bounds
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Amalgamation after deleting traces

If a transversal survives, ask that most of its row remainders
survive too. Countably many exceptions are harmless. This is the
only restriction on the subfamily.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Transversal

open PsiPartitions SelectionPrinciples CardinalCharacteristics

variable {T : Set Bits} {c : T → ℕ → ℕ} {L : Set (T ⊕ ℕ × T)}

/-- The rows on which the request can be met. -/
def eligible (x : T) (S : Set ℕ) := {n | ∃ m, node x n m ∈ S}

/-- A failure of the transversal to meet a request. -/
def missed (c : T → ℕ → ℕ) (S : Set ℕ) :=
  {x : T | (eligible x S).Infinite ∧ (path c x ⁻¹' S).Finite}

/-- The exceptional parameters for a subfamily of traces. -/
def lost (L : Set (T ⊕ ℕ × T)) :=
  {x : T | Sum.inl x ∈ L ∧ {n | Sum.inr (n, x) ∉ L}.Infinite}

theorem finite_hits (x : T) (S : Set ℕ) (hs : (S ∩ trace c (.inl x)).Finite) :
    (path c x ⁻¹' S).Finite :=
  (hs.preimage (path_injective c x).injOn).subset fun n hn ↦ ⟨hn, mem_range_self n⟩

private theorem finite_pieces (x : T) (S : Set ℕ) (he : (eligible x S).Finite) :
    (pieces x S).Finite := by
  apply (he.biUnion fun n _ ↦ finite_part (S ∩ row x n)).subset
  intro p hp
  obtain ⟨n, hn⟩ := mem_iUnion.mp hp
  refine mem_iUnion₂.mpr ⟨n, ?_, hn⟩
  obtain ⟨m, hm⟩ := hn.1.2
  exact ⟨m, hm.symm ▸ hn.1.1⟩

private theorem finite_row {x : T} {n : ℕ} {S : Set ℕ}
    (hs : (S ∩ trace c (.inr (n, x))).Finite) : (S ∩ row x n).Finite := by
  refine (hs.union (finite_singleton (path c x n))).subset fun _ h ↦ ?_
  exact or_iff_not_imp_right.mpr fun hn ↦ ⟨h.1, h.2, hn⟩

/-- A single sequence of cutoffs controls every surviving trace. -/
theorem thresholds (hq : QN T) (hc : Simultaneous node c) (hl : (lost L).Countable)
    (s : ℕ → Set ℕ) (hs : ∀ j i, i ∈ L → (s j ∩ trace c i).Finite) :
    ∃ b : ℕ → ℕ, ∀ i ∈ L, ∀ᶠ j in atTop, ∀ p ∈ s j ∩ trace c i, p ≤ b j := by
  let E := lost L ∪ ⋃ j, missed c (s j)
  have he : E.Countable := hl.union (countable_iUnion fun j ↦ hc (s j))
  obtain ⟨a, ha, hu⟩ := cutoffs hq s
  let f (x : T) (j : ℕ) := cut (s j ∩ trace c (.inl x))
  obtain ⟨d, hd⟩ := isEventuallyBounded_of_countable (he.image f)
  refine ⟨fun j ↦ max (max (a j) (d j)) j, ?_⟩
  have hb (j) : a j ≤ max (max (a j) (d j)) j :=
    (le_max_left _ _).trans (le_max_left _ _)
  rintro (x | ⟨n, x⟩) hi
  · by_cases hx : x ∈ E
    · filter_upwards [hd _ (mem_image_of_mem f hx)] with j hj
      exact fun p hp ↦ (le_cut (hs j _ hi) hp).trans
        (hj.trans ((le_max_right _ _).trans (le_max_left _ _)))
    have hr : {n | Sum.inr (n, x) ∉ L}.Finite :=
      not_infinite.mp fun hn ↦ hx (.inl ⟨hi, hn⟩)
    obtain ⟨N, hN⟩ := (hr.image (path c x)).bddAbove
    filter_upwards [hu x, eventually_ge_atTop N] with j hj hNj
    have hf : (eligible x (s j)).Finite := not_infinite.mp fun h ↦
      hx (.inr (mem_iUnion.mpr ⟨j, h, finite_hits x _ (hs j _ hi)⟩))
    rintro _ ⟨hp, n, rfl⟩
    by_cases hn : Sum.inr (n, x) ∈ L
    · refine (le_cut (finite_pieces _ _ hf) ?_).trans (hj.trans (hb j))
      exact mem_iUnion.mpr ⟨n, ⟨hp, mem_range_self _⟩, finite_row (hs j _ hn)⟩
    exact (hN (mem_image_of_mem (path c x) hn)).trans (hNj.trans (le_max_right _ _))
  filter_upwards [ha n x] with j hj
  exact fun _ hp ↦ (le_cut (finite_row (hs j _ hi)) ⟨hp.1, hp.2.1⟩).trans (hj.trans (hb j))

/-- Countably many sets orthogonal to the surviving traces have an
almost upper bound orthogonal to exactly the required traces. -/
theorem amalgamate (hq : QN T) (hc : Simultaneous node c) (hl : (lost L).Countable)
    (s : ℕ → Set ℕ) (hs : ∀ j i, i ∈ L → (s j ∩ trace c i).Finite) :
    ∃ B ⊆ ⋃ j, s j, (∀ j, (s j \ B).Finite) ∧ ∀ i ∈ L, (B ∩ trace c i).Finite := by
  obtain ⟨b, hb⟩ := thresholds hq hc hl s hs
  let B := ⋃ j, s j \ Iic (b j)
  refine ⟨B, iUnion_mono fun _ ↦ sdiff_subset, fun j ↦ ?_, fun i hi ↦ ?_⟩
  · exact (finite_Iic _).subset fun _ h ↦ by_contra fun hn ↦
      h.2 (mem_iUnion.mpr ⟨j, h.1, hn⟩)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hb i hi)
  apply ((finite_Iio N).biUnion fun j _ ↦ hs j i hi).subset
  intro p hp
  obtain ⟨j, hj, hn⟩ := mem_iUnion.mp hp.1
  exact mem_iUnion₂.mpr ⟨j, lt_of_not_ge fun h ↦ hn (hN j h p ⟨hj, hp.2⟩), hj, hp.2⟩

end TopologyByExample.Alpha.Transversal
