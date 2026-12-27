/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphSquare
public import TopologyByExample.Spaces.MooreGraphDecreasing
public import TopologyByExample.Spaces.MooreGraphReflection
public import TopologyByExample.Spaces.MooreGraphDevelopment

/-!
# Reflection failures witnessed by the walk graph

The vertex set is closed discrete of size ℵ₂ and its largest
separable subfamilies have size ℵ₁. Each subspace of size at most
ℵ₁ is metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Walks

open Set Cardinal TopologicalSpace DowkerAlephTwo SquareSequence

variable {C : Omega2 → Set Omega2} (hC : IsSquareSeq C)

theorem large : ℵ₁ < #Omega2 := by
  rw [mk_omega2]
  exact Order.lt_succ _

theorem size : #(graph hC).Space = Cardinal.aleph 2 := by
  have : Infinite Omega2 := aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.le.trans large.le)
  rw [Data.mk_space, mk_omega2, aleph_two_eq_succ_aleph_one]

theorem separated_iff (S : Set Omega2) : (graph hC).Separated S ↔ #S ≤ ℵ₁ := by
  refine ⟨(crossings hC).small aleph0_lt_aleph_one.le, fun hs ↦ ?_⟩
  obtain ⟨f, hf⟩ := isolates hC hs
  exact hf.separated

theorem expandsUpTo : ExpandsUpTo ℵ₁ (graph hC).Space :=
  ((graph hC).expandsUpTo_iff ℵ₁).mpr fun S ↦ (separated_iff hC S).mpr

theorem metricUpTo : MetricUpTo ℵ₁ (graph hC).Space :=
  ((graph hC).metricUpTo_iff ℵ₁ aleph0_lt_aleph_one.le).mpr (expandsUpTo hC)

theorem not_collectionwiseHausdorff : ¬CollectionwiseHausdorffSpace (graph hC).Space :=
  (crossings hC).not_collectionwiseHausdorff aleph0_lt_aleph_one.le large

theorem not_normal : ¬NormalSpace (graph hC).Space :=
  (crossings hC).not_normal aleph0_lt_aleph_one.le large

theorem not_countablyParacompact : ¬CountablyParacompactSpace (graph hC).Space :=
  (crossings hC).not_countablyParacompact aleph0_lt_aleph_one.le large

theorem not_metrizable : ¬MetrizableSpace (graph hC).Space :=
  fun h ↦ not_collectionwiseHausdorff hC ((graph hC).collectionwiseHausdorff_iff_metrizable.mpr h)

/-- The entire vertex set witnesses the failure of weak separation at ℵ₂. -/
theorem weak_failure : ∃ D : Set (graph hC).Space, IsClosed D ∧ IsDiscrete D ∧
    #D = Cardinal.aleph 2 ∧ ∀ E ⊆ D, Expands E → #E ≤ ℵ₁ := by
  refine ⟨_, (graph hC).isClosed_vertices, (graph hC).isDiscrete_vertices, ?_,
    fun _ ↦ (crossings hC).small_expansion aleph0_lt_aleph_one.le⟩
  rw [Data.mk_vertices, mk_omega2, aleph_two_eq_succ_aleph_one]

/-- A single graph simultaneously witnesses the separation and metrizability
failures under the closure-free square principle at ω₂. -/
theorem example_of_square (h : SquareOmegaOne) :
    ∃ (V : Type) (A : Data V), #A.Space = Cardinal.aleph 2 ∧ Develop.Moore A.Space ∧
      PseudonormalSpace A.Space ∧ ExpandsUpTo ℵ₁ A.Space ∧ MetricUpTo ℵ₁ A.Space ∧
      ¬CollectionwiseHausdorffSpace A.Space ∧ ¬MetrizableSpace A.Space ∧ ¬NormalSpace A.Space ∧
      ¬CountablyParacompactSpace A.Space ∧
      ∃ D : Set A.Space, IsClosed D ∧ IsDiscrete D ∧ #D = Cardinal.aleph 2 ∧
        ∀ E ⊆ D, Expands E → #E ≤ ℵ₁ := by
  obtain ⟨_, hC⟩ := h
  exact ⟨Omega2, graph hC, size hC, (graph hC).moore, pseudonormal hC, expandsUpTo hC,
    metricUpTo hC, not_collectionwiseHausdorff hC, not_metrizable hC,
    not_normal hC, not_countablyParacompact hC, weak_failure hC⟩

end TopologyByExample.MooreGraphs.Walks
