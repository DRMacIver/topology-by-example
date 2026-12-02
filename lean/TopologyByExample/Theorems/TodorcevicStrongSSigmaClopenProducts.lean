/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSSigmaClopen
public import Mathlib.Topology.Constructions.SumProd

/-!
# Countable clopen unions in products

If every open set in one factor is a countable clopen union and the other
factor is second countable and zero-dimensional, every open set in their
product is a countable clopen union. The proof groups open rectangles by a
countable clopen basis in the second factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The product of a countable clopen union and a clopen set is a countable clopen union. -/
theorem IsSigmaClopen.prod_clopen {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {U : Set X} {V : Set Y} (hU : IsSigmaClopen U) (hV : IsClopen V) :
    IsSigmaClopen (U ×ˢ V) := by
  obtain ⟨C, hCc, hC, rfl⟩ := hU
  refine ⟨(fun A ↦ A ×ˢ V) '' C, hCc.image _, ?_, ?_⟩
  · rintro _ ⟨A, hA, rfl⟩
    exact (hC A hA).prod hV
  · ext x
    simp only [mem_prod, mem_sUnion, mem_image, exists_exists_and_eq_and]
    aesop

/-- Open sets in a product with a second-countable zero-dimensional factor are sigma clopen. -/
theorem sigmaClopen_open_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology Y] [ZeroDimensionalSpace Y]
    (hX : ∀ U : Set X, IsOpen U → IsSigmaClopen U)
    {U : Set (X × Y)} (hU : IsOpen U) : IsSigmaClopen U := by
  classical
  obtain ⟨B, hBclopen, hBc, hB⟩ := (isTopologicalBasis_isClopen (X := Y)).exists_countable
  let : Countable B := hBc.to_subtype
  let V (b : B) : Set X := ⋃₀ {a : Set X | IsOpen a ∧ a ×ˢ b.val ⊆ U}
  have hVo (b : B) : IsOpen (V b) := isOpen_sUnion fun _ ha ↦ ha.1
  have hVU (b : B) : V b ×ˢ b.val ⊆ U := by
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    obtain ⟨a, ha, hxa⟩ := mem_sUnion.1 hx
    exact ha.2 ⟨hxa, hy⟩
  have he : U = ⋃ b : B, V b ×ˢ b.val := by
    apply Subset.antisymm
    · rintro ⟨x, y⟩ hxy
      obtain ⟨a, c, ha, hc, hxa, hyc, hac⟩ := isOpen_prod_iff.1 hU x y hxy
      obtain ⟨b, hb, hyb, hbc⟩ := hB.exists_subset_of_mem_open hyc hc
      refine mem_iUnion.2 ⟨⟨b, hb⟩, ?_, hyb⟩
      exact mem_sUnion.2 ⟨a, ⟨ha, (prod_mono subset_rfl hbc).trans hac⟩, hxa⟩
    · exact iUnion_subset hVU
  rw [he]
  exact IsSigmaClopen.iUnion fun b ↦ (hX (V b) (hVo b)).prod_clopen (hBclopen b.property)

end TopologyByExample
