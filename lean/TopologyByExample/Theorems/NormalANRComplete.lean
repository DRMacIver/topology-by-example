/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalANRMichael
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.MetricSpace.Completion
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Completeness of metrizable absolute neighbourhood retracts for normal spaces

A dense embedding with a Gδ graph has Gδ image, since it admits a
left inverse continuous at each point of its image. Apply this to
the embedding in a metric completion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.IsNormalANR

universe u

variable {Y K : Type u} [TopologicalSpace Y] [TopologicalSpace K] [T1Space K] {e : Y → K}

/-- A densely embedded absolute neighbourhood retract for normal
spaces is a Gδ whenever the graph of its embedding is a Gδ. -/
theorem isGδ_range_of_graph (hY : IsNormalANR Y) (he : IsDenseEmbedding e)
    (hg : IsGδ {p : Y × K | e p.1 = p.2}) : IsGδ (range e) := by
  obtain ⟨f, hf, hc⟩ := hY.leftInverse_continuousAt_of_dense he
  obtain ⟨U, hu, heq⟩ := hg.eq_iInter_nat
  let g (x : K) := (f x, x)
  have hh : range e = ⋂ n, interior (g ⁻¹' U n) := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      have hy : g (e y) ∈ ⋂ n, U n := heq ▸ (show e (f (e y)) = e y by rw [hf y])
      have h : ContinuousAt g (e y) := (hc y).prodMk_nhds continuousAt_id
      exact mem_iInter.mpr fun n ↦ mem_interior_iff_mem_nhds.mpr
        (h.preimage_mem_nhds ((hu n).mem_nhds (mem_iInter.mp hy n)))
    · intro hx
      have hy : g x ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦
        show x ∈ g ⁻¹' U n from interior_subset (mem_iInter.mp hx n)
      exact ⟨f x, show g x ∈ {p : Y × K | e p.1 = p.2} from heq.symm ▸ hy⟩
  rw [hh]
  exact IsGδ.iInter_of_isOpen fun _ ↦ isOpen_interior

/-- In particular, a dense embedding in a space with a Gδ diagonal
has Gδ image. -/
theorem isGδ_range (hY : IsNormalANR Y) (he : IsDenseEmbedding e)
    (hd : IsGδ (diagonal K)) : IsGδ (range e) :=
  hY.isGδ_range_of_graph he (hd.preimage ((he.continuous.comp continuous_fst).prodMk
    continuous_snd))

open UniformSpace in
/-- Every metrizable absolute neighbourhood retract for normal spaces
is completely metrizable. -/
theorem completelyMetrizable [MetrizableSpace Y] (hY : IsNormalANR Y) :
    IsCompletelyMetrizableSpace Y := by
  let _ := metrizableSpaceMetric Y
  have he : IsDenseEmbedding ((↑) : Y → Completion Y) := Completion.isDenseEmbedding_coe
  have := (hY.isGδ_range he isClosed_diagonal.isGδ).isCompletelyMetrizableSpace
  exact he.isEmbedding.toHomeomorph.isClosedEmbedding.IsCompletelyMetrizableSpace

end TopologyByExample.IsNormalANR
