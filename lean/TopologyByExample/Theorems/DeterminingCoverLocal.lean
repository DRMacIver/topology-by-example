/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeterminingCoverPoints
public import TopologyByExample.Theorems.DeterminingCoverShrink

/-!
# Finite local covers in A-spaces

If no finite union of members through x covers a neighbourhood of x,
remove increasingly many of them from shrinking neighbourhoods.
Closed selections would have closed union, contrary to the A-space
condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeterminingCover

universe u

variable {X : Type u} [TopologicalSpace X] [RegularSpace X]

namespace Cover

variable (c : Cover X)

theorem local_of_point (ha : ASpace X) {x : X} (hx : IsGδ ({x} : Set X)) : c.Local x := by
  by_contra hn
  obtain ⟨P, he⟩ := c.list_star x
  have hP (n : ℕ) : P n ∈ c.star x := he.symm ▸ mem_range_self _
  obtain ⟨V, hv, hc, hcut⟩ := shrink hx
  let A (n : ℕ) := V n \ ⋃ i ≤ n, P i
  have hA : Antitone A := by
    intro n m h z hz
    refine ⟨hv h hz.1, ?_⟩
    intro hs
    obtain ⟨i, hi, hp⟩ := mem_iUnion₂.mp hs
    exact hz.2 (mem_iUnion₂.mpr ⟨i, hi.trans h, hp⟩)
  have hcl (n : ℕ) : x ∈ closure (A n \ {x}) := by
    apply mem_closure_iff_nhds.mpr
    intro U hu
    by_contra hm
    apply hn
    refine ⟨P '' Iic n, (finite_Iic n).image _, image_subset_iff.mpr (fun i _ ↦ hP i),
      mem_of_superset (inter_mem hu (hc n).1) ?_⟩
    rintro y ⟨hy, hy'⟩
    rw [sUnion_image]
    by_contra h
    apply hm
    refine ⟨y, hy, ⟨hy', h⟩, ?_⟩
    rintro rfl
    exact h (mem_iUnion₂.mpr ⟨n, le_refl n, (hP n).2⟩)
  obtain ⟨B, hb, hnc⟩ := ha x A hA hcl
  apply hnc
  have hfb := fun n ↦ (hb n).1
  refine c.closed_at (closure_selection hfb (fun n ↦ (hb n).2.trans sdiff_subset)
    hv (fun n ↦ (hc n).2) hcut) ?_
  intro Q hq
  obtain ⟨n, rfl⟩ := he ▸ hq
  have heq : (Subtype.val : P n → X) ⁻¹' (⋃ i, B i) = Subtype.val ⁻¹' initial B n := by
    ext y
    constructor
    · intro hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp hy
      have hlt : i < n := lt_of_not_ge fun h ↦
        ((hb i).2 hi).2 (mem_iUnion₂.mpr ⟨n, h, y.property⟩)
      exact mem_iUnion₂.mpr ⟨i, hlt, hi⟩
    intro hy
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion.mpr ⟨i, hi⟩
  rw [heq]
  exact (initial_closed hfb n).preimage continuous_subtypeVal

theorem local_of_a (ha : ASpace X) (h : ∀ P ∈ c.family, ∀ p : P, IsGδ ({p} : Set P))
    (x : X) : c.Local x :=
  c.local_of_point ha (c.points h x)

end Cover

end TopologyByExample.DeterminingCover
