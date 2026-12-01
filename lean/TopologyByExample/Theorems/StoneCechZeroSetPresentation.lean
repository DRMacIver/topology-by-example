/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StoneCechZeroSetConstruction

/-!
# The zero-set presentation and the corrected extension formula

Closed sets are intersections of zero-sets. The extension value is the unique
point common to the image zero-set filter. Its closed inverse images are
intersections of membership sets for zero-set neighborhoods, not single
membership sets for the original closed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace unitInterval
namespace TopologyByExample.ZeroSets

variable {X : Type*} [TopologicalSpace X]

/-- A closed set and an exterior point have a separating zero-set neighborhood. -/
theorem exists_zeroSet_neighborhood [CompletelyRegularSpace X] {A : Set X}
    (hA : IsClosed A) {p : X} (hp : p ∉ A) :
    ∃ Z : ZeroSet X, A ⊆ interior (Z : Set X) ∧ p ∉ (Z : Set X) := by
  obtain ⟨g, hg, hgp, hgA⟩ := CompletelyRegularSpace.completely_regular p A hA hp
  let Z : ZeroSet X := ⟨{x | (1 / 2 : ℝ) ≤ g x},
    isZeroSet_ge (continuous_subtypeVal.comp hg) (1 / 2)⟩
  refine ⟨Z, ?_, ?_⟩
  · intro x hx
    apply mem_interior_iff_mem_nhds.mpr
    have ho : IsOpen {x | (1 / 2 : ℝ) < g x} :=
      isOpen_lt continuous_const (continuous_subtypeVal.comp hg)
    refine mem_of_superset (ho.mem_nhds ?_) (fun x h ↦ by
      change (1 / 2 : ℝ) ≤ g x
      exact le_of_lt h)
    change (1 / 2 : ℝ) < g x
    rw [hgA hx]
    norm_num
  · change ¬ (1 / 2 : ℝ) ≤ g p
    rw [hgp]
    norm_num

/-- In a completely regular space, zero-sets form a closed basis. -/
theorem IsClosed.eq_iInter_zeroSets [CompletelyRegularSpace X] {A : Set X} (hA : IsClosed A) :
    A = ⋂ (Z : ZeroSet X) (_ : A ⊆ (Z : Set X)), (Z : Set X) := by
  ext x
  constructor
  · intro hx
    exact mem_iInter.mpr fun Z ↦ mem_iInter.mpr fun hZ ↦ hZ hx
  · intro hx
    by_contra hn
    obtain ⟨Z, hAZ, hxZ⟩ := exists_zeroSet_neighborhood hA hn
    exact hxZ (mem_iInter.mp (mem_iInter.mp hx Z) (hAZ.trans interior_subset))

namespace ZUltrafilter

variable {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]

/-- The image zero-set filter has exactly the extension value as its common point. -/
theorem iInter_pullback_members {f : X → Y} (hf : Continuous f) (F : ZUltrafilter X) :
    (⋂ (Z : ZeroSet Y) (_ : pullback hf Z ∈ F.val), (Z : Set Y)) = {value f F} := by
  ext y
  constructor
  · intro hy
    by_contra hne
    have hny : value f F ∉ ({y} : Set Y) := by
      simpa only [mem_singleton_iff, eq_comm] using hne
    obtain ⟨g, hg, hg0, hg1⟩ := CompletelyRegularSpace.completely_regular
      (value f F) {y} isClosed_singleton hny
    let V : ZeroSet Y := ⟨{z | (g z : ℝ) ≤ 1 / 2},
      isZeroSet_le (continuous_subtypeVal.comp hg) (1 / 2)⟩
    have hvi : value f F ∈ interior (V : Set Y) := by
      apply mem_interior_iff_mem_nhds.mpr
      have ho : IsOpen {z | (g z : ℝ) < 1 / 2} :=
        isOpen_lt (continuous_subtypeVal.comp hg) continuous_const
      refine mem_of_superset (ho.mem_nhds ?_) (fun z h ↦ by
        change (g z : ℝ) ≤ 1 / 2
        exact le_of_lt h)
      change (g (value f F) : ℝ) < 1 / 2
      rw [hg0]
      norm_num
    have hyV := mem_iInter.mp (mem_iInter.mp hy V) (mem_of_value_mem_interior hf F V hvi)
    change (g y : ℝ) ≤ 1 / 2 at hyV
    rw [hg1 (mem_singleton _)] at hyV
    norm_num at hyV
  · rintro rfl
    exact mem_iInter.mpr fun Z ↦ mem_iInter.mpr fun hZ ↦ value_mem_of_mem hf F Z hZ

/-- Correct inverse-image formula: closed sets use all zero-set neighborhoods. -/
theorem preimage_closed_eq_iInter {f : X → Y} (hf : Continuous f) {A : Set Y}
    (hA : IsClosed A) :
    value f ⁻¹' A =
      ⋂ (Z : ZeroSet Y) (_ : A ⊆ interior (Z : Set Y)), basic (pullback hf Z) := by
  ext F
  constructor
  · intro hF
    exact mem_iInter.mpr fun Z ↦ mem_iInter.mpr fun hZ ↦
      mem_of_value_mem_interior hf F Z (hZ hF)
  · intro hF
    by_contra hn
    obtain ⟨Z, hAZ, hFZ⟩ := exists_zeroSet_neighborhood hA hn
    exact hFZ (value_mem_of_mem hf F Z (mem_iInter.mp (mem_iInter.mp hF Z) hAZ))

/-- The zero-set compactification, with its precise evaluation-cube identification. -/
theorem zeroSet_compactification [T35Space X] :
    CompactSpace (ZUltrafilter X) ∧ T2Space (ZUltrafilter X) ∧
      IsDenseEmbedding (pure : X → ZUltrafilter X) ∧
      ∃ e : ZUltrafilter X ≃ₜ StoneCechConstruction.EvaluationClosure X,
        ∀ x, e (pure x) = StoneCechConstruction.unit X x :=
  ⟨inferInstance, inferInstance, isDenseEmbedding_pure,
    evaluationHomeomorph X, evaluationHomeomorph_pure⟩

/-- The extension characterized by its image zero-sets and closed inverse images. -/
theorem existsUnique_extension_described {f : X → Y} (hf : Continuous f) :
    ∃! g : ZUltrafilter X → Y, Continuous g ∧ g ∘ pure = f ∧
      (∀ F, (⋂ (Z : ZeroSet Y) (_ : pullback hf Z ∈ F.val), (Z : Set Y)) = {g F}) ∧
      ∀ A : Set Y, IsClosed A →
        g ⁻¹' A = ⋂ (Z : ZeroSet Y) (_ : A ⊆ interior (Z : Set Y)),
          basic (pullback hf Z) := by
  refine ⟨value f, ⟨continuous_value hf, funext (value_pure hf),
    iInter_pullback_members hf, fun _ hA ↦ preimage_closed_eq_iInter hf hA⟩, ?_⟩
  intro g hg
  apply denseRange_pure.equalizer hg.1 (continuous_value hf)
  funext x
  exact (congrFun hg.2.1 x).trans (value_pure hf x).symm

end ZUltrafilter
end TopologyByExample.ZeroSets
