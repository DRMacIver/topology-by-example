/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPairDominating
public import TopologyByExample.Theorems.GammaPairFiniteSelection

/-!
# Two γ-sets of reals with non-Menger product under CH

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.SelectionPrinciples

/-- The Gerlits–Nagy property passes to a T₁ continuous image. -/
theorem GerlitsNagy.of_continuous_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T1Space Y] (hx : GerlitsNagy X)
    (f : X → Y) (hf : Continuous f) (hs : Surjective f) : GerlitsNagy Y := by
  classical
  apply selectionS1_of_omegaGamma
  intro 𝒰 h𝒰
  let V (U : 𝒰) : Set X := f ⁻¹' U.val
  have ho (U : 𝒰) : IsOpen (V U) := (h𝒰.1.isOpen _ U.property).preimage hf
  have hc : ∀ F : Finset X, ∃ U, (F : Set X) ⊆ V U := by
    intro F
    obtain ⟨U, hu, hF⟩ := h𝒰.2.finite_subset (F.image f)
    exact ⟨⟨U, hu⟩, fun x h ↦ hF (Finset.mem_image_of_mem f h)⟩
  obtain ⟨U, hU⟩ := (omegaGamma_of_selectionS1 hx).eventually_mem V ho hc
  refine ⟨range (fun n ↦ (U n).val), range_subset_iff.mpr (fun n ↦ (U n).property),
    range_mem_gammaCovers_of_eventually _ (fun n ↦ h𝒰.1.isOpen _ (U n).property)
    (fun n hn ↦ h𝒰.1.not_univ (hn ▸ (U n).property)) ?_⟩
  intro y
  obtain ⟨x, rfl⟩ := hs y
  exact hU x

end TopologyByExample.SelectionPrinciples

namespace TopologyByExample.GammaPair

open SelectionPrinciples

private theorem embed_sum (X Y : Set Bits) :
    ∃ A B : Set ℝ, Nonempty (X ≃ₜ A) ∧ Nonempty (Y ≃ₜ B) ∧ Nonempty ((X ⊕ Y) ≃ₜ ↥(A ∪ B)) := by
  let j : Bits → ℝ := Subtype.val ∘ cantorSetHomeomorphNatToBool.symm
  have hj : IsEmbedding j :=
    IsEmbedding.subtypeVal.comp cantorSetHomeomorphNatToBool.symm.isEmbedding
  let f : X → ℝ := j ∘ Subtype.val
  let g : Y → ℝ := (Homeomorph.addRight (2 : ℝ)) ∘ j ∘ Subtype.val
  have hf : IsEmbedding f := hj.comp IsEmbedding.subtypeVal
  have hg : IsEmbedding g :=
    (Homeomorph.addRight (2 : ℝ)).isEmbedding.comp (hj.comp IsEmbedding.subtypeVal)
  have hf' : range f ⊆ Iic 1 := by
    rintro _ ⟨x, rfl⟩
    exact (cantorSet_subset_unitInterval (cantorSetHomeomorphNatToBool.symm x.val).property).2
  have hg' : range g ⊆ Ici 2 := by
    rintro _ ⟨y, rfl⟩
    change (2 : ℝ) ≤ j y.val + 2
    exact le_add_of_nonneg_left
      (cantorSet_subset_unitInterval (cantorSetHomeomorphNatToBool.symm y.val).property).1
  have hd : Disjoint (Iic (1 : ℝ)) (Ici 2) :=
    disjoint_left.mpr fun _ h h' ↦ (show (1 : ℝ) < 2 by norm_num).not_ge
      ((mem_Ici.mp h').trans (mem_Iic.mp h))
  have hs := hf.sumElim hg
    (hd.mono (closure_minimal hf' isClosed_Iic) hg')
    (hd.mono hf' (closure_minimal hg' isClosed_Ici))
  have h : range (Sum.elim f g) = range f ∪ range g := by
    ext z
    constructor
    · rintro ⟨(x | y), rfl⟩
      · exact .inl (mem_range_self x)
      exact .inr (mem_range_self y)
    · rintro (⟨x, rfl⟩ | ⟨y, rfl⟩)
      · exact ⟨Sum.inl x, rfl⟩
      exact ⟨Sum.inr y, rfl⟩
  refine ⟨_, _, ⟨hf.toHomeomorph⟩, ⟨hg.toHomeomorph⟩, ?_⟩
  rw [← h]
  exact ⟨hs.toHomeomorph⟩

/-- Two γ-sets of reals can have a non-Menger product and a union
failing finite ω-to-ω selection. -/
theorem exists_real_pair (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ A B : Set ℝ, GerlitsNagy A ∧ GerlitsNagy B ∧ ¬Menger (A × B) ∧
      ¬SFinite (omegaCovers ↥(A ∪ B)) (omegaCovers ↥(A ∪ B)) := by
  obtain ⟨X, Y, hx, hy, d, hd, he⟩ := exists_dominating_pair hCH
  obtain ⟨A, B, ⟨a⟩, ⟨b⟩, ⟨e⟩⟩ := embed_sum X Y
  refine ⟨A, B, hx.of_continuous_surjective a a.continuous a.surjective,
    hy.of_continuous_surjective b b.continuous b.surjective, ?_, ?_⟩
  · let g := a.symm.prodCongr b.symm
    intro hm
    apply hm.not_isDominating_range (hd.comp g.continuous)
    rwa [g.surjective.range_comp]
  · intro hm
    exact (hm.menger_product_of_sum e.symm e.symm.continuous e.symm.surjective)
      |>.not_isDominating_range hd he

end TopologyByExample.GammaPair
