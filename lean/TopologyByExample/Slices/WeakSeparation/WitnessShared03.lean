/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.WeakSeparation.WitnessCore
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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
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
public import TopologyByExample.Theorems.MediumCluster3MainClosures
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 03).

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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses.Shared03
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
theorem fact0 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact1 : TopologyByExample.CoherentSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Appert)))
theorem fact2 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact3 : T2Space TopologyByExample.Appert :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact4 : T1Space TopologyByExample.Appert :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact5 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact6 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact7 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic59 _ _ _ _ fact0 fact4 fact6 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact8 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact9 : Countable TopologyByExample.Appert := inferInstance
theorem fact10 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Appert)))
theorem fact11 : TopologyByExample.CountablyTightSpace TopologyByExample.Appert :=
  propLogic6 _ _ fact10 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Appert)))
theorem fact12 : LindelofSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact13 : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogic29 _ _ _ fact12 fact8 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Appert)))
theorem fact14 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic24 _ _ _ fact0 fact4 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact15 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic29 _ _ _ fact14 fact6 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact16 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact17 : TopologyByExample.KCSpace TopologyByExample.Appert :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Appert)))
theorem fact18 : ¬(LocallyCompactSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact19 : ¬(SequentialSpace TopologyByExample.Appert) :=
  propLogic39 _ _ _ fact14 fact6 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact20 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.Appert)))
theorem fact21 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem fact22 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact23 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact24 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact25 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact26 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensFort) :=
  propLogic33 _ _ _ fact22 fact25 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact27 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.ArensFort)))
theorem fact28 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact29 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact30 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.ArensFort :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem fact31 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact32 : TopologyByExample.KCSpace TopologyByExample.ArensFort :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensFort)))
theorem fact33 : T1Space TopologyByExample.ArensFort :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact34 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic59 _ _ _ _ fact21 fact33 fact24 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact35 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
theorem fact36 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact37 : T1Space TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instT1Space
theorem fact38 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoherentFan) := TopologyByExample.CoherentFan.not_uniqueSequentialLimitsSpace
theorem fact39 : ¬(TopologyByExample.KCSpace TopologyByExample.CoherentFan) :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)))
theorem fact40 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.CoherentFan) :=
  propLogic38 _ _ _ fact37 fact39 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CoherentFan)))
theorem fact41 : TopologyByExample.CoherentSpace TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instCoherentSpace
theorem fact42 : CompactSpace TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instCompactSpace
theorem fact43 : Countable TopologyByExample.CoherentFan := TopologyByExample.MediumCluster3MainClosures.coherentFan_countable
theorem fact44 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.CoherentFan :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.CoherentFan)))
theorem fact45 : TopologyByExample.CountablyTightSpace TopologyByExample.CoherentFan :=
  propLogic6 _ _ fact44 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CoherentFan)))
theorem fact46 : CountablyCompactSpace TopologyByExample.CoherentFan :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CoherentFan)))
theorem fact47 : FirstCountableTopology TopologyByExample.CoherentFan := TopologyByExample.CoherentFan.instFirstCountableTopology
theorem fact48 : FrechetUrysohnSpace TopologyByExample.CoherentFan :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CoherentFan)))
theorem fact49 : ¬(TopologyByExample.KCSquare TopologyByExample.CoherentFan) :=
  propLogic5 _ _ fact39 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.CoherentFan)))
theorem fact50 : ¬(LocallyCompactSpace TopologyByExample.CoherentFan) := TopologyByExample.CoherentFan.not_locallyCompactSpace
theorem fact51 : SequentialSpace TopologyByExample.CoherentFan :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CoherentFan)))
theorem fact52 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoherentFan) :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.CoherentFan)))
theorem fact53 : ¬(T2Space TopologyByExample.CoherentFan) :=
  propLogic5 _ _ fact39 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CoherentFan)))
theorem fact54 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact55 : SigmaCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact56 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact57 : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact58 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic38 _ _ _ fact55 fact57 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact59 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact60 : TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact61 : TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact62 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact63 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact64 : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact65 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem fact66 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic39 _ _ _ fact59 fact65 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact67 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact68 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact69 : TopologyByExample.KCSquare TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact70 : WeaklyLocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact71 : RegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic12 _ _ _ fact59 fact70 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact72 : LocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic12 _ _ _ fact71 fact70 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact73 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact74 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic35 _ _ _ fact54 fact73 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact75 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic7 _ _ _ fact74 fact66 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact76 : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact77 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact78 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact79 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact80 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic5 _ _ fact79 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact81 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.LongRay) :=
  propLogic38 _ _ _ fact78 fact80 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.LongRay)))
theorem fact82 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact83 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h116 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h115 : T2Space TopologyByExample.LongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact82 h116
    exact h115
theorem fact84 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact83 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact85 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact84 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact86 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact87 : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact86 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact88 : SequentialSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem fact89 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact88 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem fact90 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact91 : TopologyByExample.KCSquare TopologyByExample.LongRay :=
  propLogic6 _ _ fact83 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.LongRay)))
theorem fact92 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact93 : RegularSpace TopologyByExample.LongRay :=
  propLogic12 _ _ _ fact83 fact92 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact94 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic12 _ _ _ fact93 fact92 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact95 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LongRay) :=
  propLogic7 _ _ _ fact78 fact80 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.LongRay)))
theorem fact96 : T1Space TopologyByExample.LongRay :=
  propLogic6 _ _ fact83 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact97 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.LongRay)))
theorem fact98 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact99 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h142 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h141 : T2Space TopologyByExample.OmegaOne := propLogic3 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact98 h142
    exact h141
theorem fact100 : T1Space TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact101 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact102 : FrechetUrysohnSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact103 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_finiteRank
theorem fact104 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OmegaOne)))
theorem fact105 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic7 _ _ _ fact102 fact104 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact106 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.OmegaOne) :=
  propLogic38 _ _ _ fact100 fact105 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact107 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact108 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact109 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact108 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact110 : TopologyByExample.KCSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOne)))
theorem fact111 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact112 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic12 _ _ _ fact99 fact111 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact113 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic12 _ _ _ fact112 fact111 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact114 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic19 _ _ fact33 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact115 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact116 : ¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic38 _ _ _ fact114 fact115 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact117 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic10 _ _ _ _ _ _ _ _ _ _ fact31 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact118 : CompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic11 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ArensFort)))
theorem fact119 : TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic19 _ _ fact30 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem fact120 : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic6 _ _ fact119 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact121 : CountablyCompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact118 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact122 : ¬(Finite (OnePoint TopologyByExample.ArensFort)) :=
  propLogic18 _ _ fact27 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
theorem fact123 : ¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort)) :=
  propLogic60 _ _ fact29 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact124 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic60 _ _ fact28 («conditional_rule.one-point-compactification-frechet-urysohn-reflection» (X := (TopologyByExample.ArensFort)))
theorem fact125 : ¬(TopologyByExample.KCSquare (OnePoint TopologyByExample.ArensFort)) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact126 : ¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic61 _ _ _ _ _ _ _ _ _ _ fact35 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact127 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic19 _ _ fact36 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.ArensFort)))
theorem fact128 : ¬(SequentialSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic60 _ _ fact25 («conditional_rule.one-point-compactification-sequential-reflection» (X := (TopologyByExample.ArensFort)))
theorem fact129 : SeqCompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic35 _ _ _ fact118 fact127 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact130 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic7 _ _ _ fact129 fact122 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact131 : ¬(T2Space (OnePoint TopologyByExample.ArensFort)) :=
  propLogic62 _ _ _ fact34 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ArensFort)))
theorem fact132 : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic20 _ _ fact32 («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (TopologyByExample.ArensFort)))
theorem fact133 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact134 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact135 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact136 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact137 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact138 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact139 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact140 : TopologyByExample.CountablyTightSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact139 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact141 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact142 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact143 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact144 : FrechetUrysohnSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact143 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact145 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact146 : ¬(TopologyByExample.KCSquare TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact145 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact147 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact148 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact149 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact137 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact150 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact151 : SequentialSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact144 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact152 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic35 _ _ _ fact136 fact150 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact153 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.PosetTwoZeros) :=
  propLogic7 _ _ _ fact152 fact142 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact154 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic63 _ _ _ _ fact138 fact148 fact149 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact155 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact145 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact156 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact154 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact157 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact158 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact157 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact159 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact160 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact161 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact162 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact163 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic37 _ _ _ fact159 fact162 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact164 : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) :=
  propLogic53 _ _ _ fact163 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact165 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) :=
  propLogic44 _ _ _ fact79 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact166 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact158 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact167 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact166 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact168 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact167 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact169 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic42 _ _ _ fact89 fact168 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact170 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact159 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact171 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic42 _ _ _ fact90 fact170 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact172 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact158 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact173 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact174 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact175 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic52 _ _ _ _ _ fact159 fact172 fact173 fact174 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact176 : ¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) :=
  propLogic53 _ _ _ fact175 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact177 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic42 _ _ _ fact87 fact166 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact178 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact159 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact179 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic12 _ _ _ fact172 fact178 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact180 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic12 _ _ _ fact179 fact178 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact181 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic42 _ _ _ fact94 fact180 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact182 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic42 _ _ _ fact88 fact167 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact183 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
theorem fact184 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact185 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ _ fact166 fact184 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact186 : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space))) :=
  propLogic53 _ _ _ fact185 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact187 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact172 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact188 : T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FortTwoToC.Space)) :=
  propLogic42 _ _ _ fact96 fact187 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact189 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact134 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact190 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic65 _ _ _ fact79 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact191 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic66 _ _ _ fact89 fact140 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact192 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic66 _ _ _ fact90 fact141 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact193 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic66 _ _ _ fact87 fact144 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact194 : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact145 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact195 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact146 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact196 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic66 _ _ _ fact94 fact147 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact197 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic66 _ _ _ fact88 fact151 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact198 : ¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact154 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact199 : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact155 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact200 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact156 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared03
