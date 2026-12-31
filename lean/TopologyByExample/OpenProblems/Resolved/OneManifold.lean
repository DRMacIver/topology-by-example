/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.OrderedBound
import TopologyByExample.Theorems.OrderedRecognitionCompact
import TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# A dimension obstruction in the first case of TBE-OP-3630

Each normal connected one-manifold is orderable or homeomorphic to the circle.
In either case the covering dimension is at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OneManifold

open Opit2Ch57To70

private theorem charts {X : Type} [TopologicalSpace X] (hm : IsTopManifold 1 X) :
    LocalModels.Charts X ℝ := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, ho, hx, ⟨e⟩⟩ := hm.2.2 x
  exact (((LocalModels.self (⟨x, hx⟩ : U)).change e).change
    (_root_.Homeomorph.funUnique (Fin 1) ℝ)).push ho.isOpenEmbedding_subtypeVal

private theorem circle {X : Type} [TopologicalSpace X] (e : X ≃ₜ Circle) :
    DimAtMostOneSpace X :=
  (Homeomorph.dimAtMostOneSpace_iff e).mpr PolishSpaces.circle_dimAtMostOne

private theorem dimension {X : Type} [TopologicalSpace X] (hm : IsTopManifold 1 X)
    [NormalSpace X] : DimAtMostOneSpace X := by
  have : T2Space X := hm.1
  have : ConnectedSpace X := hm.2.1
  have : LocallyOrderableSpace X := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨U, ho, hx, ⟨e⟩⟩ := hm.2.2 x
    refine ⟨U, ho.mem_nhds hx, ?_⟩
    exact (Homeomorph.linearlyOrderable_iff
      (e.trans (_root_.Homeomorph.funUnique (Fin 1) ℝ))).mpr ⟨inferInstance, inferInstance⟩
  by_cases h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder
  · have : GeneralizedOrderedSpace X := generalizedOrdered_of_orderable h
    exact GeneralizedOrderedSpace.dimAtMostOne
  have : CompactSpace X := by_contra fun hn ↦ h (OrderedRecognition.noncompact hn)
  have : SecondCountableTopology X := OrderedRecognition.compactCharts (charts hm)
  obtain ⟨e⟩ := OrderedRecognition.separableCircle h
  exact circle e

/-- TBE-OP-3630 fails at `n = 1`, regardless of the large inductive dimension. -/
public theorem not_op3630 : ¬ ChatyrkoNormalManifoldEqualDimLargeIndGtN := by
  intro hall
  obtain ⟨X, t, k, hm, hn, hk, _, hlow, _⟩ := hall 1 le_rfl
  apply hlow
  intro m U hu hc
  obtain ⟨V, hv, hsub, hcov, hmult⟩ :=
    (dimension hm).out.mono (show 1 ≤ k - 1 by omega) m U hu hc
  exact ⟨m, V, fun i ↦ ⟨hv i, i, hsub i⟩, hcov, hmult⟩

end TopologyByExample.OpenProblems.Resolved.OneManifold
