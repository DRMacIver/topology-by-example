/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBandSquare
public import TopologyByExample.Theorems.ProjectionBandsInputs
import TopologyByExample.Theorems.ProjectionBandsCozero
import TopologyByExample.Theorems.ProjectionBandsDimension
import TopologyByExample.Theorems.ProjectionFilterCompact
import TopologyByExample.Theorems.ProjectionFilterLocal
import TopologyByExample.Theorems.ProjectionFilterTrace

/-!
# A radial star failing weak Lindelöfness and the compact test

Take one copy of a rigid square for every countable ordinal, marking
distinct points on an edge, and attach a two-sphere at the common
centre. The strict continuum bound keeps discrete sets small even
though a closed discrete uncountable set remains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.IndependentProjection

open Bands

/-- Coordinate changes 26 and 29 under failure of the continuum hypothesis. -/
theorem inputs_bands (hc : ¬ 𝔠 = aleph.{0} 1) : Inputs (Generators.changes [26, 29]) := by
  have h := aleph_one_le_continuum.lt_of_ne (Ne.symm hc)
  have := CWManifolds.sphere_simplyConnected
  have := RigidSquare.compactSpace
  have := RigidSquare.nontrivial
  have := RigidSquare.metrizableSpace
  have := RigidSquare.secondCountableTopology
  have := RigidSquare.finiteDimensionalSpace
  have := RigidSquare.countableDimensionalSpace
  have := square_locallyPathConnected
  have : ∀ i, ConnectedSpace {x // x ≠ (squares i).o} := squares_connected
  let Y := Space squares
  let s := Classical.arbitrary Tag.S
  let W := Tagged squares s
  have : Nontrivial Y := by
    let i := Classical.arbitrary OmegaOne
    exact Function.Injective.nontrivial
      (show Function.LeftInverse (retract i) (arm i : RigidSquare → Y) from retract_arm _).injective
  have : T2Space Y := Bands.t2
  have : RegularSpace Y := Bands.regular
  have : CountablePiCharacter Y := Bands.pi
  have : BaireSpace Y := Bands.baire
  have : FiniteDimensionalSpace Y := Bands.dim
  have : CountableDimensionalSpace Y := Bands.countableDim
  have : LocallyPathConnectedSpace Y := Bands.lpc
  have : T2Space W := (Tag.axes (s := s) (x := (Space.hub : Y))).isEmbedding.t2Space
  have : RadialSpace W := Bands.radial
  have : Alpha.Space .one W := Bands.alpha
  have : WeightAtMostContinuum W := Bands.weight
  have : CozeroComplementedSpace W := Bands.cozero
  exact Bands.inputs (s := s) squares_rigid (fun _ ↦ no_compact_neighbourhood)
    Bands.contraction Bands.not_k Bands.not_weak (extent h) Bands.size

end TopologyByExample.IndependentProjection
