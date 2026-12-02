/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.GoodManifoldSlitCompletion

/-!
# Continuity across the inserted fibre

A map on the completed sum carrier is continuous if its old and fibre maps are
continuous and the old map has the prescribed limits at every newly inserted
point. The boundary limits are stated entirely in ambient slit coordinates,
so explicit inverse-height estimates can supply them for the blowdown map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SlitCompletion.Data

variable {Y : Type*} {T : Type*} {Z : Type*}
  [TopologicalSpace Y] [TopologicalSpace T] [TopologicalSpace Z] (D : Data Y T)

/-- The filter on old points approaching a new fibre point is exactly the coordinate
inverse-image filter of its ambient neighbourhoods. -/
theorem comap_old_nhds_fibre (t : T) :
    comap D.old (𝓝 (D.fibre t)) = comap D.oldMap (𝓝 (D.fibreMap t)) := by
  rw [D.coordinate.isInducing.nhds_eq_comap, comap_comap]
  rfl

/-- Continuous maps on the two pieces glue when their specified boundary limits agree. -/
theorem continuous_sumElim (bOld : Y → Z) (bFibre : T → Z)
    (hOld : Continuous bOld) (hFibre : Continuous bFibre)
    (hlimit : ∀ t : T,
      Tendsto bOld (comap D.oldMap (𝓝 (D.fibreMap t))) (𝓝 (bFibre t))) :
    Continuous (show D.Space → Z from Sum.elim bOld bFibre) := by
  apply continuous_iff_continuousAt.mpr
  intro p
  cases p with
  | inl y =>
    exact D.isOpenEmbedding_old.continuousAt_iff.mp hOld.continuousAt
  | inr t =>
    have ho : Tendsto bOld (comap D.old (𝓝 (D.fibre t))) (𝓝 (bFibre t)) := by
      rw [D.comap_old_nhds_fibre]
      exact hlimit t
    have hf : Tendsto bFibre (comap D.fibre (𝓝 (D.fibre t))) (𝓝 (bFibre t)) := by
      rw [← D.isClosedEmbedding_fibre.isInducing.nhds_eq_comap]
      exact hFibre.continuousAt
    exact (map_sumElim_eq (show Filter D.Space from 𝓝 (D.fibre t)) bOld bFibre).trans_le
      (sup_le ho hf)

end TopologyByExample.SlitCompletion.Data
