/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessCore
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared00
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared01
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared02
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofinitePoint
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteLeftRayRat
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.EitherOr
import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Spaces.ErdosProfile
import TopologyByExample.Spaces.ErdosProperties
import TopologyByExample.Spaces.ErdosSigmaCompact
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.OrdinalSupportHomeo
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactOrbitExamples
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
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MADLabelled
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 04 for explicit study spaces.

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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
private noncomputable abbrev sp0 := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp1 := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))
private noncomputable abbrev sp2 := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp3 := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))
private noncomputable abbrev sp4 := ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp5 := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))
private noncomputable abbrev sp6 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))
private noncomputable abbrev sp7 := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))
private noncomputable abbrev sp8 := (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp9 := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))
private noncomputable abbrev sp10 := ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp12 := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp13 := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp14 := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp15 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp18 := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)
private noncomputable abbrev sp19 := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp22 := ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp23 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp25 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp26 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp27 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp29 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp30 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp31 := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp32 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp33 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp35 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp36 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp39 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp42 := (TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp43 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp44 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp45 := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp47 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp48 := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)
private noncomputable abbrev sp49 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp50 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp51 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)
private noncomputable abbrev sp54 := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp55 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp56 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp57 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp58 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp59 := TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp60 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp61 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp62 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp63 := TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)
private noncomputable abbrev sp64 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp65 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp66 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp67 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp68 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp69 := TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp70 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp71 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)
private noncomputable abbrev sp72 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp73 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp74 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)
private noncomputable abbrev sp75 := TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point
private noncomputable abbrev sp76 := (OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))
private noncomputable abbrev sp77 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp78 := (TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp79 := (TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp80 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp81 := TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp82 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp83 := (TopologyByExample.ErdosSpace) × (Prop)
private noncomputable abbrev sp84 := OnePoint (TopologyByExample.ErdosSpace)
private theorem fact0 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
private theorem fact1 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic10 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4 : TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : TopologyByExample.TDSpace (sp54) :=
  propLogic24 _ _ _ fact4 Shared02.fact1051 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(T1Space (sp54)) :=
  propLogic31 _ _ _ Shared02.fact1053 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic31 _ _ _ Shared02.fact1043 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(T2Space (sp54)) :=
  propLogic31 _ _ _ Shared02.fact1055 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic31 _ _ _ Shared02.fact1038 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic31 _ _ _ Shared02.fact1056 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic31 _ _ _ Shared02.fact1049 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
private theorem fact14 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
private theorem fact15 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic158 _ _ _ _ _ fact12 fact2 fact13 fact15 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact17 : ¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic19 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space) :=
  propLogic22 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact20 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic19 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic22 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact22 : ¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic19 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic19 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic10 _ _ fact12 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic23 _ _ _ fact2 fact25 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic23 _ _ _ fact26 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact29 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic24 _ _ _ fact28 Shared02.fact1035 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : CompactSpace (sp54) :=
  propLogic24 _ _ _ fact12 Shared02.fact1033 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : LocallyCompactSpace (sp54) :=
  propLogic24 _ _ _ fact27 Shared02.fact1044 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact33 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic10 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic159 _ _ _ _ fact33 fact2 fact13 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact35 : PrespectralSpace TopologyByExample.FortTwoToC.Space :=
  propLogic58 _ _ _ fact34 fact27 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : PrespectralSpace (sp54) :=
  propLogic24 _ _ _ fact35 Shared02.fact1034 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact37 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic31 _ _ _ Shared02.fact1032 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic10 _ _ fact13 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact39 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
private theorem fact40 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FortTwoToC.Space :=
  propLogic10 _ _ fact39 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.FortTwoToC.Space :=
  propLogic58 _ _ _ fact13 fact40 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact42 : TopologyByExample.CountableDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact41 (fun _ ↦ «conditional_rule.finite-cantor-bendixson-rank-implies-countable-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact43 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic160 _ _ _ _ fact38 fact42 fact15 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-noetherian-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact44 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic19 _ _ _ fact43 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact45 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic31 _ _ _ Shared02.fact1057 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact46 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact47 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact48 : ¬(Finite (sp54)) :=
  propLogic19 _ _ _ fact47 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact49 : ¬(Countable (sp54)) :=
  propLogic19 _ _ _ fact15 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(FirstCountableTopology (sp54)) :=
  propLogic19 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact51 : ¬(SecondCountableTopology (sp54)) :=
  propLogic19 _ _ _ fact46 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(BaireSpace (sp54)) :=
  propLogic31 _ _ _ Shared02.fact1030 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : T0Space (sp54) :=
  propLogic24 _ _ _ fact38 Shared02.fact1052 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact55 : T2Space TopologyByExample.ErdosSpace :=
  propLogic10 _ _ fact54 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact56 : T1Space TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact55 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact57 : TopologyByExample.TDSpace TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact56 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact58 : TopologyByExample.TDSpace (sp79) :=
  propLogic69 _ _ _ fact57 Shared03.fact759 («conditional_rule.sum-t-d» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact59 : T1Space (sp79) :=
  propLogic69 _ _ _ fact56 Shared03.fact747 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp79)) :=
  propLogic68 _ _ _ Shared03.fact752 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact61 : ¬(T2Space (sp79)) :=
  propLogic68 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact62 : TopologyByExample.DSpace TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact56 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact63 : TopologyByExample.DSpace (sp79) :=
  propLogic69 _ _ _ fact62 Shared03.fact748 («conditional_rule.sum-d-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact64 : TopologyByExample.KCSpace TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact55 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ErdosSpace)))
private theorem fact65 : TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace :=
  propLogic10 _ _ fact64 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact66 : TopologyByExample.WellFilteredSpace (sp79) :=
  propLogic69 _ _ _ fact65 Shared03.fact763 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact67 : TopologyByExample.SoberSpace TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact55 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact68 : TopologyByExample.SoberSpace (sp79) :=
  propLogic69 _ _ _ fact67 Shared03.fact758 («conditional_rule.sum-sober» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact69 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
private theorem fact70 : ¬(DiscreteTopology TopologyByExample.ErdosSpace) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact71 : ¬(AlexandrovDiscrete TopologyByExample.ErdosSpace) :=
  propLogic16 _ _ _ fact56 fact70 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
private theorem fact72 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic66 _ _ _ fact71 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact73 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace) :=
  propLogic22 _ _ _ fact57 fact71 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact74 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic66 _ _ _ fact73 («conditional_rule.sum-scott» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact75 : ¬(PrespectralSpace TopologyByExample.ErdosSpace) :=
  propLogic4 _ _ _ fact64 fact69 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact76 : ¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace) :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact77 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic66 _ _ _ fact76 («conditional_rule.sum-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact78 : SecondCountableTopology TopologyByExample.ErdosSpace := inferInstance
private theorem fact79 : LindelofSpace TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ErdosSpace)))
private theorem fact80 : ¬(SigmaCompactSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_sigmaCompactSpace
private theorem fact81 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic37 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact82 : ¬(LocallyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact83 : ¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace) :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact84 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic66 _ _ _ fact83 («conditional_rule.sum-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact85 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic17 _ _ _ fact67 fact82 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact86 : ¬(TopologyByExample.CoreCompactSpace (sp79)) :=
  propLogic66 _ _ _ fact85 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact87 : ¬(CompactSpace TopologyByExample.ErdosSpace) :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact88 : ¬(CompactSpace (sp79)) :=
  propLogic66 _ _ _ fact87 («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact89 : ¬(LocallyCompactSpace (sp79)) :=
  propLogic66 _ _ _ fact82 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact90 : ¬(PrespectralSpace (sp79)) :=
  propLogic66 _ _ _ fact75 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact91 : TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact64 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact92 : TopologyByExample.CoherentSpace (sp79) :=
  propLogic69 _ _ _ fact91 Shared03.fact733 («conditional_rule.sum-coherent» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact93 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact94 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic66 _ _ _ fact93 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact95 : ¬(ZeroDimensionalSpace (sp79)) :=
  propLogic66 _ _ _ fact69 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact96 : ¬(Finite TopologyByExample.ErdosSpace) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact97 : ¬(Finite (sp79)) :=
  propLogic66 _ _ _ fact96 («conditional_rule.sum-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact98 : ¬(Countable TopologyByExample.ErdosSpace) :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact99 : ¬(Countable (sp79)) :=
  propLogic66 _ _ _ fact98 («conditional_rule.sum-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact100 : ¬(FirstCountableTopology (sp79)) :=
  propLogic68 _ _ _ Shared03.fact721 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact101 : ¬(SecondCountableTopology (sp79)) :=
  propLogic68 _ _ _ Shared03.fact726 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact102 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ErdosSpace)) := TopologyByExample.ErdosSpace.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition103 : Nonempty TopologyByExample.ErdosSpace := by
  have h189 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h189
private theorem fact104 : ¬(BaireSpace TopologyByExample.ErdosSpace) :=
  have _h190 : Nonempty TopologyByExample.ErdosSpace := condition103
  propLogic1 _ _ fact102 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.ErdosSpace)))
private theorem fact105 : ¬(BaireSpace (sp79)) :=
  propLogic66 _ _ _ fact104 («conditional_rule.sum-baire» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact106 : T0Space TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact56 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact107 : T0Space (sp79) :=
  propLogic69 _ _ _ fact106 Shared03.fact761 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact108 : T1Space (sp84) :=
  propLogic2 _ _ fact56 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact109 : TopologyByExample.TDSpace (sp84) :=
  propLogic6 _ _ fact108 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp84)))
private theorem fact110 : TopologyByExample.TDSpace (sp76) :=
  propLogic69 _ _ _ Shared03.fact759 fact109 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact111 : T1Space (sp76) :=
  propLogic69 _ _ _ Shared03.fact747 fact108 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact112 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic66 _ _ _ Shared03.fact752 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact113 : ¬(T2Space (sp84)) :=
  propLogic119 _ _ _ fact81 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact114 : ¬(T2Space (sp76)) :=
  propLogic68 _ _ _ fact113 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact115 : TopologyByExample.DSpace (sp84) :=
  propLogic6 _ _ fact108 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp84)))
private theorem fact116 : TopologyByExample.DSpace (sp76) :=
  propLogic69 _ _ _ Shared03.fact748 fact115 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact117 : TopologyByExample.WellFilteredSpace (sp84) :=
  propLogic94 _ _ _ _ _ _ _ _ _ _ fact55 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact118 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic69 _ _ _ Shared03.fact763 fact117 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact119 : TopologyByExample.SoberSpace (sp84) :=
  propLogic118 _ _ _ _ _ _ _ _ _ _ fact55 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact120 : TopologyByExample.SoberSpace (sp76) :=
  propLogic69 _ _ _ Shared03.fact758 fact119 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact121 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact122 : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact121 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact123 : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic111 _ _ _ fact122 fact70 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
private theorem fact124 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact125 : ¬(LocallyPathConnectedSpace (sp84)) :=
  propLogic14 _ _ fact124 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact126 : ¬(AlexandrovDiscrete (sp84)) :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp84)))
private theorem fact127 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic68 _ _ _ fact126 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact128 : ¬(TopologyByExample.ScottTopologySpace (sp84)) :=
  propLogic22 _ _ _ fact109 fact126 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp84)))
private theorem fact129 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic68 _ _ _ fact128 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact130 : ¬(LocallyCompactSpace (sp84)) :=
  propLogic114 _ _ _ _ _ _ _ _ _ _ fact82 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact131 : ¬(TopologyByExample.CSpace (sp84)) :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp84)))
private theorem fact132 : ¬(TopologyByExample.BSpace (sp84)) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp84)))
private theorem fact133 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic68 _ _ _ fact132 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact134 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic68 _ _ _ fact131 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact135 : ¬(TopologyByExample.CoreCompactSpace (sp84)) :=
  propLogic116 _ _ _ _ fact85 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact136 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  propLogic68 _ _ _ fact135 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact137 : CompactSpace (sp84) :=
  propLogic5 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact138 : CompactSpace (sp76) :=
  propLogic69 _ _ _ Shared03.fact734 fact137 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact139 : ¬(LocallyCompactSpace (sp76)) :=
  propLogic68 _ _ _ fact130 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact140 : ¬(PrespectralSpace (sp84)) :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp84)))
private theorem fact141 : ¬(PrespectralSpace (sp76)) :=
  propLogic68 _ _ _ fact140 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact142 : TopologyByExample.CoherentSpace (sp84) :=
  propLogic91 _ _ _ _ _ _ _ _ _ _ fact55 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact143 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic69 _ _ _ Shared03.fact733 fact142 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact144 : ¬(TopologicalSpace.NoetherianSpace (sp84)) :=
  propLogic14 _ _ fact93 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ErdosSpace)))
private theorem fact145 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic68 _ _ _ fact144 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact146 : ¬(ZeroDimensionalSpace (sp84)) :=
  propLogic14 _ _ fact69 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact147 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic68 _ _ _ fact146 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact148 : ¬(Finite (sp84)) :=
  propLogic8 _ _ fact96 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact149 : ¬(Finite (sp76)) :=
  propLogic68 _ _ _ fact148 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact150 : ¬(Countable (sp84)) :=
  propLogic8 _ _ fact98 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact151 : ¬(Countable (sp76)) :=
  propLogic68 _ _ _ fact150 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact152 : FirstCountableTopology TopologyByExample.ErdosSpace :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact153 : TopologyByExample.KCSpace (sp84) :=
  propLogic117 _ _ _ _ _ _ _ _ _ _ fact55 fact152 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact154 : TopologyByExample.UniqueSequentialLimitsSpace (sp84) :=
  propLogic10 _ _ fact153 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp84)))
private theorem fact155 : ¬(FirstCountableTopology (sp84)) :=
  propLogic16 _ _ _ fact154 fact113 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp84)))
private theorem fact156 : ¬(FirstCountableTopology (sp76)) :=
  propLogic68 _ _ _ fact155 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact157 : ¬(SecondCountableTopology (sp84)) :=
  propLogic3 _ _ fact155 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp84)))
private theorem fact158 : ¬(SecondCountableTopology (sp76)) :=
  propLogic68 _ _ _ fact157 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact159 : ¬(BaireSpace (sp84)) :=
  propLogic113 _ _ _ _ _ _ _ _ _ _ fact104 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact160 : ¬(BaireSpace (sp76)) :=
  propLogic68 _ _ _ fact159 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact161 : T0Space (sp84) :=
  propLogic2 _ _ fact106 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact162 : T0Space (sp76) :=
  propLogic69 _ _ _ Shared03.fact761 fact161 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp84)))
private theorem fact163 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic31 _ _ _ Shared02.fact1245 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact164 : ¬(T1Space (sp38)) :=
  propLogic19 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact165 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic19 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact166 : ¬(T2Space (sp38)) :=
  propLogic19 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact167 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic31 _ _ _ Shared02.fact1236 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact168 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic31 _ _ _ Shared02.fact1249 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact169 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic31 _ _ _ Shared02.fact1244 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact170 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic31 _ _ _ Shared02.fact1224 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact171 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic31 _ _ _ Shared02.fact1242 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact172 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic31 _ _ _ Shared02.fact1227 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact173 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic31 _ _ _ Shared02.fact1229 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact174 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic24 _ _ _ Shared01.fact629 Shared02.fact1234 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact175 : CompactSpace (sp38) :=
  propLogic24 _ _ _ Shared01.fact620 Shared02.fact1232 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact176 : LocallyCompactSpace (sp38) :=
  propLogic24 _ _ _ Shared01.fact645 Shared02.fact1240 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact177 : PrespectralSpace (sp38) :=
  propLogic24 _ _ _ Shared01.fact624 Shared02.fact1233 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact178 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic24 _ _ _ Shared02.fact848 Shared02.fact1231 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact179 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic19 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact180 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic19 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact181 : ¬(Finite (sp38)) :=
  propLogic19 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact182 : ¬(Countable (sp38)) :=
  propLogic19 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact183 : ¬(FirstCountableTopology (sp38)) :=
  propLogic31 _ _ _ Shared02.fact1238 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact184 : ¬(SecondCountableTopology (sp38)) :=
  propLogic19 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact185 : ¬(BaireSpace (sp38)) :=
  propLogic31 _ _ _ Shared02.fact1228 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact186 : T0Space (sp38) :=
  propLogic24 _ _ _ Shared02.fact902 Shared02.fact1246 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact187 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact1216 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact188 : ¬(T1Space (sp50)) :=
  propLogic19 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact189 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic19 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact190 : ¬(T2Space (sp50)) :=
  propLogic19 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact191 : TopologyByExample.DSpace (sp50) :=
  propLogic24 _ _ _ Shared01.fact632 Shared02.fact1201 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact192 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact1221 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact193 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact1215 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact194 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic31 _ _ _ Shared02.fact1184 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact195 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact1212 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact196 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact1188 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact197 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact1192 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact198 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic24 _ _ _ Shared01.fact629 Shared02.fact1198 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact199 : CompactSpace (sp50) :=
  propLogic24 _ _ _ Shared01.fact620 Shared02.fact1196 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact200 : LocallyCompactSpace (sp50) :=
  propLogic24 _ _ _ Shared01.fact645 Shared02.fact1210 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact201 : PrespectralSpace (sp50) :=
  propLogic24 _ _ _ Shared01.fact624 Shared02.fact1197 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact202 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic24 _ _ _ Shared02.fact848 Shared02.fact1194 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact203 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic19 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact204 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic19 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact205 : ¬(Finite (sp50)) :=
  propLogic19 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact206 : ¬(Countable (sp50)) :=
  propLogic19 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact207 : ¬(FirstCountableTopology (sp50)) :=
  propLogic31 _ _ _ Shared02.fact1207 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact208 : ¬(SecondCountableTopology (sp50)) :=
  propLogic19 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact209 : ¬(BaireSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact1191 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact210 : T0Space (sp50) :=
  propLogic24 _ _ _ Shared02.fact902 Shared02.fact1217 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact211 : TopologyByExample.TDSpace (sp58) :=
  propLogic69 _ _ _ Shared01.fact662 Shared03.fact1726 («conditional_rule.sum-t-d» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact212 : ¬(T1Space (sp58)) :=
  propLogic66 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact213 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic68 _ _ _ Shared01.fact19 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact214 : ¬(T2Space (sp58)) :=
  propLogic68 _ _ _ Shared02.fact1527 («conditional_rule.sum-t2» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact215 : TopologyByExample.DSpace (sp58) :=
  propLogic69 _ _ _ Shared01.fact632 Shared03.fact1722 («conditional_rule.sum-d-space» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact216 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact1614 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact217 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact1615 («conditional_rule.sum-sober» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact218 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic68 _ _ _ Shared03.fact221 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact219 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact1607 («conditional_rule.sum-scott» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact220 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact228 («conditional_rule.sum-b-space» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact221 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact227 («conditional_rule.sum-c-space» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact222 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic69 _ _ _ Shared01.fact629 Shared03.fact254 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact223 : CompactSpace (sp58) :=
  propLogic69 _ _ _ Shared01.fact620 Shared03.fact244 («conditional_rule.sum-compact» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact224 : LocallyCompactSpace (sp58) :=
  propLogic69 _ _ _ Shared01.fact645 Shared03.fact253 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact225 : PrespectralSpace (sp58) :=
  propLogic69 _ _ _ Shared01.fact624 Shared03.fact252 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact226 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic69 _ _ _ Shared02.fact848 Shared01.fact6 («conditional_rule.sum-coherent» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact227 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic66 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact228 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic68 _ _ _ Shared01.fact28 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact229 : ¬(Finite (sp58)) :=
  propLogic68 _ _ _ Shared03.fact1801 («conditional_rule.sum-finite» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact230 : ¬(Countable (sp58)) :=
  propLogic66 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact231 : ¬(FirstCountableTopology (sp58)) :=
  propLogic68 _ _ _ Shared03.fact220 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact232 : ¬(SecondCountableTopology (sp58)) :=
  propLogic68 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact233 : ¬(BaireSpace (sp58)) :=
  propLogic68 _ _ _ Shared02.fact1525 («conditional_rule.sum-baire» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact234 : T0Space (sp58) :=
  propLogic69 _ _ _ Shared02.fact902 Shared03.fact305 («conditional_rule.sum-t0» (X := (sp80)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact235 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact236 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact237 : TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact238 : TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact239 : TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact240 : TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic10 _ _ fact238 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact241 : TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic6 _ _ fact235 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact242 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
private theorem fact243 : ¬(DiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact244 : ¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic16 _ _ _ fact236 fact243 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact245 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic22 _ _ _ fact237 fact244 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact246 : ¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic22 _ _ _ fact237 fact244 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact247 : ¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact246 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact248 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition249 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h474 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h474
private theorem fact250 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h475 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition249
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact251 : ¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic111 _ _ _ fact240 fact250 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact252 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic17 _ _ _ fact241 fact251 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact253 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic16 _ _ _ fact235 fact242 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact254 : ¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact251 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact255 : TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact256 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact253 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact257 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact258 : ¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact259 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
private theorem fact260 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact259 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact261 : ¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact262 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
private theorem fact263 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact262 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact264 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact263 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact265 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact266 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic6 _ _ fact236 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact267 : CompactSpace (sp72) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp82)))
private theorem fact268 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic66 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact269 : ¬(T2Space (sp43)) :=
  propLogic66 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact270 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact1297 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact271 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact1290 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact272 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic68 _ _ _ Shared03.fact1268 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact273 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact1288 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact274 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact1269 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact275 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact1273 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact276 : LocallyCompactSpace (sp43) :=
  propLogic69 _ _ _ Shared01.fact645 Shared03.fact1285 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact277 : ¬(PrespectralSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact1276 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact278 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact1274 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact279 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic66 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact280 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic66 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact281 : ¬(Finite (sp43)) :=
  propLogic66 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact282 : ¬(BaireSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact1270 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact283 : TopologyByExample.TDSpace (sp35) :=
  propLogic24 _ _ _ Shared01.fact662 Shared02.fact1051 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact284 : ¬(T1Space (sp35)) :=
  propLogic19 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact285 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact286 : ¬(T2Space (sp35)) :=
  propLogic19 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact287 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic31 _ _ _ Shared02.fact1038 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact288 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic31 _ _ _ Shared02.fact1056 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact289 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic31 _ _ _ Shared02.fact1049 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact290 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic31 _ _ _ Shared02.fact1028 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact291 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic31 _ _ _ Shared02.fact1047 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact292 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic31 _ _ _ Shared02.fact1029 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact293 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic31 _ _ _ Shared02.fact1031 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact294 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic24 _ _ _ Shared01.fact629 Shared02.fact1035 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact295 : CompactSpace (sp35) :=
  propLogic24 _ _ _ Shared01.fact620 Shared02.fact1033 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact296 : LocallyCompactSpace (sp35) :=
  propLogic24 _ _ _ Shared01.fact645 Shared02.fact1044 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact297 : PrespectralSpace (sp35) :=
  propLogic24 _ _ _ Shared01.fact624 Shared02.fact1034 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact298 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic31 _ _ _ Shared02.fact1032 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact299 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact300 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact301 : ¬(Finite (sp35)) :=
  propLogic19 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact302 : ¬(Countable (sp35)) :=
  propLogic19 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact303 : FirstCountableTopology (sp35) :=
  propLogic24 _ _ _ Shared02.fact865 Shared02.fact1041 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact304 : ¬(SecondCountableTopology (sp35)) :=
  propLogic19 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact305 : ¬(BaireSpace (sp35)) :=
  propLogic31 _ _ _ Shared02.fact1030 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact306 : T0Space (sp35) :=
  propLogic24 _ _ _ Shared02.fact902 Shared02.fact1052 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact307 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic68 _ _ _ Shared03.fact492 («conditional_rule.sum-t-d» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact308 : ¬(T1Space (sp19)) :=
  propLogic68 _ _ _ Shared03.fact1767 («conditional_rule.sum-t1» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact309 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic68 _ _ _ Shared01.fact1103 («conditional_rule.sum-kc-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact310 : ¬(T2Space (sp19)) :=
  propLogic68 _ _ _ Shared01.fact1111 («conditional_rule.sum-t2» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact311 : TopologyByExample.DSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact632 Shared03.fact115 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact312 : TopologyByExample.DSpace (sp19) :=
  propLogic69 _ _ _ fact311 Shared03.fact463 («conditional_rule.sum-d-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact313 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic68 _ _ _ Shared03.fact501 («conditional_rule.sum-well-filtered» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact314 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic68 _ _ _ Shared03.fact489 («conditional_rule.sum-sober» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact315 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic68 _ _ _ Shared03.fact426 («conditional_rule.sum-alexandrov» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact316 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic68 _ _ _ Shared03.fact483 («conditional_rule.sum-scott» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact317 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic68 _ _ _ Shared03.fact432 («conditional_rule.sum-b-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact318 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic68 _ _ _ Shared03.fact436 («conditional_rule.sum-c-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact319 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact629 Shared03.fact113 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact320 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic69 _ _ _ fact319 Shared03.fact451 («conditional_rule.sum-core-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact321 : CompactSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact620 Shared03.fact112 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact322 : CompactSpace (sp19) :=
  propLogic69 _ _ _ fact321 Shared03.fact443 («conditional_rule.sum-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact323 : LocallyCompactSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact645 Shared03.fact107 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact324 : LocallyCompactSpace (sp19) :=
  propLogic69 _ _ _ fact323 Shared01.fact1104 («conditional_rule.sum-locally-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact325 : PrespectralSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact624 Shared03.fact106 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact326 : PrespectralSpace (sp19) :=
  propLogic69 _ _ _ fact325 Shared01.fact1097 («conditional_rule.sum-compact-open-basis» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition327 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h624 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition328 : Nonempty (sp80) := by
  have h625 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition327
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h625
  have h623 : Nonempty (sp80) := inferInstance
  exact h623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition329 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h627 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h627
private theorem fact330 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h626 : Nonempty (sp80) := condition328
  have _h628 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic120 _ _ _ _ _ Shared03.fact111 («conditional_rule.product-coherent-transfers» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact331 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic66 _ _ _ fact330 («conditional_rule.sum-coherent» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact332 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h633 : Nonempty (sp80) := condition328
  have _h634 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact120 («conditional_rule.product-noetherian» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact333 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic66 _ _ _ fact332 («conditional_rule.sum-noetherian» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact334 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic68 _ _ _ Shared01.fact1113 («conditional_rule.sum-zero-dimensional» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact335 : ¬(Finite (sp19)) :=
  propLogic68 _ _ _ Shared03.fact466 («conditional_rule.sum-finite» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact336 : ¬(Countable (sp62)) :=
  have _h643 : Nonempty (sp80) := condition328
  have _h644 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact114 («conditional_rule.product-countable» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact337 : ¬(Countable (sp19)) :=
  propLogic66 _ _ _ fact336 («conditional_rule.sum-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact338 : FirstCountableTopology (sp62) :=
  propLogic58 _ _ _ Shared02.fact865 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact339 : FirstCountableTopology (sp19) :=
  propLogic69 _ _ _ fact338 Shared03.fact473 («conditional_rule.sum-first-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact340 : ¬(SecondCountableTopology (sp62)) :=
  have _h653 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic14 _ _ Shared02.fact889 («conditional_rule.product-second-countable-first-factor» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact341 : ¬(SecondCountableTopology (sp19)) :=
  propLogic66 _ _ _ fact340 («conditional_rule.sum-second-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact342 : ¬(BaireSpace (sp19)) :=
  propLogic68 _ _ _ Shared01.fact1092 («conditional_rule.sum-baire» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact343 : T0Space (sp62) :=
  propLogic58 _ _ _ Shared02.fact902 Shared03.fact123 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact344 : T0Space (sp19) :=
  propLogic69 _ _ _ fact343 Shared03.fact496 («conditional_rule.sum-t0» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact345 : TopologyByExample.TDSpace (sp44) :=
  propLogic24 _ _ _ Shared01.fact662 Shared02.fact1596 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact346 : ¬(T1Space (sp44)) :=
  propLogic19 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact347 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact348 : ¬(T2Space (sp44)) :=
  propLogic19 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact349 : TopologyByExample.DSpace (sp44) :=
  propLogic24 _ _ _ Shared01.fact632 Shared02.fact1587 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact350 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact773 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact351 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact762 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact352 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic31 _ _ _ Shared00.fact724 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact353 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact758 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact354 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact728 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact355 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact734 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact356 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic24 _ _ _ Shared01.fact629 Shared02.fact1580 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact357 : CompactSpace (sp44) :=
  propLogic24 _ _ _ Shared01.fact620 Shared02.fact1573 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact358 : LocallyCompactSpace (sp44) :=
  propLogic24 _ _ _ Shared01.fact645 Shared00.fact959 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact359 : PrespectralSpace (sp44) :=
  propLogic24 _ _ _ Shared01.fact624 Shared00.fact955 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact360 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact737 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact361 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact362 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact363 : ¬(Finite (sp44)) :=
  propLogic19 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact364 : ¬(Countable (sp44)) :=
  propLogic19 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact365 : FirstCountableTopology (sp44) :=
  propLogic24 _ _ _ Shared02.fact865 Shared02.fact1590 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact366 : ¬(SecondCountableTopology (sp44)) :=
  propLogic19 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact367 : ¬(BaireSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact732 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact368 : T0Space (sp44) :=
  propLogic24 _ _ _ Shared02.fact902 Shared02.fact1599 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact369 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic19 _ _ _ Shared03.fact807 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact370 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic68 _ _ _ fact369 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact371 : ¬(T1Space (sp15)) :=
  propLogic66 _ _ _ Shared03.fact1293 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact372 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic66 _ _ _ Shared03.fact1283 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact373 : ¬(T2Space (sp15)) :=
  propLogic66 _ _ _ Shared03.fact1295 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact374 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic66 _ _ _ Shared03.fact846 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact375 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic66 _ _ _ Shared03.fact876 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact376 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic66 _ _ _ Shared03.fact877 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact377 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic19 _ _ _ Shared03.fact808 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact378 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic68 _ _ _ fact377 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact379 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact867 Shared01.fact1185 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact380 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic69 _ _ _ Shared03.fact866 fact379 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic19 _ _ _ Shared03.fact813 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact382 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic68 _ _ _ fact381 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact383 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic19 _ _ _ Shared03.fact812 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact384 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic68 _ _ _ fact383 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact385 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic58 _ _ _ Shared01.fact629 Shared03.fact1122 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact386 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact837 fact385 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact387 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic69 _ _ _ Shared03.fact834 fact386 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact388 : CompactSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact1743 Shared01.fact1181 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact389 : CompactSpace (sp15) :=
  propLogic69 _ _ _ Shared03.fact1073 fact388 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact390 : LocallyCompactSpace (sp60) :=
  propLogic58 _ _ _ Shared01.fact645 Shared03.fact1108 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact391 : LocallyCompactSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact836 fact390 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact392 : LocallyCompactSpace (sp15) :=
  propLogic69 _ _ _ Shared03.fact833 fact391 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact393 : PrespectralSpace (sp60) :=
  propLogic58 _ _ _ Shared01.fact624 Shared03.fact1120 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact394 : PrespectralSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact835 fact393 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact395 : PrespectralSpace (sp15) :=
  propLogic69 _ _ _ Shared03.fact1075 fact394 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact396 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic31 _ _ _ Shared01.fact1180 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact397 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic68 _ _ _ fact396 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition398 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h772 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h772
private theorem fact399 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h771 : Nonempty (sp80) := condition328
  have _h773 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic66 _ _ _ Shared01.fact633 («conditional_rule.product-noetherian» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact400 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic31 _ _ _ fact399 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact401 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic68 _ _ _ fact400 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact402 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic66 _ _ _ Shared03.fact1299 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact403 : ¬(Finite (sp15)) :=
  propLogic66 _ _ _ Shared03.fact1280 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact404 : ¬(Countable (sp60)) :=
  have _h784 : Nonempty (sp80) := condition328
  have _h785 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic66 _ _ _ Shared01.fact631 («conditional_rule.product-countable» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact405 : ¬(Countable (sp25)) :=
  propLogic31 _ _ _ fact404 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact406 : ¬(Countable (sp15)) :=
  propLogic68 _ _ _ fact405 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact407 : FirstCountableTopology (sp25) :=
  propLogic24 _ _ _ Shared03.fact854 Shared01.fact1183 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact408 : FirstCountableTopology (sp15) :=
  propLogic69 _ _ _ Shared03.fact852 fact407 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact409 : ¬(SecondCountableTopology (sp25)) :=
  propLogic31 _ _ _ Shared01.fact1186 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact410 : ¬(SecondCountableTopology (sp15)) :=
  propLogic68 _ _ _ fact409 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact411 : ¬(BaireSpace (sp15)) :=
  propLogic66 _ _ _ Shared03.fact817 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact412 : T0Space (sp25) :=
  propLogic24 _ _ _ Shared03.fact806 Shared01.fact1188 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact413 : T0Space (sp15) :=
  propLogic69 _ _ _ Shared03.fact875 fact412 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp25)))
private theorem fact414 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic31 _ _ _ Shared00.fact1465 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact415 : ¬(T1Space (sp17)) :=
  propLogic19 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact416 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic19 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact417 : ¬(T2Space (sp17)) :=
  propLogic19 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact418 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic31 _ _ _ Shared00.fact1451 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact419 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic31 _ _ _ Shared00.fact1470 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact420 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic31 _ _ _ Shared00.fact1464 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact421 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic31 _ _ _ Shared00.fact1438 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact422 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic24 _ _ _ Shared02.fact879 Shared00.fact1461 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact423 : TopologyByExample.BSpace (sp17) :=
  propLogic24 _ _ _ Shared01.fact606 Shared00.fact1440 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact424 : TopologyByExample.CSpace (sp17) :=
  propLogic24 _ _ _ Shared01.fact616 Shared00.fact1443 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact425 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic24 _ _ _ Shared01.fact629 Shared00.fact1449 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact426 : CompactSpace (sp17) :=
  propLogic24 _ _ _ Shared01.fact620 Shared00.fact1446 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact427 : LocallyCompactSpace (sp17) :=
  propLogic24 _ _ _ Shared01.fact645 Shared00.fact1458 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact428 : PrespectralSpace (sp17) :=
  propLogic24 _ _ _ Shared01.fact624 Shared00.fact1448 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact429 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic31 _ _ _ Shared00.fact1445 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact430 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic19 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact431 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic19 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact432 : ¬(Finite (sp17)) :=
  propLogic19 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact433 : ¬(Countable (sp17)) :=
  propLogic19 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact434 : FirstCountableTopology (sp17) :=
  propLogic24 _ _ _ Shared02.fact865 Shared00.fact1453 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact435 : ¬(SecondCountableTopology (sp17)) :=
  propLogic19 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact436 : ¬(BaireSpace (sp17)) :=
  propLogic31 _ _ _ Shared00.fact1441 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact437 : T0Space (sp17) :=
  propLogic24 _ _ _ Shared02.fact902 Shared00.fact1466 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact438 : TopologyByExample.TDSpace (sp60) :=
  propLogic58 _ _ _ Shared01.fact662 Shared02.fact1101 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact439 : TopologyByExample.TDSpace (sp30) :=
  propLogic69 _ _ _ Shared03.fact1086 fact438 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact440 : ¬(T1Space (sp30)) :=
  propLogic66 _ _ _ Shared03.fact1293 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact441 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic66 _ _ _ Shared03.fact1283 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact442 : ¬(T2Space (sp30)) :=
  propLogic66 _ _ _ Shared03.fact1295 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact443 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic66 _ _ _ Shared03.fact846 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact444 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic66 _ _ _ Shared03.fact876 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact445 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic66 _ _ _ Shared03.fact877 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact446 : AlexandrovDiscrete (sp80) :=
  propLogic108 _ _ _ Shared03.fact580 Shared03.fact611 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact447 : AlexandrovDiscrete (sp60) :=
  propLogic58 _ _ _ fact446 Shared03.fact1107 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact448 : AlexandrovDiscrete (sp30) :=
  propLogic69 _ _ _ Shared03.fact832 fact447 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact449 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic69 _ _ _ Shared03.fact866 Shared01.fact1185 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact450 : TopologyByExample.BSpace (sp60) :=
  propLogic58 _ _ _ Shared01.fact606 Shared03.fact1109 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact451 : TopologyByExample.BSpace (sp30) :=
  propLogic69 _ _ _ Shared03.fact1534 fact450 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact452 : TopologyByExample.CSpace (sp60) :=
  propLogic58 _ _ _ Shared01.fact616 Shared03.fact1110 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact453 : TopologyByExample.CSpace (sp30) :=
  propLogic69 _ _ _ Shared03.fact1537 fact452 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact454 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic69 _ _ _ Shared03.fact834 fact385 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact455 : CompactSpace (sp30) :=
  propLogic69 _ _ _ Shared03.fact1073 Shared01.fact1181 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact456 : LocallyCompactSpace (sp30) :=
  propLogic69 _ _ _ Shared03.fact833 fact390 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact457 : PrespectralSpace (sp30) :=
  propLogic69 _ _ _ Shared03.fact1075 fact393 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact458 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic68 _ _ _ Shared01.fact1180 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact459 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic68 _ _ _ fact399 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact460 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic66 _ _ _ Shared03.fact1299 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact461 : ¬(Finite (sp30)) :=
  propLogic66 _ _ _ Shared03.fact1280 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact462 : ¬(Countable (sp30)) :=
  propLogic68 _ _ _ fact404 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact463 : FirstCountableTopology (sp30) :=
  propLogic69 _ _ _ Shared03.fact852 Shared01.fact1183 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact464 : ¬(SecondCountableTopology (sp30)) :=
  propLogic68 _ _ _ Shared01.fact1186 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact465 : ¬(BaireSpace (sp30)) :=
  propLogic66 _ _ _ Shared03.fact817 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact466 : T0Space (sp30) :=
  propLogic69 _ _ _ Shared03.fact875 Shared01.fact1188 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact467 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic68 _ _ _ Shared00.fact1574 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact468 : ¬(T1Space (sp33)) :=
  propLogic66 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact469 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic66 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact470 : ¬(T2Space (sp33)) :=
  propLogic66 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact471 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic68 _ _ _ Shared00.fact1555 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact472 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic68 _ _ _ Shared00.fact1558 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact473 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic68 _ _ _ Shared00.fact1561 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact474 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic69 _ _ _ Shared01.fact629 Shared00.fact1566 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact475 : ¬(CompactSpace (sp33)) :=
  propLogic68 _ _ _ Shared00.fact1564 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact476 : LocallyCompactSpace (sp33) :=
  propLogic69 _ _ _ Shared01.fact645 Shared00.fact1569 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact477 : ¬(PrespectralSpace (sp33)) :=
  propLogic68 _ _ _ Shared00.fact1565 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact478 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic66 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic66 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact480 : ¬(Finite (sp33)) :=
  propLogic66 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact481 : ¬(Countable (sp33)) :=
  propLogic66 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact482 : ¬(BaireSpace (sp33)) :=
  propLogic68 _ _ _ Shared00.fact1560 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact483 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic32 _ _ _ Shared02.fact1409 («conditional_rule.sum-t-d» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact484 : ¬(T1Space (sp66)) :=
  propLogic30 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact485 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic30 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact486 : ¬(T2Space (sp66)) :=
  propLogic30 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact487 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic32 _ _ _ Shared03.fact898 («conditional_rule.sum-d-space» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact488 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic32 _ _ _ Shared03.fact922 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact489 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic32 _ _ _ Shared03.fact923 («conditional_rule.sum-sober» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact490 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic32 _ _ _ Shared02.fact1398 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact491 : TopologyByExample.ScottTopologySpace (sp66) :=
  propLogic84 _ _ _ Shared02.fact879 Shared03.fact908 («conditional_rule.sum-scott» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact492 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic32 _ _ _ Shared02.fact1400 («conditional_rule.sum-b-space» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact493 : TopologyByExample.CSpace (sp66) :=
  propLogic84 _ _ _ Shared01.fact616 Shared02.fact1402 («conditional_rule.sum-c-space» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact494 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic84 _ _ _ Shared01.fact629 Shared02.fact1405 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact495 : ¬(CompactSpace (sp66)) :=
  propLogic32 _ _ _ Shared02.fact1403 («conditional_rule.sum-compact» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact496 : LocallyCompactSpace (sp66) :=
  propLogic84 _ _ _ Shared01.fact645 Shared02.fact1404 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact497 : ¬(PrespectralSpace (sp66)) :=
  propLogic32 _ _ _ Shared02.fact1399 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact498 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic84 _ _ _ Shared02.fact848 Shared02.fact849 («conditional_rule.sum-coherent» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact499 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic30 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact500 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic30 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact501 : ¬(Finite (sp66)) :=
  propLogic30 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact502 : ¬(Countable (sp66)) :=
  propLogic30 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact503 : FirstCountableTopology (sp66) :=
  propLogic84 _ _ _ Shared02.fact865 Shared03.fact902 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact504 : ¬(SecondCountableTopology (sp66)) :=
  propLogic30 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact505 : ¬(BaireSpace (sp66)) :=
  propLogic32 _ _ _ Shared02.fact1401 («conditional_rule.sum-baire» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact506 : T0Space (sp66) :=
  propLogic84 _ _ _ Shared02.fact902 Shared03.fact921 («conditional_rule.sum-t0» (X := (sp80)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact507 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic21 _ _ fact467 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition508 : Nonempty (sp33) := by
  have h993 : Nonempty (sp80) := condition328
  let : Nonempty (sp80) := h993
  have h992 : Nonempty (sp33) := inferInstance
  exact h992
private theorem fact509 : ¬(T1Space (sp16)) :=
  have _h994 : Nonempty (sp33) := condition508
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact510 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h997 : Nonempty (sp33) := condition508
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact511 : ¬(T2Space (sp16)) :=
  have _h1000 : Nonempty (sp33) := condition508
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact512 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic21 _ _ fact471 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact513 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic21 _ _ fact472 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact514 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic21 _ _ fact473 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact515 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic25 _ _ fact474 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact516 : LocallyCompactSpace (sp16) :=
  propLogic25 _ _ fact476 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact517 : ¬(PrespectralSpace (sp16)) :=
  propLogic21 _ _ fact477 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact518 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic21 _ _ fact478 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact519 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1017 : Nonempty (sp33) := condition508
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact520 : ¬(Finite (sp16)) :=
  propLogic21 _ _ fact480 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact521 : ¬(Countable (sp16)) :=
  propLogic21 _ _ fact481 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact522 : ¬(BaireSpace (sp16)) :=
  propLogic21 _ _ fact482 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact523 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic21 _ _ fact483 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition524 : Nonempty (sp66) := by
  have h1029 : Nonempty (sp80) := condition328
  let : Nonempty (sp80) := h1029
  have h1028 : Nonempty (sp66) := inferInstance
  exact h1028
private theorem fact525 : ¬(T1Space (sp41)) :=
  have _h1030 : Nonempty (sp66) := condition524
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact526 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h1033 : Nonempty (sp66) := condition524
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact527 : ¬(T2Space (sp41)) :=
  have _h1036 : Nonempty (sp66) := condition524
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact528 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic21 _ _ fact487 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact529 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic21 _ _ fact488 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact530 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic21 _ _ fact489 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact531 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic21 _ _ fact490 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact532 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic25 _ _ fact491 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact533 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic21 _ _ fact492 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact534 : TopologyByExample.CSpace (sp41) :=
  propLogic25 _ _ fact493 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact535 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic25 _ _ fact494 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact536 : CompactSpace (sp41) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact537 : LocallyCompactSpace (sp41) :=
  propLogic25 _ _ fact496 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact538 : ¬(PrespectralSpace (sp41)) :=
  propLogic21 _ _ fact497 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact539 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic25 _ _ fact498 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact540 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic21 _ _ fact499 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact541 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h1065 : Nonempty (sp66) := condition524
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact542 : ¬(Finite (sp41)) :=
  propLogic21 _ _ fact501 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact543 : ¬(Countable (sp41)) :=
  propLogic21 _ _ fact502 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact544 : FirstCountableTopology (sp41) :=
  propLogic25 _ _ fact503 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact545 : ¬(SecondCountableTopology (sp41)) :=
  propLogic21 _ _ fact504 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact546 : ¬(BaireSpace (sp41)) :=
  propLogic21 _ _ fact505 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact547 : T0Space (sp41) :=
  propLogic25 _ _ fact506 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact548 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact492 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : ¬(T1Space (sp47)) :=
  propLogic19 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact550 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic19 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact551 : ¬(T2Space (sp47)) :=
  propLogic19 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact552 : TopologyByExample.DSpace (sp47) :=
  propLogic24 _ _ _ Shared01.fact632 Shared03.fact463 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact553 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact501 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact554 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact489 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact555 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic31 _ _ _ Shared03.fact426 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact556 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact483 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact557 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact432 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact558 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact436 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact559 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic24 _ _ _ Shared01.fact629 Shared03.fact451 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact560 : CompactSpace (sp47) :=
  propLogic24 _ _ _ Shared01.fact620 Shared03.fact443 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact561 : LocallyCompactSpace (sp47) :=
  propLogic24 _ _ _ Shared01.fact645 Shared01.fact1104 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact562 : PrespectralSpace (sp47) :=
  propLogic24 _ _ _ Shared01.fact624 Shared01.fact1097 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact563 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic24 _ _ _ Shared02.fact848 Shared01.fact1095 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact564 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic19 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact565 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic19 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact566 : ¬(Finite (sp47)) :=
  propLogic19 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact567 : ¬(Countable (sp47)) :=
  propLogic19 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact568 : FirstCountableTopology (sp47) :=
  propLogic24 _ _ _ Shared02.fact865 Shared03.fact473 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact569 : ¬(SecondCountableTopology (sp47)) :=
  propLogic19 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : ¬(BaireSpace (sp47)) :=
  propLogic31 _ _ _ Shared01.fact1092 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact571 : T0Space (sp47) :=
  propLogic24 _ _ _ Shared02.fact902 Shared03.fact496 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : TopologyByExample.TDSpace (sp73) :=
  propLogic69 _ _ _ Shared01.fact662 Shared03.fact1085 («conditional_rule.sum-t-d» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact573 : ¬(T1Space (sp73)) :=
  propLogic66 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact574 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic68 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact575 : ¬(T2Space (sp73)) :=
  propLogic68 _ _ _ Shared03.fact15 («conditional_rule.sum-t2» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact576 : TopologyByExample.DSpace (sp73) :=
  propLogic69 _ _ _ Shared01.fact632 Shared03.fact429 («conditional_rule.sum-d-space» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact577 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic68 _ _ _ Shared03.fact7 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact578 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic68 _ _ _ Shared03.fact8 («conditional_rule.sum-sober» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact579 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic68 _ _ _ Shared03.fact425 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact580 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic68 _ _ _ Shared03.fact482 («conditional_rule.sum-scott» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact581 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic68 _ _ _ Shared03.fact431 («conditional_rule.sum-b-space» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact582 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic68 _ _ _ Shared03.fact430 («conditional_rule.sum-c-space» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact583 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic69 _ _ _ Shared01.fact629 Shared03.fact30 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact584 : CompactSpace (sp73) :=
  propLogic69 _ _ _ Shared01.fact620 Shared03.fact18 («conditional_rule.sum-compact» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact585 : LocallyCompactSpace (sp73) :=
  propLogic69 _ _ _ Shared01.fact645 Shared03.fact29 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact586 : PrespectralSpace (sp73) :=
  propLogic69 _ _ _ Shared01.fact624 Shared03.fact21 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact587 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic69 _ _ _ Shared02.fact848 Shared01.fact457 («conditional_rule.sum-coherent» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact588 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic66 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact589 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic68 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact590 : ¬(Finite (sp73)) :=
  propLogic68 _ _ _ Shared03.fact35 («conditional_rule.sum-finite» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact591 : ¬(Countable (sp73)) :=
  propLogic66 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact592 : FirstCountableTopology (sp73) :=
  propLogic69 _ _ _ Shared02.fact865 Shared03.fact14 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact593 : ¬(SecondCountableTopology (sp73)) :=
  propLogic66 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact594 : ¬(BaireSpace (sp73)) :=
  propLogic68 _ _ _ Shared03.fact1068 («conditional_rule.sum-baire» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact595 : T0Space (sp73) :=
  propLogic69 _ _ _ Shared02.fact902 Shared03.fact45 («conditional_rule.sum-t0» (X := (sp80)) (Y := (CofiniteTopology ℕ)))
private theorem fact596 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic31 _ _ _ Shared03.fact881 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact597 : ¬(T1Space (sp34)) :=
  propLogic19 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact598 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic19 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact599 : ¬(T2Space (sp34)) :=
  propLogic19 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact600 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic31 _ _ _ Shared03.fact847 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact601 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic31 _ _ _ Shared03.fact889 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact602 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic31 _ _ _ Shared03.fact878 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact603 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic31 _ _ _ Shared03.fact809 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact604 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic24 _ _ _ Shared02.fact879 Shared03.fact868 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact605 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic31 _ _ _ Shared03.fact814 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact606 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic31 _ _ _ Shared03.fact821 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact607 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic24 _ _ _ Shared01.fact629 Shared03.fact838 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact608 : CompactSpace (sp34) :=
  propLogic24 _ _ _ Shared01.fact620 Shared02.fact1935 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact609 : LocallyCompactSpace (sp34) :=
  propLogic24 _ _ _ Shared01.fact645 Shared03.fact861 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact610 : PrespectralSpace (sp34) :=
  propLogic24 _ _ _ Shared01.fact624 Shared00.fact1476 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact611 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic24 _ _ _ Shared02.fact848 Shared03.fact828 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact612 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic19 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact613 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic19 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact614 : ¬(Finite (sp34)) :=
  propLogic19 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact615 : ¬(Countable (sp34)) :=
  propLogic19 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact616 : FirstCountableTopology (sp34) :=
  propLogic24 _ _ _ Shared02.fact865 Shared03.fact855 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact617 : ¬(SecondCountableTopology (sp34)) :=
  propLogic19 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact618 : ¬(BaireSpace (sp34)) :=
  propLogic31 _ _ _ Shared03.fact818 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact619 : T0Space (sp34) :=
  propLogic24 _ _ _ Shared02.fact902 Shared03.fact884 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact620 : TopologyByExample.TDSpace (sp27) :=
  propLogic24 _ _ _ Shared01.fact662 Shared01.fact1018 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact621 : ¬(T1Space (sp27)) :=
  propLogic19 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact622 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic19 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact623 : ¬(T2Space (sp27)) :=
  propLogic19 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact624 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic31 _ _ _ Shared01.fact1010 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact625 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic31 _ _ _ Shared01.fact1022 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact626 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic31 _ _ _ Shared01.fact1017 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact627 : AlexandrovDiscrete (sp27) :=
  propLogic24 _ _ _ fact446 Shared01.fact996 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact628 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic31 _ _ _ Shared01.fact1015 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact629 : TopologyByExample.BSpace (sp27) :=
  propLogic24 _ _ _ Shared01.fact606 Shared01.fact998 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact630 : TopologyByExample.CSpace (sp27) :=
  propLogic24 _ _ _ Shared01.fact616 Shared01.fact1003 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact631 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic24 _ _ _ Shared01.fact629 Shared01.fact1008 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact632 : CompactSpace (sp27) :=
  propLogic24 _ _ _ Shared01.fact620 Shared01.fact1006 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact633 : LocallyCompactSpace (sp27) :=
  propLogic24 _ _ _ Shared01.fact645 Shared01.fact1014 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact634 : PrespectralSpace (sp27) :=
  propLogic24 _ _ _ Shared01.fact624 Shared01.fact1007 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact635 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic24 _ _ _ Shared02.fact848 Shared01.fact1005 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact636 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic19 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact637 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic19 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact638 : ¬(Finite (sp27)) :=
  propLogic19 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact639 : ¬(Countable (sp27)) :=
  propLogic19 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact640 : FirstCountableTopology (sp27) :=
  propLogic24 _ _ _ Shared02.fact865 Shared01.fact1012 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact641 : ¬(SecondCountableTopology (sp27)) :=
  propLogic19 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact642 : ¬(BaireSpace (sp27)) :=
  propLogic31 _ _ _ Shared01.fact1001 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact643 : T0Space (sp27) :=
  propLogic24 _ _ _ Shared02.fact902 Shared01.fact1019 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact644 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic31 _ _ _ Shared03.fact1555 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact645 : ¬(T1Space (sp36)) :=
  propLogic19 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact646 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic19 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact647 : ¬(T2Space (sp36)) :=
  propLogic19 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact648 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic31 _ _ _ Shared03.fact1545 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact649 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic31 _ _ _ Shared03.fact1561 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact650 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic31 _ _ _ Shared03.fact1554 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact651 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic31 _ _ _ Shared03.fact1533 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact652 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic24 _ _ _ Shared02.fact879 Shared03.fact1552 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact653 : TopologyByExample.BSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact606 Shared03.fact1535 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact654 : TopologyByExample.CSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact616 Shared03.fact1538 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact655 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact629 Shared03.fact1543 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact656 : CompactSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact620 Shared03.fact1540 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact657 : LocallyCompactSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact645 Shared03.fact1550 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact658 : PrespectralSpace (sp36) :=
  propLogic24 _ _ _ Shared01.fact624 Shared03.fact1542 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact659 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic24 _ _ _ Shared02.fact848 Shared03.fact1539 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic19 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact661 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic19 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact662 : ¬(Finite (sp36)) :=
  propLogic19 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact663 : ¬(Countable (sp36)) :=
  propLogic19 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact664 : FirstCountableTopology (sp36) :=
  propLogic24 _ _ _ Shared02.fact865 Shared03.fact1546 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact665 : ¬(SecondCountableTopology (sp36)) :=
  propLogic19 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact666 : ¬(BaireSpace (sp36)) :=
  propLogic31 _ _ _ Shared03.fact1536 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact667 : T0Space (sp36) :=
  propLogic24 _ _ _ Shared02.fact902 Shared03.fact1556 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact668 : TopologyByExample.TDSpace (sp67) :=
  propLogic69 _ _ _ Shared01.fact662 Shared03.fact1086 («conditional_rule.sum-t-d» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact669 : ¬(T1Space (sp67)) :=
  propLogic66 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact670 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic66 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact671 : ¬(T2Space (sp67)) :=
  propLogic66 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact672 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic68 _ _ _ Shared03.fact846 («conditional_rule.sum-d-space» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact673 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic68 _ _ _ Shared03.fact876 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact674 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic68 _ _ _ Shared03.fact877 («conditional_rule.sum-sober» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact675 : AlexandrovDiscrete (sp67) :=
  propLogic69 _ _ _ fact446 Shared03.fact832 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact676 : TopologyByExample.ScottTopologySpace (sp67) :=
  propLogic69 _ _ _ Shared02.fact879 Shared03.fact866 («conditional_rule.sum-scott» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact677 : TopologyByExample.BSpace (sp67) :=
  propLogic69 _ _ _ Shared01.fact606 Shared03.fact1534 («conditional_rule.sum-b-space» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact678 : TopologyByExample.CSpace (sp67) :=
  propLogic69 _ _ _ Shared01.fact616 Shared03.fact1537 («conditional_rule.sum-c-space» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact679 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic69 _ _ _ Shared01.fact629 Shared03.fact834 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact680 : CompactSpace (sp67) :=
  propLogic69 _ _ _ Shared01.fact620 Shared03.fact1073 («conditional_rule.sum-compact» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact681 : LocallyCompactSpace (sp67) :=
  propLogic69 _ _ _ Shared01.fact645 Shared03.fact833 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact682 : PrespectralSpace (sp67) :=
  propLogic69 _ _ _ Shared01.fact624 Shared03.fact1075 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact683 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic69 _ _ _ Shared02.fact848 Shared03.fact825 («conditional_rule.sum-coherent» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact684 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic66 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact685 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic66 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact686 : ¬(Finite (sp67)) :=
  propLogic66 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact687 : ¬(Countable (sp67)) :=
  propLogic66 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact688 : FirstCountableTopology (sp67) :=
  propLogic69 _ _ _ Shared02.fact865 Shared03.fact852 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact689 : ¬(SecondCountableTopology (sp67)) :=
  propLogic66 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact690 : ¬(BaireSpace (sp67)) :=
  propLogic68 _ _ _ Shared03.fact817 («conditional_rule.sum-baire» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact691 : T0Space (sp67) :=
  propLogic69 _ _ _ Shared02.fact902 Shared03.fact875 («conditional_rule.sum-t0» (X := (sp80)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact692 : TopologyByExample.TDSpace (sp78) :=
  propLogic23 _ _ _ fact57 Shared02.fact1101 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact693 : ¬(T1Space (sp78)) :=
  have _h1370 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1371 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic32 _ _ _ Shared02.fact1343 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact694 : ¬(TopologyByExample.KCSpace (sp78)) :=
  have _h1374 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1375 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic74 _ _ _ Shared00.fact658 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact695 : ¬(T2Space (sp78)) :=
  have _h1378 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1379 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic32 _ _ _ Shared00.fact666 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact696 : TopologyByExample.DSpace (sp78) :=
  propLogic23 _ _ _ fact62 Shared03.fact1111 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact697 : TopologyByExample.WellFilteredSpace (sp78) :=
  propLogic23 _ _ _ fact65 Shared03.fact1113 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact698 : TopologyByExample.SoberSpace (sp78) :=
  propLogic23 _ _ _ fact67 Shared03.fact1112 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact699 : ¬(AlexandrovDiscrete (sp78)) :=
  have _h1388 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1389 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic30 _ _ _ fact71 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact700 : ¬(TopologyByExample.ScottTopologySpace (sp78)) :=
  have _h1392 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1393 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic33 _ _ _ _ _ fact73 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact701 : ¬(TopologyByExample.BSpace (sp78)) :=
  have _h1396 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1397 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic30 _ _ _ fact76 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact702 : ¬(TopologyByExample.CSpace (sp78)) :=
  have _h1400 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1401 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic30 _ _ _ fact83 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact703 : ¬(TopologyByExample.CoreCompactSpace (sp78)) :=
  have _h1404 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1405 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic30 _ _ _ fact85 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact704 : ¬(CompactSpace (sp78)) :=
  have _h1408 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1409 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic30 _ _ _ fact87 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact705 : ¬(LocallyCompactSpace (sp78)) :=
  have _h1412 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1413 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic72 _ _ _ fact82 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact706 : ¬(PrespectralSpace (sp78)) :=
  have _h1416 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1417 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic30 _ _ _ fact75 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact707 : ¬(TopologyByExample.CoherentSpace (sp78)) :=
  have _h1420 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1421 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic64 _ _ _ _ _ Shared03.fact1117 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact708 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  have _h1424 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1425 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic30 _ _ _ fact93 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact709 : ¬(ZeroDimensionalSpace (sp78)) :=
  have _h1428 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1429 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic30 _ _ _ fact69 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact710 : ¬(Finite (sp78)) :=
  have _h1432 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1433 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic30 _ _ _ fact96 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact711 : ¬(Countable (sp78)) :=
  have _h1436 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1437 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic30 _ _ _ fact98 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact712 : FirstCountableTopology (sp78) :=
  propLogic23 _ _ _ fact152 Shared03.fact1128 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact713 : SecondCountableTopology (sp78) :=
  propLogic23 _ _ _ fact78 Shared03.fact1135 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact714 : ¬(BaireSpace (sp78)) :=
  have _h1444 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1445 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic63 _ _ _ _ _ _ _ fact104 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact715 : T0Space (sp78) :=
  propLogic23 _ _ _ fact106 Shared03.fact1138 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact716 : TopologyByExample.TDSpace (sp83) :=
  propLogic58 _ _ _ fact57 Shared01.fact1353 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition717 : Nonempty Prop := by
  have h1453 : Nonempty Prop := inferInstance
  exact h1453
private theorem fact718 : ¬(T1Space (sp83)) :=
  have _h1452 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1454 : Nonempty Prop := condition717
  propLogic68 _ _ _ Shared01.fact1350 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact719 : ¬(TopologyByExample.KCSpace (sp83)) :=
  have _h1457 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1458 : Nonempty Prop := condition717
  propLogic80 _ _ _ Shared01.fact1352 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact720 : ¬(T2Space (sp83)) :=
  have _h1461 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1462 : Nonempty Prop := condition717
  propLogic68 _ _ _ Shared01.fact1354 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact721 : TopologyByExample.DSpace (sp83) :=
  propLogic58 _ _ _ fact62 Shared01.fact1347 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact722 : TopologyByExample.WellFilteredSpace (sp83) :=
  propLogic58 _ _ _ fact65 Shared01.fact1346 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact723 : TopologyByExample.SoberSpace (sp83) :=
  propLogic58 _ _ _ fact67 Shared01.fact1345 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact724 : ¬(AlexandrovDiscrete (sp83)) :=
  have _h1471 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1472 : Nonempty Prop := condition717
  propLogic66 _ _ _ fact71 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact725 : ¬(TopologyByExample.ScottTopologySpace (sp83)) :=
  have _h1475 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1476 : Nonempty Prop := condition717
  propLogic99 _ _ _ _ _ fact73 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact726 : ¬(TopologyByExample.BSpace (sp83)) :=
  have _h1479 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1480 : Nonempty Prop := condition717
  propLogic66 _ _ _ fact76 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact727 : ¬(TopologyByExample.CSpace (sp83)) :=
  have _h1483 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1484 : Nonempty Prop := condition717
  propLogic66 _ _ _ fact83 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact728 : ¬(TopologyByExample.CoreCompactSpace (sp83)) :=
  have _h1487 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1488 : Nonempty Prop := condition717
  propLogic66 _ _ _ fact85 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact729 : ¬(CompactSpace (sp83)) :=
  have _h1491 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1492 : Nonempty Prop := condition717
  propLogic66 _ _ _ fact87 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact730 : ¬(LocallyCompactSpace (sp83)) :=
  have _h1495 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1496 : Nonempty Prop := condition717
  propLogic140 _ _ _ fact82 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact731 : ¬(PrespectralSpace (sp83)) :=
  have _h1499 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1500 : Nonempty Prop := condition717
  propLogic66 _ _ _ fact75 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact732 : TopologyByExample.CoherentSpace (sp83) :=
  have _h1503 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1504 : Nonempty Prop := condition717
  propLogic161 _ _ _ _ _ fact91 Shared01.fact1338 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact733 : ¬(TopologicalSpace.NoetherianSpace (sp83)) :=
  have _h1507 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1508 : Nonempty Prop := condition717
  propLogic66 _ _ _ fact93 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact734 : ¬(ZeroDimensionalSpace (sp83)) :=
  have _h1511 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1512 : Nonempty Prop := condition717
  propLogic66 _ _ _ fact69 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact735 : ¬(Finite (sp83)) :=
  have _h1515 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1516 : Nonempty Prop := condition717
  propLogic66 _ _ _ fact96 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact736 : ¬(Countable (sp83)) :=
  have _h1519 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1520 : Nonempty Prop := condition717
  propLogic66 _ _ _ fact98 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact737 : FirstCountableTopology (sp83) :=
  propLogic58 _ _ _ fact152 Shared01.fact1349 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact738 : SecondCountableTopology (sp83) :=
  propLogic58 _ _ _ fact78 Shared01.fact1348 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact739 : ¬(BaireSpace (sp83)) :=
  have _h1527 : Nonempty TopologyByExample.ErdosSpace := condition103
  have _h1528 : Nonempty Prop := condition717
  propLogic122 _ _ _ _ _ _ _ fact104 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact740 : T0Space (sp83) :=
  propLogic58 _ _ _ fact106 Shared01.fact1344 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact741 : TopologyByExample.TDSpace (sp81) :=
  propLogic25 _ _ fact57 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact742 : ¬(T1Space (sp81)) :=
  have _h1535 : Nonempty TopologyByExample.ErdosSpace := condition103
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact743 : ¬(TopologyByExample.KCSpace (sp81)) :=
  have _h1538 : Nonempty TopologyByExample.ErdosSpace := condition103
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact744 : ¬(T2Space (sp81)) :=
  have _h1541 : Nonempty TopologyByExample.ErdosSpace := condition103
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact745 : TopologyByExample.DSpace (sp81) :=
  propLogic25 _ _ fact62 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact746 : TopologyByExample.WellFilteredSpace (sp81) :=
  propLogic25 _ _ fact65 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact747 : TopologyByExample.SoberSpace (sp81) :=
  propLogic25 _ _ fact67 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact748 : ¬(AlexandrovDiscrete (sp81)) :=
  propLogic21 _ _ fact71 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact749 : ¬(TopologyByExample.ScottTopologySpace (sp81)) :=
  propLogic21 _ _ fact73 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ErdosSpace)))
private theorem fact750 : ¬(TopologyByExample.BSpace (sp81)) :=
  propLogic21 _ _ fact76 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact751 : ¬(TopologyByExample.CSpace (sp81)) :=
  propLogic21 _ _ fact83 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact752 : ¬(TopologyByExample.CoreCompactSpace (sp81)) :=
  propLogic21 _ _ fact85 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact753 : CompactSpace (sp81) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact754 : ¬(LocallyCompactSpace (sp81)) :=
  propLogic21 _ _ fact82 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact755 : ¬(PrespectralSpace (sp81)) :=
  propLogic21 _ _ fact75 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact756 : TopologyByExample.CoherentSpace (sp81) :=
  propLogic25 _ _ fact91 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact757 : ¬(TopologicalSpace.NoetherianSpace (sp81)) :=
  propLogic21 _ _ fact93 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ErdosSpace)))
private theorem fact758 : ¬(ZeroDimensionalSpace (sp81)) :=
  have _h1570 : Nonempty TopologyByExample.ErdosSpace := condition103
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact759 : ¬(Finite (sp81)) :=
  propLogic21 _ _ fact96 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact760 : ¬(Countable (sp81)) :=
  propLogic21 _ _ fact98 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact761 : FirstCountableTopology (sp81) :=
  propLogic25 _ _ fact152 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact762 : SecondCountableTopology (sp81) :=
  propLogic25 _ _ fact78 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact763 : ¬(BaireSpace (sp81)) :=
  propLogic21 _ _ fact104 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ErdosSpace)))
private theorem fact764 : T0Space (sp81) :=
  propLogic25 _ _ fact106 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact765 : TopologyByExample.TDSpace (sp42) :=
  propLogic24 _ _ _ fact4 Shared03.fact1011 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact766 : ¬(T1Space (sp42)) :=
  propLogic31 _ _ _ Shared03.fact1014 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact767 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic31 _ _ _ Shared03.fact999 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact768 : ¬(T2Space (sp42)) :=
  propLogic31 _ _ _ Shared03.fact1015 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact769 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic31 _ _ _ Shared03.fact995 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact770 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic31 _ _ _ Shared03.fact1016 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact771 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic31 _ _ _ Shared03.fact1009 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact772 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic19 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact773 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic19 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact774 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic19 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact775 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic19 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact776 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic24 _ _ _ fact28 Shared03.fact992 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact777 : CompactSpace (sp42) :=
  propLogic24 _ _ _ fact12 Shared03.fact985 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact778 : LocallyCompactSpace (sp42) :=
  propLogic24 _ _ _ fact27 Shared03.fact1000 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact779 : PrespectralSpace (sp42) :=
  propLogic24 _ _ _ fact35 Shared03.fact988 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact780 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic31 _ _ _ Shared03.fact983 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact781 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic19 _ _ _ fact43 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact782 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic31 _ _ _ Shared03.fact1017 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact783 : ¬(Finite (sp42)) :=
  propLogic19 _ _ _ fact47 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact784 : ¬(Countable (sp42)) :=
  propLogic19 _ _ _ fact15 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact785 : ¬(FirstCountableTopology (sp42)) :=
  propLogic19 _ _ _ fact16 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact786 : ¬(SecondCountableTopology (sp42)) :=
  propLogic19 _ _ _ fact46 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact787 : BaireSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact788 : BaireSpace (sp42) :=
  propLogic24 _ _ _ fact787 Shared03.fact981 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact789 : T0Space (sp42) :=
  propLogic24 _ _ _ fact38 Shared03.fact1012 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact790 : TopologyByExample.TDSpace (sp77) :=
  propLogic58 _ _ _ fact4 Shared03.fact122 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact791 : T1Space (sp77) :=
  propLogic58 _ _ _ fact3 Shared03.fact100 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition792 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h1639 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h1639
private theorem fact793 : ¬(TopologyByExample.KCSpace (sp77)) :=
  have _h1640 : Nonempty TopologyByExample.FortTwoToC.Space := condition792
  have _h1641 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic80 _ _ _ Shared03.fact119 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact794 : ¬(T2Space (sp77)) :=
  have _h1644 : Nonempty TopologyByExample.FortTwoToC.Space := condition792
  have _h1645 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact124 («conditional_rule.product-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact795 : TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact796 : TopologyByExample.DSpace (sp77) :=
  propLogic58 _ _ _ fact795 Shared03.fact115 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact797 : TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space :=
  propLogic71 _ _ _ fact13 fact38 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact798 : TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space :=
  propLogic10 _ _ fact797 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact799 : TopologyByExample.WellFilteredSpace (sp77) :=
  propLogic58 _ _ _ fact798 Shared03.fact109 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact800 : TopologyByExample.SoberSpace (sp77) :=
  propLogic58 _ _ _ fact797 Shared03.fact108 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact801 : ¬(AlexandrovDiscrete (sp77)) :=
  have _h1660 : Nonempty TopologyByExample.FortTwoToC.Space := condition792
  have _h1661 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact103 («conditional_rule.product-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact802 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  have _h1664 : Nonempty TopologyByExample.FortTwoToC.Space := condition792
  have _h1665 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic83 _ _ _ _ _ Shared03.fact121 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact803 : ¬(TopologyByExample.BSpace (sp77)) :=
  have _h1668 : Nonempty TopologyByExample.FortTwoToC.Space := condition792
  have _h1669 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact105 («conditional_rule.product-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact804 : ¬(TopologyByExample.CSpace (sp77)) :=
  have _h1672 : Nonempty TopologyByExample.FortTwoToC.Space := condition792
  have _h1673 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact104 («conditional_rule.product-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact805 : TopologyByExample.CoreCompactSpace (sp77) :=
  propLogic58 _ _ _ fact28 Shared03.fact113 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact806 : CompactSpace (sp77) :=
  propLogic58 _ _ _ fact12 Shared03.fact112 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact807 : LocallyCompactSpace (sp77) :=
  propLogic58 _ _ _ fact27 Shared03.fact107 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact808 : PrespectralSpace (sp77) :=
  propLogic58 _ _ _ fact35 Shared03.fact106 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact809 : ¬(TopologyByExample.CoherentSpace (sp77)) :=
  have _h1684 : Nonempty TopologyByExample.FortTwoToC.Space := condition792
  have _h1685 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic120 _ _ _ _ _ Shared03.fact111 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact810 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  have _h1688 : Nonempty TopologyByExample.FortTwoToC.Space := condition792
  have _h1689 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact120 («conditional_rule.product-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact811 : ¬(ZeroDimensionalSpace (sp77)) :=
  have _h1692 : Nonempty TopologyByExample.FortTwoToC.Space := condition792
  have _h1693 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact101 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact812 : ¬(Finite (sp77)) :=
  have _h1696 : Nonempty TopologyByExample.FortTwoToC.Space := condition792
  have _h1697 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact116 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact813 : ¬(Countable (sp77)) :=
  have _h1700 : Nonempty TopologyByExample.FortTwoToC.Space := condition792
  have _h1701 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact114 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact814 : ¬(FirstCountableTopology (sp77)) :=
  have _h1704 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic14 _ _ fact16 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact815 : ¬(SecondCountableTopology (sp77)) :=
  have _h1707 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic14 _ _ fact46 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact816 : BaireSpace (sp77) :=
  have _h1710 : Nonempty TopologyByExample.FortTwoToC.Space := condition792
  have _h1711 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic78 _ _ _ _ _ _ _ fact787 Shared03.fact107 Shared03.fact109 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact817 : T0Space (sp77) :=
  propLogic58 _ _ _ fact38 Shared03.fact123 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact818 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic31 _ _ _ Shared03.fact1053 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact819 : ¬(T1Space (sp28)) :=
  propLogic19 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact820 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic19 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact821 : ¬(T2Space (sp28)) :=
  propLogic19 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact822 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic31 _ _ _ Shared03.fact1041 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact823 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic31 _ _ _ Shared03.fact1059 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact824 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic31 _ _ _ Shared03.fact1051 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact825 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic31 _ _ _ Shared03.fact1021 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact826 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic31 _ _ _ Shared03.fact1049 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact827 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic31 _ _ _ Shared03.fact1024 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact828 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic31 _ _ _ Shared03.fact1031 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact829 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic24 _ _ _ Shared01.fact629 Shared03.fact1038 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact830 : CompactSpace (sp28) :=
  propLogic24 _ _ _ Shared01.fact620 Shared03.fact1035 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact831 : LocallyCompactSpace (sp28) :=
  propLogic24 _ _ _ Shared01.fact645 Shared03.fact1048 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact832 : PrespectralSpace (sp28) :=
  propLogic24 _ _ _ Shared01.fact624 Shared03.fact1036 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact833 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic24 _ _ _ Shared02.fact848 Shared03.fact1033 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact834 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic19 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact835 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic19 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact836 : ¬(Finite (sp28)) :=
  propLogic19 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact837 : ¬(Countable (sp28)) :=
  propLogic19 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact838 : ¬(FirstCountableTopology (sp28)) :=
  propLogic31 _ _ _ Shared03.fact1045 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact839 : ¬(SecondCountableTopology (sp28)) :=
  propLogic19 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact840 : BaireSpace (sp28) :=
  propLogic24 _ _ _ Shared01.fact613 Shared03.fact1030 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact841 : T0Space (sp28) :=
  propLogic24 _ _ _ Shared02.fact902 Shared03.fact1055 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact842 : ¬(TopologyByExample.TDSpace (sp68)) :=
  propLogic32 _ _ _ Shared03.fact1052 («conditional_rule.sum-t-d» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact843 : ¬(T1Space (sp68)) :=
  propLogic30 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact844 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic30 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact845 : ¬(T2Space (sp68)) :=
  propLogic30 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact846 : TopologyByExample.DSpace (sp68) :=
  propLogic84 _ _ _ Shared01.fact632 Shared03.fact1354 («conditional_rule.sum-d-space» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact847 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic84 _ _ _ Shared01.fact670 Shared03.fact1029 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact848 : TopologyByExample.SoberSpace (sp68) :=
  propLogic84 _ _ _ Shared01.fact657 Shared03.fact1028 («conditional_rule.sum-sober» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact849 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic32 _ _ _ Shared03.fact1019 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact850 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic32 _ _ _ Shared03.fact1357 («conditional_rule.sum-scott» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact851 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic32 _ _ _ Shared03.fact1023 («conditional_rule.sum-b-space» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact852 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic32 _ _ _ Shared03.fact1022 («conditional_rule.sum-c-space» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact853 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic84 _ _ _ Shared01.fact629 Shared03.fact1037 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact854 : CompactSpace (sp68) :=
  propLogic84 _ _ _ Shared01.fact620 Shared03.fact1034 («conditional_rule.sum-compact» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact855 : LocallyCompactSpace (sp68) :=
  propLogic84 _ _ _ Shared01.fact645 Shared03.fact1027 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact856 : PrespectralSpace (sp68) :=
  propLogic84 _ _ _ Shared01.fact624 Shared03.fact1026 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact857 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic84 _ _ _ Shared02.fact848 Shared03.fact1351 («conditional_rule.sum-coherent» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact858 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic30 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact859 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic30 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact860 : ¬(Finite (sp68)) :=
  propLogic30 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact861 : ¬(Countable (sp68)) :=
  propLogic30 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact862 : ¬(FirstCountableTopology (sp68)) :=
  propLogic32 _ _ _ Shared03.fact1018 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact863 : ¬(SecondCountableTopology (sp68)) :=
  propLogic30 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact864 : BaireSpace (sp68) :=
  propLogic84 _ _ _ Shared01.fact613 Shared03.fact1350 («conditional_rule.sum-baire» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact865 : T0Space (sp68) :=
  propLogic84 _ _ _ Shared02.fact902 Shared03.fact1054 («conditional_rule.sum-t0» (X := (sp80)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact866 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact867 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact866 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact868 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic21 _ _ Shared03.fact1526 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition869 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1819 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1819
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition870 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)) := by
  have h1820 : Nonempty TopologyByExample.NatTopScottSpace := condition869
  let : Nonempty TopologyByExample.NatTopScottSpace := h1820
  have h1818 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)) := inferInstance
  exact h1818
private theorem fact871 : ¬(T1Space (sp40)) :=
  have _h1821 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)) := condition870
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact872 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h1824 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)) := condition870
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact873 : ¬(T2Space (sp40)) :=
  have _h1827 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)) := condition870
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact874 : TopologyByExample.DSpace (sp40) :=
  propLogic25 _ _ Shared03.fact1509 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact875 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic25 _ _ Shared03.fact1531 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact876 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic21 _ _ Shared03.fact1525 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact877 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic20 _ _ Shared03.fact1488 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact878 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact1521 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact879 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic21 _ _ Shared03.fact1492 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact880 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic21 _ _ Shared03.fact1493 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact881 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic21 _ _ Shared03.fact1505 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact882 : ¬(CompactSpace (sp40)) :=
  propLogic21 _ _ Shared03.fact1500 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact883 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic21 _ _ Shared03.fact1516 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact884 : ¬(PrespectralSpace (sp40)) :=
  propLogic21 _ _ Shared03.fact1502 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact885 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic25 _ _ Shared03.fact1498 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact886 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic21 _ _ Shared03.fact1518 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact887 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h1856 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)) := condition870
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact888 : ¬(Finite (sp40)) :=
  propLogic21 _ _ Shared03.fact1511 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact889 : Countable (sp40) :=
  propLogic25 _ _ Shared03.fact1507 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact890 : ¬(FirstCountableTopology (sp40)) :=
  propLogic21 _ _ Shared03.fact1515 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact891 : ¬(SecondCountableTopology (sp40)) :=
  propLogic21 _ _ Shared03.fact1523 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact892 : BaireSpace (sp40) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact893 : T0Space (sp40) :=
  propLogic25 _ _ Shared03.fact1528 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact894 : TopologyByExample.TDSpace (sp70) :=
  propLogic2 _ _ Shared02.fact681 («conditional_rule.closed-extension-t-d» (X := (sp82)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition895 : Nonempty (sp82) := by
  have h1873 : Nonempty (sp82) := by nonempty_of_literal (TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter)
  exact h1873
private theorem fact896 : ¬(T1Space (sp70)) :=
  have _h1874 : Nonempty (sp82) := condition895
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp82)))
private theorem fact897 : ¬(TopologyByExample.KCSpace (sp70)) :=
  have _h1877 : Nonempty (sp82) := condition895
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp82)))
private theorem fact898 : ¬(T2Space (sp70)) :=
  have _h1880 : Nonempty (sp82) := condition895
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp82)))
private theorem fact899 : TopologyByExample.DSpace (sp70) :=
  propLogic2 _ _ Shared03.fact1508 («conditional_rule.closed-extension-d-space» (X := (sp82)))
private theorem fact900 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic2 _ _ Shared03.fact1503 («conditional_rule.closed-extension-well-filtered» (X := (sp82)))
private theorem fact901 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic8 _ _ Shared03.fact1524 («conditional_rule.closed-extension-sober» (X := (sp82)))
private theorem fact902 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic14 _ _ Shared03.fact1487 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp82)))
private theorem fact903 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic137 _ _ _ Shared03.fact1520 («conditional_rule.closed-extension-scott» (X := (sp82)))
private theorem fact904 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic8 _ _ Shared03.fact1491 («conditional_rule.closed-extension-b-space» (X := (sp82)))
private theorem fact905 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic8 _ _ Shared03.fact1490 («conditional_rule.closed-extension-c-space» (X := (sp82)))
private theorem fact906 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic8 _ _ Shared03.fact1504 («conditional_rule.closed-extension-core-compact» (X := (sp82)))
private theorem fact907 : ¬(CompactSpace (sp70)) :=
  propLogic8 _ _ Shared03.fact1499 («conditional_rule.closed-extension-compact» (X := (sp82)))
private theorem fact908 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic8 _ _ Shared03.fact1489 («conditional_rule.closed-extension-locally-compact» (X := (sp82)))
private theorem fact909 : ¬(PrespectralSpace (sp70)) :=
  propLogic8 _ _ Shared03.fact1501 («conditional_rule.closed-extension-compact-open-basis» (X := (sp82)))
private theorem fact910 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic2 _ _ Shared03.fact1497 («conditional_rule.closed-extension-coherent» (X := (sp82)))
private theorem fact911 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic8 _ _ Shared03.fact1517 («conditional_rule.closed-extension-noetherian» (X := (sp82)))
private theorem fact912 : ¬(ZeroDimensionalSpace (sp70)) :=
  have _h1909 : Nonempty (sp82) := condition895
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp82)))
private theorem fact913 : ¬(Finite (sp70)) :=
  propLogic8 _ _ Shared03.fact1510 («conditional_rule.closed-extension-finite» (X := (sp82)))
private theorem fact914 : Countable (sp70) :=
  propLogic2 _ _ Shared03.fact1506 («conditional_rule.closed-extension-countable» (X := (sp82)))
private theorem fact915 : ¬(FirstCountableTopology (sp70)) :=
  propLogic8 _ _ Shared03.fact1514 («conditional_rule.closed-extension-first-countable» (X := (sp82)))
private theorem fact916 : ¬(SecondCountableTopology (sp70)) :=
  propLogic8 _ _ Shared03.fact1522 («conditional_rule.closed-extension-second-countable» (X := (sp82)))
private theorem fact917 : BaireSpace (sp70) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp82)))
private theorem fact918 : T0Space (sp70) :=
  propLogic2 _ _ Shared03.fact1527 («conditional_rule.closed-extension-t0» (X := (sp82)))
private theorem fact919 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic8 _ _ Shared02.fact945 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact920 : ¬(T1Space (sp20)) :=
  propLogic3 _ _ fact919 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp20)))
private theorem fact921 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp20)) :=
  propLogic3 _ _ fact920 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp20)))
private theorem fact922 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic1 _ _ fact921 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp20)))
private theorem fact923 : TopologyByExample.PathPreconnectedSpace (sp20) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact924 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))) :=
  have _h1936 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)) := condition870
  propLogic28 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact925 : ¬(TopologyByExample.ArcConnectedSpace (sp20)) :=
  propLogic14 _ _ fact924 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact926 : ¬(T2Space (sp20)) :=
  propLogic15 _ _ _ fact923 fact925 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp20)))
private theorem fact927 : TopologyByExample.DSpace (sp20) :=
  propLogic2 _ _ Shared02.fact929 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact928 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic2 _ _ Shared02.fact951 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact929 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic8 _ _ Shared02.fact943 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact930 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic14 _ _ Shared02.fact911 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact931 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic137 _ _ _ Shared02.fact939 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact932 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic8 _ _ Shared02.fact913 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact933 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic8 _ _ Shared02.fact915 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact934 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic8 _ _ Shared02.fact924 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact935 : CompactSpace (sp20) :=
  propLogic2 _ _ Shared02.fact920 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact936 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic8 _ _ Shared02.fact935 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact937 : ¬(PrespectralSpace (sp20)) :=
  propLogic8 _ _ Shared02.fact922 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact938 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic2 _ _ Shared02.fact919 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact939 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic8 _ _ Shared02.fact937 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact940 : LocallyPathConnectedSpace (sp20) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact941 : LocallyConnectedSpace (sp20) :=
  propLogic6 _ _ fact940 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp20)))
private theorem fact942 : CountablyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))) :=
  propLogic5 _ («conditional_rule.open-extension-countably-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp82))))
private theorem fact943 : CountablyCompactSpace (sp20) :=
  propLogic2 _ _ fact942 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact944 : ¬(FirstCountableTopology (sp20)) :=
  propLogic8 _ _ Shared02.fact933 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact945 : ¬(PerfectlyNormalSpace (sp20)) :=
  propLogic37 _ _ _ fact943 fact944 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp20)))
private theorem fact946 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic37 _ _ _ fact941 fact945 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp20)))
private theorem fact947 : ¬(Finite (sp20)) :=
  propLogic8 _ _ Shared02.fact931 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact948 : Countable (sp20) :=
  propLogic2 _ _ Shared02.fact926 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact949 : ¬(SecondCountableTopology (sp20)) :=
  propLogic8 _ _ Shared02.fact941 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact950 : BaireSpace (sp20) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact951 : T0Space (sp20) :=
  propLogic2 _ _ Shared02.fact947 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp82)))))
private theorem fact952 : TopologyByExample.TDSpace (sp46) :=
  propLogic2 _ _ Shared02.fact842 («conditional_rule.closed-extension-t-d» (X := (sp72)))
private theorem fact953 : Countable (sp46) :=
  propLogic2 _ _ Shared02.fact832 («conditional_rule.closed-extension-countable» (X := (sp72)))
private theorem fact954 : TopologyByExample.UltraconnectedSpace (sp72) :=
  propLogic5 _ («conditional_rule.open-extension-ultraconnected» (X := (sp82)))
private theorem fact955 : TopologyByExample.UltraconnectedSpace (sp46) :=
  propLogic2 _ _ fact954 («conditional_rule.closed-extension-ultraconnected» (X := (sp72)))
private theorem fact956 : NormalSpace (sp46) :=
  propLogic6 _ _ fact955 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp46)))
private theorem fact957 : CountablyCompactSpace (sp72) :=
  propLogic5 _ («conditional_rule.open-extension-countably-compact» (X := (sp82)))
private theorem fact958 : CountablyCompactSpace (sp46) :=
  propLogic2 _ _ fact957 («conditional_rule.closed-extension-countably-compact» (X := (sp72)))
private theorem fact959 : ¬(FirstCountableTopology (sp46)) :=
  propLogic8 _ _ Shared02.fact835 («conditional_rule.closed-extension-first-countable» (X := (sp72)))
private theorem fact960 : ¬(PerfectlyNormalSpace (sp46)) :=
  propLogic37 _ _ _ fact958 fact959 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp46)))
private theorem fact961 : ¬(T1Space (sp46)) :=
  propLogic7 _ _ _ _ fact953 fact956 fact960 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp46)))
private theorem fact962 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp46)) :=
  propLogic3 _ _ fact961 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp46)))
private theorem fact963 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic1 _ _ fact962 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp46)))
private theorem fact964 : TopologyByExample.PathPreconnectedSpace (sp46) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp72)))
private theorem fact965 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp72)) :=
  have _h2019 : Nonempty (sp82) := condition895
  propLogic28 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp82)))
private theorem fact966 : ¬(TopologyByExample.ArcConnectedSpace (sp46)) :=
  propLogic14 _ _ fact965 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp72)))
private theorem fact967 : ¬(T2Space (sp46)) :=
  propLogic15 _ _ _ fact964 fact966 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp46)))
private theorem fact968 : TopologyByExample.DSpace (sp46) :=
  propLogic2 _ _ Shared02.fact833 («conditional_rule.closed-extension-d-space» (X := (sp72)))
private theorem fact969 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic2 _ _ Shared02.fact846 («conditional_rule.closed-extension-well-filtered» (X := (sp72)))
private theorem fact970 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic8 _ _ Shared02.fact841 («conditional_rule.closed-extension-sober» (X := (sp72)))
private theorem fact971 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic14 _ _ Shared02.fact825 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp72)))
private theorem fact972 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic137 _ _ _ Shared02.fact839 («conditional_rule.closed-extension-scott» (X := (sp72)))
private theorem fact973 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic8 _ _ Shared02.fact826 («conditional_rule.closed-extension-b-space» (X := (sp72)))
private theorem fact974 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic8 _ _ Shared02.fact828 («conditional_rule.closed-extension-c-space» (X := (sp72)))
private theorem fact975 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic8 _ _ Shared02.fact831 («conditional_rule.closed-extension-core-compact» (X := (sp72)))
private theorem fact976 : CompactSpace (sp46) :=
  propLogic2 _ _ fact267 («conditional_rule.closed-extension-compact» (X := (sp72)))
private theorem fact977 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic8 _ _ Shared02.fact837 («conditional_rule.closed-extension-locally-compact» (X := (sp72)))
private theorem fact978 : ¬(PrespectralSpace (sp46)) :=
  propLogic8 _ _ Shared02.fact830 («conditional_rule.closed-extension-compact-open-basis» (X := (sp72)))
private theorem fact979 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic2 _ _ Shared02.fact829 («conditional_rule.closed-extension-coherent» (X := (sp72)))
private theorem fact980 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic8 _ _ Shared02.fact838 («conditional_rule.closed-extension-noetherian» (X := (sp72)))
private theorem fact981 : LocallyPathConnectedSpace (sp46) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp72)))
private theorem fact982 : LocallyConnectedSpace (sp46) :=
  propLogic6 _ _ fact981 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp46)))
private theorem fact983 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic37 _ _ _ fact982 fact960 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp46)))
private theorem fact984 : ¬(Finite (sp46)) :=
  propLogic8 _ _ Shared02.fact834 («conditional_rule.closed-extension-finite» (X := (sp72)))
private theorem fact985 : ¬(SecondCountableTopology (sp46)) :=
  propLogic8 _ _ Shared02.fact840 («conditional_rule.closed-extension-second-countable» (X := (sp72)))
private theorem fact986 : BaireSpace (sp46) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp72)))
private theorem fact987 : T0Space (sp46) :=
  propLogic2 _ _ Shared02.fact843 («conditional_rule.closed-extension-t0» (X := (sp72)))
private theorem fact988 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic68 _ _ _ Shared02.fact1372 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact989 : ¬(T1Space (sp39)) :=
  propLogic66 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact990 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic66 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact991 : ¬(T2Space (sp39)) :=
  propLogic66 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact992 : TopologyByExample.DSpace (sp39) :=
  propLogic69 _ _ _ Shared01.fact632 Shared02.fact1358 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact993 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic69 _ _ _ Shared01.fact670 Shared02.fact1379 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact994 : TopologyByExample.SoberSpace (sp39) :=
  propLogic69 _ _ _ Shared01.fact657 Shared02.fact1371 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact995 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic68 _ _ _ Shared02.fact1345 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact996 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic68 _ _ _ Shared02.fact1368 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact997 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic68 _ _ _ Shared02.fact1347 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact998 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic68 _ _ _ Shared02.fact1352 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact999 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic69 _ _ _ Shared01.fact629 Shared02.fact1356 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : CompactSpace (sp39) :=
  propLogic69 _ _ _ Shared01.fact620 Shared02.fact1354 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1001 : LocallyCompactSpace (sp39) :=
  propLogic69 _ _ _ Shared01.fact645 Shared02.fact1365 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1002 : ¬(PrespectralSpace (sp39)) :=
  propLogic68 _ _ _ Shared02.fact1355 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1003 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic68 _ _ _ Shared02.fact1353 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1004 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic66 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1005 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic66 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1006 : ¬(Finite (sp39)) :=
  propLogic66 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1007 : ¬(Countable (sp39)) :=
  propLogic66 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1008 : FirstCountableTopology (sp39) :=
  propLogic69 _ _ _ Shared02.fact865 Shared02.fact1362 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1009 : ¬(SecondCountableTopology (sp39)) :=
  propLogic66 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : BaireSpace (sp39) :=
  propLogic69 _ _ _ Shared01.fact613 Shared02.fact1349 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : T0Space (sp39) :=
  propLogic69 _ _ _ Shared02.fact902 Shared02.fact1373 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic21 _ _ fact307 («conditional_rule.closed-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1013 : Nonempty (sp62) := by
  have h2116 : Nonempty (sp80) := condition328
  let : Nonempty (sp80) := h2116
  have h2117 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2117
  have h2115 : Nonempty (sp62) := inferInstance
  exact h2115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1014 : Nonempty (sp19) := by
  have h2118 : Nonempty (sp62) := condition1013
  let : Nonempty (sp62) := h2118
  have h2114 : Nonempty (sp19) := inferInstance
  exact h2114
private theorem fact1015 : ¬(T1Space (sp11)) :=
  have _h2119 : Nonempty (sp19) := condition1014
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact1016 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2122 : Nonempty (sp19) := condition1014
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact1017 : ¬(T2Space (sp11)) :=
  have _h2125 : Nonempty (sp19) := condition1014
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact1018 : TopologyByExample.DSpace (sp11) :=
  propLogic25 _ _ fact312 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact1019 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic21 _ _ fact313 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact1020 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic21 _ _ fact314 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact1021 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic20 _ _ fact315 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact1022 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic29 _ _ _ fact316 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact1023 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic21 _ _ fact317 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact1024 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic21 _ _ fact318 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact1025 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic25 _ _ fact320 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact1026 : CompactSpace (sp11) :=
  propLogic25 _ _ fact322 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact1027 : LocallyCompactSpace (sp11) :=
  propLogic25 _ _ fact324 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact1028 : PrespectralSpace (sp11) :=
  propLogic25 _ _ fact326 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact1029 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic21 _ _ fact331 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact1030 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic21 _ _ fact333 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact1031 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2154 : Nonempty (sp19) := condition1014
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1032 : ¬(Finite (sp11)) :=
  propLogic21 _ _ fact335 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact1033 : ¬(Countable (sp11)) :=
  propLogic21 _ _ fact337 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact1034 : FirstCountableTopology (sp11) :=
  propLogic25 _ _ fact339 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact1035 : ¬(SecondCountableTopology (sp11)) :=
  propLogic21 _ _ fact341 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact1036 : BaireSpace (sp11) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact1037 : T0Space (sp11) :=
  propLogic25 _ _ fact344 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact1038 : TopologyByExample.TDSpace (sp21) :=
  propLogic25 _ _ fact345 («conditional_rule.closed-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1039 : Nonempty (sp44) := by
  have h2172 : Nonempty (sp80) := condition328
  let : Nonempty (sp80) := h2172
  have h2171 : Nonempty (sp44) := inferInstance
  exact h2171
private theorem fact1040 : ¬(T1Space (sp21)) :=
  have _h2173 : Nonempty (sp44) := condition1039
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1041 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2176 : Nonempty (sp44) := condition1039
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1042 : ¬(T2Space (sp21)) :=
  have _h2179 : Nonempty (sp44) := condition1039
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1043 : TopologyByExample.DSpace (sp21) :=
  propLogic25 _ _ fact349 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1044 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic21 _ _ fact350 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1045 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic21 _ _ fact351 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1046 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic20 _ _ fact352 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1047 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic29 _ _ _ fact353 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1048 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic21 _ _ fact354 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1049 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic21 _ _ fact355 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1050 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic25 _ _ fact356 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1051 : CompactSpace (sp21) :=
  propLogic25 _ _ fact357 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1052 : LocallyCompactSpace (sp21) :=
  propLogic25 _ _ fact358 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1053 : PrespectralSpace (sp21) :=
  propLogic25 _ _ fact359 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1054 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic21 _ _ fact360 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1055 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic21 _ _ fact361 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1056 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2208 : Nonempty (sp44) := condition1039
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1057 : ¬(Finite (sp21)) :=
  propLogic21 _ _ fact363 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1058 : ¬(Countable (sp21)) :=
  propLogic21 _ _ fact364 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1059 : FirstCountableTopology (sp21) :=
  propLogic25 _ _ fact365 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1060 : ¬(SecondCountableTopology (sp21)) :=
  propLogic21 _ _ fact366 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1061 : BaireSpace (sp21) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1062 : T0Space (sp21) :=
  propLogic25 _ _ fact368 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1063 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic31 _ _ _ Shared02.fact1024 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1064 : ¬(T1Space (sp32)) :=
  propLogic19 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1065 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic19 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1066 : ¬(T2Space (sp32)) :=
  propLogic19 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1067 : TopologyByExample.DSpace (sp32) :=
  propLogic24 _ _ _ Shared01.fact632 Shared02.fact1014 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1068 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic24 _ _ _ Shared01.fact670 Shared02.fact1027 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1069 : TopologyByExample.SoberSpace (sp32) :=
  propLogic24 _ _ _ Shared01.fact657 Shared02.fact1023 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1070 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic31 _ _ _ Shared02.fact993 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1071 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic31 _ _ _ Shared02.fact1022 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1072 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic31 _ _ _ Shared02.fact996 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1073 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic31 _ _ _ Shared02.fact1003 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1074 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic24 _ _ _ Shared01.fact629 Shared02.fact1012 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1075 : CompactSpace (sp32) :=
  propLogic24 _ _ _ Shared01.fact620 Shared02.fact1008 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1076 : LocallyCompactSpace (sp32) :=
  propLogic24 _ _ _ Shared01.fact645 Shared02.fact1020 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1077 : PrespectralSpace (sp32) :=
  propLogic24 _ _ _ Shared01.fact624 Shared02.fact1010 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1078 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic31 _ _ _ Shared02.fact1005 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1079 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic19 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1080 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic19 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1081 : ¬(Finite (sp32)) :=
  propLogic19 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1082 : ¬(Countable (sp32)) :=
  propLogic19 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1083 : FirstCountableTopology (sp32) :=
  propLogic24 _ _ _ Shared02.fact865 Shared02.fact1019 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1084 : ¬(SecondCountableTopology (sp32)) :=
  propLogic19 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1085 : BaireSpace (sp32) :=
  propLogic24 _ _ _ Shared01.fact613 Shared02.fact1002 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1086 : T0Space (sp32) :=
  propLogic24 _ _ _ Shared02.fact902 Shared02.fact1026 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1087 : TopologyByExample.TDSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact662 Shared03.fact122 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1088 : ¬(T1Space (sp62)) :=
  have _h2273 : Nonempty (sp80) := condition328
  have _h2274 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic66 _ _ _ Shared01.fact664 («conditional_rule.product-t1» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1089 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2277 : Nonempty (sp80) := condition328
  have _h2278 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic80 _ _ _ Shared03.fact119 («conditional_rule.product-kc-space-factors» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1090 : ¬(T2Space (sp62)) :=
  have _h2281 : Nonempty (sp80) := condition328
  have _h2282 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact124 («conditional_rule.product-t2» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1091 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact670 Shared03.fact109 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1092 : TopologyByExample.SoberSpace (sp62) :=
  propLogic58 _ _ _ Shared01.fact657 Shared03.fact108 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1093 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h2289 : Nonempty (sp80) := condition328
  have _h2290 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact103 («conditional_rule.product-alexandrov» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1094 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h2293 : Nonempty (sp80) := condition328
  have _h2294 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic83 _ _ _ _ _ Shared03.fact121 («conditional_rule.product-scott-transfers» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1095 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h2297 : Nonempty (sp80) := condition328
  have _h2298 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact105 («conditional_rule.product-b-space» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1096 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h2301 : Nonempty (sp80) := condition328
  have _h2302 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact104 («conditional_rule.product-c-space» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1097 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2305 : Nonempty (sp80) := condition328
  have _h2306 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact101 («conditional_rule.product-zero-dimensional» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1098 : ¬(Finite (sp62)) :=
  have _h2309 : Nonempty (sp80) := condition328
  have _h2310 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic68 _ _ _ Shared03.fact116 («conditional_rule.product-finite» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1099 : BaireSpace (sp62) :=
  have _h2313 : Nonempty (sp80) := condition328
  have _h2314 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition329
  propLogic78 _ _ _ _ _ _ _ Shared01.fact613 Shared03.fact107 Shared03.fact109 («conditional_rule.product-baire-transfers» (X := (sp80)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1100 : ¬(T1Space (sp60)) :=
  have _h2318 : Nonempty (sp80) := condition328
  have _h2319 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic66 _ _ _ Shared01.fact664 («conditional_rule.product-t1» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1101 : ¬(T1Space (sp25)) :=
  propLogic31 _ _ _ fact1100 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact1102 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h2324 : Nonempty (sp80) := condition328
  have _h2325 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic140 _ _ _ Shared01.fact644 («conditional_rule.product-kc-space-factors» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1103 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic31 _ _ _ fact1102 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact1104 : ¬(T2Space (sp60)) :=
  have _h2330 : Nonempty (sp80) := condition328
  have _h2331 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic66 _ _ _ Shared01.fact666 («conditional_rule.product-t2» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1105 : ¬(T2Space (sp25)) :=
  propLogic31 _ _ _ fact1104 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact1106 : TopologyByExample.DSpace (sp25) :=
  propLogic24 _ _ _ Shared02.fact2116 Shared01.fact1182 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact1107 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic24 _ _ _ Shared02.fact2118 Shared01.fact1189 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact1108 : TopologyByExample.SoberSpace (sp25) :=
  propLogic24 _ _ _ Shared02.fact2117 Shared01.fact1187 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact1109 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2342 : Nonempty (sp80) := condition328
  have _h2343 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic66 _ _ _ Shared01.fact677 («conditional_rule.product-zero-dimensional» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1110 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic31 _ _ _ fact1109 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact1111 : ¬(Finite (sp60)) :=
  have _h2348 : Nonempty (sp80) := condition328
  have _h2349 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition398
  propLogic66 _ _ _ Shared01.fact634 («conditional_rule.product-finite» (X := (sp80)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1112 : ¬(Finite (sp25)) :=
  propLogic31 _ _ _ fact1111 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact1113 : BaireSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact1737 Shared01.fact1179 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp60)))
private theorem fact1114 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic68 _ _ _ Shared02.fact1980 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1115 : ¬(T1Space (sp37)) :=
  propLogic66 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1116 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic66 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1117 : ¬(T2Space (sp37)) :=
  propLogic66 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1118 : TopologyByExample.DSpace (sp37) :=
  propLogic69 _ _ _ Shared01.fact632 Shared01.fact1243 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1119 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic69 _ _ _ Shared01.fact670 Shared01.fact1256 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1120 : TopologyByExample.SoberSpace (sp37) :=
  propLogic69 _ _ _ Shared01.fact657 Shared01.fact1252 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1121 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic68 _ _ _ Shared01.fact1237 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1122 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic69 _ _ _ Shared02.fact879 Shared01.fact1248 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1123 : TopologyByExample.BSpace (sp37) :=
  propLogic69 _ _ _ Shared01.fact606 Shared01.fact1238 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1124 : TopologyByExample.CSpace (sp37) :=
  propLogic69 _ _ _ Shared01.fact616 Shared01.fact1241 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1125 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic69 _ _ _ Shared01.fact629 Shared02.fact1964 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1126 : CompactSpace (sp37) :=
  propLogic69 _ _ _ Shared01.fact620 Shared02.fact1961 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1127 : LocallyCompactSpace (sp37) :=
  propLogic69 _ _ _ Shared01.fact645 Shared02.fact1972 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1128 : PrespectralSpace (sp37) :=
  propLogic69 _ _ _ Shared01.fact624 Shared01.fact1242 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1129 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic68 _ _ _ Shared02.fact1959 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1130 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic66 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1131 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic66 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1132 : ¬(Finite (sp37)) :=
  propLogic66 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1133 : ¬(Countable (sp37)) :=
  propLogic66 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1134 : FirstCountableTopology (sp37) :=
  propLogic69 _ _ _ Shared02.fact865 Shared01.fact1246 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1135 : ¬(SecondCountableTopology (sp37)) :=
  propLogic66 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1136 : BaireSpace (sp37) :=
  propLogic69 _ _ _ Shared01.fact613 Shared01.fact1240 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1137 : T0Space (sp37) :=
  propLogic69 _ _ _ Shared02.fact902 Shared02.fact1982 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1138 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic31 _ _ _ Shared01.fact1087 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1139 : ¬(T1Space (sp23)) :=
  propLogic19 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1140 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic19 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1141 : ¬(T2Space (sp23)) :=
  propLogic19 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1142 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic31 _ _ _ Shared01.fact1080 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1143 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic31 _ _ _ Shared01.fact1089 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1144 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic31 _ _ _ Shared01.fact1086 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1145 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic31 _ _ _ Shared01.fact1062 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1146 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic31 _ _ _ Shared01.fact1085 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1147 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic31 _ _ _ Shared01.fact1065 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1148 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic31 _ _ _ Shared01.fact1072 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1149 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic24 _ _ _ Shared01.fact629 Shared01.fact1079 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1150 : CompactSpace (sp23) :=
  propLogic24 _ _ _ Shared01.fact620 Shared01.fact1076 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1151 : LocallyCompactSpace (sp23) :=
  propLogic24 _ _ _ Shared01.fact645 Shared01.fact1084 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1152 : PrespectralSpace (sp23) :=
  propLogic24 _ _ _ Shared01.fact624 Shared01.fact1077 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1153 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic24 _ _ _ Shared02.fact848 Shared01.fact1074 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1154 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic19 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1155 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic19 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1156 : ¬(Finite (sp23)) :=
  propLogic19 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1157 : ¬(Countable (sp23)) :=
  propLogic19 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1158 : FirstCountableTopology (sp23) :=
  propLogic24 _ _ _ Shared02.fact865 Shared01.fact1083 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1159 : ¬(SecondCountableTopology (sp23)) :=
  propLogic19 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1160 : BaireSpace (sp23) :=
  propLogic24 _ _ _ Shared01.fact613 Shared01.fact1071 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1161 : T0Space (sp23) :=
  propLogic24 _ _ _ Shared02.fact902 Shared01.fact1088 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1162 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic21 _ _ fact548 («conditional_rule.closed-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1163 : Nonempty (sp47) := by
  have h2454 : Nonempty (sp80) := condition328
  let : Nonempty (sp80) := h2454
  have h2453 : Nonempty (sp47) := inferInstance
  exact h2453
private theorem fact1164 : ¬(T1Space (sp24)) :=
  have _h2455 : Nonempty (sp47) := condition1163
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1165 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h2458 : Nonempty (sp47) := condition1163
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1166 : ¬(T2Space (sp24)) :=
  have _h2461 : Nonempty (sp47) := condition1163
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1167 : TopologyByExample.DSpace (sp24) :=
  propLogic25 _ _ fact552 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1168 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic21 _ _ fact553 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1169 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic21 _ _ fact554 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1170 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic20 _ _ fact555 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1171 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic29 _ _ _ fact556 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1172 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic21 _ _ fact557 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1173 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic21 _ _ fact558 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1174 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic25 _ _ fact559 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1175 : CompactSpace (sp24) :=
  propLogic25 _ _ fact560 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1176 : LocallyCompactSpace (sp24) :=
  propLogic25 _ _ fact561 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1177 : PrespectralSpace (sp24) :=
  propLogic25 _ _ fact562 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1178 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic25 _ _ fact563 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1179 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic21 _ _ fact564 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1180 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h2490 : Nonempty (sp47) := condition1163
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1181 : ¬(Finite (sp24)) :=
  propLogic21 _ _ fact566 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1182 : ¬(Countable (sp24)) :=
  propLogic21 _ _ fact567 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1183 : FirstCountableTopology (sp24) :=
  propLogic25 _ _ fact568 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1184 : ¬(SecondCountableTopology (sp24)) :=
  propLogic21 _ _ fact569 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1185 : BaireSpace (sp24) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1186 : T0Space (sp24) :=
  propLogic25 _ _ fact571 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1187 : TopologyByExample.TDSpace (sp52) :=
  propLogic25 _ _ fact572 («conditional_rule.closed-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1188 : Nonempty (sp73) := by
  have h2508 : Nonempty (sp80) := condition328
  let : Nonempty (sp80) := h2508
  have h2507 : Nonempty (sp73) := inferInstance
  exact h2507
private theorem fact1189 : ¬(T1Space (sp52)) :=
  have _h2509 : Nonempty (sp73) := condition1188
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (sp73)))
private theorem fact1190 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2512 : Nonempty (sp73) := condition1188
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp73)))
private theorem fact1191 : ¬(T2Space (sp52)) :=
  have _h2515 : Nonempty (sp73) := condition1188
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (sp73)))
private theorem fact1192 : TopologyByExample.DSpace (sp52) :=
  propLogic25 _ _ fact576 («conditional_rule.closed-extension-d-space» (X := (sp73)))
private theorem fact1193 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic21 _ _ fact577 («conditional_rule.closed-extension-well-filtered» (X := (sp73)))
private theorem fact1194 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic21 _ _ fact578 («conditional_rule.closed-extension-sober» (X := (sp73)))
private theorem fact1195 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic20 _ _ fact579 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp73)))
private theorem fact1196 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic29 _ _ _ fact580 («conditional_rule.closed-extension-scott» (X := (sp73)))
private theorem fact1197 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic21 _ _ fact581 («conditional_rule.closed-extension-b-space» (X := (sp73)))
private theorem fact1198 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic21 _ _ fact582 («conditional_rule.closed-extension-c-space» (X := (sp73)))
private theorem fact1199 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic25 _ _ fact583 («conditional_rule.closed-extension-core-compact» (X := (sp73)))
private theorem fact1200 : CompactSpace (sp52) :=
  propLogic25 _ _ fact584 («conditional_rule.closed-extension-compact» (X := (sp73)))
private theorem fact1201 : LocallyCompactSpace (sp52) :=
  propLogic25 _ _ fact585 («conditional_rule.closed-extension-locally-compact» (X := (sp73)))
private theorem fact1202 : PrespectralSpace (sp52) :=
  propLogic25 _ _ fact586 («conditional_rule.closed-extension-compact-open-basis» (X := (sp73)))
private theorem fact1203 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic25 _ _ fact587 («conditional_rule.closed-extension-coherent» (X := (sp73)))
private theorem fact1204 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic21 _ _ fact588 («conditional_rule.closed-extension-noetherian» (X := (sp73)))
private theorem fact1205 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2544 : Nonempty (sp73) := condition1188
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact1206 : ¬(Finite (sp52)) :=
  propLogic21 _ _ fact590 («conditional_rule.closed-extension-finite» (X := (sp73)))
private theorem fact1207 : ¬(Countable (sp52)) :=
  propLogic21 _ _ fact591 («conditional_rule.closed-extension-countable» (X := (sp73)))
private theorem fact1208 : FirstCountableTopology (sp52) :=
  propLogic25 _ _ fact592 («conditional_rule.closed-extension-first-countable» (X := (sp73)))
private theorem fact1209 : ¬(SecondCountableTopology (sp52)) :=
  propLogic21 _ _ fact593 («conditional_rule.closed-extension-second-countable» (X := (sp73)))
private theorem fact1210 : BaireSpace (sp52) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp73)))
private theorem fact1211 : T0Space (sp52) :=
  propLogic25 _ _ fact595 («conditional_rule.closed-extension-t0» (X := (sp73)))
private theorem fact1212 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic68 _ _ _ Shared03.fact1886 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1213 : ¬(T1Space (sp29)) :=
  propLogic66 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1214 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic66 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1215 : ¬(T2Space (sp29)) :=
  propLogic66 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1216 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic68 _ _ _ Shared03.fact1847 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1217 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic68 _ _ _ Shared03.fact1859 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1218 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic68 _ _ _ Shared03.fact1855 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1219 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic68 _ _ _ Shared03.fact1881 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1220 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic69 _ _ _ Shared02.fact879 Shared03.fact1754 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1221 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic68 _ _ _ Shared03.fact1882 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1222 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic68 _ _ _ Shared03.fact1740 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1223 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic69 _ _ _ Shared01.fact629 Shared03.fact1746 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1224 : CompactSpace (sp29) :=
  propLogic69 _ _ _ Shared01.fact620 Shared03.fact1744 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1225 : LocallyCompactSpace (sp29) :=
  propLogic69 _ _ _ Shared01.fact645 Shared03.fact1752 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1226 : PrespectralSpace (sp29) :=
  propLogic69 _ _ _ Shared01.fact624 Shared03.fact1883 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1227 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic69 _ _ _ Shared02.fact848 Shared03.fact1845 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1228 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic66 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1229 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic66 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1230 : ¬(Finite (sp29)) :=
  propLogic66 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1231 : ¬(Countable (sp29)) :=
  propLogic66 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1232 : FirstCountableTopology (sp29) :=
  propLogic69 _ _ _ Shared02.fact865 Shared03.fact1750 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1233 : ¬(SecondCountableTopology (sp29)) :=
  propLogic66 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1234 : BaireSpace (sp29) :=
  propLogic69 _ _ _ Shared01.fact613 Shared03.fact1738 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1235 : T0Space (sp29) :=
  propLogic69 _ _ _ Shared02.fact902 Shared03.fact1758 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1236 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic32 _ _ _ Shared03.fact807 («conditional_rule.sum-t-d» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1237 : ¬(T1Space (sp61)) :=
  propLogic30 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1238 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic30 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1239 : ¬(T2Space (sp61)) :=
  propLogic30 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1240 : TopologyByExample.DSpace (sp61) :=
  propLogic84 _ _ _ Shared01.fact632 Shared02.fact2116 («conditional_rule.sum-d-space» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1241 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic84 _ _ _ Shared01.fact670 Shared02.fact2118 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1242 : TopologyByExample.SoberSpace (sp61) :=
  propLogic84 _ _ _ Shared01.fact657 Shared02.fact2117 («conditional_rule.sum-sober» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1243 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic32 _ _ _ Shared03.fact808 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1244 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic84 _ _ _ Shared02.fact879 Shared03.fact867 («conditional_rule.sum-scott» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1245 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic32 _ _ _ Shared03.fact813 («conditional_rule.sum-b-space» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1246 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic32 _ _ _ Shared03.fact812 («conditional_rule.sum-c-space» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1247 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic84 _ _ _ Shared01.fact629 Shared03.fact837 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1248 : CompactSpace (sp61) :=
  propLogic84 _ _ _ Shared01.fact620 Shared03.fact1743 («conditional_rule.sum-compact» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1249 : LocallyCompactSpace (sp61) :=
  propLogic84 _ _ _ Shared01.fact645 Shared03.fact836 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1250 : PrespectralSpace (sp61) :=
  propLogic84 _ _ _ Shared01.fact624 Shared03.fact835 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1251 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic84 _ _ _ Shared02.fact848 Shared03.fact827 («conditional_rule.sum-coherent» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1252 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic30 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1253 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic30 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1254 : ¬(Finite (sp61)) :=
  propLogic30 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1255 : ¬(Countable (sp61)) :=
  propLogic30 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1256 : FirstCountableTopology (sp61) :=
  propLogic84 _ _ _ Shared02.fact865 Shared03.fact854 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1257 : ¬(SecondCountableTopology (sp61)) :=
  propLogic30 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1258 : BaireSpace (sp61) :=
  propLogic84 _ _ _ Shared01.fact613 Shared03.fact1737 («conditional_rule.sum-baire» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1259 : T0Space (sp61) :=
  propLogic84 _ _ _ Shared02.fact902 Shared03.fact806 («conditional_rule.sum-t0» (X := (sp80)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1260 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic31 _ _ _ Shared00.fact942 («conditional_rule.sum-t-d» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1261 : ¬(T1Space (sp26)) :=
  propLogic19 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1262 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic19 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1263 : ¬(T2Space (sp26)) :=
  propLogic19 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1264 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic31 _ _ _ Shared00.fact926 («conditional_rule.sum-d-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1265 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic31 _ _ _ Shared00.fact948 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1266 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic31 _ _ _ Shared00.fact941 («conditional_rule.sum-sober» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1267 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic31 _ _ _ Shared00.fact902 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1268 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic31 _ _ _ Shared00.fact937 («conditional_rule.sum-scott» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1269 : TopologyByExample.BSpace (sp26) :=
  propLogic24 _ _ _ Shared01.fact606 Shared00.fact905 («conditional_rule.sum-b-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1270 : TopologyByExample.CSpace (sp26) :=
  propLogic24 _ _ _ Shared01.fact616 Shared00.fact911 («conditional_rule.sum-c-space» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1271 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic24 _ _ _ Shared01.fact629 Shared00.fact921 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1272 : CompactSpace (sp26) :=
  propLogic24 _ _ _ Shared01.fact620 Shared00.fact916 («conditional_rule.sum-compact» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1273 : LocallyCompactSpace (sp26) :=
  propLogic24 _ _ _ Shared01.fact645 Shared00.fact936 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : PrespectralSpace (sp26) :=
  propLogic24 _ _ _ Shared01.fact624 Shared00.fact918 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic24 _ _ _ Shared02.fact848 Shared00.fact914 («conditional_rule.sum-coherent» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic19 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic19 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1278 : ¬(Finite (sp26)) :=
  propLogic19 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1279 : ¬(Countable (sp26)) :=
  propLogic19 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1280 : FirstCountableTopology (sp26) :=
  propLogic24 _ _ _ Shared02.fact865 Shared00.fact931 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1281 : ¬(SecondCountableTopology (sp26)) :=
  propLogic19 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1282 : BaireSpace (sp26) :=
  propLogic24 _ _ _ Shared01.fact613 Shared00.fact909 («conditional_rule.sum-baire» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1283 : T0Space (sp26) :=
  propLogic24 _ _ _ Shared02.fact902 Shared00.fact943 («conditional_rule.sum-t0» (X := (sp80)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1284 : TopologyByExample.TDSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact662 Shared03.fact1010 («conditional_rule.sum-t-d» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1285 : ¬(T1Space (sp55)) :=
  propLogic68 _ _ _ Shared03.fact1013 («conditional_rule.sum-t1» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1286 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic68 _ _ _ Shared03.fact1046 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1287 : ¬(T2Space (sp55)) :=
  propLogic68 _ _ _ Shared03.fact1057 («conditional_rule.sum-t2» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1288 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic68 _ _ _ Shared03.fact994 («conditional_rule.sum-d-space» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1289 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic68 _ _ _ Shared03.fact1007 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1290 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic68 _ _ _ Shared03.fact1008 («conditional_rule.sum-sober» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1291 : AlexandrovDiscrete (sp55) :=
  propLogic69 _ _ _ fact446 Shared03.fact989 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1292 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic68 _ _ _ Shared03.fact1042 («conditional_rule.sum-scott» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1293 : TopologyByExample.BSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact606 Shared02.fact1123 («conditional_rule.sum-b-space» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1294 : TopologyByExample.CSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact616 Shared02.fact1133 («conditional_rule.sum-c-space» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1295 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact629 Shared03.fact991 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1296 : CompactSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact620 Shared03.fact984 («conditional_rule.sum-compact» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1297 : LocallyCompactSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact645 Shared03.fact990 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1298 : PrespectralSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact624 Shared03.fact987 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1299 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic69 _ _ _ Shared02.fact848 Shared01.fact399 («conditional_rule.sum-coherent» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1300 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic66 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1301 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic68 _ _ _ Shared03.fact1062 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1302 : ¬(Finite (sp55)) :=
  propLogic68 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1303 : ¬(Countable (sp55)) :=
  propLogic68 _ _ _ Shared03.fact1039 («conditional_rule.sum-countable» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1304 : FirstCountableTopology (sp55) :=
  propLogic69 _ _ _ Shared02.fact865 Shared03.fact997 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1305 : ¬(SecondCountableTopology (sp55)) :=
  propLogic68 _ _ _ Shared03.fact1004 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1306 : BaireSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact613 Shared03.fact980 («conditional_rule.sum-baire» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1307 : T0Space (sp55) :=
  propLogic69 _ _ _ Shared02.fact902 Shared03.fact1006 («conditional_rule.sum-t0» (X := (sp80)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1308 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic68 _ _ _ Shared03.fact300 («conditional_rule.sum-t-d» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1309 : ¬(T1Space (sp65)) :=
  propLogic66 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1310 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic66 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1311 : ¬(T2Space (sp65)) :=
  propLogic66 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1312 : TopologyByExample.DSpace (sp65) :=
  propLogic69 _ _ _ Shared01.fact632 Shared03.fact462 («conditional_rule.sum-d-space» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1313 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic69 _ _ _ Shared01.fact670 Shared03.fact1530 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1314 : TopologyByExample.SoberSpace (sp65) :=
  propLogic69 _ _ _ Shared01.fact657 Shared03.fact1529 («conditional_rule.sum-sober» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1315 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic68 _ _ _ Shared03.fact1532 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1316 : TopologyByExample.ScottTopologySpace (sp65) :=
  propLogic69 _ _ _ Shared02.fact879 Shared03.fact1551 («conditional_rule.sum-scott» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1317 : TopologyByExample.BSpace (sp65) :=
  propLogic69 _ _ _ Shared01.fact606 Shared03.fact255 («conditional_rule.sum-b-space» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1318 : TopologyByExample.CSpace (sp65) :=
  propLogic69 _ _ _ Shared01.fact616 Shared03.fact256 («conditional_rule.sum-c-space» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1319 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic69 _ _ _ Shared01.fact629 Shared03.fact258 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1320 : CompactSpace (sp65) :=
  propLogic69 _ _ _ Shared01.fact620 Shared03.fact245 («conditional_rule.sum-compact» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1321 : LocallyCompactSpace (sp65) :=
  propLogic69 _ _ _ Shared01.fact645 Shared03.fact257 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1322 : PrespectralSpace (sp65) :=
  propLogic69 _ _ _ Shared01.fact624 Shared03.fact1541 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1323 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic69 _ _ _ Shared02.fact848 Shared03.fact1494 («conditional_rule.sum-coherent» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1324 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic66 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1325 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic66 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1326 : ¬(Finite (sp65)) :=
  propLogic66 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1327 : ¬(Countable (sp65)) :=
  propLogic66 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1328 : FirstCountableTopology (sp65) :=
  propLogic69 _ _ _ Shared02.fact865 Shared03.fact472 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1329 : ¬(SecondCountableTopology (sp65)) :=
  propLogic66 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1330 : BaireSpace (sp65) :=
  propLogic69 _ _ _ Shared01.fact613 Shared01.fact774 («conditional_rule.sum-baire» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1331 : T0Space (sp65) :=
  propLogic69 _ _ _ Shared02.fact902 Shared03.fact306 («conditional_rule.sum-t0» (X := (sp80)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1332 : TopologyByExample.TDSpace (sp64) :=
  propLogic69 _ _ _ Shared01.fact662 Shared03.fact713 («conditional_rule.sum-t-d» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1333 : ¬(T1Space (sp64)) :=
  propLogic66 _ _ _ Shared01.fact664 («conditional_rule.sum-t1» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1334 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic66 _ _ _ Shared01.fact644 («conditional_rule.sum-kc-space» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1335 : ¬(T2Space (sp64)) :=
  propLogic66 _ _ _ Shared01.fact666 («conditional_rule.sum-t2» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1336 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact704 («conditional_rule.sum-d-space» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1337 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact711 («conditional_rule.sum-well-filtered» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1338 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact712 («conditional_rule.sum-sober» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1339 : AlexandrovDiscrete (sp64) :=
  propLogic69 _ _ _ fact446 Shared03.fact693 («conditional_rule.sum-alexandrov» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1340 : TopologyByExample.ScottTopologySpace (sp64) :=
  propLogic69 _ _ _ Shared02.fact879 Shared03.fact708 («conditional_rule.sum-scott» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1341 : TopologyByExample.BSpace (sp64) :=
  propLogic69 _ _ _ Shared01.fact606 Shared03.fact694 («conditional_rule.sum-b-space» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1342 : TopologyByExample.CSpace (sp64) :=
  propLogic69 _ _ _ Shared01.fact616 Shared03.fact696 («conditional_rule.sum-c-space» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1343 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic69 _ _ _ Shared01.fact629 Shared03.fact702 («conditional_rule.sum-core-compact» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1344 : CompactSpace (sp64) :=
  propLogic69 _ _ _ Shared01.fact620 Shared03.fact699 («conditional_rule.sum-compact» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1345 : LocallyCompactSpace (sp64) :=
  propLogic69 _ _ _ Shared01.fact645 Shared03.fact701 («conditional_rule.sum-locally-compact» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1346 : PrespectralSpace (sp64) :=
  propLogic69 _ _ _ Shared01.fact624 Shared03.fact700 («conditional_rule.sum-compact-open-basis» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1347 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic69 _ _ _ Shared02.fact848 Shared03.fact698 («conditional_rule.sum-coherent» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1348 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic66 _ _ _ Shared01.fact633 («conditional_rule.sum-noetherian» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1349 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic66 _ _ _ Shared01.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1350 : ¬(Finite (sp64)) :=
  propLogic66 _ _ _ Shared01.fact634 («conditional_rule.sum-finite» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1351 : ¬(Countable (sp64)) :=
  propLogic66 _ _ _ Shared01.fact631 («conditional_rule.sum-countable» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1352 : FirstCountableTopology (sp64) :=
  propLogic69 _ _ _ Shared02.fact865 Shared03.fact706 («conditional_rule.sum-first-countable» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1353 : ¬(SecondCountableTopology (sp64)) :=
  propLogic66 _ _ _ Shared02.fact889 («conditional_rule.sum-second-countable» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1354 : BaireSpace (sp64) :=
  propLogic69 _ _ _ Shared01.fact613 Shared03.fact695 («conditional_rule.sum-baire» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1355 : T0Space (sp64) :=
  propLogic69 _ _ _ Shared02.fact902 Shared03.fact710 («conditional_rule.sum-t0» (X := (sp80)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1356 : TopologyByExample.CoherentSpace Bool :=
  propLogic6 _ _ Shared03.fact618 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Bool)))
private theorem fact1357 : Countable Bool :=
  propLogic6 _ _ Shared03.fact610 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
private theorem fact1358 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic30 _ _ _ Shared03.fact1412 («conditional_rule.sum-t-d» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1359 : ¬(T1Space (sp0)) :=
  propLogic30 _ _ _ Shared03.fact1424 («conditional_rule.sum-t1» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1360 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact594 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1361 : ¬(T2Space (sp0)) :=
  propLogic32 _ _ _ Shared00.fact604 («conditional_rule.sum-t2» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1362 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic30 _ _ _ Shared03.fact1409 («conditional_rule.sum-d-space» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1363 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact606 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1364 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic32 _ _ _ Shared03.fact570 («conditional_rule.sum-sober» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1365 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic32 _ _ _ Shared00.fact562 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1366 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact596 («conditional_rule.sum-scott» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1367 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact567 («conditional_rule.sum-b-space» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1368 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact570 («conditional_rule.sum-c-space» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1369 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic84 _ _ _ Shared03.fact1395 Shared03.fact550 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1370 : ¬(CompactSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact574 («conditional_rule.sum-compact» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1371 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic32 _ _ _ Shared03.fact542 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1372 : ¬(PrespectralSpace (sp0)) :=
  propLogic32 _ _ _ Shared03.fact537 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1373 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic32 _ _ _ Shared03.fact546 («conditional_rule.sum-coherent» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1374 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact595 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1375 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic32 _ _ _ Shared00.fact607 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1376 : ¬(Finite (sp0)) :=
  propLogic32 _ _ _ Shared03.fact561 («conditional_rule.sum-finite» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1377 : Countable (sp0) :=
  propLogic84 _ _ _ Shared03.fact1404 Shared03.fact553 («conditional_rule.sum-countable» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1378 : ¬(FirstCountableTopology (sp0)) :=
  propLogic32 _ _ _ Shared03.fact531 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1379 : ¬(SecondCountableTopology (sp0)) :=
  propLogic32 _ _ _ Shared00.fact597 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1380 : BaireSpace (sp0) :=
  propLogic84 _ _ _ Shared03.fact1385 Shared03.fact540 («conditional_rule.sum-baire» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1381 : T0Space (sp0) :=
  propLogic84 _ _ _ Shared03.fact1421 Shared03.fact574 («conditional_rule.sum-t0» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp75)))
private theorem fact1382 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic66 _ _ _ Shared02.fact472 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1383 : ¬(T1Space (sp2)) :=
  propLogic66 _ _ _ Shared02.fact477 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1384 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic66 _ _ _ Shared02.fact456 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1385 : ¬(T2Space (sp2)) :=
  propLogic66 _ _ _ Shared02.fact478 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1386 : TopologyByExample.DSpace (sp2) :=
  propLogic69 _ _ _ Shared02.fact447 Shared00.fact587 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1387 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic66 _ _ _ Shared02.fact481 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1388 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic66 _ _ _ Shared02.fact469 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1389 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic66 _ _ _ Shared02.fact401 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1390 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic66 _ _ _ Shared02.fact463 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1391 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic66 _ _ _ Shared02.fact404 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1392 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic66 _ _ _ Shared02.fact408 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1393 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic69 _ _ _ Shared02.fact431 Shared03.fact550 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1394 : ¬(CompactSpace (sp2)) :=
  propLogic66 _ _ _ Shared02.fact418 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1395 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic68 _ _ _ Shared03.fact542 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1396 : ¬(PrespectralSpace (sp2)) :=
  propLogic66 _ _ _ Shared02.fact422 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1397 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic66 _ _ _ Shared02.fact412 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1398 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic66 _ _ _ Shared02.fact460 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1399 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic66 _ _ _ Shared02.fact482 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1400 : ¬(Finite (sp2)) :=
  propLogic66 _ _ _ Shared02.fact450 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1401 : ¬(Countable (sp2)) :=
  propLogic66 _ _ _ Shared02.fact438 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1402 : ¬(FirstCountableTopology (sp2)) :=
  propLogic66 _ _ _ Shared02.fact453 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1403 : ¬(SecondCountableTopology (sp2)) :=
  propLogic66 _ _ _ Shared02.fact466 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1404 : BaireSpace (sp2) :=
  propLogic69 _ _ _ Shared02.fact405 Shared03.fact540 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1405 : T0Space (sp2) :=
  propLogic69 _ _ _ Shared02.fact476 Shared03.fact574 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp75)))
private theorem fact1406 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic32 _ _ _ Shared03.fact300 («conditional_rule.sum-t-d» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1407 : ¬(T1Space (sp51)) :=
  propLogic32 _ _ _ Shared03.fact1557 («conditional_rule.sum-t1» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1408 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic30 _ _ _ Shared00.fact594 («conditional_rule.sum-kc-space» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1409 : ¬(T2Space (sp51)) :=
  propLogic30 _ _ _ Shared00.fact604 («conditional_rule.sum-t2» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1410 : TopologyByExample.DSpace (sp51) :=
  propLogic84 _ _ _ Shared00.fact587 Shared03.fact462 («conditional_rule.sum-d-space» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1411 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic30 _ _ _ Shared00.fact606 («conditional_rule.sum-well-filtered» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1412 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact570 («conditional_rule.sum-sober» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1413 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic30 _ _ _ Shared00.fact562 («conditional_rule.sum-alexandrov» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1414 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic30 _ _ _ Shared00.fact596 («conditional_rule.sum-scott» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1415 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic30 _ _ _ Shared00.fact567 («conditional_rule.sum-b-space» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1416 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic30 _ _ _ Shared00.fact570 («conditional_rule.sum-c-space» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1417 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic84 _ _ _ Shared03.fact550 Shared03.fact258 («conditional_rule.sum-core-compact» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1418 : ¬(CompactSpace (sp51)) :=
  propLogic30 _ _ _ Shared00.fact574 («conditional_rule.sum-compact» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1419 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact542 («conditional_rule.sum-locally-compact» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1420 : ¬(PrespectralSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact537 («conditional_rule.sum-compact-open-basis» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1421 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact546 («conditional_rule.sum-coherent» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1422 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic30 _ _ _ Shared00.fact595 («conditional_rule.sum-noetherian» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1423 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic30 _ _ _ Shared00.fact607 («conditional_rule.sum-zero-dimensional» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1424 : ¬(Finite (sp51)) :=
  propLogic30 _ _ _ Shared03.fact561 («conditional_rule.sum-finite» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1425 : Countable (sp51) :=
  propLogic84 _ _ _ Shared03.fact553 Shared03.fact266 («conditional_rule.sum-countable» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1426 : ¬(FirstCountableTopology (sp51)) :=
  propLogic30 _ _ _ Shared03.fact531 («conditional_rule.sum-first-countable» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1427 : ¬(SecondCountableTopology (sp51)) :=
  propLogic30 _ _ _ Shared00.fact597 («conditional_rule.sum-second-countable» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1428 : BaireSpace (sp51) :=
  propLogic84 _ _ _ Shared03.fact540 Shared01.fact774 («conditional_rule.sum-baire» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1429 : T0Space (sp51) :=
  propLogic84 _ _ _ Shared03.fact574 Shared03.fact306 («conditional_rule.sum-t0» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1430 : TopologyByExample.TDSpace (sp49) :=
  propLogic84 _ _ _ Shared00.fact600 Shared03.fact713 («conditional_rule.sum-t-d» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1431 : ¬(T1Space (sp49)) :=
  propLogic32 _ _ _ Shared03.fact714 («conditional_rule.sum-t1» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1432 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic30 _ _ _ Shared00.fact594 («conditional_rule.sum-kc-space» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1433 : ¬(T2Space (sp49)) :=
  propLogic30 _ _ _ Shared00.fact604 («conditional_rule.sum-t2» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1434 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic32 _ _ _ Shared03.fact704 («conditional_rule.sum-d-space» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1435 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic30 _ _ _ Shared00.fact606 («conditional_rule.sum-well-filtered» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1436 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic30 _ _ _ Shared03.fact570 («conditional_rule.sum-sober» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1437 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic30 _ _ _ Shared00.fact562 («conditional_rule.sum-alexandrov» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1438 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic30 _ _ _ Shared00.fact596 («conditional_rule.sum-scott» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1439 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic30 _ _ _ Shared00.fact567 («conditional_rule.sum-b-space» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1440 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic30 _ _ _ Shared00.fact570 («conditional_rule.sum-c-space» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1441 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic84 _ _ _ Shared03.fact550 Shared03.fact702 («conditional_rule.sum-core-compact» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1442 : ¬(CompactSpace (sp49)) :=
  propLogic30 _ _ _ Shared00.fact574 («conditional_rule.sum-compact» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1443 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic30 _ _ _ Shared03.fact542 («conditional_rule.sum-locally-compact» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1444 : ¬(PrespectralSpace (sp49)) :=
  propLogic30 _ _ _ Shared03.fact537 («conditional_rule.sum-compact-open-basis» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1445 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic30 _ _ _ Shared03.fact546 («conditional_rule.sum-coherent» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1446 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic30 _ _ _ Shared00.fact595 («conditional_rule.sum-noetherian» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1447 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic30 _ _ _ Shared00.fact607 («conditional_rule.sum-zero-dimensional» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1448 : ¬(Finite (sp49)) :=
  propLogic30 _ _ _ Shared03.fact561 («conditional_rule.sum-finite» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1449 : Countable (sp49) :=
  propLogic84 _ _ _ Shared03.fact553 Shared03.fact703 («conditional_rule.sum-countable» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1450 : ¬(FirstCountableTopology (sp49)) :=
  propLogic30 _ _ _ Shared03.fact531 («conditional_rule.sum-first-countable» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1451 : ¬(SecondCountableTopology (sp49)) :=
  propLogic30 _ _ _ Shared00.fact597 («conditional_rule.sum-second-countable» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1452 : BaireSpace (sp49) :=
  propLogic84 _ _ _ Shared03.fact540 Shared03.fact695 («conditional_rule.sum-baire» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1453 : T0Space (sp49) :=
  propLogic84 _ _ _ Shared03.fact574 Shared03.fact710 («conditional_rule.sum-t0» (X := (sp75)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1454 : TopologyByExample.TDSpace (sp14) :=
  propLogic69 _ _ _ Shared03.fact409 Shared00.fact600 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1455 : ¬(T1Space (sp14)) :=
  propLogic66 _ _ _ Shared03.fact416 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1456 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact387 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1457 : ¬(T2Space (sp14)) :=
  propLogic66 _ _ _ Shared03.fact417 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1458 : TopologyByExample.DSpace (sp14) :=
  propLogic69 _ _ _ Shared03.fact376 Shared00.fact587 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1459 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact420 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1460 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact404 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1461 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic66 _ _ _ Shared03.fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1462 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact395 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1463 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact336 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1464 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact342 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1465 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic69 _ _ _ Shared03.fact364 Shared03.fact550 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1466 : ¬(CompactSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact350 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1467 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic68 _ _ _ Shared03.fact542 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1468 : ¬(PrespectralSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact353 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1469 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact347 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1470 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact391 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1471 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact421 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1472 : ¬(Finite (sp14)) :=
  propLogic66 _ _ _ Shared03.fact380 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1473 : ¬(Countable (sp14)) :=
  propLogic66 _ _ _ Shared03.fact369 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1474 : ¬(FirstCountableTopology (sp14)) :=
  propLogic66 _ _ _ Shared03.fact384 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1475 : ¬(SecondCountableTopology (sp14)) :=
  propLogic66 _ _ _ Shared03.fact399 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1476 : BaireSpace (sp14) :=
  propLogic69 _ _ _ Shared03.fact337 Shared03.fact540 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1477 : T0Space (sp14) :=
  propLogic69 _ _ _ Shared03.fact415 Shared03.fact574 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp75)))
private theorem fact1478 : TopologyByExample.TDSpace (sp56) :=
  propLogic84 _ _ _ Shared00.fact600 Shared02.fact1441 («conditional_rule.sum-t-d» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1479 : T1Space (sp56) :=
  propLogic84 _ _ _ Shared03.fact556 Shared03.fact520 («conditional_rule.sum-t1» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1480 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic30 _ _ _ Shared00.fact594 («conditional_rule.sum-kc-space» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1481 : ¬(T2Space (sp56)) :=
  propLogic30 _ _ _ Shared00.fact604 («conditional_rule.sum-t2» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1482 : TopologyByExample.DSpace (sp56) :=
  propLogic84 _ _ _ Shared00.fact587 Shared02.fact1430 («conditional_rule.sum-d-space» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1483 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic30 _ _ _ Shared00.fact606 («conditional_rule.sum-well-filtered» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1484 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact570 («conditional_rule.sum-sober» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1485 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic30 _ _ _ Shared00.fact562 («conditional_rule.sum-alexandrov» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1486 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic30 _ _ _ Shared00.fact596 («conditional_rule.sum-scott» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1487 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic30 _ _ _ Shared00.fact567 («conditional_rule.sum-b-space» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1488 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic30 _ _ _ Shared00.fact570 («conditional_rule.sum-c-space» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1489 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic32 _ _ _ Shared03.fact516 («conditional_rule.sum-core-compact» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1490 : ¬(CompactSpace (sp56)) :=
  propLogic30 _ _ _ Shared00.fact574 («conditional_rule.sum-compact» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1491 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact542 («conditional_rule.sum-locally-compact» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1492 : ¬(PrespectralSpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact537 («conditional_rule.sum-compact-open-basis» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1493 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact546 («conditional_rule.sum-coherent» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1494 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic30 _ _ _ Shared00.fact595 («conditional_rule.sum-noetherian» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1495 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic30 _ _ _ Shared00.fact607 («conditional_rule.sum-zero-dimensional» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1496 : ¬(Finite (sp56)) :=
  propLogic30 _ _ _ Shared03.fact561 («conditional_rule.sum-finite» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1497 : Countable (sp56) :=
  propLogic84 _ _ _ Shared03.fact553 Shared03.fact518 («conditional_rule.sum-countable» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1498 : ¬(FirstCountableTopology (sp56)) :=
  propLogic30 _ _ _ Shared03.fact531 («conditional_rule.sum-first-countable» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1499 : ¬(SecondCountableTopology (sp56)) :=
  propLogic30 _ _ _ Shared00.fact597 («conditional_rule.sum-second-countable» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1500 : BaireSpace (sp56) :=
  propLogic84 _ _ _ Shared03.fact540 Shared03.fact507 («conditional_rule.sum-baire» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1501 : T0Space (sp56) :=
  propLogic84 _ _ _ Shared03.fact574 Shared03.fact528 («conditional_rule.sum-t0» (X := (sp75)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1502 : TopologyByExample.TDSpace (sp71) :=
  propLogic84 _ _ _ Shared00.fact600 Shared03.fact405 («conditional_rule.sum-t-d» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1503 : T1Space (sp71) :=
  propLogic84 _ _ _ Shared03.fact556 Shared03.fact956 («conditional_rule.sum-t1» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1504 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic30 _ _ _ Shared00.fact594 («conditional_rule.sum-kc-space» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1505 : ¬(T2Space (sp71)) :=
  propLogic30 _ _ _ Shared00.fact604 («conditional_rule.sum-t2» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1506 : TopologyByExample.DSpace (sp71) :=
  propLogic84 _ _ _ Shared00.fact587 Shared03.fact371 («conditional_rule.sum-d-space» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1507 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic30 _ _ _ Shared00.fact606 («conditional_rule.sum-well-filtered» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1508 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic30 _ _ _ Shared03.fact570 («conditional_rule.sum-sober» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1509 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic30 _ _ _ Shared00.fact562 («conditional_rule.sum-alexandrov» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1510 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic30 _ _ _ Shared00.fact596 («conditional_rule.sum-scott» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1511 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic30 _ _ _ Shared00.fact567 («conditional_rule.sum-b-space» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1512 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic30 _ _ _ Shared00.fact570 («conditional_rule.sum-c-space» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1513 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic84 _ _ _ Shared03.fact550 Shared03.fact357 («conditional_rule.sum-core-compact» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1514 : ¬(CompactSpace (sp71)) :=
  propLogic30 _ _ _ Shared00.fact574 («conditional_rule.sum-compact» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1515 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic30 _ _ _ Shared03.fact542 («conditional_rule.sum-locally-compact» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1516 : ¬(PrespectralSpace (sp71)) :=
  propLogic30 _ _ _ Shared03.fact537 («conditional_rule.sum-compact-open-basis» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1517 : ¬(TopologyByExample.CoherentSpace (sp71)) :=
  propLogic30 _ _ _ Shared03.fact546 («conditional_rule.sum-coherent» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1518 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic30 _ _ _ Shared00.fact595 («conditional_rule.sum-noetherian» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1519 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic30 _ _ _ Shared00.fact607 («conditional_rule.sum-zero-dimensional» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1520 : ¬(Finite (sp71)) :=
  propLogic30 _ _ _ Shared03.fact561 («conditional_rule.sum-finite» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1521 : ¬(Countable (sp71)) :=
  propLogic32 _ _ _ Shared03.fact367 («conditional_rule.sum-countable» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1522 : ¬(FirstCountableTopology (sp71)) :=
  propLogic30 _ _ _ Shared03.fact531 («conditional_rule.sum-first-countable» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1523 : ¬(SecondCountableTopology (sp71)) :=
  propLogic30 _ _ _ Shared00.fact597 («conditional_rule.sum-second-countable» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1524 : BaireSpace (sp71) :=
  propLogic84 _ _ _ Shared03.fact540 Shared03.fact945 («conditional_rule.sum-baire» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1525 : T0Space (sp71) :=
  propLogic84 _ _ _ Shared03.fact574 Shared03.fact411 («conditional_rule.sum-t0» (X := (sp75)) (Y := (ℝ × ℝ)))
private theorem fact1526 : TopologyByExample.TDSpace (sp22) :=
  propLogic84 _ _ _ fact110 Shared00.fact1824 («conditional_rule.sum-t-d» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1527 : T1Space (sp22) :=
  propLogic84 _ _ _ fact111 Shared00.fact1806 («conditional_rule.sum-t1» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1528 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic30 _ _ _ fact112 («conditional_rule.sum-kc-space» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1529 : ¬(T2Space (sp22)) :=
  propLogic30 _ _ _ fact114 («conditional_rule.sum-t2» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1530 : TopologyByExample.DSpace (sp22) :=
  propLogic84 _ _ _ fact116 Shared00.fact1821 («conditional_rule.sum-d-space» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1531 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic84 _ _ _ fact118 Shared00.fact1817 («conditional_rule.sum-well-filtered» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1532 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic32 _ _ _ Shared00.fact1823 («conditional_rule.sum-sober» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1533 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic30 _ _ _ fact127 («conditional_rule.sum-alexandrov» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1534 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic30 _ _ _ fact129 («conditional_rule.sum-scott» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1535 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic30 _ _ _ fact133 («conditional_rule.sum-b-space» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1536 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic30 _ _ _ fact134 («conditional_rule.sum-c-space» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1537 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic30 _ _ _ fact136 («conditional_rule.sum-core-compact» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1538 : CompactSpace (sp22) :=
  propLogic84 _ _ _ fact138 Shared00.fact1812 («conditional_rule.sum-compact» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1539 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic30 _ _ _ fact139 («conditional_rule.sum-locally-compact» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1540 : ¬(PrespectralSpace (sp22)) :=
  propLogic30 _ _ _ fact141 («conditional_rule.sum-compact-open-basis» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1541 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic84 _ _ _ fact143 Shared00.fact1811 («conditional_rule.sum-coherent» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1542 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic30 _ _ _ fact145 («conditional_rule.sum-noetherian» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1543 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic30 _ _ _ fact147 («conditional_rule.sum-zero-dimensional» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1544 : ¬(Finite (sp22)) :=
  propLogic30 _ _ _ fact149 («conditional_rule.sum-finite» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1545 : ¬(Countable (sp22)) :=
  propLogic30 _ _ _ fact151 («conditional_rule.sum-countable» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1546 : ¬(FirstCountableTopology (sp22)) :=
  propLogic30 _ _ _ fact156 («conditional_rule.sum-first-countable» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1547 : ¬(SecondCountableTopology (sp22)) :=
  propLogic30 _ _ _ fact158 («conditional_rule.sum-second-countable» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1548 : ¬(BaireSpace (sp22)) :=
  propLogic30 _ _ _ fact160 («conditional_rule.sum-baire» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1549 : T0Space (sp22) :=
  propLogic84 _ _ _ fact162 Shared00.fact1813 («conditional_rule.sum-t0» (X := (sp76)) (Y := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
private theorem fact1550 : SecondCountableTopology (sp59) :=
  propLogic44 _ _ _ Shared02.fact627 Shared02.fact631 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (sp59)))
private theorem fact1551 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic30 _ _ _ Shared03.fact1836 («conditional_rule.sum-t-d» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1552 : ¬(T1Space (sp6)) :=
  propLogic30 _ _ _ Shared01.fact1397 («conditional_rule.sum-t1» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1553 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact633 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1554 : ¬(T2Space (sp6)) :=
  propLogic32 _ _ _ Shared02.fact642 («conditional_rule.sum-t2» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1555 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic30 _ _ _ Shared03.fact1826 («conditional_rule.sum-d-space» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1556 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact644 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1557 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact637 («conditional_rule.sum-sober» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1558 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic32 _ _ _ Shared02.fact607 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1559 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact635 («conditional_rule.sum-scott» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1560 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact610 («conditional_rule.sum-b-space» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1561 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact614 («conditional_rule.sum-c-space» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1562 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic84 _ _ _ Shared03.fact1394 Shared02.fact625 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1563 : CompactSpace (sp6) :=
  propLogic84 _ _ _ Shared01.fact1368 Shared02.fact617 («conditional_rule.sum-compact» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1564 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact613 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1565 : ¬(PrespectralSpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact609 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1566 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact616 («conditional_rule.sum-coherent» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1567 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact634 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1568 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact645 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1569 : ¬(Finite (sp6)) :=
  propLogic32 _ _ _ Shared02.fact629 («conditional_rule.sum-finite» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1570 : Countable (sp6) :=
  propLogic84 _ _ _ Shared03.fact1403 Shared02.fact627 («conditional_rule.sum-countable» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1571 : FirstCountableTopology (sp6) :=
  propLogic84 _ _ _ Shared03.fact1830 Shared02.fact631 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1572 : SecondCountableTopology (sp6) :=
  propLogic84 _ _ _ Shared03.fact1833 fact1550 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1573 : BaireSpace (sp6) :=
  propLogic84 _ _ _ Shared03.fact1384 Shared02.fact611 («conditional_rule.sum-baire» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1574 : T0Space (sp6) :=
  propLogic84 _ _ _ Shared03.fact1420 Shared02.fact640 («conditional_rule.sum-t0» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp59)))
private theorem fact1575 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact494 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1576 : ¬(T1Space (sp3)) :=
  propLogic66 _ _ _ Shared03.fact499 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1577 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact478 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1578 : ¬(T2Space (sp3)) :=
  propLogic66 _ _ _ Shared03.fact500 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1579 : TopologyByExample.DSpace (sp3) :=
  propLogic69 _ _ _ Shared03.fact465 Shared02.fact628 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1580 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact503 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1581 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact491 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1582 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic66 _ _ _ Shared03.fact428 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1583 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact485 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1584 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact434 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1585 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1586 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic69 _ _ _ Shared03.fact453 Shared02.fact625 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1587 : CompactSpace (sp3) :=
  propLogic69 _ _ _ Shared03.fact445 Shared02.fact617 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1588 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic68 _ _ _ Shared02.fact613 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1589 : ¬(PrespectralSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact448 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1590 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact441 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1591 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact481 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1592 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic66 _ _ _ Shared03.fact504 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1593 : ¬(Finite (sp3)) :=
  propLogic66 _ _ _ Shared03.fact468 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1594 : ¬(Countable (sp3)) :=
  propLogic66 _ _ _ Shared03.fact459 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1595 : FirstCountableTopology (sp3) :=
  propLogic69 _ _ _ Shared03.fact475 Shared02.fact631 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1596 : SecondCountableTopology (sp3) :=
  propLogic69 _ _ _ Shared03.fact488 fact1550 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1597 : BaireSpace (sp3) :=
  propLogic69 _ _ _ Shared03.fact435 Shared02.fact611 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1598 : T0Space (sp3) :=
  propLogic69 _ _ _ Shared03.fact498 Shared02.fact640 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp59)))
private theorem fact1599 : TopologyByExample.TDSpace (sp5) :=
  propLogic84 _ _ _ Shared01.fact1982 Shared02.fact638 («conditional_rule.sum-t-d» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1600 : ¬(T1Space (sp5)) :=
  propLogic30 _ _ _ Shared01.fact1990 («conditional_rule.sum-t1» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1601 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic32 _ _ _ Shared02.fact633 («conditional_rule.sum-kc-space» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1602 : ¬(T2Space (sp5)) :=
  propLogic32 _ _ _ Shared02.fact642 («conditional_rule.sum-t2» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1603 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic30 _ _ _ Shared01.fact1971 («conditional_rule.sum-d-space» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1604 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic32 _ _ _ Shared02.fact644 («conditional_rule.sum-well-filtered» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1605 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic32 _ _ _ Shared02.fact637 («conditional_rule.sum-sober» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1606 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic32 _ _ _ Shared02.fact607 («conditional_rule.sum-alexandrov» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1607 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic32 _ _ _ Shared02.fact635 («conditional_rule.sum-scott» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1608 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic32 _ _ _ Shared02.fact610 («conditional_rule.sum-b-space» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1609 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic32 _ _ _ Shared02.fact614 («conditional_rule.sum-c-space» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1610 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic84 _ _ _ Shared01.fact1966 Shared02.fact625 («conditional_rule.sum-core-compact» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1611 : CompactSpace (sp5) :=
  propLogic84 _ _ _ Shared01.fact1962 Shared02.fact617 («conditional_rule.sum-compact» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1612 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic32 _ _ _ Shared02.fact613 («conditional_rule.sum-locally-compact» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1613 : ¬(PrespectralSpace (sp5)) :=
  propLogic32 _ _ _ Shared02.fact609 («conditional_rule.sum-compact-open-basis» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1614 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic32 _ _ _ Shared02.fact616 («conditional_rule.sum-coherent» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1615 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic32 _ _ _ Shared02.fact634 («conditional_rule.sum-noetherian» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1616 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic32 _ _ _ Shared02.fact645 («conditional_rule.sum-zero-dimensional» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1617 : ¬(Finite (sp5)) :=
  propLogic32 _ _ _ Shared02.fact629 («conditional_rule.sum-finite» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1618 : ¬(Countable (sp5)) :=
  propLogic30 _ _ _ Shared01.fact1969 («conditional_rule.sum-countable» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1619 : FirstCountableTopology (sp5) :=
  propLogic84 _ _ _ Shared01.fact1975 Shared02.fact631 («conditional_rule.sum-first-countable» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1620 : ¬(SecondCountableTopology (sp5)) :=
  propLogic30 _ _ _ Shared01.fact1977 («conditional_rule.sum-second-countable» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1621 : BaireSpace (sp5) :=
  propLogic84 _ _ _ Shared01.fact1958 Shared02.fact611 («conditional_rule.sum-baire» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1622 : T0Space (sp5) :=
  propLogic84 _ _ _ Shared01.fact1988 Shared02.fact640 («conditional_rule.sum-t0» (X := ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp59)))
private theorem fact1623 : TopologyByExample.TDSpace (sp9) :=
  propLogic69 _ _ _ Shared01.fact225 Shared02.fact638 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1624 : ¬(T1Space (sp9)) :=
  propLogic66 _ _ _ Shared01.fact229 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1625 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact213 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1626 : ¬(T2Space (sp9)) :=
  propLogic66 _ _ _ Shared01.fact230 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1627 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact204 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1628 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact232 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1629 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact223 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1630 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic66 _ _ _ Shared01.fact174 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1631 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact219 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1632 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact176 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1633 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact182 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1634 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic69 _ _ _ Shared01.fact196 Shared02.fact625 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1635 : CompactSpace (sp9) :=
  propLogic69 _ _ _ Shared01.fact190 Shared02.fact617 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1636 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic68 _ _ _ Shared02.fact613 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1637 : ¬(PrespectralSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact192 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1638 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact185 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1639 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact216 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1640 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic66 _ _ _ Shared01.fact233 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1641 : ¬(Finite (sp9)) :=
  propLogic66 _ _ _ Shared01.fact207 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1642 : ¬(Countable (sp9)) :=
  propLogic66 _ _ _ Shared01.fact202 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1643 : FirstCountableTopology (sp9) :=
  propLogic69 _ _ _ Shared01.fact211 Shared02.fact631 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1644 : SecondCountableTopology (sp9) :=
  propLogic69 _ _ _ Shared01.fact221 fact1550 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1645 : BaireSpace (sp9) :=
  propLogic69 _ _ _ Shared01.fact177 Shared02.fact611 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1646 : T0Space (sp9) :=
  propLogic69 _ _ _ Shared01.fact228 Shared02.fact640 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp59)))
private theorem fact1647 : TopologyByExample.TDSpace (sp48) :=
  propLogic69 _ _ _ Shared02.fact638 Shared02.fact81 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (Circle)))
private theorem fact1648 : T1Space (sp48) :=
  propLogic69 _ _ _ Shared02.fact602 Shared02.fact69 («conditional_rule.sum-t1» (X := (sp59)) (Y := (Circle)))
private theorem fact1649 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic66 _ _ _ Shared02.fact633 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (Circle)))
private theorem fact1650 : ¬(T2Space (sp48)) :=
  propLogic66 _ _ _ Shared02.fact642 («conditional_rule.sum-t2» (X := (sp59)) (Y := (Circle)))
private theorem fact1651 : TopologyByExample.DSpace (sp48) :=
  propLogic69 _ _ _ Shared02.fact628 Shared02.fact88 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (Circle)))
private theorem fact1652 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic66 _ _ _ Shared02.fact644 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (Circle)))
private theorem fact1653 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic66 _ _ _ Shared02.fact637 («conditional_rule.sum-sober» (X := (sp59)) (Y := (Circle)))
private theorem fact1654 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic68 _ _ _ Shared02.fact72 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (Circle)))
private theorem fact1655 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic68 _ _ _ Shared02.fact95 («conditional_rule.sum-scott» (X := (sp59)) (Y := (Circle)))
private theorem fact1656 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic68 _ _ _ Shared02.fact77 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (Circle)))
private theorem fact1657 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic68 _ _ _ Shared02.fact82 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (Circle)))
private theorem fact1658 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic69 _ _ _ Shared02.fact625 Shared02.fact85 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (Circle)))
private theorem fact1659 : CompactSpace (sp48) :=
  propLogic69 _ _ _ Shared02.fact617 Shared02.fact74 («conditional_rule.sum-compact» (X := (sp59)) (Y := (Circle)))
private theorem fact1660 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic66 _ _ _ Shared02.fact613 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (Circle)))
private theorem fact1661 : ¬(PrespectralSpace (sp48)) :=
  propLogic68 _ _ _ Shared02.fact76 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (Circle)))
private theorem fact1662 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic66 _ _ _ Shared02.fact616 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (Circle)))
private theorem fact1663 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic68 _ _ _ Shared02.fact94 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (Circle)))
private theorem fact1664 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic68 _ _ _ Shared02.fact75 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (Circle)))
private theorem fact1665 : ¬(Finite (sp48)) :=
  propLogic68 _ _ _ Shared02.fact89 («conditional_rule.sum-finite» (X := (sp59)) (Y := (Circle)))
private theorem fact1666 : ¬(Countable (sp48)) :=
  propLogic68 _ _ _ Shared02.fact87 («conditional_rule.sum-countable» (X := (sp59)) (Y := (Circle)))
private theorem fact1667 : FirstCountableTopology (sp48) :=
  propLogic69 _ _ _ Shared02.fact631 Shared02.fact90 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (Circle)))
private theorem fact1668 : SecondCountableTopology (sp48) :=
  propLogic69 _ _ _ fact1550 Shared02.fact93 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (Circle)))
private theorem fact1669 : BaireSpace (sp48) :=
  propLogic69 _ _ _ Shared02.fact611 Shared02.fact80 («conditional_rule.sum-baire» (X := (sp59)) (Y := (Circle)))
private theorem fact1670 : T0Space (sp48) :=
  propLogic69 _ _ _ Shared02.fact640 Shared02.fact92 («conditional_rule.sum-t0» (X := (sp59)) (Y := (Circle)))
private theorem fact1671 : T1Space (sp63) :=
  propLogic2 _ _ Shared01.fact496 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1672 : TopologyByExample.TDSpace (sp63) :=
  propLogic6 _ _ fact1671 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp63)))
private theorem fact1673 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic8 _ _ Shared01.fact492 («conditional_rule.alexandroff-duplicate-kc-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1674 : ¬(T2Space (sp63)) :=
  propLogic8 _ _ Shared01.fact497 («conditional_rule.alexandroff-duplicate-t2» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1675 : TopologyByExample.DSpace (sp63) :=
  propLogic6 _ _ fact1671 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp63)))
private theorem fact1676 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic8 _ _ Shared01.fact498 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1677 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic14 _ _ Shared01.fact494 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1678 : ¬(DiscreteTopology (sp63)) :=
  propLogic8 _ _ Shared01.fact490 («conditional_rule.alexandroff-duplicate-discrete» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1679 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic16 _ _ _ fact1671 fact1678 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp63)))
private theorem fact1680 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic22 _ _ _ fact1672 fact1679 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp63)))
private theorem fact1681 : ¬(PrespectralSpace (sp63)) :=
  propLogic8 _ _ Shared01.fact486 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1682 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic1 _ _ fact1681 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp63)))
private theorem fact1683 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic35 _ _ _ fact1675 fact1677 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp63)))
private theorem fact1684 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic2 _ _ Shared01.fact487 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1685 : CompactSpace (sp63) :=
  propLogic2 _ _ Shared01.fact485 («conditional_rule.alexandroff-duplicate-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1686 : LocallyCompactSpace (sp63) :=
  propLogic2 _ _ Shared01.fact493 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1687 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  propLogic14 _ _ Shared01.fact484 («conditional_rule.alexandroff-duplicate-coherent» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1688 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic3 _ _ fact1687 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp63)))
private theorem fact1689 : ¬(CompletelyRegularSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic4 _ _ _ Shared01.fact488 Shared01.fact499 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1690 : ¬(CompletelyRegularSpace (sp63)) :=
  propLogic8 _ _ fact1689 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1691 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic3 _ _ fact1690 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp63)))
private theorem fact1692 : ¬(Finite (sp63)) :=
  propLogic8 _ _ Shared01.fact489 («conditional_rule.alexandroff-duplicate-finite» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1693 : Countable (sp63) :=
  propLogic2 _ _ Shared01.fact488 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1694 : FirstCountableTopology (sp63) :=
  propLogic18 _ _ _ Shared01.fact496 Shared01.fact491 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1695 : SecondCountableTopology (sp63) :=
  propLogic44 _ _ _ fact1693 fact1694 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (sp63)))
private theorem fact1696 : BaireSpace (sp63) :=
  propLogic5 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1697 : T0Space (sp63) :=
  propLogic2 _ _ Shared01.fact495 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1698 : TopologyByExample.TDSpace (sp74) :=
  propLogic69 _ _ _ Shared02.fact1563 Shared01.fact1353 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1699 : ¬(T1Space (sp74)) :=
  propLogic68 _ _ _ Shared01.fact1350 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1700 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic66 _ _ _ Shared01.fact591 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1701 : ¬(T2Space (sp74)) :=
  propLogic66 _ _ _ Shared01.fact598 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1702 : TopologyByExample.DSpace (sp74) :=
  propLogic69 _ _ _ Shared02.fact1547 Shared01.fact1347 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1703 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic66 _ _ _ Shared01.fact599 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1704 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic66 _ _ _ Shared01.fact582 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1705 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic66 _ _ _ Shared01.fact577 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1706 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic66 _ _ _ Shared01.fact595 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1707 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic66 _ _ _ Shared01.fact579 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1708 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic66 _ _ _ Shared01.fact583 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1709 : TopologyByExample.CoreCompactSpace (sp74) :=
  propLogic69 _ _ _ Shared02.fact1539 Shared01.fact1342 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1710 : ¬(CompactSpace (sp74)) :=
  propLogic66 _ _ _ Shared02.fact1532 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1711 : LocallyCompactSpace (sp74) :=
  propLogic69 _ _ _ Shared02.fact1553 Shared01.fact1341 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1712 : ¬(PrespectralSpace (sp74)) :=
  propLogic66 _ _ _ Shared02.fact1535 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1713 : ¬(TopologyByExample.CoherentSpace (sp74)) :=
  propLogic66 _ _ _ Shared01.fact584 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1714 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic66 _ _ _ Shared01.fact593 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1715 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic66 _ _ _ Shared01.fact600 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1716 : ¬(Finite (sp74)) :=
  propLogic66 _ _ _ Shared01.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1717 : Countable (sp74) :=
  propLogic69 _ _ _ Shared02.fact1543 Shared01.fact1343 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1718 : FirstCountableTopology (sp74) :=
  propLogic69 _ _ _ Shared01.fact590 Shared01.fact1349 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1719 : SecondCountableTopology (sp74) :=
  propLogic69 _ _ _ Shared01.fact596 Shared01.fact1348 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1720 : TopologyByExample.ScatteredSpace Prop :=
  propLogic71 _ _ _ Shared01.fact1338 Shared01.fact1344 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
private theorem fact1721 : BaireSpace Prop :=
  propLogic6 _ _ fact1720 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Prop)))
private theorem fact1722 : BaireSpace (sp74) :=
  propLogic69 _ _ _ Shared02.fact1519 fact1721 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1723 : T0Space (sp74) :=
  propLogic69 _ _ _ Shared02.fact1567 Shared01.fact1344 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1724 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic32 _ _ _ Shared03.fact300 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1725 : ¬(T1Space (sp57)) :=
  propLogic32 _ _ _ Shared03.fact1557 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1726 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic30 _ _ _ Shared01.fact591 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1727 : ¬(T2Space (sp57)) :=
  propLogic30 _ _ _ Shared01.fact598 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1728 : TopologyByExample.DSpace (sp57) :=
  propLogic84 _ _ _ Shared02.fact1547 Shared03.fact462 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1729 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic30 _ _ _ Shared01.fact599 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1730 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic30 _ _ _ Shared01.fact582 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1731 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic30 _ _ _ Shared01.fact577 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1732 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic30 _ _ _ Shared01.fact595 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1733 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic30 _ _ _ Shared01.fact579 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1734 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic30 _ _ _ Shared01.fact583 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1735 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic84 _ _ _ Shared02.fact1539 Shared03.fact258 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1736 : ¬(CompactSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact1532 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1737 : LocallyCompactSpace (sp57) :=
  propLogic84 _ _ _ Shared02.fact1553 Shared03.fact257 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1738 : ¬(PrespectralSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact1535 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1739 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic30 _ _ _ Shared01.fact584 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1740 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic30 _ _ _ Shared01.fact593 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1741 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic30 _ _ _ Shared01.fact600 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1742 : ¬(Finite (sp57)) :=
  propLogic30 _ _ _ Shared01.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1743 : Countable (sp57) :=
  propLogic84 _ _ _ Shared02.fact1543 Shared03.fact266 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1744 : FirstCountableTopology (sp57) :=
  propLogic84 _ _ _ Shared01.fact590 Shared03.fact472 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1745 : SecondCountableTopology (sp57) :=
  propLogic84 _ _ _ Shared01.fact596 Shared03.fact471 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1746 : BaireSpace (sp57) :=
  propLogic84 _ _ _ Shared02.fact1519 Shared01.fact774 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1747 : T0Space (sp57) :=
  propLogic84 _ _ _ Shared02.fact1567 Shared03.fact306 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1748 : TopologyByExample.TDSpace (sp18) :=
  propLogic84 _ _ _ Shared02.fact1565 Shared01.fact1353 («conditional_rule.sum-t-d» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1749 : ¬(T1Space (sp18)) :=
  propLogic32 _ _ _ Shared01.fact1350 («conditional_rule.sum-t1» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1750 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic32 _ _ _ Shared01.fact1352 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1751 : ¬(T2Space (sp18)) :=
  propLogic32 _ _ _ Shared01.fact1354 («conditional_rule.sum-t2» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1752 : TopologyByExample.DSpace (sp18) :=
  propLogic84 _ _ _ Shared02.fact1549 Shared01.fact1347 («conditional_rule.sum-d-space» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1753 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1571 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1754 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1562 («conditional_rule.sum-sober» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1755 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1513 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1756 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1559 («conditional_rule.sum-scott» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1757 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1518 («conditional_rule.sum-b-space» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1758 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1522 («conditional_rule.sum-c-space» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1759 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic84 _ _ _ Shared02.fact1541 Shared01.fact1342 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1760 : ¬(CompactSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1533 («conditional_rule.sum-compact» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1761 : LocallyCompactSpace (sp18) :=
  propLogic84 _ _ _ Shared02.fact1555 Shared01.fact1341 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1762 : ¬(PrespectralSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1536 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1763 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1530 («conditional_rule.sum-coherent» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1764 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1557 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1765 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic32 _ _ _ Shared01.fact1356 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1766 : ¬(Finite (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1551 («conditional_rule.sum-finite» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1767 : Countable (sp18) :=
  propLogic84 _ _ _ Shared02.fact1544 Shared01.fact1343 («conditional_rule.sum-countable» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1768 : ¬(FirstCountableTopology (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1552 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1769 : ¬(SecondCountableTopology (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1560 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1770 : BaireSpace (sp18) :=
  propLogic84 _ _ _ Shared02.fact1521 fact1721 («conditional_rule.sum-baire» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1771 : T0Space (sp18) :=
  propLogic84 _ _ _ Shared02.fact1569 Shared01.fact1344 («conditional_rule.sum-t0» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (Prop)))
private theorem fact1772 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact300 («conditional_rule.sum-t-d» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1773 : ¬(T1Space (sp12)) :=
  propLogic32 _ _ _ Shared03.fact1557 («conditional_rule.sum-t1» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1774 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact1548 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1775 : ¬(T2Space (sp12)) :=
  propLogic32 _ _ _ Shared03.fact1559 («conditional_rule.sum-t2» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1776 : TopologyByExample.DSpace (sp12) :=
  propLogic84 _ _ _ Shared02.fact1549 Shared03.fact462 («conditional_rule.sum-d-space» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1777 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact1571 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1778 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact1562 («conditional_rule.sum-sober» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1779 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic32 _ _ _ Shared03.fact1532 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1780 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact1559 («conditional_rule.sum-scott» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1781 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact1518 («conditional_rule.sum-b-space» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1782 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact1522 («conditional_rule.sum-c-space» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1783 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic84 _ _ _ Shared02.fact1541 Shared03.fact258 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1784 : ¬(CompactSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact1533 («conditional_rule.sum-compact» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1785 : LocallyCompactSpace (sp12) :=
  propLogic84 _ _ _ Shared02.fact1555 Shared03.fact257 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1786 : ¬(PrespectralSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact1536 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1787 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact1530 («conditional_rule.sum-coherent» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1788 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic30 _ _ _ Shared02.fact1557 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1789 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact1563 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1790 : ¬(Finite (sp12)) :=
  propLogic32 _ _ _ Shared03.fact1547 («conditional_rule.sum-finite» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1791 : Countable (sp12) :=
  propLogic84 _ _ _ Shared02.fact1544 Shared03.fact266 («conditional_rule.sum-countable» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1792 : ¬(FirstCountableTopology (sp12)) :=
  propLogic30 _ _ _ Shared02.fact1552 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1793 : ¬(SecondCountableTopology (sp12)) :=
  propLogic30 _ _ _ Shared02.fact1560 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1794 : BaireSpace (sp12) :=
  propLogic84 _ _ _ Shared02.fact1521 Shared01.fact774 («conditional_rule.sum-baire» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1795 : T0Space (sp12) :=
  propLogic84 _ _ _ Shared02.fact1569 Shared03.fact306 («conditional_rule.sum-t0» (X := ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1796 : TopologyByExample.TDSpace (sp53) :=
  propLogic69 _ _ _ fact1672 Shared01.fact1353 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (Prop)))
private theorem fact1797 : ¬(T1Space (sp53)) :=
  propLogic68 _ _ _ Shared01.fact1350 («conditional_rule.sum-t1» (X := (sp63)) (Y := (Prop)))
private theorem fact1798 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic66 _ _ _ fact1673 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (Prop)))
private theorem fact1799 : ¬(T2Space (sp53)) :=
  propLogic66 _ _ _ fact1674 («conditional_rule.sum-t2» (X := (sp63)) (Y := (Prop)))
private theorem fact1800 : TopologyByExample.DSpace (sp53) :=
  propLogic69 _ _ _ fact1675 Shared01.fact1347 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (Prop)))
private theorem fact1801 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic66 _ _ _ fact1676 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (Prop)))
private theorem fact1802 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic66 _ _ _ fact1677 («conditional_rule.sum-sober» (X := (sp63)) (Y := (Prop)))
private theorem fact1803 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic66 _ _ _ fact1679 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (Prop)))
private theorem fact1804 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic66 _ _ _ fact1680 («conditional_rule.sum-scott» (X := (sp63)) (Y := (Prop)))
private theorem fact1805 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic66 _ _ _ fact1682 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (Prop)))
private theorem fact1806 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic66 _ _ _ fact1683 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (Prop)))
private theorem fact1807 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic69 _ _ _ fact1684 Shared01.fact1342 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (Prop)))
private theorem fact1808 : CompactSpace (sp53) :=
  propLogic69 _ _ _ fact1685 Shared01.fact1340 («conditional_rule.sum-compact» (X := (sp63)) (Y := (Prop)))
private theorem fact1809 : LocallyCompactSpace (sp53) :=
  propLogic69 _ _ _ fact1686 Shared01.fact1341 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (Prop)))
private theorem fact1810 : ¬(PrespectralSpace (sp53)) :=
  propLogic66 _ _ _ fact1681 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (Prop)))
private theorem fact1811 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic66 _ _ _ fact1687 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (Prop)))
private theorem fact1812 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic66 _ _ _ fact1688 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (Prop)))
private theorem fact1813 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic66 _ _ _ fact1691 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (Prop)))
private theorem fact1814 : ¬(Finite (sp53)) :=
  propLogic66 _ _ _ fact1692 («conditional_rule.sum-finite» (X := (sp63)) (Y := (Prop)))
private theorem fact1815 : Countable (sp53) :=
  propLogic69 _ _ _ fact1693 Shared01.fact1343 («conditional_rule.sum-countable» (X := (sp63)) (Y := (Prop)))
private theorem fact1816 : FirstCountableTopology (sp53) :=
  propLogic69 _ _ _ fact1694 Shared01.fact1349 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (Prop)))
private theorem fact1817 : SecondCountableTopology (sp53) :=
  propLogic69 _ _ _ fact1695 Shared01.fact1348 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (Prop)))
private theorem fact1818 : BaireSpace (sp53) :=
  propLogic69 _ _ _ fact1696 fact1721 («conditional_rule.sum-baire» (X := (sp63)) (Y := (Prop)))
private theorem fact1819 : T0Space (sp53) :=
  propLogic69 _ _ _ fact1697 Shared01.fact1344 («conditional_rule.sum-t0» (X := (sp63)) (Y := (Prop)))
private theorem fact1820 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic32 _ _ _ Shared03.fact300 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1821 : ¬(T1Space (sp31)) :=
  propLogic32 _ _ _ Shared03.fact1557 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1822 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic30 _ _ _ fact1673 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1823 : ¬(T2Space (sp31)) :=
  propLogic30 _ _ _ fact1674 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1824 : TopologyByExample.DSpace (sp31) :=
  propLogic84 _ _ _ fact1675 Shared03.fact462 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1825 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic30 _ _ _ fact1676 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1826 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic30 _ _ _ fact1677 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1827 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic30 _ _ _ fact1679 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1828 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic30 _ _ _ fact1680 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1829 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic30 _ _ _ fact1682 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1830 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic30 _ _ _ fact1683 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1831 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic84 _ _ _ fact1684 Shared03.fact258 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1832 : CompactSpace (sp31) :=
  propLogic84 _ _ _ fact1685 Shared03.fact245 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1833 : LocallyCompactSpace (sp31) :=
  propLogic84 _ _ _ fact1686 Shared03.fact257 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1834 : ¬(PrespectralSpace (sp31)) :=
  propLogic30 _ _ _ fact1681 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1835 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic30 _ _ _ fact1687 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1836 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic30 _ _ _ fact1688 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1837 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic30 _ _ _ fact1691 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1838 : ¬(Finite (sp31)) :=
  propLogic30 _ _ _ fact1692 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1839 : Countable (sp31) :=
  propLogic84 _ _ _ fact1693 Shared03.fact266 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1840 : FirstCountableTopology (sp31) :=
  propLogic84 _ _ _ fact1694 Shared03.fact472 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1841 : SecondCountableTopology (sp31) :=
  propLogic84 _ _ _ fact1695 Shared03.fact471 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1842 : BaireSpace (sp31) :=
  propLogic84 _ _ _ fact1696 Shared01.fact774 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1843 : T0Space (sp31) :=
  propLogic84 _ _ _ fact1697 Shared03.fact306 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1844 : TopologyByExample.TDSpace (sp13) :=
  propLogic69 _ _ _ fact1672 Shared02.fact1564 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1845 : T1Space (sp13) :=
  propLogic69 _ _ _ fact1671 Shared02.fact1523 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1846 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic68 _ _ _ Shared00.fact33 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1847 : ¬(T2Space (sp13)) :=
  propLogic68 _ _ _ Shared02.fact1528 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1848 : TopologyByExample.DSpace (sp13) :=
  propLogic69 _ _ _ fact1675 Shared02.fact1548 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1849 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic68 _ _ _ Shared02.fact1570 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1850 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic68 _ _ _ Shared02.fact1561 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1851 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic68 _ _ _ Shared02.fact1512 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1852 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic68 _ _ _ Shared02.fact1558 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1853 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic68 _ _ _ Shared02.fact1517 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1854 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic68 _ _ _ Shared02.fact1516 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1855 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic69 _ _ _ fact1684 Shared02.fact1540 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1856 : CompactSpace (sp13) :=
  propLogic69 _ _ _ fact1685 Shared00.fact20 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1857 : LocallyCompactSpace (sp13) :=
  propLogic69 _ _ _ fact1686 Shared02.fact1554 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1858 : ¬(PrespectralSpace (sp13)) :=
  propLogic66 _ _ _ fact1681 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1859 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic68 _ _ _ Shared02.fact1529 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1860 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic68 _ _ _ Shared02.fact1556 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1861 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic68 _ _ _ Shared00.fact43 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1862 : ¬(Finite (sp13)) :=
  propLogic68 _ _ _ Shared02.fact1550 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1863 : Countable (sp13) :=
  propLogic69 _ _ _ fact1693 Shared02.fact1514 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1864 : ¬(FirstCountableTopology (sp13)) :=
  propLogic68 _ _ _ Shared02.fact1511 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1865 : ¬(SecondCountableTopology (sp13)) :=
  propLogic68 _ _ _ Shared02.fact1515 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1866 : BaireSpace (sp13) :=
  propLogic69 _ _ _ fact1696 Shared02.fact1520 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1867 : T0Space (sp13) :=
  propLogic69 _ _ _ fact1697 Shared02.fact1568 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1868 : TopologyByExample.TDSpace (sp10) :=
  propLogic84 _ _ _ fact1844 Shared01.fact1353 («conditional_rule.sum-t-d» (X := (sp13)) (Y := (Prop)))
private theorem fact1869 : ¬(T1Space (sp10)) :=
  propLogic32 _ _ _ Shared01.fact1350 («conditional_rule.sum-t1» (X := (sp13)) (Y := (Prop)))
private theorem fact1870 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact1352 («conditional_rule.sum-kc-space» (X := (sp13)) (Y := (Prop)))
private theorem fact1871 : ¬(T2Space (sp10)) :=
  propLogic32 _ _ _ Shared01.fact1354 («conditional_rule.sum-t2» (X := (sp13)) (Y := (Prop)))
private theorem fact1872 : TopologyByExample.DSpace (sp10) :=
  propLogic84 _ _ _ fact1848 Shared01.fact1347 («conditional_rule.sum-d-space» (X := (sp13)) (Y := (Prop)))
private theorem fact1873 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic30 _ _ _ fact1849 («conditional_rule.sum-well-filtered» (X := (sp13)) (Y := (Prop)))
private theorem fact1874 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic30 _ _ _ fact1850 («conditional_rule.sum-sober» (X := (sp13)) (Y := (Prop)))
private theorem fact1875 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic30 _ _ _ fact1851 («conditional_rule.sum-alexandrov» (X := (sp13)) (Y := (Prop)))
private theorem fact1876 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic30 _ _ _ fact1852 («conditional_rule.sum-scott» (X := (sp13)) (Y := (Prop)))
private theorem fact1877 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic30 _ _ _ fact1853 («conditional_rule.sum-b-space» (X := (sp13)) (Y := (Prop)))
private theorem fact1878 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic30 _ _ _ fact1854 («conditional_rule.sum-c-space» (X := (sp13)) (Y := (Prop)))
private theorem fact1879 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic84 _ _ _ fact1855 Shared01.fact1342 («conditional_rule.sum-core-compact» (X := (sp13)) (Y := (Prop)))
private theorem fact1880 : CompactSpace (sp10) :=
  propLogic84 _ _ _ fact1856 Shared01.fact1340 («conditional_rule.sum-compact» (X := (sp13)) (Y := (Prop)))
private theorem fact1881 : LocallyCompactSpace (sp10) :=
  propLogic84 _ _ _ fact1857 Shared01.fact1341 («conditional_rule.sum-locally-compact» (X := (sp13)) (Y := (Prop)))
private theorem fact1882 : ¬(PrespectralSpace (sp10)) :=
  propLogic30 _ _ _ fact1858 («conditional_rule.sum-compact-open-basis» (X := (sp13)) (Y := (Prop)))
private theorem fact1883 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic30 _ _ _ fact1859 («conditional_rule.sum-coherent» (X := (sp13)) (Y := (Prop)))
private theorem fact1884 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic30 _ _ _ fact1860 («conditional_rule.sum-noetherian» (X := (sp13)) (Y := (Prop)))
private theorem fact1885 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic32 _ _ _ Shared01.fact1356 («conditional_rule.sum-zero-dimensional» (X := (sp13)) (Y := (Prop)))
private theorem fact1886 : ¬(Finite (sp10)) :=
  propLogic30 _ _ _ fact1862 («conditional_rule.sum-finite» (X := (sp13)) (Y := (Prop)))
private theorem fact1887 : Countable (sp10) :=
  propLogic84 _ _ _ fact1863 Shared01.fact1343 («conditional_rule.sum-countable» (X := (sp13)) (Y := (Prop)))
private theorem fact1888 : ¬(FirstCountableTopology (sp10)) :=
  propLogic30 _ _ _ fact1864 («conditional_rule.sum-first-countable» (X := (sp13)) (Y := (Prop)))
private theorem fact1889 : ¬(SecondCountableTopology (sp10)) :=
  propLogic30 _ _ _ fact1865 («conditional_rule.sum-second-countable» (X := (sp13)) (Y := (Prop)))
private theorem fact1890 : BaireSpace (sp10) :=
  propLogic84 _ _ _ fact1866 fact1721 («conditional_rule.sum-baire» (X := (sp13)) (Y := (Prop)))
private theorem fact1891 : T0Space (sp10) :=
  propLogic84 _ _ _ fact1867 Shared01.fact1344 («conditional_rule.sum-t0» (X := (sp13)) (Y := (Prop)))
private theorem fact1892 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic32 _ _ _ Shared03.fact300 («conditional_rule.sum-t-d» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1893 : ¬(T1Space (sp4)) :=
  propLogic32 _ _ _ Shared03.fact1557 («conditional_rule.sum-t1» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1894 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic32 _ _ _ Shared03.fact1548 («conditional_rule.sum-kc-space» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1895 : ¬(T2Space (sp4)) :=
  propLogic32 _ _ _ Shared03.fact1559 («conditional_rule.sum-t2» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1896 : TopologyByExample.DSpace (sp4) :=
  propLogic84 _ _ _ fact1848 Shared03.fact462 («conditional_rule.sum-d-space» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1897 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic30 _ _ _ fact1849 («conditional_rule.sum-well-filtered» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1898 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic30 _ _ _ fact1850 («conditional_rule.sum-sober» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1899 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic32 _ _ _ Shared03.fact1532 («conditional_rule.sum-alexandrov» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1900 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic30 _ _ _ fact1852 («conditional_rule.sum-scott» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1901 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic30 _ _ _ fact1853 («conditional_rule.sum-b-space» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1902 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic30 _ _ _ fact1854 («conditional_rule.sum-c-space» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1903 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic84 _ _ _ fact1855 Shared03.fact258 («conditional_rule.sum-core-compact» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1904 : CompactSpace (sp4) :=
  propLogic84 _ _ _ fact1856 Shared03.fact245 («conditional_rule.sum-compact» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1905 : LocallyCompactSpace (sp4) :=
  propLogic84 _ _ _ fact1857 Shared03.fact257 («conditional_rule.sum-locally-compact» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1906 : ¬(PrespectralSpace (sp4)) :=
  propLogic30 _ _ _ fact1858 («conditional_rule.sum-compact-open-basis» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1907 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic30 _ _ _ fact1859 («conditional_rule.sum-coherent» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1908 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic30 _ _ _ fact1860 («conditional_rule.sum-noetherian» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1909 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic32 _ _ _ Shared03.fact1563 («conditional_rule.sum-zero-dimensional» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1910 : ¬(Finite (sp4)) :=
  propLogic32 _ _ _ Shared03.fact1547 («conditional_rule.sum-finite» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1911 : Countable (sp4) :=
  propLogic84 _ _ _ fact1863 Shared03.fact266 («conditional_rule.sum-countable» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1912 : ¬(FirstCountableTopology (sp4)) :=
  propLogic30 _ _ _ fact1864 («conditional_rule.sum-first-countable» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1913 : ¬(SecondCountableTopology (sp4)) :=
  propLogic30 _ _ _ fact1865 («conditional_rule.sum-second-countable» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1914 : BaireSpace (sp4) :=
  propLogic84 _ _ _ fact1866 Shared01.fact774 («conditional_rule.sum-baire» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1915 : T0Space (sp4) :=
  propLogic84 _ _ _ fact1867 Shared03.fact306 («conditional_rule.sum-t0» (X := (sp13)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1916 : T1Space (sp69) :=
  propLogic2 _ _ Shared03.fact1484 («conditional_rule.alexandroff-duplicate-t1» (X := (sp82)))
private theorem fact1917 : TopologyByExample.TDSpace (sp69) :=
  propLogic6 _ _ fact1916 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp69)))
private theorem fact1918 : TopologyByExample.KCSpace (sp69) :=
  propLogic2 _ _ Shared03.fact1496 («conditional_rule.alexandroff-duplicate-kc-space» (X := (sp82)))
private theorem fact1919 : ¬(T2Space (sp69)) :=
  propLogic8 _ _ Shared02.fact682 («conditional_rule.alexandroff-duplicate-t2» (X := (sp82)))
private theorem fact1920 : TopologyByExample.DSpace (sp69) :=
  propLogic6 _ _ fact1916 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp69)))
private theorem fact1921 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic2 _ _ Shared03.fact1503 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (sp82)))
private theorem fact1922 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic14 _ _ Shared03.fact1524 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (sp82)))
private theorem fact1923 : ¬(FirstCountableTopology (sp69)) :=
  propLogic0 _ _ _ Shared03.fact1514 («conditional_rule.alexandroff-duplicate-first-countable» (X := (sp82)))
private theorem fact1924 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic1 _ _ fact1923 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp69)))
private theorem fact1925 : Countable (sp69) :=
  propLogic2 _ _ Shared03.fact1506 («conditional_rule.alexandroff-duplicate-countable» (X := (sp82)))
private theorem fact1926 : ¬(SequentialSpace (sp69)) :=
  propLogic8 _ _ Shared03.fact1519 («conditional_rule.alexandroff-duplicate-sequential» (X := (sp82)))
private theorem fact1927 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic26 _ _ _ fact1925 fact1926 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (sp69)))
private theorem fact1928 : ¬(PrespectralSpace (sp69)) :=
  propLogic8 _ _ Shared03.fact1501 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (sp82)))
private theorem fact1929 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic1 _ _ fact1928 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp69)))
private theorem fact1930 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic8 _ _ Shared03.fact1489 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (sp82)))
private theorem fact1931 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic1 _ _ fact1930 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp69)))
private theorem fact1932 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic8 _ _ Shared03.fact1504 («conditional_rule.alexandroff-duplicate-core-compact» (X := (sp82)))
private theorem fact1933 : ¬(CompactSpace (sp69)) :=
  propLogic8 _ _ Shared03.fact1499 («conditional_rule.alexandroff-duplicate-compact» (X := (sp82)))
private theorem fact1934 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic6 _ _ fact1918 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp69)))
private theorem fact1935 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic3 _ _ fact1933 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (sp69)))
private theorem fact1936 : ¬(CompletelyRegularSpace (sp69)) :=
  propLogic8 _ _ Shared02.fact668 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (sp82)))
private theorem fact1937 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic3 _ _ fact1936 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp69)))
private theorem fact1938 : ¬(Finite (sp69)) :=
  propLogic8 _ _ Shared03.fact1510 («conditional_rule.alexandroff-duplicate-finite» (X := (sp82)))
private theorem fact1939 : ¬(SecondCountableTopology (sp69)) :=
  propLogic3 _ _ fact1923 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp69)))
private theorem fact1940 : BaireSpace (sp69) :=
  propLogic5 _ («conditional_rule.alexandroff-duplicate-baire» (X := (sp82)))
private theorem fact1941 : T0Space (sp69) :=
  propLogic2 _ _ Shared03.fact1527 («conditional_rule.alexandroff-duplicate-t0» (X := (sp82)))
private theorem fact1942 : TopologyByExample.TDSpace (sp8) :=
  propLogic84 _ _ _ fact1748 Shared03.fact713 («conditional_rule.sum-t-d» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1943 : ¬(T1Space (sp8)) :=
  propLogic32 _ _ _ Shared03.fact714 («conditional_rule.sum-t1» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1944 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic32 _ _ _ Shared03.fact707 («conditional_rule.sum-kc-space» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1945 : ¬(T2Space (sp8)) :=
  propLogic32 _ _ _ Shared03.fact715 («conditional_rule.sum-t2» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1946 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic32 _ _ _ Shared03.fact704 («conditional_rule.sum-d-space» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1947 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic32 _ _ _ Shared03.fact711 («conditional_rule.sum-well-filtered» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1948 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic32 _ _ _ Shared03.fact712 («conditional_rule.sum-sober» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1949 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic30 _ _ _ fact1755 («conditional_rule.sum-alexandrov» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1950 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic30 _ _ _ fact1756 («conditional_rule.sum-scott» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1951 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic30 _ _ _ fact1757 («conditional_rule.sum-b-space» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1952 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic30 _ _ _ fact1758 («conditional_rule.sum-c-space» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1953 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic84 _ _ _ fact1759 Shared03.fact702 («conditional_rule.sum-core-compact» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1954 : ¬(CompactSpace (sp8)) :=
  propLogic30 _ _ _ fact1760 («conditional_rule.sum-compact» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1955 : LocallyCompactSpace (sp8) :=
  propLogic84 _ _ _ fact1761 Shared03.fact701 («conditional_rule.sum-locally-compact» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1956 : ¬(PrespectralSpace (sp8)) :=
  propLogic30 _ _ _ fact1762 («conditional_rule.sum-compact-open-basis» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1957 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic30 _ _ _ fact1763 («conditional_rule.sum-coherent» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1958 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic30 _ _ _ fact1764 («conditional_rule.sum-noetherian» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1959 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic32 _ _ _ Shared03.fact717 («conditional_rule.sum-zero-dimensional» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1960 : ¬(Finite (sp8)) :=
  propLogic32 _ _ _ Shared03.fact705 («conditional_rule.sum-finite» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1961 : Countable (sp8) :=
  propLogic84 _ _ _ fact1767 Shared03.fact703 («conditional_rule.sum-countable» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1962 : ¬(FirstCountableTopology (sp8)) :=
  propLogic30 _ _ _ fact1768 («conditional_rule.sum-first-countable» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1963 : ¬(SecondCountableTopology (sp8)) :=
  propLogic30 _ _ _ fact1769 («conditional_rule.sum-second-countable» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1964 : BaireSpace (sp8) :=
  propLogic84 _ _ _ fact1770 Shared03.fact695 («conditional_rule.sum-baire» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1965 : T0Space (sp8) :=
  propLogic84 _ _ _ fact1771 Shared03.fact710 («conditional_rule.sum-t0» (X := (sp18)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1966 : TopologyByExample.TDSpace (sp45) :=
  propLogic84 _ _ _ fact1698 Shared03.fact713 («conditional_rule.sum-t-d» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1967 : ¬(T1Space (sp45)) :=
  propLogic32 _ _ _ Shared03.fact714 («conditional_rule.sum-t1» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1968 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic32 _ _ _ Shared03.fact707 («conditional_rule.sum-kc-space» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1969 : ¬(T2Space (sp45)) :=
  propLogic32 _ _ _ Shared03.fact715 («conditional_rule.sum-t2» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1970 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic32 _ _ _ Shared03.fact704 («conditional_rule.sum-d-space» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1971 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic32 _ _ _ Shared03.fact711 («conditional_rule.sum-well-filtered» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1972 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic32 _ _ _ Shared03.fact712 («conditional_rule.sum-sober» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1973 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic30 _ _ _ fact1705 («conditional_rule.sum-alexandrov» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1974 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic30 _ _ _ fact1706 («conditional_rule.sum-scott» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1975 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic30 _ _ _ fact1707 («conditional_rule.sum-b-space» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1976 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic30 _ _ _ fact1708 («conditional_rule.sum-c-space» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1977 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic84 _ _ _ fact1709 Shared03.fact702 («conditional_rule.sum-core-compact» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1978 : ¬(CompactSpace (sp45)) :=
  propLogic30 _ _ _ fact1710 («conditional_rule.sum-compact» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1979 : LocallyCompactSpace (sp45) :=
  propLogic84 _ _ _ fact1711 Shared03.fact701 («conditional_rule.sum-locally-compact» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1980 : ¬(PrespectralSpace (sp45)) :=
  propLogic30 _ _ _ fact1712 («conditional_rule.sum-compact-open-basis» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1981 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic30 _ _ _ fact1713 («conditional_rule.sum-coherent» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1982 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic30 _ _ _ fact1714 («conditional_rule.sum-noetherian» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1983 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic32 _ _ _ Shared03.fact717 («conditional_rule.sum-zero-dimensional» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1984 : ¬(Finite (sp45)) :=
  propLogic32 _ _ _ Shared03.fact705 («conditional_rule.sum-finite» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1985 : Countable (sp45) :=
  propLogic84 _ _ _ fact1717 Shared03.fact703 («conditional_rule.sum-countable» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1986 : FirstCountableTopology (sp45) :=
  propLogic84 _ _ _ fact1718 Shared03.fact706 («conditional_rule.sum-first-countable» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1987 : SecondCountableTopology (sp45) :=
  propLogic84 _ _ _ fact1719 Shared03.fact709 («conditional_rule.sum-second-countable» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1988 : BaireSpace (sp45) :=
  propLogic84 _ _ _ fact1722 Shared03.fact695 («conditional_rule.sum-baire» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1989 : T0Space (sp45) :=
  propLogic84 _ _ _ fact1723 Shared03.fact710 («conditional_rule.sum-t0» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1990 : TopologyByExample.TDSpace (sp1) :=
  propLogic69 _ _ _ Shared00.fact249 fact1672 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact1991 : ¬(T1Space (sp1)) :=
  propLogic66 _ _ _ Shared00.fact253 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact1992 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic66 _ _ _ Shared00.fact223 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact1993 : ¬(T2Space (sp1)) :=
  propLogic66 _ _ _ Shared00.fact254 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact1994 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic66 _ _ _ Shared00.fact214 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact1995 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic66 _ _ _ Shared00.fact257 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact1996 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic66 _ _ _ Shared00.fact240 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact1997 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic66 _ _ _ Shared00.fact178 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact1998 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic66 _ _ _ Shared00.fact233 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact1999 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic66 _ _ _ Shared00.fact183 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2000 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic66 _ _ _ Shared00.fact187 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2001 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic69 _ _ _ Shared00.fact205 fact1684 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2002 : CompactSpace (sp1) :=
  propLogic69 _ _ _ Shared00.fact196 fact1685 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2003 : LocallyCompactSpace (sp1) :=
  propLogic69 _ _ _ Shared00.fact226 fact1686 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2004 : ¬(PrespectralSpace (sp1)) :=
  propLogic68 _ _ _ fact1681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2005 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic66 _ _ _ Shared00.fact190 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2006 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic66 _ _ _ Shared00.fact229 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2007 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic66 _ _ _ Shared00.fact258 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2008 : ¬(Finite (sp1)) :=
  propLogic66 _ _ _ Shared00.fact217 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2009 : Countable (sp1) :=
  propLogic69 _ _ _ Shared00.fact210 fact1693 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2010 : ¬(FirstCountableTopology (sp1)) :=
  propLogic66 _ _ _ Shared00.fact220 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2011 : ¬(SecondCountableTopology (sp1)) :=
  propLogic66 _ _ _ Shared00.fact237 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2012 : BaireSpace (sp1) :=
  propLogic69 _ _ _ Shared00.fact184 fact1696 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2013 : T0Space (sp1) :=
  propLogic69 _ _ _ Shared00.fact252 fact1697 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp63)))
private theorem fact2014 : TopologyByExample.TDSpace (sp7) :=
  propLogic69 _ _ _ Shared02.fact242 fact1672 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2015 : ¬(T1Space (sp7)) :=
  propLogic66 _ _ _ Shared02.fact246 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2016 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic66 _ _ _ Shared02.fact223 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2017 : ¬(T2Space (sp7)) :=
  propLogic66 _ _ _ Shared02.fact247 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2018 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic66 _ _ _ Shared02.fact214 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2019 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic66 _ _ _ Shared02.fact249 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2020 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic66 _ _ _ Shared02.fact239 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2021 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic66 _ _ _ Shared02.fact181 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2022 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic66 _ _ _ Shared02.fact231 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2023 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic66 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2024 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic66 _ _ _ Shared02.fact189 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2025 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic69 _ _ _ Shared02.fact205 fact1684 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2026 : CompactSpace (sp7) :=
  propLogic69 _ _ _ Shared02.fact197 fact1685 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2027 : LocallyCompactSpace (sp7) :=
  propLogic69 _ _ _ Shared02.fact225 fact1686 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2028 : ¬(PrespectralSpace (sp7)) :=
  propLogic68 _ _ _ fact1681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2029 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic66 _ _ _ Shared02.fact192 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2030 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic66 _ _ _ Shared02.fact228 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2031 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic66 _ _ _ Shared02.fact250 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2032 : ¬(Finite (sp7)) :=
  propLogic66 _ _ _ Shared02.fact217 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2033 : Countable (sp7) :=
  propLogic69 _ _ _ Shared02.fact211 fact1693 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2034 : FirstCountableTopology (sp7) :=
  propLogic69 _ _ _ Shared02.fact221 fact1694 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2035 : SecondCountableTopology (sp7) :=
  propLogic69 _ _ _ Shared02.fact234 fact1695 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2036 : BaireSpace (sp7) :=
  propLogic69 _ _ _ Shared02.fact187 fact1696 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
private theorem fact2037 : T0Space (sp7) :=
  propLogic69 _ _ _ Shared02.fact245 fact1697 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) (Y := (sp63)))
-- 10000000000111100000000: sum(fort-two-to-c, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact18, fact20, fact23, fact24, fact29, fact30, fact31, fact36, fact37, fact44, fact45, fact48, fact49, fact50, fact51, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (30721 : Nat).testBit i.val) :=
  Core.mk_realises 30721 (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact18) (dec_false fact20) (dec_false fact23) (dec_false fact24) (dec_true fact29) (dec_true fact30) (dec_true fact31) (dec_true fact36) (dec_false fact37) (dec_false fact44) (dec_false fact45) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30721 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact53, realises52⟩
-- 11001110000000010000000: sum(erdos-space, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact58, fact59, fact60, fact61, fact63, fact66, fact68, fact72, fact74, fact77, fact84, fact86, fact88, fact89, fact90, fact92, fact94, fact95, fact97, fact99, fact100, fact101, fact105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (32883 : Nat).testBit i.val) :=
  Core.mk_realises 32883 (dec_true fact58) (dec_true fact59) (dec_false fact60) (dec_false fact61) (dec_true fact63) (dec_true fact66) (dec_true fact68) (dec_false fact72) (dec_false fact74) (dec_false fact77) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact92) (dec_false fact94) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32883 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact107, realises70⟩
-- 11001110000010010000000: sum(opc-arens-fort, one-point-compactification(erdos-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) := ⟨fact110, fact111, fact112, fact114, fact116, fact118, fact120, fact127, fact129, fact133, fact134, fact136, fact138, fact139, fact141, fact143, fact145, fact147, fact149, fact151, fact156, fact158, fact160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) = (fun i ↦ (36979 : Nat).testBit i.val) :=
  Core.mk_realises 36979 (dec_true fact110) (dec_true fact111) (dec_false fact112) (dec_false fact114) (dec_true fact116) (dec_true fact118) (dec_true fact120) (dec_false fact127) (dec_false fact129) (dec_false fact133) (dec_false fact134) (dec_false fact136) (dec_true fact138) (dec_false fact139) (dec_false fact141) (dec_true fact143) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact156) (dec_false fact158) (dec_false fact160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36979 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))), inferInstance, fact162, realises85⟩
-- 11101110000010010000000: one-point-compactification(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (TopologyByExample.TDSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (T1Space (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.KCSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(T2Space (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(FirstCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(SecondCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(BaireSpace (OnePoint (TopologyByExample.ErdosSpace)))) := ⟨fact109, fact108, fact153, fact113, fact115, fact117, fact119, fact126, fact128, fact132, fact131, fact135, fact137, fact130, fact140, fact142, fact144, fact146, fact148, fact150, fact155, fact157, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (OnePoint (TopologyByExample.ErdosSpace)) = (fun i ↦ (36983 : Nat).testBit i.val) :=
  Core.mk_realises 36983 (dec_true fact109) (dec_true fact108) (dec_true fact153) (dec_false fact113) (dec_true fact115) (dec_true fact117) (dec_true fact119) (dec_false fact126) (dec_false fact128) (dec_false fact132) (dec_false fact131) (dec_false fact135) (dec_true fact137) (dec_false fact130) (dec_false fact140) (dec_true fact142) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_false fact155) (dec_false fact157) (dec_false fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36983 : Nat).testBit i.val) :=
  ⟨(OnePoint (TopologyByExample.ErdosSpace)), inferInstance, fact161, realises86⟩
-- 00000000000111110000000: sum(either-or, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63488 : Nat).testBit i.val) :=
  Core.mk_realises 63488 (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_true fact175) (dec_true fact176) (dec_true fact177) (dec_true fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63488 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact186, realises114⟩
-- 00001000000111110000000: sum(either-or, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63504 : Nat).testBit i.val) :=
  Core.mk_realises 63504 (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_true fact199) (dec_true fact200) (dec_true fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact210, realises116⟩
-- 10001000000111110000000: sum(either-or, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (63505 : Nat).testBit i.val) :=
  Core.mk_realises 63505 (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_true fact222) (dec_true fact223) (dec_true fact224) (dec_true fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63505 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact234, realises117⟩
-- 11111110000000010100000: finite-support-ordinal-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T1Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T2Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) := ⟨fact237, fact236, fact238, fact235, fact239, fact240, fact241, fact244, fact245, fact247, fact246, fact252, fact253, fact251, fact254, fact255, fact256, fact257, fact258, fact261, fact264, fact265, fact250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow (TopologyByExample.FiniteSupportOrdinalPower.Space) = (fun i ↦ (163967 : Nat).testBit i.val) :=
  Core.mk_realises 163967 (dec_true fact237) (dec_true fact236) (dec_true fact238) (dec_true fact235) (dec_true fact239) (dec_true fact240) (dec_true fact241) (dec_false fact244) (dec_false fact245) (dec_false fact247) (dec_false fact246) (dec_false fact252) (dec_false fact253) (dec_false fact251) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact261) (dec_false fact264) (dec_false fact265) (dec_false fact250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (163967 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FiniteSupportOrdinalPower.Space), inferInstance, fact266, realises130⟩
-- 11101100000000010001000: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared02.fact681, Shared03.fact1484, Shared03.fact1496, Shared02.fact682, Shared03.fact1508, Shared03.fact1503, Shared03.fact1524, Shared03.fact1487, Shared03.fact1520, Shared03.fact1491, Shared03.fact1490, Shared03.fact1504, Shared03.fact1499, Shared03.fact1489, Shared03.fact1501, Shared03.fact1497, Shared03.fact1517, Shared02.fact684, Shared03.fact1510, Shared03.fact1506, Shared03.fact1514, Shared03.fact1522, Shared02.fact660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared02.fact681) (dec_true Shared03.fact1484) (dec_true Shared03.fact1496) (dec_false Shared02.fact682) (dec_true Shared03.fact1508) (dec_true Shared03.fact1503) (dec_false Shared03.fact1524) (dec_false Shared03.fact1487) (dec_false Shared03.fact1520) (dec_false Shared03.fact1491) (dec_false Shared03.fact1490) (dec_false Shared03.fact1504) (dec_false Shared03.fact1499) (dec_false Shared03.fact1489) (dec_false Shared03.fact1501) (dec_true Shared03.fact1497) (dec_false Shared03.fact1517) (dec_false Shared02.fact684) (dec_false Shared03.fact1510) (dec_true Shared03.fact1506) (dec_false Shared03.fact1514) (dec_false Shared03.fact1522) (dec_false Shared02.fact660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared03.fact1527, realises174⟩
-- 10001100000010010001000: open-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared02.fact842, Shared02.fact844, Shared02.fact836, Shared02.fact845, Shared02.fact833, Shared02.fact846, Shared02.fact841, Shared02.fact825, Shared02.fact839, Shared02.fact826, Shared02.fact828, Shared02.fact831, fact267, Shared02.fact837, Shared02.fact830, Shared02.fact829, Shared02.fact838, Shared02.fact847, Shared02.fact834, Shared02.fact832, Shared02.fact835, Shared02.fact840, Shared02.fact827⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared02.fact842) (dec_false Shared02.fact844) (dec_false Shared02.fact836) (dec_false Shared02.fact845) (dec_true Shared02.fact833) (dec_true Shared02.fact846) (dec_false Shared02.fact841) (dec_false Shared02.fact825) (dec_false Shared02.fact839) (dec_false Shared02.fact826) (dec_false Shared02.fact828) (dec_false Shared02.fact831) (dec_true fact267) (dec_false Shared02.fact837) (dec_false Shared02.fact830) (dec_true Shared02.fact829) (dec_false Shared02.fact838) (dec_false Shared02.fact847) (dec_false Shared02.fact834) (dec_true Shared02.fact832) (dec_false Shared02.fact835) (dec_false Shared02.fact840) (dec_false Shared02.fact827)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared02.fact843, realises188⟩
-- 10000000000111000000100: sum(either-or, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared01.fact1503, Shared01.fact1505, fact268, fact269, Shared01.fact1500, fact270, fact271, fact272, fact273, fact274, fact275, Shared01.fact1498, Shared01.fact1497, fact276, fact277, fact278, fact279, fact280, fact281, Shared01.fact1499, Shared01.fact1501, Shared01.fact1502, fact282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  Core.mk_realises 1062913 (dec_true Shared01.fact1503) (dec_false Shared01.fact1505) (dec_false fact268) (dec_false fact269) (dec_false Shared01.fact1500) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_true Shared01.fact1498) (dec_true Shared01.fact1497) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false Shared01.fact1499) (dec_true Shared01.fact1501) (dec_false Shared01.fact1502) (dec_false fact282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared01.fact1504, realises236⟩
-- 10000000000111100000100: sum(either-or, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness254 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises254 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  Core.mk_realises 1079297 (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_true fact295) (dec_true fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact306, realises254⟩
-- 00001000000111100000100: sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness255 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact307, fact308, fact309, fact310, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact320, fact322, fact324, fact326, fact331, fact333, fact334, fact335, fact337, fact339, fact341, fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises255 : Core.studyRow (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  Core.mk_realises 1079312 (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact320) (dec_true fact322) (dec_true fact324) (dec_true fact326) (dec_false fact331) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact337) (dec_true fact339) (dec_false fact341) (dec_false fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact344, realises255⟩
-- 10001000000111100000100: sum(either-or, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness256 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises256 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  Core.mk_realises 1079313 (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_true fact357) (dec_true fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact368, realises256⟩
-- 00000000100111100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact378, fact380, fact382, fact384, fact387, fact389, fact392, fact395, fact397, fact401, fact402, fact403, fact406, fact408, fact410, fact411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  Core.mk_realises 1079552 (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact378) (dec_true fact380) (dec_false fact382) (dec_false fact384) (dec_true fact387) (dec_true fact389) (dec_true fact392) (dec_true fact395) (dec_false fact397) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact406) (dec_true fact408) (dec_false fact410) (dec_false fact411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact413, realises258⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact422) (dec_true fact423) (dec_true fact424) (dec_true fact425) (dec_true fact426) (dec_true fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact437, realises261⟩
-- 10000001111111100000100: sum(nat-upper-alexandrov, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact448, fact449, fact451, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  Core.mk_realises 1081217 (dec_true fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true fact448) (dec_true fact449) (dec_true fact451) (dec_true fact453) (dec_true fact454) (dec_true fact455) (dec_true fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_true fact463) (dec_false fact464) (dec_false fact465)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact466, realises262⟩
-- 00000000100101010000100: sum(either-or, sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact467, fact468, fact469, fact470, Shared02.fact858, Shared02.fact908, Shared02.fact896, fact471, Shared02.fact883, fact472, fact473, fact474, fact475, fact476, fact477, Shared02.fact853, fact478, fact479, fact480, fact481, Shared02.fact871, Shared02.fact890, fact482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises284 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  Core.mk_realises 1091840 (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false Shared02.fact858) (dec_false Shared02.fact908) (dec_false Shared02.fact896) (dec_false fact471) (dec_true Shared02.fact883) (dec_false fact472) (dec_false fact473) (dec_true fact474) (dec_false fact475) (dec_true fact476) (dec_false fact477) (dec_true Shared02.fact853) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_true Shared02.fact871) (dec_false Shared02.fact890) (dec_false fact482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, Shared02.fact905, realises284⟩
-- 00000000101101010000100: sum(either-or, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises286 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  Core.mk_realises 1092864 (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_true fact491) (dec_false fact492) (dec_true fact493) (dec_true fact494) (dec_false fact495) (dec_true fact496) (dec_false fact497) (dec_true fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_true fact503) (dec_false fact504) (dec_false fact505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact506, realises286⟩
-- 00000000100111010000100: open-extension(sum(either-or, sum(real-scott, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness292 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact507, fact509, fact510, fact511, Shared02.fact859, Shared02.fact909, Shared02.fact897, fact512, Shared02.fact884, fact513, fact514, fact515, Shared02.fact855, fact516, fact517, Shared02.fact854, fact518, fact519, fact520, fact521, Shared02.fact872, Shared02.fact891, fact522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises292 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  Core.mk_realises 1095936 (dec_false fact507) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false Shared02.fact859) (dec_false Shared02.fact909) (dec_false Shared02.fact897) (dec_false fact512) (dec_true Shared02.fact884) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_true Shared02.fact855) (dec_true fact516) (dec_false fact517) (dec_true Shared02.fact854) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_true Shared02.fact872) (dec_false Shared02.fact891) (dec_false fact522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, Shared02.fact906, realises292⟩
-- 00000000101111010000100: open-extension(sum(either-or, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness294 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact523, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises294 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  Core.mk_realises 1096960 (dec_false fact523) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_true fact532) (dec_false fact533) (dec_true fact534) (dec_true fact535) (dec_true fact536) (dec_true fact537) (dec_false fact538) (dec_true fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_true fact544) (dec_false fact545) (dec_false fact546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact547, realises294⟩
-- 00001000000111110000100: sum(either-or, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness307 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises307 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  Core.mk_realises 1112080 (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_true fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559) (dec_true fact560) (dec_true fact561) (dec_true fact562) (dec_true fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_true fact568) (dec_false fact569) (dec_false fact570)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact571, realises307⟩
-- 10001000000111110000100: sum(either-or, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness308 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises308 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  Core.mk_realises 1112081 (dec_true fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_true fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_true fact583) (dec_true fact584) (dec_true fact585) (dec_true fact586) (dec_true fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_true fact592) (dec_false fact593) (dec_false fact594)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact595, realises308⟩
-- 00000000100111110000100: sum(either-or, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness310 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises310 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  Core.mk_realises 1112320 (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_true fact604) (dec_false fact605) (dec_false fact606) (dec_true fact607) (dec_true fact608) (dec_true fact609) (dec_true fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_true fact616) (dec_false fact617) (dec_false fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact619, realises310⟩
-- 10000001011111110000100: sum(either-or, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness312 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises312 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  Core.mk_realises 1113729 (dec_true fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_true fact627) (dec_false fact628) (dec_true fact629) (dec_true fact630) (dec_true fact631) (dec_true fact632) (dec_true fact633) (dec_true fact634) (dec_true fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_true fact640) (dec_false fact641) (dec_false fact642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact643, realises312⟩
-- 00000000111111110000100: sum(either-or, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness313 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises313 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  Core.mk_realises 1113856 (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_true fact652) (dec_true fact653) (dec_true fact654) (dec_true fact655) (dec_true fact656) (dec_true fact657) (dec_true fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact667, realises313⟩
-- 10000001111111110000100: sum(either-or, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness314 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises314 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  Core.mk_realises 1113985 (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_true fact676) (dec_true fact677) (dec_true fact678) (dec_true fact679) (dec_true fact680) (dec_true fact681) (dec_true fact682) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_false fact689) (dec_false fact690)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow314 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact691, realises314⟩
-- 10001110000000000000110: product(erdos-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness329 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises329 : Core.studyRow ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  Core.mk_realises 3145841 (dec_true fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696) (dec_true fact697) (dec_true fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_true fact712) (dec_true fact713) (dec_false fact714)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact715, realises329⟩
-- 10001110000000010000110: product(erdos-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness377 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (Prop)))) := ⟨fact716, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises377 : Core.studyRow ((TopologyByExample.ErdosSpace) × (Prop)) = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  Core.mk_realises 3178609 (dec_true fact716) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_true fact721) (dec_true fact722) (dec_true fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737) (dec_true fact738) (dec_false fact739)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow377 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (Prop)), inferInstance, fact740, realises377⟩
-- 11111110000000010000110: erdos-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness378 : (TopologyByExample.TDSpace TopologyByExample.ErdosSpace) ∧ (T1Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ErdosSpace) ∧ (T2Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ErdosSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(CompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ErdosSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace)) ∧ (¬(Finite TopologyByExample.ErdosSpace)) ∧ (¬(Countable TopologyByExample.ErdosSpace)) ∧ (FirstCountableTopology TopologyByExample.ErdosSpace) ∧ (SecondCountableTopology TopologyByExample.ErdosSpace) ∧ (¬(BaireSpace TopologyByExample.ErdosSpace)) := ⟨fact57, fact56, fact64, fact55, fact62, fact65, fact67, fact71, fact73, fact76, fact83, fact85, fact87, fact82, fact75, fact91, fact93, fact69, fact96, fact98, fact152, fact78, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises378 : Core.studyRow (TopologyByExample.ErdosSpace) = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  Core.mk_realises 3178623 (dec_true fact57) (dec_true fact56) (dec_true fact64) (dec_true fact55) (dec_true fact62) (dec_true fact65) (dec_true fact67) (dec_false fact71) (dec_false fact73) (dec_false fact76) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact82) (dec_false fact75) (dec_true fact91) (dec_false fact93) (dec_false fact69) (dec_false fact96) (dec_false fact98) (dec_true fact152) (dec_true fact78) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosSpace), inferInstance, fact106, realises378⟩
-- 10001110000010010000110: open-extension(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness385 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) := ⟨fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises385 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)) = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  Core.mk_realises 3182705 (dec_true fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_true fact745) (dec_true fact746) (dec_true fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_true fact762) (dec_false fact763)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)), inferInstance, fact764, realises385⟩
-- 10000000000111100000001: sum(fort-two-to-c, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness566 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact788⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises566 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  Core.mk_realises 4225025 (dec_true fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_true fact776) (dec_true fact777) (dec_true fact778) (dec_true fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact788)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow566 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact789, realises566⟩
-- 11001110000111100000001: product(fort-two-to-c, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness572 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact790, fact791, fact793, fact794, fact796, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises572 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  Core.mk_realises 4225139 (dec_true fact790) (dec_true fact791) (dec_false fact793) (dec_false fact794) (dec_true fact796) (dec_true fact799) (dec_true fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_true fact806) (dec_true fact807) (dec_true fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow572 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact817, realises572⟩
-- 00000000000111110000001: sum(either-or, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness647 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises647 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  Core.mk_realises 4257792 (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_true fact829) (dec_true fact830) (dec_true fact831) (dec_true fact832) (dec_true fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow647 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact841, realises647⟩
-- 00001110000111110000001: sum(either-or, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness652 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises652 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  Core.mk_realises 4257904 (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_true fact847) (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853) (dec_true fact854) (dec_true fact855) (dec_true fact856) (dec_true fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow652 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact865, realises652⟩
-- 11111110000111110100001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness672 : (TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (PrespectralSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (BaireSpace TopologyByExample.FortTwoToC.Space) := ⟨fact4, fact3, fact866, fact2, fact795, fact798, fact797, fact17, fact19, fact22, fact21, fact28, fact12, fact27, fact35, fact867, fact43, fact34, fact47, fact15, fact16, fact46, fact787⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises672 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  Core.mk_realises 4388991 (dec_true fact4) (dec_true fact3) (dec_true fact866) (dec_true fact2) (dec_true fact795) (dec_true fact798) (dec_true fact797) (dec_false fact17) (dec_false fact19) (dec_false fact22) (dec_false fact21) (dec_true fact28) (dec_true fact12) (dec_true fact27) (dec_true fact35) (dec_true fact867) (dec_false fact43) (dec_true fact34) (dec_false fact47) (dec_false fact15) (dec_false fact16) (dec_false fact46) (dec_true fact787)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow672 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact38, realises672⟩
-- 00001100000000010001001: closed-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness707 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact868, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises707 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  Core.mk_realises 4751408 (dec_false fact868) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_true fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_true fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_false fact890) (dec_false fact891) (dec_true fact892)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow707 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact893, realises707⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact894, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact894) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_true fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_true fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact918, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact919, fact920, fact922, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact946, fact947, fact948, fact944, fact949, fact950⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact919) (dec_false fact920) (dec_false fact922) (dec_false fact926) (dec_true fact927) (dec_true fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_true fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_false fact939) (dec_false fact946) (dec_false fact947) (dec_true fact948) (dec_false fact944) (dec_false fact949) (dec_true fact950)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact951, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact952, fact961, fact963, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact983, fact984, fact953, fact959, fact985, fact986⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact952) (dec_false fact961) (dec_false fact963) (dec_false fact967) (dec_true fact968) (dec_true fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976) (dec_false fact977) (dec_false fact978) (dec_true fact979) (dec_false fact980) (dec_false fact983) (dec_false fact984) (dec_true fact953) (dec_false fact959) (dec_false fact985) (dec_true fact986)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact987, realises721⟩
-- 00001110000111000000101: sum(either-or, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness772 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises772 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  Core.mk_realises 5257328 (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_true fact992) (dec_true fact993) (dec_true fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_true fact999) (dec_true fact1000) (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_false fact1009) (dec_true fact1010)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow772 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1011, realises772⟩
-- 00001000000111100000101: closed-extension(sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness797 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1012, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises797 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  Core.mk_realises 5273616 (dec_false fact1012) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_true fact1025) (dec_true fact1026) (dec_true fact1027) (dec_true fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_false fact1035) (dec_true fact1036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow797 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1037, realises797⟩
-- 10001000000111100000101: closed-extension(sum(either-or, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness798 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1038, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises798 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  Core.mk_realises 5273617 (dec_true fact1038) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_true fact1050) (dec_true fact1051) (dec_true fact1052) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059) (dec_false fact1060) (dec_true fact1061)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow798 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1062, realises798⟩
-- 00001110000111100000101: sum(either-or, product(cantor-two-origins, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness799 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises799 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  Core.mk_realises 5273712 (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067) (dec_true fact1068) (dec_true fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_true fact1074) (dec_true fact1075) (dec_true fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_true fact1083) (dec_false fact1084) (dec_true fact1085)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow799 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1086, realises799⟩
-- 10001110000111100000101: product(either-or, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness800 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1087, fact1088, fact1089, fact1090, fact311, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact319, fact321, fact323, fact325, fact330, fact332, fact1097, fact1098, fact336, fact338, fact340, fact1099⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises800 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  Core.mk_realises 5273713 (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_true fact311) (dec_true fact1091) (dec_true fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact319) (dec_true fact321) (dec_true fact323) (dec_true fact325) (dec_false fact330) (dec_false fact332) (dec_false fact1097) (dec_false fact1098) (dec_false fact336) (dec_true fact338) (dec_false fact340) (dec_true fact1099)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow800 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact343, realises800⟩
-- 00001110100111100000101: sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness803 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact369, fact1101, fact1103, fact1105, fact1106, fact1107, fact1108, fact377, fact379, fact381, fact383, fact386, fact388, fact391, fact394, fact396, fact400, fact1110, fact1112, fact405, fact407, fact409, fact1113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises803 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  Core.mk_realises 5273968 (dec_false fact369) (dec_false fact1101) (dec_false fact1103) (dec_false fact1105) (dec_true fact1106) (dec_true fact1107) (dec_true fact1108) (dec_false fact377) (dec_true fact379) (dec_false fact381) (dec_false fact383) (dec_true fact386) (dec_true fact388) (dec_true fact391) (dec_true fact394) (dec_false fact396) (dec_false fact400) (dec_false fact1110) (dec_false fact1112) (dec_false fact405) (dec_true fact407) (dec_false fact409) (dec_true fact1113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow803 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact412, realises803⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_true fact1118) (dec_true fact1119) (dec_true fact1120) (dec_false fact1121) (dec_true fact1122) (dec_true fact1123) (dec_true fact1124) (dec_true fact1125) (dec_true fact1126) (dec_true fact1127) (dec_true fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_true fact1136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1137, realises807⟩
-- 10001111111111100000101: product(either-or, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness809 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact438, fact1100, fact1102, fact1104, Shared01.fact1182, Shared01.fact1189, Shared01.fact1187, fact447, Shared01.fact1185, fact450, fact452, fact385, Shared01.fact1181, fact390, fact393, Shared01.fact1180, fact399, fact1109, fact1111, fact404, Shared01.fact1183, Shared01.fact1186, Shared01.fact1179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises809 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  Core.mk_realises 5275633 (dec_true fact438) (dec_false fact1100) (dec_false fact1102) (dec_false fact1104) (dec_true Shared01.fact1182) (dec_true Shared01.fact1189) (dec_true Shared01.fact1187) (dec_true fact447) (dec_true Shared01.fact1185) (dec_true fact450) (dec_true fact452) (dec_true fact385) (dec_true Shared01.fact1181) (dec_true fact390) (dec_true fact393) (dec_false Shared01.fact1180) (dec_false fact399) (dec_false fact1109) (dec_false fact1111) (dec_false fact404) (dec_true Shared01.fact1183) (dec_false Shared01.fact1186) (dec_true Shared01.fact1179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow809 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared01.fact1188, realises809⟩
-- 00000000000111110000101: sum(either-or, product(closed-ray-omega-one, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness863 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises863 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  Core.mk_realises 5306368 (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_true fact1150) (dec_true fact1151) (dec_true fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_true fact1158) (dec_false fact1159) (dec_true fact1160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow863 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1161, realises863⟩
-- 00001000000111110000101: closed-extension(sum(either-or, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness865 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1162, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises865 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  Core.mk_realises 5306384 (dec_false fact1162) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174) (dec_true fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_true fact1183) (dec_false fact1184) (dec_true fact1185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow865 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1186, realises865⟩
-- 10001000000111110000101: closed-extension(sum(either-or, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness866 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1187, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises866 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  Core.mk_realises 5306385 (dec_true fact1187) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_true fact1200) (dec_true fact1201) (dec_true fact1202) (dec_true fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_true fact1210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow866 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1211, realises866⟩
-- 00000000100111110000101: sum(either-or, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness869 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises869 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  Core.mk_realises 5306624 (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_true fact1223) (dec_true fact1224) (dec_true fact1225) (dec_true fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_true fact1234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow869 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1235, realises869⟩
-- 00001110100111110000101: sum(either-or, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness870 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises870 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  Core.mk_realises 5306736 (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240) (dec_true fact1241) (dec_true fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_true fact1247) (dec_true fact1248) (dec_true fact1249) (dec_true fact1250) (dec_true fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_true fact1258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow870 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1259, realises870⟩
-- 00000000011111110000101: sum(either-or, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness871 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises871 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  Core.mk_realises 5307904 (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_true fact1270) (dec_true fact1271) (dec_true fact1272) (dec_true fact1273) (dec_true fact1274) (dec_true fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_true fact1282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow871 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1283, realises871⟩
-- 10000001011111110000101: sum(either-or, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness872 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises872 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  Core.mk_realises 5308033 (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1292) (dec_true fact1293) (dec_true fact1294) (dec_true fact1295) (dec_true fact1296) (dec_true fact1297) (dec_true fact1298) (dec_true fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_true fact1306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow872 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1307, realises872⟩
-- 00001110111111110000101: sum(either-or, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness874 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises874 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  Core.mk_realises 5308272 (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312) (dec_true fact1313) (dec_true fact1314) (dec_false fact1315) (dec_true fact1316) (dec_true fact1317) (dec_true fact1318) (dec_true fact1319) (dec_true fact1320) (dec_true fact1321) (dec_true fact1322) (dec_true fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_false fact1329) (dec_true fact1330)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow874 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1331, realises874⟩
-- 10000001111111110000101: sum(either-or, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness875 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises875 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  Core.mk_realises 5308289 (dec_true fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_true fact1339) (dec_true fact1340) (dec_true fact1341) (dec_true fact1342) (dec_true fact1343) (dec_true fact1344) (dec_true fact1345) (dec_true fact1346) (dec_true fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_false fact1353) (dec_true fact1354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow875 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1355, realises875⟩
-- 10001111111111110000101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness876 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared01.fact662, Shared01.fact664, Shared01.fact644, Shared01.fact666, Shared01.fact632, Shared01.fact670, Shared01.fact657, fact446, Shared02.fact879, Shared01.fact606, Shared01.fact616, Shared01.fact629, Shared01.fact620, Shared01.fact645, Shared01.fact624, Shared02.fact848, Shared01.fact633, Shared01.fact677, Shared01.fact634, Shared01.fact631, Shared02.fact865, Shared02.fact889, Shared01.fact613⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises876 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  Core.mk_realises 5308401 (dec_true Shared01.fact662) (dec_false Shared01.fact664) (dec_false Shared01.fact644) (dec_false Shared01.fact666) (dec_true Shared01.fact632) (dec_true Shared01.fact670) (dec_true Shared01.fact657) (dec_true fact446) (dec_true Shared02.fact879) (dec_true Shared01.fact606) (dec_true Shared01.fact616) (dec_true Shared01.fact629) (dec_true Shared01.fact620) (dec_true Shared01.fact645) (dec_true Shared01.fact624) (dec_true Shared02.fact848) (dec_false Shared01.fact633) (dec_false Shared01.fact677) (dec_false Shared01.fact634) (dec_false Shared01.fact631) (dec_true Shared02.fact865) (dec_false Shared02.fact889) (dec_true Shared01.fact613)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow876 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, Shared02.fact902, realises876⟩
-- 11111111111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1116 : (TopologyByExample.TDSpace Bool) ∧ (T1Space Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (T2Space Bool) ∧ (TopologyByExample.DSpace Bool) ∧ (TopologyByExample.WellFilteredSpace Bool) ∧ (TopologyByExample.SoberSpace Bool) ∧ (AlexandrovDiscrete Bool) ∧ (TopologyByExample.ScottTopologySpace Bool) ∧ (TopologyByExample.BSpace Bool) ∧ (TopologyByExample.CSpace Bool) ∧ (TopologyByExample.CoreCompactSpace Bool) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (PrespectralSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (TopologicalSpace.NoetherianSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (Finite Bool) ∧ (Countable Bool) ∧ (FirstCountableTopology Bool) ∧ (SecondCountableTopology Bool) ∧ (BaireSpace Bool) := ⟨Shared03.fact634, Shared03.fact624, Shared03.fact629, Shared03.fact623, Shared03.fact625, Shared03.fact635, Shared03.fact632, Shared03.fact611, Shared03.fact631, Shared03.fact612, Shared03.fact616, Shared03.fact621, Shared03.fact617, Shared03.fact620, Shared03.fact619, fact1356, Shared03.fact618, Shared03.fact636, Shared03.fact610, fact1357, Shared03.fact628, Shared03.fact627, Shared03.fact615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1116 : Core.studyRow (Bool) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared03.fact634) (dec_true Shared03.fact624) (dec_true Shared03.fact629) (dec_true Shared03.fact623) (dec_true Shared03.fact625) (dec_true Shared03.fact635) (dec_true Shared03.fact632) (dec_true Shared03.fact611) (dec_true Shared03.fact631) (dec_true Shared03.fact612) (dec_true Shared03.fact616) (dec_true Shared03.fact621) (dec_true Shared03.fact617) (dec_true Shared03.fact620) (dec_true Shared03.fact619) (dec_true fact1356) (dec_true Shared03.fact618) (dec_true Shared03.fact636) (dec_true Shared03.fact610) (dec_true fact1357) (dec_true Shared03.fact628) (dec_true Shared03.fact627) (dec_true Shared03.fact615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact633, realises1116⟩
-- 11001000000100000001001: duplicate-countable-branch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1190 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (¬(CompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) := ⟨Shared00.fact600, Shared03.fact556, Shared00.fact594, Shared00.fact604, Shared00.fact587, Shared00.fact606, Shared03.fact570, Shared00.fact562, Shared00.fact596, Shared00.fact567, Shared00.fact570, Shared03.fact550, Shared00.fact574, Shared03.fact542, Shared03.fact537, Shared03.fact546, Shared00.fact595, Shared00.fact607, Shared03.fact561, Shared03.fact553, Shared03.fact531, Shared00.fact597, Shared03.fact540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1190 : Core.studyRow (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) = (fun i ↦ (4720659 : Nat).testBit i.val) :=
  Core.mk_realises 4720659 (dec_true Shared00.fact600) (dec_true Shared03.fact556) (dec_false Shared00.fact594) (dec_false Shared00.fact604) (dec_true Shared00.fact587) (dec_false Shared00.fact606) (dec_false Shared03.fact570) (dec_false Shared00.fact562) (dec_false Shared00.fact596) (dec_false Shared00.fact567) (dec_false Shared00.fact570) (dec_true Shared03.fact550) (dec_false Shared00.fact574) (dec_false Shared03.fact542) (dec_false Shared03.fact537) (dec_false Shared03.fact546) (dec_false Shared00.fact595) (dec_false Shared00.fact607) (dec_false Shared03.fact561) (dec_true Shared03.fact553) (dec_false Shared03.fact531) (dec_false Shared00.fact597) (dec_true Shared03.fact540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4720659 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point), inferInstance, Shared03.fact574, realises1190⟩
-- 00000000000100000001001: sum(sum(closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1193 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (Countable (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1193 : Core.studyRow (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4720640 : Nat).testBit i.val) :=
  Core.mk_realises 4720640 (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_true fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_false fact1378) (dec_false fact1379) (dec_true fact1380)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4720640 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1381, realises1193⟩
-- 00001000000100000000001: sum(closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1194 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1194 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4196368 : Nat).testBit i.val) :=
  Core.mk_realises 4196368 (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_true fact1404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1405, realises1194⟩
-- 00001000000100000001001: sum(duplicate-countable-branch-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1196 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1196 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4720656 : Nat).testBit i.val) :=
  Core.mk_realises 4720656 (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_true fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4720656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1429, realises1196⟩
-- 10000000000100000001001: sum(duplicate-countable-branch-space, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1199 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1199 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4720641 : Nat).testBit i.val) :=
  Core.mk_realises 4720641 (dec_true fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_true fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4720641 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1453, realises1199⟩
-- 10001000000100000000001: sum(closed-extension(sum(plane, product(cofinite-reals, cantor-two-origins))), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1200 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1200 : Core.studyRow ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4196369 : Nat).testBit i.val) :=
  Core.mk_realises 4196369 (dec_true fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_true fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_true fact1476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1477, realises1200⟩
-- 11001000000000000001001: sum(duplicate-countable-branch-space, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1203 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan))) := ⟨fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1203 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (4718611 : Nat).testBit i.val) :=
  Core.mk_realises 4718611 (dec_true fact1478) (dec_true fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1497) (dec_false fact1498) (dec_false fact1499) (dec_true fact1500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718611 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)), inferInstance, fact1501, realises1203⟩
-- 11001000000100000000001: sum(duplicate-countable-branch-space, plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1204 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ))) := ⟨fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1204 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)) = (fun i ↦ (4196371 : Nat).testBit i.val) :=
  Core.mk_realises 4196371 (dec_true fact1502) (dec_true fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_true fact1524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196371 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)), inferInstance, fact1525, realises1204⟩
-- 11001100000010010000000: sum(sum(opc-arens-fort, one-point-compactification(erdos-space)), van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1207 : (TopologyByExample.TDSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (T1Space (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.DSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.WellFilteredSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(AlexandrovDiscrete (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CompactSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(LocallyCompactSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(PrespectralSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(Finite (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(Countable (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FirstCountableTopology (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(SecondCountableTopology (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(BaireSpace (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1207 : Core.studyRow (((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (36915 : Nat).testBit i.val) :=
  Core.mk_realises 36915 (dec_true fact1526) (dec_true fact1527) (dec_false fact1528) (dec_false fact1529) (dec_true fact1530) (dec_true fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1540) (dec_true fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36915 : Nat).testBit i.val) :=
  ⟨(((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, fact1549, realises1207⟩
-- 11001000000110000001111: duplicate-cofinite-point-coded-cylinder-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1271 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) := ⟨Shared02.fact638, Shared02.fact602, Shared02.fact633, Shared02.fact642, Shared02.fact628, Shared02.fact644, Shared02.fact637, Shared02.fact607, Shared02.fact635, Shared02.fact610, Shared02.fact614, Shared02.fact625, Shared02.fact617, Shared02.fact613, Shared02.fact609, Shared02.fact616, Shared02.fact634, Shared02.fact645, Shared02.fact629, Shared02.fact627, Shared02.fact631, fact1550, Shared02.fact611⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1271 : Core.studyRow (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (7870483 : Nat).testBit i.val) :=
  Core.mk_realises 7870483 (dec_true Shared02.fact638) (dec_true Shared02.fact602) (dec_false Shared02.fact633) (dec_false Shared02.fact642) (dec_true Shared02.fact628) (dec_false Shared02.fact644) (dec_false Shared02.fact637) (dec_false Shared02.fact607) (dec_false Shared02.fact635) (dec_false Shared02.fact610) (dec_false Shared02.fact614) (dec_true Shared02.fact625) (dec_true Shared02.fact617) (dec_false Shared02.fact613) (dec_false Shared02.fact609) (dec_false Shared02.fact616) (dec_false Shared02.fact634) (dec_false Shared02.fact645) (dec_false Shared02.fact629) (dec_true Shared02.fact627) (dec_true Shared02.fact631) (dec_true fact1550) (dec_true Shared02.fact611)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1271 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7870483 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)), inferInstance, Shared02.fact640, realises1271⟩
-- 00000000000110000001111: sum(sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence), duplicate-cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1276 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1276 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) = (fun i ↦ (7870464 : Nat).testBit i.val) :=
  Core.mk_realises 7870464 (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_true fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_true fact1570) (dec_true fact1571) (dec_true fact1572) (dec_true fact1573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1276 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7870464 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))), inferInstance, fact1574, realises1276⟩
-- 00001000000110000000111: sum(closed-extension(sum(telophase, product(cofinite-naturals, nat-top-scott))), duplicate-cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1286 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) = (fun i ↦ (7346192 : Nat).testBit i.val) :=
  Core.mk_realises 7346192 (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_true fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_true fact1596) (dec_true fact1597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))), inferInstance, fact1598, realises1286⟩
-- 10000000000110000000101: sum(sum(torus, product(closed-ray-omega-one, cantor-two-origins)), duplicate-cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1296 : (TopologyByExample.TDSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.KCSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(T2Space (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.DSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.SoberSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(AlexandrovDiscrete (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.BSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.CSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (TopologyByExample.CoreCompactSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (CompactSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(PrespectralSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.CoherentSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(ZeroDimensionalSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(Finite (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(Countable (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (FirstCountableTopology (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(SecondCountableTopology (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (BaireSpace (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1296 : Core.studyRow (((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) = (fun i ↦ (5249025 : Nat).testBit i.val) :=
  Core.mk_realises 5249025 (dec_true fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_true fact1610) (dec_true fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_false fact1620) (dec_true fact1621)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1296 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249025 : Nat).testBit i.val) :=
  ⟨(((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))), inferInstance, fact1622, realises1296⟩
-- 10000000000110000000111: sum(closed-extension(product(telophase, nat-upper-alexandrov)), duplicate-cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1298 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1298 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) = (fun i ↦ (7346177 : Nat).testBit i.val) :=
  Core.mk_realises 7346177 (dec_true fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_true fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_true fact1643) (dec_true fact1644) (dec_true fact1645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1298 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346177 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))), inferInstance, fact1646, realises1298⟩
-- 11001000000110000000111: sum(duplicate-cofinite-point-coded-cylinder-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1313 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) := ⟨fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1313 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)) = (fun i ↦ (7346195 : Nat).testBit i.val) :=
  Core.mk_realises 7346195 (dec_true fact1647) (dec_true fact1648) (dec_false fact1649) (dec_false fact1650) (dec_true fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_true fact1658) (dec_true fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_true fact1667) (dec_true fact1668) (dec_true fact1669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346195 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)), inferInstance, fact1670, realises1313⟩
-- 11001000000111000001111: duplicate-cofinite-point-cofinite-left-ray-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1322 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (CompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) := ⟨fact1672, fact1671, fact1673, fact1674, fact1675, fact1676, fact1677, fact1679, fact1680, fact1682, fact1683, fact1684, fact1685, fact1686, fact1681, fact1687, fact1688, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1322 : Core.studyRow (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) = (fun i ↦ (7878675 : Nat).testBit i.val) :=
  Core.mk_realises 7878675 (dec_true fact1672) (dec_true fact1671) (dec_false fact1673) (dec_false fact1674) (dec_true fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1679) (dec_false fact1680) (dec_false fact1682) (dec_false fact1683) (dec_true fact1684) (dec_true fact1685) (dec_true fact1686) (dec_false fact1681) (dec_false fact1687) (dec_false fact1688) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_true fact1694) (dec_true fact1695) (dec_true fact1696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1322 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878675 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)), inferInstance, fact1697, realises1322⟩
-- 10001000000101000001111: sum(duplicate-cofinite-left-ray-rationals, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1338 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) := ⟨fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1722⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1338 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) = (fun i ↦ (7874577 : Nat).testBit i.val) :=
  Core.mk_realises 7874577 (dec_true fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_true fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_true fact1709) (dec_false fact1710) (dec_true fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_true fact1717) (dec_true fact1718) (dec_true fact1719) (dec_true fact1722)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1338 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7874577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)), inferInstance, fact1723, realises1338⟩
-- 00001000000101000001111: sum(duplicate-cofinite-left-ray-rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1339 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7874576 : Nat).testBit i.val) :=
  Core.mk_realises 7874576 (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_true fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_true fact1735) (dec_false fact1736) (dec_true fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_true fact1743) (dec_true fact1744) (dec_true fact1745) (dec_true fact1746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7874576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1747, realises1339⟩
-- 10001000000101000001001: sum(sum(duplicate-cofinite-left-ray-rationals, alexandroff-duplicate(almost-disjoint-noetherian-nat)), sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1341 : (TopologyByExample.TDSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop))) ∧ (¬(T1Space (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(T2Space (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop))) ∧ (¬(CompactSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (LocallyCompactSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(Finite (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (Countable (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (BaireSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop))) := ⟨fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1341 : Core.studyRow (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) = (fun i ↦ (4728849 : Nat).testBit i.val) :=
  Core.mk_realises 4728849 (dec_true fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_true fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_true fact1759) (dec_false fact1760) (dec_true fact1761) (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_false fact1765) (dec_false fact1766) (dec_true fact1767) (dec_false fact1768) (dec_false fact1769) (dec_true fact1770)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4728849 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)), inferInstance, fact1771, realises1341⟩
-- 00001000000101000001001: sum(sum(duplicate-cofinite-left-ray-rationals, alexandroff-duplicate(almost-disjoint-noetherian-nat)), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1342 : (¬(TopologyByExample.TDSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1342 : Core.studyRow (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4728848 : Nat).testBit i.val) :=
  Core.mk_realises 4728848 (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_true fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_true fact1783) (dec_false fact1784) (dec_true fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_true fact1791) (dec_false fact1792) (dec_false fact1793) (dec_true fact1794)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1342 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4728848 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1795, realises1342⟩
-- 10001000000111000001111: sum(duplicate-cofinite-point-cofinite-left-ray-rationals, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1343 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop))) := ⟨fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1343 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)) = (fun i ↦ (7878673 : Nat).testBit i.val) :=
  Core.mk_realises 7878673 (dec_true fact1796) (dec_false fact1797) (dec_false fact1798) (dec_false fact1799) (dec_true fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_true fact1807) (dec_true fact1808) (dec_true fact1809) (dec_false fact1810) (dec_false fact1811) (dec_false fact1812) (dec_false fact1813) (dec_false fact1814) (dec_true fact1815) (dec_true fact1816) (dec_true fact1817) (dec_true fact1818)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1343 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878673 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (Prop)), inferInstance, fact1819, realises1343⟩
-- 00001000000111000001111: sum(duplicate-cofinite-point-cofinite-left-ray-rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1344 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841, fact1842⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1344 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7878672 : Nat).testBit i.val) :=
  Core.mk_realises 7878672 (dec_false fact1820) (dec_false fact1821) (dec_false fact1822) (dec_false fact1823) (dec_true fact1824) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_false fact1828) (dec_false fact1829) (dec_false fact1830) (dec_true fact1831) (dec_true fact1832) (dec_true fact1833) (dec_false fact1834) (dec_false fact1835) (dec_false fact1836) (dec_false fact1837) (dec_false fact1838) (dec_true fact1839) (dec_true fact1840) (dec_true fact1841) (dec_true fact1842)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1344 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878672 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1843, realises1344⟩
-- 11001000000111000001001: sum(duplicate-cofinite-point-cofinite-left-ray-rationals, alexandroff-duplicate(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1345 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1844, fact1845, fact1846, fact1847, fact1848, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864, fact1865, fact1866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1345 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4732947 : Nat).testBit i.val) :=
  Core.mk_realises 4732947 (dec_true fact1844) (dec_true fact1845) (dec_false fact1846) (dec_false fact1847) (dec_true fact1848) (dec_false fact1849) (dec_false fact1850) (dec_false fact1851) (dec_false fact1852) (dec_false fact1853) (dec_false fact1854) (dec_true fact1855) (dec_true fact1856) (dec_true fact1857) (dec_false fact1858) (dec_false fact1859) (dec_false fact1860) (dec_false fact1861) (dec_false fact1862) (dec_true fact1863) (dec_false fact1864) (dec_false fact1865) (dec_true fact1866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1345 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4732947 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1867, realises1345⟩
-- 10001000000111000001001: sum(sum(duplicate-cofinite-point-cofinite-left-ray-rationals, alexandroff-duplicate(almost-disjoint-noetherian-nat)), sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1346 : (TopologyByExample.TDSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop))) ∧ (¬(T1Space (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(T2Space (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop))) ∧ (CompactSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop))) ∧ (LocallyCompactSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(Finite (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (Countable (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)))) ∧ (BaireSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop))) := ⟨fact1868, fact1869, fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885, fact1886, fact1887, fact1888, fact1889, fact1890⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1346 : Core.studyRow (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) = (fun i ↦ (4732945 : Nat).testBit i.val) :=
  Core.mk_realises 4732945 (dec_true fact1868) (dec_false fact1869) (dec_false fact1870) (dec_false fact1871) (dec_true fact1872) (dec_false fact1873) (dec_false fact1874) (dec_false fact1875) (dec_false fact1876) (dec_false fact1877) (dec_false fact1878) (dec_true fact1879) (dec_true fact1880) (dec_true fact1881) (dec_false fact1882) (dec_false fact1883) (dec_false fact1884) (dec_false fact1885) (dec_false fact1886) (dec_true fact1887) (dec_false fact1888) (dec_false fact1889) (dec_true fact1890)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4732945 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)), inferInstance, fact1891, realises1346⟩
-- 00001000000111000001001: sum(sum(duplicate-cofinite-point-cofinite-left-ray-rationals, alexandroff-duplicate(almost-disjoint-noetherian-nat)), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1347 : (¬(TopologyByExample.TDSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1892, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907, fact1908, fact1909, fact1910, fact1911, fact1912, fact1913, fact1914⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1347 : Core.studyRow (((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4732944 : Nat).testBit i.val) :=
  Core.mk_realises 4732944 (dec_false fact1892) (dec_false fact1893) (dec_false fact1894) (dec_false fact1895) (dec_true fact1896) (dec_false fact1897) (dec_false fact1898) (dec_false fact1899) (dec_false fact1900) (dec_false fact1901) (dec_false fact1902) (dec_true fact1903) (dec_true fact1904) (dec_true fact1905) (dec_false fact1906) (dec_false fact1907) (dec_false fact1908) (dec_false fact1909) (dec_false fact1910) (dec_true fact1911) (dec_false fact1912) (dec_false fact1913) (dec_true fact1914)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4732944 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1915, realises1347⟩
-- 11101100000000010001001: alexandroff-duplicate(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1358 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1917, fact1916, fact1918, fact1919, fact1920, fact1921, fact1922, fact1924, fact1927, fact1929, fact1931, fact1932, fact1933, fact1930, fact1928, fact1934, fact1935, fact1937, fact1938, fact1925, fact1923, fact1939, fact1940⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1358 : Core.studyRow (TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751415 : Nat).testBit i.val) :=
  Core.mk_realises 4751415 (dec_true fact1917) (dec_true fact1916) (dec_true fact1918) (dec_false fact1919) (dec_true fact1920) (dec_true fact1921) (dec_false fact1922) (dec_false fact1924) (dec_false fact1927) (dec_false fact1929) (dec_false fact1931) (dec_false fact1932) (dec_false fact1933) (dec_false fact1930) (dec_false fact1928) (dec_true fact1934) (dec_false fact1935) (dec_false fact1937) (dec_false fact1938) (dec_true fact1925) (dec_false fact1923) (dec_false fact1939) (dec_true fact1940)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751415 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1941, realises1358⟩
-- 10000000000101000001001: sum(sum(sum(duplicate-cofinite-left-ray-rationals, alexandroff-duplicate(almost-disjoint-noetherian-nat)), sierpinski-space), nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1412 : (TopologyByExample.TDSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1942, fact1943, fact1944, fact1945, fact1946, fact1947, fact1948, fact1949, fact1950, fact1951, fact1952, fact1953, fact1954, fact1955, fact1956, fact1957, fact1958, fact1959, fact1960, fact1961, fact1962, fact1963, fact1964⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1412 : Core.studyRow ((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4728833 : Nat).testBit i.val) :=
  Core.mk_realises 4728833 (dec_true fact1942) (dec_false fact1943) (dec_false fact1944) (dec_false fact1945) (dec_false fact1946) (dec_false fact1947) (dec_false fact1948) (dec_false fact1949) (dec_false fact1950) (dec_false fact1951) (dec_false fact1952) (dec_true fact1953) (dec_false fact1954) (dec_true fact1955) (dec_false fact1956) (dec_false fact1957) (dec_false fact1958) (dec_false fact1959) (dec_false fact1960) (dec_true fact1961) (dec_false fact1962) (dec_false fact1963) (dec_true fact1964)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1412 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4728833 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1965, realises1412⟩
-- 10000000000101000001111: sum(sum(duplicate-cofinite-left-ray-rationals, sierpinski-space), nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1414 : (TopologyByExample.TDSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1966, fact1967, fact1968, fact1969, fact1970, fact1971, fact1972, fact1973, fact1974, fact1975, fact1976, fact1977, fact1978, fact1979, fact1980, fact1981, fact1982, fact1983, fact1984, fact1985, fact1986, fact1987, fact1988⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1414 : Core.studyRow (((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7874561 : Nat).testBit i.val) :=
  Core.mk_realises 7874561 (dec_true fact1966) (dec_false fact1967) (dec_false fact1968) (dec_false fact1969) (dec_false fact1970) (dec_false fact1971) (dec_false fact1972) (dec_false fact1973) (dec_false fact1974) (dec_false fact1975) (dec_false fact1976) (dec_true fact1977) (dec_false fact1978) (dec_true fact1979) (dec_false fact1980) (dec_false fact1981) (dec_false fact1982) (dec_false fact1983) (dec_false fact1984) (dec_true fact1985) (dec_true fact1986) (dec_true fact1987) (dec_true fact1988)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1414 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7874561 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1989, realises1414⟩
-- 10000000000111000001001: sum(closed-extension(sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))), duplicate-cofinite-point-cofinite-left-ray-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1416 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) := ⟨fact1990, fact1991, fact1992, fact1993, fact1994, fact1995, fact1996, fact1997, fact1998, fact1999, fact2000, fact2001, fact2002, fact2003, fact2004, fact2005, fact2006, fact2007, fact2008, fact2009, fact2010, fact2011, fact2012⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1416 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) = (fun i ↦ (4732929 : Nat).testBit i.val) :=
  Core.mk_realises 4732929 (dec_true fact1990) (dec_false fact1991) (dec_false fact1992) (dec_false fact1993) (dec_false fact1994) (dec_false fact1995) (dec_false fact1996) (dec_false fact1997) (dec_false fact1998) (dec_false fact1999) (dec_false fact2000) (dec_true fact2001) (dec_true fact2002) (dec_true fact2003) (dec_false fact2004) (dec_false fact2005) (dec_false fact2006) (dec_false fact2007) (dec_false fact2008) (dec_true fact2009) (dec_false fact2010) (dec_false fact2011) (dec_true fact2012)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1416 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4732929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))), inferInstance, fact2013, realises1416⟩
-- 10000000000111000001111: sum(closed-extension(product(two-limit-sequence, nat-upper-alexandrov)), duplicate-cofinite-point-cofinite-left-ray-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1418 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) := ⟨fact2014, fact2015, fact2016, fact2017, fact2018, fact2019, fact2020, fact2021, fact2022, fact2023, fact2024, fact2025, fact2026, fact2027, fact2028, fact2029, fact2030, fact2031, fact2032, fact2033, fact2034, fact2035, fact2036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1418 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) = (fun i ↦ (7878657 : Nat).testBit i.val) :=
  Core.mk_realises 7878657 (dec_true fact2014) (dec_false fact2015) (dec_false fact2016) (dec_false fact2017) (dec_false fact2018) (dec_false fact2019) (dec_false fact2020) (dec_false fact2021) (dec_false fact2022) (dec_false fact2023) (dec_false fact2024) (dec_true fact2025) (dec_true fact2026) (dec_true fact2027) (dec_false fact2028) (dec_false fact2029) (dec_false fact2030) (dec_false fact2031) (dec_false fact2032) (dec_true fact2033) (dec_true fact2034) (dec_true fact2035) (dec_true fact2036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1418 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))), inferInstance, fact2037, realises1418⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
