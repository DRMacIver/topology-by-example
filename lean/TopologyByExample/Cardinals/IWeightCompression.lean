/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.IWeight
public import TopologyByExample.Cardinals.DiagonalFamilies
public import TopologyByExample.Theorems.RegularDiagonalCriteria
public import TopologyByExample.Theorems.Submetrizable
import Mathlib.Tactic.TypeStar

/-!
# i-weight, regular diagonal degree and separable compressions

Evaluation of a countable separating family embeds a coarser topology
into a countable power of the line. Conversely a separable metrizable
compression has countable network weight. Pull back the real diagonal
on each coordinate to estimate the regular diagonal degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [τ : TopologicalSpace X]

/-- A separable compression witnesses the separation required for i-weight. -/
theorem functionallyHausdorff_of_separableCompression (h : SeparableCompression X) :
    FunctionallyHausdorffSpace X := by
  have : SubmetrizableSpace X := SeparableCompression.submetrizable
  infer_instance

/-- Evaluating a separating family gives a continuous injection into real sequences
indexed by the family. -/
theorem SeparatesPoints.evaluation {F : Set C(X, ℝ)} (h : SeparatesPoints F) :
    Continuous (fun x : X ↦ fun f : F ↦ f.val x) ∧
      Function.Injective (fun x : X ↦ fun f : F ↦ f.val x) := by
  refine ⟨continuous_pi fun f ↦ f.val.continuous, fun x y he ↦ ?_⟩
  by_contra hn
  obtain ⟨f, hf, hxy⟩ := h x y hn
  exact hxy (congrFun he ⟨f, hf⟩)

/-- Evaluation of a countable family yields a separable metrizable compression. -/
theorem SeparatesPoints.compression {F : Set C(X, ℝ)} (h : SeparatesPoints F)
    (hc : F.Countable) : SeparableCompression X := by
  let := hc.to_subtype
  let f := fun x : X ↦ fun g : F ↦ g.val x
  obtain ⟨hf, hi⟩ := h.evaluation
  refine ⟨⟨induced f inferInstance, continuous_iff_le_induced.mp hf, ?_⟩⟩
  let : TopologicalSpace X := induced f inferInstance
  have he : IsEmbedding f := ⟨⟨rfl⟩, hi⟩
  have := he.isInducing.secondCountableTopology
  exact ⟨he.metrizableSpace, inferInstance⟩

private theorem iWeight_metric [MetrizableSpace X] [SeparableSpace X] : iWeight X ≤ ℵ₀ := by
  let := pseudoMetrizableSpaceUniformity X
  have := pseudoMetrizableSpaceUniformity_countably_generated X
  have := UniformSpace.secondCountable_of_separable X
  exact (iWeight_le_networkWeight X).trans
    ((networkWeight_le_weight X).trans (weight_eq_aleph0_iff.mpr this).le)

/-- A separable metrizable compression has countable i-weight. -/
theorem iWeight_le_of_separableCompression (h : SeparableCompression X) : iWeight X ≤ ℵ₀ := by
  obtain ⟨t, ht, hm, hs⟩ := h.exists_topology
  have hi : @FunctionallyHausdorffSpace X t := by
    let := t
    infer_instance
  exact (@iWeight_le_of_injective X X τ t hi id
    (@continuous_id_of_le X τ t ht) Function.injective_id).trans
    (@iWeight_metric X t hm hs)

/-- Countable i-weight is equivalent to admitting a separable metrizable compression. -/
theorem iWeight_eq_aleph0_iff [FunctionallyHausdorffSpace X] :
    iWeight X = ℵ₀ ↔ SeparableCompression X := by
  constructor
  · intro h
    obtain ⟨F, hc, he⟩ := (iWeight_le_iff le_rfl).mp h.le
    exact he.compression (le_aleph0_iff_set_countable.mp hc)
  exact fun h ↦ (iWeight_le_of_separableCompression h).antisymm (aleph0_le_iWeight X)


/-- The equalizer of each real coordinate is a regular Gδ set in the square. -/
theorem regularDiagonalDegree_le_iWeight (X : Type u) [TopologicalSpace X]
    [FunctionallyHausdorffSpace X] : regularDiagonalDegree X ≤ iWeight X := by
  have hk := aleph0_le_iWeight X
  obtain ⟨F, hc, he⟩ := (iWeight_le_iff hk).mp le_rfl
  let E (f : F) := Prod.map f.val f.val ⁻¹' diagonal ℝ
  have hd : diagonal X = ⋂ f, E f := by
    ext ⟨x, y⟩
    constructor
    · intro (h : x = y)
      exact mem_iInter.mpr fun f ↦ congrArg f.val h
    · intro h
      by_contra hn
      obtain ⟨f, hf, hxy⟩ := he x y hn
      exact hxy (mem_iInter.mp h ⟨f, hf⟩)
  rw [regularDiagonalDegree_le_iff hk, hd]
  refine HasOpenIntersection.iInter hk (lift_le.mpr hc) fun f ↦ ?_
  have hr : IsRegularGDelta (diagonal ℝ) := RegularGDeltaDiagonal.of_submetrizable
  obtain ⟨U, hu, ho, hm⟩ := hr.preimage (f.val.continuous.prodMap f.val.continuous)
  exact ⟨U, ho, hm, (le_aleph0_iff_set_countable.mpr hu).trans hk⟩

end TopologyByExample.Cardinals
