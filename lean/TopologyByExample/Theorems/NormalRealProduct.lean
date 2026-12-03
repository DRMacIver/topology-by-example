/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerCompactProduct
public import TopologyByExample.Theorems.ClosedImageNormality
public import TopologyByExample.Operators.Sum
public import Mathlib.Topology.Order.AtTopBotIxx
public import Mathlib.Order.Filter.AtTopBot.Archimedean

/-!
# Normal products with the real line

A locally finite closed cover by normal subspaces yields a normal space, by
the closed quotient map from their disjoint sum. Applying this to unit-width
real intervals extends the compact-factor product theorem to the real line.
The ambient carrier may belong to any universe.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A locally finite closed cover by normal subspaces makes the ambient space normal. -/
theorem normalSpace_of_locallyFinite_closed_cover {X : Type*} {ι : Type*}
    [TopologicalSpace X] (F : ι → Set X) (hF : ∀ i, IsClosed (F i))
    (hlf : LocallyFinite F) (hcover : ⋃ i, F i = univ) [∀ i, NormalSpace (F i)] :
    NormalSpace X := by
  let f : (Σ i, F i) → X := fun p ↦ p.2.val
  have hfc : Continuous f := continuous_sigma fun _ ↦ continuous_subtypeVal
  have hclosed : IsClosedMap f := by
    intro C hC
    let G : ι → Set X := fun i ↦ (Subtype.val : F i → X) ''
      ((fun y : F i ↦ (⟨i, y⟩ : Σ j, F j)) ⁻¹' C)
    have hG : ∀ i, IsClosed (G i) := fun i ↦
      (hF i).isClosedMap_subtypeVal _ (hC.preimage continuous_sigmaMk)
    have hGsub : ∀ i, G i ⊆ F i := by
      rintro i _ ⟨x, _, rfl⟩
      exact x.property
    have he : f '' C = ⋃ i, G i := by
      ext x
      constructor
      · rintro ⟨⟨i, y⟩, hy, rfl⟩
        exact mem_iUnion.2 ⟨i, y, hy, rfl⟩
      · intro hx
        obtain ⟨i, y, hy, rfl⟩ := mem_iUnion.1 hx
        exact ⟨⟨i, y⟩, hy, rfl⟩
    rw [he]
    exact (hlf.subset hGsub).isClosed_iUnion hG
  apply normalSpace_of_closed_continuous_surjective hfc hclosed
  intro x
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover.symm ▸ mem_univ x)
  exact ⟨⟨i, x, hi⟩, rfl⟩

universe u

/-- The product of a normal countably paracompact space with the real line is normal. -/
theorem normalSpace_prod_real_of_countablyParacompactSpace {X : Type u}
    [TopologicalSpace X] [NormalSpace X] [CountablyParacompactSpace X] :
    NormalSpace (X × ℝ) := by
  let J : ℤ → Set ℝ := fun n ↦ Icc (n : ℝ) ((n : ℝ) + 1)
  let F : ℤ → Set (X × ℝ) := fun n ↦ univ ×ˢ J n
  have hJlf : LocallyFinite J := locallyFinite_Icc_of_tendsto
    tendsto_intCast_atTop_atTop
    (tendsto_atBot_add_const_right atBot 1 (tendsto_intCast_atBot_iff.2 tendsto_id))
  have hF : ∀ n, IsClosed (F n) := fun _ ↦ isClosed_univ.prod isClosed_Icc
  have hcover : ⋃ n, F n = univ := by
    apply eq_univ_of_forall
    intro p
    exact mem_iUnion.2 ⟨⌊p.2⌋, mem_univ _, Int.floor_le p.2,
      (Int.lt_floor_add_one p.2).le⟩
  have hnormal : ∀ n, NormalSpace (F n) := by
    intro n
    let : CompactSpace (J n) := isCompact_iff_compactSpace.1 isCompact_Icc
    let : NormalSpace (X × ULift.{u} (J n)) :=
      normalSpace_prod_of_countablyParacompactSpace
    let : NormalSpace (X × J n) :=
      ((Homeomorph.refl X).prodCongr (Homeomorph.ulift : ULift.{u} (J n) ≃ₜ J n)).symm
        |>.isClosedEmbedding.normalSpace
    exact ((Homeomorph.Set.prod univ (J n)).trans
      ((Homeomorph.Set.univ X).prodCongr (Homeomorph.refl (J n)))).isClosedEmbedding.normalSpace
  let := hnormal
  exact normalSpace_of_locallyFinite_closed_cover F hF (hJlf.prod_left (fun _ ↦ univ)) hcover

end TopologyByExample
