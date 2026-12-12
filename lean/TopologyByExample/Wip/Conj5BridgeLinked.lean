/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5Restoration

/-!
# Reducing a finite intersection support to one set

If a finite union meets all pairwise intersections of candidates, and every
candidate can be restricted to one side of a partition of each member of the
family, then a single member meets all pairwise intersections on a subcandidate.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman.
-/

@[expose] public section

open Set

namespace TopologyByExample.Conj5Bridge

open Conj5Restoration

/-- A finite family linking every pair of candidates can be reduced to one
index after passing to a subcandidate, given the partition hypothesis. -/
theorem linked_index {X : Type} [TopologicalSpace X] {n : ℕ} {d : Fin n → Set X}
    {Z : Set X} (hg : Good Z)
    (link : ∀ A B : Set X, A ⊆ Z → B ⊆ Z → Good A → Good B →
      (A ∩ B ∩ ⋃ i, d i).Nonempty)
    (split : ∀ i, ∀ Y : Set X, Y ⊆ Z → Good Y → ∀ P : Set X,
      ∃ A : Set X, A ⊆ Y ∧ Good A ∧ (A ∩ d i ⊆ P ∨ Disjoint (A ∩ d i) P)) :
    ∃ (i : Fin n) (Y : Set X), Y ⊆ Z ∧ Good Y ∧
      ∀ A B : Set X, A ⊆ Y → B ⊆ Y → Good A → Good B →
        (A ∩ B ∩ d i).Nonempty := by
  classical
  let Linked (I : Finset (Fin n)) (W : Set X) :=
    ∀ A B : Set X, A ⊆ W → B ⊆ W → Good A → Good B →
      (A ∩ B ∩ ⋃ i ∈ I, d i).Nonempty
  let Result (W : Set X) :=
    ∃ (i : Fin n) (Y : Set X), Y ⊆ W ∧ Good Y ∧
      ∀ A B : Set X, A ⊆ Y → B ⊆ Y → Good A → Good B →
        (A ∩ B ∩ d i).Nonempty
  have reduce (I : Finset (Fin n)) :
      ∀ W : Set X, W ⊆ Z → Good W → Linked I W → Result W := by
    refine Finset.strongInductionOn (p := fun J ↦
      ∀ W : Set X, W ⊆ Z → Good W → Linked J W → Result W) I ?_
    intro I ih W hWZ hW hI
    obtain ⟨x, _, hx⟩ := hI W W subset_rfl subset_rfl hW hW
    obtain ⟨i, hi, _⟩ := mem_iUnion₂.mp hx
    by_cases hex : ∃ V : Set X, V ⊆ W ∧ Good V ∧ Linked (I.erase i) V
    · obtain ⟨V, hVW, hV, hVI⟩ := hex
      obtain ⟨j, Y, hYV, hY, hYj⟩ := ih _ (Finset.erase_ssubset hi) V
        (hVW.trans hWZ) hV hVI
      exact ⟨j, Y, hYV.trans hVW, hY, hYj⟩
    have hfail : ¬Linked (I.erase i) W := fun h ↦ hex ⟨W, subset_rfl, hW, h⟩
    dsimp only [Linked] at hfail
    push Not at hfail
    obtain ⟨W₀, W₁, hW₀, hW₁, hGood₀, hGood₁, hmiss⟩ := hfail
    have cross (A B : Set X) (hA : A ⊆ W₀) (hB : B ⊆ W₁) (hAg : Good A) (hBg : Good B) :
        (A ∩ B ∩ d i).Nonempty := by
      obtain ⟨y, hyAB, hyD⟩ := hI A B (hA.trans hW₀) (hB.trans hW₁) hAg hBg
      obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp hyD
      have he : j = i := by
        by_contra hji
        have hy : y ∈ W₀ ∩ W₁ ∩ ⋃ j ∈ I.erase i, d j :=
          ⟨⟨hA hyAB.1, hB hyAB.2⟩, mem_iUnion₂.mpr ⟨j, Finset.mem_erase.mpr ⟨hji, hj⟩, hyj⟩⟩
        rw [hmiss] at hy
        exact hy
      exact ⟨y, hyAB, he ▸ hyj⟩
    refine ⟨i, W₀, hW₀, hGood₀, ?_⟩
    intro A B hA hB hAg hBg
    obtain ⟨C, hC, hCg, hP⟩ := split i W₁ (hW₁.trans hWZ) hGood₁ (A ∩ d i)
    rcases hP with hsub | hdisj
    · obtain ⟨y, hyBC, hyi⟩ := cross B C hB hC hBg hCg
      exact ⟨y, ⟨(hsub ⟨hyBC.2, hyi⟩).1, hyBC.1⟩, hyi⟩
    · obtain ⟨y, hyAC, hyi⟩ := cross A C hA hC hAg hCg
      exact (Set.disjoint_left.mp hdisj ⟨hyAC.2, hyi⟩ ⟨hyAC.1, hyi⟩).elim
  refine reduce Finset.univ Z subset_rfl hg ?_
  intro A B hAZ hBZ hA hB
  obtain ⟨x, hx, hxD⟩ := link A B hAZ hBZ hA hB
  obtain ⟨i, hi⟩ := mem_iUnion.mp hxD
  exact ⟨x, hx, mem_iUnion₂.mpr ⟨i, Finset.mem_univ i, hi⟩⟩

end TopologyByExample.Conj5Bridge
