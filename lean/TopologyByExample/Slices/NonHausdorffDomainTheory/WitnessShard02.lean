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
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteLeftRayRat
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofinitePointExamples
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.UltrafilterCofinite
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDimensionObstructions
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
import TopologyByExample.Theorems.DomainTheorySeedValues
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))
private noncomputable abbrev sp1 := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))
private noncomputable abbrev sp2 := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))
private noncomputable abbrev sp3 := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp4 := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp5 := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))
private noncomputable abbrev sp6 := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))
private noncomputable abbrev sp7 := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)
private noncomputable abbrev sp8 := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp9 := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp10 := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp11 := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp12 := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp13 := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp15 := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp16 := ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp17 := ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp18 := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp19 := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp20 := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp21 := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp22 := ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp23 := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)
private noncomputable abbrev sp24 := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp25 := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp26 := (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp28 := ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)
private noncomputable abbrev sp29 := (TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp30 := (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp32 := ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)
private noncomputable abbrev sp33 := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp34 := ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp35 := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp36 := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp37 := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp38 := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp39 := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp40 := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp41 := TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp42 := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp43 := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp44 := (TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp46 := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp47 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp48 := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp49 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))
private noncomputable abbrev sp51 := ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)
private noncomputable abbrev sp52 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp53 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp56 := (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)
private noncomputable abbrev sp57 := (TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp58 := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)
private noncomputable abbrev sp59 := ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp60 := (TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp61 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp62 := (TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp63 := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp65 := (TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp66 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp67 := TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point
private noncomputable abbrev sp68 := TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp69 := TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp70 := TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point
private noncomputable abbrev sp71 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp72 := TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp73 := (TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp74 := TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite
private noncomputable abbrev sp75 := TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat
private noncomputable abbrev sp76 := (CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp77 := TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)
private noncomputable abbrev sp78 := (CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp79 := (TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)
private noncomputable abbrev sp80 := TopologyByExample.ClosedExtension (CofiniteTopology ℕ)
private noncomputable abbrev sp81 := (TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)
private noncomputable abbrev sp82 := TopologyByExample.CocountableTopology ℝ
private theorem fact0 : ¬(T1Space (sp29)) :=
  propLogic41 _ _ _ Shared01.fact1025 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic41 _ _ _ Shared01.fact1014 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact2 : ¬(T2Space (sp29)) :=
  propLogic41 _ _ _ Shared01.fact1027 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact3 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic41 _ _ _ Shared01.fact1032 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact4 : ¬(BaireSpace (sp29)) :=
  propLogic40 _ _ _ Shared03.fact1263 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact5 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic15 _ _ Shared00.fact1859 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty TopologyByExample.RealScottSpace := by
  have h15 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty (sp29) := by
  have h16 : Nonempty TopologyByExample.RealScottSpace := condition6
  let : Nonempty TopologyByExample.RealScottSpace := h16
  have h14 : Nonempty (sp29) := inferInstance
  exact h14
private theorem fact8 : ¬(T1Space (sp14)) :=
  have _h17 : Nonempty (sp29) := condition7
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact9 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h20 : Nonempty (sp29) := condition7
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact10 : ¬(T2Space (sp14)) :=
  have _h23 : Nonempty (sp29) := condition7
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact11 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic15 _ _ Shared00.fact1843 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact12 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic15 _ _ Shared00.fact1863 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact13 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic15 _ _ Shared00.fact1857 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact14 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic15 _ _ Shared00.fact1824 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact15 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic15 _ _ Shared00.fact1853 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact16 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic15 _ _ Shared00.fact1827 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact17 : TopologyByExample.CSpace (sp14) :=
  propLogic18 _ _ Shared00.fact1830 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact18 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic18 _ _ Shared00.fact1839 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact19 : CompactSpace (sp14) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact20 : LocallyCompactSpace (sp14) :=
  propLogic18 _ _ Shared00.fact1849 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact21 : ¬(PrespectralSpace (sp14)) :=
  propLogic15 _ _ Shared00.fact1835 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic15 _ _ Shared00.fact1832 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic15 _ _ Shared00.fact1851 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact24 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h52 : Nonempty (sp29) := condition7
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact25 : ¬(Finite (sp14)) :=
  propLogic15 _ _ Shared00.fact1845 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact26 : ¬(Countable (sp14)) :=
  propLogic15 _ _ Shared00.fact1841 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact27 : FirstCountableTopology (sp14) :=
  propLogic18 _ _ Shared00.fact1847 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact28 : ¬(SecondCountableTopology (sp14)) :=
  propLogic15 _ _ Shared00.fact1855 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact29 : ¬(BaireSpace (sp14)) :=
  propLogic15 _ _ fact4 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact30 : T0Space (sp14) :=
  propLogic18 _ _ Shared00.fact1861 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact31 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic40 _ _ _ Shared03.fact246 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact32 : ¬(T1Space (sp52)) :=
  propLogic40 _ _ _ Shared03.fact654 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact33 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic40 _ _ _ Shared03.fact652 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact34 : ¬(T2Space (sp52)) :=
  propLogic40 _ _ _ Shared03.fact655 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact35 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic41 _ _ _ Shared01.fact1095 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact36 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic41 _ _ _ Shared01.fact1105 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact37 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic41 _ _ _ Shared01.fact1101 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact38 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic40 _ _ _ Shared03.fact643 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact39 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic41 _ _ _ Shared01.fact1099 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact40 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic41 _ _ _ Shared01.fact1083 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact41 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic41 _ _ _ Shared01.fact1088 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact42 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact202 Shared01.fact1093 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact43 : CompactSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact649 Shared01.fact1091 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact44 : LocallyCompactSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact201 Shared01.fact1097 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact45 : PrespectralSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact650 Shared01.fact1092 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact46 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact648 Shared01.fact1090 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact47 : TopologicalSpace.NoetherianSpace (sp52) :=
  propLogic42 _ _ _ Shared03.fact647 Shared01.fact1089 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact48 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic40 _ _ _ Shared03.fact657 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact49 : ¬(Finite (sp52)) :=
  propLogic40 _ _ _ Shared03.fact651 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact50 : Countable (sp52) :=
  propLogic42 _ _ _ Shared03.fact223 Shared01.fact1094 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact51 : FirstCountableTopology (sp52) :=
  propLogic42 _ _ _ Shared03.fact225 Shared01.fact1096 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact52 : SecondCountableTopology (sp52) :=
  propLogic42 _ _ _ Shared03.fact224 Shared01.fact1100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact53 : ¬(BaireSpace (sp52)) :=
  propLogic41 _ _ _ Shared01.fact1087 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
private theorem fact54 : T0Space (sp52) :=
  propLogic42 _ _ _ Shared03.fact251 Shared01.fact1104 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp78)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nonempty (CofiniteTopology ℕ) := by
  have h116 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h116
  have h115 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h116
    exact (inferInstance))
  exact h115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty TopologyByExample.NatUpperSpace := by
  have h118 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h118
private theorem fact57 : ¬(T1Space (sp78)) :=
  have _h117 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h119 : Nonempty TopologyByExample.NatUpperSpace := condition56
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp78)) :=
  have _h122 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h123 : Nonempty TopologyByExample.NatUpperSpace := condition56
  propLogic80 _ _ _ Shared02.fact478 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact59 : ¬(T2Space (sp78)) :=
  have _h126 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h127 : Nonempty TopologyByExample.NatUpperSpace := condition56
  propLogic13 _ _ _ Shared03.fact3 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact60 : ¬(ZeroDimensionalSpace (sp78)) :=
  have _h130 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h131 : Nonempty TopologyByExample.NatUpperSpace := condition56
  propLogic13 _ _ _ Shared02.fact483 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact61 : ¬(Finite (sp78)) :=
  have _h134 : Nonempty (CofiniteTopology ℕ) := condition55
  have _h135 : Nonempty TopologyByExample.NatUpperSpace := condition56
  propLogic13 _ _ _ Shared02.fact390 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact62 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact63 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic18 _ _ Shared03.fact22 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact64 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1331 («conditional_rule.sum-t-d» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact65 : ¬(T1Space (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1333 («conditional_rule.sum-t1» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact66 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1328 («conditional_rule.sum-kc-space» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact67 : ¬(TopologyByExample.SoberSpace (sp82)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact68 : ¬(T2Space (sp82)) :=
  propLogic10 _ _ fact67 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp82)))
private theorem fact69 : ¬(T2Space (sp44)) :=
  propLogic28 _ _ _ fact68 («conditional_rule.sum-t2» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact70 : T1Space (sp82) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact71 : TopologyByExample.DSpace (sp82) :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp82)))
private theorem fact72 : TopologyByExample.DSpace (sp44) :=
  propLogic43 _ _ _ fact71 Shared00.fact1325 («conditional_rule.sum-d-space» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact73 : TopologyByExample.AnticompactSpace (sp82) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact74 : TopologyByExample.KCSpace (sp82) :=
  propLogic59 _ _ _ fact73 fact70 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (sp82)))
private theorem fact75 : TopologyByExample.WellFilteredSpace (sp82) :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp82)))
private theorem fact76 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic43 _ _ _ fact75 Shared00.fact1337 («conditional_rule.sum-well-filtered» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact77 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic28 _ _ _ fact67 («conditional_rule.sum-sober» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact78 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp82)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact79 : ¬(DiscreteTopology (sp82)) :=
  propLogic10 _ _ fact78 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (sp82)))
private theorem fact80 : ¬(AlexandrovDiscrete (sp82)) :=
  propLogic7 _ _ _ fact70 fact79 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp82)))
private theorem fact81 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic28 _ _ _ fact80 («conditional_rule.sum-alexandrov» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact82 : TopologyByExample.TDSpace (sp82) :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp82)))
private theorem fact83 : ¬(TopologyByExample.ScottTopologySpace (sp82)) :=
  propLogic16 _ _ _ fact82 fact80 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp82)))
private theorem fact84 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic28 _ _ _ fact83 («conditional_rule.sum-scott» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact85 : ¬(TopologyByExample.CSpace (sp82)) :=
  propLogic63 _ _ _ fact71 fact67 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp82)))
private theorem fact86 : ¬(TopologyByExample.BSpace (sp82)) :=
  propLogic5 _ _ fact85 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp82)))
private theorem fact87 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic28 _ _ _ fact86 («conditional_rule.sum-b-space» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact88 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic28 _ _ _ fact85 («conditional_rule.sum-c-space» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact89 : T0Space (sp82) :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (sp82)))
private theorem fact90 : ¬(TopologyByExample.CoreCompactSpace (sp82)) :=
  propLogic125 _ _ _ _ fact89 fact75 fact67 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (sp82)))
private theorem fact91 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic28 _ _ _ fact90 («conditional_rule.sum-core-compact» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact92 : ¬(Finite (sp82)) :=
  propLogic10 _ _ fact78 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp82)))
private theorem fact93 : ¬(CompactSpace (sp82)) :=
  propLogic19 _ _ _ fact73 fact92 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (sp82)))
private theorem fact94 : ¬(CompactSpace (sp44)) :=
  propLogic28 _ _ _ fact93 («conditional_rule.sum-compact» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact95 : ¬(WeaklyLocallyCompactSpace (sp82)) :=
  propLogic67 _ _ _ _ fact73 fact70 fact79 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (sp82)))
private theorem fact96 : ¬(LocallyCompactSpace (sp82)) :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp82)))
private theorem fact97 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic28 _ _ _ fact96 («conditional_rule.sum-locally-compact» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact98 : ¬(TopologyByExample.CountableDimensionalSpace (sp82)) :=
  have h207 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h207
  (by
    let X := ℝ
    let h_uncountable := h207
    exact (TopologyByExample.CocountableTopology.not_countableDimensional))
private theorem fact99 : ¬(ZeroDimensionalSpace (sp82)) :=
  propLogic10 _ _ fact98 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp82)))
private theorem fact100 : ¬(PrespectralSpace (sp82)) :=
  propLogic55 _ _ _ fact74 fact99 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp82)))
private theorem fact101 : ¬(PrespectralSpace (sp44)) :=
  propLogic28 _ _ _ fact100 («conditional_rule.sum-compact-open-basis» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact102 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1322 («conditional_rule.sum-coherent» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact103 : ¬(TopologicalSpace.NoetherianSpace (sp82)) :=
  propLogic6 _ _ _ fact74 fact92 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (sp82)))
private theorem fact104 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic28 _ _ _ fact103 («conditional_rule.sum-noetherian» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact105 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic28 _ _ _ fact99 («conditional_rule.sum-zero-dimensional» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact106 : ¬(Finite (sp44)) :=
  propLogic28 _ _ _ fact92 («conditional_rule.sum-finite» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact107 : ¬(TopologicalSpace.SeparableSpace (sp82)) :=
  have h224 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h224
  (by
    let X := ℝ
    let h_uncountable := h224
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
private theorem fact108 : ¬(Countable (sp82)) :=
  propLogic5 _ _ fact107 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp82)))
private theorem fact109 : ¬(Countable (sp44)) :=
  propLogic28 _ _ _ fact108 («conditional_rule.sum-countable» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact110 : TopologyByExample.SequentiallyDiscreteSpace (sp82) :=
  propLogic59 _ _ _ fact73 fact70 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (sp82)))
private theorem fact111 : ¬(FrechetUrysohnSpace (sp82)) :=
  propLogic16 _ _ _ fact110 fact79 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (sp82)))
private theorem fact112 : ¬(FirstCountableTopology (sp82)) :=
  propLogic5 _ _ fact111 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp82)))
private theorem fact113 : ¬(FirstCountableTopology (sp44)) :=
  propLogic28 _ _ _ fact112 («conditional_rule.sum-first-countable» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact114 : ¬(SecondCountableTopology (sp82)) :=
  propLogic5 _ _ fact107 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (sp82)))
private theorem fact115 : ¬(SecondCountableTopology (sp44)) :=
  propLogic28 _ _ _ fact114 («conditional_rule.sum-second-countable» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact116 : BaireSpace (sp82) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
private theorem fact117 : BaireSpace (sp44) :=
  propLogic43 _ _ _ fact116 Shared00.fact1321 («conditional_rule.sum-baire» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact118 : T0Space (sp44) :=
  propLogic43 _ _ _ fact89 Shared00.fact1332 («conditional_rule.sum-t0» (X := (sp82)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact119 : TopologyByExample.TDSpace (sp71) :=
  propLogic43 _ _ _ Shared03.fact432 fact82 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact120 : TopologyByExample.TDSpace (sp47) :=
  propLogic18 _ _ fact119 («conditional_rule.closed-extension-t-d» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition121 : Nonempty TopologyByExample.Telophase := by
  have h249 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty (sp71) := by
  have h250 : Nonempty TopologyByExample.Telophase := condition121
  let : Nonempty TopologyByExample.Telophase := h250
  have h248 : Nonempty (sp71) := inferInstance
  exact h248
private theorem fact123 : ¬(T1Space (sp47)) :=
  have _h251 : Nonempty (sp71) := condition122
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp71)))
private theorem fact124 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h254 : Nonempty (sp71) := condition122
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp71)))
private theorem fact125 : ¬(T2Space (sp47)) :=
  have _h257 : Nonempty (sp71) := condition122
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp71)))
private theorem fact126 : TopologyByExample.DSpace (sp71) :=
  propLogic43 _ _ _ Shared03.fact1861 fact71 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact127 : TopologyByExample.DSpace (sp47) :=
  propLogic18 _ _ fact126 («conditional_rule.closed-extension-d-space» (X := (sp71)))
private theorem fact128 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic43 _ _ _ Shared03.fact1920 fact75 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact129 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic18 _ _ fact128 («conditional_rule.closed-extension-well-filtered» (X := (sp71)))
private theorem fact130 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic31 _ _ _ fact67 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact131 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic15 _ _ fact130 («conditional_rule.closed-extension-sober» (X := (sp71)))
private theorem fact132 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic31 _ _ _ fact80 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact133 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic14 _ _ fact132 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp71)))
private theorem fact134 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic31 _ _ _ fact83 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact135 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic23 _ _ _ fact134 («conditional_rule.closed-extension-scott» (X := (sp71)))
private theorem fact136 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic31 _ _ _ fact86 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact137 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic15 _ _ fact136 («conditional_rule.closed-extension-b-space» (X := (sp71)))
private theorem fact138 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic31 _ _ _ fact85 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact139 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic15 _ _ fact138 («conditional_rule.closed-extension-c-space» (X := (sp71)))
private theorem fact140 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic31 _ _ _ fact90 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact141 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic15 _ _ fact140 («conditional_rule.closed-extension-core-compact» (X := (sp71)))
private theorem fact142 : ¬(CompactSpace (sp71)) :=
  propLogic31 _ _ _ fact93 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact143 : ¬(CompactSpace (sp47)) :=
  propLogic15 _ _ fact142 («conditional_rule.closed-extension-compact» (X := (sp71)))
private theorem fact144 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic31 _ _ _ fact96 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact145 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic15 _ _ fact144 («conditional_rule.closed-extension-locally-compact» (X := (sp71)))
private theorem fact146 : ¬(PrespectralSpace (sp71)) :=
  propLogic31 _ _ _ fact100 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact147 : ¬(PrespectralSpace (sp47)) :=
  propLogic15 _ _ fact146 («conditional_rule.closed-extension-compact-open-basis» (X := (sp71)))
private theorem fact148 : ¬(TopologyByExample.CoherentSpace (sp71)) :=
  propLogic28 _ _ _ Shared03.fact377 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact149 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic15 _ _ fact148 («conditional_rule.closed-extension-coherent» (X := (sp71)))
private theorem fact150 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic31 _ _ _ fact103 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact151 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic15 _ _ fact150 («conditional_rule.closed-extension-noetherian» (X := (sp71)))
private theorem fact152 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h312 : Nonempty (sp71) := condition122
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact153 : ¬(Finite (sp71)) :=
  propLogic31 _ _ _ fact92 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact154 : ¬(Finite (sp47)) :=
  propLogic15 _ _ fact153 («conditional_rule.closed-extension-finite» (X := (sp71)))
private theorem fact155 : ¬(Countable (sp71)) :=
  propLogic31 _ _ _ fact108 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact156 : ¬(Countable (sp47)) :=
  propLogic15 _ _ fact155 («conditional_rule.closed-extension-countable» (X := (sp71)))
private theorem fact157 : ¬(FirstCountableTopology (sp71)) :=
  propLogic31 _ _ _ fact112 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact158 : ¬(FirstCountableTopology (sp47)) :=
  propLogic15 _ _ fact157 («conditional_rule.closed-extension-first-countable» (X := (sp71)))
private theorem fact159 : ¬(SecondCountableTopology (sp71)) :=
  propLogic31 _ _ _ fact114 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact160 : ¬(SecondCountableTopology (sp47)) :=
  propLogic15 _ _ fact159 («conditional_rule.closed-extension-second-countable» (X := (sp71)))
private theorem fact161 : BaireSpace (sp47) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp71)))
private theorem fact162 : T0Space (sp71) :=
  propLogic43 _ _ _ Shared03.fact436 fact89 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact163 : T0Space (sp47) :=
  propLogic18 _ _ fact162 («conditional_rule.closed-extension-t0» (X := (sp71)))
private theorem fact164 : T1Space (sp71) :=
  propLogic43 _ _ _ Shared03.fact431 fact70 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact165 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic28 _ _ _ Shared03.fact1916 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact166 : ¬(T2Space (sp71)) :=
  propLogic31 _ _ _ fact68 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact167 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic31 _ _ _ fact99 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact168 : BaireSpace (sp71) :=
  propLogic43 _ _ _ Shared03.fact1910 fact116 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp82)))
private theorem fact169 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic15 _ _ fact64 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition170 : Nonempty (sp82) := by
  have h351 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h351
  have h350 : Nonempty (sp82) := (by
    let X := ℝ
    let h_uncountable := h351
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition171 : Nonempty (sp44) := by
  have h352 : Nonempty (sp82) := condition170
  let : Nonempty (sp82) := h352
  have h349 : Nonempty (sp44) := inferInstance
  exact h349
private theorem fact172 : ¬(T1Space (sp27)) :=
  have _h353 : Nonempty (sp44) := condition171
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact173 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h356 : Nonempty (sp44) := condition171
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact174 : ¬(T2Space (sp27)) :=
  have _h359 : Nonempty (sp44) := condition171
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact175 : TopologyByExample.DSpace (sp27) :=
  propLogic18 _ _ fact72 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact176 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic18 _ _ fact76 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact177 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic15 _ _ fact77 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact178 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic15 _ _ fact81 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact179 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic15 _ _ fact84 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact180 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic15 _ _ fact87 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact181 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic15 _ _ fact88 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact182 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic15 _ _ fact91 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact183 : CompactSpace (sp27) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact184 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic15 _ _ fact97 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact185 : ¬(PrespectralSpace (sp27)) :=
  propLogic15 _ _ fact101 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact186 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic15 _ _ fact102 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact187 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic15 _ _ fact104 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact188 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h388 : Nonempty (sp44) := condition171
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact189 : ¬(Finite (sp27)) :=
  propLogic15 _ _ fact106 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact190 : ¬(Countable (sp27)) :=
  propLogic15 _ _ fact109 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact191 : ¬(FirstCountableTopology (sp27)) :=
  propLogic15 _ _ fact113 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact192 : ¬(SecondCountableTopology (sp27)) :=
  propLogic15 _ _ fact115 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact193 : BaireSpace (sp27) :=
  propLogic18 _ _ fact117 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact194 : T0Space (sp27) :=
  propLogic18 _ _ fact118 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact195 : TopologyByExample.TDSpace (sp49) :=
  propLogic18 _ _ fact119 («conditional_rule.open-extension-t-d» (X := (sp71)))
private theorem fact196 : ¬(T1Space (sp49)) :=
  have _h405 : Nonempty (sp71) := condition122
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp71)))
private theorem fact197 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h408 : Nonempty (sp71) := condition122
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp71)))
private theorem fact198 : ¬(T2Space (sp49)) :=
  have _h411 : Nonempty (sp71) := condition122
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp71)))
private theorem fact199 : TopologyByExample.DSpace (sp49) :=
  propLogic18 _ _ fact126 («conditional_rule.open-extension-d-space» (X := (sp71)))
private theorem fact200 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic18 _ _ fact128 («conditional_rule.open-extension-well-filtered» (X := (sp71)))
private theorem fact201 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic15 _ _ fact130 («conditional_rule.open-extension-sober» (X := (sp71)))
private theorem fact202 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic15 _ _ fact132 («conditional_rule.open-extension-alexandrov» (X := (sp71)))
private theorem fact203 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic15 _ _ fact134 («conditional_rule.open-extension-scott» (X := (sp71)))
private theorem fact204 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic15 _ _ fact136 («conditional_rule.open-extension-b-space» (X := (sp71)))
private theorem fact205 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic15 _ _ fact138 («conditional_rule.open-extension-c-space» (X := (sp71)))
private theorem fact206 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic15 _ _ fact140 («conditional_rule.open-extension-core-compact» (X := (sp71)))
private theorem fact207 : CompactSpace (sp49) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp71)))
private theorem fact208 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic15 _ _ fact144 («conditional_rule.open-extension-locally-compact» (X := (sp71)))
private theorem fact209 : ¬(PrespectralSpace (sp49)) :=
  propLogic15 _ _ fact146 («conditional_rule.open-extension-compact-open-basis» (X := (sp71)))
private theorem fact210 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic15 _ _ fact148 («conditional_rule.open-extension-coherent» (X := (sp71)))
private theorem fact211 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic15 _ _ fact150 («conditional_rule.open-extension-noetherian» (X := (sp71)))
private theorem fact212 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h440 : Nonempty (sp71) := condition122
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact213 : ¬(Finite (sp49)) :=
  propLogic15 _ _ fact153 («conditional_rule.open-extension-finite» (X := (sp71)))
private theorem fact214 : ¬(Countable (sp49)) :=
  propLogic15 _ _ fact155 («conditional_rule.open-extension-countable» (X := (sp71)))
private theorem fact215 : ¬(FirstCountableTopology (sp49)) :=
  propLogic15 _ _ fact157 («conditional_rule.open-extension-first-countable» (X := (sp71)))
private theorem fact216 : ¬(SecondCountableTopology (sp49)) :=
  propLogic15 _ _ fact159 («conditional_rule.open-extension-second-countable» (X := (sp71)))
private theorem fact217 : BaireSpace (sp49) :=
  propLogic18 _ _ fact168 («conditional_rule.open-extension-baire» (X := (sp71)))
private theorem fact218 : T0Space (sp49) :=
  propLogic18 _ _ fact162 («conditional_rule.open-extension-t0» (X := (sp71)))
private theorem fact219 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic28 _ _ _ Shared03.fact1868 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact220 : ¬(T1Space (sp66)) :=
  propLogic28 _ _ _ Shared03.fact1873 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact221 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic28 _ _ _ Shared00.fact1327 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact222 : ¬(T2Space (sp66)) :=
  propLogic31 _ _ _ fact68 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact223 : TopologyByExample.DSpace (sp66) :=
  propLogic43 _ _ _ Shared03.fact1865 fact71 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact224 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic43 _ _ _ Shared03.fact1864 fact75 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact225 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic31 _ _ _ fact67 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact226 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic31 _ _ _ fact80 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact227 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic31 _ _ _ fact83 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact228 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic31 _ _ _ fact86 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact229 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic31 _ _ _ fact85 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact230 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic31 _ _ _ fact90 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact231 : ¬(CompactSpace (sp66)) :=
  propLogic31 _ _ _ fact93 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact232 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic31 _ _ _ fact96 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact233 : ¬(PrespectralSpace (sp66)) :=
  propLogic31 _ _ _ fact100 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact234 : TopologyByExample.CoherentSpace (sp82) :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp82)))
private theorem fact235 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic43 _ _ _ Shared00.fact1391 fact234 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact236 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic31 _ _ _ fact103 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact237 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic31 _ _ _ fact99 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact238 : ¬(Finite (sp66)) :=
  propLogic31 _ _ _ fact92 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact239 : ¬(Countable (sp66)) :=
  propLogic31 _ _ _ fact108 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact240 : ¬(FirstCountableTopology (sp66)) :=
  propLogic31 _ _ _ fact112 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact241 : ¬(SecondCountableTopology (sp66)) :=
  propLogic31 _ _ _ fact114 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact242 : BaireSpace (sp66) :=
  propLogic43 _ _ _ Shared00.fact1390 fact116 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact243 : T0Space (sp66) :=
  propLogic43 _ _ _ Shared03.fact1862 fact89 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp82)))
private theorem fact244 : TopologyByExample.TDSpace (sp69) :=
  propLogic2 _ _ fact82 («conditional_rule.closed-extension-t-d» (X := (sp82)))
private theorem fact245 : ¬(T1Space (sp69)) :=
  have _h507 : Nonempty (sp82) := condition170
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp82)))
private theorem fact246 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h510 : Nonempty (sp82) := condition170
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp82)))
private theorem fact247 : ¬(T2Space (sp69)) :=
  have _h513 : Nonempty (sp82) := condition170
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp82)))
private theorem fact248 : TopologyByExample.DSpace (sp69) :=
  propLogic2 _ _ fact71 («conditional_rule.closed-extension-d-space» (X := (sp82)))
private theorem fact249 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic2 _ _ fact75 («conditional_rule.closed-extension-well-filtered» (X := (sp82)))
private theorem fact250 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic4 _ _ fact67 («conditional_rule.closed-extension-sober» (X := (sp82)))
private theorem fact251 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic35 _ _ fact80 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp82)))
private theorem fact252 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic134 _ _ _ fact83 («conditional_rule.closed-extension-scott» (X := (sp82)))
private theorem fact253 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic4 _ _ fact86 («conditional_rule.closed-extension-b-space» (X := (sp82)))
private theorem fact254 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic4 _ _ fact85 («conditional_rule.closed-extension-c-space» (X := (sp82)))
private theorem fact255 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic4 _ _ fact90 («conditional_rule.closed-extension-core-compact» (X := (sp82)))
private theorem fact256 : ¬(CompactSpace (sp69)) :=
  propLogic4 _ _ fact93 («conditional_rule.closed-extension-compact» (X := (sp82)))
private theorem fact257 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic4 _ _ fact96 («conditional_rule.closed-extension-locally-compact» (X := (sp82)))
private theorem fact258 : ¬(PrespectralSpace (sp69)) :=
  propLogic4 _ _ fact100 («conditional_rule.closed-extension-compact-open-basis» (X := (sp82)))
private theorem fact259 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic2 _ _ fact234 («conditional_rule.closed-extension-coherent» (X := (sp82)))
private theorem fact260 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic4 _ _ fact103 («conditional_rule.closed-extension-noetherian» (X := (sp82)))
private theorem fact261 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h542 : Nonempty (sp82) := condition170
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp82)))
private theorem fact262 : ¬(Finite (sp69)) :=
  propLogic4 _ _ fact92 («conditional_rule.closed-extension-finite» (X := (sp82)))
private theorem fact263 : ¬(Countable (sp69)) :=
  propLogic4 _ _ fact108 («conditional_rule.closed-extension-countable» (X := (sp82)))
private theorem fact264 : ¬(FirstCountableTopology (sp69)) :=
  propLogic4 _ _ fact112 («conditional_rule.closed-extension-first-countable» (X := (sp82)))
private theorem fact265 : ¬(SecondCountableTopology (sp69)) :=
  propLogic4 _ _ fact114 («conditional_rule.closed-extension-second-countable» (X := (sp82)))
private theorem fact266 : BaireSpace (sp69) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp82)))
private theorem fact267 : T0Space (sp69) :=
  propLogic2 _ _ fact89 («conditional_rule.closed-extension-t0» (X := (sp82)))
private theorem fact268 : TopologyByExample.TDSpace (sp61) :=
  propLogic78 _ _ _ Shared02.fact1911 fact82 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact269 : T1Space (sp61) :=
  propLogic78 _ _ _ Shared02.fact1904 fact70 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact270 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic13 _ _ _ Shared02.fact1907 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact271 : ¬(T2Space (sp61)) :=
  propLogic20 _ _ _ fact68 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact272 : TopologyByExample.DSpace (sp61) :=
  propLogic78 _ _ _ Shared02.fact1905 fact71 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact273 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic78 _ _ _ Shared02.fact1921 fact75 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact274 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic20 _ _ _ fact67 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact275 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic20 _ _ _ fact80 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact276 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic20 _ _ _ fact83 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact277 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic20 _ _ _ fact86 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact278 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic20 _ _ _ fact85 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact279 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic20 _ _ _ fact90 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact280 : ¬(CompactSpace (sp61)) :=
  propLogic20 _ _ _ fact93 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact281 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic20 _ _ _ fact96 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact282 : ¬(PrespectralSpace (sp61)) :=
  propLogic20 _ _ _ fact100 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact283 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic78 _ _ _ Shared02.fact1890 fact234 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact284 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic20 _ _ _ fact103 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact285 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic20 _ _ _ fact99 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact286 : ¬(Finite (sp61)) :=
  propLogic20 _ _ _ fact92 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact287 : ¬(Countable (sp61)) :=
  propLogic20 _ _ _ fact108 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact288 : ¬(FirstCountableTopology (sp61)) :=
  propLogic20 _ _ _ fact112 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact289 : ¬(SecondCountableTopology (sp61)) :=
  propLogic20 _ _ _ fact114 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact290 : BaireSpace (sp61) :=
  propLogic78 _ _ _ Shared02.fact1885 fact116 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact291 : T0Space (sp61) :=
  propLogic78 _ _ _ Shared02.fact1916 fact89 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp82)))
private theorem fact292 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic15 _ _ fact219 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition293 : Nonempty TopologyByExample.SpecRealSpace := by
  have h608 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition294 : Nonempty (sp66) := by
  have h609 : Nonempty TopologyByExample.SpecRealSpace := condition293
  let : Nonempty TopologyByExample.SpecRealSpace := h609
  have h607 : Nonempty (sp66) := inferInstance
  exact h607
private theorem fact295 : ¬(T1Space (sp45)) :=
  have _h610 : Nonempty (sp66) := condition294
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact296 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h613 : Nonempty (sp66) := condition294
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact297 : ¬(T2Space (sp45)) :=
  have _h616 : Nonempty (sp66) := condition294
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact298 : TopologyByExample.DSpace (sp45) :=
  propLogic18 _ _ fact223 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact299 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic18 _ _ fact224 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact300 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic15 _ _ fact225 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact301 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic15 _ _ fact226 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact302 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic15 _ _ fact227 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact303 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic15 _ _ fact228 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact304 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic15 _ _ fact229 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact305 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic15 _ _ fact230 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact306 : CompactSpace (sp45) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact307 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic15 _ _ fact232 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact308 : ¬(PrespectralSpace (sp45)) :=
  propLogic15 _ _ fact233 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact309 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic18 _ _ fact235 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact310 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic15 _ _ fact236 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact311 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h645 : Nonempty (sp66) := condition294
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact312 : ¬(Finite (sp45)) :=
  propLogic15 _ _ fact238 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact313 : ¬(Countable (sp45)) :=
  propLogic15 _ _ fact239 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact314 : ¬(FirstCountableTopology (sp45)) :=
  propLogic15 _ _ fact240 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact315 : ¬(SecondCountableTopology (sp45)) :=
  propLogic15 _ _ fact241 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact316 : BaireSpace (sp45) :=
  propLogic18 _ _ fact242 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact317 : T0Space (sp45) :=
  propLogic18 _ _ fact243 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact318 : TopologyByExample.TDSpace (sp72) :=
  propLogic18 _ _ fact82 («conditional_rule.open-extension-t-d» (X := (sp82)))
private theorem fact319 : ¬(T1Space (sp72)) :=
  have _h662 : Nonempty (sp82) := condition170
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp82)))
private theorem fact320 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h665 : Nonempty (sp82) := condition170
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp82)))
private theorem fact321 : ¬(T2Space (sp72)) :=
  have _h668 : Nonempty (sp82) := condition170
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp82)))
private theorem fact322 : TopologyByExample.DSpace (sp72) :=
  propLogic18 _ _ fact71 («conditional_rule.open-extension-d-space» (X := (sp82)))
private theorem fact323 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic18 _ _ fact75 («conditional_rule.open-extension-well-filtered» (X := (sp82)))
private theorem fact324 : ¬(TopologyByExample.SoberSpace (sp72)) :=
  propLogic15 _ _ fact67 («conditional_rule.open-extension-sober» (X := (sp82)))
private theorem fact325 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic15 _ _ fact80 («conditional_rule.open-extension-alexandrov» (X := (sp82)))
private theorem fact326 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic15 _ _ fact83 («conditional_rule.open-extension-scott» (X := (sp82)))
private theorem fact327 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic15 _ _ fact86 («conditional_rule.open-extension-b-space» (X := (sp82)))
private theorem fact328 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic15 _ _ fact85 («conditional_rule.open-extension-c-space» (X := (sp82)))
private theorem fact329 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  propLogic15 _ _ fact90 («conditional_rule.open-extension-core-compact» (X := (sp82)))
private theorem fact330 : CompactSpace (sp72) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp82)))
private theorem fact331 : ¬(LocallyCompactSpace (sp72)) :=
  propLogic15 _ _ fact96 («conditional_rule.open-extension-locally-compact» (X := (sp82)))
private theorem fact332 : ¬(PrespectralSpace (sp72)) :=
  propLogic15 _ _ fact100 («conditional_rule.open-extension-compact-open-basis» (X := (sp82)))
private theorem fact333 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic18 _ _ fact234 («conditional_rule.open-extension-coherent» (X := (sp82)))
private theorem fact334 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic15 _ _ fact103 («conditional_rule.open-extension-noetherian» (X := (sp82)))
private theorem fact335 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h697 : Nonempty (sp82) := condition170
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp82)))
private theorem fact336 : ¬(Finite (sp72)) :=
  propLogic15 _ _ fact92 («conditional_rule.open-extension-finite» (X := (sp82)))
private theorem fact337 : ¬(Countable (sp72)) :=
  propLogic15 _ _ fact108 («conditional_rule.open-extension-countable» (X := (sp82)))
private theorem fact338 : ¬(FirstCountableTopology (sp72)) :=
  propLogic15 _ _ fact112 («conditional_rule.open-extension-first-countable» (X := (sp82)))
private theorem fact339 : ¬(SecondCountableTopology (sp72)) :=
  propLogic15 _ _ fact114 («conditional_rule.open-extension-second-countable» (X := (sp82)))
private theorem fact340 : BaireSpace (sp72) :=
  propLogic18 _ _ fact116 («conditional_rule.open-extension-baire» (X := (sp82)))
private theorem fact341 : T0Space (sp72) :=
  propLogic18 _ _ fact89 («conditional_rule.open-extension-t0» (X := (sp82)))
private theorem fact342 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
private theorem fact343 : TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic18 _ _ Shared03.fact390 («conditional_rule.open-extension-noetherian» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition344 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h717 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h718 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h717
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h718
  have h716 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h717
    let h_nonempty := h718
    exact (inferInstance))
  exact h716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition345 : Nonempty TopologyByExample.TwoChainsTopScottSpace := by
  have h720 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  exact h720
private theorem fact346 : ¬(T1Space (sp53)) :=
  have _h719 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition344
  have _h721 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition345
  propLogic13 _ _ _ Shared03.fact988 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact347 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h724 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition344
  have _h725 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition345
  propLogic80 _ _ _ Shared03.fact978 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact348 : ¬(T2Space (sp53)) :=
  have _h728 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition344
  have _h729 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition345
  propLogic13 _ _ _ Shared03.fact990 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact349 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h732 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition344
  have _h733 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition345
  propLogic13 _ _ _ Shared03.fact995 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact350 : ¬(Finite (sp53)) :=
  have _h736 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition344
  have _h737 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition345
  propLogic13 _ _ _ Shared03.fact972 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact351 : ¬(Countable (sp53)) :=
  have _h740 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition344
  have _h741 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition345
  propLogic13 _ _ _ Shared03.fact967 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact352 : ¬(SecondCountableTopology (sp53)) :=
  have _h744 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition345
  propLogic35 _ _ Shared03.fact982 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact353 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic15 _ _ fact31 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition354 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h750 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h750
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition355 : Nonempty (sp52) := by
  have h751 : Nonempty TopologyByExample.NatTopScottSpace := condition354
  let : Nonempty TopologyByExample.NatTopScottSpace := h751
  have h749 : Nonempty (sp52) := inferInstance
  exact h749
private theorem fact356 : ¬(T1Space (sp31)) :=
  have _h752 : Nonempty (sp52) := condition355
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact357 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h755 : Nonempty (sp52) := condition355
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact358 : ¬(T2Space (sp31)) :=
  have _h758 : Nonempty (sp52) := condition355
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact359 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic15 _ _ fact35 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact360 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic15 _ _ fact36 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact361 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic15 _ _ fact37 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact362 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic14 _ _ fact38 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact363 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic23 _ _ _ fact39 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact364 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic15 _ _ fact40 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact365 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic15 _ _ fact41 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact366 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic18 _ _ fact42 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact367 : CompactSpace (sp31) :=
  propLogic18 _ _ fact43 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact368 : LocallyCompactSpace (sp31) :=
  propLogic18 _ _ fact44 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact369 : PrespectralSpace (sp31) :=
  propLogic18 _ _ fact45 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact370 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic18 _ _ fact46 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact371 : TopologicalSpace.NoetherianSpace (sp31) :=
  propLogic18 _ _ fact47 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact372 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h787 : Nonempty (sp52) := condition355
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact373 : ¬(Finite (sp31)) :=
  propLogic15 _ _ fact49 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact374 : Countable (sp31) :=
  propLogic18 _ _ fact50 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact375 : FirstCountableTopology (sp31) :=
  propLogic18 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact376 : SecondCountableTopology (sp31) :=
  propLogic18 _ _ fact52 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact377 : BaireSpace (sp31) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact378 : T0Space (sp31) :=
  propLogic18 _ _ fact54 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact379 : TopologyByExample.TDSpace (sp55) :=
  propLogic18 _ _ Shared01.fact1103 («conditional_rule.closed-extension-t-d» (X := (sp78)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition380 : Nonempty (sp78) := by
  have h805 : Nonempty (CofiniteTopology ℕ) := condition55
  let : Nonempty (CofiniteTopology ℕ) := h805
  have h806 : Nonempty TopologyByExample.NatUpperSpace := condition56
  let : Nonempty TopologyByExample.NatUpperSpace := h806
  have h804 : Nonempty (sp78) := inferInstance
  exact h804
private theorem fact381 : ¬(T1Space (sp55)) :=
  have _h807 : Nonempty (sp78) := condition380
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp78)))
private theorem fact382 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h810 : Nonempty (sp78) := condition380
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp78)))
private theorem fact383 : ¬(T2Space (sp55)) :=
  have _h813 : Nonempty (sp78) := condition380
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp78)))
private theorem fact384 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic15 _ _ Shared01.fact1095 («conditional_rule.closed-extension-d-space» (X := (sp78)))
private theorem fact385 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic15 _ _ Shared01.fact1105 («conditional_rule.closed-extension-well-filtered» (X := (sp78)))
private theorem fact386 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic15 _ _ Shared01.fact1101 («conditional_rule.closed-extension-sober» (X := (sp78)))
private theorem fact387 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic14 _ _ Shared01.fact1079 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp78)))
private theorem fact388 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic23 _ _ _ Shared01.fact1099 («conditional_rule.closed-extension-scott» (X := (sp78)))
private theorem fact389 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic15 _ _ Shared01.fact1083 («conditional_rule.closed-extension-b-space» (X := (sp78)))
private theorem fact390 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic15 _ _ Shared01.fact1088 («conditional_rule.closed-extension-c-space» (X := (sp78)))
private theorem fact391 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic18 _ _ Shared01.fact1093 («conditional_rule.closed-extension-core-compact» (X := (sp78)))
private theorem fact392 : CompactSpace (sp55) :=
  propLogic18 _ _ Shared01.fact1091 («conditional_rule.closed-extension-compact» (X := (sp78)))
private theorem fact393 : LocallyCompactSpace (sp55) :=
  propLogic18 _ _ Shared01.fact1097 («conditional_rule.closed-extension-locally-compact» (X := (sp78)))
private theorem fact394 : PrespectralSpace (sp55) :=
  propLogic18 _ _ Shared01.fact1092 («conditional_rule.closed-extension-compact-open-basis» (X := (sp78)))
private theorem fact395 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic18 _ _ Shared01.fact1090 («conditional_rule.closed-extension-coherent» (X := (sp78)))
private theorem fact396 : TopologicalSpace.NoetherianSpace (sp55) :=
  propLogic18 _ _ Shared01.fact1089 («conditional_rule.closed-extension-noetherian» (X := (sp78)))
private theorem fact397 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h842 : Nonempty (sp78) := condition380
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp78)))
private theorem fact398 : ¬(Finite (sp55)) :=
  propLogic15 _ _ fact61 («conditional_rule.closed-extension-finite» (X := (sp78)))
private theorem fact399 : Countable (sp55) :=
  propLogic18 _ _ Shared01.fact1094 («conditional_rule.closed-extension-countable» (X := (sp78)))
private theorem fact400 : FirstCountableTopology (sp55) :=
  propLogic18 _ _ Shared01.fact1096 («conditional_rule.closed-extension-first-countable» (X := (sp78)))
private theorem fact401 : SecondCountableTopology (sp55) :=
  propLogic18 _ _ Shared01.fact1100 («conditional_rule.closed-extension-second-countable» (X := (sp78)))
private theorem fact402 : BaireSpace (sp55) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp78)))
private theorem fact403 : T0Space (sp55) :=
  propLogic18 _ _ Shared01.fact1104 («conditional_rule.closed-extension-t0» (X := (sp78)))
private theorem fact404 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic15 _ _ Shared03.fact247 («conditional_rule.closed-extension-t-d» (X := (sp76)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition405 : Nonempty (sp76) := by
  have h860 : Nonempty (CofiniteTopology ℕ) := condition55
  let : Nonempty (CofiniteTopology ℕ) := h860
  have h861 : Nonempty TopologyByExample.NatTopScottSpace := condition354
  let : Nonempty TopologyByExample.NatTopScottSpace := h861
  have h859 : Nonempty (sp76) := inferInstance
  exact h859
private theorem fact406 : ¬(T1Space (sp54)) :=
  have _h862 : Nonempty (sp76) := condition405
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp76)))
private theorem fact407 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h865 : Nonempty (sp76) := condition405
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp76)))
private theorem fact408 : ¬(T2Space (sp54)) :=
  have _h868 : Nonempty (sp76) := condition405
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp76)))
private theorem fact409 : TopologyByExample.DSpace (sp54) :=
  propLogic18 _ _ Shared03.fact215 («conditional_rule.closed-extension-d-space» (X := (sp76)))
private theorem fact410 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic15 _ _ Shared03.fact257 («conditional_rule.closed-extension-well-filtered» (X := (sp76)))
private theorem fact411 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic15 _ _ Shared03.fact243 («conditional_rule.closed-extension-sober» (X := (sp76)))
private theorem fact412 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic14 _ _ Shared02.fact340 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp76)))
private theorem fact413 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic23 _ _ _ Shared02.fact410 («conditional_rule.closed-extension-scott» (X := (sp76)))
private theorem fact414 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic15 _ _ Shared02.fact349 («conditional_rule.closed-extension-b-space» (X := (sp76)))
private theorem fact415 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic15 _ _ Shared02.fact353 («conditional_rule.closed-extension-c-space» (X := (sp76)))
private theorem fact416 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic18 _ _ Shared03.fact203 («conditional_rule.closed-extension-core-compact» (X := (sp76)))
private theorem fact417 : CompactSpace (sp54) :=
  propLogic18 _ _ Shared02.fact361 («conditional_rule.closed-extension-compact» (X := (sp76)))
private theorem fact418 : LocallyCompactSpace (sp54) :=
  propLogic18 _ _ Shared00.fact1128 («conditional_rule.closed-extension-locally-compact» (X := (sp76)))
private theorem fact419 : PrespectralSpace (sp54) :=
  propLogic18 _ _ Shared00.fact1114 («conditional_rule.closed-extension-compact-open-basis» (X := (sp76)))
private theorem fact420 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic18 _ _ Shared00.fact1111 («conditional_rule.closed-extension-coherent» (X := (sp76)))
private theorem fact421 : TopologicalSpace.NoetherianSpace (sp54) :=
  propLogic18 _ _ Shared00.fact1110 («conditional_rule.closed-extension-noetherian» (X := (sp76)))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h897 : Nonempty (sp76) := condition405
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact423 : ¬(Finite (sp54)) :=
  propLogic15 _ _ Shared02.fact391 («conditional_rule.closed-extension-finite» (X := (sp76)))
private theorem fact424 : Countable (sp54) :=
  propLogic18 _ _ Shared00.fact1116 («conditional_rule.closed-extension-countable» (X := (sp76)))
private theorem fact425 : FirstCountableTopology (sp54) :=
  propLogic18 _ _ Shared03.fact226 («conditional_rule.closed-extension-first-countable» (X := (sp76)))
private theorem fact426 : SecondCountableTopology (sp54) :=
  propLogic18 _ _ Shared03.fact238 («conditional_rule.closed-extension-second-countable» (X := (sp76)))
private theorem fact427 : BaireSpace (sp54) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp76)))
private theorem fact428 : T0Space (sp54) :=
  propLogic18 _ _ Shared03.fact252 («conditional_rule.closed-extension-t0» (X := (sp76)))
private theorem fact429 : TopologyByExample.TDSpace (sp80) :=
  propLogic18 _ _ Shared03.fact1039 («conditional_rule.closed-extension-t-d» (X := (CofiniteTopology ℕ)))
private theorem fact430 : ¬(T1Space (sp80)) :=
  have _h914 : Nonempty (CofiniteTopology ℕ) := condition55
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (CofiniteTopology ℕ)))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp80)) :=
  have _h917 : Nonempty (CofiniteTopology ℕ) := condition55
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
private theorem fact432 : ¬(T2Space (sp80)) :=
  have _h920 : Nonempty (CofiniteTopology ℕ) := condition55
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (CofiniteTopology ℕ)))
private theorem fact433 : TopologyByExample.DSpace (sp80) :=
  propLogic18 _ _ Shared03.fact213 («conditional_rule.closed-extension-d-space» (X := (CofiniteTopology ℕ)))
private theorem fact434 : ¬(TopologyByExample.WellFilteredSpace (sp80)) :=
  propLogic15 _ _ Shared03.fact10 («conditional_rule.closed-extension-well-filtered» (X := (CofiniteTopology ℕ)))
private theorem fact435 : ¬(TopologyByExample.SoberSpace (sp80)) :=
  propLogic15 _ _ Shared03.fact11 («conditional_rule.closed-extension-sober» (X := (CofiniteTopology ℕ)))
private theorem fact436 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic14 _ _ Shared02.fact338 («conditional_rule.closed-extension-alexandrov-reflection» (X := (CofiniteTopology ℕ)))
private theorem fact437 : ¬(TopologyByExample.ScottTopologySpace (sp80)) :=
  propLogic23 _ _ _ Shared02.fact409 («conditional_rule.closed-extension-scott» (X := (CofiniteTopology ℕ)))
private theorem fact438 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic15 _ _ Shared02.fact348 («conditional_rule.closed-extension-b-space» (X := (CofiniteTopology ℕ)))
private theorem fact439 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic15 _ _ Shared02.fact347 («conditional_rule.closed-extension-c-space» (X := (CofiniteTopology ℕ)))
private theorem fact440 : TopologyByExample.CoreCompactSpace (sp80) :=
  propLogic18 _ _ Shared03.fact27 («conditional_rule.closed-extension-core-compact» (X := (CofiniteTopology ℕ)))
private theorem fact441 : CompactSpace (sp80) :=
  propLogic18 _ _ Shared03.fact19 («conditional_rule.closed-extension-compact» (X := (CofiniteTopology ℕ)))
private theorem fact442 : LocallyCompactSpace (sp80) :=
  propLogic18 _ _ Shared03.fact26 («conditional_rule.closed-extension-locally-compact» (X := (CofiniteTopology ℕ)))
private theorem fact443 : PrespectralSpace (sp80) :=
  propLogic18 _ _ Shared03.fact23 («conditional_rule.closed-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
private theorem fact444 : TopologyByExample.CoherentSpace (sp80) :=
  propLogic18 _ _ Shared02.fact470 («conditional_rule.closed-extension-coherent» (X := (CofiniteTopology ℕ)))
private theorem fact445 : TopologicalSpace.NoetherianSpace (sp80) :=
  propLogic18 _ _ Shared03.fact22 («conditional_rule.closed-extension-noetherian» (X := (CofiniteTopology ℕ)))
private theorem fact446 : ¬(ZeroDimensionalSpace (sp80)) :=
  have _h949 : Nonempty (CofiniteTopology ℕ) := condition55
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
private theorem fact447 : ¬(Finite (sp80)) :=
  propLogic15 _ _ Shared02.fact390 («conditional_rule.closed-extension-finite» (X := (CofiniteTopology ℕ)))
private theorem fact448 : Countable (sp80) :=
  propLogic18 _ _ Shared03.fact1006 («conditional_rule.closed-extension-countable» (X := (CofiniteTopology ℕ)))
private theorem fact449 : FirstCountableTopology (sp80) :=
  propLogic18 _ _ Shared03.fact40 («conditional_rule.closed-extension-first-countable» (X := (CofiniteTopology ℕ)))
private theorem fact450 : SecondCountableTopology (sp80) :=
  propLogic18 _ _ Shared03.fact39 («conditional_rule.closed-extension-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact451 : BaireSpace (sp80) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (CofiniteTopology ℕ)))
private theorem fact452 : T0Space (sp80) :=
  propLogic18 _ _ Shared03.fact52 («conditional_rule.closed-extension-t0» (X := (CofiniteTopology ℕ)))
private theorem fact453 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic13 _ _ _ Shared00.fact1295 («conditional_rule.sum-t-d» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact454 : ¬(T1Space (sp3)) :=
  propLogic13 _ _ _ Shared00.fact1299 («conditional_rule.sum-t1» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact455 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact525 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact456 : ¬(T2Space (sp3)) :=
  propLogic20 _ _ _ Shared00.fact534 («conditional_rule.sum-t2» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact457 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic13 _ _ _ Shared00.fact1291 («conditional_rule.sum-d-space» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact458 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact536 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact459 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact530 («conditional_rule.sum-sober» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact460 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic20 _ _ _ Shared00.fact497 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact461 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact527 («conditional_rule.sum-scott» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact462 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact502 («conditional_rule.sum-b-space» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact463 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact512 («conditional_rule.sum-c-space» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact464 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic78 _ _ _ Shared00.fact1281 Shared00.fact517 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact465 : CompactSpace (sp3) :=
  propLogic78 _ _ _ Shared00.fact1276 Shared00.fact515 («conditional_rule.sum-compact» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact466 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact511 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact467 : ¬(PrespectralSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact501 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact468 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact514 («conditional_rule.sum-coherent» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact469 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact526 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact470 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact537 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact471 : ¬(Finite (sp3)) :=
  propLogic20 _ _ _ Shared00.fact523 («conditional_rule.sum-finite» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact472 : Countable (sp3) :=
  propLogic78 _ _ _ Shared00.fact1284 Shared00.fact518 («conditional_rule.sum-countable» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact473 : ¬(FirstCountableTopology (sp3)) :=
  propLogic20 _ _ _ Shared00.fact496 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact474 : ¬(SecondCountableTopology (sp3)) :=
  propLogic20 _ _ _ Shared00.fact528 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact475 : ¬(BaireSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact510 («conditional_rule.sum-baire» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact476 : T0Space (sp3) :=
  propLogic78 _ _ _ Shared00.fact1298 Shared00.fact533 («conditional_rule.sum-t0» (X := (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp67)))
private theorem fact477 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic13 _ _ _ Shared02.fact1522 («conditional_rule.sum-t-d» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact478 : ¬(T1Space (sp0)) :=
  propLogic13 _ _ _ Shared02.fact1533 («conditional_rule.sum-t1» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact479 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic20 _ _ _ Shared01.fact499 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact480 : ¬(T2Space (sp0)) :=
  propLogic20 _ _ _ Shared01.fact510 («conditional_rule.sum-t2» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact481 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic13 _ _ _ Shared02.fact1518 («conditional_rule.sum-d-space» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact482 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic20 _ _ _ Shared01.fact512 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact483 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic20 _ _ _ Shared01.fact505 («conditional_rule.sum-sober» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact484 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic20 _ _ _ Shared01.fact467 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact485 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic20 _ _ _ Shared01.fact501 («conditional_rule.sum-scott» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact486 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic20 _ _ _ Shared01.fact473 («conditional_rule.sum-b-space» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact487 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic20 _ _ _ Shared01.fact478 («conditional_rule.sum-c-space» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact488 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic78 _ _ _ Shared02.fact1507 Shared01.fact485 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact489 : CompactSpace (sp0) :=
  propLogic78 _ _ _ Shared02.fact1497 Shared01.fact482 («conditional_rule.sum-compact» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact490 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic20 _ _ _ Shared01.fact477 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact491 : ¬(PrespectralSpace (sp0)) :=
  propLogic20 _ _ _ Shared01.fact472 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact492 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic20 _ _ _ Shared01.fact481 («conditional_rule.sum-coherent» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact493 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic20 _ _ _ Shared01.fact500 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact494 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic20 _ _ _ Shared01.fact513 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact495 : ¬(Finite (sp0)) :=
  propLogic20 _ _ _ Shared01.fact496 («conditional_rule.sum-finite» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact496 : Countable (sp0) :=
  propLogic78 _ _ _ Shared02.fact1514 Shared01.fact488 («conditional_rule.sum-countable» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact497 : ¬(FirstCountableTopology (sp0)) :=
  propLogic20 _ _ _ Shared01.fact466 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact498 : ¬(SecondCountableTopology (sp0)) :=
  propLogic20 _ _ _ Shared01.fact502 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact499 : BaireSpace (sp0) :=
  propLogic78 _ _ _ Shared02.fact1488 Shared01.fact475 («conditional_rule.sum-baire» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact500 : T0Space (sp0) :=
  propLogic78 _ _ _ Shared02.fact1529 Shared01.fact509 («conditional_rule.sum-t0» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp41)))
private theorem fact501 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic13 _ _ _ Shared03.fact1870 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact502 : ¬(T1Space (sp12)) :=
  propLogic13 _ _ _ Shared03.fact1875 («conditional_rule.sum-t1» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact503 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact525 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact504 : ¬(T2Space (sp12)) :=
  propLogic20 _ _ _ Shared00.fact534 («conditional_rule.sum-t2» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact505 : TopologyByExample.DSpace (sp12) :=
  propLogic78 _ _ _ Shared03.fact1867 Shared00.fact520 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact506 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact536 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact507 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact530 («conditional_rule.sum-sober» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact508 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic20 _ _ _ Shared00.fact497 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact509 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact527 («conditional_rule.sum-scott» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact510 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact502 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact511 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact512 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact512 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic78 _ _ _ Shared03.fact1856 Shared00.fact517 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact513 : CompactSpace (sp12) :=
  propLogic78 _ _ _ Shared03.fact1851 Shared00.fact515 («conditional_rule.sum-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact514 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact511 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact515 : ¬(PrespectralSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact501 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact516 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact514 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact517 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact526 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact518 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact537 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact519 : ¬(Finite (sp12)) :=
  propLogic20 _ _ _ Shared00.fact523 («conditional_rule.sum-finite» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact520 : ¬(Countable (sp12)) :=
  propLogic13 _ _ _ Shared03.fact1860 («conditional_rule.sum-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact521 : ¬(FirstCountableTopology (sp12)) :=
  propLogic20 _ _ _ Shared00.fact496 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact522 : ¬(SecondCountableTopology (sp12)) :=
  propLogic20 _ _ _ Shared00.fact528 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact523 : ¬(BaireSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact510 («conditional_rule.sum-baire» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact524 : T0Space (sp12) :=
  propLogic78 _ _ _ Shared03.fact1872 Shared00.fact533 («conditional_rule.sum-t0» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp67)))
private theorem fact525 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic13 _ _ _ Shared01.fact1757 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact526 : ¬(T1Space (sp5)) :=
  propLogic13 _ _ _ Shared01.fact1762 («conditional_rule.sum-t1» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact527 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact499 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact528 : ¬(T2Space (sp5)) :=
  propLogic20 _ _ _ Shared01.fact510 («conditional_rule.sum-t2» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact529 : TopologyByExample.DSpace (sp5) :=
  propLogic78 _ _ _ Shared01.fact1755 Shared01.fact492 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact530 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact512 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact531 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact505 («conditional_rule.sum-sober» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact532 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic20 _ _ _ Shared01.fact467 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact533 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact501 («conditional_rule.sum-scott» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact534 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact473 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact535 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact478 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact536 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic78 _ _ _ Shared01.fact1746 Shared01.fact485 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact537 : CompactSpace (sp5) :=
  propLogic78 _ _ _ Shared01.fact1740 Shared01.fact482 («conditional_rule.sum-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact538 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact477 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact539 : ¬(PrespectralSpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact472 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact540 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact481 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact541 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact500 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact542 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact513 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact543 : ¬(Finite (sp5)) :=
  propLogic20 _ _ _ Shared01.fact496 («conditional_rule.sum-finite» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact544 : ¬(Countable (sp5)) :=
  propLogic13 _ _ _ Shared01.fact1752 («conditional_rule.sum-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact545 : ¬(FirstCountableTopology (sp5)) :=
  propLogic20 _ _ _ Shared01.fact466 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact546 : ¬(SecondCountableTopology (sp5)) :=
  propLogic20 _ _ _ Shared01.fact502 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact547 : BaireSpace (sp5) :=
  propLogic78 _ _ _ Shared01.fact1737 Shared01.fact475 («conditional_rule.sum-baire» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact548 : T0Space (sp5) :=
  propLogic78 _ _ _ Shared01.fact1760 Shared01.fact509 («conditional_rule.sum-t0» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (sp41)))
private theorem fact549 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic20 _ _ _ Shared03.fact246 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact550 : ¬(T1Space (sp39)) :=
  propLogic20 _ _ _ Shared03.fact654 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact551 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic13 _ _ _ Shared00.fact525 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact552 : ¬(T2Space (sp39)) :=
  propLogic13 _ _ _ Shared00.fact534 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact553 : TopologyByExample.DSpace (sp39) :=
  propLogic78 _ _ _ Shared00.fact520 Shared03.fact214 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact554 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic13 _ _ _ Shared00.fact536 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact555 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic13 _ _ _ Shared00.fact530 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact556 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic13 _ _ _ Shared00.fact497 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact557 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic13 _ _ _ Shared00.fact527 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact558 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic13 _ _ _ Shared00.fact502 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact559 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic13 _ _ _ Shared00.fact512 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact560 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic78 _ _ _ Shared00.fact517 Shared03.fact202 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact561 : CompactSpace (sp39) :=
  propLogic78 _ _ _ Shared00.fact515 Shared03.fact649 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact562 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic13 _ _ _ Shared00.fact511 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact563 : ¬(PrespectralSpace (sp39)) :=
  propLogic13 _ _ _ Shared00.fact501 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact564 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic13 _ _ _ Shared00.fact514 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact565 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic13 _ _ _ Shared00.fact526 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact566 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic13 _ _ _ Shared00.fact537 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact567 : ¬(Finite (sp39)) :=
  propLogic13 _ _ _ Shared00.fact523 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact568 : Countable (sp39) :=
  propLogic78 _ _ _ Shared00.fact518 Shared03.fact223 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact569 : ¬(FirstCountableTopology (sp39)) :=
  propLogic13 _ _ _ Shared00.fact496 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact570 : ¬(SecondCountableTopology (sp39)) :=
  propLogic13 _ _ _ Shared00.fact528 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact571 : ¬(BaireSpace (sp39)) :=
  propLogic13 _ _ _ Shared00.fact510 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact572 : T0Space (sp39) :=
  propLogic78 _ _ _ Shared00.fact533 Shared03.fact251 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact573 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic20 _ _ _ Shared03.fact246 («conditional_rule.sum-t-d» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact574 : ¬(T1Space (sp20)) :=
  propLogic20 _ _ _ Shared03.fact654 («conditional_rule.sum-t1» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact575 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact499 («conditional_rule.sum-kc-space» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact576 : ¬(T2Space (sp20)) :=
  propLogic13 _ _ _ Shared01.fact510 («conditional_rule.sum-t2» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact577 : TopologyByExample.DSpace (sp20) :=
  propLogic78 _ _ _ Shared01.fact492 Shared03.fact214 («conditional_rule.sum-d-space» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact578 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact512 («conditional_rule.sum-well-filtered» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact579 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact505 («conditional_rule.sum-sober» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact580 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic13 _ _ _ Shared01.fact467 («conditional_rule.sum-alexandrov» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact581 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact501 («conditional_rule.sum-scott» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact582 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact473 («conditional_rule.sum-b-space» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact583 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact478 («conditional_rule.sum-c-space» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact584 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic78 _ _ _ Shared01.fact485 Shared03.fact202 («conditional_rule.sum-core-compact» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact585 : CompactSpace (sp20) :=
  propLogic78 _ _ _ Shared01.fact482 Shared03.fact649 («conditional_rule.sum-compact» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact586 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact477 («conditional_rule.sum-locally-compact» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact587 : ¬(PrespectralSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact472 («conditional_rule.sum-compact-open-basis» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact588 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact481 («conditional_rule.sum-coherent» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact589 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact500 («conditional_rule.sum-noetherian» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact590 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic13 _ _ _ Shared01.fact513 («conditional_rule.sum-zero-dimensional» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact591 : ¬(Finite (sp20)) :=
  propLogic13 _ _ _ Shared01.fact496 («conditional_rule.sum-finite» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact592 : Countable (sp20) :=
  propLogic78 _ _ _ Shared01.fact488 Shared03.fact223 («conditional_rule.sum-countable» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact593 : ¬(FirstCountableTopology (sp20)) :=
  propLogic13 _ _ _ Shared01.fact466 («conditional_rule.sum-first-countable» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact594 : ¬(SecondCountableTopology (sp20)) :=
  propLogic13 _ _ _ Shared01.fact502 («conditional_rule.sum-second-countable» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact595 : BaireSpace (sp20) :=
  propLogic78 _ _ _ Shared01.fact475 Shared03.fact646 («conditional_rule.sum-baire» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact596 : T0Space (sp20) :=
  propLogic78 _ _ _ Shared01.fact509 Shared03.fact251 («conditional_rule.sum-t0» (X := (sp41)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact597 : TopologyByExample.TDSpace (sp13) :=
  propLogic78 _ _ _ Shared03.fact434 Shared00.fact531 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact598 : ¬(T1Space (sp13)) :=
  propLogic13 _ _ _ Shared03.fact1876 («conditional_rule.sum-t1» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact599 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic20 _ _ _ Shared00.fact525 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact600 : ¬(T2Space (sp13)) :=
  propLogic20 _ _ _ Shared00.fact534 («conditional_rule.sum-t2» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact601 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic13 _ _ _ Shared03.fact404 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact602 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic20 _ _ _ Shared00.fact536 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact603 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic20 _ _ _ Shared00.fact530 («conditional_rule.sum-sober» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact604 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic20 _ _ _ Shared00.fact497 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact605 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic20 _ _ _ Shared00.fact527 («conditional_rule.sum-scott» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact606 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic20 _ _ _ Shared00.fact502 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact607 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic20 _ _ _ Shared00.fact512 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact608 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic78 _ _ _ Shared03.fact395 Shared00.fact517 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact609 : CompactSpace (sp13) :=
  propLogic78 _ _ _ Shared03.fact383 Shared00.fact515 («conditional_rule.sum-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact610 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic20 _ _ _ Shared00.fact511 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact611 : ¬(PrespectralSpace (sp13)) :=
  propLogic20 _ _ _ Shared00.fact501 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact612 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic20 _ _ _ Shared00.fact514 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact613 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic20 _ _ _ Shared00.fact526 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact614 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic20 _ _ _ Shared00.fact537 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact615 : ¬(Finite (sp13)) :=
  propLogic20 _ _ _ Shared00.fact523 («conditional_rule.sum-finite» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact616 : ¬(Countable (sp13)) :=
  propLogic13 _ _ _ Shared03.fact401 («conditional_rule.sum-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact617 : ¬(FirstCountableTopology (sp13)) :=
  propLogic20 _ _ _ Shared00.fact496 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact618 : ¬(SecondCountableTopology (sp13)) :=
  propLogic20 _ _ _ Shared00.fact528 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact619 : ¬(BaireSpace (sp13)) :=
  propLogic20 _ _ _ Shared00.fact510 («conditional_rule.sum-baire» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact620 : T0Space (sp13) :=
  propLogic78 _ _ _ Shared03.fact439 Shared00.fact533 («conditional_rule.sum-t0» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) (Y := (sp67)))
private theorem fact621 : TopologyByExample.TDSpace (sp1) :=
  propLogic78 _ _ _ Shared03.fact435 Shared01.fact506 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact622 : ¬(T1Space (sp1)) :=
  propLogic13 _ _ _ Shared03.fact441 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact623 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact416 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact624 : ¬(T2Space (sp1)) :=
  propLogic13 _ _ _ Shared03.fact442 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact625 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact405 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact626 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact445 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact627 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact430 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact628 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic13 _ _ _ Shared03.fact363 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact629 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact424 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact630 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact372 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact631 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact376 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact632 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic78 _ _ _ Shared03.fact396 Shared01.fact485 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact633 : CompactSpace (sp1) :=
  propLogic78 _ _ _ Shared03.fact384 Shared01.fact482 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact634 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic20 _ _ _ Shared01.fact477 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact635 : ¬(PrespectralSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact387 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact636 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact379 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact637 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact419 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact638 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact446 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact639 : ¬(Finite (sp1)) :=
  propLogic13 _ _ _ Shared03.fact410 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact640 : ¬(Countable (sp1)) :=
  propLogic13 _ _ _ Shared03.fact402 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact641 : ¬(FirstCountableTopology (sp1)) :=
  propLogic13 _ _ _ Shared03.fact413 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact642 : ¬(SecondCountableTopology (sp1)) :=
  propLogic13 _ _ _ Shared03.fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact643 : BaireSpace (sp1) :=
  propLogic78 _ _ _ Shared03.fact373 Shared01.fact475 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact644 : T0Space (sp1) :=
  propLogic78 _ _ _ Shared03.fact440 Shared01.fact509 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) (Y := (sp41)))
private theorem fact645 : TopologyByExample.TDSpace (sp42) :=
  propLogic78 _ _ _ Shared00.fact531 Shared03.fact344 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact646 : ¬(T1Space (sp42)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact647 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact525 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact648 : ¬(T2Space (sp42)) :=
  propLogic13 _ _ _ Shared00.fact534 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact649 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic20 _ _ _ Shared03.fact306 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact650 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact536 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact651 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact530 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact652 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic13 _ _ _ Shared00.fact497 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact653 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact527 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact654 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact502 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact655 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact512 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact656 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic78 _ _ _ Shared00.fact517 Shared03.fact296 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact657 : CompactSpace (sp42) :=
  propLogic78 _ _ _ Shared00.fact515 Shared03.fact284 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact658 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact511 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact659 : ¬(PrespectralSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact501 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact660 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact514 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact661 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact526 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact662 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact537 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact663 : ¬(Finite (sp42)) :=
  propLogic13 _ _ _ Shared00.fact523 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact664 : Countable (sp42) :=
  propLogic78 _ _ _ Shared00.fact518 Shared03.fact302 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact665 : ¬(FirstCountableTopology (sp42)) :=
  propLogic13 _ _ _ Shared00.fact496 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact666 : ¬(SecondCountableTopology (sp42)) :=
  propLogic13 _ _ _ Shared00.fact528 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact667 : ¬(BaireSpace (sp42)) :=
  propLogic13 _ _ _ Shared00.fact510 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact668 : T0Space (sp42) :=
  propLogic78 _ _ _ Shared00.fact533 Shared03.fact343 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact669 : TopologyByExample.TDSpace (sp18) :=
  propLogic78 _ _ _ Shared01.fact506 Shared01.fact1157 («conditional_rule.sum-t-d» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact670 : ¬(T1Space (sp18)) :=
  propLogic20 _ _ _ Shared03.fact1461 («conditional_rule.sum-t1» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact671 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic13 _ _ _ Shared01.fact499 («conditional_rule.sum-kc-space» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact672 : ¬(T2Space (sp18)) :=
  propLogic13 _ _ _ Shared01.fact510 («conditional_rule.sum-t2» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact673 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact1444 («conditional_rule.sum-d-space» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact674 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic13 _ _ _ Shared01.fact512 («conditional_rule.sum-well-filtered» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact675 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic13 _ _ _ Shared01.fact505 («conditional_rule.sum-sober» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact676 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic13 _ _ _ Shared01.fact467 («conditional_rule.sum-alexandrov» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact677 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic13 _ _ _ Shared01.fact501 («conditional_rule.sum-scott» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact678 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic13 _ _ _ Shared01.fact473 («conditional_rule.sum-b-space» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact679 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic13 _ _ _ Shared01.fact478 («conditional_rule.sum-c-space» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact680 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic78 _ _ _ Shared01.fact485 Shared03.fact1441 («conditional_rule.sum-core-compact» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact681 : CompactSpace (sp18) :=
  propLogic78 _ _ _ Shared01.fact482 Shared02.fact1952 («conditional_rule.sum-compact» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact682 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic13 _ _ _ Shared01.fact477 («conditional_rule.sum-locally-compact» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact683 : ¬(PrespectralSpace (sp18)) :=
  propLogic13 _ _ _ Shared01.fact472 («conditional_rule.sum-compact-open-basis» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact684 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic13 _ _ _ Shared01.fact481 («conditional_rule.sum-coherent» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact685 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic13 _ _ _ Shared01.fact500 («conditional_rule.sum-noetherian» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact686 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic13 _ _ _ Shared01.fact513 («conditional_rule.sum-zero-dimensional» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact687 : ¬(Finite (sp18)) :=
  propLogic13 _ _ _ Shared01.fact496 («conditional_rule.sum-finite» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact688 : Countable (sp18) :=
  propLogic78 _ _ _ Shared01.fact488 Shared03.fact1619 («conditional_rule.sum-countable» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact689 : ¬(FirstCountableTopology (sp18)) :=
  propLogic13 _ _ _ Shared01.fact466 («conditional_rule.sum-first-countable» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact690 : ¬(SecondCountableTopology (sp18)) :=
  propLogic13 _ _ _ Shared01.fact502 («conditional_rule.sum-second-countable» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact691 : BaireSpace (sp18) :=
  propLogic78 _ _ _ Shared01.fact475 Shared03.fact1436 («conditional_rule.sum-baire» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact692 : T0Space (sp18) :=
  propLogic78 _ _ _ Shared01.fact509 Shared03.fact1456 («conditional_rule.sum-t0» (X := (sp41)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact693 : TopologyByExample.TDSpace (sp8) :=
  propLogic43 _ _ _ Shared02.fact924 Shared00.fact531 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact694 : ¬(T1Space (sp8)) :=
  propLogic28 _ _ _ Shared02.fact928 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact695 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic31 _ _ _ Shared00.fact525 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact696 : ¬(T2Space (sp8)) :=
  propLogic31 _ _ _ Shared00.fact534 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact697 : TopologyByExample.DSpace (sp8) :=
  propLogic43 _ _ _ Shared02.fact920 Shared00.fact520 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact698 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic31 _ _ _ Shared00.fact536 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact699 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic31 _ _ _ Shared00.fact530 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact700 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic31 _ _ _ Shared00.fact497 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact701 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic31 _ _ _ Shared00.fact527 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact702 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic31 _ _ _ Shared00.fact502 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact703 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic31 _ _ _ Shared00.fact512 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact704 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic43 _ _ _ Shared02.fact915 Shared00.fact517 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact705 : CompactSpace (sp8) :=
  propLogic43 _ _ _ Shared02.fact913 Shared00.fact515 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact706 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic31 _ _ _ Shared00.fact511 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact707 : ¬(PrespectralSpace (sp8)) :=
  propLogic31 _ _ _ Shared00.fact501 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact708 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic31 _ _ _ Shared00.fact514 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact709 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic31 _ _ _ Shared00.fact526 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact710 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic31 _ _ _ Shared00.fact537 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact711 : ¬(Finite (sp8)) :=
  propLogic31 _ _ _ Shared00.fact523 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact712 : ¬(Countable (sp8)) :=
  propLogic28 _ _ _ Shared02.fact917 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact713 : ¬(FirstCountableTopology (sp8)) :=
  propLogic31 _ _ _ Shared00.fact496 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact714 : ¬(SecondCountableTopology (sp8)) :=
  propLogic31 _ _ _ Shared00.fact528 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact715 : ¬(BaireSpace (sp8)) :=
  propLogic31 _ _ _ Shared00.fact510 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact716 : T0Space (sp8) :=
  propLogic43 _ _ _ Shared02.fact926 Shared00.fact533 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp67)))
private theorem fact717 : TopologyByExample.TDSpace (sp2) :=
  propLogic78 _ _ _ Shared01.fact147 Shared01.fact506 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact718 : ¬(T1Space (sp2)) :=
  propLogic13 _ _ _ Shared01.fact151 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact719 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact135 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact720 : ¬(T2Space (sp2)) :=
  propLogic13 _ _ _ Shared01.fact152 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact721 : TopologyByExample.DSpace (sp2) :=
  propLogic78 _ _ _ Shared01.fact129 Shared01.fact492 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact722 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact154 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact723 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact144 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact724 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic13 _ _ _ Shared01.fact101 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact725 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact140 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact726 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact103 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact727 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact106 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact728 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic78 _ _ _ Shared01.fact119 Shared01.fact485 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact729 : CompactSpace (sp2) :=
  propLogic78 _ _ _ Shared01.fact112 Shared01.fact482 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact730 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic20 _ _ _ Shared01.fact477 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact731 : ¬(PrespectralSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact115 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact732 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact109 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact733 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact138 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact734 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic13 _ _ _ Shared01.fact155 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact735 : ¬(Finite (sp2)) :=
  propLogic13 _ _ _ Shared01.fact131 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact736 : ¬(Countable (sp2)) :=
  propLogic13 _ _ _ Shared01.fact125 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact737 : ¬(FirstCountableTopology (sp2)) :=
  propLogic13 _ _ _ Shared01.fact133 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact738 : ¬(SecondCountableTopology (sp2)) :=
  propLogic13 _ _ _ Shared01.fact142 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact739 : BaireSpace (sp2) :=
  propLogic78 _ _ _ Shared01.fact104 Shared01.fact475 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact740 : T0Space (sp2) :=
  propLogic78 _ _ _ Shared01.fact150 Shared01.fact509 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp41)))
private theorem fact741 : TopologyByExample.TDSpace (sp19) :=
  propLogic43 _ _ _ Shared01.fact506 Shared02.fact1911 («conditional_rule.sum-t-d» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact742 : T1Space (sp19) :=
  propLogic43 _ _ _ Shared01.fact491 Shared02.fact1904 («conditional_rule.sum-t1» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact743 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic28 _ _ _ Shared01.fact499 («conditional_rule.sum-kc-space» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact744 : ¬(T2Space (sp19)) :=
  propLogic28 _ _ _ Shared01.fact510 («conditional_rule.sum-t2» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact745 : TopologyByExample.DSpace (sp19) :=
  propLogic43 _ _ _ Shared01.fact492 Shared02.fact1905 («conditional_rule.sum-d-space» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact746 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic28 _ _ _ Shared01.fact512 («conditional_rule.sum-well-filtered» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact747 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic28 _ _ _ Shared01.fact505 («conditional_rule.sum-sober» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact748 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic28 _ _ _ Shared01.fact467 («conditional_rule.sum-alexandrov» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact749 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic28 _ _ _ Shared01.fact501 («conditional_rule.sum-scott» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact750 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic28 _ _ _ Shared01.fact473 («conditional_rule.sum-b-space» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact751 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic28 _ _ _ Shared01.fact478 («conditional_rule.sum-c-space» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact752 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic31 _ _ _ Shared00.fact860 («conditional_rule.sum-core-compact» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact753 : CompactSpace (sp19) :=
  propLogic43 _ _ _ Shared01.fact482 Shared02.fact1893 («conditional_rule.sum-compact» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact754 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic28 _ _ _ Shared01.fact477 («conditional_rule.sum-locally-compact» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact755 : ¬(PrespectralSpace (sp19)) :=
  propLogic28 _ _ _ Shared01.fact472 («conditional_rule.sum-compact-open-basis» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact756 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic28 _ _ _ Shared01.fact481 («conditional_rule.sum-coherent» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact757 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic28 _ _ _ Shared01.fact500 («conditional_rule.sum-noetherian» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact758 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic28 _ _ _ Shared01.fact513 («conditional_rule.sum-zero-dimensional» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact759 : ¬(Finite (sp19)) :=
  propLogic28 _ _ _ Shared01.fact496 («conditional_rule.sum-finite» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact760 : Countable (sp19) :=
  propLogic43 _ _ _ Shared01.fact488 Shared00.fact838 («conditional_rule.sum-countable» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact761 : ¬(FirstCountableTopology (sp19)) :=
  propLogic28 _ _ _ Shared01.fact466 («conditional_rule.sum-first-countable» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact762 : ¬(SecondCountableTopology (sp19)) :=
  propLogic28 _ _ _ Shared01.fact502 («conditional_rule.sum-second-countable» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact763 : BaireSpace (sp19) :=
  propLogic43 _ _ _ Shared01.fact475 Shared02.fact1885 («conditional_rule.sum-baire» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact764 : T0Space (sp19) :=
  propLogic43 _ _ _ Shared01.fact509 Shared02.fact1916 («conditional_rule.sum-t0» (X := (sp41)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact765 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic15 _ _ Shared02.fact436 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact766 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic15 _ _ Shared02.fact459 («conditional_rule.open-extension-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact767 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic15 _ _ Shared02.fact439 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact768 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic15 _ _ Shared02.fact438 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact769 : ¬(PrespectralSpace (sp68)) :=
  propLogic15 _ _ Shared03.fact562 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact770 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic15 _ _ Shared02.fact458 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition771 : Nonempty TopologyByExample.CodedCylinderSpace.Point := by
  have h1600 : Nonempty TopologyByExample.CodedCylinderSpace.Point := inferInstance
  exact h1600
private theorem fact772 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h1601 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition771
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact773 : ¬(Finite (sp68)) :=
  propLogic15 _ _ Shared02.fact454 («conditional_rule.open-extension-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact774 : Countable (sp68) :=
  propLogic18 _ _ Shared03.fact580 («conditional_rule.open-extension-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact775 : TopologyByExample.TDSpace (sp70) :=
  propLogic1 _ _ Shared03.fact583 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp70)))
private theorem fact776 : TopologyByExample.DSpace (sp70) :=
  propLogic1 _ _ Shared03.fact583 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp70)))
private theorem fact777 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic5 _ _ Shared03.fact559 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (sp70)))
private theorem fact778 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic65 _ _ _ _ Shared03.fact581 Shared03.fact593 Shared03.fact559 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (sp70)))
private theorem fact779 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic5 _ _ Shared03.fact563 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp70)))
private theorem fact780 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic5 _ _ Shared03.fact559 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp70)))
private theorem fact781 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic10 _ _ Shared03.fact574 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp70)))
private theorem fact782 : ¬(TotallySeparatedSpace (sp70)) :=
  propLogic10 _ _ Shared03.fact601 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp70)))
private theorem fact783 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic52 _ _ _ Shared03.fact587 fact782 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (sp70)))
private theorem fact784 : ¬(Finite (sp70)) :=
  propLogic15 _ _ Shared02.fact454 («conditional_rule.cofinite-point-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact785 : SecondCountableTopology (sp70) :=
  propLogic24 _ _ _ Shared03.fact581 Shared03.fact593 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (sp70)))
private theorem fact786 : ¬(BaireSpace (sp70)) :=
  propLogic15 _ _ Shared02.fact446 («conditional_rule.cofinite-point-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact787 : TopologyByExample.TDSpace (sp73) :=
  propLogic78 _ _ _ Shared02.fact461 Shared03.fact1218 («conditional_rule.sum-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact788 : T1Space (sp73) :=
  propLogic78 _ _ _ Shared03.fact571 Shared03.fact1197 («conditional_rule.sum-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact789 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic13 _ _ _ Shared02.fact457 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact790 : ¬(T2Space (sp73)) :=
  propLogic13 _ _ _ Shared02.fact463 («conditional_rule.sum-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact791 : TopologyByExample.DSpace (sp73) :=
  propLogic78 _ _ _ Shared03.fact572 Shared03.fact1198 («conditional_rule.sum-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact792 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic13 _ _ _ Shared02.fact464 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact793 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic13 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact794 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic13 _ _ _ Shared02.fact436 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact795 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic13 _ _ _ Shared02.fact459 («conditional_rule.sum-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact796 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic13 _ _ _ Shared02.fact439 («conditional_rule.sum-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact797 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic13 _ _ _ Shared02.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact798 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic78 _ _ _ Shared03.fact570 Shared03.fact1193 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact799 : ¬(CompactSpace (sp73)) :=
  propLogic13 _ _ _ Shared02.fact452 («conditional_rule.sum-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact800 : ¬(LocallyCompactSpace (sp73)) :=
  propLogic13 _ _ _ Shared03.fact558 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact801 : ¬(PrespectralSpace (sp73)) :=
  propLogic13 _ _ _ Shared03.fact562 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact802 : ¬(TopologyByExample.CoherentSpace (sp73)) :=
  propLogic13 _ _ _ Shared03.fact573 («conditional_rule.sum-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact803 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic13 _ _ _ Shared02.fact458 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact804 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic13 _ _ _ Shared02.fact465 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact805 : ¬(Finite (sp73)) :=
  propLogic13 _ _ _ Shared02.fact454 («conditional_rule.sum-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact806 : ¬(Countable (sp73)) :=
  propLogic20 _ _ _ Shared03.fact1195 («conditional_rule.sum-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact807 : FirstCountableTopology (sp73) :=
  propLogic78 _ _ _ Shared03.fact569 Shared03.fact1202 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact808 : ¬(SecondCountableTopology (sp73)) :=
  propLogic20 _ _ _ Shared03.fact1212 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact809 : ¬(BaireSpace (sp73)) :=
  propLogic13 _ _ _ Shared02.fact446 («conditional_rule.sum-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact810 : T0Space (sp73) :=
  propLogic78 _ _ _ Shared03.fact586 Shared03.fact1217 («conditional_rule.sum-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact811 : TopologyByExample.TDSpace (sp50) :=
  propLogic18 _ _ fact787 («conditional_rule.open-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition812 : Nonempty (sp73) := by
  have h1683 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition771
  let : Nonempty TopologyByExample.CodedCylinderSpace.Point := h1683
  have h1682 : Nonempty (sp73) := inferInstance
  exact h1682
private theorem fact813 : ¬(T1Space (sp50)) :=
  have _h1684 : Nonempty (sp73) := condition812
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact814 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1687 : Nonempty (sp73) := condition812
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact815 : ¬(T2Space (sp50)) :=
  have _h1690 : Nonempty (sp73) := condition812
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact816 : TopologyByExample.DSpace (sp50) :=
  propLogic18 _ _ fact791 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact817 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic15 _ _ fact792 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact818 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic15 _ _ fact793 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact819 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic15 _ _ fact794 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact820 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic15 _ _ fact795 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact821 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic15 _ _ fact796 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact822 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic15 _ _ fact797 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact823 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic18 _ _ fact798 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact824 : CompactSpace (sp50) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact825 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic15 _ _ fact800 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact826 : ¬(PrespectralSpace (sp50)) :=
  propLogic15 _ _ fact801 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact827 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic15 _ _ fact802 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact828 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic15 _ _ fact803 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact829 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1719 : Nonempty (sp73) := condition812
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact830 : ¬(Finite (sp50)) :=
  propLogic15 _ _ fact805 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact831 : ¬(Countable (sp50)) :=
  propLogic15 _ _ fact806 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact832 : FirstCountableTopology (sp50) :=
  propLogic18 _ _ fact807 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact833 : ¬(SecondCountableTopology (sp50)) :=
  propLogic15 _ _ fact808 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact834 : ¬(BaireSpace (sp50)) :=
  propLogic15 _ _ fact809 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact835 : T0Space (sp50) :=
  propLogic18 _ _ fact810 («conditional_rule.open-extension-t0» (X := (sp73)))
private theorem fact836 : TopologyByExample.TDSpace (sp64) :=
  propLogic2 _ _ Shared02.fact461 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact837 : ¬(T1Space (sp64)) :=
  have _h1736 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition771
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact838 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1739 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition771
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact839 : ¬(T2Space (sp64)) :=
  have _h1742 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition771
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact840 : TopologyByExample.DSpace (sp64) :=
  propLogic2 _ _ Shared03.fact572 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact841 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic4 _ _ Shared02.fact464 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact842 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic4 _ _ Shared03.fact589 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact843 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic35 _ _ Shared02.fact436 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact844 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic134 _ _ _ Shared02.fact459 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact845 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic4 _ _ Shared02.fact439 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact846 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic4 _ _ Shared02.fact438 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact847 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic2 _ _ Shared03.fact570 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact848 : ¬(CompactSpace (sp64)) :=
  propLogic4 _ _ Shared02.fact452 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact849 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic4 _ _ Shared03.fact558 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact850 : ¬(PrespectralSpace (sp64)) :=
  propLogic4 _ _ Shared03.fact562 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact851 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  propLogic4 _ _ Shared03.fact573 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact852 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic4 _ _ Shared02.fact458 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact853 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1771 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition771
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact854 : ¬(Finite (sp64)) :=
  propLogic4 _ _ Shared02.fact454 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact855 : Countable (sp64) :=
  propLogic2 _ _ Shared03.fact580 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact856 : FirstCountableTopology (sp64) :=
  propLogic2 _ _ Shared03.fact569 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact857 : SecondCountableTopology (sp64) :=
  propLogic2 _ _ Shared03.fact568 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact858 : BaireSpace (sp64) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact859 : T0Space (sp64) :=
  propLogic2 _ _ Shared03.fact586 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact860 : TopologyByExample.TDSpace (sp48) :=
  propLogic78 _ _ _ fact836 Shared03.fact1218 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact861 : ¬(T1Space (sp48)) :=
  propLogic13 _ _ _ fact837 («conditional_rule.sum-t1» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact862 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic13 _ _ _ fact838 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact863 : ¬(T2Space (sp48)) :=
  propLogic13 _ _ _ fact839 («conditional_rule.sum-t2» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact864 : TopologyByExample.DSpace (sp48) :=
  propLogic78 _ _ _ fact840 Shared03.fact1198 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact865 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic13 _ _ _ fact841 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact866 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic13 _ _ _ fact842 («conditional_rule.sum-sober» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact867 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic13 _ _ _ fact843 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact868 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic13 _ _ _ fact844 («conditional_rule.sum-scott» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact869 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic13 _ _ _ fact845 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact870 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic13 _ _ _ fact846 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact871 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic78 _ _ _ fact847 Shared03.fact1193 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact872 : ¬(CompactSpace (sp48)) :=
  propLogic13 _ _ _ fact848 («conditional_rule.sum-compact» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact873 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic13 _ _ _ fact849 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact874 : ¬(PrespectralSpace (sp48)) :=
  propLogic13 _ _ _ fact850 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact875 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic13 _ _ _ fact851 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact876 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic13 _ _ _ fact852 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact877 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic13 _ _ _ fact853 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact878 : ¬(Finite (sp48)) :=
  propLogic13 _ _ _ fact854 («conditional_rule.sum-finite» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact879 : ¬(Countable (sp48)) :=
  propLogic20 _ _ _ Shared03.fact1195 («conditional_rule.sum-countable» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact880 : FirstCountableTopology (sp48) :=
  propLogic78 _ _ _ fact856 Shared03.fact1202 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact881 : ¬(SecondCountableTopology (sp48)) :=
  propLogic20 _ _ _ Shared03.fact1212 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact882 : BaireSpace (sp48) :=
  propLogic78 _ _ _ fact858 Shared03.fact1435 («conditional_rule.sum-baire» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact883 : T0Space (sp48) :=
  propLogic78 _ _ _ fact859 Shared03.fact1217 («conditional_rule.sum-t0» (X := (sp64)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact884 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic13 _ _ _ Shared02.fact1387 («conditional_rule.sum-t-d» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact885 : ¬(T1Space (sp9)) :=
  propLogic13 _ _ _ Shared02.fact1389 («conditional_rule.sum-t1» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact886 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact596 («conditional_rule.sum-kc-space» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact887 : ¬(T2Space (sp9)) :=
  propLogic20 _ _ _ Shared03.fact601 («conditional_rule.sum-t2» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact888 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic13 _ _ _ Shared02.fact1384 («conditional_rule.sum-d-space» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact889 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact604 («conditional_rule.sum-well-filtered» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact890 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact590 («conditional_rule.sum-sober» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact891 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic20 _ _ _ fact777 («conditional_rule.sum-alexandrov» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact892 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic20 _ _ _ fact778 («conditional_rule.sum-scott» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact893 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic20 _ _ _ fact779 («conditional_rule.sum-b-space» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact894 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic20 _ _ _ fact780 («conditional_rule.sum-c-space» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact895 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic78 _ _ _ Shared02.fact1381 Shared03.fact578 («conditional_rule.sum-core-compact» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact896 : CompactSpace (sp9) :=
  propLogic78 _ _ _ Shared02.fact1380 Shared03.fact576 («conditional_rule.sum-compact» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact897 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact559 («conditional_rule.sum-locally-compact» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact898 : ¬(PrespectralSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact563 («conditional_rule.sum-compact-open-basis» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact899 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact574 («conditional_rule.sum-coherent» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact900 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic20 _ _ _ fact781 («conditional_rule.sum-noetherian» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact901 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic20 _ _ _ fact783 («conditional_rule.sum-zero-dimensional» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact902 : ¬(Finite (sp9)) :=
  propLogic20 _ _ _ fact784 («conditional_rule.sum-finite» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact903 : Countable (sp9) :=
  propLogic78 _ _ _ Shared02.fact1382 Shared03.fact581 («conditional_rule.sum-countable» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact904 : FirstCountableTopology (sp9) :=
  propLogic78 _ _ _ Shared02.fact1385 Shared03.fact593 («conditional_rule.sum-first-countable» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact905 : SecondCountableTopology (sp9) :=
  propLogic78 _ _ _ Shared02.fact1386 fact785 («conditional_rule.sum-second-countable» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact906 : ¬(BaireSpace (sp9)) :=
  propLogic20 _ _ _ fact786 («conditional_rule.sum-baire» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact907 : T0Space (sp9) :=
  propLogic78 _ _ _ Shared02.fact1388 Shared03.fact587 («conditional_rule.sum-t0» (X := (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := (sp70)))
private theorem fact908 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic13 _ _ _ Shared01.fact1686 («conditional_rule.sum-t-d» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact909 : ¬(T1Space (sp15)) :=
  propLogic13 _ _ _ Shared01.fact1690 («conditional_rule.sum-t1» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact910 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic20 _ _ _ Shared02.fact457 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact911 : ¬(T2Space (sp15)) :=
  propLogic20 _ _ _ Shared02.fact463 («conditional_rule.sum-t2» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact912 : TopologyByExample.DSpace (sp15) :=
  propLogic78 _ _ _ Shared01.fact1681 Shared03.fact572 («conditional_rule.sum-d-space» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact913 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic20 _ _ _ Shared02.fact464 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact914 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic20 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact915 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic20 _ _ _ Shared02.fact436 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact916 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic20 _ _ _ Shared02.fact459 («conditional_rule.sum-scott» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact917 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic20 _ _ _ Shared02.fact439 («conditional_rule.sum-b-space» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact918 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic20 _ _ _ Shared02.fact438 («conditional_rule.sum-c-space» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact919 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic78 _ _ _ Shared01.fact1678 Shared03.fact570 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact920 : ¬(CompactSpace (sp15)) :=
  propLogic20 _ _ _ Shared02.fact452 («conditional_rule.sum-compact» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact921 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic20 _ _ _ Shared03.fact558 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact922 : ¬(PrespectralSpace (sp15)) :=
  propLogic20 _ _ _ Shared03.fact562 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact923 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic20 _ _ _ Shared03.fact573 («conditional_rule.sum-coherent» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact924 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic20 _ _ _ Shared02.fact458 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact925 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic20 _ _ _ Shared02.fact465 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact926 : ¬(Finite (sp15)) :=
  propLogic20 _ _ _ Shared02.fact454 («conditional_rule.sum-finite» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact927 : ¬(Countable (sp15)) :=
  propLogic13 _ _ _ Shared01.fact1679 («conditional_rule.sum-countable» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact928 : FirstCountableTopology (sp15) :=
  propLogic78 _ _ _ Shared01.fact1683 Shared03.fact569 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact929 : ¬(SecondCountableTopology (sp15)) :=
  propLogic13 _ _ _ Shared01.fact1684 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact930 : ¬(BaireSpace (sp15)) :=
  propLogic20 _ _ _ Shared02.fact446 («conditional_rule.sum-baire» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact931 : T0Space (sp15) :=
  propLogic78 _ _ _ Shared01.fact1688 Shared03.fact586 («conditional_rule.sum-t0» (X := (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact932 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic20 _ _ _ Shared03.fact246 («conditional_rule.sum-t-d» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact933 : ¬(T1Space (sp22)) :=
  propLogic20 _ _ _ Shared03.fact654 («conditional_rule.sum-t1» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact934 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic20 _ _ _ Shared03.fact652 («conditional_rule.sum-kc-space» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact935 : ¬(T2Space (sp22)) :=
  propLogic20 _ _ _ Shared03.fact655 («conditional_rule.sum-t2» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact936 : TopologyByExample.DSpace (sp22) :=
  propLogic78 _ _ _ fact864 Shared03.fact214 («conditional_rule.sum-d-space» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact937 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic13 _ _ _ fact865 («conditional_rule.sum-well-filtered» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact938 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic13 _ _ _ fact866 («conditional_rule.sum-sober» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact939 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic20 _ _ _ Shared03.fact643 («conditional_rule.sum-alexandrov» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact940 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic13 _ _ _ fact868 («conditional_rule.sum-scott» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact941 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic13 _ _ _ fact869 («conditional_rule.sum-b-space» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact942 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic13 _ _ _ fact870 («conditional_rule.sum-c-space» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact943 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic78 _ _ _ fact871 Shared03.fact202 («conditional_rule.sum-core-compact» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact944 : ¬(CompactSpace (sp22)) :=
  propLogic13 _ _ _ fact872 («conditional_rule.sum-compact» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact945 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic13 _ _ _ fact873 («conditional_rule.sum-locally-compact» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact946 : ¬(PrespectralSpace (sp22)) :=
  propLogic13 _ _ _ fact874 («conditional_rule.sum-compact-open-basis» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact947 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic13 _ _ _ fact875 («conditional_rule.sum-coherent» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact948 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic13 _ _ _ fact876 («conditional_rule.sum-noetherian» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact949 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic20 _ _ _ Shared03.fact657 («conditional_rule.sum-zero-dimensional» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact950 : ¬(Finite (sp22)) :=
  propLogic20 _ _ _ Shared03.fact651 («conditional_rule.sum-finite» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact951 : ¬(Countable (sp22)) :=
  propLogic13 _ _ _ fact879 («conditional_rule.sum-countable» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact952 : FirstCountableTopology (sp22) :=
  propLogic78 _ _ _ fact880 Shared03.fact225 («conditional_rule.sum-first-countable» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact953 : ¬(SecondCountableTopology (sp22)) :=
  propLogic13 _ _ _ fact881 («conditional_rule.sum-second-countable» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact954 : BaireSpace (sp22) :=
  propLogic78 _ _ _ fact882 Shared03.fact646 («conditional_rule.sum-baire» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact955 : T0Space (sp22) :=
  propLogic78 _ _ _ fact883 Shared03.fact251 («conditional_rule.sum-t0» (X := (sp48)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact956 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic13 _ _ _ Shared03.fact248 («conditional_rule.sum-t-d» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact957 : ¬(T1Space (sp21)) :=
  propLogic13 _ _ _ Shared00.fact1506 («conditional_rule.sum-t1» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact958 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic20 _ _ _ Shared02.fact457 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact959 : ¬(T2Space (sp21)) :=
  propLogic20 _ _ _ Shared02.fact463 («conditional_rule.sum-t2» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact960 : TopologyByExample.DSpace (sp21) :=
  propLogic78 _ _ _ Shared03.fact216 Shared03.fact572 («conditional_rule.sum-d-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact961 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic20 _ _ _ Shared02.fact464 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact962 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact963 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic20 _ _ _ Shared02.fact436 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact964 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic20 _ _ _ Shared02.fact459 («conditional_rule.sum-scott» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact965 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic20 _ _ _ Shared02.fact439 («conditional_rule.sum-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact966 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic20 _ _ _ Shared02.fact438 («conditional_rule.sum-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact967 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic78 _ _ _ Shared03.fact204 Shared03.fact570 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact968 : ¬(CompactSpace (sp21)) :=
  propLogic20 _ _ _ Shared02.fact452 («conditional_rule.sum-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact969 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact558 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact970 : ¬(PrespectralSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact562 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact971 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact573 («conditional_rule.sum-coherent» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact972 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic20 _ _ _ Shared02.fact458 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact973 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic20 _ _ _ Shared02.fact465 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact974 : ¬(Finite (sp21)) :=
  propLogic20 _ _ _ Shared02.fact454 («conditional_rule.sum-finite» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact975 : ¬(Countable (sp21)) :=
  propLogic13 _ _ _ Shared03.fact210 («conditional_rule.sum-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact976 : FirstCountableTopology (sp21) :=
  propLogic78 _ _ _ Shared03.fact227 Shared03.fact569 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact977 : SecondCountableTopology (sp21) :=
  propLogic78 _ _ _ Shared03.fact239 Shared03.fact568 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact978 : ¬(BaireSpace (sp21)) :=
  propLogic20 _ _ _ Shared02.fact446 («conditional_rule.sum-baire» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact979 : T0Space (sp21) :=
  propLogic78 _ _ _ Shared03.fact253 Shared03.fact586 («conditional_rule.sum-t0» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (sp76))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact980 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic20 _ _ _ Shared03.fact246 («conditional_rule.sum-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact981 : ¬(T1Space (sp60)) :=
  propLogic20 _ _ _ Shared03.fact654 («conditional_rule.sum-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact982 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact457 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact983 : ¬(T2Space (sp60)) :=
  propLogic13 _ _ _ Shared02.fact463 («conditional_rule.sum-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact984 : TopologyByExample.DSpace (sp60) :=
  propLogic78 _ _ _ Shared03.fact572 Shared03.fact214 («conditional_rule.sum-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact985 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact464 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact986 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact987 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic13 _ _ _ Shared02.fact436 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact988 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact459 («conditional_rule.sum-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact989 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact439 («conditional_rule.sum-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact990 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact991 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic78 _ _ _ Shared03.fact570 Shared03.fact202 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact992 : ¬(CompactSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact452 («conditional_rule.sum-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact993 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact558 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact994 : ¬(PrespectralSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact562 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact995 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact573 («conditional_rule.sum-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact996 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact458 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact997 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact465 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact998 : ¬(Finite (sp60)) :=
  propLogic13 _ _ _ Shared02.fact454 («conditional_rule.sum-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact999 : Countable (sp60) :=
  propLogic78 _ _ _ Shared03.fact580 Shared03.fact223 («conditional_rule.sum-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1000 : FirstCountableTopology (sp60) :=
  propLogic78 _ _ _ Shared03.fact569 Shared03.fact225 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1001 : SecondCountableTopology (sp60) :=
  propLogic78 _ _ _ Shared03.fact568 Shared03.fact224 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1002 : ¬(BaireSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact446 («conditional_rule.sum-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1003 : T0Space (sp60) :=
  propLogic78 _ _ _ Shared03.fact586 Shared03.fact251 («conditional_rule.sum-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1004 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic20 _ _ _ Shared03.fact246 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1005 : ¬(T1Space (sp38)) :=
  propLogic13 _ _ _ fact837 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1006 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic13 _ _ _ fact838 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1007 : ¬(T2Space (sp38)) :=
  propLogic13 _ _ _ fact839 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1008 : TopologyByExample.DSpace (sp38) :=
  propLogic78 _ _ _ fact840 Shared03.fact214 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1009 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic13 _ _ _ fact841 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1010 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic13 _ _ _ fact842 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1011 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic13 _ _ _ fact843 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1012 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic13 _ _ _ fact844 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1013 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic13 _ _ _ fact845 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1014 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic13 _ _ _ fact846 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1015 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic78 _ _ _ fact847 Shared03.fact202 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1016 : ¬(CompactSpace (sp38)) :=
  propLogic13 _ _ _ fact848 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1017 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic13 _ _ _ fact849 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1018 : ¬(PrespectralSpace (sp38)) :=
  propLogic13 _ _ _ fact850 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1019 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic13 _ _ _ fact851 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1020 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic13 _ _ _ fact852 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1021 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic13 _ _ _ fact853 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1022 : ¬(Finite (sp38)) :=
  propLogic13 _ _ _ fact854 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1023 : Countable (sp38) :=
  propLogic78 _ _ _ fact855 Shared03.fact223 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1024 : FirstCountableTopology (sp38) :=
  propLogic78 _ _ _ fact856 Shared03.fact225 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1025 : SecondCountableTopology (sp38) :=
  propLogic78 _ _ _ fact857 Shared03.fact224 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1026 : BaireSpace (sp38) :=
  propLogic78 _ _ _ fact858 Shared03.fact646 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1027 : T0Space (sp38) :=
  propLogic78 _ _ _ fact859 Shared03.fact251 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1028 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic31 _ _ _ Shared03.fact246 («conditional_rule.sum-t-d» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1029 : ¬(T1Space (sp26)) :=
  propLogic31 _ _ _ Shared03.fact654 («conditional_rule.sum-t1» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1030 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic31 _ _ _ Shared03.fact652 («conditional_rule.sum-kc-space» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1031 : ¬(T2Space (sp26)) :=
  propLogic31 _ _ _ Shared03.fact655 («conditional_rule.sum-t2» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1032 : TopologyByExample.DSpace (sp26) :=
  propLogic43 _ _ _ fact816 Shared03.fact214 («conditional_rule.sum-d-space» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1033 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic28 _ _ _ fact817 («conditional_rule.sum-well-filtered» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1034 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic28 _ _ _ fact818 («conditional_rule.sum-sober» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1035 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic31 _ _ _ Shared03.fact643 («conditional_rule.sum-alexandrov» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1036 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic28 _ _ _ fact820 («conditional_rule.sum-scott» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1037 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic28 _ _ _ fact821 («conditional_rule.sum-b-space» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1038 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic28 _ _ _ fact822 («conditional_rule.sum-c-space» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1039 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic43 _ _ _ fact823 Shared03.fact202 («conditional_rule.sum-core-compact» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1040 : CompactSpace (sp26) :=
  propLogic43 _ _ _ fact824 Shared03.fact649 («conditional_rule.sum-compact» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1041 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic28 _ _ _ fact825 («conditional_rule.sum-locally-compact» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1042 : ¬(PrespectralSpace (sp26)) :=
  propLogic28 _ _ _ fact826 («conditional_rule.sum-compact-open-basis» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1043 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic28 _ _ _ fact827 («conditional_rule.sum-coherent» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1044 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic28 _ _ _ fact828 («conditional_rule.sum-noetherian» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1045 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic31 _ _ _ Shared03.fact657 («conditional_rule.sum-zero-dimensional» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1046 : ¬(Finite (sp26)) :=
  propLogic31 _ _ _ Shared03.fact651 («conditional_rule.sum-finite» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1047 : ¬(Countable (sp26)) :=
  propLogic28 _ _ _ fact831 («conditional_rule.sum-countable» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1048 : FirstCountableTopology (sp26) :=
  propLogic43 _ _ _ fact832 Shared03.fact225 («conditional_rule.sum-first-countable» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1049 : ¬(SecondCountableTopology (sp26)) :=
  propLogic28 _ _ _ fact833 («conditional_rule.sum-second-countable» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1050 : ¬(BaireSpace (sp26)) :=
  propLogic28 _ _ _ fact834 («conditional_rule.sum-baire» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1051 : T0Space (sp26) :=
  propLogic43 _ _ _ fact835 Shared03.fact251 («conditional_rule.sum-t0» (X := (sp50)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1052 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic13 _ _ _ Shared02.fact420 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1053 : ¬(T1Space (sp11)) :=
  propLogic13 _ _ _ Shared02.fact1872 («conditional_rule.sum-t1» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1054 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact596 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1055 : ¬(T2Space (sp11)) :=
  propLogic20 _ _ _ Shared03.fact601 («conditional_rule.sum-t2» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1056 : TopologyByExample.DSpace (sp11) :=
  propLogic78 _ _ _ Shared02.fact386 fact776 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1057 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact604 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1058 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact590 («conditional_rule.sum-sober» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1059 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic20 _ _ _ fact777 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1060 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic20 _ _ _ fact778 («conditional_rule.sum-scott» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1061 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic20 _ _ _ fact779 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1062 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic20 _ _ _ fact780 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1063 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic78 _ _ _ Shared02.fact374 Shared03.fact578 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1064 : CompactSpace (sp11) :=
  propLogic78 _ _ _ Shared02.fact362 Shared03.fact576 («conditional_rule.sum-compact» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1065 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact559 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1066 : ¬(PrespectralSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact563 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1067 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact574 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1068 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic20 _ _ _ fact781 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1069 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic20 _ _ _ fact783 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1070 : ¬(Finite (sp11)) :=
  propLogic20 _ _ _ fact784 («conditional_rule.sum-finite» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1071 : ¬(Countable (sp11)) :=
  propLogic13 _ _ _ Shared02.fact380 («conditional_rule.sum-countable» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1072 : FirstCountableTopology (sp11) :=
  propLogic78 _ _ _ Shared02.fact401 Shared03.fact593 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1073 : SecondCountableTopology (sp11) :=
  propLogic78 _ _ _ Shared02.fact414 fact785 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1074 : ¬(BaireSpace (sp11)) :=
  propLogic20 _ _ _ fact786 («conditional_rule.sum-baire» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1075 : T0Space (sp11) :=
  propLogic78 _ _ _ Shared02.fact425 Shared03.fact587 («conditional_rule.sum-t0» (X := ((TopologyByExample.Telophase) ⊕ (sp76))) (Y := (sp70)))
private theorem fact1076 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic31 _ _ _ Shared03.fact246 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1077 : ¬(T1Space (sp40)) :=
  propLogic31 _ _ _ Shared03.fact654 («conditional_rule.sum-t1» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1078 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic31 _ _ _ Shared03.fact652 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1079 : ¬(T2Space (sp40)) :=
  propLogic31 _ _ _ Shared03.fact655 («conditional_rule.sum-t2» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1080 : TopologyByExample.DSpace (sp40) :=
  propLogic43 _ _ _ Shared00.fact899 Shared03.fact214 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1081 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic28 _ _ _ Shared00.fact913 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1082 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic28 _ _ _ Shared00.fact905 («conditional_rule.sum-sober» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1083 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic31 _ _ _ Shared03.fact643 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1084 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic28 _ _ _ fact766 («conditional_rule.sum-scott» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1085 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic28 _ _ _ fact767 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1086 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic28 _ _ _ fact768 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1087 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic43 _ _ _ Shared00.fact898 Shared03.fact202 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1088 : CompactSpace (sp40) :=
  propLogic43 _ _ _ Shared00.fact897 Shared03.fact649 («conditional_rule.sum-compact» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1089 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic28 _ _ _ Shared00.fact902 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1090 : ¬(PrespectralSpace (sp40)) :=
  propLogic28 _ _ _ fact769 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1091 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic28 _ _ _ Shared00.fact896 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1092 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic28 _ _ _ fact770 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1093 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic31 _ _ _ Shared03.fact657 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1094 : ¬(Finite (sp40)) :=
  propLogic31 _ _ _ Shared03.fact651 («conditional_rule.sum-finite» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1095 : Countable (sp40) :=
  propLogic43 _ _ _ fact774 Shared03.fact223 («conditional_rule.sum-countable» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1096 : FirstCountableTopology (sp40) :=
  propLogic43 _ _ _ Shared00.fact900 Shared03.fact225 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1097 : SecondCountableTopology (sp40) :=
  propLogic43 _ _ _ Shared00.fact903 Shared03.fact224 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1098 : ¬(BaireSpace (sp40)) :=
  propLogic28 _ _ _ Shared00.fact889 («conditional_rule.sum-baire» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1099 : T0Space (sp40) :=
  propLogic43 _ _ _ Shared00.fact909 Shared03.fact251 («conditional_rule.sum-t0» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1100 : TopologyByExample.TDSpace (sp24) :=
  propLogic78 _ _ _ Shared00.fact1545 Shared02.fact461 («conditional_rule.sum-t-d» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1101 : ¬(T1Space (sp24)) :=
  propLogic13 _ _ _ Shared00.fact1549 («conditional_rule.sum-t1» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1102 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic20 _ _ _ Shared02.fact457 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1103 : ¬(T2Space (sp24)) :=
  propLogic20 _ _ _ Shared02.fact463 («conditional_rule.sum-t2» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1104 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact1538 («conditional_rule.sum-d-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1105 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic20 _ _ _ Shared02.fact464 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1106 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic20 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1107 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic20 _ _ _ Shared02.fact436 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1108 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic20 _ _ _ Shared02.fact459 («conditional_rule.sum-scott» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1109 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic20 _ _ _ Shared02.fact439 («conditional_rule.sum-b-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1110 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic20 _ _ _ Shared02.fact438 («conditional_rule.sum-c-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1111 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic78 _ _ _ Shared00.fact1533 Shared03.fact570 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1112 : ¬(CompactSpace (sp24)) :=
  propLogic20 _ _ _ Shared02.fact452 («conditional_rule.sum-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1113 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic20 _ _ _ Shared03.fact558 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1114 : ¬(PrespectralSpace (sp24)) :=
  propLogic20 _ _ _ Shared03.fact562 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1115 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic20 _ _ _ Shared03.fact573 («conditional_rule.sum-coherent» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1116 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic20 _ _ _ Shared02.fact458 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1117 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic20 _ _ _ Shared02.fact465 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1118 : ¬(Finite (sp24)) :=
  propLogic20 _ _ _ Shared02.fact454 («conditional_rule.sum-finite» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1119 : ¬(Countable (sp24)) :=
  propLogic13 _ _ _ Shared00.fact1537 («conditional_rule.sum-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1120 : FirstCountableTopology (sp24) :=
  propLogic78 _ _ _ Shared00.fact1540 Shared03.fact569 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1121 : ¬(SecondCountableTopology (sp24)) :=
  propLogic13 _ _ _ Shared00.fact1542 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1122 : ¬(BaireSpace (sp24)) :=
  propLogic20 _ _ _ Shared02.fact446 («conditional_rule.sum-baire» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1123 : T0Space (sp24) :=
  propLogic78 _ _ _ Shared00.fact1547 Shared03.fact586 («conditional_rule.sum-t0» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1124 : TopologyByExample.TDSpace (sp16) :=
  propLogic78 _ _ _ fact860 Shared03.fact1899 («conditional_rule.sum-t-d» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1125 : ¬(T1Space (sp16)) :=
  propLogic20 _ _ _ Shared03.fact988 («conditional_rule.sum-t1» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1126 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic20 _ _ _ Shared03.fact978 («conditional_rule.sum-kc-space» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1127 : ¬(T2Space (sp16)) :=
  propLogic20 _ _ _ Shared03.fact990 («conditional_rule.sum-t2» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1128 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic20 _ _ _ Shared03.fact969 («conditional_rule.sum-d-space» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1129 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic20 _ _ _ Shared03.fact977 («conditional_rule.sum-well-filtered» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1130 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic20 _ _ _ Shared03.fact984 («conditional_rule.sum-sober» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1131 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic13 _ _ _ fact867 («conditional_rule.sum-alexandrov» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1132 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic20 _ _ _ Shared03.fact971 («conditional_rule.sum-scott» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1133 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic13 _ _ _ fact869 («conditional_rule.sum-b-space» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1134 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic13 _ _ _ fact870 («conditional_rule.sum-c-space» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1135 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic78 _ _ _ fact871 Shared03.fact964 («conditional_rule.sum-core-compact» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1136 : ¬(CompactSpace (sp16)) :=
  propLogic13 _ _ _ fact872 («conditional_rule.sum-compact» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1137 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic13 _ _ _ fact873 («conditional_rule.sum-locally-compact» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1138 : ¬(PrespectralSpace (sp16)) :=
  propLogic13 _ _ _ fact874 («conditional_rule.sum-compact-open-basis» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1139 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic13 _ _ _ fact875 («conditional_rule.sum-coherent» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1140 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic13 _ _ _ fact876 («conditional_rule.sum-noetherian» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1141 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic20 _ _ _ Shared03.fact995 («conditional_rule.sum-zero-dimensional» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1142 : ¬(Finite (sp16)) :=
  propLogic20 _ _ _ Shared03.fact972 («conditional_rule.sum-finite» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1143 : ¬(Countable (sp16)) :=
  propLogic20 _ _ _ Shared03.fact967 («conditional_rule.sum-countable» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1144 : FirstCountableTopology (sp16) :=
  propLogic78 _ _ _ fact880 Shared03.fact974 («conditional_rule.sum-first-countable» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1145 : ¬(SecondCountableTopology (sp16)) :=
  propLogic20 _ _ _ Shared03.fact982 («conditional_rule.sum-second-countable» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1146 : BaireSpace (sp16) :=
  propLogic78 _ _ _ fact882 Shared03.fact952 («conditional_rule.sum-baire» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1147 : T0Space (sp16) :=
  propLogic78 _ _ _ fact883 Shared03.fact976 («conditional_rule.sum-t0» (X := (sp48)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1148 : TopologyByExample.TDSpace (sp35) :=
  propLogic78 _ _ _ Shared02.fact1274 Shared02.fact461 («conditional_rule.sum-t-d» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1149 : ¬(T1Space (sp35)) :=
  propLogic13 _ _ _ Shared02.fact1278 («conditional_rule.sum-t1» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1150 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic20 _ _ _ Shared02.fact457 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1151 : ¬(T2Space (sp35)) :=
  propLogic20 _ _ _ Shared02.fact463 («conditional_rule.sum-t2» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1152 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic13 _ _ _ Shared02.fact1255 («conditional_rule.sum-d-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1153 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic20 _ _ _ Shared02.fact464 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1154 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic20 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1155 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic20 _ _ _ Shared02.fact436 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1156 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic20 _ _ _ Shared02.fact459 («conditional_rule.sum-scott» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1157 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic20 _ _ _ Shared02.fact439 («conditional_rule.sum-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1158 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic20 _ _ _ Shared02.fact438 («conditional_rule.sum-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1159 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic78 _ _ _ Shared02.fact1248 Shared03.fact570 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1160 : ¬(CompactSpace (sp35)) :=
  propLogic20 _ _ _ Shared02.fact452 («conditional_rule.sum-compact» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1161 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic20 _ _ _ Shared03.fact558 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1162 : ¬(PrespectralSpace (sp35)) :=
  propLogic20 _ _ _ Shared03.fact562 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1163 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic20 _ _ _ Shared03.fact573 («conditional_rule.sum-coherent» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1164 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic20 _ _ _ Shared02.fact458 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1165 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic20 _ _ _ Shared02.fact465 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1166 : ¬(Finite (sp35)) :=
  propLogic20 _ _ _ Shared02.fact454 («conditional_rule.sum-finite» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1167 : ¬(Countable (sp35)) :=
  propLogic13 _ _ _ Shared02.fact1253 («conditional_rule.sum-countable» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1168 : FirstCountableTopology (sp35) :=
  propLogic78 _ _ _ Shared02.fact1261 Shared03.fact569 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1169 : SecondCountableTopology (sp35) :=
  propLogic78 _ _ _ Shared02.fact1268 Shared03.fact568 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1170 : ¬(BaireSpace (sp35)) :=
  propLogic20 _ _ _ Shared02.fact446 («conditional_rule.sum-baire» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1171 : T0Space (sp35) :=
  propLogic78 _ _ _ Shared02.fact1276 Shared03.fact586 («conditional_rule.sum-t0» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1172 : TopologyByExample.TDSpace (sp62) :=
  propLogic78 _ _ _ Shared02.fact461 Shared03.fact344 («conditional_rule.sum-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1173 : ¬(T1Space (sp62)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1174 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic13 _ _ _ Shared02.fact457 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1175 : ¬(T2Space (sp62)) :=
  propLogic13 _ _ _ Shared02.fact463 («conditional_rule.sum-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1176 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic20 _ _ _ Shared03.fact306 («conditional_rule.sum-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1177 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic13 _ _ _ Shared02.fact464 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1178 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1179 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic13 _ _ _ Shared02.fact436 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1180 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic13 _ _ _ Shared02.fact459 («conditional_rule.sum-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1181 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic13 _ _ _ Shared02.fact439 («conditional_rule.sum-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1182 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic13 _ _ _ Shared02.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1183 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic78 _ _ _ Shared03.fact570 Shared03.fact296 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1184 : ¬(CompactSpace (sp62)) :=
  propLogic13 _ _ _ Shared02.fact452 («conditional_rule.sum-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1185 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact558 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1186 : ¬(PrespectralSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact562 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1187 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact573 («conditional_rule.sum-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1188 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic13 _ _ _ Shared02.fact458 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1189 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic13 _ _ _ Shared02.fact465 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1190 : ¬(Finite (sp62)) :=
  propLogic13 _ _ _ Shared02.fact454 («conditional_rule.sum-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1191 : Countable (sp62) :=
  propLogic78 _ _ _ Shared03.fact580 Shared03.fact302 («conditional_rule.sum-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1192 : FirstCountableTopology (sp62) :=
  propLogic78 _ _ _ Shared03.fact569 Shared03.fact1479 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1193 : SecondCountableTopology (sp62) :=
  propLogic78 _ _ _ Shared03.fact568 Shared03.fact1535 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1194 : ¬(BaireSpace (sp62)) :=
  propLogic13 _ _ _ Shared02.fact446 («conditional_rule.sum-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1195 : T0Space (sp62) :=
  propLogic78 _ _ _ Shared03.fact586 Shared03.fact343 («conditional_rule.sum-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1196 : TopologyByExample.TDSpace (sp36) :=
  propLogic78 _ _ _ fact836 Shared01.fact1157 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1197 : ¬(T1Space (sp36)) :=
  propLogic13 _ _ _ fact837 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1198 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic13 _ _ _ fact838 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1199 : ¬(T2Space (sp36)) :=
  propLogic13 _ _ _ fact839 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1200 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1444 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1201 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic13 _ _ _ fact841 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1202 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic13 _ _ _ fact842 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1203 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic13 _ _ _ fact843 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1204 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic13 _ _ _ fact844 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1205 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic13 _ _ _ fact845 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1206 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic13 _ _ _ fact846 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1207 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic78 _ _ _ fact847 Shared03.fact1441 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1208 : ¬(CompactSpace (sp36)) :=
  propLogic13 _ _ _ fact848 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1209 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic13 _ _ _ fact849 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1210 : ¬(PrespectralSpace (sp36)) :=
  propLogic13 _ _ _ fact850 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1211 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic13 _ _ _ fact851 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1212 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic13 _ _ _ fact852 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1213 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic13 _ _ _ fact853 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1214 : ¬(Finite (sp36)) :=
  propLogic13 _ _ _ fact854 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1215 : Countable (sp36) :=
  propLogic78 _ _ _ fact855 Shared03.fact1619 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1216 : FirstCountableTopology (sp36) :=
  propLogic78 _ _ _ fact856 Shared03.fact1624 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1217 : SecondCountableTopology (sp36) :=
  propLogic78 _ _ _ fact857 Shared03.fact1634 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1218 : BaireSpace (sp36) :=
  propLogic78 _ _ _ fact858 Shared03.fact1436 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1219 : T0Space (sp36) :=
  propLogic78 _ _ _ fact859 Shared03.fact1456 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1220 : TopologyByExample.TDSpace (sp4) :=
  propLogic78 _ _ _ Shared03.fact1487 fact775 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1221 : ¬(T1Space (sp4)) :=
  propLogic13 _ _ _ Shared03.fact1493 («conditional_rule.sum-t1» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1222 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic20 _ _ _ Shared03.fact596 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1223 : ¬(T2Space (sp4)) :=
  propLogic20 _ _ _ Shared03.fact601 («conditional_rule.sum-t2» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1224 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic13 _ _ _ Shared03.fact1476 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1225 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic20 _ _ _ Shared03.fact604 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1226 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic20 _ _ _ Shared03.fact590 («conditional_rule.sum-sober» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1227 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic20 _ _ _ fact777 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1228 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic20 _ _ _ fact778 («conditional_rule.sum-scott» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1229 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic20 _ _ _ fact779 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1230 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic20 _ _ _ fact780 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1231 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic78 _ _ _ Shared03.fact1472 Shared03.fact578 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1232 : CompactSpace (sp4) :=
  propLogic78 _ _ _ Shared03.fact1470 Shared03.fact576 («conditional_rule.sum-compact» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1233 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic20 _ _ _ Shared03.fact559 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1234 : ¬(PrespectralSpace (sp4)) :=
  propLogic20 _ _ _ Shared03.fact563 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1235 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic20 _ _ _ Shared03.fact574 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1236 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic20 _ _ _ fact781 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1237 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic20 _ _ _ fact783 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1238 : ¬(Finite (sp4)) :=
  propLogic20 _ _ _ fact784 («conditional_rule.sum-finite» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1239 : ¬(Countable (sp4)) :=
  propLogic13 _ _ _ Shared03.fact1474 («conditional_rule.sum-countable» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1240 : FirstCountableTopology (sp4) :=
  propLogic78 _ _ _ Shared03.fact1481 Shared03.fact593 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1241 : ¬(SecondCountableTopology (sp4)) :=
  propLogic13 _ _ _ Shared03.fact1482 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1242 : ¬(BaireSpace (sp4)) :=
  propLogic20 _ _ _ fact786 («conditional_rule.sum-baire» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1243 : T0Space (sp4) :=
  propLogic78 _ _ _ Shared03.fact1489 Shared03.fact587 («conditional_rule.sum-t0» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (sp70)))
private theorem fact1244 : TopologyByExample.TDSpace (sp25) :=
  propLogic78 _ _ _ Shared03.fact1486 fact775 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1245 : ¬(T1Space (sp25)) :=
  propLogic13 _ _ _ Shared02.fact1419 («conditional_rule.sum-t1» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1246 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic20 _ _ _ Shared03.fact596 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1247 : ¬(T2Space (sp25)) :=
  propLogic20 _ _ _ Shared03.fact601 («conditional_rule.sum-t2» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1248 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic13 _ _ _ Shared03.fact1475 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1249 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic20 _ _ _ Shared03.fact604 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1250 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic20 _ _ _ Shared03.fact590 («conditional_rule.sum-sober» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1251 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic20 _ _ _ fact777 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1252 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic20 _ _ _ fact778 («conditional_rule.sum-scott» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1253 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic20 _ _ _ fact779 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1254 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic20 _ _ _ fact780 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1255 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic78 _ _ _ Shared03.fact1471 Shared03.fact578 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1256 : CompactSpace (sp25) :=
  propLogic78 _ _ _ Shared03.fact1469 Shared03.fact576 («conditional_rule.sum-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1257 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic20 _ _ _ Shared03.fact559 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1258 : ¬(PrespectralSpace (sp25)) :=
  propLogic20 _ _ _ Shared03.fact563 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1259 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic20 _ _ _ Shared03.fact574 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1260 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic20 _ _ _ fact781 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1261 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic20 _ _ _ fact783 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1262 : ¬(Finite (sp25)) :=
  propLogic20 _ _ _ fact784 («conditional_rule.sum-finite» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1263 : ¬(Countable (sp25)) :=
  propLogic13 _ _ _ Shared02.fact1404 («conditional_rule.sum-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1264 : FirstCountableTopology (sp25) :=
  propLogic78 _ _ _ Shared03.fact1480 Shared03.fact593 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1265 : SecondCountableTopology (sp25) :=
  propLogic78 _ _ _ Shared02.fact1415 fact785 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1266 : ¬(BaireSpace (sp25)) :=
  propLogic20 _ _ _ fact786 («conditional_rule.sum-baire» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1267 : T0Space (sp25) :=
  propLogic78 _ _ _ Shared03.fact1488 Shared03.fact587 («conditional_rule.sum-t0» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) (Y := (sp70)))
private theorem fact1268 : TopologyByExample.TDSpace (sp43) :=
  propLogic43 _ _ _ Shared00.fact907 Shared03.fact344 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1269 : ¬(T1Space (sp43)) :=
  propLogic31 _ _ _ Shared03.fact1057 («conditional_rule.sum-t1» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1270 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic31 _ _ _ Shared02.fact1409 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1271 : ¬(T2Space (sp43)) :=
  propLogic31 _ _ _ Shared02.fact1420 («conditional_rule.sum-t2» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1272 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic31 _ _ _ Shared03.fact306 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1273 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic31 _ _ _ Shared03.fact1537 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1274 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic31 _ _ _ Shared03.fact1538 («conditional_rule.sum-sober» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1275 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic28 _ _ _ fact765 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1276 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic28 _ _ _ fact766 («conditional_rule.sum-scott» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1277 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic28 _ _ _ fact767 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1278 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic28 _ _ _ fact768 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1279 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic43 _ _ _ Shared00.fact898 Shared03.fact296 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1280 : CompactSpace (sp43) :=
  propLogic43 _ _ _ Shared00.fact897 Shared03.fact284 («conditional_rule.sum-compact» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1281 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic28 _ _ _ Shared00.fact902 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1282 : ¬(PrespectralSpace (sp43)) :=
  propLogic28 _ _ _ fact769 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1283 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic28 _ _ _ Shared00.fact896 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1284 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic28 _ _ _ fact770 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1285 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic31 _ _ _ Shared02.fact1424 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1286 : ¬(Finite (sp43)) :=
  propLogic31 _ _ _ Shared02.fact1406 («conditional_rule.sum-finite» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1287 : Countable (sp43) :=
  propLogic43 _ _ _ fact774 Shared03.fact302 («conditional_rule.sum-countable» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1288 : FirstCountableTopology (sp43) :=
  propLogic43 _ _ _ Shared00.fact900 Shared03.fact1479 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1289 : SecondCountableTopology (sp43) :=
  propLogic43 _ _ _ Shared00.fact903 Shared03.fact1535 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1290 : ¬(BaireSpace (sp43)) :=
  propLogic31 _ _ _ Shared03.fact1049 («conditional_rule.sum-baire» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1291 : T0Space (sp43) :=
  propLogic43 _ _ _ Shared00.fact909 Shared03.fact343 («conditional_rule.sum-t0» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1292 : TopologyByExample.TDSpace (sp28) :=
  propLogic78 _ _ _ fact787 Shared03.fact1485 («conditional_rule.sum-t-d» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1293 : ¬(T1Space (sp28)) :=
  propLogic20 _ _ _ Shared03.fact1492 («conditional_rule.sum-t1» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1294 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic20 _ _ _ Shared00.fact644 («conditional_rule.sum-kc-space» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1295 : ¬(T2Space (sp28)) :=
  propLogic20 _ _ _ Shared00.fact666 («conditional_rule.sum-t2» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1296 : TopologyByExample.DSpace (sp28) :=
  propLogic78 _ _ _ fact791 Shared03.fact1095 («conditional_rule.sum-d-space» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1297 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic13 _ _ _ fact792 («conditional_rule.sum-well-filtered» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1298 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic13 _ _ _ fact793 («conditional_rule.sum-sober» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1299 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic13 _ _ _ fact794 («conditional_rule.sum-alexandrov» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1300 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic13 _ _ _ fact795 («conditional_rule.sum-scott» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1301 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic13 _ _ _ fact796 («conditional_rule.sum-b-space» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1302 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic13 _ _ _ fact797 («conditional_rule.sum-c-space» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1303 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic78 _ _ _ fact798 Shared03.fact1116 («conditional_rule.sum-core-compact» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1304 : ¬(CompactSpace (sp28)) :=
  propLogic13 _ _ _ fact799 («conditional_rule.sum-compact» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1305 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic13 _ _ _ fact800 («conditional_rule.sum-locally-compact» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1306 : ¬(PrespectralSpace (sp28)) :=
  propLogic13 _ _ _ fact801 («conditional_rule.sum-compact-open-basis» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1307 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic13 _ _ _ fact802 («conditional_rule.sum-coherent» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1308 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic20 _ _ _ Shared00.fact633 («conditional_rule.sum-noetherian» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1309 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic20 _ _ _ Shared00.fact677 («conditional_rule.sum-zero-dimensional» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1310 : ¬(Finite (sp28)) :=
  propLogic20 _ _ _ Shared00.fact634 («conditional_rule.sum-finite» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1311 : ¬(Countable (sp28)) :=
  propLogic20 _ _ _ Shared03.fact1473 («conditional_rule.sum-countable» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1312 : FirstCountableTopology (sp28) :=
  propLogic78 _ _ _ fact807 Shared03.fact1102 («conditional_rule.sum-first-countable» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1313 : ¬(SecondCountableTopology (sp28)) :=
  propLogic20 _ _ _ Shared03.fact1120 («conditional_rule.sum-second-countable» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1314 : ¬(BaireSpace (sp28)) :=
  propLogic13 _ _ _ fact809 («conditional_rule.sum-baire» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1315 : T0Space (sp28) :=
  propLogic78 _ _ _ fact810 Shared03.fact1131 («conditional_rule.sum-t0» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1316 : TopologyByExample.TDSpace (sp33) :=
  propLogic78 _ _ _ Shared00.fact1793 Shared02.fact461 («conditional_rule.sum-t-d» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1317 : ¬(T1Space (sp33)) :=
  propLogic13 _ _ _ Shared00.fact1799 («conditional_rule.sum-t1» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1318 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic20 _ _ _ Shared02.fact457 («conditional_rule.sum-kc-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1319 : ¬(T2Space (sp33)) :=
  propLogic20 _ _ _ Shared02.fact463 («conditional_rule.sum-t2» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1320 : TopologyByExample.DSpace (sp33) :=
  propLogic78 _ _ _ Shared00.fact1781 Shared03.fact572 («conditional_rule.sum-d-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1321 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic20 _ _ _ Shared02.fact464 («conditional_rule.sum-well-filtered» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1322 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1323 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic20 _ _ _ Shared02.fact436 («conditional_rule.sum-alexandrov» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1324 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic20 _ _ _ Shared02.fact459 («conditional_rule.sum-scott» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1325 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic20 _ _ _ Shared02.fact439 («conditional_rule.sum-b-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1326 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic20 _ _ _ Shared02.fact438 («conditional_rule.sum-c-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1327 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic78 _ _ _ Shared00.fact1767 Shared03.fact570 («conditional_rule.sum-core-compact» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1328 : ¬(CompactSpace (sp33)) :=
  propLogic20 _ _ _ Shared02.fact452 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1329 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact558 («conditional_rule.sum-locally-compact» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1330 : ¬(PrespectralSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact562 («conditional_rule.sum-compact-open-basis» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1331 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact573 («conditional_rule.sum-coherent» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1332 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic20 _ _ _ Shared02.fact458 («conditional_rule.sum-noetherian» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1333 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic20 _ _ _ Shared02.fact465 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1334 : ¬(Finite (sp33)) :=
  propLogic20 _ _ _ Shared02.fact454 («conditional_rule.sum-finite» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1335 : ¬(Countable (sp33)) :=
  propLogic13 _ _ _ Shared00.fact1774 («conditional_rule.sum-countable» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1336 : FirstCountableTopology (sp33) :=
  propLogic78 _ _ _ Shared00.fact1786 Shared03.fact569 («conditional_rule.sum-first-countable» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1337 : SecondCountableTopology (sp33) :=
  propLogic78 _ _ _ Shared00.fact1789 Shared03.fact568 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1338 : ¬(BaireSpace (sp33)) :=
  propLogic20 _ _ _ Shared02.fact446 («conditional_rule.sum-baire» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1339 : T0Space (sp33) :=
  propLogic78 _ _ _ Shared00.fact1797 Shared03.fact586 («conditional_rule.sum-t0» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1340 : TopologyByExample.TDSpace (sp56) :=
  propLogic78 _ _ _ fact836 Shared02.fact316 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1341 : ¬(T1Space (sp56)) :=
  propLogic13 _ _ _ fact837 («conditional_rule.sum-t1» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1342 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic13 _ _ _ fact838 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1343 : ¬(T2Space (sp56)) :=
  propLogic13 _ _ _ fact839 («conditional_rule.sum-t2» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1344 : TopologyByExample.DSpace (sp56) :=
  propLogic78 _ _ _ fact840 Shared02.fact280 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1345 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic13 _ _ _ fact841 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1346 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic13 _ _ _ fact842 («conditional_rule.sum-sober» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1347 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic13 _ _ _ fact843 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1348 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic13 _ _ _ fact844 («conditional_rule.sum-scott» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1349 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic13 _ _ _ fact845 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1350 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic13 _ _ _ fact846 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1351 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic78 _ _ _ fact847 Shared02.fact263 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1352 : ¬(CompactSpace (sp56)) :=
  propLogic13 _ _ _ fact848 («conditional_rule.sum-compact» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1353 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic13 _ _ _ fact849 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1354 : ¬(PrespectralSpace (sp56)) :=
  propLogic13 _ _ _ fact850 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1355 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic13 _ _ _ fact851 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1356 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic13 _ _ _ fact852 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1357 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic13 _ _ _ fact853 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1358 : ¬(Finite (sp56)) :=
  propLogic13 _ _ _ fact854 («conditional_rule.sum-finite» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1359 : ¬(Countable (sp56)) :=
  propLogic20 _ _ _ Shared02.fact276 («conditional_rule.sum-countable» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1360 : FirstCountableTopology (sp56) :=
  propLogic78 _ _ _ fact856 Shared02.fact1009 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1361 : SecondCountableTopology (sp56) :=
  propLogic78 _ _ _ fact857 Shared02.fact1011 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1362 : BaireSpace (sp56) :=
  propLogic78 _ _ _ fact858 Shared02.fact1003 («conditional_rule.sum-baire» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1363 : T0Space (sp56) :=
  propLogic78 _ _ _ fact859 Shared02.fact323 («conditional_rule.sum-t0» (X := (sp64)) (Y := (ℝ × ℝ)))
private theorem fact1364 : TopologyByExample.TDSpace (sp6) :=
  propLogic42 _ _ _ fact775 Shared01.fact1326 («conditional_rule.sum-t-d» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1365 : T1Space (sp6) :=
  propLogic42 _ _ _ Shared03.fact583 Shared01.fact1328 («conditional_rule.sum-t1» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1366 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact596 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1367 : ¬(T2Space (sp6)) :=
  propLogic40 _ _ _ Shared03.fact601 («conditional_rule.sum-t2» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1368 : TopologyByExample.DSpace (sp6) :=
  propLogic42 _ _ _ fact776 Shared01.fact1320 («conditional_rule.sum-d-space» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1369 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact604 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1370 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact590 («conditional_rule.sum-sober» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1371 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic40 _ _ _ fact777 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1372 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic40 _ _ _ fact778 («conditional_rule.sum-scott» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1373 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic40 _ _ _ fact779 («conditional_rule.sum-b-space» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1374 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic40 _ _ _ fact780 («conditional_rule.sum-c-space» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1375 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic41 _ _ _ Shared01.fact1318 («conditional_rule.sum-core-compact» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1376 : CompactSpace (sp6) :=
  propLogic42 _ _ _ Shared03.fact576 Shared01.fact1316 («conditional_rule.sum-compact» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1377 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact559 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1378 : ¬(PrespectralSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact563 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1379 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic40 _ _ _ Shared03.fact574 («conditional_rule.sum-coherent» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1380 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic40 _ _ _ fact781 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1381 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic40 _ _ _ fact783 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1382 : ¬(Finite (sp6)) :=
  propLogic40 _ _ _ fact784 («conditional_rule.sum-finite» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1383 : Countable (sp6) :=
  propLogic42 _ _ _ Shared03.fact581 Shared01.fact1319 («conditional_rule.sum-countable» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1384 : FirstCountableTopology (sp6) :=
  propLogic42 _ _ _ Shared03.fact593 Shared01.fact1321 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1385 : SecondCountableTopology (sp6) :=
  propLogic42 _ _ _ fact785 Shared01.fact1324 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1386 : ¬(BaireSpace (sp6)) :=
  propLogic40 _ _ _ fact786 («conditional_rule.sum-baire» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1387 : T0Space (sp6) :=
  propLogic42 _ _ _ Shared03.fact587 Shared01.fact1327 («conditional_rule.sum-t0» (X := (sp70)) (Y := ((sp77) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))
private theorem fact1388 : TopologyByExample.TDSpace (sp79) :=
  propLogic78 _ _ _ Shared02.fact461 Shared02.fact316 («conditional_rule.sum-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1389 : T1Space (sp79) :=
  propLogic78 _ _ _ Shared03.fact571 Shared02.fact1014 («conditional_rule.sum-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp79)) :=
  propLogic13 _ _ _ Shared02.fact457 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1391 : ¬(T2Space (sp79)) :=
  propLogic13 _ _ _ Shared02.fact463 («conditional_rule.sum-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1392 : TopologyByExample.DSpace (sp79) :=
  propLogic78 _ _ _ Shared03.fact572 Shared02.fact280 («conditional_rule.sum-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1393 : ¬(TopologyByExample.WellFilteredSpace (sp79)) :=
  propLogic13 _ _ _ Shared02.fact464 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1394 : ¬(TopologyByExample.SoberSpace (sp79)) :=
  propLogic13 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1395 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic13 _ _ _ Shared02.fact436 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1396 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic13 _ _ _ Shared02.fact459 («conditional_rule.sum-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1397 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic13 _ _ _ Shared02.fact439 («conditional_rule.sum-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1398 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic13 _ _ _ Shared02.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1399 : TopologyByExample.CoreCompactSpace (sp79) :=
  propLogic78 _ _ _ Shared03.fact570 Shared02.fact263 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1400 : ¬(CompactSpace (sp79)) :=
  propLogic13 _ _ _ Shared02.fact452 («conditional_rule.sum-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1401 : ¬(LocallyCompactSpace (sp79)) :=
  propLogic13 _ _ _ Shared03.fact558 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1402 : ¬(PrespectralSpace (sp79)) :=
  propLogic13 _ _ _ Shared03.fact562 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1403 : ¬(TopologyByExample.CoherentSpace (sp79)) :=
  propLogic13 _ _ _ Shared03.fact573 («conditional_rule.sum-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1404 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic13 _ _ _ Shared02.fact458 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1405 : ¬(ZeroDimensionalSpace (sp79)) :=
  propLogic13 _ _ _ Shared02.fact465 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1406 : ¬(Finite (sp79)) :=
  propLogic13 _ _ _ Shared02.fact454 («conditional_rule.sum-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1407 : ¬(Countable (sp79)) :=
  propLogic20 _ _ _ Shared02.fact276 («conditional_rule.sum-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1408 : FirstCountableTopology (sp79) :=
  propLogic78 _ _ _ Shared03.fact569 Shared02.fact1009 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1409 : SecondCountableTopology (sp79) :=
  propLogic78 _ _ _ Shared03.fact568 Shared02.fact1011 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1410 : ¬(BaireSpace (sp79)) :=
  propLogic13 _ _ _ Shared02.fact446 («conditional_rule.sum-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1411 : T0Space (sp79) :=
  propLogic78 _ _ _ Shared03.fact586 Shared02.fact323 («conditional_rule.sum-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (ℝ × ℝ)))
private theorem fact1412 : TopologyByExample.TDSpace (sp10) :=
  propLogic78 _ _ _ Shared00.fact1462 fact775 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1413 : T1Space (sp10) :=
  propLogic78 _ _ _ Shared00.fact1465 Shared03.fact583 («conditional_rule.sum-t1» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic20 _ _ _ Shared03.fact596 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1415 : ¬(T2Space (sp10)) :=
  propLogic20 _ _ _ Shared03.fact601 («conditional_rule.sum-t2» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1416 : TopologyByExample.DSpace (sp10) :=
  propLogic78 _ _ _ Shared00.fact1459 fact776 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1417 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic20 _ _ _ Shared03.fact604 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1418 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic20 _ _ _ Shared03.fact590 («conditional_rule.sum-sober» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1419 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic20 _ _ _ fact777 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1420 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic20 _ _ _ fact778 («conditional_rule.sum-scott» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic20 _ _ _ fact779 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1422 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic20 _ _ _ fact780 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1423 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic78 _ _ _ Shared00.fact1457 Shared03.fact578 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1424 : CompactSpace (sp10) :=
  propLogic78 _ _ _ Shared00.fact1455 Shared03.fact576 («conditional_rule.sum-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1425 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic20 _ _ _ Shared03.fact559 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1426 : ¬(PrespectralSpace (sp10)) :=
  propLogic20 _ _ _ Shared03.fact563 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1427 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic20 _ _ _ Shared03.fact574 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1428 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic20 _ _ _ fact781 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1429 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic20 _ _ _ fact783 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1430 : ¬(Finite (sp10)) :=
  propLogic20 _ _ _ fact784 («conditional_rule.sum-finite» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1431 : ¬(Countable (sp10)) :=
  propLogic13 _ _ _ Shared00.fact1458 («conditional_rule.sum-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1432 : FirstCountableTopology (sp10) :=
  propLogic78 _ _ _ Shared00.fact1460 Shared03.fact593 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1433 : ¬(SecondCountableTopology (sp10)) :=
  propLogic13 _ _ _ Shared00.fact1461 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1434 : ¬(BaireSpace (sp10)) :=
  propLogic20 _ _ _ fact786 («conditional_rule.sum-baire» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1435 : T0Space (sp10) :=
  propLogic78 _ _ _ Shared00.fact1463 Shared03.fact587 («conditional_rule.sum-t0» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) (Y := (sp70)))
private theorem fact1436 : TopologyByExample.TDSpace (sp58) :=
  propLogic43 _ _ _ fact775 Shared03.fact73 («conditional_rule.sum-t-d» (X := (sp70)) (Y := (Circle)))
private theorem fact1437 : T1Space (sp58) :=
  propLogic43 _ _ _ Shared03.fact583 Shared03.fact61 («conditional_rule.sum-t1» (X := (sp70)) (Y := (Circle)))
private theorem fact1438 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact596 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := (Circle)))
private theorem fact1439 : ¬(T2Space (sp58)) :=
  propLogic28 _ _ _ Shared03.fact601 («conditional_rule.sum-t2» (X := (sp70)) (Y := (Circle)))
private theorem fact1440 : TopologyByExample.DSpace (sp58) :=
  propLogic43 _ _ _ fact776 Shared03.fact80 («conditional_rule.sum-d-space» (X := (sp70)) (Y := (Circle)))
private theorem fact1441 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact604 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := (Circle)))
private theorem fact1442 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact590 («conditional_rule.sum-sober» (X := (sp70)) (Y := (Circle)))
private theorem fact1443 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic31 _ _ _ Shared03.fact64 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := (Circle)))
private theorem fact1444 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic31 _ _ _ Shared03.fact87 («conditional_rule.sum-scott» (X := (sp70)) (Y := (Circle)))
private theorem fact1445 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic31 _ _ _ Shared03.fact69 («conditional_rule.sum-b-space» (X := (sp70)) (Y := (Circle)))
private theorem fact1446 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic31 _ _ _ Shared03.fact74 («conditional_rule.sum-c-space» (X := (sp70)) (Y := (Circle)))
private theorem fact1447 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic43 _ _ _ Shared03.fact578 Shared03.fact77 («conditional_rule.sum-core-compact» (X := (sp70)) (Y := (Circle)))
private theorem fact1448 : CompactSpace (sp58) :=
  propLogic43 _ _ _ Shared03.fact576 Shared03.fact66 («conditional_rule.sum-compact» (X := (sp70)) (Y := (Circle)))
private theorem fact1449 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact559 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := (Circle)))
private theorem fact1450 : ¬(PrespectralSpace (sp58)) :=
  propLogic31 _ _ _ Shared03.fact68 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := (Circle)))
private theorem fact1451 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact574 («conditional_rule.sum-coherent» (X := (sp70)) (Y := (Circle)))
private theorem fact1452 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic31 _ _ _ Shared03.fact86 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := (Circle)))
private theorem fact1453 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic31 _ _ _ Shared03.fact67 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := (Circle)))
private theorem fact1454 : ¬(Finite (sp58)) :=
  propLogic31 _ _ _ Shared03.fact81 («conditional_rule.sum-finite» (X := (sp70)) (Y := (Circle)))
private theorem fact1455 : ¬(Countable (sp58)) :=
  propLogic31 _ _ _ Shared03.fact79 («conditional_rule.sum-countable» (X := (sp70)) (Y := (Circle)))
private theorem fact1456 : FirstCountableTopology (sp58) :=
  propLogic43 _ _ _ Shared03.fact593 Shared03.fact82 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := (Circle)))
private theorem fact1457 : SecondCountableTopology (sp58) :=
  propLogic43 _ _ _ fact785 Shared03.fact85 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := (Circle)))
private theorem fact1458 : ¬(BaireSpace (sp58)) :=
  propLogic28 _ _ _ fact786 («conditional_rule.sum-baire» (X := (sp70)) (Y := (Circle)))
private theorem fact1459 : T0Space (sp58) :=
  propLogic43 _ _ _ Shared03.fact587 Shared03.fact84 («conditional_rule.sum-t0» (X := (sp70)) (Y := (Circle)))
private theorem fact1460 : TopologyByExample.TDSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic1 _ _ Shared03.fact497 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1461 : ¬(TopologyByExample.BSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic5 _ _ Shared03.fact499 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1462 : ¬(AlexandrovDiscrete TopologyByExample.CofiniteLeftRayRat) :=
  propLogic5 _ _ fact1461 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1463 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic16 _ _ _ fact1460 fact1462 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1464 : ¬(TopologyByExample.CSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic99 _ _ _ _ Shared03.fact494 Shared03.fact498 fact1461 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1465 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic10 _ _ Shared02.fact602 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1466 : ¬(Finite TopologyByExample.CofiniteLeftRayRat) :=
  propLogic10 _ _ Shared02.fact602 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1467 : PreirreducibleSpace TopologyByExample.CofiniteLeftRayRat := inferInstance
private theorem fact1468 : TopologyByExample.MetacompactSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic59 _ _ _ Shared03.fact494 Shared03.fact497 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1469 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic1 _ _ fact1468 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1470 : LindelofSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic1 _ _ Shared03.fact506 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1471 : ¬(CountablyCompactSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic16 _ _ _ fact1470 Shared02.fact602 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1472 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic61 _ _ _ _ fact1467 fact1469 fact1471 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayRat)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1473 : Nonempty TopologyByExample.CofiniteLeftRayRat := by
  have h3010 : Nonempty TopologyByExample.CofiniteLeftRayRat := inferInstance
  exact h3010
private theorem fact1474 : ¬(BaireSpace TopologyByExample.CofiniteLeftRayRat) :=
  have _h3011 : Nonempty TopologyByExample.CofiniteLeftRayRat := condition1473
  propLogic5 _ _ fact1472 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1475 : TopologyByExample.TDSpace (sp75) :=
  propLogic1 _ _ Shared03.fact518 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp75)))
private theorem fact1476 : TopologyByExample.DSpace (sp75) :=
  propLogic1 _ _ Shared03.fact518 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp75)))
private theorem fact1477 : ¬(Finite (sp75)) :=
  propLogic15 _ _ fact1466 («conditional_rule.cofinite-point-finite» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1478 : ¬(DiscreteTopology (sp75)) :=
  propLogic87 _ _ _ Shared03.fact502 fact1477 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (sp75)))
private theorem fact1479 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic7 _ _ _ Shared03.fact518 fact1478 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp75)))
private theorem fact1480 : SecondCountableTopology (sp75) :=
  propLogic24 _ _ _ Shared03.fact505 Shared03.fact508 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (sp75)))
private theorem fact1481 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic121 _ _ _ _ _ fact1480 Shared03.fact512 fact1476 Shared03.fact515 (fun _ _ _ _ ↦ «conditional_rule.second-countable-locally-compact-scott-d-space-implies-sober» (X := (sp75)))
private theorem fact1482 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic5 _ _ Shared03.fact503 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp75)))
private theorem fact1483 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic63 _ _ _ fact1476 Shared03.fact515 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp75)))
private theorem fact1484 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic10 _ _ Shared03.fact501 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp75)))
private theorem fact1485 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic6 _ _ _ Shared03.fact512 Shared03.fact503 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp75)))
private theorem fact1486 : ¬(BaireSpace (sp75)) :=
  propLogic15 _ _ fact1474 («conditional_rule.cofinite-point-baire» (X := (TopologyByExample.CofiniteLeftRayRat)))
private theorem fact1487 : T1Space (sp74) :=
  propLogic2 _ _ Shared00.fact1971 («conditional_rule.cofinite-point-t1» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1488 : TopologyByExample.TDSpace (sp74) :=
  propLogic1 _ _ fact1487 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp74)))
private theorem fact1489 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic50 _ _ Shared00.fact1974 («conditional_rule.cofinite-point-kc» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1490 : ¬(T2Space (sp74)) :=
  propLogic50 _ _ Shared00.fact1974 («conditional_rule.cofinite-point-t2» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1491 : TopologyByExample.DSpace (sp74) :=
  propLogic1 _ _ fact1487 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp74)))
private theorem fact1492 : ¬(TopologyByExample.WellFilteredSpace (sp74)) := TopologyByExample.UltrafilterCofinite.extension_not_wellFilteredSpace
private theorem fact1493 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic4 _ _ Shared00.fact1980 («conditional_rule.cofinite-point-sober» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1494 : ¬(FirstCountableTopology (sp74)) :=
  propLogic47 _ _ _ _ Shared00.fact1979 («conditional_rule.cofinite-point-first-countable» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1495 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic5 _ _ fact1494 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp74)))
private theorem fact1496 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic16 _ _ _ fact1488 fact1495 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp74)))
private theorem fact1497 : ¬(PrespectralSpace (sp74)) :=
  propLogic4 _ _ Shared00.fact1969 («conditional_rule.cofinite-point-compact-open-basis» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1498 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic5 _ _ fact1497 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp74)))
private theorem fact1499 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic4 _ _ Shared00.fact1968 («conditional_rule.cofinite-point-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1500 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic5 _ _ fact1499 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp74)))
private theorem fact1501 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic4 _ _ Shared00.fact1973 («conditional_rule.cofinite-point-core-compact» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1502 : CompactSpace (sp74) :=
  propLogic8 _ («conditional_rule.cofinite-point-compact» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1503 : TopologyByExample.CoherentSpace (sp74) := TopologyByExample.UltrafilterCofinite.extension_coherentSpace
private theorem fact1504 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic10 _ _ fact1497 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (sp74)))
private theorem fact1505 : T0Space (sp74) :=
  propLogic2 _ _ Shared00.fact1981 («conditional_rule.cofinite-point-t0» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1506 : ¬(TotallySeparatedSpace (sp74)) :=
  propLogic10 _ _ fact1490 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp74)))
private theorem fact1507 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic52 _ _ _ fact1505 fact1506 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (sp74)))
private theorem fact1508 : ¬(Finite (sp74)) :=
  propLogic4 _ _ Shared00.fact1975 («conditional_rule.cofinite-point-finite» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1509 : Countable (sp74) :=
  propLogic2 _ _ Shared00.fact1970 («conditional_rule.cofinite-point-countable» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1510 : ¬(SecondCountableTopology (sp74)) :=
  propLogic10 _ _ fact1494 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp74)))
private theorem fact1511 : BaireSpace (sp74) :=
  propLogic2 _ _ Shared00.fact1964 («conditional_rule.cofinite-point-baire» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1512 : TopologyByExample.TDSpace (sp81) :=
  propLogic43 _ _ _ fact1460 Shared03.fact1383 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1513 : ¬(T1Space (sp81)) :=
  propLogic31 _ _ _ Shared03.fact1380 («conditional_rule.sum-t1» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1514 : ¬(TopologyByExample.KCSpace (sp81)) :=
  propLogic28 _ _ _ Shared02.fact610 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1515 : ¬(T2Space (sp81)) :=
  propLogic28 _ _ _ Shared02.fact620 («conditional_rule.sum-t2» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1516 : TopologyByExample.DSpace (sp81) :=
  propLogic43 _ _ _ Shared03.fact498 Shared03.fact1377 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1517 : ¬(TopologyByExample.WellFilteredSpace (sp81)) :=
  propLogic28 _ _ _ Shared03.fact513 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1518 : ¬(TopologyByExample.SoberSpace (sp81)) :=
  propLogic28 _ _ _ Shared03.fact514 («conditional_rule.sum-sober» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1519 : ¬(AlexandrovDiscrete (sp81)) :=
  propLogic28 _ _ _ fact1462 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1520 : ¬(TopologyByExample.ScottTopologySpace (sp81)) :=
  propLogic28 _ _ _ fact1463 («conditional_rule.sum-scott» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1521 : ¬(TopologyByExample.BSpace (sp81)) :=
  propLogic28 _ _ _ fact1461 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1522 : ¬(TopologyByExample.CSpace (sp81)) :=
  propLogic28 _ _ _ fact1464 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1523 : TopologyByExample.CoreCompactSpace (sp81) :=
  propLogic43 _ _ _ Shared03.fact496 Shared03.fact1372 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1524 : ¬(CompactSpace (sp81)) :=
  propLogic28 _ _ _ Shared02.fact602 («conditional_rule.sum-compact» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1525 : LocallyCompactSpace (sp81) :=
  propLogic43 _ _ _ Shared03.fact495 Shared03.fact1371 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1526 : ¬(PrespectralSpace (sp81)) :=
  propLogic28 _ _ _ Shared03.fact499 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1527 : ¬(TopologyByExample.CoherentSpace (sp81)) :=
  propLogic28 _ _ _ Shared03.fact500 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1528 : ¬(TopologicalSpace.NoetherianSpace (sp81)) :=
  propLogic28 _ _ _ fact1465 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1529 : ¬(ZeroDimensionalSpace (sp81)) :=
  propLogic28 _ _ _ Shared03.fact509 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1530 : ¬(Finite (sp81)) :=
  propLogic28 _ _ _ fact1466 («conditional_rule.sum-finite» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1531 : Countable (sp81) :=
  propLogic43 _ _ _ Shared03.fact494 Shared03.fact1373 («conditional_rule.sum-countable» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1532 : FirstCountableTopology (sp81) :=
  propLogic43 _ _ _ Shared03.fact507 Shared03.fact1379 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1533 : SecondCountableTopology (sp81) :=
  propLogic43 _ _ _ Shared03.fact506 Shared03.fact1378 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1534 : ¬(BaireSpace (sp81)) :=
  propLogic28 _ _ _ fact1474 («conditional_rule.sum-baire» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1535 : T0Space (sp81) :=
  propLogic43 _ _ _ Shared03.fact516 Shared03.fact1374 («conditional_rule.sum-t0» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (Prop)))
private theorem fact1536 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic20 _ _ _ Shared03.fact246 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1537 : ¬(T1Space (sp65)) :=
  propLogic20 _ _ _ Shared03.fact654 («conditional_rule.sum-t1» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1538 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic13 _ _ _ Shared02.fact610 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1539 : ¬(T2Space (sp65)) :=
  propLogic13 _ _ _ Shared02.fact620 («conditional_rule.sum-t2» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1540 : TopologyByExample.DSpace (sp65) :=
  propLogic78 _ _ _ Shared03.fact498 Shared03.fact214 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1541 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic13 _ _ _ Shared03.fact513 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1542 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic13 _ _ _ Shared03.fact514 («conditional_rule.sum-sober» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1543 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic13 _ _ _ fact1462 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1544 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic13 _ _ _ fact1463 («conditional_rule.sum-scott» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1545 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic13 _ _ _ fact1461 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1546 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic13 _ _ _ fact1464 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1547 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic78 _ _ _ Shared03.fact496 Shared03.fact202 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1548 : ¬(CompactSpace (sp65)) :=
  propLogic13 _ _ _ Shared02.fact602 («conditional_rule.sum-compact» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1549 : LocallyCompactSpace (sp65) :=
  propLogic78 _ _ _ Shared03.fact495 Shared03.fact201 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1550 : ¬(PrespectralSpace (sp65)) :=
  propLogic13 _ _ _ Shared03.fact499 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1551 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  propLogic13 _ _ _ Shared03.fact500 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1552 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic13 _ _ _ fact1465 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1553 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic13 _ _ _ Shared03.fact509 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1554 : ¬(Finite (sp65)) :=
  propLogic13 _ _ _ fact1466 («conditional_rule.sum-finite» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1555 : Countable (sp65) :=
  propLogic78 _ _ _ Shared03.fact494 Shared03.fact223 («conditional_rule.sum-countable» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1556 : FirstCountableTopology (sp65) :=
  propLogic78 _ _ _ Shared03.fact507 Shared03.fact225 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1557 : SecondCountableTopology (sp65) :=
  propLogic78 _ _ _ Shared03.fact506 Shared03.fact224 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1558 : ¬(BaireSpace (sp65)) :=
  propLogic13 _ _ _ fact1474 («conditional_rule.sum-baire» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1559 : T0Space (sp65) :=
  propLogic78 _ _ _ Shared03.fact516 Shared03.fact251 («conditional_rule.sum-t0» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1560 : TopologyByExample.TDSpace (sp57) :=
  propLogic43 _ _ _ fact1460 Shared03.fact342 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1561 : T1Space (sp57) :=
  propLogic43 _ _ _ Shared03.fact497 Shared03.fact341 («conditional_rule.sum-t1» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1562 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic31 _ _ _ Shared03.fact865 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1563 : ¬(T2Space (sp57)) :=
  propLogic31 _ _ _ Shared03.fact875 («conditional_rule.sum-t2» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1564 : TopologyByExample.DSpace (sp57) :=
  propLogic43 _ _ _ Shared03.fact498 Shared03.fact860 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1565 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic31 _ _ _ Shared03.fact333 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1566 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic31 _ _ _ Shared03.fact334 («conditional_rule.sum-sober» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1567 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic31 _ _ _ Shared03.fact262 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1568 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic31 _ _ _ Shared03.fact325 («conditional_rule.sum-scott» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1569 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic31 _ _ _ Shared03.fact269 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1570 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic31 _ _ _ Shared03.fact268 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1571 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic43 _ _ _ Shared03.fact496 Shared03.fact293 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1572 : ¬(CompactSpace (sp57)) :=
  propLogic28 _ _ _ Shared02.fact602 («conditional_rule.sum-compact» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1573 : LocallyCompactSpace (sp57) :=
  propLogic43 _ _ _ Shared03.fact495 Shared03.fact292 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1574 : ¬(PrespectralSpace (sp57)) :=
  propLogic28 _ _ _ Shared03.fact499 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1575 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic28 _ _ _ Shared03.fact500 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1576 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic28 _ _ _ fact1465 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1577 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic31 _ _ _ Shared03.fact879 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1578 : ¬(Finite (sp57)) :=
  propLogic31 _ _ _ Shared03.fact862 («conditional_rule.sum-finite» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1579 : Countable (sp57) :=
  propLogic43 _ _ _ Shared03.fact494 Shared03.fact301 («conditional_rule.sum-countable» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1580 : ¬(FirstCountableTopology (sp57)) :=
  propLogic31 _ _ _ Shared03.fact261 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1581 : ¬(SecondCountableTopology (sp57)) :=
  propLogic31 _ _ _ Shared03.fact329 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1582 : ¬(BaireSpace (sp57)) :=
  propLogic31 _ _ _ Shared03.fact851 («conditional_rule.sum-baire» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1583 : T0Space (sp57) :=
  propLogic43 _ _ _ Shared03.fact516 Shared03.fact348 («conditional_rule.sum-t0» (X := (TopologyByExample.CofiniteLeftRayRat)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1584 : TopologyByExample.TDSpace (sp51) :=
  propLogic78 _ _ _ fact1560 Shared03.fact1383 («conditional_rule.sum-t-d» (X := (sp57)) (Y := (Prop)))
private theorem fact1585 : ¬(T1Space (sp51)) :=
  propLogic20 _ _ _ Shared03.fact1380 («conditional_rule.sum-t1» (X := (sp57)) (Y := (Prop)))
private theorem fact1586 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic20 _ _ _ Shared03.fact1382 («conditional_rule.sum-kc-space» (X := (sp57)) (Y := (Prop)))
private theorem fact1587 : ¬(T2Space (sp51)) :=
  propLogic20 _ _ _ Shared03.fact1384 («conditional_rule.sum-t2» (X := (sp57)) (Y := (Prop)))
private theorem fact1588 : TopologyByExample.DSpace (sp51) :=
  propLogic78 _ _ _ fact1564 Shared03.fact1377 («conditional_rule.sum-d-space» (X := (sp57)) (Y := (Prop)))
private theorem fact1589 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic13 _ _ _ fact1565 («conditional_rule.sum-well-filtered» (X := (sp57)) (Y := (Prop)))
private theorem fact1590 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic13 _ _ _ fact1566 («conditional_rule.sum-sober» (X := (sp57)) (Y := (Prop)))
private theorem fact1591 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic13 _ _ _ fact1567 («conditional_rule.sum-alexandrov» (X := (sp57)) (Y := (Prop)))
private theorem fact1592 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic13 _ _ _ fact1568 («conditional_rule.sum-scott» (X := (sp57)) (Y := (Prop)))
private theorem fact1593 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic13 _ _ _ fact1569 («conditional_rule.sum-b-space» (X := (sp57)) (Y := (Prop)))
private theorem fact1594 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic13 _ _ _ fact1570 («conditional_rule.sum-c-space» (X := (sp57)) (Y := (Prop)))
private theorem fact1595 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic78 _ _ _ fact1571 Shared03.fact1372 («conditional_rule.sum-core-compact» (X := (sp57)) (Y := (Prop)))
private theorem fact1596 : ¬(CompactSpace (sp51)) :=
  propLogic13 _ _ _ fact1572 («conditional_rule.sum-compact» (X := (sp57)) (Y := (Prop)))
private theorem fact1597 : LocallyCompactSpace (sp51) :=
  propLogic78 _ _ _ fact1573 Shared03.fact1371 («conditional_rule.sum-locally-compact» (X := (sp57)) (Y := (Prop)))
private theorem fact1598 : ¬(PrespectralSpace (sp51)) :=
  propLogic13 _ _ _ fact1574 («conditional_rule.sum-compact-open-basis» (X := (sp57)) (Y := (Prop)))
private theorem fact1599 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic13 _ _ _ fact1575 («conditional_rule.sum-coherent» (X := (sp57)) (Y := (Prop)))
private theorem fact1600 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic13 _ _ _ fact1576 («conditional_rule.sum-noetherian» (X := (sp57)) (Y := (Prop)))
private theorem fact1601 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic20 _ _ _ Shared03.fact1386 («conditional_rule.sum-zero-dimensional» (X := (sp57)) (Y := (Prop)))
private theorem fact1602 : ¬(Finite (sp51)) :=
  propLogic13 _ _ _ fact1578 («conditional_rule.sum-finite» (X := (sp57)) (Y := (Prop)))
private theorem fact1603 : Countable (sp51) :=
  propLogic78 _ _ _ fact1579 Shared03.fact1373 («conditional_rule.sum-countable» (X := (sp57)) (Y := (Prop)))
private theorem fact1604 : ¬(FirstCountableTopology (sp51)) :=
  propLogic13 _ _ _ fact1580 («conditional_rule.sum-first-countable» (X := (sp57)) (Y := (Prop)))
private theorem fact1605 : ¬(SecondCountableTopology (sp51)) :=
  propLogic13 _ _ _ fact1581 («conditional_rule.sum-second-countable» (X := (sp57)) (Y := (Prop)))
private theorem fact1606 : ¬(BaireSpace (sp51)) :=
  propLogic13 _ _ _ fact1582 («conditional_rule.sum-baire» (X := (sp57)) (Y := (Prop)))
private theorem fact1607 : T0Space (sp51) :=
  propLogic78 _ _ _ fact1583 Shared03.fact1374 («conditional_rule.sum-t0» (X := (sp57)) (Y := (Prop)))
private theorem fact1608 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic20 _ _ _ Shared03.fact246 («conditional_rule.sum-t-d» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1609 : ¬(T1Space (sp34)) :=
  propLogic20 _ _ _ Shared03.fact654 («conditional_rule.sum-t1» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1610 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic20 _ _ _ Shared03.fact652 («conditional_rule.sum-kc-space» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1611 : ¬(T2Space (sp34)) :=
  propLogic20 _ _ _ Shared03.fact655 («conditional_rule.sum-t2» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1612 : TopologyByExample.DSpace (sp34) :=
  propLogic78 _ _ _ fact1564 Shared03.fact214 («conditional_rule.sum-d-space» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1613 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic13 _ _ _ fact1565 («conditional_rule.sum-well-filtered» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1614 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic13 _ _ _ fact1566 («conditional_rule.sum-sober» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1615 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic20 _ _ _ Shared03.fact643 («conditional_rule.sum-alexandrov» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1616 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic13 _ _ _ fact1568 («conditional_rule.sum-scott» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1617 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic13 _ _ _ fact1569 («conditional_rule.sum-b-space» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1618 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic13 _ _ _ fact1570 («conditional_rule.sum-c-space» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1619 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic78 _ _ _ fact1571 Shared03.fact202 («conditional_rule.sum-core-compact» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1620 : ¬(CompactSpace (sp34)) :=
  propLogic13 _ _ _ fact1572 («conditional_rule.sum-compact» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1621 : LocallyCompactSpace (sp34) :=
  propLogic78 _ _ _ fact1573 Shared03.fact201 («conditional_rule.sum-locally-compact» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1622 : ¬(PrespectralSpace (sp34)) :=
  propLogic13 _ _ _ fact1574 («conditional_rule.sum-compact-open-basis» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1623 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic13 _ _ _ fact1575 («conditional_rule.sum-coherent» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1624 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic13 _ _ _ fact1576 («conditional_rule.sum-noetherian» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1625 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic20 _ _ _ Shared03.fact657 («conditional_rule.sum-zero-dimensional» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1626 : ¬(Finite (sp34)) :=
  propLogic20 _ _ _ Shared03.fact651 («conditional_rule.sum-finite» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1627 : Countable (sp34) :=
  propLogic78 _ _ _ fact1579 Shared03.fact223 («conditional_rule.sum-countable» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1628 : ¬(FirstCountableTopology (sp34)) :=
  propLogic13 _ _ _ fact1580 («conditional_rule.sum-first-countable» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1629 : ¬(SecondCountableTopology (sp34)) :=
  propLogic13 _ _ _ fact1581 («conditional_rule.sum-second-countable» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1630 : ¬(BaireSpace (sp34)) :=
  propLogic13 _ _ _ fact1582 («conditional_rule.sum-baire» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1631 : T0Space (sp34) :=
  propLogic78 _ _ _ fact1583 Shared03.fact251 («conditional_rule.sum-t0» (X := (sp57)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1632 : TopologyByExample.TDSpace (sp63) :=
  propLogic43 _ _ _ fact1475 Shared03.fact1383 («conditional_rule.sum-t-d» (X := (sp75)) (Y := (Prop)))
private theorem fact1633 : ¬(T1Space (sp63)) :=
  propLogic31 _ _ _ Shared03.fact1380 («conditional_rule.sum-t1» (X := (sp75)) (Y := (Prop)))
private theorem fact1634 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic28 _ _ _ Shared03.fact511 («conditional_rule.sum-kc-space» (X := (sp75)) (Y := (Prop)))
private theorem fact1635 : ¬(T2Space (sp63)) :=
  propLogic28 _ _ _ Shared03.fact519 («conditional_rule.sum-t2» (X := (sp75)) (Y := (Prop)))
private theorem fact1636 : TopologyByExample.DSpace (sp63) :=
  propLogic43 _ _ _ fact1476 Shared03.fact1377 («conditional_rule.sum-d-space» (X := (sp75)) (Y := (Prop)))
private theorem fact1637 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic28 _ _ _ Shared03.fact520 («conditional_rule.sum-well-filtered» (X := (sp75)) (Y := (Prop)))
private theorem fact1638 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic28 _ _ _ Shared03.fact515 («conditional_rule.sum-sober» (X := (sp75)) (Y := (Prop)))
private theorem fact1639 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic28 _ _ _ fact1479 («conditional_rule.sum-alexandrov» (X := (sp75)) (Y := (Prop)))
private theorem fact1640 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic28 _ _ _ fact1481 («conditional_rule.sum-scott» (X := (sp75)) (Y := (Prop)))
private theorem fact1641 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic28 _ _ _ fact1482 («conditional_rule.sum-b-space» (X := (sp75)) (Y := (Prop)))
private theorem fact1642 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic28 _ _ _ fact1483 («conditional_rule.sum-c-space» (X := (sp75)) (Y := (Prop)))
private theorem fact1643 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic43 _ _ _ Shared03.fact504 Shared03.fact1372 («conditional_rule.sum-core-compact» (X := (sp75)) (Y := (Prop)))
private theorem fact1644 : CompactSpace (sp63) :=
  propLogic43 _ _ _ Shared03.fact502 Shared03.fact1370 («conditional_rule.sum-compact» (X := (sp75)) (Y := (Prop)))
private theorem fact1645 : LocallyCompactSpace (sp63) :=
  propLogic43 _ _ _ Shared03.fact512 Shared03.fact1371 («conditional_rule.sum-locally-compact» (X := (sp75)) (Y := (Prop)))
private theorem fact1646 : ¬(PrespectralSpace (sp63)) :=
  propLogic28 _ _ _ Shared03.fact503 («conditional_rule.sum-compact-open-basis» (X := (sp75)) (Y := (Prop)))
private theorem fact1647 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  propLogic28 _ _ _ Shared03.fact501 («conditional_rule.sum-coherent» (X := (sp75)) (Y := (Prop)))
private theorem fact1648 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic28 _ _ _ fact1484 («conditional_rule.sum-noetherian» (X := (sp75)) (Y := (Prop)))
private theorem fact1649 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic28 _ _ _ fact1485 («conditional_rule.sum-zero-dimensional» (X := (sp75)) (Y := (Prop)))
private theorem fact1650 : ¬(Finite (sp63)) :=
  propLogic28 _ _ _ fact1477 («conditional_rule.sum-finite» (X := (sp75)) (Y := (Prop)))
private theorem fact1651 : Countable (sp63) :=
  propLogic43 _ _ _ Shared03.fact505 Shared03.fact1373 («conditional_rule.sum-countable» (X := (sp75)) (Y := (Prop)))
private theorem fact1652 : FirstCountableTopology (sp63) :=
  propLogic43 _ _ _ Shared03.fact508 Shared03.fact1379 («conditional_rule.sum-first-countable» (X := (sp75)) (Y := (Prop)))
private theorem fact1653 : SecondCountableTopology (sp63) :=
  propLogic43 _ _ _ fact1480 Shared03.fact1378 («conditional_rule.sum-second-countable» (X := (sp75)) (Y := (Prop)))
private theorem fact1654 : ¬(BaireSpace (sp63)) :=
  propLogic28 _ _ _ fact1486 («conditional_rule.sum-baire» (X := (sp75)) (Y := (Prop)))
private theorem fact1655 : T0Space (sp63) :=
  propLogic43 _ _ _ Shared03.fact517 Shared03.fact1374 («conditional_rule.sum-t0» (X := (sp75)) (Y := (Prop)))
private theorem fact1656 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact246 («conditional_rule.sum-t-d» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1657 : ¬(T1Space (sp46)) :=
  propLogic20 _ _ _ Shared03.fact654 («conditional_rule.sum-t1» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1658 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic13 _ _ _ Shared03.fact511 («conditional_rule.sum-kc-space» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1659 : ¬(T2Space (sp46)) :=
  propLogic13 _ _ _ Shared03.fact519 («conditional_rule.sum-t2» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1660 : TopologyByExample.DSpace (sp46) :=
  propLogic78 _ _ _ fact1476 Shared03.fact214 («conditional_rule.sum-d-space» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1661 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic13 _ _ _ Shared03.fact520 («conditional_rule.sum-well-filtered» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1662 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic13 _ _ _ Shared03.fact515 («conditional_rule.sum-sober» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1663 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic13 _ _ _ fact1479 («conditional_rule.sum-alexandrov» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1664 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic13 _ _ _ fact1481 («conditional_rule.sum-scott» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1665 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic13 _ _ _ fact1482 («conditional_rule.sum-b-space» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1666 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic13 _ _ _ fact1483 («conditional_rule.sum-c-space» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1667 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic78 _ _ _ Shared03.fact504 Shared03.fact202 («conditional_rule.sum-core-compact» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1668 : CompactSpace (sp46) :=
  propLogic78 _ _ _ Shared03.fact502 Shared03.fact649 («conditional_rule.sum-compact» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1669 : LocallyCompactSpace (sp46) :=
  propLogic78 _ _ _ Shared03.fact512 Shared03.fact201 («conditional_rule.sum-locally-compact» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1670 : ¬(PrespectralSpace (sp46)) :=
  propLogic13 _ _ _ Shared03.fact503 («conditional_rule.sum-compact-open-basis» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1671 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic13 _ _ _ Shared03.fact501 («conditional_rule.sum-coherent» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1672 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic13 _ _ _ fact1484 («conditional_rule.sum-noetherian» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1673 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic13 _ _ _ fact1485 («conditional_rule.sum-zero-dimensional» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1674 : ¬(Finite (sp46)) :=
  propLogic13 _ _ _ fact1477 («conditional_rule.sum-finite» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1675 : Countable (sp46) :=
  propLogic78 _ _ _ Shared03.fact505 Shared03.fact223 («conditional_rule.sum-countable» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1676 : FirstCountableTopology (sp46) :=
  propLogic78 _ _ _ Shared03.fact508 Shared03.fact225 («conditional_rule.sum-first-countable» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1677 : SecondCountableTopology (sp46) :=
  propLogic78 _ _ _ fact1480 Shared03.fact224 («conditional_rule.sum-second-countable» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1678 : ¬(BaireSpace (sp46)) :=
  propLogic13 _ _ _ fact1486 («conditional_rule.sum-baire» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1679 : T0Space (sp46) :=
  propLogic78 _ _ _ Shared03.fact517 Shared03.fact251 («conditional_rule.sum-t0» (X := (sp75)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1680 : TopologyByExample.TDSpace (sp37) :=
  propLogic43 _ _ _ fact1475 Shared03.fact342 («conditional_rule.sum-t-d» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1681 : T1Space (sp37) :=
  propLogic43 _ _ _ Shared03.fact518 Shared03.fact341 («conditional_rule.sum-t1» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1682 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic31 _ _ _ Shared03.fact865 («conditional_rule.sum-kc-space» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1683 : ¬(T2Space (sp37)) :=
  propLogic31 _ _ _ Shared03.fact875 («conditional_rule.sum-t2» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1684 : TopologyByExample.DSpace (sp37) :=
  propLogic43 _ _ _ fact1476 Shared03.fact860 («conditional_rule.sum-d-space» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1685 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic31 _ _ _ Shared03.fact333 («conditional_rule.sum-well-filtered» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1686 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic31 _ _ _ Shared03.fact334 («conditional_rule.sum-sober» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1687 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic31 _ _ _ Shared03.fact262 («conditional_rule.sum-alexandrov» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1688 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic31 _ _ _ Shared03.fact325 («conditional_rule.sum-scott» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1689 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic31 _ _ _ Shared03.fact269 («conditional_rule.sum-b-space» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1690 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic31 _ _ _ Shared03.fact268 («conditional_rule.sum-c-space» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1691 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic43 _ _ _ Shared03.fact504 Shared03.fact293 («conditional_rule.sum-core-compact» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1692 : CompactSpace (sp37) :=
  propLogic43 _ _ _ Shared03.fact502 Shared03.fact282 («conditional_rule.sum-compact» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1693 : LocallyCompactSpace (sp37) :=
  propLogic43 _ _ _ Shared03.fact512 Shared03.fact292 («conditional_rule.sum-locally-compact» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1694 : ¬(PrespectralSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact503 («conditional_rule.sum-compact-open-basis» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1695 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact501 («conditional_rule.sum-coherent» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1696 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic28 _ _ _ fact1484 («conditional_rule.sum-noetherian» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1697 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic31 _ _ _ Shared03.fact879 («conditional_rule.sum-zero-dimensional» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1698 : ¬(Finite (sp37)) :=
  propLogic31 _ _ _ Shared03.fact862 («conditional_rule.sum-finite» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1699 : Countable (sp37) :=
  propLogic43 _ _ _ Shared03.fact505 Shared03.fact301 («conditional_rule.sum-countable» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1700 : ¬(FirstCountableTopology (sp37)) :=
  propLogic31 _ _ _ Shared03.fact261 («conditional_rule.sum-first-countable» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1701 : ¬(SecondCountableTopology (sp37)) :=
  propLogic31 _ _ _ Shared03.fact329 («conditional_rule.sum-second-countable» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1702 : ¬(BaireSpace (sp37)) :=
  propLogic31 _ _ _ Shared03.fact851 («conditional_rule.sum-baire» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1703 : T0Space (sp37) :=
  propLogic43 _ _ _ Shared03.fact517 Shared03.fact348 («conditional_rule.sum-t0» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1704 : TopologyByExample.TDSpace (sp32) :=
  propLogic78 _ _ _ fact1680 Shared03.fact1383 («conditional_rule.sum-t-d» (X := (sp37)) (Y := (Prop)))
private theorem fact1705 : ¬(T1Space (sp32)) :=
  propLogic20 _ _ _ Shared03.fact1380 («conditional_rule.sum-t1» (X := (sp37)) (Y := (Prop)))
private theorem fact1706 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic20 _ _ _ Shared03.fact1382 («conditional_rule.sum-kc-space» (X := (sp37)) (Y := (Prop)))
private theorem fact1707 : ¬(T2Space (sp32)) :=
  propLogic20 _ _ _ Shared03.fact1384 («conditional_rule.sum-t2» (X := (sp37)) (Y := (Prop)))
private theorem fact1708 : TopologyByExample.DSpace (sp32) :=
  propLogic78 _ _ _ fact1684 Shared03.fact1377 («conditional_rule.sum-d-space» (X := (sp37)) (Y := (Prop)))
private theorem fact1709 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic13 _ _ _ fact1685 («conditional_rule.sum-well-filtered» (X := (sp37)) (Y := (Prop)))
private theorem fact1710 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic13 _ _ _ fact1686 («conditional_rule.sum-sober» (X := (sp37)) (Y := (Prop)))
private theorem fact1711 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic13 _ _ _ fact1687 («conditional_rule.sum-alexandrov» (X := (sp37)) (Y := (Prop)))
private theorem fact1712 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic13 _ _ _ fact1688 («conditional_rule.sum-scott» (X := (sp37)) (Y := (Prop)))
private theorem fact1713 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic13 _ _ _ fact1689 («conditional_rule.sum-b-space» (X := (sp37)) (Y := (Prop)))
private theorem fact1714 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic13 _ _ _ fact1690 («conditional_rule.sum-c-space» (X := (sp37)) (Y := (Prop)))
private theorem fact1715 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic78 _ _ _ fact1691 Shared03.fact1372 («conditional_rule.sum-core-compact» (X := (sp37)) (Y := (Prop)))
private theorem fact1716 : CompactSpace (sp32) :=
  propLogic78 _ _ _ fact1692 Shared03.fact1370 («conditional_rule.sum-compact» (X := (sp37)) (Y := (Prop)))
private theorem fact1717 : LocallyCompactSpace (sp32) :=
  propLogic78 _ _ _ fact1693 Shared03.fact1371 («conditional_rule.sum-locally-compact» (X := (sp37)) (Y := (Prop)))
private theorem fact1718 : ¬(PrespectralSpace (sp32)) :=
  propLogic13 _ _ _ fact1694 («conditional_rule.sum-compact-open-basis» (X := (sp37)) (Y := (Prop)))
private theorem fact1719 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic13 _ _ _ fact1695 («conditional_rule.sum-coherent» (X := (sp37)) (Y := (Prop)))
private theorem fact1720 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic13 _ _ _ fact1696 («conditional_rule.sum-noetherian» (X := (sp37)) (Y := (Prop)))
private theorem fact1721 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic20 _ _ _ Shared03.fact1386 («conditional_rule.sum-zero-dimensional» (X := (sp37)) (Y := (Prop)))
private theorem fact1722 : ¬(Finite (sp32)) :=
  propLogic13 _ _ _ fact1698 («conditional_rule.sum-finite» (X := (sp37)) (Y := (Prop)))
private theorem fact1723 : Countable (sp32) :=
  propLogic78 _ _ _ fact1699 Shared03.fact1373 («conditional_rule.sum-countable» (X := (sp37)) (Y := (Prop)))
private theorem fact1724 : ¬(FirstCountableTopology (sp32)) :=
  propLogic13 _ _ _ fact1700 («conditional_rule.sum-first-countable» (X := (sp37)) (Y := (Prop)))
private theorem fact1725 : ¬(SecondCountableTopology (sp32)) :=
  propLogic13 _ _ _ fact1701 («conditional_rule.sum-second-countable» (X := (sp37)) (Y := (Prop)))
private theorem fact1726 : ¬(BaireSpace (sp32)) :=
  propLogic13 _ _ _ fact1702 («conditional_rule.sum-baire» (X := (sp37)) (Y := (Prop)))
private theorem fact1727 : T0Space (sp32) :=
  propLogic78 _ _ _ fact1703 Shared03.fact1374 («conditional_rule.sum-t0» (X := (sp37)) (Y := (Prop)))
private theorem fact1728 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic20 _ _ _ Shared03.fact246 («conditional_rule.sum-t-d» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1729 : ¬(T1Space (sp17)) :=
  propLogic20 _ _ _ Shared03.fact654 («conditional_rule.sum-t1» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1730 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic20 _ _ _ Shared03.fact652 («conditional_rule.sum-kc-space» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1731 : ¬(T2Space (sp17)) :=
  propLogic20 _ _ _ Shared03.fact655 («conditional_rule.sum-t2» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1732 : TopologyByExample.DSpace (sp17) :=
  propLogic78 _ _ _ fact1684 Shared03.fact214 («conditional_rule.sum-d-space» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1733 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic13 _ _ _ fact1685 («conditional_rule.sum-well-filtered» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1734 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic13 _ _ _ fact1686 («conditional_rule.sum-sober» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1735 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic20 _ _ _ Shared03.fact643 («conditional_rule.sum-alexandrov» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1736 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic13 _ _ _ fact1688 («conditional_rule.sum-scott» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1737 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic13 _ _ _ fact1689 («conditional_rule.sum-b-space» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1738 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic13 _ _ _ fact1690 («conditional_rule.sum-c-space» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1739 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic78 _ _ _ fact1691 Shared03.fact202 («conditional_rule.sum-core-compact» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1740 : CompactSpace (sp17) :=
  propLogic78 _ _ _ fact1692 Shared03.fact649 («conditional_rule.sum-compact» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1741 : LocallyCompactSpace (sp17) :=
  propLogic78 _ _ _ fact1693 Shared03.fact201 («conditional_rule.sum-locally-compact» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1742 : ¬(PrespectralSpace (sp17)) :=
  propLogic13 _ _ _ fact1694 («conditional_rule.sum-compact-open-basis» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1743 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic13 _ _ _ fact1695 («conditional_rule.sum-coherent» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1744 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic13 _ _ _ fact1696 («conditional_rule.sum-noetherian» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1745 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic20 _ _ _ Shared03.fact657 («conditional_rule.sum-zero-dimensional» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1746 : ¬(Finite (sp17)) :=
  propLogic20 _ _ _ Shared03.fact651 («conditional_rule.sum-finite» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1747 : Countable (sp17) :=
  propLogic78 _ _ _ fact1699 Shared03.fact223 («conditional_rule.sum-countable» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1748 : ¬(FirstCountableTopology (sp17)) :=
  propLogic13 _ _ _ fact1700 («conditional_rule.sum-first-countable» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1749 : ¬(SecondCountableTopology (sp17)) :=
  propLogic13 _ _ _ fact1701 («conditional_rule.sum-second-countable» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1750 : ¬(BaireSpace (sp17)) :=
  propLogic13 _ _ _ fact1702 («conditional_rule.sum-baire» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1751 : T0Space (sp17) :=
  propLogic78 _ _ _ fact1703 Shared03.fact251 («conditional_rule.sum-t0» (X := (sp37)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1752 : TopologyByExample.TDSpace (sp30) :=
  propLogic78 _ _ _ fact1584 Shared03.fact344 («conditional_rule.sum-t-d» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1753 : ¬(T1Space (sp30)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-t1» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1754 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic20 _ _ _ Shared02.fact1409 («conditional_rule.sum-kc-space» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1755 : ¬(T2Space (sp30)) :=
  propLogic20 _ _ _ Shared02.fact1420 («conditional_rule.sum-t2» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1756 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic20 _ _ _ Shared03.fact306 («conditional_rule.sum-d-space» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1757 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic20 _ _ _ Shared03.fact1537 («conditional_rule.sum-well-filtered» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1758 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic20 _ _ _ Shared03.fact1538 («conditional_rule.sum-sober» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1759 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic13 _ _ _ fact1591 («conditional_rule.sum-alexandrov» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1760 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic13 _ _ _ fact1592 («conditional_rule.sum-scott» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1761 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic13 _ _ _ fact1593 («conditional_rule.sum-b-space» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1762 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic13 _ _ _ fact1594 («conditional_rule.sum-c-space» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1763 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic78 _ _ _ fact1595 Shared03.fact296 («conditional_rule.sum-core-compact» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1764 : ¬(CompactSpace (sp30)) :=
  propLogic13 _ _ _ fact1596 («conditional_rule.sum-compact» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1765 : LocallyCompactSpace (sp30) :=
  propLogic78 _ _ _ fact1597 Shared03.fact295 («conditional_rule.sum-locally-compact» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1766 : ¬(PrespectralSpace (sp30)) :=
  propLogic13 _ _ _ fact1598 («conditional_rule.sum-compact-open-basis» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1767 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic13 _ _ _ fact1599 («conditional_rule.sum-coherent» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1768 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic13 _ _ _ fact1600 («conditional_rule.sum-noetherian» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1769 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic20 _ _ _ Shared02.fact1424 («conditional_rule.sum-zero-dimensional» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1770 : ¬(Finite (sp30)) :=
  propLogic20 _ _ _ Shared02.fact1406 («conditional_rule.sum-finite» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1771 : Countable (sp30) :=
  propLogic78 _ _ _ fact1603 Shared03.fact302 («conditional_rule.sum-countable» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1772 : ¬(FirstCountableTopology (sp30)) :=
  propLogic13 _ _ _ fact1604 («conditional_rule.sum-first-countable» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1773 : ¬(SecondCountableTopology (sp30)) :=
  propLogic13 _ _ _ fact1605 («conditional_rule.sum-second-countable» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1774 : ¬(BaireSpace (sp30)) :=
  propLogic20 _ _ _ Shared03.fact1049 («conditional_rule.sum-baire» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1775 : T0Space (sp30) :=
  propLogic78 _ _ _ fact1607 Shared03.fact343 («conditional_rule.sum-t0» (X := (sp51)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1776 : TopologyByExample.TDSpace (sp59) :=
  propLogic78 _ _ _ fact1512 Shared03.fact344 («conditional_rule.sum-t-d» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1777 : ¬(T1Space (sp59)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-t1» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1778 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic20 _ _ _ Shared02.fact1409 («conditional_rule.sum-kc-space» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1779 : ¬(T2Space (sp59)) :=
  propLogic20 _ _ _ Shared02.fact1420 («conditional_rule.sum-t2» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1780 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact306 («conditional_rule.sum-d-space» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1781 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact1537 («conditional_rule.sum-well-filtered» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1782 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact1538 («conditional_rule.sum-sober» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1783 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic13 _ _ _ fact1519 («conditional_rule.sum-alexandrov» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1784 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic13 _ _ _ fact1520 («conditional_rule.sum-scott» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1785 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic13 _ _ _ fact1521 («conditional_rule.sum-b-space» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1786 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic13 _ _ _ fact1522 («conditional_rule.sum-c-space» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1787 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic78 _ _ _ fact1523 Shared03.fact296 («conditional_rule.sum-core-compact» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1788 : ¬(CompactSpace (sp59)) :=
  propLogic13 _ _ _ fact1524 («conditional_rule.sum-compact» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1789 : LocallyCompactSpace (sp59) :=
  propLogic78 _ _ _ fact1525 Shared03.fact295 («conditional_rule.sum-locally-compact» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1790 : ¬(PrespectralSpace (sp59)) :=
  propLogic13 _ _ _ fact1526 («conditional_rule.sum-compact-open-basis» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1791 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic13 _ _ _ fact1527 («conditional_rule.sum-coherent» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1792 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic13 _ _ _ fact1528 («conditional_rule.sum-noetherian» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1793 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic20 _ _ _ Shared02.fact1424 («conditional_rule.sum-zero-dimensional» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1794 : ¬(Finite (sp59)) :=
  propLogic20 _ _ _ Shared02.fact1406 («conditional_rule.sum-finite» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1795 : Countable (sp59) :=
  propLogic78 _ _ _ fact1531 Shared03.fact302 («conditional_rule.sum-countable» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1796 : FirstCountableTopology (sp59) :=
  propLogic78 _ _ _ fact1532 Shared03.fact1479 («conditional_rule.sum-first-countable» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1797 : SecondCountableTopology (sp59) :=
  propLogic78 _ _ _ fact1533 Shared03.fact1535 («conditional_rule.sum-second-countable» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1798 : ¬(BaireSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact1049 («conditional_rule.sum-baire» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1799 : T0Space (sp59) :=
  propLogic78 _ _ _ fact1535 Shared03.fact343 («conditional_rule.sum-t0» (X := (sp81)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1800 : TopologyByExample.TDSpace (sp7) :=
  propLogic78 _ _ _ Shared03.fact346 fact1475 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1801 : ¬(T1Space (sp7)) :=
  propLogic13 _ _ _ Shared03.fact1764 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1802 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact511 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1803 : ¬(T2Space (sp7)) :=
  propLogic20 _ _ _ Shared03.fact519 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1804 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic13 _ _ _ Shared03.fact308 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1805 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact520 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1806 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact515 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1807 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic20 _ _ _ fact1479 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1808 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic20 _ _ _ fact1481 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1809 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic20 _ _ _ fact1482 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1810 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic20 _ _ _ fact1483 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1811 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic78 _ _ _ Shared03.fact298 Shared03.fact504 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1812 : CompactSpace (sp7) :=
  propLogic78 _ _ _ Shared03.fact286 Shared03.fact502 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1813 : LocallyCompactSpace (sp7) :=
  propLogic78 _ _ _ Shared03.fact320 Shared03.fact512 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1814 : ¬(PrespectralSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact503 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1815 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic20 _ _ _ Shared03.fact501 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1816 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic20 _ _ _ fact1484 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1817 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic20 _ _ _ fact1485 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1818 : ¬(Finite (sp7)) :=
  propLogic20 _ _ _ fact1477 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1819 : Countable (sp7) :=
  propLogic78 _ _ _ Shared03.fact304 Shared03.fact505 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1820 : ¬(FirstCountableTopology (sp7)) :=
  propLogic13 _ _ _ Shared03.fact314 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1821 : ¬(SecondCountableTopology (sp7)) :=
  propLogic13 _ _ _ Shared03.fact331 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1822 : ¬(BaireSpace (sp7)) :=
  propLogic20 _ _ _ fact1486 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1823 : T0Space (sp7) :=
  propLogic78 _ _ _ Shared03.fact350 Shared03.fact517 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) (Y := (sp75)))
private theorem fact1824 : TopologyByExample.TDSpace (sp23) :=
  propLogic78 _ _ _ Shared01.fact223 fact1475 («conditional_rule.sum-t-d» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1825 : ¬(T1Space (sp23)) :=
  propLogic13 _ _ _ Shared00.fact1379 («conditional_rule.sum-t1» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1826 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic20 _ _ _ Shared03.fact511 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1827 : ¬(T2Space (sp23)) :=
  propLogic20 _ _ _ Shared03.fact519 («conditional_rule.sum-t2» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1828 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic13 _ _ _ Shared01.fact195 («conditional_rule.sum-d-space» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1829 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic20 _ _ _ Shared03.fact520 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1830 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic20 _ _ _ Shared03.fact515 («conditional_rule.sum-sober» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1831 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic20 _ _ _ fact1479 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1832 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic20 _ _ _ fact1481 («conditional_rule.sum-scott» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1833 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic20 _ _ _ fact1482 («conditional_rule.sum-b-space» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1834 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic20 _ _ _ fact1483 («conditional_rule.sum-c-space» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1835 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic78 _ _ _ Shared01.fact186 Shared03.fact504 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1836 : CompactSpace (sp23) :=
  propLogic78 _ _ _ Shared01.fact178 Shared03.fact502 («conditional_rule.sum-compact» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1837 : LocallyCompactSpace (sp23) :=
  propLogic78 _ _ _ Shared01.fact206 Shared03.fact512 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1838 : ¬(PrespectralSpace (sp23)) :=
  propLogic20 _ _ _ Shared03.fact503 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1839 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic20 _ _ _ Shared03.fact501 («conditional_rule.sum-coherent» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1840 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic20 _ _ _ fact1484 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1841 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic20 _ _ _ fact1485 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1842 : ¬(Finite (sp23)) :=
  propLogic20 _ _ _ fact1477 («conditional_rule.sum-finite» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1843 : Countable (sp23) :=
  propLogic78 _ _ _ Shared01.fact192 Shared03.fact505 («conditional_rule.sum-countable» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1844 : FirstCountableTopology (sp23) :=
  propLogic78 _ _ _ Shared01.fact202 Shared03.fact508 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1845 : SecondCountableTopology (sp23) :=
  propLogic78 _ _ _ Shared01.fact215 fact1480 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1846 : ¬(BaireSpace (sp23)) :=
  propLogic20 _ _ _ fact1486 («conditional_rule.sum-baire» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
private theorem fact1847 : T0Space (sp23) :=
  propLogic78 _ _ _ Shared01.fact226 Shared03.fact517 («conditional_rule.sum-t0» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (sp75)))
-- 00000000001101000000100: sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness233 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨Shared00.fact1859, fact0, fact1, fact2, Shared00.fact1843, Shared00.fact1863, Shared00.fact1857, Shared00.fact1824, Shared00.fact1853, Shared00.fact1827, Shared00.fact1830, Shared00.fact1839, Shared00.fact1834, Shared00.fact1849, Shared00.fact1835, Shared00.fact1832, Shared00.fact1851, fact3, Shared00.fact1845, Shared00.fact1841, Shared00.fact1847, Shared00.fact1855, fact4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises233 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1059840 : Nat).testBit i.val) :=
  Core.mk_realises 1059840 (dec_false Shared00.fact1859) (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false Shared00.fact1843) (dec_false Shared00.fact1863) (dec_false Shared00.fact1857) (dec_false Shared00.fact1824) (dec_false Shared00.fact1853) (dec_false Shared00.fact1827) (dec_true Shared00.fact1830) (dec_true Shared00.fact1839) (dec_false Shared00.fact1834) (dec_true Shared00.fact1849) (dec_false Shared00.fact1835) (dec_false Shared00.fact1832) (dec_false Shared00.fact1851) (dec_false fact3) (dec_false Shared00.fact1845) (dec_false Shared00.fact1841) (dec_true Shared00.fact1847) (dec_false Shared00.fact1855) (dec_false fact4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow233 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared00.fact1861, realises233⟩
-- 00000000001111000000100: open-extension(sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness241 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact5, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises241 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1063936 : Nat).testBit i.val) :=
  Core.mk_realises 1063936 (dec_false fact5) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_true fact17) (dec_true fact18) (dec_true fact19) (dec_true fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_true fact27) (dec_false fact28) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow241 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1063936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact30, realises241⟩
-- 00000000000111111001110: sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness488 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises488 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  Core.mk_realises 3799040 (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_true fact45) (dec_true fact46) (dec_true fact47) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_true fact51) (dec_true fact52) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow488 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact54, realises488⟩
-- 10000000000111111001110: product(cofinite-naturals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness489 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact1103, fact57, fact58, fact59, Shared01.fact1095, Shared01.fact1105, Shared01.fact1101, Shared01.fact1079, Shared01.fact1099, Shared01.fact1083, Shared01.fact1088, Shared01.fact1093, Shared01.fact1091, Shared01.fact1097, Shared01.fact1092, Shared01.fact1090, Shared01.fact1089, fact60, fact61, Shared01.fact1094, Shared01.fact1096, Shared01.fact1100, Shared01.fact1087⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises489 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  Core.mk_realises 3799041 (dec_true Shared01.fact1103) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false Shared01.fact1095) (dec_false Shared01.fact1105) (dec_false Shared01.fact1101) (dec_false Shared01.fact1079) (dec_false Shared01.fact1099) (dec_false Shared01.fact1083) (dec_false Shared01.fact1088) (dec_true Shared01.fact1093) (dec_true Shared01.fact1091) (dec_true Shared01.fact1097) (dec_true Shared01.fact1092) (dec_true Shared01.fact1090) (dec_true Shared01.fact1089) (dec_false fact60) (dec_false fact61) (dec_true Shared01.fact1094) (dec_true Shared01.fact1096) (dec_true Shared01.fact1100) (dec_false Shared01.fact1087)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow489 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799041 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact1104, realises489⟩
-- 00001000000111111001110: product(cofinite-naturals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness490 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨Shared03.fact247, Shared02.fact1871, Shared00.fact1127, Shared00.fact1137, Shared03.fact215, Shared03.fact257, Shared03.fact243, Shared02.fact340, Shared02.fact410, Shared02.fact349, Shared02.fact353, Shared03.fact203, Shared02.fact361, Shared00.fact1128, Shared00.fact1114, Shared00.fact1111, Shared00.fact1110, Shared00.fact1140, Shared02.fact391, Shared00.fact1116, Shared03.fact226, Shared03.fact238, Shared00.fact1108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises490 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  Core.mk_realises 3799056 (dec_false Shared03.fact247) (dec_false Shared02.fact1871) (dec_false Shared00.fact1127) (dec_false Shared00.fact1137) (dec_true Shared03.fact215) (dec_false Shared03.fact257) (dec_false Shared03.fact243) (dec_false Shared02.fact340) (dec_false Shared02.fact410) (dec_false Shared02.fact349) (dec_false Shared02.fact353) (dec_true Shared03.fact203) (dec_true Shared02.fact361) (dec_true Shared00.fact1128) (dec_true Shared00.fact1114) (dec_true Shared00.fact1111) (dec_true Shared00.fact1110) (dec_false Shared00.fact1140) (dec_false Shared02.fact391) (dec_true Shared00.fact1116) (dec_true Shared03.fact226) (dec_true Shared03.fact238) (dec_false Shared00.fact1108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow490 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799056 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared03.fact252, realises490⟩
-- 10001000000111111001110: open-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness491 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) := ⟨Shared02.fact795, Shared02.fact797, Shared02.fact790, Shared02.fact798, Shared02.fact787, Shared02.fact799, Shared02.fact794, Shared02.fact779, Shared02.fact792, Shared02.fact780, Shared02.fact782, Shared02.fact785, fact62, Shared02.fact791, Shared02.fact784, Shared02.fact783, fact63, Shared02.fact800, Shared02.fact788, Shared02.fact786, Shared02.fact789, Shared02.fact793, Shared02.fact781⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises491 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  Core.mk_realises 3799057 (dec_true Shared02.fact795) (dec_false Shared02.fact797) (dec_false Shared02.fact790) (dec_false Shared02.fact798) (dec_true Shared02.fact787) (dec_false Shared02.fact799) (dec_false Shared02.fact794) (dec_false Shared02.fact779) (dec_false Shared02.fact792) (dec_false Shared02.fact780) (dec_false Shared02.fact782) (dec_true Shared02.fact785) (dec_true fact62) (dec_true Shared02.fact791) (dec_true Shared02.fact784) (dec_true Shared02.fact783) (dec_true fact63) (dec_false Shared02.fact800) (dec_false Shared02.fact788) (dec_true Shared02.fact786) (dec_true Shared02.fact789) (dec_true Shared02.fact793) (dec_false Shared02.fact781)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow491 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℕ)), inferInstance, Shared02.fact796, realises491⟩
-- 11001000000111111001110: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness492 : (TopologyByExample.TDSpace (CofiniteTopology ℕ)) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℕ))) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ)) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (LocallyCompactSpace (CofiniteTopology ℕ)) ∧ (PrespectralSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℕ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) ∧ (Countable (CofiniteTopology ℕ)) ∧ (FirstCountableTopology (CofiniteTopology ℕ)) ∧ (SecondCountableTopology (CofiniteTopology ℕ)) ∧ (¬(BaireSpace (CofiniteTopology ℕ))) := ⟨Shared03.fact1039, Shared03.fact0, Shared02.fact478, Shared03.fact3, Shared03.fact213, Shared03.fact10, Shared03.fact11, Shared02.fact338, Shared02.fact409, Shared02.fact348, Shared02.fact347, Shared03.fact27, Shared03.fact19, Shared03.fact26, Shared03.fact23, Shared02.fact470, Shared03.fact22, Shared02.fact483, Shared02.fact390, Shared03.fact1006, Shared03.fact40, Shared03.fact39, Shared03.fact1009⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises492 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  Core.mk_realises 3799059 (dec_true Shared03.fact1039) (dec_true Shared03.fact0) (dec_false Shared02.fact478) (dec_false Shared03.fact3) (dec_true Shared03.fact213) (dec_false Shared03.fact10) (dec_false Shared03.fact11) (dec_false Shared02.fact338) (dec_false Shared02.fact409) (dec_false Shared02.fact348) (dec_false Shared02.fact347) (dec_true Shared03.fact27) (dec_true Shared03.fact19) (dec_true Shared03.fact26) (dec_true Shared03.fact23) (dec_true Shared02.fact470) (dec_true Shared03.fact22) (dec_false Shared02.fact483) (dec_false Shared02.fact390) (dec_true Shared03.fact1006) (dec_true Shared03.fact40) (dec_true Shared03.fact39) (dec_false Shared03.fact1009)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow492 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799059 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, Shared03.fact52, realises492⟩
-- 00001100000000000000001: sum(cocountable-reals, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness504 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) := ⟨fact64, fact65, fact66, fact69, fact72, fact76, fact77, fact81, fact84, fact87, fact88, fact91, fact94, fact97, fact101, fact102, fact104, fact105, fact106, fact109, fact113, fact115, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises504 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  Core.mk_realises 4194352 (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact69) (dec_true fact72) (dec_true fact76) (dec_false fact77) (dec_false fact81) (dec_false fact84) (dec_false fact87) (dec_false fact88) (dec_false fact91) (dec_false fact94) (dec_false fact97) (dec_false fact101) (dec_false fact102) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact109) (dec_false fact113) (dec_false fact115) (dec_true fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow504 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact118, realises504⟩
-- 10001100000000000000001: closed-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness505 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact120, fact123, fact124, fact125, fact127, fact129, fact131, fact133, fact135, fact137, fact139, fact141, fact143, fact145, fact147, fact149, fact151, fact152, fact154, fact156, fact158, fact160, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises505 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  Core.mk_realises 4194353 (dec_true fact120) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact127) (dec_true fact129) (dec_false fact131) (dec_false fact133) (dec_false fact135) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_false fact143) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_true fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow505 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact163, realises505⟩
-- 11001100000000000000001: sum(telophase, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness506 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact119, fact164, fact165, fact166, fact126, fact128, fact130, fact132, fact134, fact136, fact138, fact140, fact142, fact144, fact146, fact148, fact150, fact167, fact153, fact155, fact157, fact159, fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises506 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  Core.mk_realises 4194355 (dec_true fact119) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_true fact126) (dec_true fact128) (dec_false fact130) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_false fact167) (dec_false fact153) (dec_false fact155) (dec_false fact157) (dec_false fact159) (dec_true fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow506 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact162, realises506⟩
-- 00001100000010000000001: open-extension(sum(cocountable-reals, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness518 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact169, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises518 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  Core.mk_realises 4198448 (dec_false fact169) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow518 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact194, realises518⟩
-- 10001100000010000000001: open-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness519 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises519 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  Core.mk_realises 4198449 (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_true fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow519 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact218, realises519⟩
-- 00001100000000010000001: sum(spec-reals, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness583 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises583 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  Core.mk_realises 4227120 (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow583 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact243, realises583⟩
-- 10001100000000010000001: closed-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness584 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises584 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  Core.mk_realises 4227121 (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow584 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact267, realises584⟩
-- 11001100000000010000001: sum(opc-arens-fort, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness585 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises585 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  Core.mk_realises 4227123 (dec_true fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_true fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow585 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact291, realises585⟩
-- 11101100000000010000001: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness586 : (TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Countable (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (BaireSpace (TopologyByExample.CocountableTopology ℝ)) := ⟨fact82, fact70, fact74, fact68, fact71, fact75, fact67, fact80, fact83, fact86, fact85, fact90, fact93, fact96, fact100, fact234, fact103, fact99, fact92, fact108, fact112, fact114, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises586 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  Core.mk_realises 4227127 (dec_true fact82) (dec_true fact70) (dec_true fact74) (dec_false fact68) (dec_true fact71) (dec_true fact75) (dec_false fact67) (dec_false fact80) (dec_false fact83) (dec_false fact86) (dec_false fact85) (dec_false fact90) (dec_false fact93) (dec_false fact96) (dec_false fact100) (dec_true fact234) (dec_false fact103) (dec_false fact99) (dec_false fact92) (dec_false fact108) (dec_false fact112) (dec_false fact114) (dec_true fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow586 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact89, realises586⟩
-- 00001100000010010000001: open-extension(sum(spec-reals, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness600 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact292, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises600 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  Core.mk_realises 4231216 (dec_false fact292) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_true fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow600 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact317, realises600⟩
-- 10001100000010010000001: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness601 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises601 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  Core.mk_realises 4231217 (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow601 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact341, realises601⟩
-- 10001000000111111000001: open-extension(cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness662 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) := ⟨Shared03.fact718, Shared03.fact720, Shared03.fact713, Shared03.fact721, Shared03.fact710, Shared03.fact722, Shared03.fact717, Shared03.fact702, Shared03.fact715, Shared03.fact703, Shared03.fact705, Shared03.fact708, fact342, Shared03.fact714, Shared03.fact707, Shared03.fact706, fact343, Shared03.fact723, Shared03.fact711, Shared03.fact709, Shared03.fact712, Shared03.fact716, Shared03.fact704⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises662 : Core.studyRow (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  Core.mk_realises 4323345 (dec_true Shared03.fact718) (dec_false Shared03.fact720) (dec_false Shared03.fact713) (dec_false Shared03.fact721) (dec_true Shared03.fact710) (dec_false Shared03.fact722) (dec_false Shared03.fact717) (dec_false Shared03.fact702) (dec_false Shared03.fact715) (dec_false Shared03.fact703) (dec_false Shared03.fact705) (dec_true Shared03.fact708) (dec_true fact342) (dec_true Shared03.fact714) (dec_true Shared03.fact707) (dec_true Shared03.fact706) (dec_true fact343) (dec_false Shared03.fact723) (dec_false Shared03.fact711) (dec_false Shared03.fact709) (dec_false Shared03.fact712) (dec_false Shared03.fact716) (dec_true Shared03.fact704)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow662 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (CofiniteTopology ℝ)), inferInstance, Shared03.fact719, realises662⟩
-- 11001000000111111000001: cofinite-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness663 : (TopologyByExample.TDSpace (CofiniteTopology ℝ)) ∧ (T1Space (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.KCSpace (CofiniteTopology ℝ))) ∧ (¬(T2Space (CofiniteTopology ℝ))) ∧ (TopologyByExample.DSpace (CofiniteTopology ℝ)) ∧ (¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ))) ∧ (¬(AlexandrovDiscrete (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ)) ∧ (CompactSpace (CofiniteTopology ℝ)) ∧ (LocallyCompactSpace (CofiniteTopology ℝ)) ∧ (PrespectralSpace (CofiniteTopology ℝ)) ∧ (TopologyByExample.CoherentSpace (CofiniteTopology ℝ)) ∧ (TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ)) ∧ (¬(ZeroDimensionalSpace (CofiniteTopology ℝ))) ∧ (¬(Finite (CofiniteTopology ℝ))) ∧ (¬(Countable (CofiniteTopology ℝ))) ∧ (¬(FirstCountableTopology (CofiniteTopology ℝ))) ∧ (¬(SecondCountableTopology (CofiniteTopology ℝ))) ∧ (BaireSpace (CofiniteTopology ℝ)) := ⟨Shared03.fact420, Shared03.fact364, Shared03.fact523, Shared03.fact524, Shared03.fact365, Shared03.fact366, Shared03.fact367, Shared03.fact359, Shared03.fact421, Shared03.fact369, Shared03.fact368, Shared03.fact393, Shared03.fact381, Shared03.fact392, Shared03.fact391, Shared03.fact522, Shared03.fact390, Shared03.fact526, Shared03.fact407, Shared03.fact399, Shared03.fact358, Shared03.fact406, Shared03.fact521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises663 : Core.studyRow (CofiniteTopology ℝ) = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  Core.mk_realises 4323347 (dec_true Shared03.fact420) (dec_true Shared03.fact364) (dec_false Shared03.fact523) (dec_false Shared03.fact524) (dec_true Shared03.fact365) (dec_false Shared03.fact366) (dec_false Shared03.fact367) (dec_false Shared03.fact359) (dec_false Shared03.fact421) (dec_false Shared03.fact369) (dec_false Shared03.fact368) (dec_true Shared03.fact393) (dec_true Shared03.fact381) (dec_true Shared03.fact392) (dec_true Shared03.fact391) (dec_true Shared03.fact522) (dec_true Shared03.fact390) (dec_false Shared03.fact526) (dec_false Shared03.fact407) (dec_false Shared03.fact399) (dec_false Shared03.fact358) (dec_false Shared03.fact406) (dec_true Shared03.fact521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow663 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323347 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℝ), inferInstance, Shared03.fact437, realises663⟩
-- 00000000000111111000101: product(closed-ray-omega-one, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness877 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared02.fact1146, fact346, fact347, fact348, Shared02.fact1141, Shared02.fact1148, Shared02.fact1145, Shared02.fact1123, Shared02.fact1144, Shared02.fact1126, Shared02.fact1133, Shared02.fact1140, Shared02.fact1137, Shared02.fact1143, Shared02.fact1138, Shared02.fact1135, Shared02.fact1134, fact349, fact350, fact351, Shared02.fact1142, fact352, Shared02.fact1132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises877 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5371904 : Nat).testBit i.val) :=
  Core.mk_realises 5371904 (dec_false Shared02.fact1146) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false Shared02.fact1141) (dec_false Shared02.fact1148) (dec_false Shared02.fact1145) (dec_false Shared02.fact1123) (dec_false Shared02.fact1144) (dec_false Shared02.fact1126) (dec_false Shared02.fact1133) (dec_true Shared02.fact1140) (dec_true Shared02.fact1137) (dec_true Shared02.fact1143) (dec_true Shared02.fact1138) (dec_true Shared02.fact1135) (dec_true Shared02.fact1134) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true Shared02.fact1142) (dec_false fact352) (dec_true Shared02.fact1132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow877 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5371904 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared02.fact1147, realises877⟩
-- 00000000000111111001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1099 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact353, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1099 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  Core.mk_realises 7993344 (dec_false fact353) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_true fact366) (dec_true fact367) (dec_true fact368) (dec_true fact369) (dec_true fact370) (dec_true fact371) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1099 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact378, realises1099⟩
-- 10000000000111111001111: closed-extension(product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1100 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) := ⟨fact379, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1100 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  Core.mk_realises 7993345 (dec_true fact379) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_true fact392) (dec_true fact393) (dec_true fact394) (dec_true fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_true fact399) (dec_true fact400) (dec_true fact401) (dec_true fact402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993345 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact403, realises1100⟩
-- 00001000000111111001111: closed-extension(product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1101 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact404, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1101 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  Core.mk_realises 7993360 (dec_false fact404) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact416) (dec_true fact417) (dec_true fact418) (dec_true fact419) (dec_true fact420) (dec_true fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_true fact425) (dec_true fact426) (dec_true fact427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact428, realises1101⟩
-- 10001000000111111001111: closed-extension(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1102 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (CofiniteTopology ℕ))) := ⟨fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1102 : Core.studyRow (TopologyByExample.ClosedExtension (CofiniteTopology ℕ)) = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  Core.mk_realises 7993361 (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_true fact441) (dec_true fact442) (dec_true fact443) (dec_true fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_true fact449) (dec_true fact450) (dec_true fact451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (CofiniteTopology ℕ)), inferInstance, fact452, realises1102⟩
-- 11001000000110000001000: cofinite-point-countable-branch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1210 : (TopologyByExample.TDSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (T1Space (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T2Space (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (TopologyByExample.DSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (CompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (¬(LocallyCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(PrespectralSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(Finite (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (Countable (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (¬(FirstCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(SecondCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(BaireSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) := ⟨Shared00.fact531, Shared00.fact519, Shared00.fact525, Shared00.fact534, Shared00.fact520, Shared00.fact536, Shared00.fact530, Shared00.fact497, Shared00.fact527, Shared00.fact502, Shared00.fact512, Shared00.fact517, Shared00.fact515, Shared00.fact511, Shared00.fact501, Shared00.fact514, Shared00.fact526, Shared00.fact537, Shared00.fact523, Shared00.fact518, Shared00.fact496, Shared00.fact528, Shared00.fact510⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1210 : Core.studyRow (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) = (fun i ↦ (530451 : Nat).testBit i.val) :=
  Core.mk_realises 530451 (dec_true Shared00.fact531) (dec_true Shared00.fact519) (dec_false Shared00.fact525) (dec_false Shared00.fact534) (dec_true Shared00.fact520) (dec_false Shared00.fact536) (dec_false Shared00.fact530) (dec_false Shared00.fact497) (dec_false Shared00.fact527) (dec_false Shared00.fact502) (dec_false Shared00.fact512) (dec_true Shared00.fact517) (dec_true Shared00.fact515) (dec_false Shared00.fact511) (dec_false Shared00.fact501) (dec_false Shared00.fact514) (dec_false Shared00.fact526) (dec_false Shared00.fact537) (dec_false Shared00.fact523) (dec_true Shared00.fact518) (dec_false Shared00.fact496) (dec_false Shared00.fact528) (dec_false Shared00.fact510)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530451 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point), inferInstance, Shared00.fact533, realises1210⟩
-- 11001000000110000001001: cofinite-point-duplicate-countable-branch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1211 : (TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (T1Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.DSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (CompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (Countable (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(FirstCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨Shared01.fact506, Shared01.fact491, Shared01.fact499, Shared01.fact510, Shared01.fact492, Shared01.fact512, Shared01.fact505, Shared01.fact467, Shared01.fact501, Shared01.fact473, Shared01.fact478, Shared01.fact485, Shared01.fact482, Shared01.fact477, Shared01.fact472, Shared01.fact481, Shared01.fact500, Shared01.fact513, Shared01.fact496, Shared01.fact488, Shared01.fact466, Shared01.fact502, Shared01.fact475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1211 : Core.studyRow (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4724755 : Nat).testBit i.val) :=
  Core.mk_realises 4724755 (dec_true Shared01.fact506) (dec_true Shared01.fact491) (dec_false Shared01.fact499) (dec_false Shared01.fact510) (dec_true Shared01.fact492) (dec_false Shared01.fact512) (dec_false Shared01.fact505) (dec_false Shared01.fact467) (dec_false Shared01.fact501) (dec_false Shared01.fact473) (dec_false Shared01.fact478) (dec_true Shared01.fact485) (dec_true Shared01.fact482) (dec_false Shared01.fact477) (dec_false Shared01.fact472) (dec_false Shared01.fact481) (dec_false Shared01.fact500) (dec_false Shared01.fact513) (dec_false Shared01.fact496) (dec_true Shared01.fact488) (dec_false Shared01.fact466) (dec_false Shared01.fact502) (dec_true Shared01.fact475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4724755 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, Shared01.fact509, realises1211⟩
-- 00000000000110000001000: sum(product(product(almost-disjoint-noetherian-nat, right-order-rational-unit-interval), non-coherent-alexandrov), cofinite-point-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1212 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (CompactSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (Countable ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(FirstCountableTopology ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) := ⟨fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1212 : Core.studyRow ((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (530432 : Nat).testBit i.val) :=
  Core.mk_realises 530432 (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530432 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)), inferInstance, fact476, realises1212⟩
-- 00000000000110000001001: sum(sum(closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)), cofinite-point-duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (CompactSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (Countable (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) := ⟨fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1213 : Core.studyRow (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) = (fun i ↦ (4724736 : Nat).testBit i.val) :=
  Core.mk_realises 4724736 (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true fact488) (dec_true fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact496) (dec_false fact497) (dec_false fact498) (dec_true fact499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4724736 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))), inferInstance, fact500, realises1213⟩
-- 00001000000110000000000: sum(sum(telophase, product(cofinite-naturals, spec-reals)), cofinite-point-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1214 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (CompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) := ⟨fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1214 : Core.studyRow (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (6160 : Nat).testBit i.val) :=
  Core.mk_realises 6160 (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_true fact512) (dec_true fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6160 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)), inferInstance, fact524, realises1214⟩
-- 00001000000110000000001: sum(sum(telophase, product(cofinite-reals, spec-reals)), cofinite-point-duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1215 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (CompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Finite (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Countable (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (BaireSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) := ⟨fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1215 : Core.studyRow (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) = (fun i ↦ (4200464 : Nat).testBit i.val) :=
  Core.mk_realises 4200464 (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_true fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_true fact536) (dec_true fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_true fact547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200464 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))), inferInstance, fact548, realises1215⟩
-- 00001000000110000001000: sum(cofinite-point-countable-branch-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1216 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1216 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (530448 : Nat).testBit i.val) :=
  Core.mk_realises 530448 (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_true fact560) (dec_true fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_true fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact572, realises1216⟩
-- 00001000000110000001001: sum(cofinite-point-duplicate-countable-branch-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1217 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1217 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4724752 : Nat).testBit i.val) :=
  Core.mk_realises 4724752 (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_true fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_true fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_true fact592) (dec_false fact593) (dec_false fact594) (dec_true fact595)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4724752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact596, realises1217⟩
-- 10000000000110000000000: sum(sum(telophase, product(cofinite-reals, nat-upper-alexandrov)), cofinite-point-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1218 : (TopologyByExample.TDSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (CompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) := ⟨fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1218 : Core.studyRow (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (6145 : Nat).testBit i.val) :=
  Core.mk_realises 6145 (dec_true fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact608) (dec_true fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6145 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)), inferInstance, fact620, realises1218⟩
-- 10000000000110000000001: sum(closed-extension(sum(telophase, product(cofinite-reals, nat-upper-alexandrov))), cofinite-point-duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1219 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) := ⟨fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1219 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) = (fun i ↦ (4200449 : Nat).testBit i.val) :=
  Core.mk_realises 4200449 (dec_true fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_true fact632) (dec_true fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_true fact643)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1219 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200449 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))), inferInstance, fact644, realises1219⟩
-- 10000000000110000001000: sum(cofinite-point-countable-branch-space, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1220 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1220 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (530433 : Nat).testBit i.val) :=
  Core.mk_realises 530433 (dec_true fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_true fact656) (dec_true fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530433 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact668, realises1220⟩
-- 10000000000110000001001: sum(cofinite-point-duplicate-countable-branch-space, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1221 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1221 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4724737 : Nat).testBit i.val) :=
  Core.mk_realises 4724737 (dec_true fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_true fact680) (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4724737 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact692, realises1221⟩
-- 10001000000110000000000: sum(open-extension(product(telophase, almost-disjoint-noetherian-nat)), cofinite-point-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1222 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) := ⟨fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1222 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (6161 : Nat).testBit i.val) :=
  Core.mk_realises 6161 (dec_true fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_true fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_true fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6161 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)), inferInstance, fact716, realises1222⟩
-- 10001000000110000000001: sum(closed-extension(product(telophase, almost-disjoint-noetherian-nat)), cofinite-point-duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1223 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) := ⟨fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1223 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) = (fun i ↦ (4200465 : Nat).testBit i.val) :=
  Core.mk_realises 4200465 (dec_true fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_true fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_true fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact739)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200465 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))), inferInstance, fact740, realises1223⟩
-- 11001000000010000001001: sum(cofinite-point-duplicate-countable-branch-space, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1226 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1226 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4722707 : Nat).testBit i.val) :=
  Core.mk_realises 4722707 (dec_true fact741) (dec_true fact742) (dec_false fact743) (dec_false fact744) (dec_true fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722707 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact764, realises1226⟩
-- 11001000000111100001111: alexandroff-duplicate(cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1233 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (CompactSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (PrespectralSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) := ⟨Shared01.fact38, Shared01.fact1, Shared01.fact33, Shared01.fact3, Shared01.fact7, Shared01.fact40, Shared01.fact10, Shared01.fact6, Shared01.fact36, Shared01.fact12, Shared01.fact11, Shared01.fact25, Shared01.fact19, Shared01.fact34, Shared01.fact22, Shared01.fact17, Shared01.fact35, Shared01.fact41, Shared01.fact30, Shared01.fact27, Shared01.fact31, Shared01.fact37, Shared01.fact13⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1233 : Core.studyRow (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) = (fun i ↦ (7895059 : Nat).testBit i.val) :=
  Core.mk_realises 7895059 (dec_true Shared01.fact38) (dec_true Shared01.fact1) (dec_false Shared01.fact33) (dec_false Shared01.fact3) (dec_true Shared01.fact7) (dec_false Shared01.fact40) (dec_false Shared01.fact10) (dec_false Shared01.fact6) (dec_false Shared01.fact36) (dec_false Shared01.fact12) (dec_false Shared01.fact11) (dec_true Shared01.fact25) (dec_true Shared01.fact19) (dec_true Shared01.fact34) (dec_true Shared01.fact22) (dec_false Shared01.fact17) (dec_false Shared01.fact35) (dec_false Shared01.fact41) (dec_false Shared01.fact30) (dec_true Shared01.fact27) (dec_true Shared01.fact31) (dec_true Shared01.fact37) (dec_true Shared01.fact13)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1233 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895059 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)), inferInstance, Shared01.fact29, realises1233⟩
-- 11001000000100000001110: coded-cylinder-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1261 : (TopologyByExample.TDSpace TopologyByExample.CodedCylinderSpace.Point) ∧ (T1Space TopologyByExample.CodedCylinderSpace.Point) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(T2Space TopologyByExample.CodedCylinderSpace.Point)) ∧ (TopologyByExample.DSpace TopologyByExample.CodedCylinderSpace.Point) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(AlexandrovDiscrete TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.CodedCylinderSpace.Point) ∧ (¬(CompactSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(LocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(PrespectralSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(Finite TopologyByExample.CodedCylinderSpace.Point)) ∧ (Countable TopologyByExample.CodedCylinderSpace.Point) ∧ (FirstCountableTopology TopologyByExample.CodedCylinderSpace.Point) ∧ (SecondCountableTopology TopologyByExample.CodedCylinderSpace.Point) ∧ (¬(BaireSpace TopologyByExample.CodedCylinderSpace.Point)) := ⟨Shared02.fact461, Shared03.fact571, Shared02.fact457, Shared02.fact463, Shared03.fact572, Shared02.fact464, Shared03.fact589, Shared02.fact436, Shared02.fact459, Shared02.fact439, Shared02.fact438, Shared03.fact570, Shared02.fact452, Shared03.fact558, Shared03.fact562, Shared03.fact573, Shared02.fact458, Shared02.fact465, Shared02.fact454, Shared03.fact580, Shared03.fact569, Shared03.fact568, Shared02.fact446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1261 : Core.studyRow (TopologyByExample.CodedCylinderSpace.Point) = (fun i ↦ (3672083 : Nat).testBit i.val) :=
  Core.mk_realises 3672083 (dec_true Shared02.fact461) (dec_true Shared03.fact571) (dec_false Shared02.fact457) (dec_false Shared02.fact463) (dec_true Shared03.fact572) (dec_false Shared02.fact464) (dec_false Shared03.fact589) (dec_false Shared02.fact436) (dec_false Shared02.fact459) (dec_false Shared02.fact439) (dec_false Shared02.fact438) (dec_true Shared03.fact570) (dec_false Shared02.fact452) (dec_false Shared03.fact558) (dec_false Shared03.fact562) (dec_false Shared03.fact573) (dec_false Shared02.fact458) (dec_false Shared02.fact465) (dec_false Shared02.fact454) (dec_true Shared03.fact580) (dec_true Shared03.fact569) (dec_true Shared03.fact568) (dec_false Shared02.fact446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3672083 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CodedCylinderSpace.Point), inferInstance, Shared03.fact586, realises1261⟩
-- 10001000000110000001110: open-extension(coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1262 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨Shared00.fact907, Shared00.fact910, Shared00.fact901, Shared00.fact911, Shared00.fact899, Shared00.fact913, Shared00.fact905, fact765, fact766, fact767, fact768, Shared00.fact898, Shared00.fact897, Shared00.fact902, fact769, Shared00.fact896, fact770, fact772, fact773, fact774, Shared00.fact900, Shared00.fact903, Shared00.fact889⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1262 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3676177 : Nat).testBit i.val) :=
  Core.mk_realises 3676177 (dec_true Shared00.fact907) (dec_false Shared00.fact910) (dec_false Shared00.fact901) (dec_false Shared00.fact911) (dec_true Shared00.fact899) (dec_false Shared00.fact913) (dec_false Shared00.fact905) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true Shared00.fact898) (dec_true Shared00.fact897) (dec_false Shared00.fact902) (dec_false fact769) (dec_false Shared00.fact896) (dec_false fact770) (dec_false fact772) (dec_false fact773) (dec_true fact774) (dec_true Shared00.fact900) (dec_true Shared00.fact903) (dec_false Shared00.fact889)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3676177 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, Shared00.fact909, realises1262⟩
-- 11001000000110000001110: cofinite-point-coded-cylinder-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1263 : (TopologyByExample.TDSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (T1Space (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T2Space (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (TopologyByExample.DSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (CompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(LocallyCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(PrespectralSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(Finite (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (Countable (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (FirstCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (SecondCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(BaireSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) := ⟨fact775, Shared03.fact583, Shared03.fact596, Shared03.fact601, fact776, Shared03.fact604, Shared03.fact590, fact777, fact778, fact779, fact780, Shared03.fact578, Shared03.fact576, Shared03.fact559, Shared03.fact563, Shared03.fact574, fact781, fact783, fact784, Shared03.fact581, Shared03.fact593, fact785, fact786⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1263 : Core.studyRow (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) = (fun i ↦ (3676179 : Nat).testBit i.val) :=
  Core.mk_realises 3676179 (dec_true fact775) (dec_true Shared03.fact583) (dec_false Shared03.fact596) (dec_false Shared03.fact601) (dec_true fact776) (dec_false Shared03.fact604) (dec_false Shared03.fact590) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true Shared03.fact578) (dec_true Shared03.fact576) (dec_false Shared03.fact559) (dec_false Shared03.fact563) (dec_false Shared03.fact574) (dec_false fact781) (dec_false fact783) (dec_false fact784) (dec_true Shared03.fact581) (dec_true Shared03.fact593) (dec_true fact785) (dec_false fact786)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3676179 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point), inferInstance, Shared03.fact587, realises1263⟩
-- 11001000000100000000100: sum(coded-cylinder-space, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1264 : (TopologyByExample.TDSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (T1Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(BaireSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) := ⟨fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1264 : Core.studyRow ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (1050643 : Nat).testBit i.val) :=
  Core.mk_realises 1050643 (dec_true fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_true fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_true fact807) (dec_false fact808) (dec_false fact809)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050643 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact810, realises1264⟩
-- 10001000000110000000100: open-extension(sum(coded-cylinder-space, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1265 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))))) := ⟨fact811, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1265 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) = (fun i ↦ (1054737 : Nat).testBit i.val) :=
  Core.mk_realises 1054737 (dec_true fact811) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_true fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))), inferInstance, fact835, realises1265⟩
-- 10001000000100000001111: closed-extension(coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1266 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) := ⟨fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1266 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (7866385 : Nat).testBit i.val) :=
  Core.mk_realises 7866385 (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855) (dec_true fact856) (dec_true fact857) (dec_true fact858)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7866385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact859, realises1266⟩
-- 10001000000100000000101: sum(closed-extension(coded-cylinder-space), discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1268 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1268 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5244945 : Nat).testBit i.val) :=
  Core.mk_realises 5244945 (dec_true fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_false fact881) (dec_true fact882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1268 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244945 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact883, realises1268⟩
-- 00000000000110000001110: sum(product(product(cofinite-naturals, right-order-rational-unit-interval), non-coherent-alexandrov), cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1275 : (¬(TopologyByExample.TDSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1275 : Core.studyRow ((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3676160 : Nat).testBit i.val) :=
  Core.mk_realises 3676160 (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_true fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_true fact903) (dec_true fact904) (dec_true fact905) (dec_false fact906)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3676160 : Nat).testBit i.val) :=
  ⟨((((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact907, realises1275⟩
-- 00001000000100000000100: sum(sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott)), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1277 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(SecondCountableTopology ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(BaireSpace ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1277 : Core.studyRow ((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (1050640 : Nat).testBit i.val) :=
  Core.mk_realises 1050640 (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_true fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_true fact928) (dec_false fact929) (dec_false fact930)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1277 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050640 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact931, realises1277⟩
-- 00001000000100000000101: sum(sum(closed-extension(coded-cylinder-space), discrete-reals), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1278 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1278 : Core.studyRow (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5244944 : Nat).testBit i.val) :=
  Core.mk_realises 5244944 (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_true fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_true fact952) (dec_false fact953) (dec_true fact954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1278 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244944 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact955, realises1278⟩
-- 00001000000100000000110: sum(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1279 : (¬(TopologyByExample.TDSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1279 : Core.studyRow (((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3147792 : Nat).testBit i.val) :=
  Core.mk_realises 3147792 (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_true fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976) (dec_true fact977) (dec_false fact978)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147792 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact979, realises1279⟩
-- 00001000000100000001110: sum(coded-cylinder-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1281 : Core.studyRow ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3672080 : Nat).testBit i.val) :=
  Core.mk_realises 3672080 (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_true fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_true fact999) (dec_true fact1000) (dec_true fact1001) (dec_false fact1002)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3672080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1003, realises1281⟩
-- 00001000000100000001111: sum(closed-extension(coded-cylinder-space), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1282 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1282 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7866384 : Nat).testBit i.val) :=
  Core.mk_realises 7866384 (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_true fact1023) (dec_true fact1024) (dec_true fact1025) (dec_true fact1026)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7866384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1027, realises1282⟩
-- 00001000000110000000100: sum(open-extension(sum(coded-cylinder-space, discrete-reals)), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1283 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1283 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (1054736 : Nat).testBit i.val) :=
  Core.mk_realises 1054736 (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_true fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048) (dec_false fact1049) (dec_false fact1050)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1051, realises1283⟩
-- 00001000000110000000110: sum(sum(telophase, product(cofinite-naturals, nat-top-scott)), cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1285 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1285 : Core.studyRow (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3151888 : Nat).testBit i.val) :=
  Core.mk_realises 3151888 (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_true fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_true fact1072) (dec_true fact1073) (dec_false fact1074)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1285 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151888 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1075, realises1285⟩
-- 00001000000110000001110: sum(open-extension(coded-cylinder-space), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1287 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1287 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3676176 : Nat).testBit i.val) :=
  Core.mk_realises 3676176 (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_true fact1095) (dec_true fact1096) (dec_true fact1097) (dec_false fact1098)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3676176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1099, realises1287⟩
-- 10000000000100000000100: sum(sum(long-ray, product(telophase, nat-upper-alexandrov)), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1289 : (TopologyByExample.TDSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(SecondCountableTopology (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(BaireSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1289 : Core.studyRow (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (1050625 : Nat).testBit i.val) :=
  Core.mk_realises 1050625 (dec_true fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_false fact1122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050625 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1123, realises1289⟩
-- 10000000000100000000101: sum(sum(closed-extension(coded-cylinder-space), discrete-reals), closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1290 : (TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1290 : Core.studyRow (((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5244929 : Nat).testBit i.val) :=
  Core.mk_realises 5244929 (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_true fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_true fact1146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5244929 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1147, realises1290⟩
-- 10000000000100000000110: sum(product(line-two-origins, nat-upper-alexandrov), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1291 : (TopologyByExample.TDSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1291 : Core.studyRow (((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3147777 : Nat).testBit i.val) :=
  Core.mk_realises 3147777 (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_true fact1168) (dec_true fact1169) (dec_false fact1170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147777 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1171, realises1291⟩
-- 10000000000100000001110: sum(coded-cylinder-space, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1293 : (TopologyByExample.TDSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1293 : Core.studyRow ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3672065 : Nat).testBit i.val) :=
  Core.mk_realises 3672065 (dec_true fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_true fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191) (dec_true fact1192) (dec_true fact1193) (dec_false fact1194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1293 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3672065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1195, realises1293⟩
-- 10000000000100000001111: sum(closed-extension(coded-cylinder-space), nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1294 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1294 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7866369 : Nat).testBit i.val) :=
  Core.mk_realises 7866369 (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215) (dec_true fact1216) (dec_true fact1217) (dec_true fact1218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7866369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1219, realises1294⟩
-- 10000000000110000000100: sum(sum(either-or, product(telophase, nat-upper-alexandrov)), cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1295 : (TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1295 : Core.studyRow (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (1054721 : Nat).testBit i.val) :=
  Core.mk_realises 1054721 (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240) (dec_false fact1241) (dec_false fact1242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1295 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054721 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1243, realises1295⟩
-- 10000000000110000000110: sum(product(telophase, nat-upper-alexandrov), cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1297 : (TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1297 : Core.studyRow (((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3151873 : Nat).testBit i.val) :=
  Core.mk_realises 3151873 (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_true fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_true fact1265) (dec_false fact1266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1297 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151873 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1267, realises1297⟩
-- 10000000000110000001110: sum(open-extension(coded-cylinder-space), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1299 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1299 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3676161 : Nat).testBit i.val) :=
  Core.mk_realises 3676161 (dec_true fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_true fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_true fact1288) (dec_true fact1289) (dec_false fact1290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1299 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3676161 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1291, realises1299⟩
-- 10001000000100000000100: sum(sum(coded-cylinder-space, discrete-reals), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1301 : (TopologyByExample.TDSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T1Space (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(CompactSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(BaireSpace (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) := ⟨fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1301 : Core.studyRow (((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (1050641 : Nat).testBit i.val) :=
  Core.mk_realises 1050641 (dec_true fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_true fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312) (dec_false fact1313) (dec_false fact1314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1301 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050641 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CodedCylinderSpace.Point) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1315, realises1301⟩
-- 10001000000100000000110: sum(sum(plane, product(cofinite-naturals, non-coherent-alexandrov)), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1302 : (TopologyByExample.TDSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1302 : Core.studyRow (((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3147793 : Nat).testBit i.val) :=
  Core.mk_realises 3147793 (dec_true fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_true fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_true fact1336) (dec_true fact1337) (dec_false fact1338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1302 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147793 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1339, realises1302⟩
-- 10001000000100000000111: sum(closed-extension(coded-cylinder-space), plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1303 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ))) := ⟨fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1303 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)) = (fun i ↦ (7342097 : Nat).testBit i.val) :=
  Core.mk_realises 7342097 (dec_true fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_true fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_true fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_true fact1361) (dec_true fact1362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1303 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342097 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (ℝ × ℝ)), inferInstance, fact1363, realises1303⟩
-- 11001000000010000001110: sum(cofinite-point-coded-cylinder-space, sum(alexandroff-duplicate(cofinite-naturals), cofinite-point(metric-fan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1307 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) ∧ (Countable ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))))) := ⟨fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1307 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) = (fun i ↦ (3674131 : Nat).testBit i.val) :=
  Core.mk_realises 3674131 (dec_true fact1364) (dec_true fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_true fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1383) (dec_true fact1384) (dec_true fact1385) (dec_false fact1386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674131 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))), inferInstance, fact1387, realises1307⟩
-- 11001000000100000000110: sum(coded-cylinder-space, plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1308 : (TopologyByExample.TDSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (T1Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(T2Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(Finite ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(Countable ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (SecondCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ))) ∧ (¬(BaireSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)))) := ⟨fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1308 : Core.studyRow ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)) = (fun i ↦ (3147795 : Nat).testBit i.val) :=
  Core.mk_realises 3147795 (dec_true fact1388) (dec_true fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_true fact1409) (dec_false fact1410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3147795 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CodedCylinderSpace.Point) ⊕ (ℝ × ℝ)), inferInstance, fact1411, realises1308⟩
-- 11001000000110000000100: sum(sum(helly-space, product(cofinite-naturals, cantor-two-origins)), cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1310 : (TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (T1Space (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1310 : Core.studyRow (((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (1054739 : Nat).testBit i.val) :=
  Core.mk_realises 1054739 (dec_true fact1412) (dec_true fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_true fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_false fact1433) (dec_false fact1434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054739 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1435, realises1310⟩
-- 11001000000110000000110: sum(cofinite-point-coded-cylinder-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1312 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) := ⟨fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1312 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)) = (fun i ↦ (3151891 : Nat).testBit i.val) :=
  Core.mk_realises 3151891 (dec_true fact1436) (dec_true fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_true fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_true fact1456) (dec_true fact1457) (dec_false fact1458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151891 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)), inferInstance, fact1459, realises1312⟩
-- 11001000000101000001110: cofinite-left-ray-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1316 : (TopologyByExample.TDSpace TopologyByExample.CofiniteLeftRayRat) ∧ (T1Space TopologyByExample.CofiniteLeftRayRat) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(T2Space TopologyByExample.CofiniteLeftRayRat)) ∧ (TopologyByExample.DSpace TopologyByExample.CofiniteLeftRayRat) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(AlexandrovDiscrete TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CofiniteLeftRayRat)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.CofiniteLeftRayRat) ∧ (¬(CompactSpace TopologyByExample.CofiniteLeftRayRat)) ∧ (LocallyCompactSpace TopologyByExample.CofiniteLeftRayRat) ∧ (¬(PrespectralSpace TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(Finite TopologyByExample.CofiniteLeftRayRat)) ∧ (Countable TopologyByExample.CofiniteLeftRayRat) ∧ (FirstCountableTopology TopologyByExample.CofiniteLeftRayRat) ∧ (SecondCountableTopology TopologyByExample.CofiniteLeftRayRat) ∧ (¬(BaireSpace TopologyByExample.CofiniteLeftRayRat)) := ⟨fact1460, Shared03.fact497, Shared02.fact610, Shared02.fact620, Shared03.fact498, Shared03.fact513, Shared03.fact514, fact1462, fact1463, fact1461, fact1464, Shared03.fact496, Shared02.fact602, Shared03.fact495, Shared03.fact499, Shared03.fact500, fact1465, Shared03.fact509, fact1466, Shared03.fact494, Shared03.fact507, Shared03.fact506, fact1474⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1316 : Core.studyRow (TopologyByExample.CofiniteLeftRayRat) = (fun i ↦ (3680275 : Nat).testBit i.val) :=
  Core.mk_realises 3680275 (dec_true fact1460) (dec_true Shared03.fact497) (dec_false Shared02.fact610) (dec_false Shared02.fact620) (dec_true Shared03.fact498) (dec_false Shared03.fact513) (dec_false Shared03.fact514) (dec_false fact1462) (dec_false fact1463) (dec_false fact1461) (dec_false fact1464) (dec_true Shared03.fact496) (dec_false Shared02.fact602) (dec_true Shared03.fact495) (dec_false Shared03.fact499) (dec_false Shared03.fact500) (dec_false fact1465) (dec_false Shared03.fact509) (dec_false fact1466) (dec_true Shared03.fact494) (dec_true Shared03.fact507) (dec_true Shared03.fact506) (dec_false fact1474)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1316 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680275 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofiniteLeftRayRat), inferInstance, Shared03.fact516, realises1316⟩
-- 11001000000111000001110: cofinite-point-cofinite-left-ray-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1317 : (TopologyByExample.TDSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ∧ (T1Space (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(T2Space (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (TopologyByExample.DSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ∧ (CompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ∧ (LocallyCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(PrespectralSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(Finite (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (Countable (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ∧ (FirstCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ∧ (SecondCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) ∧ (¬(BaireSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) := ⟨fact1475, Shared03.fact518, Shared03.fact511, Shared03.fact519, fact1476, Shared03.fact520, Shared03.fact515, fact1479, fact1481, fact1482, fact1483, Shared03.fact504, Shared03.fact502, Shared03.fact512, Shared03.fact503, Shared03.fact501, fact1484, fact1485, fact1477, Shared03.fact505, Shared03.fact508, fact1480, fact1486⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1317 : Core.studyRow (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) = (fun i ↦ (3684371 : Nat).testBit i.val) :=
  Core.mk_realises 3684371 (dec_true fact1475) (dec_true Shared03.fact518) (dec_false Shared03.fact511) (dec_false Shared03.fact519) (dec_true fact1476) (dec_false Shared03.fact520) (dec_false Shared03.fact515) (dec_false fact1479) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_true Shared03.fact504) (dec_true Shared03.fact502) (dec_true Shared03.fact512) (dec_false Shared03.fact503) (dec_false Shared03.fact501) (dec_false fact1484) (dec_false fact1485) (dec_false fact1477) (dec_true Shared03.fact505) (dec_true Shared03.fact508) (dec_true fact1480) (dec_false fact1486)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1317 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684371 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat), inferInstance, Shared03.fact517, realises1317⟩
-- 11001000000010010001001: cofinite-point-ultrafilter-cofinite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1318 : (TopologyByExample.TDSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite)) ∧ (T1Space (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (¬(T2Space (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (TopologyByExample.DSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (CompactSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite)) ∧ (¬(LocallyCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (¬(PrespectralSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (¬(Finite (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (Countable (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite)) ∧ (¬(FirstCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (¬(SecondCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite))) ∧ (BaireSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite)) := ⟨fact1488, fact1487, fact1489, fact1490, fact1491, fact1492, fact1493, fact1495, fact1496, fact1498, fact1500, fact1501, fact1502, fact1499, fact1497, fact1503, fact1504, fact1507, fact1508, fact1509, fact1494, fact1510, fact1511⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1318 : Core.studyRow (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite) = (fun i ↦ (4755475 : Nat).testBit i.val) :=
  Core.mk_realises 4755475 (dec_true fact1488) (dec_true fact1487) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1495) (dec_false fact1496) (dec_false fact1498) (dec_false fact1500) (dec_false fact1501) (dec_true fact1502) (dec_false fact1499) (dec_false fact1497) (dec_true fact1503) (dec_false fact1504) (dec_false fact1507) (dec_false fact1508) (dec_true fact1509) (dec_false fact1494) (dec_false fact1510) (dec_true fact1511)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1318 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755475 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite), inferInstance, fact1505, realises1318⟩
-- 10001000000101000001110: sum(cofinite-left-ray-rationals, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1328 : (TopologyByExample.TDSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (¬(T1Space ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(T2Space ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (¬(CompactSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (LocallyCompactSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(Finite ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (Countable ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (FirstCountableTopology ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) := ⟨fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1328 : Core.studyRow ((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) = (fun i ↦ (3680273 : Nat).testBit i.val) :=
  Core.mk_realises 3680273 (dec_true fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_true fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_true fact1523) (dec_false fact1524) (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_false fact1534)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1328 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680273 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)), inferInstance, fact1535, realises1328⟩
-- 00001000000101000001110: sum(cofinite-left-ray-rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1329 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1329 : Core.studyRow ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3680272 : Nat).testBit i.val) :=
  Core.mk_realises 3680272 (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_false fact1548) (dec_true fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557) (dec_false fact1558)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1559, realises1329⟩
-- 11001000000101000001000: sum(cofinite-left-ray-rationals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1330 : (TopologyByExample.TDSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1330 : Core.studyRow ((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (534547 : Nat).testBit i.val) :=
  Core.mk_realises 534547 (dec_true fact1560) (dec_true fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_false fact1572) (dec_true fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1330 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (534547 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1583, realises1330⟩
-- 10001000000101000001000: sum(sum(cofinite-left-ray-rationals, almost-disjoint-noetherian-nat), sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1331 : (TopologyByExample.TDSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop))) ∧ (¬(T1Space (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(T2Space (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop))) ∧ (¬(CompactSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (LocallyCompactSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop))) ∧ (¬(PrespectralSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(Finite (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (Countable (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop))) ∧ (¬(FirstCountableTopology (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(BaireSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) := ⟨fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1331 : Core.studyRow (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) = (fun i ↦ (534545 : Nat).testBit i.val) :=
  Core.mk_realises 534545 (dec_true fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_false fact1596) (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_true fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1331 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (534545 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)), inferInstance, fact1607, realises1331⟩
-- 00001000000101000001000: sum(sum(cofinite-left-ray-rationals, almost-disjoint-noetherian-nat), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1332 : (¬(TopologyByExample.TDSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1332 : Core.studyRow (((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (534544 : Nat).testBit i.val) :=
  Core.mk_realises 534544 (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_true fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_false fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1332 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (534544 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1631, realises1332⟩
-- 10001000000111000001110: sum(cofinite-point-cofinite-left-ray-rationals, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1333 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (¬(T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) ∧ (Countable ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)))) := ⟨fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1333 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) = (fun i ↦ (3684369 : Nat).testBit i.val) :=
  Core.mk_realises 3684369 (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_true fact1643) (dec_true fact1644) (dec_true fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_true fact1651) (dec_true fact1652) (dec_true fact1653) (dec_false fact1654)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1333 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)), inferInstance, fact1655, realises1333⟩
-- 00001000000111000001110: sum(cofinite-point-cofinite-left-ray-rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1334 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1334 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3684368 : Nat).testBit i.val) :=
  Core.mk_realises 3684368 (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_true fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_true fact1667) (dec_true fact1668) (dec_true fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677) (dec_false fact1678)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1334 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1679, realises1334⟩
-- 11001000000111000001000: sum(cofinite-point-cofinite-left-ray-rationals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1335 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1335 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (538643 : Nat).testBit i.val) :=
  Core.mk_realises 538643 (dec_true fact1680) (dec_true fact1681) (dec_false fact1682) (dec_false fact1683) (dec_true fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_true fact1691) (dec_true fact1692) (dec_true fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_true fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1335 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538643 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact1703, realises1335⟩
-- 10001000000111000001000: sum(sum(cofinite-point-cofinite-left-ray-rationals, almost-disjoint-noetherian-nat), sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1336 : (TopologyByExample.TDSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop))) ∧ (¬(T1Space (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(T2Space (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop))) ∧ (CompactSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop))) ∧ (LocallyCompactSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop))) ∧ (¬(PrespectralSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(Finite (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (Countable (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop))) ∧ (¬(FirstCountableTopology (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) ∧ (¬(BaireSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)))) := ⟨fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1336 : Core.studyRow (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) = (fun i ↦ (538641 : Nat).testBit i.val) :=
  Core.mk_realises 538641 (dec_true fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_true fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_true fact1715) (dec_true fact1716) (dec_true fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_true fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1336 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538641 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)), inferInstance, fact1727, realises1336⟩
-- 00001000000111000001000: sum(sum(cofinite-point-cofinite-left-ray-rationals, almost-disjoint-noetherian-nat), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1337 : (¬(TopologyByExample.TDSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1337 : Core.studyRow (((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (538640 : Nat).testBit i.val) :=
  Core.mk_realises 538640 (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_true fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_true fact1739) (dec_true fact1740) (dec_true fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_true fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1337 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538640 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1751, realises1337⟩
-- 10000000000101000001000: sum(sum(sum(cofinite-left-ray-rationals, almost-disjoint-noetherian-nat), sierpinski-space), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1411 : (TopologyByExample.TDSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1411 : Core.studyRow ((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (534529 : Nat).testBit i.val) :=
  Core.mk_realises 534529 (dec_true fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_true fact1763) (dec_false fact1764) (dec_true fact1765) (dec_false fact1766) (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_true fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1411 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (534529 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.CofiniteLeftRayRat) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1775, realises1411⟩
-- 10000000000101000001110: sum(sum(cofinite-left-ray-rationals, sierpinski-space), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1413 : (TopologyByExample.TDSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1413 : Core.studyRow (((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3680257 : Nat).testBit i.val) :=
  Core.mk_realises 3680257 (dec_true fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_true fact1787) (dec_false fact1788) (dec_true fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_true fact1795) (dec_true fact1796) (dec_true fact1797) (dec_false fact1798)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1413 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680257 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.CofiniteLeftRayRat) ⊕ (Prop)) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1799, realises1413⟩
-- 10000000000111000001000: sum(sum(poset-two-zeros, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)), cofinite-point-cofinite-left-ray-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1415 : (TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) := ⟨fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1415 : Core.studyRow (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) = (fun i ↦ (538625 : Nat).testBit i.val) :=
  Core.mk_realises 538625 (dec_true fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_true fact1811) (dec_true fact1812) (dec_true fact1813) (dec_false fact1814) (dec_false fact1815) (dec_false fact1816) (dec_false fact1817) (dec_false fact1818) (dec_true fact1819) (dec_false fact1820) (dec_false fact1821) (dec_false fact1822)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1415 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538625 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)), inferInstance, fact1823, realises1415⟩
-- 10000000000111000001110: sum(product(two-limit-sequence, nat-upper-alexandrov), cofinite-point-cofinite-left-ray-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1417 : (TopologyByExample.TDSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(T1Space (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(T2Space (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (CompactSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (LocallyCompactSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(PrespectralSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(Finite (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (Countable (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (FirstCountableTopology (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (SecondCountableTopology (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(BaireSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) := ⟨fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1417 : Core.studyRow (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) = (fun i ↦ (3684353 : Nat).testBit i.val) :=
  Core.mk_realises 3684353 (dec_true fact1824) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_false fact1828) (dec_false fact1829) (dec_false fact1830) (dec_false fact1831) (dec_false fact1832) (dec_false fact1833) (dec_false fact1834) (dec_true fact1835) (dec_true fact1836) (dec_true fact1837) (dec_false fact1838) (dec_false fact1839) (dec_false fact1840) (dec_false fact1841) (dec_false fact1842) (dec_true fact1843) (dec_true fact1844) (dec_true fact1845) (dec_false fact1846)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1417 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684353 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)), inferInstance, fact1847, realises1417⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
