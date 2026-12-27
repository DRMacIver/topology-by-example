/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerJoin

/-!
# Exactly which chains extend to a least-length tower

There is no additional obstruction when the tower number exceeds the
first uncountable cardinal. At equality the chain must hit every infinite
set of integers. The realisation respects the shift by one used for the
Franklin–Rajagopalan space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Cardinal Ordinal Order FranklinRajagopalan

variable (C : Chain)

theorem realise_of_tail (h : 𝔱 ≠ ℵ₁ ∨ C.Hits) (V : Index → Set ℕ)
    (hv : IsTower V) (hf : C.Fits V) : C.Realises (C.joined V) := by
  refine ⟨⟨C.joined_infinite V hv, ?_, fun _ _ he ↦ (C.joined_strict V hv hf he).2,
    ?_⟩, C.joined_succ V⟩
  · intro i j he
    rcases he.eq_or_lt with rfl | he
    · exact AlmostSubset.rfl
    exact (C.joined_strict V hv hf he).1
  intro S hs
  rcases h with ht | hh
  · obtain ⟨i, hi⟩ := first_tail ht
    obtain ⟨j, hj⟩ := hv.exists_not_almostSubset S hs
    have hm : max i j ∉ range initialIndex := by
      rintro ⟨k, hk⟩
      exact (initialIndex_lt_tail k hi).not_ge ((le_max_left i j).trans_eq hk.symm)
    exact ⟨max i j, by
      rw [joined_tail _ _ hm]
      exact fun hp ↦ hj (hp.trans (hv.almostSubset_of_le (le_max_right i j)))⟩
  obtain ⟨i, hi⟩ := hh S hs
  refine ⟨succ (initialIndex i), ?_⟩
  rw [not_almostSubset_iff, sdiff_eq, joined_succ]
  exact hi

theorem realise_iff : C.Realisable ↔ 𝔱 ≠ ℵ₁ ∨ C.Hits := by
  constructor
  · rintro ⟨T, hT⟩
    exact or_iff_not_imp_left.mpr fun h ↦ C.hits_of_realises hT (not_not.mp h)
  intro h
  by_cases hh : C.Hits
  · refine ⟨_, C.realise_of_tail h tower isTower_tower ?_⟩
    intro j hj
    have ht := towerNumber_eq_aleph_one_iff_towerLength_eq.mp (C.least_of_hits hh)
    exact (hj (exists_initialIndex_eq ((towerOrd_lt_towerLength j).trans_eq ht))).elim
  obtain ⟨V, hv, hf⟩ := C.has_tail hh
  exact ⟨_, C.realise_of_tail h V hv fun j _ ↦ hf j⟩

theorem realise_of_ne (h : 𝔱 ≠ ℵ₁) : C.Realisable :=
  C.realise_iff.mpr (Or.inl h)

theorem realise_of_hits (h : C.Hits) : C.Realisable :=
  C.realise_iff.mpr (Or.inr h)

end TopologyByExample.GammaTowers.Chain
