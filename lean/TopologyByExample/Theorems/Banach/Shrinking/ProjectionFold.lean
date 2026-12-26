/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.FibreMap
public import TopologyByExample.Theorems.Banach.Shrinking.Universal
public import Mathlib.Topology.Metrizable.Uniformity

/-!
# Collapsing the fibres over a closed copy of a product

Use two approximations to projection. A closed embedding provides the
copy of the product. A homeomorphism with an extra interval coordinate
lets us collapse the fibres over it. The horizontal movement in both
steps can be controlled simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

open Frechet TopologicalSpace

universe u

/-- Approximation properties of the base space needed to collapse fibres. -/
structure ProjectionData (X E : Type u) [TopologicalSpace X] [TopologicalSpace E] : Prop where
  intervals : IsNearHomeomorphism (@Prod.fst X (Lines × I))
  approximate : ∀ U : Set (X × X), IsOpen U → (∀ x, (x, x) ∈ U) →
    ∃ k : X × E → X, IsClosedEmbedding k ∧ ∀ p, (p.1, k p) ∈ U

theorem ProjectionData.of_banach {X E : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [CompleteSpace X] [MetricSpace E] [CompleteSpace E] (hi : ¬ FiniteDimensional ℝ X)
    (hw : Cardinals.weight (X × E) ≤ Cardinals.density X) : ProjectionData X E :=
  ⟨near_fst_lines_interval hi, fun _ ho hd ↦
    exists_isClosedEmbedding_approximation hi hw continuous_fst ho hd⟩

variable {X E : Type u} [MetricSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Collapse fibres over a closed copy of the entire product with
the Banach space. Both the embedding and the collapsing map can be
kept close to projection on the first factor. -/
theorem exists_projection_fold (hproj : ProjectionData X E)
    {U : Set (X × X)} (ho : IsOpen U) (hd : ∀ x, (x, x) ∈ U) :
    ∃ k : X × E → X, IsClosedEmbedding k ∧ (∀ w, (w.1, k w) ∈ U) ∧
      ∃ f : FibreMap X (Disk E), (∀ p, (p.1, (f.g p).1) ∈ U) ∧
        ∀ w, Contracts f.g (k w) (k w, centre E) := by
  obtain ⟨V, hv, he, hm⟩ := refine_three ho hd
  obtain ⟨u, hu, ha⟩ := hproj.approximate V hv he
  obtain ⟨c, hc⟩ := hproj.intervals V hv he
  let i : X → X × Lines × I := fun x ↦ (x, 0, 0)
  have hii : Function.LeftInverse Prod.fst i := fun _ ↦ rfl
  have hci : Continuous i := continuous_id.prodMk continuous_const
  let k := c ∘ i ∘ u
  have hk : IsClosedEmbedding k :=
    c.isClosedEmbedding.comp ((hii.isClosedEmbedding continuous_fst hci).comp hu)
  let := metrizableSpaceMetric (X × Lines)
  let e := (Homeomorph.prodAssoc X Lines I).trans c
  have he' (x : X) : ((e.symm x).1.1, x) ∈ V := by
    have h := hc (c.symm x)
    rw [c.apply_symm_apply] at h
    exact h
  refine ⟨k, hk, fun w ↦ hm (ha w) (he _) (hc (i (u w))), FibreMap.fold e, fun p ↦ ?_,
    fun w ↦ FibreMap.fold_contracts e (u w, 0)⟩
  have h := he' ((FibreMap.fold e).g p).1
  rw [FibreMap.fold_fst] at h
  exact hm (he _) (he' p.1) h

end TopologyByExample.Banach.Shrinking
