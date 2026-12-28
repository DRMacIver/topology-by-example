/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeterminingCoverBasic

/-!
# Points of countable pseudocharacter in a determining cover

Countably many relative open neighbourhoods cut a point out in each
member through it. After shrinking to closed neighbourhoods, the
remaining points of the intersection form a closed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeterminingCover

universe u

variable {X : Type u} [TopologicalSpace X]

theorem ambient_opens {P : Set X} {x : X} (hx : x ∈ P) (h : IsGδ ({⟨x, hx⟩} : Set P)) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ x ∈ U n) ∧
      ∀ y ∈ P, (∀ n, y ∈ U n) → y = x := by
  obtain ⟨V, hv, he⟩ := h.eq_iInter_nat
  choose U hu hV using (fun n ↦ isOpen_induced_iff.mp (hv n))
  refine ⟨U, fun n ↦ ⟨hu n, ?_⟩, ?_⟩
  · have hm : (⟨x, hx⟩ : P) ∈ ⋂ n, V n := he.symm ▸ mem_singleton _
    exact (show (⟨x, hx⟩ : P) ∈ Subtype.val ⁻¹' U n by
      rw [hV n]
      exact mem_iInter.mp hm n)
  intro y hy h
  have hm : (⟨y, hy⟩ : P) ∈ ⋂ n, V n := by
    apply mem_iInter.mpr
    intro n
    rw [← hV n]
    exact h n
  rw [← he, mem_singleton_iff] at hm
  exact congrArg Subtype.val hm

namespace Cover

variable (c : Cover X) [RegularSpace X]

theorem points (h : ∀ P ∈ c.family, ∀ p : P, IsGδ ({p} : Set P))
    (x : X) : IsGδ ({x} : Set X) := by
  obtain ⟨P, he⟩ := c.list_star x
  have hP (n : ℕ) : P n ∈ c.star x := he.symm ▸ mem_range_self _
  choose U hu hx using fun n ↦ ambient_opens (hP n).2 (h _ (hP n).1 _)
  choose F hf hc hs using fun n m ↦ exists_mem_nhds_isClosed_subset
    ((hu n m).1.mem_nhds (hu n m).2)
  let H := ⋂ n, ⋂ m, F n m
  have hH : IsClosed H := isClosed_iInter fun n ↦ isClosed_iInter (hc n)
  have hd : IsClosed (H \ {x}) := by
    refine c.closed_sdiff hH ?_
    intro Q hQ y hy hy'
    obtain ⟨n, rfl⟩ := he ▸ hQ
    exact hx n y hy (fun m ↦ hs n m (mem_iInter₂.mp hy' n m))
  have hi : ({x} : Set X) = (H \ {x})ᶜ ∩ ⋂ n, ⋂ m, interior (F n m) := by
    refine Subset.antisymm ?_ ?_
    · rintro _ rfl
      exact ⟨fun h ↦ h.2 rfl, mem_iInter₂.mpr fun n m ↦
        mem_interior_iff_mem_nhds.mpr (hf n m)⟩
    rintro y ⟨hy, hm⟩
    by_contra hne
    exact hy ⟨mem_iInter₂.mpr fun n m ↦ interior_subset (mem_iInter₂.mp hm n m), hne⟩
  rw [hi]
  exact hd.isOpen_compl.isGδ.inter (IsGδ.iInter fun _ ↦
    IsGδ.iInter_of_isOpen fun _ ↦ isOpen_interior)

end Cover

end TopologyByExample.DeterminingCover
