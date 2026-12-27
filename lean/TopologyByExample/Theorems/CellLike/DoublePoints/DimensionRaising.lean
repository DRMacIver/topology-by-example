/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DoublePoints.Quotient
public import TopologyByExample.Theorems.CellLike.DoublePoints.FibreImages

/-!
# Enlarging the source of a cell-like map with controlled double points

An embedding into the ambient compactum suffices for the ordinary
enlargement argument. Here one may allow double points if no point
of the original target participates in more than one identification.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CellLike

open scoped unitInterval

namespace PairedFibres

variable {X Y Z : Type*} {f : X → Y} {p : X → Z} (h : PairedFibres f p)

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    [CompactSpace X] [T2Space X] [T2Space Y] [MetrizableSpace Z]

theorem cellMap (hf : CellMap f) (hp : Continuous p) : CellMap h.collapse := by
  refine ⟨continuous_quotient_mk', Quotient.mk_surjective, fun w ↦ ?_⟩
  obtain ⟨z, rfl⟩ := (show Surjective h.collapse from Quotient.mk_surjective) w
  by_cases hz : z ∈ range p
  · obtain ⟨x, rfl⟩ := hz
    rw [h.fibre]
    rcases h.class_cases (f x) with he | ⟨u, v, -, e, ep, huv⟩
    · have hs : {u | Enlarge.Rel f p (f x) (f u)} = f ⁻¹' {f x} :=
        Set.ext fun u ↦ ⟨he _, fun hu ↦ Or.inl (Eq.symm hu)⟩
      rw [hs]
      exact h.single hf hp (f x)
    · have hs : {a | Enlarge.Rel f p (f x) (f a)} = (f ⁻¹' {f u}) ∪ (f ⁻¹' {f v}) :=
        Set.ext fun a ↦ huv (f a)
      rw [hs]
      exact h.pair hf hp e ep
  · rw [h.outside hz]
    exact Compactum.of_subsingleton

end PairedFibres

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]
    [CompactSpace Z] [MetrizableSpace Z]

/-- Suppose a continuous map p from the domain of a dimension-raising
cell-like map f to a compact metrizable space Z satisfies `PairedFibres f p`.
Then Z also has a cell-like map onto an infinite-dimensional compact
metrizable space. -/
theorem dimension_raising_of_paired {f : X → Y} (hf : CellMap f) (hy : ∀ n, ¬CoveringDimLe Y n)
    {p : X → Z} (hp : Continuous p) (h : PairedFibres f p) :
    ∃ (W : Type) (_ : TopologicalSpace W) (q : Z → W), CompactSpace W ∧ MetrizableSpace W ∧
      (∀ n, ¬CoveringDimLe W n) ∧ CellMap q :=
  ⟨_, _, h.collapse, inferInstance, h.metrizable hf.1 hp,
    fun n hd ↦ hy n (h.dimension hf.1 hf.2.1 hp hd), h.cellMap hf hp⟩

end TopologyByExample.CellLike
