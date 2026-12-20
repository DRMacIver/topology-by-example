/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaJordan
public import TopologyByExample.Theorems.GammaPairDominating
public import TopologyByExample.Theorems.GammaPairFiniteSelection

/-!
# Two γ-sets of reals with non-Menger product under CH

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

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
