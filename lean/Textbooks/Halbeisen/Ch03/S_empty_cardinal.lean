/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.empty_cardinal: the cardinal of the empty set

This item is an example: it computes the set-level cardinal of the empty set. The cardinal of a set is the
set of pure sets in the first stage `V_β₀` of the cumulative hierarchy that are equinumerous with it, where
`β₀` is the least ordinal for which such a set exists. For the empty set the book says that the cardinal is
`{∅}`, that `{∅}` is a subset of `V_1`, and that `β₀ = 1`. The formalization states these three claims about
the named glossary objects `ZFSet.scottCard` and `ZFSet.scottRank` (the Scott cardinal and its rank), and
writes the stage `V_1` as `ZFSet.vonNeumann 1`, indexed by the ordinal `1`. The book's general definition of
the cardinal is the glossary item 3.D.cardinal_number and is not restated here.

No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- The first stage `V_1` is the set whose only member is the empty set. -/
private theorem vonNeumann_one_eq_singleton_empty :
    ZFSet.vonNeumann (1 : Ordinal.{u}) = ({∅} : ZFSet.{u}) := by
  have h := ZFSet.vonNeumann_add_one (0 : Ordinal.{u})
  rw [zero_add, ZFSet.vonNeumann_zero] at h
  rw [h]
  ext y
  rw [ZFSet.mem_powerset, ZFSet.mem_singleton]
  constructor
  · intro hy
    rw [ZFSet.eq_empty]
    intro z hz
    exact ZFSet.notMem_empty _ (hy hz)
  · rintro rfl
    intro z hz
    exact absurd hz (ZFSet.notMem_empty _)

/-- The rank of the empty set is `1`: the first stage `V_1` already contains a copy of `∅`, and the
stage `V_0` is empty, so no smaller stage works. -/
private theorem scottRank_empty_aux : ZFSet.scottRank (∅ : ZFSet.{u}) = 1 := by
  apply le_antisymm
  · apply csInf_le'
    refine ⟨∅, ?_, ⟨Equiv.refl _⟩⟩
    rw [vonNeumann_one_eq_singleton_empty]
    exact ZFSet.mem_singleton.2 rfl
  · obtain ⟨B, hB, -⟩ := ZFSet.scottRank_spec (∅ : ZFSet.{u})
    apply Order.one_le_iff_ne_zero.2
    intro h0
    rw [h0, ZFSet.vonNeumann_zero] at hB
    exact ZFSet.notMem_empty _ hB

/-- Halbeisen 3.S.empty_cardinal. The set-level cardinal of the empty set is the set `{∅}`. -/
theorem scottCard_empty_eq_singleton_empty :
    ZFSet.scottCard (∅ : ZFSet.{u}) = {∅} := by
  ext B
  rw [ZFSet.mem_scottCard_iff, scottRank_empty_aux, vonNeumann_one_eq_singleton_empty,
    ZFSet.mem_singleton]
  constructor
  · rintro ⟨hB, -⟩
    exact hB
  · rintro rfl
    exact ⟨rfl, ⟨Equiv.refl _⟩⟩

/-- Halbeisen 3.S.empty_cardinal. The singleton `{∅}` is a subset of the first stage `V_1`. -/
theorem singleton_empty_subset_vonNeumann_one :
    ({∅} : ZFSet.{u}) ⊆ ZFSet.vonNeumann (1 : Ordinal.{u}) := by
  rw [vonNeumann_one_eq_singleton_empty]

/-- Halbeisen 3.S.empty_cardinal. The rank `β₀` of the cardinal of the empty set is `1`. -/
theorem scottRank_empty_eq_one :
    ZFSet.scottRank (∅ : ZFSet.{u}) = 1 :=
  scottRank_empty_aux

end Halbeisen
