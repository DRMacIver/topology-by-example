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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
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
public import TopologyByExample.Spaces.SuslinCantorCone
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
import TopologyByExample.Theorems.CocountableTopology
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
private noncomputable abbrev sp5 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)
private noncomputable abbrev sp6 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp7 := (OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)
private noncomputable abbrev sp8 := (TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)
private noncomputable abbrev sp9 := (ℕ → Bool) ⊕ (Circle × unitInterval)
private noncomputable abbrev sp10 := (Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty ℝ := by
  have h2 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h4 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h4
private theorem fact2 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h3 : Nonempty ℝ := condition0
  have _h5 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic148 _ _ _ Shared03.fact186 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h8 : Nonempty ℝ := condition0
  have _h9 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic148 _ _ _ Shared03.fact182 («conditional_rule.product-finite-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h12 : Nonempty ℝ := condition0
  have _h13 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic148 _ _ _ Shared03.fact179 («conditional_rule.product-countable-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h16 : Nonempty ℝ := condition0
  have _h17 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic148 _ _ _ Shared03.fact170 («conditional_rule.product-abelian-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h20 : Nonempty ℝ := condition0
  have _h21 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic148 _ _ _ Shared03.fact191 («conditional_rule.product-torsion-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact7 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared01.fact153 Shared03.fact185 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
private theorem fact9 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact10 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared01.fact155 fact9 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared01.fact162 Shared03.fact188 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact12 : TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic82 _ _ _ _ fact7 fact10 fact11 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact13 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact14 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact13 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact15 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact17 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared01.fact151 Shared03.fact183 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact18 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared01.fact139 Shared03.fact178 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact19 : ¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic76 _ _ _ fact18 fact13 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact20 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h46 : Nonempty ℝ := condition0
  have _h47 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic149 _ _ _ Shared01.fact152 («conditional_rule.product-hfpp-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact21 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared01.fact137 Shared03.fact176 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact22 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact23 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic32 _ _ _ fact21 fact22 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact14 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact25 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared01.fact163 Shared03.fact189 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact26 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h58 : Nonempty ℝ := condition0
  have _h59 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic150 _ _ _ Shared03.fact172 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact27 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared01.fact156 Shared03.fact173 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact28 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h64 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic11 _ _ Shared01.fact147 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact29 : ¬(Finite (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h67 : Nonempty ℝ := condition0
  have _h68 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic150 _ _ _ Shared03.fact181 («conditional_rule.product-finite» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact30 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared01.fact164 Shared03.fact190 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact31 : CompactSpace (Circle × unitInterval) :=
  propLogic14 _ _ _ Shared02.fact171 Shared02.fact329 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact32 : T2Space (Circle × unitInterval) :=
  propLogic14 _ _ _ Shared02.fact207 Shared02.fact203 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact33 : TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval) :=
  propLogic14 _ _ _ fact31 fact32 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle × unitInterval)))
private theorem fact34 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic9 _ _ Shared02.fact190 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact35 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval)) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact36 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic2 _ _ Shared02.fact190 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact37 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic0 _ _ Shared02.fact329 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
private theorem fact38 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic19 _ _ _ Shared02.fact202 fact37 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
private theorem fact39 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × unitInterval) :=
  propLogic14 _ _ _ Shared00.fact104 fact38 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact40 : TopologicalSpace.SeparableSpace (Circle × unitInterval) :=
  propLogic14 _ _ _ Shared02.fact195 Shared02.fact340 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact41 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
private theorem fact42 : LocallyCompactSpace unitInterval :=
  propLogic23 _ _ _ fact41 Shared02.fact329 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact43 : LocallyCompactSpace (Circle × unitInterval) :=
  propLogic14 _ _ _ Shared00.fact125 fact42 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact44 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic151 _ _ _ _ _ _ fact39 fact40 Shared02.fact169 fact43 fact34 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact45 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic9 _ _ fact34 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact46 : TopologicalSpace.MetrizableSpace (Circle × unitInterval) :=
  propLogic14 _ _ _ Shared02.fact194 Shared02.fact202 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact47 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic102 _ _ _ Shared00.fact88 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact48 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  propLogic102 _ _ _ Shared00.fact72 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact49 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  propLogic102 _ _ _ Shared00.fact69 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact50 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic102 _ _ _ Shared00.fact53 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact51 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  propLogic102 _ _ _ Shared00.fact71 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact52 : CompactSpace (sp9) :=
  propLogic105 _ _ _ Shared00.fact56 fact31 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact53 : T2Space (sp9) :=
  propLogic105 _ _ _ Shared00.fact59 fact32 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact54 : TopologyByExample.CompactOpenHomeoGroup (sp9) :=
  propLogic14 _ _ _ fact52 fact53 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp9)))
private theorem fact55 : LocallyConnectedSpace Circle :=
  propLogic0 _ _ Shared02.fact170 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
private theorem fact56 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
private theorem fact57 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogic14 _ _ _ fact55 fact56 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition58 : Nonempty (ℕ → Bool) := by
  have h125 : Nonempty (ℕ → Bool) := inferInstance
  exact h125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition59 : Nonempty Circle := by
  have h128 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition60 : Nonempty unitInterval := by
  have h130 : Nonempty unitInterval := inferInstance
  exact h130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition61 : Nonempty (Circle × unitInterval) := by
  have h129 : Nonempty Circle := condition59
  let : Nonempty Circle := h129
  have h131 : Nonempty unitInterval := condition60
  let : Nonempty unitInterval := h131
  have h127 : Nonempty (Circle × unitInterval) := inferInstance
  exact h127
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h126 : Nonempty (ℕ → Bool) := condition58
  have _h132 : Nonempty (Circle × unitInterval) := condition61
  propLogic107 _ _ _ Shared00.fact80 fact57 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic9 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact64 : ¬(PreconnectedSpace (sp9)) :=
  have _h138 : Nonempty (ℕ → Bool) := condition58
  have _h139 : Nonempty (Circle × unitInterval) := condition61
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact65 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic113 _ _ _ Shared02.fact214 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact66 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic90 _ _ _ fact64 fact65 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact67 : ¬(DiscreteTopology (sp9)) :=
  propLogic104 _ _ _ Shared00.fact52 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact68 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic92 _ _ _ fact64 fact67 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact69 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic80 _ _ _ Shared00.fact73 Shared02.fact185 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact70 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic113 _ _ _ Shared02.fact191 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact71 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp9)) :=
  propLogic106 _ _ _ Shared00.fact75 Shared02.fact189 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact72 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic113 _ _ _ Shared02.fact200 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact73 : SecondCountableTopology (sp9) :=
  propLogic105 _ _ _ Shared00.fact87 Shared02.fact199 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact74 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic47 _ _ _ fact73 fact70 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp9)))
private theorem fact75 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic9 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact76 : T1Space (sp9) :=
  propLogic105 _ _ _ Shared00.fact92 Shared02.fact209 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact77 : TopologicalSpace.MetrizableSpace (sp9) :=
  propLogic105 _ _ _ Shared00.fact81 fact46 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact78 : ¬(Finite (sp9)) :=
  propLogic104 _ _ _ Shared00.fact70 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact79 : T0Space (sp9) :=
  propLogic105 _ _ _ Shared00.fact50 Shared02.fact206 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact80 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic102 _ _ _ Shared02.fact151 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact81 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared02.fact145 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact82 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared02.fact143 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact83 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared02.fact130 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact84 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic110 _ _ _ Shared02.fact210 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact85 : CompactSpace (sp5) :=
  propLogic105 _ _ _ Shared02.fact122 fact31 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact86 : T2Space (sp5) :=
  propLogic105 _ _ _ Shared02.fact123 fact32 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact87 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  propLogic14 _ _ _ fact85 fact86 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp5)))
private theorem fact88 : ¬(LocallyConnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic30 _ _ _ Shared02.fact134 Shared02.fact148 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition89 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h189 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h189
private theorem fact90 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h190 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition89
  have _h191 : Nonempty (Circle × unitInterval) := condition61
  propLogic107 _ _ _ fact88 fact57 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact91 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic9 _ _ fact90 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact92 : ¬(PreconnectedSpace (sp5)) :=
  have _h197 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition89
  have _h198 : Nonempty (Circle × unitInterval) := condition61
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact93 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic113 _ _ _ Shared02.fact214 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact94 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic90 _ _ _ fact92 fact93 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact95 : ¬(DiscreteTopology (sp5)) :=
  propLogic104 _ _ _ Shared02.fact144 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact96 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact92 fact95 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact97 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic80 _ _ _ Shared02.fact146 Shared02.fact185 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact98 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic113 _ _ _ Shared02.fact191 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact99 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  propLogic106 _ _ _ Shared02.fact147 Shared02.fact189 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact100 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic113 _ _ _ Shared02.fact200 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact101 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic104 _ _ _ Shared02.fact141 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact102 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic66 _ _ fact101 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact103 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic9 _ _ fact91 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact104 : T1Space (sp5) :=
  propLogic105 _ _ _ Shared02.fact153 Shared02.fact209 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact105 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic104 _ _ _ Shared02.fact149 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact106 : ¬(Finite (sp5)) :=
  propLogic104 _ _ _ Shared02.fact129 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact107 : T0Space (sp5) :=
  propLogic105 _ _ _ Shared02.fact154 Shared02.fact206 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact108 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic86 _ _ _ Shared02.fact76 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact109 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic86 _ _ _ Shared02.fact68 («conditional_rule.sum-finite-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact110 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic86 _ _ _ Shared02.fact62 («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact111 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic86 _ _ _ Shared02.fact36 («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact112 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic86 _ _ _ Shared02.fact82 («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact113 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7)) :=
  propLogic86 _ _ _ Shared02.fact53 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact114 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
private theorem fact115 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
private theorem fact116 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic7 _ _ fact115 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
private theorem fact117 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic152 _ _ _ fact114 fact116 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition118 : Nontrivial (OnePoint TopologyByExample.LongRay) := by
  have h246 : Nontrivial (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition119 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h248 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h248
private theorem fact120 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h247 : Nontrivial (OnePoint TopologyByExample.LongRay) := condition118
  have _h249 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition119
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ fact117 Shared02.fact85 («conditional_rule.sum-connected-td-symmetry» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic9 _ _ fact120 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty (OnePoint TopologyByExample.LongRay) := by
  have h255 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h255
private theorem fact123 : ¬(PreconnectedSpace (sp7)) :=
  have _h256 : Nonempty (OnePoint TopologyByExample.LongRay) := condition122
  have _h257 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition119
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact124 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_openOrbits
private theorem fact125 : ¬(Subsingleton TopologyByExample.LongRay) :=
  propLogic2 _ _ fact124 (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact126 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic32 _ _ _ fact116 fact125 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
private theorem fact127 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ fact126 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
private theorem fact128 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic55 _ _ fact127 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
private theorem fact129 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic89 _ _ _ fact128 («conditional_rule.sum-totally-separated» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact130 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic90 _ _ _ fact123 fact129 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact131 : ¬(DiscreteTopology (sp7)) :=
  propLogic91 _ _ _ Shared02.fact63 («conditional_rule.sum-discrete» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact132 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact123 fact131 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact133 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.LongRay := TopologyByExample.LongRay.finitelyManyOrbits
private theorem fact134 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic7 _ _ fact133 (fun _ ↦ «conditional_rule.one-point-compactification-finitely-many-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact135 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic19 _ _ _ fact134 Shared02.fact69 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact136 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
private theorem fact137 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h283 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h282 : T2Space TopologyByExample.LongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact137 h283
    exact h282
private theorem fact139 : T1Space TopologyByExample.LongRay :=
  propLogic7 _ _ fact138 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
private theorem fact140 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
private theorem fact141 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic7 _ _ fact140 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
private theorem fact142 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic40 _ _ _ fact141 fact114 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact143 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic153 _ _ _ fact139 fact142 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact144 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic154 _ _ _ _ fact136 fact143 («conditional_rule.one-point-compactification-first-countable-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact145 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic89 _ _ _ fact144 («conditional_rule.sum-open-orbits» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact146 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint TopologyByExample.LongRay) :=
  propLogic155 _ _ _ _ fact136 fact143 («conditional_rule.one-point-compactification-first-countable-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact147 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h295 : Nontrivial (OnePoint TopologyByExample.LongRay) := condition118
  have _h296 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition119
  propLogic94 _ _ _ _ fact117 Shared02.fact85 fact146 («conditional_rule.sum-ctd-hfpp-left» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact148 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic27 _ _ fact139 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
private theorem fact149 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic76 _ _ _ fact115 fact125 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
private theorem fact150 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic55 _ _ fact149 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.LongRay)))
private theorem fact151 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
private theorem fact152 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic156 _ _ _ _ _ fact148 fact117 fact150 fact151 (fun _ _ _ h4 ↦ «conditional_rule.slh-t1-connected-not-tpd-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (h4 := h4))
private theorem fact153 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic89 _ _ _ fact152 («conditional_rule.sum-strongly-locally-homogeneous» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact154 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
private theorem fact155 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact156 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic53 _ _ fact155 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
private theorem fact157 : TopologyByExample.CountableDenseHomogeneousSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic66 _ _ fact156 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (OnePoint TopologyByExample.LongRay)) (h1 := h1))
private theorem fact158 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic19 _ _ _ fact157 Shared02.fact61 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact159 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic9 _ _ fact121 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact160 : T1Space (sp7) :=
  propLogic95 _ _ _ fact148 Shared02.fact81 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact161 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
private theorem fact162 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic28 _ _ _ fact138 fact161 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
private theorem fact163 : T2Space (sp7) :=
  propLogic95 _ _ _ fact162 Shared02.fact46 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact164 : ¬(CompactSpace (sp7)) :=
  propLogic91 _ _ _ Shared02.fact43 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact165 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
private theorem fact166 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic55 _ _ fact165 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact167 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic9 _ _ fact166 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
private theorem fact168 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic89 _ _ _ fact167 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact169 : ¬(Finite (sp7)) :=
  propLogic91 _ _ _ Shared02.fact67 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact170 : T0Space TopologyByExample.LongRay :=
  propLogic7 _ _ fact139 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
private theorem fact171 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic27 _ _ fact170 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
private theorem fact172 : T0Space (sp7) :=
  propLogic95 _ _ _ fact171 Shared02.fact79 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition173 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h341 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition174 : Nonempty Bool := by
  have h344 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h344
  have h343 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h344
    exact (inferInstance))
  exact h343
private theorem fact175 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h342 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  have _h345 : Nonempty Bool := condition174
  propLogic102 _ _ _ Shared02.fact238 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact176 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  have _h348 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  have _h349 : Nonempty Bool := condition174
  propLogic102 _ _ _ Shared02.fact236 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact177 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  have _h352 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  have _h353 : Nonempty Bool := condition174
  propLogic102 _ _ _ Shared02.fact233 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact178 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  have _h356 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  have _h357 : Nonempty Bool := condition174
  propLogic102 _ _ _ Shared02.fact221 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact179 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  have _h360 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  have _h361 : Nonempty Bool := condition174
  propLogic102 _ _ _ Shared02.fact241 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact180 : CompactSpace (sp8) :=
  propLogic80 _ _ _ Shared02.fact222 Shared03.fact92 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact181 : T2Space (sp8) :=
  propLogic80 _ _ _ Shared02.fact217 Shared03.fact115 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact182 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  propLogic14 _ _ _ fact180 fact181 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp8)))
private theorem fact183 : TopologyByExample.ScatteredSpace (sp8) :=
  propLogic80 _ _ _ Shared02.fact215 Shared03.fact110 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact184 : ¬(DiscreteTopology (sp8)) :=
  have _h373 : Nonempty Bool := condition174
  propLogic55 _ _ Shared02.fact235 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact185 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic22 _ _ _ fact183 fact184 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp8)))
private theorem fact186 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic9 _ _ fact185 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact187 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp8)))
private theorem fact188 : ¬(PreconnectedSpace (sp8)) :=
  have _h382 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  have _h383 : Nonempty Bool := condition174
  propLogic104 _ _ _ Shared02.fact228 («conditional_rule.product-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact189 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic92 _ _ _ fact188 fact184 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact190 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace (sp8)) :=
  have _h388 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  have _h389 : Nonempty Bool := condition174
  propLogic104 _ _ _ Shared02.fact234 («conditional_rule.product-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact191 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp8)) :=
  propLogic15 _ _ _ fact183 fact190 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (sp8)))
private theorem fact192 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic15 _ _ _ fact183 fact184 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp8)))
private theorem fact193 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp8)) :=
  have _h395 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  have _h396 : Nonempty Bool := condition174
  propLogic110 _ _ _ Shared03.fact103 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact194 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp8)))
private theorem fact195 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic66 _ _ Shared02.fact239 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h1 := h1))
private theorem fact196 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic157 _ _ _ _ _ fact195 Shared03.fact93 («conditional_rule.product-discrete-cdh» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact197 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic9 _ _ fact186 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact198 : T1Space (sp8) :=
  propLogic80 _ _ _ Shared02.fact218 Shared03.fact116 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact199 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h409 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  have _h410 : Nonempty Bool := condition174
  propLogic104 _ _ _ Shared02.fact237 («conditional_rule.product-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact200 : ¬(Finite (sp8)) :=
  have _h413 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  have _h414 : Nonempty Bool := condition174
  propLogic104 _ _ _ Shared02.fact220 («conditional_rule.product-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact201 : T0Space (sp8) :=
  propLogic80 _ _ _ Shared02.fact240 Shared03.fact114 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact202 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic110 _ _ _ Shared02.fact238 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact203 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic110 _ _ _ Shared02.fact236 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact204 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic110 _ _ _ Shared02.fact233 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact205 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic110 _ _ _ Shared02.fact221 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact206 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic110 _ _ _ Shared02.fact241 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact207 : TotallyDisconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic39 _ _ _ Shared02.fact215 Shared02.fact218 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact208 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic14 _ _ _ Shared02.fact222 Shared02.fact217 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition209 : Nontrivial TopologyByExample.FourPointCrown := by
  have h433 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h433
private theorem fact210 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h434 : Nontrivial TopologyByExample.FourPointCrown := condition209
  have _h435 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic111 _ _ _ _ _ Shared00.fact147 fact207 Shared00.fact141 fact208 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact211 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h438 : Nontrivial TopologyByExample.FourPointCrown := condition209
  have _h439 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact147 fact207 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact212 : T0Space (sp2) :=
  propLogic105 _ _ _ Shared00.fact142 Shared02.fact240 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact213 : ¬(T1Space (sp2)) :=
  propLogic104 _ _ _ Shared00.fact143 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact214 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic5 _ _ _ fact212 fact213 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition215 : Nonempty TopologyByExample.FourPointCrown := by
  have h449 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h449
private theorem fact216 : ¬(PreconnectedSpace (sp2)) :=
  have _h450 : Nonempty TopologyByExample.FourPointCrown := condition215
  have _h451 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact217 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic104 _ _ _ Shared00.fact161 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact218 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact216 fact217 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact219 : ¬(DiscreteTopology (sp2)) :=
  propLogic113 _ _ _ Shared02.fact235 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact220 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact216 fact219 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact221 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic15 _ _ _ Shared02.fact215 Shared02.fact234 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact222 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h463 : Nontrivial TopologyByExample.FourPointCrown := condition209
  have _h464 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic93 _ _ _ _ Shared00.fact147 fact207 fact221 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact223 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic15 _ _ _ Shared02.fact215 Shared02.fact235 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact224 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic113 _ _ _ fact223 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact225 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.hfpp
private theorem fact226 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h471 : Nontrivial TopologyByExample.FourPointCrown := condition209
  have _h472 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic94 _ _ _ _ Shared00.fact147 fact207 fact225 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact227 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 _ _ fact223 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact228 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic113 _ _ _ fact227 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact229 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic113 _ _ _ Shared02.fact239 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact230 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic66 _ _ fact229 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact231 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic104 _ _ _ Shared00.fact146 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact232 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic9 _ _ fact231 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact233 : ¬(T2Space (sp2)) :=
  propLogic104 _ _ _ Shared00.fact150 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact234 : CompactSpace (sp2) :=
  propLogic105 _ _ _ Shared00.fact140 Shared02.fact222 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact235 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic113 _ _ _ Shared02.fact237 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact236 : ¬(Finite (sp2)) :=
  propLogic113 _ _ _ Shared02.fact220 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact237 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic6 _ _ Shared02.fact238 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact238 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic6 _ _ Shared02.fact236 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact239 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic6 _ _ Shared02.fact233 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact240 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic6 _ _ Shared02.fact221 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact241 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic6 _ _ Shared02.fact241 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact242 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic1 _ _ fact208 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact243 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h507 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic158 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact244 : T0Space (sp3) :=
  propLogic1 _ _ Shared02.fact240 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact245 : ¬(T1Space (sp3)) :=
  have _h513 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic88 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact246 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic5 _ _ _ fact244 fact245 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact247 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact246 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact248 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact243 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact249 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic6 _ _ fact221 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact250 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h523 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic159 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact251 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic54 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact252 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact253 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic6 _ _ Shared02.fact239 («conditional_rule.open-extension-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact254 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic66 _ _ fact253 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact255 : ¬(CompletelyRegularSpace (sp3)) :=
  have _h535 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic88 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact256 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic9 _ _ fact255 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact257 : ¬(T2Space (sp3)) :=
  have _h539 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic88 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact258 : CompactSpace (sp3) :=
  propLogic54 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact259 : PreconnectedSpace (sp3) :=
  propLogic54 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact260 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h546 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic88 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact261 : ¬(DiscreteTopology (sp3)) :=
  have _h549 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic88 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact262 : ¬(Finite (sp3)) :=
  propLogic6 _ _ Shared02.fact220 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact263 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic86 _ _ _ Shared02.fact238 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact264 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic86 _ _ _ Shared02.fact236 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact265 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic86 _ _ _ Shared02.fact233 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact266 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic86 _ _ _ Shared02.fact221 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact267 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic86 _ _ _ Shared02.fact241 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition268 : Nontrivial (CofiniteTopology ℕ) := by
  have h565 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h565
  have h564 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h565
    exact (inferInstance))
  exact h564
private theorem fact269 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h566 : Nontrivial (CofiniteTopology ℕ) := condition268
  have _h567 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic115 _ _ _ _ _ Shared01.fact14 fact207 Shared01.fact7 fact208 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact270 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h570 : Nontrivial (CofiniteTopology ℕ) := condition268
  have _h571 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact14 fact207 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact271 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic9 _ _ fact270 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition272 : Nonempty (CofiniteTopology ℕ) := by
  have h578 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h578
  have h577 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h578
    exact (inferInstance))
  exact h577
private theorem fact273 : ¬(PreconnectedSpace (sp6)) :=
  have _h579 : Nonempty (CofiniteTopology ℕ) := condition272
  have _h580 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact274 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic89 _ _ _ Shared01.fact26 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact275 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ fact273 fact274 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact276 : ¬(DiscreteTopology (sp6)) :=
  propLogic91 _ _ _ Shared02.fact235 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact277 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic92 _ _ _ fact273 fact276 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact278 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp6)) :=
  have _h590 : Nontrivial (CofiniteTopology ℕ) := condition268
  have _h591 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic93 _ _ _ _ Shared01.fact14 fact207 fact221 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact279 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic91 _ _ _ fact223 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact280 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h596 : Nontrivial (CofiniteTopology ℕ) := condition268
  have _h597 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition173
  propLogic94 _ _ _ _ Shared01.fact14 fact207 fact225 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact281 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic91 _ _ _ fact227 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact282 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact239 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact283 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic66 _ _ fact282 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp6)) (h1 := h1))
private theorem fact284 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic89 _ _ _ Shared01.fact13 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact285 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic9 _ _ fact284 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact286 : T1Space (sp6) :=
  propLogic95 _ _ _ Shared01.fact1 Shared02.fact218 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact287 : ¬(T2Space (sp6)) :=
  propLogic89 _ _ _ Shared01.fact21 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact288 : CompactSpace (sp6) :=
  propLogic95 _ _ _ Shared01.fact6 Shared02.fact222 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact289 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic91 _ _ _ Shared02.fact237 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact290 : ¬(Finite (sp6)) :=
  propLogic91 _ _ _ Shared02.fact220 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact291 : T0Space (sp6) :=
  propLogic95 _ _ _ Shared01.fact2 Shared02.fact240 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact292 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic110 _ _ _ Shared02.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact293 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic110 _ _ _ Shared02.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact294 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic110 _ _ _ Shared02.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact295 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic110 _ _ _ Shared02.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact296 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic110 _ _ _ Shared02.fact34 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact297 : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.preconnectedSpace
private theorem fact298 : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.compactSpace
private theorem fact299 : T2Space TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.t2Space
private theorem fact300 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic14 _ _ _ fact298 fact299 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition301 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := by
  have h634 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.nontrivial
  exact h634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition302 : Nonempty TopologyByExample.Appert := by
  have h636 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h636
private theorem fact303 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h635 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition301
  have _h637 : Nonempty TopologyByExample.Appert := condition302
  propLogic111 _ _ _ _ _ fact297 Shared02.fact18 fact300 Shared02.fact13 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact304 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h640 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition301
  have _h641 : Nonempty TopologyByExample.Appert := condition302
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ fact297 Shared02.fact18 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact305 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic9 _ _ fact304 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition306 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := by
  have h647 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.nonempty
  exact h647
private theorem fact307 : ¬(PreconnectedSpace (sp4)) :=
  have _h648 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := condition306
  have _h649 : Nonempty TopologyByExample.Appert := condition302
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact308 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_finitelyManyOrbits
private theorem fact309 : ¬(Subsingleton TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact310 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic32 _ _ _ fact297 fact309 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact311 : ¬(TotallySeparatedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact312 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic104 _ _ _ fact311 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact313 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic90 _ _ _ fact307 fact312 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact314 : ¬(DiscreteTopology (sp4)) :=
  propLogic113 _ _ _ Shared02.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact315 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic92 _ _ _ fact307 fact314 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact316 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h665 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition301
  have _h666 : Nonempty TopologyByExample.Appert := condition302
  propLogic93 _ _ _ _ fact297 Shared02.fact18 fact308 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact317 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic113 _ _ _ Shared02.fact29 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact318 : ∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder := TopologyByExample.ClosedLongRayCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h674 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := condition306
    have h675 : (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * - h674
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      let : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := h674
      intro h1 h2
      let : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
      first
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := h2) : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space)
    have h673 : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space := propLogic14 (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) fact298 fact318 h675
    exact h673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h676 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) → (TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
      first
      | exact («conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X := X) (h2 := h2) : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space)
    have h672 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space := propLogic23 (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space) fact297 fact319 h676
    exact h672
private theorem fact321 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact322 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h678 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition301
  have _h679 : Nonempty TopologyByExample.Appert := condition302
  propLogic94 _ _ _ _ fact297 Shared02.fact18 fact321 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact323 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic113 _ _ _ Shared02.fact32 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact324 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_weightAtMostContinuum
private theorem fact325 : ¬(SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic9 _ _ fact324 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
  have h688 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
  have h685 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := propLogic160 (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) fact297 fact318 fact325 h688
  exact h685
private theorem fact327 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic104 _ _ _ fact326 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact328 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic66 _ _ fact327 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact329 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic9 _ _ fact305 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact330 : T1Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic7 _ _ fact299 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact331 : T1Space (sp4) :=
  propLogic105 _ _ _ fact330 Shared02.fact4 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact332 : T2Space (sp4) :=
  propLogic105 _ _ _ fact299 Shared02.fact3 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact333 : ¬(CompactSpace (sp4)) :=
  propLogic113 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact334 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic113 _ _ _ Shared02.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact335 : ¬(Finite (sp4)) :=
  propLogic113 _ _ _ Shared02.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact336 : T0Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic7 _ _ fact330 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact337 : T0Space (sp4) :=
  propLogic105 _ _ _ fact336 Shared02.fact33 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact338 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic96 _ _ _ Shared02.fact192 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact339 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp10)) :=
  propLogic96 _ _ _ Shared02.fact183 («conditional_rule.sum-finite-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact340 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp10)) :=
  propLogic96 _ _ _ Shared02.fact178 («conditional_rule.sum-countable-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact341 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp10)) :=
  propLogic96 _ _ _ Shared02.fact160 («conditional_rule.sum-abelian-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact342 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp10)) :=
  propLogic96 _ _ _ Shared02.fact159 («conditional_rule.sum-torsion-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact343 : LocallyCompactSpace (sp10) :=
  propLogic95 _ _ _ Shared00.fact125 fact7 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact344 : LocallyConnectedSpace (sp10) :=
  propLogic95 _ _ _ fact55 fact10 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact345 : T2Space (sp10) :=
  propLogic95 _ _ _ Shared02.fact207 fact11 («conditional_rule.sum-t2» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact346 : TopologyByExample.CompactOpenHomeoGroup (sp10) :=
  propLogic82 _ _ _ _ fact343 fact344 fact345 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (sp10)))
private theorem fact347 : ¬(TopologyByExample.OpenOrbitsSpace (sp10)) :=
  propLogic91 _ _ _ fact19 («conditional_rule.sum-open-orbits» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact348 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  propLogic9 _ _ fact347 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp10)))
private theorem fact349 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic9 _ _ fact348 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition350 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h737 : Nonempty ℝ := condition0
  let : Nonempty ℝ := h737
  have h738 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h738
  have h736 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h736
private theorem fact351 : ¬(PreconnectedSpace (sp10)) :=
  have _h735 : Nonempty Circle := condition59
  have _h739 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition350
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact352 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic89 _ _ _ Shared02.fact213 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact353 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp10)) :=
  propLogic90 _ _ _ fact351 fact352 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp10)) (h2 := h2))
private theorem fact354 : ¬(DiscreteTopology (sp10)) :=
  propLogic89 _ _ _ Shared02.fact175 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact355 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp10)) :=
  propLogic92 _ _ _ fact351 fact354 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp10)) (h2 := h2))
private theorem fact356 : TopologyByExample.FinitelyManyOrbitsSpace (sp10) :=
  propLogic19 _ _ _ Shared02.fact173 fact17 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact357 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp10)) :=
  propLogic100 _ _ _ Shared02.fact188 fact20 («conditional_rule.sum-hfpp-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact358 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp10)) :=
  propLogic91 _ _ _ fact23 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact359 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared01.fact161 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact360 : SecondCountableTopology (sp10) :=
  propLogic95 _ _ _ Shared02.fact196 fact359 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact361 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic47 _ _ _ fact360 fact347 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp10)))
private theorem fact362 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic9 _ _ fact349 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact363 : T1Space (sp10) :=
  propLogic95 _ _ _ Shared02.fact208 fact25 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact364 : ¬(CompactSpace (sp10)) :=
  propLogic91 _ _ _ fact26 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact365 : TopologicalSpace.MetrizableSpace (sp10) :=
  propLogic95 _ _ _ Shared02.fact194 fact27 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact366 : ¬(Finite (sp10)) :=
  propLogic89 _ _ _ Shared02.fact181 («conditional_rule.sum-finite» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact367 : T0Space (sp10) :=
  propLogic95 _ _ _ Shared02.fact201 fact30 («conditional_rule.sum-t0» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact368 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic96 _ _ _ Shared02.fact193 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact369 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic96 _ _ _ Shared02.fact184 («conditional_rule.sum-finite-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact370 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic96 _ _ _ Shared02.fact179 («conditional_rule.sum-countable-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact371 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic96 _ _ _ Shared02.fact163 («conditional_rule.sum-abelian-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact372 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic96 _ _ _ Shared02.fact210 («conditional_rule.sum-torsion-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact373 : ¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval)) :=
  propLogic75 _ _ _ Shared00.fact119 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition374 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h787 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h787
  have h788 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h787
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h788
  have h786 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h787
    let h_infinite := h788
    exact (inferInstance))
  exact h786
private theorem fact375 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h785 : Nonempty (Circle × unitInterval) := condition61
  have _h789 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition374
  propLogic122 _ _ _ _ _ Shared03.fact57 fact33 Shared03.fact64 fact373 («conditional_rule.sum-nd-compact-open» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact376 : ¬(TotallyDisconnectedSpace (Circle × unitInterval)) :=
  have _h793 : Nonempty Circle := condition59
  have _h794 : Nonempty unitInterval := condition60
  propLogic75 _ _ _ Shared02.fact212 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem fact377 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h796 : Nonempty (Circle × unitInterval) := condition61
  have _h797 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition374
  propLogic128 _ _ _ _ _ fact376 Shared03.fact86 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact378 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact377 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact379 : ¬(PreconnectedSpace (sp1)) :=
  have _h803 : Nonempty (Circle × unitInterval) := condition61
  have _h804 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition374
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact380 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic89 _ _ _ Shared02.fact214 («conditional_rule.sum-totally-separated» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact381 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic90 _ _ _ fact379 fact380 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact382 : ¬(DiscreteTopology (sp1)) :=
  propLogic89 _ _ _ Shared02.fact180 («conditional_rule.sum-discrete» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact383 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic92 _ _ _ fact379 fact382 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact384 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic19 _ _ _ Shared02.fact185 Shared03.fact70 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact385 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic89 _ _ _ Shared02.fact191 («conditional_rule.sum-open-orbits» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact386 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic100 _ _ _ Shared02.fact189 Shared03.fact72 («conditional_rule.sum-hfpp-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact387 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic89 _ _ _ Shared02.fact200 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact388 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic91 _ _ _ Shared03.fact79 («conditional_rule.sum-separable» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact389 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic66 _ _ fact388 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact390 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic9 _ _ fact378 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact391 : T1Space (sp1) :=
  propLogic95 _ _ _ Shared02.fact209 Shared03.fact82 («conditional_rule.sum-t1» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact392 : T2Space (sp1) :=
  propLogic95 _ _ _ fact32 Shared03.fact81 («conditional_rule.sum-t2» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact393 : ¬(CompactSpace (sp1)) :=
  propLogic91 _ _ _ Shared03.fact63 («conditional_rule.sum-compact» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact394 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic95 _ _ _ fact46 Shared03.fact74 («conditional_rule.sum-metrizable» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact395 : ¬(Finite (sp1)) :=
  propLogic89 _ _ _ Shared02.fact182 («conditional_rule.sum-finite» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact396 : T0Space (sp1) :=
  propLogic95 _ _ _ Shared02.fact206 Shared03.fact80 («conditional_rule.sum-t0» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact397 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
private theorem fact398 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic96 _ _ _ fact397 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact399 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.HomeoGroups.BroomOrbits.closed_finitelyManyOrbits
private theorem fact400 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
private theorem fact401 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic2 _ _ fact400 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact402 : ¬(AlexandrovDiscrete TopologyByExample.ClosedInfiniteBroom) :=
  propLogic9 _ _ fact401 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact403 : ¬(Finite TopologyByExample.ClosedInfiniteBroom) :=
  propLogic2 _ _ fact402 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact404 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ClosedInfiniteBroom) :=
  propLogic22 _ _ _ fact399 fact403 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact405 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic96 _ _ _ fact404 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact406 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
private theorem fact407 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic9 _ _ fact400 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact408 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic2 _ _ fact407 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact409 : ¬(Countable TopologyByExample.ClosedInfiniteBroom) :=
  propLogic51 _ _ _ fact406 fact408 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact410 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ClosedInfiniteBroom) :=
  propLogic22 _ _ _ fact399 fact409 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact411 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic96 _ _ _ fact410 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact412 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic86 _ _ _ Shared03.fact59 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact413 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic86 _ _ _ Shared03.fact83 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact414 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
private theorem fact415 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
private theorem fact416 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact415 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact417 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedInfiniteBroom :=
  propLogic14 _ _ _ fact414 fact416 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact418 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
private theorem fact419 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic7 _ _ fact418 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact420 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic7 _ _ fact416 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact421 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic41 _ _ _ _ fact419 fact420 fact408 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition422 : Nonempty TopologyByExample.ClosedInfiniteBroom := by
  have h876 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  exact h876
private theorem fact423 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h877 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition422
  have _h878 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition374
  propLogic122 _ _ _ _ _ Shared03.fact57 fact417 Shared03.fact64 fact421 («conditional_rule.sum-nd-compact-open» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact424 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h881 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition422
  have _h882 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition374
  propLogic101 _ _ _ fact400 Shared03.fact73 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact425 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact424 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact426 : ¬(PreconnectedSpace (sp0)) :=
  have _h888 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition422
  have _h889 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition374
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact427 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic32 _ _ _ fact419 fact407 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact428 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic2 _ _ fact427 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact429 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic89 _ _ _ fact428 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact430 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic90 _ _ _ fact426 fact429 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact431 : ¬(DiscreteTopology (sp0)) :=
  propLogic89 _ _ _ fact407 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact432 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic92 _ _ _ fact426 fact431 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact433 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic19 _ _ _ fact399 Shared03.fact70 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact434 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_homogeneous
private theorem fact435 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic76 _ _ _ fact419 fact434 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact436 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic89 _ _ _ fact435 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact437 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact418 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact438 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h911 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition422
  have _h912 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition374
  propLogic109 _ _ _ _ Shared03.fact57 fact437 fact421 («conditional_rule.sum-nd-hfpp-left» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact439 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic2 _ _ fact435 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact440 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic89 _ _ _ fact439 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact441 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic91 _ _ _ Shared03.fact79 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact442 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic66 _ _ fact441 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact443 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic9 _ _ fact425 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact444 : T1Space (sp0) :=
  propLogic95 _ _ _ fact420 Shared03.fact82 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact445 : T2Space (sp0) :=
  propLogic95 _ _ _ fact416 Shared03.fact81 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact446 : ¬(CompactSpace (sp0)) :=
  propLogic91 _ _ _ Shared03.fact63 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact447 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic95 _ _ _ fact415 Shared03.fact74 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact448 : ¬(Finite (sp0)) :=
  propLogic89 _ _ _ fact403 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact449 : T0Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic7 _ _ fact420 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact450 : T0Space (sp0) :=
  propLogic95 _ _ _ fact449 Shared03.fact80 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
-- 00000100001000001101100: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T1Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact2, fact3, fact4, fact5, fact6, fact12, fact13, fact14, fact15, fact16, fact17, fact19, fact20, fact23, fact22, fact24, fact25, fact11, fact26, fact18, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  Core.mk_realises 1770528 (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_true fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_true fact17) (dec_false fact19) (dec_false fact20) (dec_false fact23) (dec_false fact22) (dec_false fact24) (dec_true fact25) (dec_true fact11) (dec_false fact26) (dec_true fact18) (dec_true fact27) (dec_false fact28) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, fact30, realises10⟩
-- 00000100001000001111100: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (T1Space (Circle × unitInterval)) ∧ (T2Space (Circle × unitInterval)) ∧ (CompactSpace (Circle × unitInterval)) ∧ (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(Finite (Circle × unitInterval))) := ⟨Shared02.fact193, Shared02.fact184, Shared02.fact179, Shared02.fact163, Shared02.fact210, fact33, Shared02.fact190, fact34, fact35, fact36, Shared02.fact185, Shared02.fact191, Shared02.fact189, Shared02.fact200, fact44, fact45, Shared02.fact209, fact32, fact31, Shared02.fact169, fact46, Shared02.fact180, Shared02.fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  Core.mk_realises 2032672 (dec_false Shared02.fact193) (dec_false Shared02.fact184) (dec_false Shared02.fact179) (dec_false Shared02.fact163) (dec_false Shared02.fact210) (dec_true fact33) (dec_false Shared02.fact190) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_true Shared02.fact185) (dec_false Shared02.fact191) (dec_false Shared02.fact189) (dec_false Shared02.fact200) (dec_false fact44) (dec_false fact45) (dec_true Shared02.fact209) (dec_true fact32) (dec_true fact31) (dec_true Shared02.fact169) (dec_true fact46) (dec_false Shared02.fact180) (dec_false Shared02.fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, Shared02.fact206, realises57⟩
-- 00000100001000001110100: sum(cantor-set, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (T2Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (Circle × unitInterval)))) := ⟨fact47, fact48, fact49, fact50, fact51, fact54, fact62, fact63, fact66, fact68, fact69, fact70, fact71, fact72, fact74, fact75, fact76, fact53, fact52, fact64, fact77, fact67, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((ℕ → Bool) ⊕ (Circle × unitInterval)) = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  Core.mk_realises 1508384 (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_true fact54) (dec_false fact62) (dec_false fact63) (dec_false fact66) (dec_false fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_true fact53) (dec_true fact52) (dec_false fact64) (dec_true fact77) (dec_false fact67) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Circle × unitInterval)), inferInstance, fact79, realises63⟩
-- 00000100001000101110000: sum(cantor-cube-two-to-c, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) := ⟨fact80, fact81, fact82, fact83, fact84, fact87, fact90, fact91, fact94, fact96, fact97, fact98, fact99, fact100, fact102, fact103, fact104, fact86, fact85, fact92, fact105, fact95, fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)) = (fun i ↦ (476192 : Nat).testBit i.val) :=
  Core.mk_realises 476192 (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact87) (dec_false fact90) (dec_false fact91) (dec_false fact94) (dec_false fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_true fact102) (dec_false fact103) (dec_true fact104) (dec_true fact86) (dec_true fact85) (dec_false fact92) (dec_false fact105) (dec_false fact95) (dec_false fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (476192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)), inferInstance, fact107, realises71⟩
-- 00000000001010101100000: sum(closed-long-ray, baire-metric-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(TopologyByExample.RigidSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (T1Space ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (T2Space ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) := ⟨fact108, fact109, fact110, fact111, fact112, fact113, fact120, fact121, fact130, fact132, fact135, fact145, fact147, fact153, fact158, fact159, fact160, fact163, fact164, fact123, fact168, fact131, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)) = (fun i ↦ (218112 : Nat).testBit i.val) :=
  Core.mk_realises 218112 (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact120) (dec_false fact121) (dec_false fact130) (dec_false fact132) (dec_true fact135) (dec_false fact145) (dec_true fact147) (dec_false fact153) (dec_true fact158) (dec_false fact159) (dec_true fact160) (dec_true fact163) (dec_false fact164) (dec_false fact123) (dec_false fact168) (dec_false fact131) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (218112 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)), inferInstance, fact172, realises105⟩
-- 00000100000000101110000: product(closed-ordinal-c-plus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (T1Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (T2Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (CompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) := ⟨fact175, fact176, fact177, fact178, fact179, fact182, fact185, fact186, fact187, fact189, fact191, fact192, fact193, fact194, fact196, fact197, fact198, fact181, fact180, fact188, fact199, fact184, fact200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)) = (fun i ↦ (475168 : Nat).testBit i.val) :=
  Core.mk_realises 475168 (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact182) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact189) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact196) (dec_false fact197) (dec_true fact198) (dec_true fact181) (dec_true fact180) (dec_false fact188) (dec_false fact199) (dec_false fact184) (dec_false fact200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (475168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)), inferInstance, fact201, realises125⟩
-- 00000100000010100010000: sum(four-point-crown, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact202, fact203, fact204, fact205, fact206, fact210, fact211, fact214, fact218, fact220, fact222, fact224, fact226, fact228, fact230, fact232, fact213, fact233, fact234, fact216, fact235, fact219, fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (282656 : Nat).testBit i.val) :=
  Core.mk_realises 282656 (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact210) (dec_false fact211) (dec_false fact214) (dec_false fact218) (dec_false fact220) (dec_false fact222) (dec_false fact224) (dec_true fact226) (dec_false fact228) (dec_true fact230) (dec_false fact232) (dec_false fact213) (dec_false fact233) (dec_true fact234) (dec_false fact216) (dec_false fact235) (dec_false fact219) (dec_false fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (282656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, fact212, realises131⟩
-- 00000100000010100011000: open-extension(closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact254, fact256, fact245, fact257, fact258, fact259, fact260, fact261, fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (806944 : Nat).testBit i.val) :=
  Core.mk_realises 806944 (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_false fact243) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_true fact254) (dec_false fact256) (dec_false fact245) (dec_false fact257) (dec_true fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (806944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, fact244, realises132⟩
-- 00000100000010101010000: sum(cofinite-naturals, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact263, fact264, fact265, fact266, fact267, fact269, fact270, fact271, fact275, fact277, fact278, fact279, fact280, fact281, fact283, fact285, fact286, fact287, fact288, fact273, fact289, fact276, fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (348192 : Nat).testBit i.val) :=
  Core.mk_realises 348192 (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact275) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_true fact283) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_true fact288) (dec_false fact273) (dec_false fact289) (dec_false fact276) (dec_false fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (348192 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, fact291, realises133⟩
-- 00000100000010101100000: sum(closed-long-ray-c-plus, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (T1Space ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (T2Space ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) := ⟨fact292, fact293, fact294, fact295, fact296, fact303, fact304, fact305, fact313, fact315, fact316, fact317, fact322, fact323, fact328, fact329, fact331, fact332, fact333, fact307, fact334, fact314, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (217120 : Nat).testBit i.val) :=
  Core.mk_realises 217120 (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact313) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact322) (dec_false fact323) (dec_true fact328) (dec_false fact329) (dec_true fact331) (dec_true fact332) (dec_false fact333) (dec_false fact307) (dec_false fact334) (dec_false fact314) (dec_false fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (217120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)), inferInstance, fact337, realises134⟩
-- 00000100001000001100100: sum(circle, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (T1Space ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T2Space ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologicalSpace.MetrizableSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(Finite ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) := ⟨fact338, fact339, fact340, fact341, fact342, fact346, fact348, fact349, fact353, fact355, fact356, fact347, fact357, fact358, fact361, fact362, fact363, fact345, fact364, fact351, fact365, fact354, fact366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1246240 : Nat).testBit i.val) :=
  Core.mk_realises 1246240 (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact346) (dec_false fact348) (dec_false fact349) (dec_false fact353) (dec_false fact355) (dec_true fact356) (dec_false fact347) (dec_false fact357) (dec_false fact358) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_true fact345) (dec_false fact364) (dec_false fact351) (dec_true fact365) (dec_false fact354) (dec_false fact366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1246240 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, fact367, realises138⟩
-- 00000100001000101100100: sum(closed-annulus, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.RigidSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(DiscreteTopology ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact368, fact369, fact370, fact371, fact372, fact375, fact377, fact378, fact381, fact383, fact384, fact385, fact386, fact387, fact389, fact390, fact391, fact392, fact393, fact379, fact394, fact382, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (1262624 : Nat).testBit i.val) :=
  Core.mk_realises 1262624 (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact375) (dec_false fact377) (dec_false fact378) (dec_false fact381) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact389) (dec_false fact390) (dec_true fact391) (dec_true fact392) (dec_false fact393) (dec_false fact379) (dec_true fact394) (dec_false fact382) (dec_false fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1262624 : Nat).testBit i.val) :=
  ⟨((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact396, realises142⟩
-- 00000100001010101100100: sum(closed-infinite-broom, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact398, fact405, fact411, fact412, fact413, fact423, fact424, fact425, fact430, fact432, fact433, fact436, fact438, fact440, fact442, fact443, fact444, fact445, fact446, fact426, fact447, fact431, fact448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (1266720 : Nat).testBit i.val) :=
  Core.mk_realises 1266720 (dec_false fact398) (dec_false fact405) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_true fact423) (dec_false fact424) (dec_false fact425) (dec_false fact430) (dec_false fact432) (dec_true fact433) (dec_false fact436) (dec_true fact438) (dec_false fact440) (dec_true fact442) (dec_false fact443) (dec_true fact444) (dec_true fact445) (dec_false fact446) (dec_false fact426) (dec_true fact447) (dec_false fact431) (dec_false fact448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1266720 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact450, realises153⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
