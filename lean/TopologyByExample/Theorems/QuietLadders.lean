/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondLadders

/-!
# Guessing ladders with empty rows on stationarily many stages

At a nonzero limit stage take a ladder inside the diamond guess if
it is cofinal. Correct guesses for the empty set then supply empty
rows at closure points of every function on the countable ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal Ordinal

namespace TopologyByExample.LadderFan

open OrdinalCombinatorics

/-- The countable ordinals indexing the fan. -/
abbrev I := OrdinalCombinatorics.OmegaOne

/-- Zero is the least countable ordinal. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

/-- Ladders guessing uncountable sets, with empty rows at closure points. -/
structure System where
  /-- The row at each countable ordinal. -/
  row : I → Set I
  /-- A row lies below its index. -/
  below : ∀ a, row a ⊆ Set.Iio a
  /-- A bounded initial part of a row is finite. -/
  thin : ∀ a b : I, b < a → (row a ∩ Set.Iio b).Finite
  /-- Every uncountable set meets a row infinitely often. -/
  guess : ∀ A : Set I, ¬ A.Countable → ∃ a, (row a ∩ A).Infinite
  /-- Every function admits a nonzero limit closure point with an empty row. -/
  quiet : ∀ f : I → I, ∃ a : I, Order.IsSuccLimit a ∧ row a = ∅ ∧ ∀ b < a, f b < a

private theorem choose_row (d : DiamondSequence) (a : I) :
    ∃ R ⊆ d.guess a, (∀ b < a, (R ∩ Iio b).Finite) ∧
      (IsSuccLimit a → (∀ b < a, ∃ c ∈ d.guess a, b < c) → R.Infinite) := by
  by_cases h : IsSuccLimit a ∧ ∀ b < a, ∃ c ∈ d.guess a, b < c
  · obtain ⟨L, hl⟩ := exists_ladder_in ⟨a, h.1⟩ (d.below a) h.2
    refine ⟨range L.point, hl, ?_, fun _ _ ↦ infinite_range_of_injective L.strictMono.injective⟩
    intro b hb
    obtain ⟨n, hn⟩ := L.cofinal b hb
    refine ((finite_Iio n).image L.point).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    exact ⟨m, L.strictMono.lt_iff_lt.mp ((show L.point m < b from hm).trans hn), rfl⟩
  exact ⟨∅, empty_subset _, fun _ _ ↦ finite_empty.subset inter_subset_left,
    fun ha hc ↦ (h ⟨ha, hc⟩).elim⟩

private theorem guess_at_closure (d : DiamondSequence) (A : Set I) (f : I → I) :
    ∃ a : I, d.guess a = A ∩ Iio a ∧ IsSuccLimit a ∧ ∀ b < a, f b < a := by
  have hcf : Order.cof I ≠ ℵ₀ := by
    simpa only [I, RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hc : IsClub {a : I | ∀ b < a, f b < a} :=
    IsClub.diag hcf (fun b ↦ isClub_Ioi (f b))
  obtain ⟨a, ha, hl, hf⟩ := d.stationary A (isClub_limitStages.inter hcf hc)
  exact ⟨a, ha, hl, hf⟩

/-- Diamond provides a guessing system with an empty row at a limit closure point
of every self-map of the countable ordinals. -/
theorem exists_system (h : OrdinalCombinatorics.Diamond) : Nonempty System := by
  obtain ⟨d⟩ := h
  choose row hsub hthin hinf using choose_row d
  refine ⟨⟨row, fun a ↦ (hsub a).trans (d.below a), hthin, ?_, ?_⟩⟩
  · intro A hA
    have above (b : I) : ∃ c ∈ A, b < c := by
      obtain ⟨b', hb'⟩ := exists_gt b
      obtain ⟨c, hc, hbc⟩ := isCofinal_of_uncountable hA b'
      exact ⟨c, hc, hb'.trans_le hbc⟩
    choose f hf hlt using above
    obtain ⟨a, ha, hl, hclose⟩ := guess_at_closure d A f
    have hr : row a ⊆ A := (hsub a).trans (ha.subset.trans inter_subset_left)
    refine ⟨a, ?_⟩
    rw [inter_eq_left.mpr hr]
    apply hinf a hl
    intro b hb
    rw [ha]
    exact ⟨f b, ⟨hf b, hclose b hb⟩, hlt b⟩
  · intro f
    obtain ⟨a, ha, hl, hclose⟩ := guess_at_closure d ∅ f
    exact ⟨a, hl, eq_empty_of_subset_empty ((hsub a).trans (ha.subset.trans inter_subset_left)),
      hclose⟩

end TopologyByExample.LadderFan
