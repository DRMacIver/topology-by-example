/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerGroups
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
public import TopologyByExample.Theorems.SmallClasses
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
Generated shared intermediate witness facts (shard 02).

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
theorem fact0 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact1 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact2 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact3 : T2Space TopologyByExample.Appert :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact4 : T1Space TopologyByExample.Appert :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact5 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact6 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact7 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic29 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact8 : ¬(Finite TopologyByExample.Appert) :=
  propLogic9 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact9 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic19 _ _ _ _ fact1 fact4 fact8 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact10 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact11 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic62 _ _ _ _ fact10 fact4 fact6 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact12 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact13 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Appert :=
  propLogic18 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (TopologyByExample.Appert)))
theorem fact14 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact15 : NormalSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact16 : Countable TopologyByExample.Appert := inferInstance
theorem fact17 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact18 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact19 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic63 _ _ _ _ _ fact15 fact3 fact17 fact18 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact20 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact19 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact21 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic29 _ _ _ fact18 fact6 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact22 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.Appert)))
theorem fact23 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic64 _ _ _ _ _ fact19 fact3 fact22 fact8 (fun _ _ _ _ ↦ «conditional_rule.zero-dimensional-t2-few-orbits-countable-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact24 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic22 _ _ _ _ fact1 fact4 fact8 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact25 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic12 _ _ _ fact10 fact4 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact26 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic8 _ _ _ fact25 fact6 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact27 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact28 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic9 _ _ fact27 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact29 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Appert) :=
  propLogic65 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.Appert)))
theorem fact30 : RegularSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact31 : ¬(TopologyByExample.RigidSpace TopologyByExample.Appert) :=
  propLogic22 _ _ _ _ fact1 fact4 fact6 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact32 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Appert) :=
  propLogic9 _ _ fact29 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.Appert)))
theorem fact33 : T0Space TopologyByExample.Appert :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact34 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic23 _ _ _ _ fact30 fact1 fact8 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact35 : CompactSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.compactSpace
theorem fact36 : T2Space TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.t2Space
theorem fact37 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.boolPower_admitsTopologicalGroupStructure
theorem fact38 : TopologyByExample.BihomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact39 : TopologyByExample.HomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact40 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
theorem fact41 : ¬(Finite TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic66 _ _ fact40 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact42 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic55 _ _ _ _ _ fact35 fact36 fact39 fact41 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-abelian-homeo-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact43 : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) := TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
theorem fact44 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact45 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.containsBetaNat
theorem fact46 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic67 _ _ fact45 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact47 : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
theorem fact48 : CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact49 : ¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic68 _ _ _ fact45 fact36 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact50 : ¬(Countable TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic10 _ _ _ fact35 fact49 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact51 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic8 _ _ _ fact39 fact50 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact52 : ¬(DiscreteTopology TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic21 _ _ _ fact35 fact41 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact53 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic8 _ _ _ fact39 fact41 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact54 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact55 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic57 _ _ _ _ fact35 fact39 fact43 (fun _ _ _ ↦ «conditional_rule.compact-homogeneous-hfpp-implies-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact56 : RegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact57 : WeaklyLocallyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact58 : LocallyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic2 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact59 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic9 _ _ fact46 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact60 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact61 : TopologyByExample.OpenOrbitsSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact62 : ¬(Subsingleton TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic9 _ _ fact44 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact63 : ¬(TopologyByExample.RigidSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic10 _ _ _ fact39 fact62 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact64 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.separableSpace
theorem fact65 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic18 _ _ _ fact47 fact61 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact66 : T1Space TopologyByExample.CantorCubeContinuum.Space :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact67 : T0Space TopologyByExample.CantorCubeContinuum.Space :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact68 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
theorem fact69 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact70 : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact71 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.boolPower_admitsTopologicalGroupStructure
theorem fact72 : TopologyByExample.BihomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact73 : TopologyByExample.HomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact74 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
theorem fact75 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact76 : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact77 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic55 _ _ _ _ _ fact69 fact70 fact73 fact76 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-abelian-homeo-implies-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact78 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic12 _ _ _ fact69 fact70 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact79 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
theorem fact80 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic67 _ _ fact79 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact81 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
theorem fact82 : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact83 : ¬(IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact84 : ¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic29 _ _ _ fact81 fact83 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact85 : ¬(Countable TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact86 : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact87 : RegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact88 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic21 _ _ _ fact87 fact74 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact89 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic45 _ _ fact88 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
theorem fact90 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic8 _ _ _ fact73 fact85 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact91 : ¬(DiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic28 _ _ _ fact86 fact85 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
theorem fact92 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic8 _ _ _ fact73 fact76 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact93 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact94 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic57 _ _ _ _ fact69 fact73 fact84 (fun _ _ _ ↦ «conditional_rule.compact-homogeneous-hfpp-implies-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact95 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic9 _ _ fact80 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact96 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact97 : TopologyByExample.OpenOrbitsSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact98 : ¬(TopologyByExample.RigidSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic9 _ _ fact77 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact99 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic18 _ _ _ fact81 fact97 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact100 : T1Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact101 : T0Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact102 : TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic18 _ _ _ fact81 fact101 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact103 : TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact104 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact105 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact106 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact107 : T0Space Bool :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact108 : T0Space (ℕ → Bool) :=
  propLogic42 _ _ fact107 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact109 : ¬(Subsingleton Bool) :=
  have h183 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h183
  (by
    let X := Bool
    let h_nontrivial := h183
    exact (not_subsingleton X))
theorem fact110 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic47 _ _ fact109 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact111 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool)) :=
  propLogic52 _ _ _ _ fact104 fact108 fact110 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → Bool)))
theorem fact112 : Finite Bool :=
  have h189 : Finite Bool := inferInstance
  let : Finite Bool := h189
  (by
    let X := Bool
    let h_finite := h189
    exact (inferInstance))
theorem fact113 : CompactSpace Bool :=
  propLogic3 _ _ fact112 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact114 : CompactSpace (ℕ → Bool) :=
  propLogic42 _ _ fact113 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact115 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact116 : T2Space Bool :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact117 : T2Space (ℕ → Bool) :=
  propLogic42 _ _ fact116 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact118 : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) :=
  propLogic12 _ _ _ fact114 fact117 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → Bool)))
theorem fact119 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic3 _ _ fact105 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact120 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic42 _ _ fact119 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact121 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact122 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogic12 _ _ _ fact120 fact104 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
theorem fact123 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact124 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact125 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact126 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact127 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool)) :=
  propLogic8 _ _ _ fact126 fact121 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℕ → Bool)))
theorem fact128 : ¬(Finite (ℕ → Bool)) :=
  propLogic9 _ _ fact121 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact129 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
theorem fact130 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool)) :=
  propLogic4 _ _ fact129 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → Bool)))
theorem fact131 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool) :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → Bool)))
theorem fact132 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic10 _ _ _ fact105 fact109 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact133 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic14 _ _ fact132 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
theorem fact134 : AlexandrovDiscrete Bool :=
  propLogic3 _ _ fact112 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact135 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact136 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic69 _ _ _ fact135 fact113 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact137 : ¬(PreconnectedSpace Bool) :=
  propLogic1 _ _ _ fact105 fact109 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact138 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic48 _ _ _ fact137 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact139 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic42 _ _ fact115 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact140 : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → Bool)))
theorem fact141 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact142 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic42 _ _ fact141 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact143 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact144 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact145 : SecondCountableTopology (ℕ → Bool) :=
  propLogic42 _ _ fact144 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact146 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic70 _ _ _ _ _ fact142 fact120 fact145 fact110 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact147 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact148 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic42 _ _ fact147 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact149 : T1Space Bool :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact150 : T1Space (ℕ → Bool) :=
  propLogic42 _ _ fact149 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact151 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic3 _ _ fact105 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact152 : TotallyDisconnectedSpace Bool :=
  propLogic71 _ _ _ _ fact113 fact143 fact151 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact153 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic42 _ _ fact152 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact154 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact155 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h264 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h264
  (by
    let X := ℝ
    let h_uncountable := h264
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact156 : TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_stronglyTwoHomogeneous
theorem fact157 : TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact158 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
theorem fact159 : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ) :=
  propLogic18 _ _ _ fact158 fact154 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact160 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact161 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ fact160 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact162 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic31 _ _ _ fact159 fact161 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact163 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact164 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact158 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact165 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h280 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h280
  (by
    let X := ℝ
    let h_uncountable := h280
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact166 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact167 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ fact155 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact168 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ _ fact166 fact167 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact169 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic29 _ _ _ fact164 fact168 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact170 : TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.HomeoGroups.cocountableReal_cdh
theorem fact171 : TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact172 : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact173 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem fact174 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact175 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ fact161 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact176 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact177 : TopologyByExample.BihomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact178 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact179 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h299 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h299
  have h300 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h299
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h300
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h299
    let h_infinite := h300
    exact (Infinite.not_finite))
theorem fact180 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact181 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ fact179 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact182 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ fact178 fact181 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact183 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h307 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h307
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h307
    exact (not_countable))
theorem fact184 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic7 _ _ _ fact178 fact183 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact185 : TopologyByExample.HomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact186 : TopologyByExample.FinitelyManyOrbitsSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
theorem fact187 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ fact178 fact181 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact188 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact189 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact190 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact189 fact183 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact191 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ fact184 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact192 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact193 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact194 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact195 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact196 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic18 _ _ _ fact195 fact192 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact197 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact198 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact199 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact200 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact201 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact202 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact203 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact204 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact205 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact204 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact206 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic19 _ _ _ _ fact198 fact202 fact205 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact207 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
theorem fact208 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact200 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact209 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FortTwoToC.Space :=
  propLogic12 _ _ _ fact208 fact201 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact210 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact211 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic17 _ _ _ fact207 fact210 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact212 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact213 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ _ fact212 fact210 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact214 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic65 _ _ fact207 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact215 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ _ fact198 fact210 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact216 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact213 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact217 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact218 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic17 _ _ _ fact208 fact215 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact219 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic65 _ _ fact207 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact220 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact221 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ _ fact201 fact220 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact222 : ¬(TopologyByExample.RigidSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic28 _ _ _ fact212 fact205 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact223 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact211 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact224 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact219 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact225 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact226 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic23 _ _ _ _ fact221 fact198 fact205 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact227 : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space :=
  propLogic26 _ _ _ fact198 fact202 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact228 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact229 : ¬(Finite ℕ) :=
  have h392 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h392
  (by
    let X := ℕ
    let h_infinite := h392
    exact (Infinite.not_finite))
theorem fact230 : ¬(CompactSpace ℕ) :=
  propLogic1 _ _ _ fact228 fact229 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact231 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic14 _ _ fact230 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact232 : Countable ℕ :=
  have h397 : Countable ℕ := inferInstance
  let : Countable ℕ := h397
  (by
    let X := ℕ
    let h_countable := h397
    exact (inferInstance))
theorem fact233 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic72 _ _ _ _ _ _ _ _ fact228 fact232 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact234 : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic0 _ _ fact233 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint ℕ)))
theorem fact235 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact236 : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogic73 _ _ fact235 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact237 : T0Space ℕ :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact238 : T0Space (OnePoint ℕ) :=
  propLogic73 _ _ fact237 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact239 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact240 : T2Space ℕ :=
  propLogic0 _ _ fact239 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact241 : T1Space ℕ :=
  propLogic3 _ _ fact240 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact242 : T1Space (OnePoint ℕ) :=
  propLogic73 _ _ fact241 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact243 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact244 : T2Space (OnePoint ℕ) :=
  propLogic74 _ _ _ fact240 fact243 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact245 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.abelian
theorem fact246 : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := inferInstance
theorem fact247 : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.t0Space
theorem fact248 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact249 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h424 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h423 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic3 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact248 h424
  exact h423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact250 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h425 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h422 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic0 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact249 h425
  exact h422
theorem fact251 : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.separable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact252 : ∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have h429 : (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h428 : ∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := propLogic3 (∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact251 h429
  exact h428
theorem fact253 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.Spaces.RealLayeredSpace.not_countableHomeomorphismGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact254 : ¬(Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h431 : (Countable TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h430 : ¬(Countable TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic29 (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact248 fact253 h431
  exact h430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact255 : ¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h432 : (∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.countable-chain-condition-discrete-implies-countable» (X := X) (h1 := h1) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h427 : ¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic28 (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) fact252 fact254 h432
  exact h427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact256 : ¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h433 : (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T1Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h426 : ¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic17 (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) fact246 fact255 h433
  exact h426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact257 : ¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h434 : (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h421 : ¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic75 (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) fact247 fact250 fact256 h434
  exact h421
theorem fact258 : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.ultraconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact259 : ¬(Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h439 : (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h438 : ¬(Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic9 (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) fact253 h439
  exact h438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact260 : ¬(IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h440 : (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h437 : ¬(IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic29 (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact247 fact259 h440
  exact h437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact261 : ¬(R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h441 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : R0Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.ultraconnected-r0-implies-indiscrete» (X := X) : IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h436 : ¬(R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic8 (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact258 fact260 h441
  exact h436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact262 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h442 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.open-orbits-abelian-compact-open-homeo-group-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h435 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic76 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact250 fact245 fact261 h442
  exact h435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact263 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h445 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h444 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic3 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact258 h445
  exact h444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact264 : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h446 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h443 : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic3 (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact263 h446
  exact h443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact265 : ¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h448 : (Finite TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : Finite TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.finite-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h447 : ¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic9 (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) fact254 h448
  exact h447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact266 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h450 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h449 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic9 (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact253 h450
  exact h449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact267 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h452 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h451 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic3 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact249 h452
  exact h451
theorem fact268 : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact269 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h454 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h453 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic9 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact266 h454
  exact h453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact270 : ¬(SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h456 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h455 : ¬(SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic77 (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact247 fact246 fact254 h456
  exact h455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact271 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h458 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h457 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic17 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact250 fact261 h458
  exact h457
theorem fact272 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact273 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact274 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact275 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic3 _ _ fact274 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact276 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
theorem fact277 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem fact278 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact279 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic3 _ _ fact278 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact280 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
theorem fact281 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
theorem fact282 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact283 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
theorem fact284 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_stronglyLocallyHomogeneous
theorem fact285 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic3 _ _ fact284 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact286 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic11 _ _ _ fact277 fact273 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact287 : T0Space TopologyByExample.RealProjectivePlane :=
  propLogic11 _ _ _ fact286 fact276 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact288 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact289 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic3 _ _ fact288 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact290 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
theorem fact291 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic9 _ _ fact281 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact292 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic9 _ _ fact291 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact293 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact294 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact293 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact295 : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic78 _ _ fact294 fact294 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact296 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact297 : SecondCountableTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic78 _ _ fact296 fact296 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact298 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact299 : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic0 _ _ fact298 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact300 : T0Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic78 _ _ fact299 fact299 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact301 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact302 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact301 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact303 : T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic78 _ _ fact302 fact302 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact304 : T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic78 _ _ fact301 fact301 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
