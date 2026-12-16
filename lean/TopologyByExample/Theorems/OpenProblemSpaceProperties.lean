/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SorgenfreyLine
import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Theorems.SpaceProperties.ArclessDispersion
public import TopologyByExample.Theorems.SpaceProperties.CofinitePowerCoherent
public import TopologyByExample.Theorems.SpaceProperties.DeletedPlankRadial
public import TopologyByExample.Theorems.SpaceProperties.LineTwoOriginsPowerArc
public import TopologyByExample.Theorems.SpaceProperties.MysiorCantorBendixson
public import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
public import TopologyByExample.Theorems.SpaceProperties.OpcSumNatHomeo
public import TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
public import TopologyByExample.Theorems.SpaceProperties.PseudoArcPowerDim

/-!
# Newly proved properties of canonical and operator-constructed spaces

Aggregator module re-exporting property proofs for canonical spaces and spaces constructed from
them via canonical operators (`TopologyByExample.Theorems.SpaceProperties.*`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblemSpaceProperties

/-- Mysior's space has finite Cantor–Bendixson rank. -/
theorem mysior_finiteCantorBendixsonRank : FiniteCantorBendixsonRankSpace Mysior :=
  TopologyByExample.SpaceProperties.MysiorCantorBendixson.finiteCantorBendixsonRankSpace

/-- The deleted Tychonoff plank is radial. -/
theorem deletedTychonoffPlank_radial : RadialSpace DeletedTychonoffPlank :=
  TopologyByExample.SpaceProperties.DeletedPlankRadial.radial_deletedPlank

/-- The arcless hereditarily decomposable continuum has a countable dispersion set. -/
theorem arclessDecomposableContinuum_hasCountableDispersionSet :
    HasCountableDispersionSet SineInsertionConstruction.Space :=
  TopologyByExample.SpaceProperties.ArclessDispersion.hasCountableDispersionSet

/-- The open long ray is homogeneous. -/
theorem openLongRay_homogeneous : HomogeneousSpace OpenLongRay :=
  TopologyByExample.SpaceProperties.OpenLongRayHomeo.homogeneous_openLongRay

/-- The open long ray has the homeomorphism fixed-point property. -/
theorem openLongRay_hfpp : HomeomorphismFixedPointProperty OpenLongRay :=
  TopologyByExample.SpaceProperties.OpenLongRayHomeo.hfpp_openLongRay

/-- The open long ray is not bihomogeneous. -/
theorem openLongRay_not_bihomogeneous : ¬ BihomogeneousSpace OpenLongRay :=
  TopologyByExample.SpaceProperties.OpenLongRayHomeo.not_bihomogeneous_openLongRay

/-- The countable power of the pseudo-arc is not weakly infinite-dimensional. -/
theorem countablePower_pseudoArc_not_weaklyInfiniteDimensional :
    ¬ WeaklyInfiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
  TopologyByExample.SpaceProperties.PseudoArcPowerDim.not_weaklyInfiniteDimensional

/-- The countable power of the cofinite topology on `ℕ` is not coherent. -/
theorem countablePower_cofiniteNat_not_coherent :
    ¬ CoherentSpace (ℕ → CofiniteTopology ℕ) :=
  TopologyByExample.SpaceProperties.CofinitePowerCoherent.not_coherentSpace

/-- The countable power of the Sorgenfrey line is not countably paracompact. -/
theorem countablePower_sorgenfreyLine_not_countablyParacompact :
    ¬ CountablyParacompactSpace (ℕ → SorgenfreyLine) := by
  intro h
  let e (p : SorgenfreyLine × SorgenfreyLine) (n : ℕ) := if n = 0 then p.1 else p.2
  let r (f : ℕ → SorgenfreyLine) := (f 0, f 1)
  have he : Continuous e := continuous_pi fun n ↦ by
    by_cases hn : n = 0
    · simpa [e, hn] using
        (continuous_fst : Continuous (Prod.fst : SorgenfreyLine × SorgenfreyLine → SorgenfreyLine))
    · simpa [e, hn] using
        (continuous_snd : Continuous (Prod.snd : SorgenfreyLine × SorgenfreyLine → SorgenfreyLine))
  have hr : Continuous r := (continuous_apply 0).prodMk (continuous_apply 1)
  have hleft : Function.LeftInverse r e := fun _ ↦ rfl
  exact SorgenfreyLine.not_countablyParacompactSpace_prod
    (hleft.isClosedEmbedding hr he).countablyParacompactSpace

/-- The countable power of the line with two origins is injectively path connected. -/
theorem countablePower_lineTwoOrigins_injectivelyPathConnected :
    InjectivelyPathConnectedSpace (ℕ → LineWithOrigins Bool) :=
  TopologyByExample.SpaceProperties.LineTwoOriginsPowerArc.injectivelyPathConnectedSpace

/-- `ℕ × OnePoint ℕ` does not have a compact-open topological homeomorphism group. -/
theorem nat_prod_onePointNat_not_compactOpenHomeoGroup :
    ¬ CompactOpenHomeoGroup (ℕ × OnePoint ℕ) :=
  TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_compactOpenHomeoGroup

/-- `OnePoint ℕ ⊕ ℕ` does not have a compact-open topological homeomorphism group. -/
theorem onePointNat_sum_nat_not_compactOpenHomeoGroup :
    ¬ CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ) :=
  TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_compactOpenHomeoGroup

end TopologyByExample.OpenProblemSpaceProperties
