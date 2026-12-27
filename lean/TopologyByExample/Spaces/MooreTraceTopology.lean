/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceBasic

/-!
# The topology of an integer extension

The lifted basic sets and the new singletons form a base.
Inclusion modulo finite sets suffices for the intersection axiom.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space

variable {X : Type} [TopologicalSpace X] {M : Data X}

instance : TopologicalSpace M.Space where
  IsOpen U := ∀ x, old x ∈ U → ∃ (i : M.base) (k : ℕ), x ∈ i.val ∧ M.patch i k ⊆ U
  isOpen_univ x _ := by
    obtain ⟨V, hv, hx, _⟩ := M.basis.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    exact ⟨⟨V, hv⟩, 0, hx, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨i, k, hi, hs⟩ := hu x hx.1
    obtain ⟨j, l, hj, ht⟩ := hv x hx.2
    obtain ⟨W, hw, hp, hW⟩ := M.basis.exists_subset_of_mem_open
      (show x ∈ i.val ∩ j.val from ⟨hi, hj⟩)
      ((M.basis.isOpen i.property).inter (M.basis.isOpen j.property))
    let a : M.base := ⟨W, hw⟩
    obtain ⟨m, hm⟩ := patch_inside (i := a) (j := i) (hW.trans inter_subset_left) k
    obtain ⟨n, hn⟩ := patch_inside (i := a) (j := j) (hW.trans inter_subset_right) l
    exact ⟨a, max m n, hp, subset_inter ((patch_mono (le_max_left _ _)).trans (hm.trans hs))
      ((patch_mono (le_max_right _ _)).trans (hn.trans ht))⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hp⟩ := hx
    obtain ⟨i, k, hi, hs⟩ := h U hu x hp
    exact ⟨i, k, hi, hs.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_iff {U : Set M.Space} :
    IsOpen U ↔ ∀ x, old x ∈ U → ∃ (i : M.base) (k : ℕ), x ∈ i.val ∧ M.patch i k ⊆ U :=
  Iff.rfl

theorem patch_of_open {U : Set M.Space} {x : X} (ho : IsOpen U) (hp : old x ∈ U) :
    ∃ (i : M.base) (k : ℕ), x ∈ i.val ∧ M.patch i k ⊆ U :=
  isOpen_iff.mp ho x hp

variable (M)

theorem patch_open (i : M.base) (k : ℕ) : IsOpen (M.patch i k) :=
  isOpen_iff.mpr fun _ hp ↦ ⟨i, k, old_patch.mp hp, Subset.rfl⟩

theorem singleton_open (n : ℕ) : IsOpen ({added n} : Set M.Space) :=
  isOpen_iff.mpr fun _ hp ↦ by cases mem_singleton_iff.mp hp

end TopologyByExample.MooreTraces.Data
