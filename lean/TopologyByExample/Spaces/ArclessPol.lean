/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolFan
public import TopologyByExample.Spaces.PolLayers
public import TopologyByExample.Spaces.SineGateConnected
public import TopologyByExample.Theorems.ArclessLiftDimension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# An arcless weakly infinite-dimensional continuum of uncountable dimension

Join Pol's compactum to a common tip by a family of segments indexed by
the Cantor set. The complement of the Rubin–Schori–Walsh copy still admits
a point-finite closed cover by pieces with finite coordinate embeddings.
Resolve a family of cuts in these pieces. This preserves connectedness
and the copy, keeps its complement countable-dimensional, and makes every
path constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ArclessPol

/-- Data for the resolution, including the embedded Rubin–Schori–Walsh space. -/
structure Model where
  /-- The connected fan above Pol's compactum. -/
  Y : Type
  /-- The topology of the fan. -/
  [topology : TopologicalSpace Y]
  /-- The fan is compact. -/
  [compact : CompactSpace Y]
  /-- The fan is metrizable. -/
  [metrizable : MetrizableSpace Y]
  /-- All segments share the tip. -/
  [connected : ConnectedSpace Y]
  /-- Map of the Rubin–Schori–Walsh space into the base. -/
  e : RSWSpace → Y
  emb : IsEmbedding e
  layered : Layered (range e)
  /-- Point-finite family of closed cuts missing the copy. -/
  cuts : Cuts (range e)

attribute [instance] Model.topology Model.compact Model.metrizable Model.connected

theorem exists_model : Nonempty Model := by
  have : CompactSpace PolCompactum := polCompactum_compact
  have : HasIsolatedPoint PolCompactum := polCompactum_hasIsolatedPoint
  obtain ⟨x, -⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := PolCompactum)
  have : Nonempty PolCompactum := ⟨x⟩
  obtain ⟨Y, t, j, hc, hm, hp, hj, hy⟩ := exists_fan_countableDimensional PolCompactum
  have he := hj.isEmbedding.comp isEmbedding_rswToPol
  have hd := he.isTotallyDisconnected_range.mpr rswSpace_totallyDisconnected
  have hl : Layered (range (j ∘ rswToPol)) := by
    rw [range_comp]
    exact Layered.extend hj exists_layers_countableDimensional hy
  have hs : Nonempty (Cuts (range (j ∘ rswToPol))) := by
    obtain ⟨F, hcl, hu, hf, -, hi⟩ := hl
    exact exists_cuts hd hcl hu hf hi
  exact ⟨@Model.mk Y t hc hm hp _ he hl hs.some⟩

/-- Fix a fan and a family of cuts. -/
def model : Model := Classical.choice exists_model

/-- The simultaneous resolution of the fan. -/
def Space : Type := model.cuts.Lift

instance : TopologicalSpace Space := inferInstanceAs (TopologicalSpace model.cuts.Lift)

theorem compact : CompactSpace Space := model.cuts.compact

theorem metrizable : MetrizableSpace Space := inferInstanceAs (MetrizableSpace model.cuts.Lift)

theorem connected : ConnectedSpace Space := SineGate.connected_pullback model.cuts.d

theorem totallyPathDisconnected : TotallyPathDisconnectedSpace Space := model.cuts.tpd

theorem weaklyInfiniteDimensional : WeaklyInfiniteDimensionalSpace Space :=
  model.cuts.weak (model.emb.isTotallyDisconnected_range.mpr rswSpace_totallyDisconnected)
    model.layered

/-- The lifted copy witnesses the failure of countable dimension. -/
theorem not_countableDimensional : ¬CountableDimensionalSpace Space := by
  intro h
  change CountableDimensionalSpace model.cuts.Lift at h
  let e : RSWSpace ≃ₜ (model.cuts.proj ⁻¹' range model.e) :=
    model.emb.toHomeomorph.trans model.cuts.over.symm
  have he : IsEmbedding (fun x ↦ (e x).val : RSWSpace → Space) :=
    IsEmbedding.subtypeVal.comp e.isEmbedding
  exact rswSpace_not_countableDimensional (PolishSpaces.countableDimensionalSpace_of_isEmbedding he)

theorem nontrivial : Nontrivial Space :=
  not_subsingleton_iff_nontrivial.mp fun _ ↦
    not_countableDimensional PolishSpaces.countableDimensional_of_subsingleton

end TopologyByExample.ArclessPol
