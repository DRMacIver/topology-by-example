/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestPatches

/-!
# Topology of finite test spaces

Finite prescriptions at the tips, together with the singleton rows,
determine all open sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

instance : TopologicalSpace D.Space where
  IsOpen U := ∀ y : D.Y, tip y ∈ U → ∃ J k, D.patch y J k ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨∅, 0, subset_univ _⟩
  isOpen_inter A B ha hb := by
    classical
    intro y hy
    obtain ⟨J, k, hj⟩ := ha y hy.1
    obtain ⟨L, l, hl⟩ := hb y hy.2
    exact ⟨J ∪ L, max k l, subset_inter
      ((D.patch_mono y Finset.subset_union_left (le_max_left _ _)).trans hj)
      ((D.patch_mono y Finset.subset_union_right (le_max_right _ _)).trans hl)⟩
  isOpen_sUnion A h := by
    intro y hy
    obtain ⟨U, hu, hy⟩ := mem_sUnion.mp hy
    obtain ⟨J, k, hj⟩ := h U hu y hy
    exact ⟨J, k, hj.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set D.Space} :
    IsOpen U ↔ ∀ y : D.Y, tip y ∈ U → ∃ J k, D.patch y J k ⊆ U := Iff.rfl

theorem patch_open (y : D.Y) (J : Finset D.I) (k : ℕ) : IsOpen (D.patch y J k) := by
  refine D.open_iff.mpr fun z hz ↦ ?_
  have e : z = y := hz
  exact ⟨J, k, e ▸ Subset.rfl⟩

theorem row_open (r : D.Row) : IsOpen ({row r} : Set D.Space) :=
  D.open_iff.mpr fun _ h ↦ by cases h

theorem row_clopen (r : D.Row) : IsClopen ({row r} : Set D.Space) := by
  refine ⟨isOpen_compl_iff.mp ?_, D.row_open r⟩
  refine D.open_iff.mpr fun y _ ↦ ⟨∅, r.height + 1, ?_⟩
  rintro x hx (rfl : x = row r)
  exact Nat.not_succ_le_self _ hx.1

theorem dense : Dense (range (row : D.Row → D.Space)) := by
  apply dense_iff_inter_open.mpr
  rintro U hU ⟨y | r, hy⟩
  · obtain ⟨J, k, h⟩ := D.open_iff.mp hU y hy
    exact ⟨_, h (D.realized _ _ _), mem_range_self _⟩
  exact ⟨_, hy, mem_range_self r⟩

end TopologyByExample.FiniteTests.Data
