/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerTail

/-!
# Joining an interpolated prefix to a tower

The join uses countable ordinals for the prescribed part and leaves
the chosen copy of the tower unchanged above that cut.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Cardinal Ordinal Order FranklinRajagopalan

theorem initialIndex_lt_tail (i : OmegaOne) {j : Index} (hj : j ∉ range initialIndex) :
    initialIndex i < j := by
  by_contra! h
  exact hj (exists_initialIndex_eq ((towerOrd_le_towerOrd.mpr h).trans_lt
    (towerOrd_initialIndex_lt i)))

theorem succ_initialIndex (i : OmegaOne) : succ (initialIndex i) = initialIndex (succ i) := by
  refine le_antisymm (succ_le_of_lt (initialIndex_strictMono (lt_succ i))) ?_
  by_contra! h
  obtain ⟨j, hj⟩ := exists_initialIndex_eq
    ((towerOrd_strictMono h).trans (towerOrd_initialIndex_lt (succ i)))
  have hij : i < j := initialIndex_lt_initialIndex.mp (hj ▸ lt_succ (initialIndex i))
  exact h.not_ge (hj ▸ initialIndex_strictMono.monotone (succ_le_of_lt hij))

theorem first_tail (h : 𝔱 ≠ ℵ₁) : ∃ i : Index, i ∉ range initialIndex := by
  have ht : ω₁ < towerLength := lt_of_le_of_ne omega_one_le_towerLength
    (fun he ↦ h (towerNumber_eq_aleph_one_iff_towerLength_eq.mpr he.symm))
  refine ⟨Ordinal.ToType.mk ⟨ω₁, ht⟩, ?_⟩
  rintro ⟨i, hi⟩
  have hlt := towerOrd_initialIndex_lt i
  rw [hi, towerOrd_mk] at hlt
  exact lt_irrefl _ hlt

variable (C : Chain) (V : Index → Set ℕ)

/-- Prescribe the countable stages and keep the remaining ones. -/
def joined : Index → Set ℕ := Function.extend initialIndex C.prefixAt V

theorem joined_initial (i : OmegaOne) : C.joined V (initialIndex i) = C.prefixAt i :=
  initialIndex_injective.extend_apply _ _ _

theorem joined_tail {i : Index} (h : i ∉ range initialIndex) : C.joined V i = V i :=
  Function.extend_apply' _ _ _ h

theorem joined_succ (i : OmegaOne) : (C.joined V (succ (initialIndex i)))ᶜ = C.part i := by
  rw [succ_initialIndex, joined_initial, prefixAt_succ, compl_compl]

theorem joined_infinite (hv : IsTower V) (i : Index) : (C.joined V i).Infinite := by
  by_cases h : i ∈ range initialIndex
  · obtain ⟨j, rfl⟩ := h
    rw [joined_initial]
    exact C.prefixAt_infinite _
  rw [joined_tail _ _ h]
  exact hv.infinite _

/-- The condition at the cut is vacuous when every stage is countable. -/
def Fits : Prop := ∀ j ∉ range initialIndex, ∀ i, V j ⊆* C.prefixAt i

theorem joined_strict (hv : IsTower V) (hf : C.Fits V) {i j : Index} (h : i < j) :
    C.joined V j ⊆* C.joined V i ∧ (C.joined V i \ C.joined V j).Infinite := by
  by_cases hi : i ∈ range initialIndex
  · obtain ⟨a, rfl⟩ := hi
    rw [joined_initial]
    by_cases hj : j ∈ range initialIndex
    · obtain ⟨b, rfl⟩ := hj
      rw [joined_initial]
      have hab := initialIndex_lt_initialIndex.mp h
      exact ⟨C.prefixAt_mono hab.le, C.prefixAt_strict hab⟩
    rw [joined_tail _ _ hj]
    exact ⟨hf _ hj _, fun hs ↦ C.prefixAt_strict (lt_succ a)
      (AlmostSubset.trans hs (hf _ hj (succ a)))⟩
  have hj : j ∉ range initialIndex := by
    rintro ⟨b, rfl⟩
    exact h.not_ge (initialIndex_lt_tail b hi).le
  rw [joined_tail _ _ hi, joined_tail _ _ hj]
  exact ⟨hv.almostSubset_of_le h.le, hv.infinite_sdiff_of_lt h⟩

end TopologyByExample.GammaTowers.Chain
