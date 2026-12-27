/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTracePatches

/-!
# Topology on the extension

The two neighbourhood conditions apply at old points and at
limits added for escaping ultrafilters. Integers are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space

variable {X : Type} [TopologicalSpace X] {M : Data X}

instance : TopologicalSpace M.Space where
  IsOpen U :=
    (∀ x, old x ∈ U → ∃ (i : M.core.base) (k : ℕ), x ∈ i.val ∧ M.patch i k ⊆ U) ∧
    (∀ a, limit a ∈ U → ∃ k, M.tail a k ⊆ U)
  isOpen_univ := by
    refine ⟨fun x _ ↦ ?_, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
    obtain ⟨V, hv, hx, _⟩ := M.core.basis.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    exact ⟨⟨V, hv⟩, 0, hx, subset_univ _⟩
  isOpen_inter _ _ hu hv := by
    constructor
    · intro x hx
      obtain ⟨i, k, hi, hs⟩ := hu.1 x hx.1
      obtain ⟨j, l, hj, ht⟩ := hv.1 x hx.2
      obtain ⟨W, hw, hp, hW⟩ := M.core.basis.exists_subset_of_mem_open
        (show x ∈ i.val ∩ j.val from ⟨hi, hj⟩)
        ((M.core.basis.isOpen i.property).inter (M.core.basis.isOpen j.property))
      let a : M.core.base := ⟨W, hw⟩
      obtain ⟨m, hm⟩ := patch_inside (M := M) (i := a) (j := i) (hW.trans inter_subset_left) k
      obtain ⟨n, hn⟩ := patch_inside (M := M) (i := a) (j := j) (hW.trans inter_subset_right) l
      exact ⟨a, max m n, hp, subset_inter ((patch_mono (le_max_left _ _)).trans (hm.trans hs))
        ((patch_mono (le_max_right _ _)).trans (hn.trans ht))⟩
    intro a ha
    obtain ⟨k, hk⟩ := hu.2 a ha.1
    obtain ⟨l, hl⟩ := hv.2 a ha.2
    exact ⟨max k l, subset_inter ((tail_mono (le_max_left _ _)).trans hk)
      ((tail_mono (le_max_right _ _)).trans hl)⟩
  isOpen_sUnion _ h := by
    constructor
    · rintro x ⟨U, hu, hp⟩
      obtain ⟨i, k, hi, hs⟩ := (h U hu).1 x hp
      exact ⟨i, k, hi, hs.trans (subset_sUnion_of_mem hu)⟩
    rintro a ⟨U, hu, hp⟩
    obtain ⟨k, hk⟩ := (h U hu).2 a hp
    exact ⟨k, hk.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_iff {U : Set M.Space} :
    IsOpen U ↔ (∀ x, old x ∈ U → ∃ (i : M.core.base) (k : ℕ), x ∈ i.val ∧ M.patch i k ⊆ U) ∧
      (∀ a, limit a ∈ U → ∃ k, M.tail a k ⊆ U) := Iff.rfl

theorem patch_of_open {U : Set M.Space} {x : X} (ho : IsOpen U) (hp : old x ∈ U) :
    ∃ (i : M.core.base) (k : ℕ), x ∈ i.val ∧ M.patch i k ⊆ U :=
  (isOpen_iff.mp ho).1 x hp

theorem tail_of_open {U : Set M.Space} {a} (ho : IsOpen U) (hp : limit a ∈ U) :
    ∃ k, M.tail a k ⊆ U := (isOpen_iff.mp ho).2 a hp

variable (M)

theorem patch_open (i : M.core.base) (k : ℕ) : IsOpen (M.patch i k) :=
  isOpen_iff.mpr ⟨fun _ hp ↦ ⟨i, k, old_patch.mp hp, Subset.rfl⟩,
    fun _ hp ↦ tail_inside (limit_patch.mp hp) k⟩

theorem tail_open (a : Subtype M.Escapes) (k : ℕ) : IsOpen (M.tail a k) :=
  isOpen_iff.mpr ⟨fun _ hp ↦ (old_tail hp).elim, fun _ hp ↦
    ⟨k, by rw [limit_tail.mp hp]⟩⟩

theorem singleton_open (n : ℕ) : IsOpen ({added n} : Set M.Space) := by
  apply isOpen_iff.mpr
  constructor <;> intro _ hp <;> cases mem_singleton_iff.mp hp

end TopologyByExample.EscapingTraces.Data
