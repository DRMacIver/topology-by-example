/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.PairControl
public import TopologyByExample.Theorems.ProjectiveTree.Covers

/-!
# Lindelöf subsets off the diagonal

For a tree reflecting pairs, an off-diagonal subset of the square
is Lindelöf precisely when countably many bit tests witness all
its inequalities. In particular such a subset is automatically
hereditarily Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveFree

open SuslinLine

open ProjectiveTree

variable {Y : Type} {D : Data Y} [TopologicalSpace Y] [SecondCountableTopology Y]

variable {A : Set (D.Space × D.Space)}

/-- Any subset of countably many rows and columns is Lindelöf. -/
theorem countable_lines_in_product {M N : Type*} [TopologicalSpace M] [TopologicalSpace N]
    [HereditarilyLindelofSpace M] [HereditarilyLindelofSpace N]
    {B : Set (M × N)} {K : Set M} {L : Set N} (hk : K.Countable) (hl : L.Countable)
    (h : ∀ x y, (x, y) ∈ B → x ∈ K ∨ y ∈ L) : IsLindelof B := by
  have := hk.to_subtype
  have := hl.to_subtype
  let X (x : K) := fun y : N ↦ (x.val,y)
  let Y (y : L) := fun x : M ↦ (x,y.val)
  have he : B = (⋃ x, X x '' (X x ⁻¹' B)) ∪ ⋃ y, Y y '' (Y y ⁻¹' B) := by
    refine subset_antisymm ?_ (union_subset (iUnion_subset fun _ ↦ image_preimage_subset _ _)
      (iUnion_subset fun _ ↦ image_preimage_subset _ _))
    rintro ⟨x,y⟩ hm
    rcases h x y hm with hx | hy
    · exact Or.inl (mem_iUnion.mpr ⟨⟨x,hx⟩,y,hm,rfl⟩)
    exact Or.inr (mem_iUnion.mpr ⟨⟨y,hy⟩,x,hm,rfl⟩)
  rw [he]
  exact (isLindelof_iUnion fun _ ↦ (HereditarilyLindelofSpace.isLindelof _).image
    (continuous_const.prodMk continuous_id)).union
    (isLindelof_iUnion fun _ ↦ (HereditarilyLindelofSpace.isLindelof _).image
      (continuous_id.prodMk continuous_const))

/-- The specialization to a bounded set of rows and columns in the square. -/
theorem countable_lines {L : Set D.Space} (hc : L.Countable)
    (h : ∀ x y, (x, y) ∈ A → x ∈ L ∨ y ∈ L) : IsLindelof A := by
  have := D.presentation.hereditarily_lindelof
  exact countable_lines_in_product hc hc h

/-- A single bit distinguishing all pairs suffices for Lindelöfness. -/
theorem separated_at_bit (ht : ReflectsPairs D.tree) (i : OmegaOne)
    (h : ∀ x y, (x, y) ∈ A → D.code x i ≠ D.code y i) : IsLindelof A := by
  refine isLindelof_iff_countable_subcover.mpr fun {ι} U ho hcov ↦ ?_
  obtain ⟨b,J,hJ,hb⟩ := pair_control ht i U ho
  have hc : IsLindelof (A \ ⋃ j ∈ J, U j) := by
    refine countable_lines (L := {x | D.tree.height x ≤ b})
      ((SouslinDowker.ofBinary D.tree).countable_below b) ?_
    rintro x y ⟨hm,hn⟩
    by_cases hx : D.tree.height x ≤ b
    · exact Or.inl hx
    by_cases hy : D.tree.height y ≤ b
    · exact Or.inr hy
    obtain ⟨j,hj,hs⟩ := hb x y (le_of_not_ge hx) (le_of_not_ge hy) (h x y hm) (hcov hm)
    exact (hn (mem_iUnion₂.mpr ⟨j,hj,hs x y (D.tree.prefix_refl _) (D.tree.prefix_refl _)
      (le_of_not_ge hx) (le_of_not_ge hy) rfl rfl⟩)).elim
  obtain ⟨K,hK,hk⟩ := hc.elim_countable_subcover U ho (fun _ hp ↦ hcov hp.1)
  refine ⟨J ∪ K,hJ.union hK,fun p hp ↦ ?_⟩
  by_cases h : p ∈ ⋃ j ∈ J, U j
  · obtain ⟨j,hj,hp'⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨j,Or.inl hj,hp'⟩
  obtain ⟨j,hj,hp'⟩ := mem_iUnion₂.mp (hk ⟨hp,h⟩)
  exact mem_iUnion₂.mpr ⟨j,Or.inr hj,hp'⟩

end TopologyByExample.ProjectiveFree
