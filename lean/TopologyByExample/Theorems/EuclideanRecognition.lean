/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanRecognitionBaire
public import TopologyByExample.Theorems.EuclideanRecognitionCover
public import TopologyByExample.Theorems.EuclideanRecognitionPosition
public import TopologyByExample.Theorems.EuclideanRecognitionSeparation
public import TopologyByExample.Theorems.LeafBundle003
public import TopologyByExample.Theorems.TinyBundle045

/-!
# The Menger–Nöbeling embedding theorem

A separable metric space of covering dimension at most n embeds in Euclidean
space of dimension 2n + 1. Bounded embeddings are dense among bounded continuous
maps with the uniform metric. This yields an intrinsic characterisation of
the spaces embeddable in Euclidean space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped BoundedContinuousFunction

namespace TopologyByExample.EuclideanRecognition

variable {X : Type*} [TopologicalSpace X]

/-- The Menger–Nöbeling approximation theorem for bounded maps. -/
theorem dense [MetrizableSpace X] [SecondCountableTopology X] {n d : ℕ}
    (hn : CoveringDimLe X n) (hd : 2 * n + 1 ≤ d) :
    Dense {f : X →ᵇ (Fin d → ℝ) | IsEmbedding f} := by
  apply dense_embeddings
  intro A B ha hb hab
  apply Metric.dense_iff.mpr
  intro f ε he
  have hp : 0 < ε / 4 := by positivity
  obtain ⟨m, u, v, hu, hs, hc, hz, hv⟩ := cover hn ha hb hab f hp
  obtain ⟨w, hw, hi⟩ := generalPositionAffine v hp
  have hw' (i x) (h : u i x ≠ 0) : dist (f x) (w i) ≤ ε / 2 := by
    have h' := dist_triangle (f x) (v i) (w i)
    rw [dist_comm (v i) (w i)] at h'
    linarith [hv i x h, hw i]
  obtain ⟨g, hg, hgw⟩ := approximate f u w hu hs (half_pos he) hw'
  obtain ⟨r, hr, h⟩ := separate hd u w hu hs hc hz hi
  refine ⟨g, (dist_comm g f).trans_lt (hg.trans_lt (half_lt_self he)), ?_⟩
  refine ⟨r, hr, fun x hx y hy ↦ ?_⟩
  rw [hgw x, hgw y]
  exact h x hx y hy

/-- A space of finite covering dimension n embeds in dimension 2n + 1
under the second-countable metrizable hypotheses. -/
theorem mengerNobeling [MetrizableSpace X] [SecondCountableTopology X]
    {n : ℕ} (hn : CoveringDimLe X n) :
    ∃ f : X → (Fin (2 * n + 1) → ℝ), IsEmbedding f := by
  obtain ⟨f, hf⟩ := (dense hn le_rfl).nonempty
  exact ⟨f, hf⟩

/-- The intrinsic conditions suffice for embedding in Euclidean space. -/
theorem euclidean [MetrizableSpace X] [SecondCountableTopology X] [FiniteDimensionalSpace X] :
    EuclideanEmbeddable X := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  obtain ⟨f, hf⟩ := mengerNobeling hn
  exact ⟨_, inferInstanceAs (Finite (Fin (2 * n + 1))), f, hf⟩

/-- Recognition of subspaces of finite-dimensional Euclidean spaces. -/
theorem iff_euclidean : EuclideanEmbeddable X ↔
    MetrizableSpace X ∧ SecondCountableTopology X ∧ FiniteDimensionalSpace X := by
  constructor
  · intro h
    exact ⟨EuclideanEmbeddable.metrizable, EuclideanEmbeddable.second_countable,
      EuclideanEmbeddable.finite_dimensional⟩
  · rintro ⟨hm, hs, hf⟩
    exact euclidean

end TopologyByExample.EuclideanRecognition
