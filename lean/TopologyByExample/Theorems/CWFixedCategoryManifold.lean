/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.CWFixedCategory
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.PiCharts
import TopologyByExample.Theorems.TinyBundle063

/-!
# Homogeneous CW-complexes of second category

An ambient interior point of an open cell has a Euclidean chart. In
a homogeneous CW-complex one such point suffices for a common chart
dimension everywhere. For a connected space, the local compactness
supplied by the charts gives the countability needed for a manifold.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- The interior of an open cell in the ambient topology consists of
points admitting Euclidean charts of that cell's dimension. -/
theorem cw_chart_of_mem_interior_openCell [cw : CWComplex (univ : Set X)]
    {x : X} {n : ℕ} {i : cw.cell n} (hx : x ∈ interior (cwOpenCell n i)) :
    LocalModels.At x (Fin n → ℝ) := by
  let e : PartialHomeomorph (Fin n → ℝ) X :=
    ⟨cw.map n i, (cw.continuousOn n i).mono
      ((cw.source_eq n i).subset.trans ball_subset_closedBall), cw.continuousOn_symm n i⟩
  let g : ball (0 : Fin n → ℝ) 1 ≃ₜ cwOpenCell n i :=
    e.homeomorphOfImageSubsetSource (cw.source_eq n i).symm.subset rfl
  let z : cwOpenCell n i := ⟨x, interior_subset hx⟩
  have hz : LocalModels.At (g.symm z) (Fin n → ℝ) :=
    LocalModels.At.pull isOpen_ball.isOpenEmbedding_subtypeVal (LocalModels.self _)
  have hz' : LocalModels.At z (Fin n → ℝ) := by
    simpa only [Homeomorph.apply_symm_apply] using hz.map g
  have hi := IsOpenEmbedding.inclusion (interior_subset (s := cwOpenCell n i))
    (isOpen_interior.preimage continuous_subtypeVal)
  have hp : LocalModels.At (⟨x, hx⟩ : interior (cwOpenCell n i)) (Fin n → ℝ) :=
    LocalModels.At.pull hi hz'
  exact hp.push isOpen_interior.isOpenEmbedding_subtypeVal

variable [h : CWComplexSpace X] [HomogeneousSpace X]

/-- A homogeneous CW-complex of second category is locally Euclidean
of a fixed dimension. No countability condition is required. -/
theorem cw_homogeneous_charts_of_secondCategory (hn : ¬ IsMeagre (univ : Set X)) :
    LocalModels.Fixed false X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  obtain ⟨n, i, x, hx⟩ := cw_exists_cell_interior_of_secondCategory hn
  have hc := cw_chart_of_mem_interior_openCell hx
  refine ⟨n, fun y ↦ ?_⟩
  obtain ⟨e, rfl⟩ := HomogeneousSpace.out x y
  exact hc.map e

/-- Every homogeneous CW-complex of second category is locally compact. -/
theorem cw_homogeneous_locallyCompact_of_secondCategory (hn : ¬ IsMeagre (univ : Set X)) :
    LocallyCompactSpace X :=
  (cw_homogeneous_charts_of_secondCategory hn).withBoundary.variable.locally_compact

/-- In a homogeneous CW-complex the Baire property and local compactness coincide. -/
theorem cw_homogeneous_baire_iff_locallyCompact : BaireSpace X ↔ LocallyCompactSpace X := by
  have : T2Space X := h.t2
  constructor
  · intro hb
    rcases isEmpty_or_nonempty X with _ | hn
    · infer_instance
    exact cw_homogeneous_locallyCompact_of_secondCategory
      (not_isMeagre_of_isOpen isOpen_univ univ_nonempty)
  · intro hl
    infer_instance

/-- A connected homogeneous CW-complex of second category is a
topological manifold without boundary. -/
theorem cw_connected_homogeneous_manifold_of_secondCategory [PreconnectedSpace X]
    (hn : ¬ IsMeagre (univ : Set X)) : LocalModels.Manifold false X := by
  have : T2Space X := h.t2
  have : LocallyCompactSpace X := cw_homogeneous_locallyCompact_of_secondCategory hn
  obtain ⟨hm, hs⟩ := cw_connected_locallyCompact_polish (X := X)
  exact LocalModels.manifold (cw_homogeneous_charts_of_secondCategory hn)

/-- A homogeneous CW-complex with the fixed-point property is compact. -/
theorem cw_homogeneous_fixedPointProperty_compact [FixedPointProperty X] : CompactSpace X := by
  have : LocallyCompactSpace X :=
    cw_homogeneous_baire_iff_locallyCompact.mp cw_fixedPointProperty_baire
  have : PreconnectedSpace X := PolishSpaces.fixedPointProperty_preconnected
  by_contra hnc
  exact cw_connected_locallyCompact_noncompact_not_fixedPointProperty hnc inferInstance

end TopologyByExample.CWComplexes
