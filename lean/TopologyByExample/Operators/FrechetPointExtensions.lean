/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FrechetFiniteExtensions
public import TopologyByExample.Theorems.FrechetAlpha
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Strong and strict selection under one-point extensions

The α-properties pass to these extensions by removing the extra point
from each row. Together with the Fréchet–Urysohn property this suffices
for strong and strict selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {k : Alpha.Kind}

private theorem frechet_cofinite {A : Set X} {x : X} (hc : cofinite ≤ 𝓝 x)
    (hx : x ∈ closure A) : x ∈ seqClosure A := by
  rcases A.finite_or_infinite with hf | hi
  · have he : A = ⋃ y ∈ A, ({y} : Set X) := (biUnion_of_singleton A).symm
    rw [he, hf.closure_biUnion] at hx
    obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp hx
    exact ⟨fun _ ↦ y, fun _ ↦ hy, tendsto_const_nhds.mono_right
      (specializes_iff_mem_closure.mpr hm)⟩
  let e := hi.natEmbedding A
  exact ⟨fun n ↦ (e n).val, fun n ↦ (e n).property,
    ((Subtype.val_injective.comp e.injective).tendsto_cofinite.mono_left
      atTop_le_cofinite).mono_right hc⟩

private theorem frechet_open [FrechetUrysohnSpace X] {f : X → Y} (hf : IsOpenEmbedding f)
    (hp : ∀ y ∉ range f, IsOpen {y} ∨ cofinite ≤ 𝓝 y) : FrechetUrysohnSpace Y := by
  constructor
  intro A y hy
  by_cases h : y ∈ range f
  · obtain ⟨x, rfl⟩ := h
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp
      (show x ∈ closure (f ⁻¹' A) from hf.isOpenMap.preimage_closure_subset_closure_preimage hy)
    exact ⟨f ∘ u, hu, (hf.continuous.tendsto x).comp ht⟩
  rcases hp y h with ho | hc
  · obtain ⟨_, (rfl : _ = y), hm⟩ := mem_closure_iff.mp hy _ ho rfl
    exact subset_seqClosure hm
  exact frechet_cofinite hc hy

namespace ClosedExtension

/-- Each α-property is unchanged by closed extension. -/
theorem selection_alpha : Alpha.Space k (ClosedExtension X) ↔ Alpha.Space k X := by
  apply Alpha.finite_extension isEmbedding_some
  · simp [range_some]
  intro y hy
  rw [range_some, mem_compl_iff, not_not, mem_singleton_iff] at hy
  exact .inl (hy.symm ▸ isOpen_singleton_point)

private theorem selection_frechet [FrechetUrysohnSpace X] :
    FrechetUrysohnSpace (ClosedExtension X) := by
  constructor
  intro A y hy
  by_cases hp : point ∈ A
  · exact ⟨fun _ ↦ point, fun _ ↦ hp, tendsto_const_nhds.mono_right (point_specializes y)⟩
  induction y using ClosedExtension.rec with
  | point =>
    obtain ⟨_, (rfl : _ = point), hm⟩ := mem_closure_iff.mp hy _ isOpen_singleton_point rfl
    exact False.elim (hp hm)
  | coe x =>
    have hx : x ∈ closure (some ⁻¹' A) := by
      rw [isEmbedding_some.closure_eq_preimage_closure_image, image_preimage_eq_of_subset]
      · exact hy
      rw [range_some]
      exact fun _ h he ↦ hp ((mem_singleton_iff.mp he) ▸ h)
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
    exact ⟨some ∘ u, hu, (continuous_some.tendsto x).comp ht⟩

/-- The closed extension preserves and reflects strong selection. -/
theorem strong_iff : StronglyFrechetUrysohn (ClosedExtension X) ↔ StronglyFrechetUrysohn X := by
  refine ⟨fun h ↦ h.inducing isEmbedding_some.isInducing, fun h ↦ ?_⟩
  have := h.frechet
  have := selection_frechet (X := X)
  have := selection_alpha.mpr h.alphaFour
  exact StronglyFrechetUrysohn.of_alphaFour

/-- The closed extension preserves and reflects strict selection. -/
theorem strict_iff : StrictlyFrechetUrysohn (ClosedExtension X) ↔ StrictlyFrechetUrysohn X := by
  refine ⟨fun h ↦ h.inducing isEmbedding_some.isInducing, fun h ↦ ?_⟩
  have := h.frechet
  have := selection_frechet (X := X)
  have := selection_alpha.mpr h.alphaTwo
  exact StrictlyFrechetUrysohn.of_alphaTwo

end ClosedExtension

namespace OpenExtension

private theorem outside (y : OpenExtension X) (hy : y ∉ range some) :
    IsOpen {y} ∨ cofinite ≤ 𝓝 y := by
  rw [range_some, mem_compl_iff, not_not, mem_singleton_iff] at hy
  exact .inr (by rw [hy, nhds_point]; exact le_top)

/-- Each α-property is unchanged by open extension. -/
theorem selection_alpha : Alpha.Space k (OpenExtension X) ↔ Alpha.Space k X :=
  Alpha.finite_extension isEmbedding_some (by simp [range_some]) outside

/-- The open extension preserves and reflects strong selection. -/
theorem strong_iff : StronglyFrechetUrysohn (OpenExtension X) ↔ StronglyFrechetUrysohn X := by
  refine ⟨fun h ↦ h.inducing isEmbedding_some.isInducing, fun h ↦ ?_⟩
  have := h.frechet
  have := frechet_open (X := X) isOpenEmbedding_some outside
  have := selection_alpha.mpr h.alphaFour
  exact StronglyFrechetUrysohn.of_alphaFour

/-- The open extension preserves and reflects strict selection. -/
theorem strict_iff : StrictlyFrechetUrysohn (OpenExtension X) ↔ StrictlyFrechetUrysohn X := by
  refine ⟨fun h ↦ h.inducing isEmbedding_some.isInducing, fun h ↦ ?_⟩
  have := h.frechet
  have := frechet_open (X := X) isOpenEmbedding_some outside
  have := selection_alpha.mpr h.alphaTwo
  exact StrictlyFrechetUrysohn.of_alphaTwo

end OpenExtension

namespace CofinitePoint

private theorem outside (y : CofinitePoint X) (hy : y ∉ range base) :
    IsOpen {y} ∨ cofinite ≤ 𝓝 y := by
  cases y with
  | point => exact .inr cofinite_le
  | base x => exact False.elim (hy (mem_range_self _))

/-- Each α-property is unchanged by the cofinite-point extension. -/
theorem selection_alpha : Alpha.Space k (CofinitePoint X) ↔ Alpha.Space k X := by
  apply Alpha.finite_extension openEmbedding.isEmbedding _ outside
  apply (finite_singleton point).subset
  rintro (_ | x) hn
  · exact rfl
  exact False.elim (hn (mem_range_self _))

/-- The cofinite-point extension preserves and reflects strong selection. -/
theorem strong_iff : StronglyFrechetUrysohn (CofinitePoint X) ↔ StronglyFrechetUrysohn X := by
  refine ⟨fun h ↦ h.inducing openEmbedding.isEmbedding.isInducing, fun h ↦ ?_⟩
  have := h.frechet
  have := frechet_open (X := X) openEmbedding outside
  have := selection_alpha.mpr h.alphaFour
  exact StronglyFrechetUrysohn.of_alphaFour

/-- The cofinite-point extension preserves and reflects strict selection. -/
theorem strict_iff : StrictlyFrechetUrysohn (CofinitePoint X) ↔ StrictlyFrechetUrysohn X := by
  refine ⟨fun h ↦ h.inducing openEmbedding.isEmbedding.isInducing, fun h ↦ ?_⟩
  have := h.frechet
  have := frechet_open (X := X) openEmbedding outside
  have := selection_alpha.mpr h.alphaTwo
  exact StrictlyFrechetUrysohn.of_alphaTwo

end CofinitePoint

end TopologyByExample
