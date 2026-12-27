/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.WeakBall
public import TopologyByExample.Theorems.BanachCK.ExtensionIsometry
public import TopologyByExample.Theorems.ScatteredDyadic
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Analysis.Real.Cardinality

/-!
# Banach–Mazur and isometric universality of C(K)

Every separable real normed space embeds linearly and isometrically
in C(K) for every nonscattered compact Hausdorff K. The presence of
the single space C([0,1]) already implies nonscatteredness. The proof
factors the embedding through functions on the weak-star dual ball
and then functions on the Hilbert cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set TopologicalSpace

namespace TopologyByExample.BanachCK

open Banach

variable {K : Type*} [TopologicalSpace K] [CompactSpace K]

/-- All compact metrizable sources embed isometrically into the Hilbert-cube
function space, also with Banach coefficients. -/
theorem nonempty_linearIsometry_hilbertCube_of_metrizable [MetrizableSpace K]
    (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] :
    Nonempty (C(K, E) →ₗᵢ[ℝ] C(ℕ → unitInterval, E)) := by
  let := metrizableSpaceMetric K
  obtain ⟨_, hi⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := K)
  exact nonempty_linearIsometry_of_isEmbedding E hi

/-- Every separable real normed space occurs isometrically in C of the Hilbert cube. -/
theorem nonempty_linearIsometry_hilbertCube (E : Type*) [NormedAddCommGroup E]
    [NormedSpace ℝ E] [SeparableSpace E] :
    Nonempty (E →ₗᵢ[ℝ] C(ℕ → unitInterval, ℝ)) := by
  obtain ⟨T⟩ := nonempty_linearIsometry_hilbertCube_of_metrizable (K := weakStarBall ℝ E) ℝ
  exact ⟨T.comp (weakStarBallIsometry ℝ E)⟩

/-- Uncountability rules out scatteredness for second countable spaces. -/
theorem not_scattered_of_uncountable {X : Type*} [TopologicalSpace X]
    [SecondCountableTopology X] (hu : ¬ Countable X) : ¬ ScatteredSpace X :=
  fun _ ↦ hu ScatteredSpace.countable

/-- The unit interval is uncountable. -/
theorem not_countable_unitInterval : ¬ Countable unitInterval := by
  have : Uncountable unitInterval := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_unitInterval]
    exact Cardinal.aleph0_lt_continuum
  exact not_countable

/-- **Banach–Mazur**. The same interval serves for every separable real normed space. -/
theorem banachMazur (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E] :
    Nonempty (E →ₗᵢ[ℝ] C(unitInterval, ℝ)) := by
  obtain ⟨T⟩ := nonempty_linearIsometry_hilbertCube E
  obtain ⟨p, hp, hs⟩ := exists_surjective_hilbertCube_of_not_scattered
    (not_scattered_of_uncountable not_countable_unitInterval)
  exact ⟨(pullbackIsometry ⟨p, hp⟩ hs).comp T⟩

variable [T2Space K]

/-- Isometric universality of C(K) for any nonscattered compact Hausdorff K. -/
theorem nonempty_linearIsometry_of_not_scattered (h : ¬ ScatteredSpace K)
    (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E] :
    Nonempty (E →ₗᵢ[ℝ] C(K, ℝ)) := by
  obtain ⟨T⟩ := banachMazur E
  obtain ⟨p, hp, hs⟩ := exists_surjective_unitInterval_of_not_scattered h
  exact ⟨(pullbackIsometry ⟨p, hp⟩ hs).comp T⟩

/-- A single test space characterizes nonscattered compacta. -/
theorem nonempty_linearIsometry_interval_iff :
    Nonempty (C(unitInterval, ℝ) →ₗᵢ[ℝ] C(K, ℝ)) ↔ ¬ ScatteredSpace K := by
  refine ⟨fun ⟨T⟩ _ ↦ ?_, fun h ↦ nonempty_linearIsometry_of_not_scattered h _⟩
  exact not_scattered_of_uncountable not_countable_unitInterval (scatteredSpace_of_linearIsometry T)

/-- The isometrically universal real C(K) spaces are exactly those on
nonscattered compacta. -/
theorem universal_iff_not_scattered :
    (∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E],
      Nonempty (E →ₗᵢ[ℝ] C(K, ℝ))) ↔ ¬ ScatteredSpace K :=
  ⟨fun h ↦ nonempty_linearIsometry_interval_iff.mp (h _),
    fun h _ _ _ _ ↦ nonempty_linearIsometry_of_not_scattered h _⟩

/-- For compact metrizable spaces the condition reduces to uncountability. -/
theorem not_scattered_iff_not_countable [MetrizableSpace K] :
    ¬ ScatteredSpace K ↔ ¬ Countable K := by
  refine ⟨fun h hc ↦ ?_, not_scattered_of_uncountable⟩
  obtain ⟨_, -, hs⟩ := exists_surjective_unitInterval_of_not_scattered h
  exact not_countable_unitInterval hs.countable

end TopologyByExample.BanachCK
