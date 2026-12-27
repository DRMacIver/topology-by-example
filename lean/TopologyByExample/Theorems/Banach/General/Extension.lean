/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.Classification

/-!
# Extending maps and matching compact subsets of Fréchet spaces

An embedding of a compact space into an infinite-dimensional Fréchet
space is unique up to an ambient homeomorphism. The model also gives
a continuous extension theorem for Fréchet-valued maps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

variable {X : Type u} [AddCommGroup X] [Module ℝ X] [TopologicalSpace X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X] [LocallyConvexSpace ℝ X]
  [IsCompletelyMetrizableSpace X]
variable {Y : Type v} [AddCommGroup Y] [Module ℝ Y] [TopologicalSpace Y]
  [IsTopologicalAddGroup Y] [ContinuousSMul ℝ Y] [LocallyConvexSpace ℝ Y]
  [IsCompletelyMetrizableSpace Y]

/-- Every continuous Fréchet-valued map extends along a closed
embedding into a paracompact Hausdorff space. -/
theorem exists_frechet_extension {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [ParacompactSpace B] [T2Space B] {i : A → B} (hi : IsClosedEmbedding i)
    {f : A → X} (hf : Continuous f) :
    ∃ g : B → X, Continuous g ∧ ∀ x, g (i x) = f x := by
  obtain ⟨E, _, _, _, ⟨a⟩⟩ := frechet_banach_model X
  obtain ⟨g, hg, he⟩ := exists_extension_of_isClosedEmbedding hi (a.continuous.comp hf)
  exact ⟨a.symm ∘ g, a.symm.continuous.comp hg, fun x ↦ by
    rw [comp_apply, he, comp_apply, a.symm_apply_apply]⟩

/-- Compact embeddings into infinite-dimensional real Fréchet spaces
of the same density can be matched by a homeomorphism. -/
theorem frechet_matching (hx : ¬ FiniteDimensional ℝ X) (hy : ¬ FiniteDimensional ℝ Y)
    (hd : Cardinal.lift.{v} (density X) = Cardinal.lift.{u} (density Y))
    {K : Type*} [TopologicalSpace K] [CompactSpace K] {f : K → X} {g : K → Y}
    (hf : IsEmbedding f) (hg : IsEmbedding g) :
    ∃ e : X ≃ₜ Y, ∀ k, e (f k) = g k := by
  obtain ⟨E, _, _, _, hi, ⟨a⟩⟩ := infinite_banach_model hx
  obtain ⟨b⟩ := (frechet_homeomorph_iff_lift_density_eq hx hy).mpr hd
  let d := b.symm.trans a
  obtain ⟨e, he⟩ := banach_matching hi (a.isEmbedding.comp hf) (d.isEmbedding.comp hg)
  exact ⟨(a.trans e).trans d.symm, fun k ↦ by
    change d.symm (e ((a ∘ f) k)) = g k
    rw [he, comp_apply, d.symm_apply_apply]⟩

/-- A prescribed homeomorphism between compact subsets extends to the
ambient spaces whenever the ambient densities agree. -/
theorem frechet_extending_of_density (hx : ¬ FiniteDimensional ℝ X)
    (hy : ¬ FiniteDimensional ℝ Y)
    (hd : Cardinal.lift.{v} (density X) = Cardinal.lift.{u} (density Y))
    {A : Set X} {B : Set Y} (ha : IsCompact A) (u : A ≃ₜ B) :
    ∃ e : X ≃ₜ Y, ∀ x : A, e x = u x := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha
  exact frechet_matching hx hy hd IsEmbedding.subtypeVal
    (IsEmbedding.subtypeVal.comp u.isEmbedding)

end TopologyByExample.Banach
