/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlmostHereditarilyLindelof
public import TopologyByExample.Theorems.RegularDiagonal
public import TopologyByExample.Theorems.UncountablePairColour

/-!
# Counting points by closed neighbourhoods

Almost hereditary Lindelöfness lets countably many chosen closures cover
the set on which we match colours. Matching an outside point contradicts
this cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.AlmostHereditarilyLindelof

variable {X : Type*} [TopologicalSpace X]

private theorem sequence (hc : CountableClosedPseudocharacter X) (x : X) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ x ∈ V n) ∧
      ∀ y, ∃ n, x ≠ y → y ∉ closure (V n) := by
  obtain ⟨U, hu, ho, he⟩ := hc x
  obtain ⟨V, hv⟩ := (hu.insert univ).exists_eq_range (insert_nonempty _ _)
  refine ⟨V, fun n ↦ ?_, fun y ↦ ?_⟩
  · have h : V n ∈ insert univ U := hv.symm ▸ mem_range_self n
    rcases h with h | h
    · rw [h]
      exact ⟨isOpen_univ, mem_univ _⟩
    exact ⟨(ho _ h).1, (ho _ h).2 rfl⟩
  by_cases h : x = y
  · exact ⟨0, fun hne ↦ (hne h).elim⟩
  have hy : y ∉ ⋂ u ∈ U, closure u := fun hy ↦ h (show y = x from he.subset hy).symm
  simp only [mem_iInter, not_forall] at hy
  obtain ⟨u, hu, hn⟩ := hy
  obtain ⟨n, rfl⟩ := hv.subset (mem_insert_of_mem univ hu)
  exact ⟨n, fun _ ↦ hn⟩

/-- Countable closed pseudocharacter bounds cardinality by the continuum. -/
theorem mk_le_continuum (h : AlmostHereditarilyLindelof X)
    (hc : CountableClosedPseudocharacter X) : #X ≤ 𝔠 := by
  by_contra! hx
  choose V ho he using sequence hc
  choose c hsep using he
  obtain ⟨H, b, -, hm⟩ := CardinalFunctions.match_colours c hx
  let U (x : H) := V x.val (c x.val b)
  obtain ⟨S, hs, hcov⟩ := h.elim U fun _ ↦ (ho _ _).1
  obtain ⟨y, hy, hcol⟩ := hm _ (image_subset_iff.mpr fun x _ ↦ x.property)
    (hs.image Subtype.val)
  have hm : y ∈ ⋃ i, U i := mem_iUnion.mpr ⟨⟨y, hy⟩, (ho _ _).2⟩
  obtain ⟨x, hxs, hxy⟩ := mem_iUnion₂.mp (hcov hm)
  obtain ⟨hne, heq⟩ := hcol x.val (mem_image_of_mem Subtype.val hxs)
  have hn := hsep x.val y hne
  rw [heq] at hn
  exact hn hxy

end TopologyByExample.AlmostHereditarilyLindelof
