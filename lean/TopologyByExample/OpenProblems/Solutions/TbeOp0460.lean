/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.TbeOp0478
public import TopologyByExample.Theorems.CozeroCoveringDimension

/-!
# Resolution of `TBE-OP-0460`

Thin wrapper delegating to `TopologyByExample.CozeroCoveringDimension` and
`TopologyByExample.UniversalGroupDimension`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Real TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.TbeOp0478

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0460

/-- If the real line and the circle embed as topological subgroups of a (not necessarily abelian)
Hausdorff topological group `G`, then the square `[0, 1]²` has a closed embedding into `G`. -/
theorem exists_isClosedEmbedding_square_nonabelian {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (φ : Multiplicative ℝ →* G) (hφ : IsEmbedding φ)
    (ψ : Circle →* G) (hψ : IsEmbedding ψ) :
    ∃ f : (Fin 2 → unitInterval) → G, IsClosedEmbedding f :=
  CozeroCoveringDimension.exists_isClosedEmbedding_square_nonabelian φ hφ ψ hψ

/-- Refutation of `TBE-OP-0460`: there is no universal 1-dimensional separable metrizable
Hausdorff topological group. -/
theorem not_arhangelskiiUniversalSeparableMetricGroupDimN :
    ¬ Opit2Ch38To55.ArhangelskiiUniversalSeparableMetricGroupDimN := by
  intro h
  obtain ⟨H, _, _, _, _, _, _, hdim, huniv⟩ := h 1
  have : T2Space (Multiplicative ℝ) := inferInstanceAs (T2Space ℝ)
  have : SeparableSpace (Multiplicative ℝ) := inferInstanceAs (SeparableSpace ℝ)
  have : MetrizableSpace (Multiplicative ℝ) := inferInstanceAs (MetrizableSpace ℝ)
  obtain ⟨φ, hφ⟩ := huniv (Multiplicative ℝ) inferInstance inferInstance inferInstance
    inferInstance realLine_coveringDimLe_one
  obtain ⟨ψ, hψ⟩ := huniv Circle inferInstance inferInstance inferInstance inferInstance
    circle_coveringDimLe_one
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_square_nonabelian φ hφ ψ hψ
  exact not_coveringDimLe_one_of_isClosedEmbedding hf hdim

end TopologyByExample.OpenProblems.Solutions.TbeOp0460
