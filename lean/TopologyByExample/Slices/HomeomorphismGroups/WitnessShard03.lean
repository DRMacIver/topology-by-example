/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BaireMetricC
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CWCompactLandmarks
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.BroomOrbits
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CombBroomArcs
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.OrderedOrbitCountsPlus
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 03 for explicit study spaces.

The generator was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and
Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it
and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
-- The shared proof engine clears local hypotheses also in cases where none remain.
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
-- Per-command style linters for hand-written source are a large share of these modules' cost.
set_option linter.dupNamespace false
set_option linter.unnecessarySeqFocus false
set_option linter.style.docString false
set_option linter.style.nameCheck false
set_option linter.internalConstructors false
set_option linter.tacticAnalysis false
set_option linter.overlappingInstances false
set_option linter.concreteInstances false
set_option linter.unusedDecidableInType false
set_option linter.unusedFintypeInType false
set_option linter.style.whitespace false
@[expose] public section
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
private noncomputable abbrev sp0 := (TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev sp1 := (Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev sp2 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp4 := (TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev sp5 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp6 := (OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)
private noncomputable abbrev sp7 := (TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)
private noncomputable abbrev sp8 := TopologyByExample.CocountableTopology ℝ
private noncomputable abbrev sp9 := (Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)
private theorem fact0 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic134 _ _ _ _ Shared03.fact105 Shared03.fact107 Shared03.fact109 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (sp8)))
private theorem fact1 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic2 _ _ _ Shared03.fact107 Shared03.fact137 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp8)))
private theorem fact2 : PreconnectedSpace (sp8) :=
  propLogic14 _ _ Shared03.fact118 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty ℝ := by
  have h8 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h10 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h10
private theorem fact5 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h9 : Nonempty ℝ := condition3
  have _h11 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic135 _ _ _ Shared03.fact195 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h14 : Nonempty ℝ := condition3
  have _h15 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic135 _ _ _ Shared03.fact191 («conditional_rule.product-finite-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact7 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h18 : Nonempty ℝ := condition3
  have _h19 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic135 _ _ _ Shared03.fact188 («conditional_rule.product-countable-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h22 : Nonempty ℝ := condition3
  have _h23 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic135 _ _ _ Shared03.fact183 («conditional_rule.product-abelian-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact9 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h26 : Nonempty ℝ := condition3
  have _h27 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic135 _ _ _ Shared03.fact201 («conditional_rule.product-torsion-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact10 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic29 _ _ _ Shared03.fact194 Shared03.fact202 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic48 _ _ _ Shared00.fact241 fact10 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact12 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
private theorem fact13 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact14 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic48 _ _ _ Shared00.fact243 fact13 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact15 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic48 _ _ _ Shared00.fact251 Shared03.fact198 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact16 : TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic136 _ _ _ _ fact11 fact14 fact15 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact17 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact18 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic13 _ _ fact17 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact19 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact18 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact20 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact17 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact21 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic48 _ _ _ Shared00.fact239 Shared03.fact192 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact22 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic48 _ _ _ Shared00.fact227 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact23 : ¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic46 _ _ _ fact22 fact17 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact24 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h54 : Nonempty ℝ := condition3
  have _h55 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic137 _ _ _ Shared00.fact240 («conditional_rule.product-hfpp-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact25 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact23 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact26 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact27 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic13 _ _ fact18 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact28 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic48 _ _ _ Shared00.fact252 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact29 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h64 : Nonempty ℝ := condition3
  have _h65 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic138 _ _ _ Shared03.fact185 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact30 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic48 _ _ _ Shared00.fact244 Shared03.fact193 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact31 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h70 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic16 _ _ Shared00.fact235 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact32 : ¬(Finite (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h73 : Nonempty ℝ := condition3
  have _h74 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic138 _ _ _ Shared03.fact190 («conditional_rule.product-finite» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact33 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic48 _ _ _ Shared00.fact253 Shared03.fact200 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact34 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic3 _ _ Shared03.fact101 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact35 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic3 _ _ Shared03.fact99 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact36 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic3 _ _ Shared03.fact96 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact37 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic3 _ _ Shared03.fact84 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact38 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic3 _ _ Shared03.fact104 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact39 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic28 _ _ _ Shared03.fact85 Shared03.fact80 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact40 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic4 _ _ fact39 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition41 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h93 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h93
private theorem fact42 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h94 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic139 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact43 : T0Space (sp3) :=
  propLogic4 _ _ Shared03.fact103 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact44 : ¬(T1Space (sp3)) :=
  have _h100 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic83 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact45 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ _ fact43 fact44 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact46 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact45 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact47 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact42 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact48 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic34 _ _ _ Shared03.fact78 Shared03.fact97 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact49 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic3 _ _ fact48 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact50 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h112 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic140 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact51 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic26 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact52 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact50 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact53 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic3 _ _ Shared03.fact102 («conditional_rule.open-extension-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact54 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic9 _ _ fact53 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact55 : ¬(CompletelyRegularSpace (sp3)) :=
  have _h124 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic83 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact56 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic13 _ _ fact55 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact57 : ¬(T2Space (sp3)) :=
  have _h128 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic83 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact58 : CompactSpace (sp3) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact59 : PreconnectedSpace (sp3) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact60 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h135 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic83 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact61 : ¬(DiscreteTopology (sp3)) :=
  have _h138 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic83 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact62 : ¬(Finite (sp3)) :=
  propLogic3 _ _ Shared03.fact83 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63 : Nonempty Bool := by
  have h145 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h145
  have h144 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h145
    exact (inferInstance))
  exact h144
private theorem fact64 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h143 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  have _h146 : Nonempty Bool := condition63
  propLogic92 _ _ _ Shared03.fact101 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact65 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  have _h149 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  have _h150 : Nonempty Bool := condition63
  propLogic92 _ _ _ Shared03.fact99 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact66 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  have _h153 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  have _h154 : Nonempty Bool := condition63
  propLogic92 _ _ _ Shared03.fact96 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact67 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  have _h157 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  have _h158 : Nonempty Bool := condition63
  propLogic92 _ _ _ Shared03.fact84 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact68 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  have _h161 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  have _h162 : Nonempty Bool := condition63
  propLogic92 _ _ _ Shared03.fact104 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact69 : CompactSpace (sp7) :=
  propLogic38 _ _ _ Shared03.fact85 Shared03.fact43 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact70 : T2Space (sp7) :=
  propLogic38 _ _ _ Shared03.fact80 Shared03.fact71 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact71 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  propLogic28 _ _ _ fact69 fact70 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp7)))
private theorem fact72 : TopologyByExample.ScatteredSpace (sp7) :=
  propLogic38 _ _ _ Shared03.fact78 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact73 : ¬(DiscreteTopology (sp7)) :=
  have _h174 : Nonempty Bool := condition63
  propLogic25 _ _ Shared03.fact98 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact74 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic8 _ _ _ fact72 fact73 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp7)))
private theorem fact75 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic13 _ _ fact74 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact76 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact75 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp7)))
private theorem fact77 : ¬(PreconnectedSpace (sp7)) :=
  have _h183 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  have _h184 : Nonempty Bool := condition63
  propLogic94 _ _ _ Shared03.fact91 («conditional_rule.product-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact78 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic79 _ _ _ fact77 fact73 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact79 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace (sp7)) :=
  have _h189 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  have _h190 : Nonempty Bool := condition63
  propLogic94 _ _ _ Shared03.fact97 («conditional_rule.product-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact80 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp7)) :=
  propLogic34 _ _ _ fact72 fact79 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (sp7)))
private theorem fact81 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic34 _ _ _ fact72 fact73 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp7)))
private theorem fact82 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  have _h196 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  have _h197 : Nonempty Bool := condition63
  propLogic102 _ _ _ Shared03.fact57 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact83 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact81 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact84 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic9 _ _ Shared03.fact102 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h1 := h1))
private theorem fact85 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic141 _ _ _ _ _ fact84 Shared03.fact35 («conditional_rule.product-discrete-cdh» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact86 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic13 _ _ fact75 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact87 : T1Space (sp7) :=
  propLogic38 _ _ _ Shared03.fact81 Shared03.fact72 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact88 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h210 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  have _h211 : Nonempty Bool := condition63
  propLogic94 _ _ _ Shared03.fact100 («conditional_rule.product-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact89 : ¬(Finite (sp7)) :=
  have _h214 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  have _h215 : Nonempty Bool := condition63
  propLogic94 _ _ _ Shared03.fact83 («conditional_rule.product-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact90 : T0Space (sp7) :=
  propLogic38 _ _ _ Shared03.fact103 Shared03.fact37 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact91 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic80 _ _ _ Shared02.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact92 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  propLogic80 _ _ _ Shared02.fact18 («conditional_rule.sum-finite-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact93 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  propLogic80 _ _ _ Shared02.fact16 («conditional_rule.sum-countable-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact94 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic80 _ _ _ Shared02.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact95 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  propLogic80 _ _ _ Shared02.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact96 : LocallyCompactSpace Circle :=
  propLogic48 _ _ _ Shared02.fact13 Shared02.fact5 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
private theorem fact97 : LocallyCompactSpace (sp9) :=
  propLogic89 _ _ _ fact96 fact11 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact98 : LocallyConnectedSpace (sp9) :=
  propLogic89 _ _ _ Shared02.fact24 fact14 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact99 : T2Space (sp9) :=
  propLogic89 _ _ _ Shared02.fact33 fact15 («conditional_rule.sum-t2» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact100 : TopologyByExample.CompactOpenHomeoGroup (sp9) :=
  propLogic136 _ _ _ _ fact97 fact98 fact99 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (sp9)))
private theorem fact101 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic84 _ _ _ fact23 («conditional_rule.sum-open-orbits» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact102 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  propLogic13 _ _ fact101 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp9)))
private theorem fact103 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic13 _ _ fact102 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition104 : Nonempty Circle := by
  have h247 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition105 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h250 : Nonempty ℝ := condition3
  let : Nonempty ℝ := h250
  have h251 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h251
  have h249 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h249
private theorem fact106 : ¬(PreconnectedSpace (sp9)) :=
  have _h248 : Nonempty Circle := condition104
  have _h252 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition105
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact107 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic86 _ _ _ Shared02.fact36 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact108 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic85 _ _ _ fact106 fact107 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact109 : ¬(DiscreteTopology (sp9)) :=
  propLogic86 _ _ _ Shared02.fact10 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact110 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic79 _ _ _ fact106 fact109 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact111 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic29 _ _ _ Shared02.fact15 fact21 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact112 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp9)) :=
  propLogic88 _ _ _ Shared02.fact23 fact24 («conditional_rule.sum-hfpp-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact113 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic7 _ _ fact101 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp9)))
private theorem fact114 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic48 _ _ _ Shared00.fact249 Shared03.fact196 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact115 : SecondCountableTopology (sp9) :=
  propLogic89 _ _ _ Shared02.fact31 fact114 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact116 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic62 _ _ _ fact115 fact101 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp9)))
private theorem fact117 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic13 _ _ fact103 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact118 : T1Space (sp9) :=
  propLogic89 _ _ _ Shared02.fact34 fact28 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact119 : ¬(CompactSpace (sp9)) :=
  propLogic84 _ _ _ fact29 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact120 : TopologicalSpace.MetrizableSpace (sp9) :=
  propLogic89 _ _ _ Shared02.fact25 fact30 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact121 : ¬(Finite (sp9)) :=
  propLogic86 _ _ _ Shared02.fact17 («conditional_rule.sum-finite» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact122 : T0Space (sp9) :=
  propLogic89 _ _ _ Shared02.fact32 fact33 («conditional_rule.sum-t0» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact123 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic80 _ _ _ Shared01.fact81 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact124 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ Shared01.fact71 («conditional_rule.sum-finite-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact125 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ Shared01.fact66 («conditional_rule.sum-countable-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact126 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ Shared01.fact42 («conditional_rule.sum-abelian-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact127 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ Shared01.fact93 («conditional_rule.sum-torsion-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact128 : ¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval)) :=
  propLogic58 _ _ _ Shared02.fact20 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition129 : Nonempty unitInterval := by
  have h300 : Nonempty unitInterval := inferInstance
  exact h300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition130 : Nonempty (Circle × unitInterval) := by
  have h299 : Nonempty Circle := condition104
  let : Nonempty Circle := h299
  have h301 : Nonempty unitInterval := condition129
  let : Nonempty unitInterval := h301
  have h298 : Nonempty (Circle × unitInterval) := inferInstance
  exact h298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition131 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h304 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h304
  have h305 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h304
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h305
  have h303 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h304
    let h_infinite := h305
    exact (inferInstance))
  exact h303
private theorem fact132 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h302 : Nonempty (Circle × unitInterval) := condition130
  have _h306 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition131
  propLogic123 _ _ _ _ _ Shared01.fact159 Shared01.fact51 Shared01.fact166 fact128 («conditional_rule.sum-nd-compact-open» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact133 : ¬(TotallyDisconnectedSpace (Circle × unitInterval)) :=
  have _h310 : Nonempty Circle := condition104
  have _h311 : Nonempty unitInterval := condition129
  propLogic58 _ _ _ Shared02.fact35 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem fact134 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h313 : Nonempty (Circle × unitInterval) := condition130
  have _h314 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition131
  propLogic142 _ _ _ _ _ fact133 Shared01.fact188 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact135 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic13 _ _ fact134 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact136 : ¬(PreconnectedSpace (sp1)) :=
  have _h320 : Nonempty (Circle × unitInterval) := condition130
  have _h321 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition131
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact137 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic86 _ _ _ Shared01.fact97 («conditional_rule.sum-totally-separated» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact138 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic85 _ _ _ fact136 fact137 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact139 : ¬(DiscreteTopology (sp1)) :=
  propLogic86 _ _ _ Shared01.fact67 («conditional_rule.sum-discrete» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact140 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic79 _ _ _ fact136 fact139 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact141 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact72 Shared01.fact172 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact142 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic86 _ _ _ Shared01.fact79 («conditional_rule.sum-open-orbits» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact143 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic88 _ _ _ Shared01.fact76 Shared01.fact174 («conditional_rule.sum-hfpp-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact144 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact145 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic84 _ _ _ Shared01.fact181 («conditional_rule.sum-separable» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact146 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic9 _ _ fact145 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact147 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic13 _ _ fact135 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact148 : T1Space (sp1) :=
  propLogic89 _ _ _ Shared01.fact92 Shared01.fact184 («conditional_rule.sum-t1» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact149 : T2Space (sp1) :=
  propLogic89 _ _ _ Shared01.fact50 Shared01.fact183 («conditional_rule.sum-t2» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact150 : ¬(CompactSpace (sp1)) :=
  propLogic84 _ _ _ Shared01.fact165 («conditional_rule.sum-compact» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact151 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic89 _ _ _ Shared01.fact78 Shared01.fact176 («conditional_rule.sum-metrizable» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact152 : ¬(Finite (sp1)) :=
  propLogic86 _ _ _ Shared01.fact69 («conditional_rule.sum-finite» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact153 : T0Space (sp1) :=
  propLogic89 _ _ _ Shared01.fact90 Shared01.fact182 («conditional_rule.sum-t0» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact154 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
private theorem fact155 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic80 _ _ _ fact154 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact156 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.HomeoGroups.BroomOrbits.closed_finitelyManyOrbits
private theorem fact157 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
private theorem fact158 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact157 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact159 : ¬(AlexandrovDiscrete TopologyByExample.ClosedInfiniteBroom) :=
  propLogic13 _ _ fact158 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact160 : ¬(Finite TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact159 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact161 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ClosedInfiniteBroom) :=
  propLogic8 _ _ _ fact156 fact160 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact162 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic80 _ _ _ fact161 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact163 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
private theorem fact164 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic13 _ _ fact157 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact165 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact164 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact166 : ¬(Countable TopologyByExample.ClosedInfiniteBroom) :=
  propLogic30 _ _ _ fact163 fact165 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact167 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ClosedInfiniteBroom) :=
  propLogic8 _ _ _ fact156 fact166 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact168 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic80 _ _ _ fact167 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact169 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic81 _ _ _ Shared01.fact161 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact170 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic81 _ _ _ Shared01.fact185 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact171 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
private theorem fact172 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
private theorem fact173 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact174 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedInfiniteBroom :=
  propLogic28 _ _ _ fact171 fact173 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact175 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
private theorem fact176 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic14 _ _ fact175 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact177 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic14 _ _ fact173 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact178 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic43 _ _ _ _ fact176 fact177 fact165 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition179 : Nonempty TopologyByExample.ClosedInfiniteBroom := by
  have h393 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  exact h393
private theorem fact180 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h394 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition179
  have _h395 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition131
  propLogic123 _ _ _ _ _ Shared01.fact159 fact174 Shared01.fact166 fact178 («conditional_rule.sum-nd-compact-open» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact181 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h398 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition179
  have _h399 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition131
  propLogic82 _ _ _ fact157 Shared01.fact175 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact182 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic13 _ _ fact181 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact183 : ¬(PreconnectedSpace (sp0)) :=
  have _h405 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition179
  have _h406 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition131
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact184 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic60 _ _ _ fact176 fact164 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact185 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact184 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact186 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic86 _ _ _ fact185 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact187 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic85 _ _ _ fact183 fact186 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact188 : ¬(DiscreteTopology (sp0)) :=
  propLogic86 _ _ _ fact164 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact189 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic79 _ _ _ fact183 fact188 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact190 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic29 _ _ _ fact156 Shared01.fact172 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact191 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_homogeneous
private theorem fact192 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic46 _ _ _ fact176 fact191 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact193 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic86 _ _ _ fact192 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact194 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact175 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact195 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h428 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition179
  have _h429 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition131
  propLogic97 _ _ _ _ Shared01.fact159 fact194 fact178 («conditional_rule.sum-nd-hfpp-left» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact196 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact193 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact197 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic84 _ _ _ Shared01.fact181 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact198 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic9 _ _ fact197 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact199 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic13 _ _ fact182 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact200 : T1Space (sp0) :=
  propLogic89 _ _ _ fact177 Shared01.fact184 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact201 : T2Space (sp0) :=
  propLogic89 _ _ _ fact173 Shared01.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact202 : ¬(CompactSpace (sp0)) :=
  propLogic84 _ _ _ Shared01.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact203 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic89 _ _ _ fact172 Shared01.fact176 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact204 : ¬(Finite (sp0)) :=
  propLogic86 _ _ _ fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact205 : T0Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic14 _ _ fact177 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact206 : T0Space (sp0) :=
  propLogic89 _ _ _ fact205 Shared01.fact182 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact207 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic81 _ _ _ Shared00.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact208 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared00.fact33 («conditional_rule.sum-finite-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact209 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared00.fact27 («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact210 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared00.fact1 («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact211 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared00.fact47 («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact212 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic81 _ _ _ Shared00.fact18 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact213 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
private theorem fact214 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
private theorem fact215 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic14 _ _ fact214 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
private theorem fact216 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic143 _ _ _ fact213 fact215 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition217 : Nontrivial (OnePoint TopologyByExample.LongRay) := by
  have h470 : Nontrivial (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition218 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h472 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h472
private theorem fact219 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h471 : Nontrivial (OnePoint TopologyByExample.LongRay) := condition217
  have _h473 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition218
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ fact216 Shared00.fact50 («conditional_rule.sum-connected-td-symmetry» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact220 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic13 _ _ fact219 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition221 : Nonempty (OnePoint TopologyByExample.LongRay) := by
  have h479 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h479
private theorem fact222 : ¬(PreconnectedSpace (sp6)) :=
  have _h480 : Nonempty (OnePoint TopologyByExample.LongRay) := condition221
  have _h481 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition218
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact223 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_openOrbits
private theorem fact224 : ¬(Subsingleton TopologyByExample.LongRay) :=
  propLogic7 _ _ fact223 (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact225 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic60 _ _ _ fact215 fact224 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
private theorem fact226 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic7 _ _ fact225 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
private theorem fact227 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 _ _ fact226 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
private theorem fact228 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic86 _ _ _ fact227 («conditional_rule.sum-totally-separated» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact229 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic85 _ _ _ fact222 fact228 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact230 : ¬(DiscreteTopology (sp6)) :=
  propLogic84 _ _ _ Shared00.fact28 («conditional_rule.sum-discrete» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact231 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic79 _ _ _ fact222 fact230 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact232 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.LongRay := TopologyByExample.LongRay.finitelyManyOrbits
private theorem fact233 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic14 _ _ fact232 (fun _ ↦ «conditional_rule.one-point-compactification-finitely-many-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact234 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic29 _ _ _ fact233 Shared00.fact34 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact235 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
private theorem fact236 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h507 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h506 : T2Space TopologyByExample.LongRay := propLogic1 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact236 h507
    exact h506
private theorem fact238 : T1Space TopologyByExample.LongRay :=
  propLogic14 _ _ fact237 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
private theorem fact239 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
private theorem fact240 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic14 _ _ fact239 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
private theorem fact241 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ _ fact240 fact213 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact242 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic144 _ _ _ fact238 fact241 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact243 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic145 _ _ _ _ fact235 fact242 («conditional_rule.one-point-compactification-first-countable-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact244 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic86 _ _ _ fact243 («conditional_rule.sum-open-orbits» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact245 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint TopologyByExample.LongRay) :=
  propLogic146 _ _ _ _ fact235 fact242 («conditional_rule.one-point-compactification-first-countable-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact246 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h519 : Nontrivial (OnePoint TopologyByExample.LongRay) := condition217
  have _h520 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition218
  propLogic100 _ _ _ _ fact216 Shared00.fact50 fact245 («conditional_rule.sum-ctd-hfpp-left» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact247 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact244 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact248 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
private theorem fact249 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic7 _ _ fact248 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact250 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic31 _ _ fact249 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
private theorem fact251 : TopologyByExample.CountableDenseHomogeneousSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic9 _ _ fact250 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (OnePoint TopologyByExample.LongRay)) (h1 := h1))
private theorem fact252 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic29 _ _ _ fact251 Shared00.fact26 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact253 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic13 _ _ fact220 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact254 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic33 _ _ fact238 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
private theorem fact255 : T1Space (sp6) :=
  propLogic89 _ _ _ fact254 Shared00.fact46 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact256 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
private theorem fact257 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic27 _ _ _ fact237 fact256 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
private theorem fact258 : T2Space (sp6) :=
  propLogic89 _ _ _ fact257 Shared00.fact11 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact259 : ¬(CompactSpace (sp6)) :=
  propLogic84 _ _ _ Shared00.fact8 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact260 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
private theorem fact261 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic25 _ _ fact260 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact262 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic13 _ _ fact261 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
private theorem fact263 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic86 _ _ _ fact262 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact264 : ¬(Finite (sp6)) :=
  propLogic84 _ _ _ Shared00.fact32 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact265 : T0Space TopologyByExample.LongRay :=
  propLogic14 _ _ fact238 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
private theorem fact266 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic33 _ _ fact265 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
private theorem fact267 : T0Space (sp6) :=
  propLogic89 _ _ _ fact266 Shared00.fact44 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact268 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic102 _ _ _ Shared03.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact269 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic102 _ _ _ Shared03.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact270 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic102 _ _ _ Shared03.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact271 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic102 _ _ _ Shared03.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact272 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic102 _ _ _ Shared03.fact33 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact273 : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.preconnectedSpace
private theorem fact274 : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.compactSpace
private theorem fact275 : T2Space TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.t2Space
private theorem fact276 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic28 _ _ _ fact274 fact275 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition277 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := by
  have h571 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.nontrivial
  exact h571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition278 : Nonempty TopologyByExample.Appert := by
  have h573 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h573
private theorem fact279 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h572 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition277
  have _h574 : Nonempty TopologyByExample.Appert := condition278
  propLogic103 _ _ _ _ _ fact273 Shared03.fact18 fact276 Shared03.fact13 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact280 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h577 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition277
  have _h578 : Nonempty TopologyByExample.Appert := condition278
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ fact273 Shared03.fact18 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact281 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic13 _ _ fact280 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition282 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := by
  have h584 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.nonempty
  exact h584
private theorem fact283 : ¬(PreconnectedSpace (sp4)) :=
  have _h585 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := condition282
  have _h586 : Nonempty TopologyByExample.Appert := condition278
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact284 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_finitelyManyOrbits
private theorem fact285 : ¬(Subsingleton TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic7 _ _ fact284 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact286 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic60 _ _ _ fact273 fact285 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact287 : ¬(TotallySeparatedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic7 _ _ fact286 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact288 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic94 _ _ _ fact287 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact289 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic85 _ _ _ fact283 fact288 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact290 : ¬(DiscreteTopology (sp4)) :=
  propLogic105 _ _ _ Shared03.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact291 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic79 _ _ _ fact283 fact290 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact292 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h602 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition277
  have _h603 : Nonempty TopologyByExample.Appert := condition278
  propLogic108 _ _ _ _ fact273 Shared03.fact18 fact284 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact293 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic105 _ _ _ Shared03.fact29 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact294 : ∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder := TopologyByExample.ClosedLongRayCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h611 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := condition282
    have h612 : (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * - h611
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      let : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := h611
      intro h1 h2
      let : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
      first
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := h2) : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space)
    have h610 : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space := propLogic28 (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) fact274 fact294 h612
    exact h610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h613 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) → (TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
      first
      | exact («conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X := X) (h2 := h2) : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space)
    have h609 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space := propLogic48 (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space) fact273 fact295 h613
    exact h609
private theorem fact297 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact298 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h615 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition277
  have _h616 : Nonempty TopologyByExample.Appert := condition278
  propLogic100 _ _ _ _ fact273 Shared03.fact18 fact297 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact299 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact293 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact300 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_weightAtMostContinuum
private theorem fact301 : ¬(SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic13 _ _ fact300 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
  have h625 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
  have h622 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := propLogic147 (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) fact273 fact294 fact301 h625
  exact h622
private theorem fact303 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic94 _ _ _ fact302 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact304 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic9 _ _ fact303 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact305 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic13 _ _ fact281 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact306 : T1Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic14 _ _ fact275 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact307 : T1Space (sp4) :=
  propLogic95 _ _ _ fact306 Shared03.fact4 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact308 : T2Space (sp4) :=
  propLogic95 _ _ _ fact275 Shared03.fact3 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact309 : ¬(CompactSpace (sp4)) :=
  propLogic105 _ _ _ Shared03.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact310 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic105 _ _ _ Shared03.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact311 : ¬(Finite (sp4)) :=
  propLogic105 _ _ _ Shared03.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact312 : T0Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic14 _ _ fact306 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact313 : T0Space (sp4) :=
  propLogic95 _ _ _ fact312 Shared03.fact32 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact314 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic81 _ _ _ Shared03.fact101 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact315 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ Shared03.fact99 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact316 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ Shared03.fact96 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact317 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ Shared03.fact84 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact318 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ Shared03.fact104 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact319 : TotallyDisconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic36 _ _ _ Shared03.fact78 Shared03.fact81 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition320 : Nontrivial (CofiniteTopology ℕ) := by
  have h660 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h660
  have h659 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h660
    exact (inferInstance))
  exact h659
private theorem fact321 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h661 : Nontrivial (CofiniteTopology ℕ) := condition320
  have _h662 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic98 _ _ _ _ _ Shared01.fact112 fact319 Shared01.fact105 fact39 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact322 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h665 : Nontrivial (CofiniteTopology ℕ) := condition320
  have _h666 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact112 fact319 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact323 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ fact322 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition324 : Nonempty (CofiniteTopology ℕ) := by
  have h673 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h673
  have h672 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h673
    exact (inferInstance))
  exact h672
private theorem fact325 : ¬(PreconnectedSpace (sp5)) :=
  have _h674 : Nonempty (CofiniteTopology ℕ) := condition324
  have _h675 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact326 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic86 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact327 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic85 _ _ _ fact325 fact326 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact328 : ¬(DiscreteTopology (sp5)) :=
  propLogic84 _ _ _ Shared03.fact98 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact329 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic79 _ _ _ fact325 fact328 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact330 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h685 : Nontrivial (CofiniteTopology ℕ) := condition320
  have _h686 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic108 _ _ _ _ Shared01.fact112 fact319 fact48 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact331 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic34 _ _ _ Shared03.fact78 Shared03.fact98 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact332 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic84 _ _ _ fact331 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact333 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.hfpp
private theorem fact334 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h693 : Nontrivial (CofiniteTopology ℕ) := condition320
  have _h694 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic100 _ _ _ _ Shared01.fact112 fact319 fact333 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact335 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact332 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact336 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic84 _ _ _ Shared03.fact102 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact337 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic9 _ _ fact336 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact338 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic86 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact339 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ fact338 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact340 : T1Space (sp5) :=
  propLogic89 _ _ _ Shared01.fact99 Shared03.fact81 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact341 : ¬(T2Space (sp5)) :=
  propLogic86 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact342 : CompactSpace (sp5) :=
  propLogic89 _ _ _ Shared01.fact104 Shared03.fact85 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact343 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic84 _ _ _ Shared03.fact100 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact344 : ¬(Finite (sp5)) :=
  propLogic84 _ _ _ Shared03.fact83 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact345 : T0Space (sp5) :=
  propLogic89 _ _ _ Shared01.fact100 Shared03.fact103 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact346 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic102 _ _ _ Shared03.fact101 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact347 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared03.fact99 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact348 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared03.fact96 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact349 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared03.fact84 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact350 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared03.fact104 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition351 : Nontrivial TopologyByExample.FourPointCrown := by
  have h729 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h729
private theorem fact352 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h730 : Nontrivial TopologyByExample.FourPointCrown := condition351
  have _h731 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic103 _ _ _ _ _ Shared03.fact169 fact319 Shared03.fact163 fact39 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact353 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h734 : Nontrivial TopologyByExample.FourPointCrown := condition351
  have _h735 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact169 fact319 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact354 : T0Space (sp2) :=
  propLogic95 _ _ _ Shared03.fact164 Shared03.fact103 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact355 : ¬(T1Space (sp2)) :=
  propLogic94 _ _ _ Shared03.fact165 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact356 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ _ fact354 fact355 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition357 : Nonempty TopologyByExample.FourPointCrown := by
  have h745 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h745
private theorem fact358 : ¬(PreconnectedSpace (sp2)) :=
  have _h746 : Nonempty TopologyByExample.FourPointCrown := condition357
  have _h747 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact359 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic94 _ _ _ Shared03.fact182 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact360 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic85 _ _ _ fact358 fact359 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact361 : ¬(DiscreteTopology (sp2)) :=
  propLogic105 _ _ _ Shared03.fact98 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact362 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic79 _ _ _ fact358 fact361 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact363 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h757 : Nontrivial TopologyByExample.FourPointCrown := condition351
  have _h758 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic108 _ _ _ _ Shared03.fact169 fact319 fact48 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact364 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic105 _ _ _ fact331 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact365 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h763 : Nontrivial TopologyByExample.FourPointCrown := condition351
  have _h764 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition41
  propLogic100 _ _ _ _ Shared03.fact169 fact319 fact333 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact366 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact364 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact367 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic105 _ _ _ Shared03.fact102 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact368 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic9 _ _ fact367 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact369 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic94 _ _ _ Shared03.fact168 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact370 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic13 _ _ fact369 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact371 : ¬(T2Space (sp2)) :=
  propLogic94 _ _ _ Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact372 : CompactSpace (sp2) :=
  propLogic95 _ _ _ Shared03.fact162 Shared03.fact85 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact373 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic105 _ _ _ Shared03.fact100 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact374 : ¬(Finite (sp2)) :=
  propLogic105 _ _ _ Shared03.fact83 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
-- 00000011101101101001000: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) := ⟨Shared03.fact135, Shared03.fact128, Shared03.fact126, Shared03.fact110, Shared03.fact127, Shared03.fact108, Shared03.fact125, Shared03.fact114, Shared03.fact113, fact0, Shared03.fact129, Shared03.fact134, Shared03.fact130, Shared03.fact105, Shared03.fact124, fact1, Shared03.fact106, Shared03.fact137, Shared03.fact116, fact2, Shared03.fact133, Shared03.fact109, Shared03.fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (617920 : Nat).testBit i.val) :=
  Core.mk_realises 617920 (dec_false Shared03.fact135) (dec_false Shared03.fact128) (dec_false Shared03.fact126) (dec_false Shared03.fact110) (dec_false Shared03.fact127) (dec_false Shared03.fact108) (dec_true Shared03.fact125) (dec_true Shared03.fact114) (dec_true Shared03.fact113) (dec_false fact0) (dec_true Shared03.fact129) (dec_true Shared03.fact134) (dec_false Shared03.fact130) (dec_true Shared03.fact105) (dec_true Shared03.fact124) (dec_false fact1) (dec_true Shared03.fact106) (dec_false Shared03.fact137) (dec_false Shared03.fact116) (dec_true fact2) (dec_false Shared03.fact133) (dec_false Shared03.fact109) (dec_false Shared03.fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (617920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, Shared03.fact107, realises4⟩
-- 00000100001000001101100: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T1Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact5, fact6, fact7, fact8, fact9, fact16, fact17, fact18, fact19, fact20, fact21, fact23, fact24, fact25, fact26, fact27, fact28, fact15, fact29, fact22, fact30, fact31, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  Core.mk_realises 1770528 (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_true fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_true fact21) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_true fact15) (dec_false fact29) (dec_true fact22) (dec_true fact30) (dec_false fact31) (dec_false fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, fact33, realises10⟩
-- 00000100000010100011000: open-extension(closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact34, fact35, fact36, fact37, fact38, fact40, fact42, fact45, fact46, fact47, fact49, fact50, fact51, fact52, fact54, fact56, fact44, fact57, fact58, fact59, fact60, fact61, fact62⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (806944 : Nat).testBit i.val) :=
  Core.mk_realises 806944 (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact40) (dec_false fact42) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_true fact51) (dec_false fact52) (dec_true fact54) (dec_false fact56) (dec_false fact44) (dec_false fact57) (dec_true fact58) (dec_true fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (806944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, fact43, realises102⟩
-- 00000100000000101110000: product(closed-ordinal-c-plus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (T1Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (T2Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (CompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) := ⟨fact64, fact65, fact66, fact67, fact68, fact71, fact74, fact75, fact76, fact78, fact80, fact81, fact82, fact83, fact85, fact86, fact87, fact70, fact69, fact77, fact88, fact73, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)) = (fun i ↦ (475168 : Nat).testBit i.val) :=
  Core.mk_realises 475168 (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact71) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact78) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact85) (dec_false fact86) (dec_true fact87) (dec_true fact70) (dec_true fact69) (dec_false fact77) (dec_false fact88) (dec_false fact73) (dec_false fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (475168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)), inferInstance, fact90, realises109⟩
-- 00000100001000001100100: sum(circle, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (T1Space ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T2Space ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologicalSpace.MetrizableSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(Finite ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) := ⟨fact91, fact92, fact93, fact94, fact95, fact100, fact102, fact103, fact108, fact110, fact111, fact101, fact112, fact113, fact116, fact117, fact118, fact99, fact119, fact106, fact120, fact109, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1246240 : Nat).testBit i.val) :=
  Core.mk_realises 1246240 (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact100) (dec_false fact102) (dec_false fact103) (dec_false fact108) (dec_false fact110) (dec_true fact111) (dec_false fact101) (dec_false fact112) (dec_false fact113) (dec_false fact116) (dec_false fact117) (dec_true fact118) (dec_true fact99) (dec_false fact119) (dec_false fact106) (dec_true fact120) (dec_false fact109) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1246240 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, fact122, realises127⟩
-- 00000100001000101100100: sum(closed-annulus, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(TopologyByExample.RigidSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(DiscreteTopology ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact123, fact124, fact125, fact126, fact127, fact132, fact134, fact135, fact138, fact140, fact141, fact142, fact143, fact144, fact146, fact147, fact148, fact149, fact150, fact136, fact151, fact139, fact152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (1262624 : Nat).testBit i.val) :=
  Core.mk_realises 1262624 (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_true fact132) (dec_false fact134) (dec_false fact135) (dec_false fact138) (dec_false fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact146) (dec_false fact147) (dec_true fact148) (dec_true fact149) (dec_false fact150) (dec_false fact136) (dec_true fact151) (dec_false fact139) (dec_false fact152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1262624 : Nat).testBit i.val) :=
  ⟨((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact153, realises129⟩
-- 00000100001010101100100: sum(closed-infinite-broom, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact155, fact162, fact168, fact169, fact170, fact180, fact181, fact182, fact187, fact189, fact190, fact193, fact195, fact196, fact198, fact199, fact200, fact201, fact202, fact183, fact203, fact188, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (1266720 : Nat).testBit i.val) :=
  Core.mk_realises 1266720 (dec_false fact155) (dec_false fact162) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_false fact187) (dec_false fact189) (dec_true fact190) (dec_false fact193) (dec_true fact195) (dec_false fact196) (dec_true fact198) (dec_false fact199) (dec_true fact200) (dec_true fact201) (dec_false fact202) (dec_false fact183) (dec_true fact203) (dec_false fact188) (dec_false fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1266720 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact206, realises130⟩
-- 00000000001010101100000: sum(closed-long-ray, baire-metric-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(TopologyByExample.RigidSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (T1Space ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (T2Space ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) := ⟨fact207, fact208, fact209, fact210, fact211, fact212, fact219, fact220, fact229, fact231, fact234, fact244, fact246, fact247, fact252, fact253, fact255, fact258, fact259, fact222, fact263, fact230, fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)) = (fun i ↦ (218112 : Nat).testBit i.val) :=
  Core.mk_realises 218112 (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact219) (dec_false fact220) (dec_false fact229) (dec_false fact231) (dec_true fact234) (dec_false fact244) (dec_true fact246) (dec_false fact247) (dec_true fact252) (dec_false fact253) (dec_true fact255) (dec_true fact258) (dec_false fact259) (dec_false fact222) (dec_false fact263) (dec_false fact230) (dec_false fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (218112 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)), inferInstance, fact267, realises131⟩
-- 00000100000010101100000: sum(closed-long-ray-c-plus, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (T1Space ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (T2Space ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) := ⟨fact268, fact269, fact270, fact271, fact272, fact279, fact280, fact281, fact289, fact291, fact292, fact293, fact298, fact299, fact304, fact305, fact307, fact308, fact309, fact283, fact310, fact290, fact311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (217120 : Nat).testBit i.val) :=
  Core.mk_realises 217120 (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_false fact289) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact298) (dec_false fact299) (dec_true fact304) (dec_false fact305) (dec_true fact307) (dec_true fact308) (dec_false fact309) (dec_false fact283) (dec_false fact310) (dec_false fact290) (dec_false fact311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (217120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)), inferInstance, fact313, realises132⟩
-- 00000100000010101010000: sum(cofinite-naturals, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact314, fact315, fact316, fact317, fact318, fact321, fact322, fact323, fact327, fact329, fact330, fact332, fact334, fact335, fact337, fact339, fact340, fact341, fact342, fact325, fact343, fact328, fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (348192 : Nat).testBit i.val) :=
  Core.mk_realises 348192 (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact321) (dec_false fact322) (dec_false fact323) (dec_false fact327) (dec_false fact329) (dec_false fact330) (dec_false fact332) (dec_true fact334) (dec_false fact335) (dec_true fact337) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_true fact342) (dec_false fact325) (dec_false fact343) (dec_false fact328) (dec_false fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (348192 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, fact345, realises138⟩
-- 00000100000010100010000: sum(four-point-crown, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact346, fact347, fact348, fact349, fact350, fact352, fact353, fact356, fact360, fact362, fact363, fact364, fact365, fact366, fact368, fact370, fact355, fact371, fact372, fact358, fact373, fact361, fact374⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (282656 : Nat).testBit i.val) :=
  Core.mk_realises 282656 (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true fact352) (dec_false fact353) (dec_false fact356) (dec_false fact360) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_true fact368) (dec_false fact370) (dec_false fact355) (dec_false fact371) (dec_true fact372) (dec_false fact358) (dec_false fact373) (dec_false fact361) (dec_false fact374)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (282656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, fact354, realises163⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
