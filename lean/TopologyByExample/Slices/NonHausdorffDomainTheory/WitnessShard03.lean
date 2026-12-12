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
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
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
import TopologyByExample.Spaces.OrdinalSupportHomeo
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactTests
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
private noncomputable abbrev sp0 := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp1 := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp4 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private noncomputable abbrev sp8 := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp10 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp13 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp15 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp16 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp18 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp19 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp20 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp21 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp22 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp23 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp25 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp26 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp28 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp29 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp32 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp35 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp37 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp38 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp39 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp40 := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp41 := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp42 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp43 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)
private noncomputable abbrev sp44 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp45 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp46 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp47 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp48 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp49 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp50 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp51 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp52 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp53 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp54 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp55 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp56 := (TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp57 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp58 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)
private noncomputable abbrev sp59 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp60 := TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point
private noncomputable abbrev sp61 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp62 := (TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp63 := (TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp64 := (TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp65 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp67 := TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp68 := (TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp69 := (TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp70 := OnePoint (TopologyByExample.ErdosSpace)
private theorem fact0 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
private theorem fact1 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4 : TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : TopologyByExample.TDSpace (sp41) :=
  propLogic63 _ _ _ fact4 Shared00.fact773 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(T1Space (sp41)) :=
  propLogic62 _ _ _ Shared00.fact776 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic62 _ _ _ Shared00.fact761 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(T2Space (sp41)) :=
  propLogic62 _ _ _ Shared00.fact778 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic62 _ _ _ Shared00.fact755 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic62 _ _ _ Shared00.fact779 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic62 _ _ _ Shared00.fact770 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
private theorem fact14 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic81 _ _ _ fact12 fact15 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact17 : ¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space) :=
  propLogic14 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic82 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space) :=
  propLogic38 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact20 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic82 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic38 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact22 : ¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic82 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic82 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic24 _ _ _ fact2 fact25 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic24 _ _ _ fact26 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact29 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic63 _ _ _ fact28 Shared00.fact752 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : CompactSpace (sp41) :=
  propLogic63 _ _ _ fact12 Shared00.fact749 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : LocallyCompactSpace (sp41) :=
  propLogic63 _ _ _ fact27 Shared00.fact762 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact33 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
private theorem fact35 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic125 _ _ _ _ fact33 fact2 fact34 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : PrespectralSpace TopologyByExample.FortTwoToC.Space :=
  propLogic33 _ _ _ fact35 fact27 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : PrespectralSpace (sp41) :=
  propLogic63 _ _ _ fact36 Shared00.fact751 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic62 _ _ _ Shared00.fact748 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic41 _ _ _ fact39 fact15 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic82 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic62 _ _ _ Shared00.fact780 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : ¬(Finite (sp41)) :=
  propLogic82 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact44 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact46 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic126 _ _ _ _ fact12 fact2 fact13 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic96 _ _ _ _ fact2 fact45 fact46 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact48 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact49 : ¬(Countable (sp41)) :=
  propLogic82 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic127 _ _ _ _ fact12 fact3 fact46 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact51 : ¬(FirstCountableTopology (sp41)) :=
  propLogic82 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(SecondCountableTopology (sp41)) :=
  propLogic82 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(BaireSpace (sp41)) :=
  propLogic62 _ _ _ Shared00.fact746 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact55 : T0Space (sp41) :=
  propLogic63 _ _ _ fact54 Shared00.fact774 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : TopologyByExample.TDSpace (sp64) :=
  propLogic25 _ _ _ Shared00.fact363 Shared02.fact1286 («conditional_rule.sum-t-d» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact57 : T1Space (sp64) :=
  propLogic25 _ _ _ Shared03.fact403 Shared02.fact1259 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic21 _ _ _ Shared02.fact1275 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact59 : ¬(T2Space (sp64)) :=
  propLogic21 _ _ _ Shared00.fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact60 : TopologyByExample.DSpace (sp64) :=
  propLogic25 _ _ _ Shared00.fact355 Shared02.fact1260 («conditional_rule.sum-d-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact61 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic25 _ _ _ Shared00.fact366 Shared02.fact1296 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact62 : TopologyByExample.SoberSpace (sp64) :=
  propLogic25 _ _ _ Shared03.fact398 Shared00.fact520 («conditional_rule.sum-sober» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic28 _ _ _ Shared00.fact337 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic28 _ _ _ Shared00.fact364 («conditional_rule.sum-scott» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic28 _ _ _ Shared00.fact340 («conditional_rule.sum-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic28 _ _ _ Shared00.fact349 («conditional_rule.sum-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact67 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact399 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact68 : ¬(CompactSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact406 («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact69 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact385 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact70 : ¬(PrespectralSpace (sp64)) :=
  propLogic28 _ _ _ Shared00.fact339 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic25 _ _ _ Shared00.fact350 Shared02.fact1241 («conditional_rule.sum-coherent» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact414 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact375 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact74 : ¬(Finite (sp64)) :=
  propLogic28 _ _ _ Shared03.fact407 («conditional_rule.sum-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact75 : ¬(Countable (sp64)) :=
  propLogic28 _ _ _ Shared03.fact401 («conditional_rule.sum-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact76 : ¬(FirstCountableTopology (sp64)) :=
  propLogic21 _ _ _ Shared00.fact500 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact77 : ¬(SecondCountableTopology (sp64)) :=
  propLogic21 _ _ _ Shared00.fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact78 : ¬(BaireSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact391 («conditional_rule.sum-baire» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact79 : T0Space (sp64) :=
  propLogic25 _ _ _ Shared03.fact419 Shared02.fact1290 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact80 : TopologyByExample.SoberSpace (sp70) :=
  propLogic52 _ _ _ _ _ _ _ _ _ _ Shared03.fact394 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact81 : TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (sp70)) :=
  propLogic25 _ _ _ Shared00.fact520 fact80 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp70)))
private theorem fact82 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact840 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact83 : ¬(T1Space (sp28)) :=
  propLogic82 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact84 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic82 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact85 : ¬(T2Space (sp28)) :=
  propLogic82 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact86 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact830 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact87 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact844 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact88 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact839 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact89 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic62 _ _ _ Shared02.fact819 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact90 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact836 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact91 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact820 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact92 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact822 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact93 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic63 _ _ _ Shared02.fact283 Shared02.fact827 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact94 : CompactSpace (sp28) :=
  propLogic63 _ _ _ Shared02.fact274 Shared02.fact825 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact95 : LocallyCompactSpace (sp28) :=
  propLogic63 _ _ _ Shared02.fact301 Shared02.fact834 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact96 : PrespectralSpace (sp28) :=
  propLogic63 _ _ _ Shared02.fact278 Shared02.fact826 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact97 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic63 _ _ _ Shared02.fact271 Shared02.fact824 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact98 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic82 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact99 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic82 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact100 : ¬(Finite (sp28)) :=
  propLogic82 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact101 : ¬(Countable (sp28)) :=
  propLogic82 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact102 : ¬(FirstCountableTopology (sp28)) :=
  propLogic62 _ _ _ Shared02.fact832 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact103 : ¬(SecondCountableTopology (sp28)) :=
  propLogic82 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact104 : ¬(BaireSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact821 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact105 : T0Space (sp28) :=
  propLogic63 _ _ _ Shared02.fact321 Shared02.fact841 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact106 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic62 _ _ _ Shared02.fact1436 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact107 : ¬(T1Space (sp37)) :=
  propLogic82 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact108 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic82 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact109 : ¬(T2Space (sp37)) :=
  propLogic82 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact110 : TopologyByExample.DSpace (sp37) :=
  propLogic63 _ _ _ Shared02.fact286 Shared02.fact1434 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact111 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic62 _ _ _ Shared01.fact942 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact112 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic62 _ _ _ Shared01.fact936 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact113 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic62 _ _ _ Shared01.fact915 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact114 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic62 _ _ _ Shared01.fact933 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact115 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic62 _ _ _ Shared01.fact916 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact116 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic62 _ _ _ Shared01.fact918 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact117 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic63 _ _ _ Shared02.fact283 Shared02.fact1429 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact118 : CompactSpace (sp37) :=
  propLogic63 _ _ _ Shared02.fact274 Shared02.fact1423 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact119 : LocallyCompactSpace (sp37) :=
  propLogic63 _ _ _ Shared02.fact301 Shared01.fact932 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact120 : PrespectralSpace (sp37) :=
  propLogic63 _ _ _ Shared02.fact278 Shared01.fact923 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact121 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic63 _ _ _ Shared02.fact271 Shared01.fact920 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic82 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic82 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact124 : ¬(Finite (sp37)) :=
  propLogic82 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact125 : ¬(Countable (sp37)) :=
  propLogic82 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact126 : ¬(FirstCountableTopology (sp37)) :=
  propLogic62 _ _ _ Shared01.fact930 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact127 : ¬(SecondCountableTopology (sp37)) :=
  propLogic82 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact128 : ¬(BaireSpace (sp37)) :=
  propLogic62 _ _ _ Shared01.fact917 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact129 : T0Space (sp37) :=
  propLogic63 _ _ _ Shared02.fact321 Shared02.fact1438 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact130 : TopologyByExample.TDSpace (sp44) :=
  propLogic25 _ _ _ Shared02.fact318 Shared03.fact21 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(T1Space (sp44)) :=
  propLogic28 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic21 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : ¬(T2Space (sp44)) :=
  propLogic21 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact134 : TopologyByExample.DSpace (sp44) :=
  propLogic25 _ _ _ Shared02.fact286 Shared03.fact13 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic21 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact136 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic21 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic21 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact138 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic21 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic21 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact140 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic21 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic25 _ _ _ Shared02.fact283 Shared03.fact10 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact142 : CompactSpace (sp44) :=
  propLogic25 _ _ _ Shared02.fact274 Shared03.fact7 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : LocallyCompactSpace (sp44) :=
  propLogic25 _ _ _ Shared02.fact301 Shared03.fact9 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact144 : PrespectralSpace (sp44) :=
  propLogic25 _ _ _ Shared02.fact278 Shared03.fact8 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic25 _ _ _ Shared02.fact271 Shared03.fact6 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact146 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic28 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic21 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : ¬(Finite (sp44)) :=
  propLogic21 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(Countable (sp44)) :=
  propLogic28 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(FirstCountableTopology (sp44)) :=
  propLogic21 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : ¬(SecondCountableTopology (sp44)) :=
  propLogic21 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(BaireSpace (sp44)) :=
  propLogic21 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : T0Space (sp44) :=
  propLogic25 _ _ _ Shared02.fact321 Shared03.fact22 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact155 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact156 : TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic7 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact157 : TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact158 : TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic7 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact159 : TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic6 _ _ fact157 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact160 : TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact161 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
private theorem fact162 : ¬(DiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact163 : ¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic14 _ _ _ fact155 fact162 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact164 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic38 _ _ _ fact156 fact163 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact165 : SigmaCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact166 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.CompactTests.finiteSupport
private theorem fact167 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic41 _ _ _ fact165 fact166 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact168 : ¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact167 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact169 : ¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact170 : ¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact169 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact171 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic16 _ _ _ fact160 fact168 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact172 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic14 _ _ _ fact154 fact161 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact173 : ¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact174 : TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic7 _ _ fact157 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact175 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact172 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact176 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact177 : ¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact178 : Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space = Cardinal.aleph 1 := TopologyByExample.FiniteSupportOrdinalPower.cardinality
private theorem fact179 : ¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic93 _ _ fact178 (fun h1 ↦ «conditional_rule.cardinality-aleph-one-implies-uncountable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)) (h1 := h1))
private theorem fact180 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
private theorem fact181 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact180 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact182 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact181 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact183 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
private theorem fact184 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact185 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact186 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition187 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h350 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h350
private theorem fact188 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h351 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition187
  propLogic1 _ _ fact186 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact189 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic7 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact190 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic21 _ _ _ Shared03.fact1456 («conditional_rule.sum-t-d» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact191 : ¬(T1Space (sp40)) :=
  propLogic21 _ _ _ Shared00.fact830 («conditional_rule.sum-t1» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact192 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic21 _ _ _ Shared00.fact823 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact193 : ¬(T2Space (sp40)) :=
  propLogic21 _ _ _ Shared00.fact832 («conditional_rule.sum-t2» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact194 : TopologyByExample.DSpace (sp68) :=
  propLogic24 _ _ _ Shared03.fact473 Shared03.fact1142 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact195 : TopologyByExample.DSpace (sp40) :=
  propLogic25 _ _ _ fact194 Shared03.fact1443 («conditional_rule.sum-d-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact196 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic21 _ _ _ Shared03.fact1460 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact197 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic21 _ _ _ Shared03.fact1454 («conditional_rule.sum-sober» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact198 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic21 _ _ _ Shared00.fact808 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact199 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic21 _ _ _ Shared00.fact825 («conditional_rule.sum-scott» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact200 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic21 _ _ _ Shared00.fact809 («conditional_rule.sum-b-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact201 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic21 _ _ _ Shared00.fact811 («conditional_rule.sum-c-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact202 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic24 _ _ _ Shared03.fact462 Shared03.fact1124 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact203 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic25 _ _ _ fact202 Shared03.fact1440 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition204 : Nonempty TopologyByExample.Telophase := by
  have h385 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition205 : Nonempty (WithDiscreteTopology ℝ) := by
  have h388 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h388
  have h389 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h388
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h389
  have h387 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h388
    let h_infinite := h389
    exact (inferInstance))
  exact h387
private theorem fact206 : ¬(CompactSpace (sp68)) :=
  have _h386 : Nonempty TopologyByExample.Telophase := condition204
  have _h390 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic31 _ _ _ Shared03.fact1118 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact207 : ¬(CompactSpace (sp40)) :=
  propLogic28 _ _ _ fact206 («conditional_rule.sum-compact» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact208 : LocallyCompactSpace (sp68) :=
  propLogic24 _ _ _ Shared03.fact461 Shared03.fact1123 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact209 : LocallyCompactSpace (sp40) :=
  propLogic25 _ _ _ fact208 Shared03.fact1448 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact210 : ¬(PrespectralSpace (sp68)) :=
  have _h399 : Nonempty TopologyByExample.Telophase := condition204
  have _h400 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic20 _ _ _ Shared02.fact928 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact211 : ¬(PrespectralSpace (sp40)) :=
  propLogic28 _ _ _ fact210 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact212 : ¬(TopologyByExample.CoherentSpace (sp68)) :=
  have _h405 : Nonempty TopologyByExample.Telophase := condition204
  have _h406 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic61 _ _ _ _ _ Shared02.fact924 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact213 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic28 _ _ _ fact212 («conditional_rule.sum-coherent» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact214 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  have _h411 : Nonempty TopologyByExample.Telophase := condition204
  have _h412 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic31 _ _ _ Shared03.fact1139 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact215 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic28 _ _ _ fact214 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic21 _ _ _ Shared00.fact836 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact217 : ¬(Finite (sp40)) :=
  propLogic21 _ _ _ Shared00.fact820 («conditional_rule.sum-finite» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact218 : ¬(Countable (sp68)) :=
  have _h421 : Nonempty TopologyByExample.Telophase := condition204
  have _h422 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic31 _ _ _ Shared03.fact1127 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact219 : ¬(Countable (sp40)) :=
  propLogic28 _ _ _ fact218 («conditional_rule.sum-countable» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact220 : FirstCountableTopology (sp68) :=
  propLogic24 _ _ _ Shared01.fact1137 Shared03.fact1130 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact221 : FirstCountableTopology (sp40) :=
  propLogic25 _ _ _ fact220 Shared03.fact1446 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact222 : ¬(SecondCountableTopology (sp68)) :=
  have _h431 : Nonempty TopologyByExample.Telophase := condition204
  propLogic17 _ _ Shared03.fact1147 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact223 : ¬(SecondCountableTopology (sp40)) :=
  propLogic28 _ _ _ fact222 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact224 : ¬(BaireSpace (sp40)) :=
  propLogic21 _ _ _ Shared00.fact810 («conditional_rule.sum-baire» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact225 : T0Space (sp68) :=
  propLogic24 _ _ _ Shared03.fact479 Shared03.fact1150 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact226 : T0Space (sp40) :=
  propLogic25 _ _ _ fact225 Shared03.fact1458 («conditional_rule.sum-t0» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic28 _ _ _ Shared03.fact986 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact228 : ¬(T1Space (sp24)) :=
  propLogic28 _ _ _ Shared03.fact989 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact229 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic28 _ _ _ Shared00.fact1122 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact230 : ¬(T2Space (sp24)) :=
  propLogic28 _ _ _ Shared00.fact1126 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact231 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1359 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact232 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1362 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact233 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic82 _ _ _ Shared03.fact650 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact234 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic21 _ _ _ fact233 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact235 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic63 _ _ _ Shared03.fact665 Shared02.fact880 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact236 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic25 _ _ _ Shared03.fact973 fact235 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact237 : ¬(CompactSpace (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1372 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact238 : LocallyCompactSpace (sp50) :=
  propLogic63 _ _ _ Shared03.fact655 Shared02.fact893 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact239 : LocallyCompactSpace (sp24) :=
  propLogic25 _ _ _ Shared03.fact972 fact238 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact240 : ¬(PrespectralSpace (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1361 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact241 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic28 _ _ _ Shared00.fact1123 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic28 _ _ _ Shared00.fact1127 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact243 : ¬(Finite (sp24)) :=
  propLogic28 _ _ _ Shared00.fact1121 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact244 : ¬(Countable (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1358 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact245 : ¬(BaireSpace (sp24)) :=
  propLogic28 _ _ _ Shared03.fact967 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact246 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic82 _ _ _ Shared03.fact986 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact247 : ¬(T1Space (sp57)) :=
  propLogic62 _ _ _ Shared02.fact909 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact248 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic62 _ _ _ Shared02.fact892 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact249 : ¬(T2Space (sp57)) :=
  propLogic62 _ _ _ Shared02.fact911 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact250 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic82 _ _ _ Shared03.fact975 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact251 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic82 _ _ _ Shared03.fact983 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact252 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic82 _ _ _ Shared03.fact984 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact253 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic82 _ _ _ Shared02.fact1359 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact254 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic63 _ _ _ Shared02.fact1344 Shared02.fact896 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact255 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic82 _ _ _ Shared02.fact1362 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact256 : TopologyByExample.CSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact971 Shared02.fact868 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact257 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact973 Shared02.fact880 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact258 : ¬(CompactSpace (sp57)) :=
  propLogic62 _ _ _ Shared02.fact873 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact259 : LocallyCompactSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact972 Shared02.fact893 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact260 : ¬(PrespectralSpace (sp57)) :=
  propLogic82 _ _ _ Shared02.fact1361 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact261 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic62 _ _ _ Shared02.fact870 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact262 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic62 _ _ _ Shared02.fact895 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic62 _ _ _ Shared02.fact919 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact264 : ¬(Finite (sp57)) :=
  propLogic62 _ _ _ Shared02.fact887 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact265 : ¬(Countable (sp57)) :=
  propLogic62 _ _ _ Shared02.fact882 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact266 : FirstCountableTopology (sp57) :=
  propLogic63 _ _ _ Shared03.fact978 Shared02.fact890 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact267 : ¬(SecondCountableTopology (sp57)) :=
  propLogic62 _ _ _ Shared02.fact899 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact268 : ¬(BaireSpace (sp57)) :=
  propLogic82 _ _ _ Shared03.fact967 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact269 : T0Space (sp57) :=
  propLogic63 _ _ _ Shared03.fact982 Shared02.fact905 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact270 : TopologyByExample.TDSpace (sp32) :=
  propLogic25 _ _ _ Shared02.fact318 Shared01.fact1152 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact271 : ¬(T1Space (sp32)) :=
  propLogic28 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact272 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic28 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact273 : ¬(T2Space (sp32)) :=
  propLogic28 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact274 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic21 _ _ _ Shared01.fact1133 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact275 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic21 _ _ _ Shared01.fact1158 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact276 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic21 _ _ _ Shared01.fact1150 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact277 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic21 _ _ _ Shared01.fact1121 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact278 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic21 _ _ _ Shared01.fact1145 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact279 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic21 _ _ _ Shared01.fact1122 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact280 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic21 _ _ _ Shared01.fact1126 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact281 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic25 _ _ _ Shared02.fact283 Shared01.fact1131 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact282 : CompactSpace (sp32) :=
  propLogic25 _ _ _ Shared02.fact274 Shared01.fact1129 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact283 : LocallyCompactSpace (sp32) :=
  propLogic25 _ _ _ Shared02.fact301 Shared01.fact1142 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact284 : ¬(PrespectralSpace (sp32)) :=
  propLogic21 _ _ _ Shared01.fact1130 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact285 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic21 _ _ _ Shared01.fact1127 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact286 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic28 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact287 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic28 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact288 : ¬(Finite (sp32)) :=
  propLogic28 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact289 : ¬(Countable (sp32)) :=
  propLogic28 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact290 : FirstCountableTopology (sp32) :=
  propLogic25 _ _ _ Shared02.fact293 Shared01.fact1139 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact291 : ¬(SecondCountableTopology (sp32)) :=
  propLogic28 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact292 : ¬(BaireSpace (sp32)) :=
  propLogic21 _ _ _ Shared01.fact1124 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact293 : T0Space (sp32) :=
  propLogic25 _ _ _ Shared02.fact321 Shared01.fact1153 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact294 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic23 _ _ fact227 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition295 : Nonempty TopologyByExample.RealScottSpace := by
  have h578 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition296 : Nonempty (sp24) := by
  have h579 : Nonempty TopologyByExample.RealScottSpace := condition295
  let : Nonempty TopologyByExample.RealScottSpace := h579
  have h577 : Nonempty (sp24) := inferInstance
  exact h577
private theorem fact297 : ¬(T1Space (sp7)) :=
  have _h580 : Nonempty (sp24) := condition296
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact298 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h583 : Nonempty (sp24) := condition296
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact299 : ¬(T2Space (sp7)) :=
  have _h586 : Nonempty (sp24) := condition296
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact300 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic23 _ _ fact231 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact301 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic23 _ _ fact232 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact302 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic23 _ _ fact234 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact303 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic26 _ _ fact236 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact304 : LocallyCompactSpace (sp7) :=
  propLogic26 _ _ fact239 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact305 : ¬(PrespectralSpace (sp7)) :=
  propLogic23 _ _ fact240 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact306 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic23 _ _ fact241 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact307 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h603 : Nonempty (sp24) := condition296
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact308 : ¬(Finite (sp7)) :=
  propLogic23 _ _ fact243 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact309 : ¬(Countable (sp7)) :=
  propLogic23 _ _ fact244 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact310 : ¬(BaireSpace (sp7)) :=
  propLogic23 _ _ fact245 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact311 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic23 _ _ fact246 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition312 : Nonempty (sp57) := by
  have h615 : Nonempty TopologyByExample.RealScottSpace := condition295
  let : Nonempty TopologyByExample.RealScottSpace := h615
  have h614 : Nonempty (sp57) := inferInstance
  exact h614
private theorem fact313 : ¬(T1Space (sp34)) :=
  have _h616 : Nonempty (sp57) := condition312
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact314 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h619 : Nonempty (sp57) := condition312
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact315 : ¬(T2Space (sp34)) :=
  have _h622 : Nonempty (sp57) := condition312
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact316 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic23 _ _ fact250 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact317 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic23 _ _ fact251 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact318 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic23 _ _ fact252 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact319 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic23 _ _ fact253 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact320 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic26 _ _ fact254 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact321 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic23 _ _ fact255 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact322 : TopologyByExample.CSpace (sp34) :=
  propLogic26 _ _ fact256 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact323 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic26 _ _ fact257 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact324 : CompactSpace (sp34) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact325 : LocallyCompactSpace (sp34) :=
  propLogic26 _ _ fact259 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact326 : ¬(PrespectralSpace (sp34)) :=
  propLogic23 _ _ fact260 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact327 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic23 _ _ fact261 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact328 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic23 _ _ fact262 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact329 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h651 : Nonempty (sp57) := condition312
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact330 : ¬(Finite (sp34)) :=
  propLogic23 _ _ fact264 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact331 : ¬(Countable (sp34)) :=
  propLogic23 _ _ fact265 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact332 : FirstCountableTopology (sp34) :=
  propLogic26 _ _ fact266 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact333 : ¬(SecondCountableTopology (sp34)) :=
  propLogic23 _ _ fact267 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact334 : ¬(BaireSpace (sp34)) :=
  propLogic23 _ _ fact268 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact335 : T0Space (sp34) :=
  propLogic26 _ _ fact269 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact336 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic82 _ _ _ Shared03.fact646 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact337 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic21 _ _ _ fact336 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact338 : ¬(T1Space (sp25)) :=
  propLogic28 _ _ _ Shared03.fact812 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact339 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic28 _ _ _ Shared03.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact340 : ¬(T2Space (sp25)) :=
  propLogic28 _ _ _ Shared03.fact1041 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact341 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic28 _ _ _ Shared03.fact796 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact342 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic28 _ _ _ Shared03.fact1034 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact343 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic28 _ _ _ Shared03.fact1035 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact344 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic82 _ _ _ Shared03.fact647 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact345 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic21 _ _ _ fact344 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact346 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic25 _ _ _ Shared03.fact1251 Shared02.fact1346 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact347 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic82 _ _ _ Shared03.fact651 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact348 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic21 _ _ _ fact347 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact349 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic21 _ _ _ fact233 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact350 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic25 _ _ _ Shared03.fact790 fact235 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact351 : ¬(CompactSpace (sp50)) :=
  propLogic62 _ _ _ Shared02.fact873 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact352 : ¬(CompactSpace (sp25)) :=
  propLogic21 _ _ _ fact351 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact353 : LocallyCompactSpace (sp25) :=
  propLogic25 _ _ _ Shared03.fact789 fact238 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact354 : PrespectralSpace (sp50) :=
  propLogic63 _ _ _ Shared03.fact654 Shared02.fact876 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact355 : PrespectralSpace (sp25) :=
  propLogic25 _ _ _ Shared03.fact786 fact354 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact356 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic21 _ _ _ Shared02.fact1334 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact357 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic62 _ _ _ Shared02.fact895 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact358 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic21 _ _ _ fact357 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact359 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic28 _ _ _ Shared03.fact1045 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact360 : ¬(Finite (sp25)) :=
  propLogic28 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact361 : ¬(Countable (sp50)) :=
  propLogic62 _ _ _ Shared02.fact882 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact362 : ¬(Countable (sp25)) :=
  propLogic21 _ _ _ fact361 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact363 : FirstCountableTopology (sp25) :=
  propLogic25 _ _ _ Shared03.fact1023 Shared02.fact1342 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact364 : ¬(SecondCountableTopology (sp25)) :=
  propLogic21 _ _ _ Shared02.fact1348 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact365 : ¬(BaireSpace (sp25)) :=
  propLogic28 _ _ _ Shared03.fact777 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact366 : T0Space (sp25) :=
  propLogic25 _ _ _ Shared03.fact808 Shared02.fact1355 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact367 : TopologyByExample.TDSpace (sp23) :=
  propLogic63 _ _ _ Shared02.fact318 Shared00.fact773 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact368 : ¬(T1Space (sp23)) :=
  propLogic82 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact369 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic82 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact370 : ¬(T2Space (sp23)) :=
  propLogic82 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact371 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic62 _ _ _ Shared00.fact755 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact372 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic62 _ _ _ Shared00.fact779 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact373 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic62 _ _ _ Shared00.fact770 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact374 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic62 _ _ _ Shared00.fact743 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact375 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic62 _ _ _ Shared00.fact765 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact376 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic62 _ _ _ Shared00.fact744 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact377 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic62 _ _ _ Shared00.fact747 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact378 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic63 _ _ _ Shared02.fact283 Shared00.fact752 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact379 : CompactSpace (sp23) :=
  propLogic63 _ _ _ Shared02.fact274 Shared00.fact749 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact380 : LocallyCompactSpace (sp23) :=
  propLogic63 _ _ _ Shared02.fact301 Shared00.fact762 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact381 : PrespectralSpace (sp23) :=
  propLogic63 _ _ _ Shared02.fact278 Shared00.fact751 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic62 _ _ _ Shared00.fact748 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic82 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic82 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(Finite (sp23)) :=
  propLogic82 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(Countable (sp23)) :=
  propLogic82 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact387 : FirstCountableTopology (sp23) :=
  propLogic63 _ _ _ Shared02.fact293 Shared00.fact759 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(SecondCountableTopology (sp23)) :=
  propLogic82 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact389 : ¬(BaireSpace (sp23)) :=
  propLogic62 _ _ _ Shared00.fact746 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact390 : T0Space (sp23) :=
  propLogic63 _ _ _ Shared02.fact321 Shared00.fact774 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact391 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic21 _ _ _ Shared03.fact1456 («conditional_rule.sum-t-d» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact392 : ¬(T1Space (sp8)) :=
  propLogic21 _ _ _ Shared00.fact830 («conditional_rule.sum-t1» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact393 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic21 _ _ _ Shared00.fact823 («conditional_rule.sum-kc-space» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact394 : ¬(T2Space (sp8)) :=
  propLogic21 _ _ _ Shared00.fact832 («conditional_rule.sum-t2» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact395 : TopologyByExample.DSpace (sp48) :=
  propLogic33 _ _ _ Shared02.fact286 Shared03.fact90 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact396 : TopologyByExample.DSpace (sp8) :=
  propLogic25 _ _ _ fact395 Shared03.fact1443 («conditional_rule.sum-d-space» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact397 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic21 _ _ _ Shared03.fact1460 («conditional_rule.sum-well-filtered» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact398 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic21 _ _ _ Shared03.fact1454 («conditional_rule.sum-sober» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact399 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic21 _ _ _ Shared00.fact808 («conditional_rule.sum-alexandrov» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact400 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic21 _ _ _ Shared00.fact825 («conditional_rule.sum-scott» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact401 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic21 _ _ _ Shared00.fact809 («conditional_rule.sum-b-space» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact402 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic21 _ _ _ Shared00.fact811 («conditional_rule.sum-c-space» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact403 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic33 _ _ _ Shared02.fact283 Shared03.fact76 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact404 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic25 _ _ _ fact403 Shared03.fact1440 («conditional_rule.sum-core-compact» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact405 : CompactSpace (sp48) :=
  propLogic33 _ _ _ Shared02.fact274 Shared03.fact694 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact406 : CompactSpace (sp8) :=
  propLogic25 _ _ _ fact405 Shared00.fact815 («conditional_rule.sum-compact» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact407 : LocallyCompactSpace (sp48) :=
  propLogic33 _ _ _ Shared02.fact301 Shared03.fact75 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact408 : LocallyCompactSpace (sp8) :=
  propLogic25 _ _ _ fact407 Shared03.fact1448 («conditional_rule.sum-locally-compact» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact409 : PrespectralSpace (sp48) :=
  propLogic33 _ _ _ Shared02.fact278 Shared03.fact74 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact410 : PrespectralSpace (sp8) :=
  propLogic25 _ _ _ fact409 Shared00.fact816 («conditional_rule.sum-compact-open-basis» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition411 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h818 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h818
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition412 : Nonempty (sp66) := by
  have h819 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition411
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h819
  have h817 : Nonempty (sp66) := inferInstance
  exact h817
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition413 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h821 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h821
private theorem fact414 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h820 : Nonempty (sp66) := condition412
  have _h822 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic97 _ _ _ _ _ Shared03.fact54 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact415 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic28 _ _ _ fact414 («conditional_rule.sum-coherent» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact416 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h827 : Nonempty (sp66) := condition412
  have _h828 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact716 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact417 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic28 _ _ _ fact416 («conditional_rule.sum-noetherian» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact418 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic21 _ _ _ Shared00.fact836 («conditional_rule.sum-zero-dimensional» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact419 : ¬(Finite (sp8)) :=
  propLogic21 _ _ _ Shared00.fact820 («conditional_rule.sum-finite» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact420 : ¬(Countable (sp48)) :=
  have _h837 : Nonempty (sp66) := condition412
  have _h838 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact702 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact421 : ¬(Countable (sp8)) :=
  propLogic28 _ _ _ fact420 («conditional_rule.sum-countable» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact422 : FirstCountableTopology (sp48) :=
  propLogic33 _ _ _ Shared02.fact293 Shared03.fact711 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact423 : FirstCountableTopology (sp8) :=
  propLogic25 _ _ _ fact422 Shared03.fact1446 («conditional_rule.sum-first-countable» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact424 : ¬(SecondCountableTopology (sp48)) :=
  have _h847 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic17 _ _ Shared02.fact307 («conditional_rule.product-second-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact425 : ¬(SecondCountableTopology (sp8)) :=
  propLogic28 _ _ _ fact424 («conditional_rule.sum-second-countable» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact426 : ¬(BaireSpace (sp8)) :=
  propLogic21 _ _ _ Shared00.fact810 («conditional_rule.sum-baire» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact427 : T0Space (sp48) :=
  propLogic33 _ _ _ Shared02.fact321 Shared03.fact131 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact428 : T0Space (sp8) :=
  propLogic25 _ _ _ fact427 Shared03.fact1458 («conditional_rule.sum-t0» (X := (sp48)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact429 : TopologyByExample.TDSpace (sp33) :=
  propLogic63 _ _ _ Shared02.fact318 Shared03.fact725 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact430 : ¬(T1Space (sp33)) :=
  propLogic82 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic82 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact432 : ¬(T2Space (sp33)) :=
  propLogic82 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact433 : TopologyByExample.DSpace (sp33) :=
  propLogic63 _ _ _ Shared02.fact286 Shared03.fact705 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact434 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic62 _ _ _ Shared03.fact731 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact435 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic62 _ _ _ Shared03.fact723 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact436 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic62 _ _ _ Shared03.fact681 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact437 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic62 _ _ _ Shared03.fact719 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact438 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic62 _ _ _ Shared03.fact684 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact439 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic62 _ _ _ Shared03.fact691 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact440 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic63 _ _ _ Shared02.fact283 Shared03.fact701 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact441 : CompactSpace (sp33) :=
  propLogic63 _ _ _ Shared02.fact274 Shared03.fact695 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact442 : LocallyCompactSpace (sp33) :=
  propLogic63 _ _ _ Shared02.fact301 Shared03.fact715 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact443 : PrespectralSpace (sp33) :=
  propLogic63 _ _ _ Shared02.fact278 Shared03.fact698 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact444 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic62 _ _ _ Shared03.fact692 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact445 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic82 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact446 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic82 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact447 : ¬(Finite (sp33)) :=
  propLogic82 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact448 : ¬(Countable (sp33)) :=
  propLogic82 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact449 : FirstCountableTopology (sp33) :=
  propLogic63 _ _ _ Shared02.fact293 Shared03.fact712 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact450 : ¬(SecondCountableTopology (sp33)) :=
  propLogic82 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact451 : ¬(BaireSpace (sp33)) :=
  propLogic62 _ _ _ Shared03.fact690 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact452 : T0Space (sp33) :=
  propLogic63 _ _ _ Shared02.fact321 Shared03.fact727 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact453 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
private theorem fact454 : T2Space TopologyByExample.DoubleArrow :=
  propLogic7 _ _ fact453 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact455 : T1Space TopologyByExample.DoubleArrow :=
  propLogic7 _ _ fact454 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
private theorem fact456 : TopologyByExample.TDSpace TopologyByExample.DoubleArrow :=
  propLogic7 _ _ fact455 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.DoubleArrow)))
private theorem fact457 : TopologyByExample.TDSpace (sp56) :=
  propLogic63 _ _ _ fact456 Shared03.fact725 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact458 : T1Space (sp56) :=
  propLogic63 _ _ _ fact455 Shared03.fact728 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact459 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic62 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact460 : ¬(T2Space (sp56)) :=
  propLogic62 _ _ _ Shared03.fact730 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact461 : TopologyByExample.DSpace TopologyByExample.DoubleArrow :=
  propLogic7 _ _ fact455 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact462 : TopologyByExample.DSpace (sp56) :=
  propLogic63 _ _ _ fact461 Shared03.fact705 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact463 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic62 _ _ _ Shared03.fact731 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact464 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic62 _ _ _ Shared03.fact723 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact465 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
private theorem fact466 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
private theorem fact467 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic14 _ _ _ fact465 fact466 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact468 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact469 : ¬(AlexandrovDiscrete TopologyByExample.DoubleArrow) :=
  propLogic14 _ _ _ fact455 fact468 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact470 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic82 _ _ _ fact469 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact471 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow) :=
  propLogic38 _ _ _ fact456 fact469 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact472 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic82 _ _ _ fact471 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact473 : ¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow) :=
  propLogic38 _ _ _ fact456 fact469 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact474 : ¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact473 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact475 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic82 _ _ _ fact474 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact476 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic82 _ _ _ fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact477 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h952 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h951 : CompactSpace TopologyByExample.DoubleArrow := propLogic7 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact477 h952
    exact h951
private theorem fact479 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact478 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact480 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic24 _ _ _ fact454 fact479 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact481 : LocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic24 _ _ _ fact480 fact479 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact482 : TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow :=
  propLogic7 _ _ fact481 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact483 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic63 _ _ _ fact482 Shared03.fact701 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact484 : CompactSpace (sp56) :=
  propLogic63 _ _ _ fact478 Shared03.fact695 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact485 : LocallyCompactSpace (sp56) :=
  propLogic63 _ _ _ fact481 Shared03.fact715 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact486 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic7 _ _ fact453 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact487 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic95 _ _ _ _ fact454 fact486 fact479 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
private theorem fact488 : PrespectralSpace TopologyByExample.DoubleArrow :=
  propLogic33 _ _ _ fact487 fact481 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.DoubleArrow)))
private theorem fact489 : PrespectralSpace (sp56) :=
  propLogic63 _ _ _ fact488 Shared03.fact698 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact490 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic62 _ _ _ Shared03.fact692 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact491 : TopologyByExample.SoberSpace TopologyByExample.DoubleArrow :=
  propLogic7 _ _ fact454 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DoubleArrow)))
private theorem fact492 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
private theorem fact493 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
private theorem fact494 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow) :=
  propLogic128 _ _ _ _ fact491 fact492 fact493 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact495 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic82 _ _ _ fact494 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact496 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic62 _ _ _ Shared03.fact732 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact497 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact466 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact498 : ¬(Finite (sp56)) :=
  propLogic82 _ _ _ fact497 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact499 : ¬(Countable (sp56)) :=
  propLogic82 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact500 : FirstCountableTopology (sp56) :=
  propLogic63 _ _ _ fact492 Shared03.fact712 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact501 : ¬(SecondCountableTopology (sp56)) :=
  propLogic82 _ _ _ fact466 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact502 : ¬(BaireSpace (sp56)) :=
  propLogic62 _ _ _ Shared03.fact690 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact503 : T0Space TopologyByExample.DoubleArrow :=
  propLogic7 _ _ fact455 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
private theorem fact504 : T0Space (sp56) :=
  propLogic63 _ _ _ fact503 Shared03.fact727 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact505 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic82 _ _ _ Shared03.fact646 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact506 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic21 _ _ _ fact505 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact507 : ¬(T1Space (sp4)) :=
  propLogic28 _ _ _ Shared03.fact812 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact508 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic28 _ _ _ Shared03.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact509 : ¬(T2Space (sp4)) :=
  propLogic28 _ _ _ Shared03.fact1041 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact510 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic28 _ _ _ Shared03.fact796 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact511 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic28 _ _ _ Shared03.fact1034 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact512 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic28 _ _ _ Shared03.fact1035 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact513 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic82 _ _ _ Shared03.fact647 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact514 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic21 _ _ _ fact513 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact515 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic63 _ _ _ Shared03.fact1464 Shared02.fact803 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact516 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic25 _ _ _ Shared03.fact1251 fact515 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact517 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic82 _ _ _ Shared03.fact651 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact518 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic21 _ _ _ fact517 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact519 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic82 _ _ _ Shared03.fact650 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact520 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic21 _ _ _ fact519 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact521 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic33 _ _ _ Shared02.fact283 Shared03.fact357 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact522 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic63 _ _ _ Shared03.fact665 fact521 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact523 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic25 _ _ _ Shared03.fact790 fact522 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact524 : CompactSpace (sp12) :=
  propLogic63 _ _ _ Shared03.fact662 Shared02.fact800 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact525 : CompactSpace (sp4) :=
  propLogic25 _ _ _ Shared03.fact784 fact524 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact526 : LocallyCompactSpace (sp45) :=
  propLogic33 _ _ _ Shared02.fact301 Shared03.fact356 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact527 : LocallyCompactSpace (sp12) :=
  propLogic63 _ _ _ Shared03.fact655 fact526 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact528 : LocallyCompactSpace (sp4) :=
  propLogic25 _ _ _ Shared03.fact789 fact527 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact529 : PrespectralSpace (sp45) :=
  propLogic33 _ _ _ Shared02.fact278 Shared03.fact355 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact530 : PrespectralSpace (sp12) :=
  propLogic63 _ _ _ Shared03.fact654 fact529 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact531 : PrespectralSpace (sp4) :=
  propLogic25 _ _ _ Shared03.fact786 fact530 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact532 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic62 _ _ _ Shared02.fact799 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact533 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic21 _ _ _ fact532 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition534 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1058 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1058
private theorem fact535 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h1057 : Nonempty (sp66) := condition412
  have _h1059 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic28 _ _ _ Shared02.fact287 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact536 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic62 _ _ _ fact535 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact537 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic21 _ _ _ fact536 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact538 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic28 _ _ _ Shared03.fact1045 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact539 : ¬(Finite (sp4)) :=
  propLogic28 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact540 : ¬(Countable (sp45)) :=
  have _h1070 : Nonempty (sp66) := condition412
  have _h1071 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic28 _ _ _ Shared02.fact285 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact541 : ¬(Countable (sp12)) :=
  propLogic62 _ _ _ fact540 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact542 : ¬(Countable (sp4)) :=
  propLogic21 _ _ _ fact541 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact543 : FirstCountableTopology (sp12) :=
  propLogic63 _ _ _ Shared03.fact669 Shared02.fact802 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact544 : FirstCountableTopology (sp4) :=
  propLogic25 _ _ _ Shared03.fact1023 fact543 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact545 : ¬(SecondCountableTopology (sp12)) :=
  propLogic62 _ _ _ Shared02.fact804 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact546 : ¬(SecondCountableTopology (sp4)) :=
  propLogic21 _ _ _ fact545 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact547 : ¬(BaireSpace (sp4)) :=
  propLogic28 _ _ _ Shared03.fact777 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact548 : T0Space (sp12) :=
  propLogic63 _ _ _ Shared03.fact645 Shared02.fact806 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact549 : T0Space (sp4) :=
  propLogic25 _ _ _ Shared03.fact808 fact548 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact550 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact1401 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact551 : ¬(T1Space (sp6)) :=
  propLogic82 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact552 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic82 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact553 : ¬(T2Space (sp6)) :=
  propLogic82 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact554 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact1384 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact555 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact1406 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact556 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact1399 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact557 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic62 _ _ _ Shared01.fact1367 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact558 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic63 _ _ _ Shared02.fact305 Shared01.fact1396 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact559 : TopologyByExample.BSpace (sp6) :=
  propLogic63 _ _ _ Shared02.fact260 Shared01.fact1369 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact560 : TopologyByExample.CSpace (sp6) :=
  propLogic63 _ _ _ Shared02.fact270 Shared01.fact1372 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact561 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic63 _ _ _ Shared02.fact283 Shared01.fact1381 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact562 : CompactSpace (sp6) :=
  propLogic63 _ _ _ Shared02.fact274 Shared01.fact1376 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact563 : LocallyCompactSpace (sp6) :=
  propLogic63 _ _ _ Shared02.fact301 Shared01.fact1391 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact564 : PrespectralSpace (sp6) :=
  propLogic63 _ _ _ Shared02.fact278 Shared01.fact1379 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact565 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact1374 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact566 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic82 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact567 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic82 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact568 : ¬(Finite (sp6)) :=
  propLogic82 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact569 : ¬(Countable (sp6)) :=
  propLogic82 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact570 : FirstCountableTopology (sp6) :=
  propLogic63 _ _ _ Shared02.fact293 Shared01.fact1388 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact571 : ¬(SecondCountableTopology (sp6)) :=
  propLogic82 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact572 : ¬(BaireSpace (sp6)) :=
  propLogic62 _ _ _ Shared01.fact1370 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact573 : T0Space (sp6) :=
  propLogic63 _ _ _ Shared02.fact321 Shared01.fact1403 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact574 : TopologyByExample.TDSpace (sp45) :=
  propLogic33 _ _ _ Shared02.fact318 Shared03.fact367 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact575 : TopologyByExample.TDSpace (sp18) :=
  propLogic25 _ _ _ Shared03.fact809 fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact576 : ¬(T1Space (sp18)) :=
  propLogic28 _ _ _ Shared03.fact812 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact577 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact578 : ¬(T2Space (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1041 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact579 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact796 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact580 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1034 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact581 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1035 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact582 : AlexandrovDiscrete (sp66) :=
  propLogic59 _ _ _ Shared02.fact255 Shared02.fact258 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact583 : AlexandrovDiscrete (sp45) :=
  propLogic33 _ _ _ fact582 Shared03.fact350 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact584 : AlexandrovDiscrete (sp18) :=
  propLogic25 _ _ _ Shared03.fact788 fact583 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact585 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic25 _ _ _ Shared03.fact1251 Shared02.fact803 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact586 : TopologyByExample.BSpace (sp45) :=
  propLogic33 _ _ _ Shared02.fact260 Shared03.fact351 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact587 : TopologyByExample.BSpace (sp18) :=
  propLogic25 _ _ _ Shared03.fact1234 fact586 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact588 : TopologyByExample.CSpace (sp18) :=
  propLogic25 _ _ _ Shared03.fact1237 Shared02.fact798 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact589 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic25 _ _ _ Shared03.fact790 fact521 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact590 : CompactSpace (sp18) :=
  propLogic25 _ _ _ Shared03.fact784 Shared02.fact800 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact591 : LocallyCompactSpace (sp18) :=
  propLogic25 _ _ _ Shared03.fact789 fact526 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact592 : PrespectralSpace (sp18) :=
  propLogic25 _ _ _ Shared03.fact786 fact529 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact593 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic21 _ _ _ Shared02.fact799 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact594 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic21 _ _ _ fact535 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact595 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1045 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact596 : ¬(Finite (sp18)) :=
  propLogic28 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact597 : ¬(Countable (sp18)) :=
  propLogic21 _ _ _ fact540 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact598 : FirstCountableTopology (sp18) :=
  propLogic25 _ _ _ Shared03.fact1023 Shared02.fact802 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact599 : ¬(SecondCountableTopology (sp18)) :=
  propLogic21 _ _ _ Shared02.fact804 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact600 : ¬(BaireSpace (sp18)) :=
  propLogic28 _ _ _ Shared03.fact777 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact601 : T0Space (sp18) :=
  propLogic25 _ _ _ Shared03.fact808 Shared02.fact806 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact602 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic21 _ _ _ Shared02.fact1389 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact603 : ¬(T1Space (sp21)) :=
  propLogic28 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact604 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic28 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact605 : ¬(T2Space (sp21)) :=
  propLogic28 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact606 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic21 _ _ _ Shared02.fact1360 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact607 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic21 _ _ _ Shared02.fact1363 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact608 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic21 _ _ _ Shared02.fact1367 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact609 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic25 _ _ _ Shared02.fact283 Shared02.fact1381 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact610 : ¬(CompactSpace (sp21)) :=
  propLogic21 _ _ _ Shared02.fact1373 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact611 : LocallyCompactSpace (sp21) :=
  propLogic25 _ _ _ Shared02.fact301 Shared02.fact1384 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact612 : ¬(PrespectralSpace (sp21)) :=
  propLogic21 _ _ _ Shared02.fact1374 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact613 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic28 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact614 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic28 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact615 : ¬(Finite (sp21)) :=
  propLogic28 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact616 : ¬(Countable (sp21)) :=
  propLogic28 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact617 : ¬(BaireSpace (sp21)) :=
  propLogic21 _ _ _ Shared02.fact1365 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact618 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic31 _ _ _ Shared03.fact986 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact619 : ¬(T1Space (sp53)) :=
  propLogic20 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact620 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic20 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact621 : ¬(T2Space (sp53)) :=
  propLogic20 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact622 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic31 _ _ _ Shared03.fact975 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact623 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic31 _ _ _ Shared03.fact983 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact624 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic31 _ _ _ Shared03.fact984 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact625 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic31 _ _ _ Shared02.fact1359 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact626 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic58 _ _ _ Shared02.fact305 Shared02.fact1344 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact627 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic31 _ _ _ Shared02.fact1362 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact628 : TopologyByExample.CSpace (sp53) :=
  propLogic58 _ _ _ Shared02.fact270 Shared03.fact971 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact629 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic58 _ _ _ Shared02.fact283 Shared03.fact973 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact630 : ¬(CompactSpace (sp53)) :=
  propLogic31 _ _ _ Shared02.fact1372 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact631 : LocallyCompactSpace (sp53) :=
  propLogic58 _ _ _ Shared02.fact301 Shared03.fact972 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact632 : ¬(PrespectralSpace (sp53)) :=
  propLogic31 _ _ _ Shared02.fact1361 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact633 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic58 _ _ _ Shared02.fact271 Shared02.fact1368 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact634 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic20 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact635 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic20 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact636 : ¬(Finite (sp53)) :=
  propLogic20 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact637 : ¬(Countable (sp53)) :=
  propLogic20 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact638 : FirstCountableTopology (sp53) :=
  propLogic58 _ _ _ Shared02.fact293 Shared03.fact978 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact639 : ¬(SecondCountableTopology (sp53)) :=
  propLogic20 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact640 : ¬(BaireSpace (sp53)) :=
  propLogic31 _ _ _ Shared03.fact967 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact641 : T0Space (sp53) :=
  propLogic58 _ _ _ Shared02.fact321 Shared03.fact982 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact642 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic23 _ _ fact602 («conditional_rule.open-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition643 : Nonempty (sp21) := by
  have h1277 : Nonempty (sp66) := condition412
  let : Nonempty (sp66) := h1277
  have h1276 : Nonempty (sp21) := inferInstance
  exact h1276
private theorem fact644 : ¬(T1Space (sp5)) :=
  have _h1278 : Nonempty (sp21) := condition643
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp21)))
private theorem fact645 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1281 : Nonempty (sp21) := condition643
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp21)))
private theorem fact646 : ¬(T2Space (sp5)) :=
  have _h1284 : Nonempty (sp21) := condition643
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp21)))
private theorem fact647 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic23 _ _ fact606 («conditional_rule.open-extension-alexandrov» (X := (sp21)))
private theorem fact648 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic23 _ _ fact607 («conditional_rule.open-extension-b-space» (X := (sp21)))
private theorem fact649 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic23 _ _ fact608 («conditional_rule.open-extension-c-space» (X := (sp21)))
private theorem fact650 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic26 _ _ fact609 («conditional_rule.open-extension-core-compact» (X := (sp21)))
private theorem fact651 : LocallyCompactSpace (sp5) :=
  propLogic26 _ _ fact611 («conditional_rule.open-extension-locally-compact» (X := (sp21)))
private theorem fact652 : ¬(PrespectralSpace (sp5)) :=
  propLogic23 _ _ fact612 («conditional_rule.open-extension-compact-open-basis» (X := (sp21)))
private theorem fact653 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic23 _ _ fact613 («conditional_rule.open-extension-noetherian» (X := (sp21)))
private theorem fact654 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1301 : Nonempty (sp21) := condition643
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact655 : ¬(Finite (sp5)) :=
  propLogic23 _ _ fact615 («conditional_rule.open-extension-finite» (X := (sp21)))
private theorem fact656 : ¬(Countable (sp5)) :=
  propLogic23 _ _ fact616 («conditional_rule.open-extension-countable» (X := (sp21)))
private theorem fact657 : ¬(BaireSpace (sp5)) :=
  propLogic23 _ _ fact617 («conditional_rule.open-extension-baire» (X := (sp21)))
private theorem fact658 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic23 _ _ fact618 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition659 : Nonempty (sp53) := by
  have h1313 : Nonempty (sp66) := condition412
  let : Nonempty (sp66) := h1313
  have h1312 : Nonempty (sp53) := inferInstance
  exact h1312
private theorem fact660 : ¬(T1Space (sp30)) :=
  have _h1314 : Nonempty (sp53) := condition659
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact661 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h1317 : Nonempty (sp53) := condition659
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact662 : ¬(T2Space (sp30)) :=
  have _h1320 : Nonempty (sp53) := condition659
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact663 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic23 _ _ fact622 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact664 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic23 _ _ fact623 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact665 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic23 _ _ fact624 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact666 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic23 _ _ fact625 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact667 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic26 _ _ fact626 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact668 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic23 _ _ fact627 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact669 : TopologyByExample.CSpace (sp30) :=
  propLogic26 _ _ fact628 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact670 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic26 _ _ fact629 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact671 : CompactSpace (sp30) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact672 : LocallyCompactSpace (sp30) :=
  propLogic26 _ _ fact631 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact673 : ¬(PrespectralSpace (sp30)) :=
  propLogic23 _ _ fact632 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact674 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic26 _ _ fact633 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact675 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic23 _ _ fact634 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact676 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h1349 : Nonempty (sp53) := condition659
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact677 : ¬(Finite (sp30)) :=
  propLogic23 _ _ fact636 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact678 : ¬(Countable (sp30)) :=
  propLogic23 _ _ fact637 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact679 : FirstCountableTopology (sp30) :=
  propLogic26 _ _ fact638 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact680 : ¬(SecondCountableTopology (sp30)) :=
  propLogic23 _ _ fact639 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact681 : ¬(BaireSpace (sp30)) :=
  propLogic23 _ _ fact640 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact682 : T0Space (sp30) :=
  propLogic26 _ _ fact641 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact683 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic62 _ _ _ Shared00.fact1419 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact684 : ¬(T1Space (sp51)) :=
  propLogic62 _ _ _ Shared00.fact1421 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact685 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic62 _ _ _ Shared00.fact1413 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact686 : ¬(T2Space (sp51)) :=
  propLogic62 _ _ _ Shared00.fact1423 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact687 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic62 _ _ _ Shared00.fact1409 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact688 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic62 _ _ _ Shared00.fact1424 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact689 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic62 _ _ _ Shared00.fact1418 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact690 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic62 _ _ _ Shared00.fact1394 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact691 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic63 _ _ _ Shared03.fact1143 Shared00.fact1416 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact692 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic62 _ _ _ Shared00.fact1397 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact693 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic62 _ _ _ Shared00.fact1399 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact694 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic63 _ _ _ Shared03.fact1124 Shared00.fact1408 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact695 : ¬(CompactSpace (sp51)) :=
  propLogic82 _ _ _ Shared03.fact1118 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact696 : LocallyCompactSpace (sp51) :=
  propLogic63 _ _ _ Shared03.fact1123 Shared00.fact1414 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact697 : PrespectralSpace (sp51) :=
  propLogic63 _ _ _ Shared02.fact875 Shared00.fact1405 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact698 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic63 _ _ _ Shared03.fact1114 Shared00.fact1401 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact699 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic82 _ _ _ Shared03.fact1139 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact700 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic62 _ _ _ Shared00.fact1427 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact701 : ¬(Finite (sp51)) :=
  propLogic82 _ _ _ Shared03.fact1117 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact702 : ¬(Countable (sp51)) :=
  propLogic82 _ _ _ Shared03.fact1127 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact703 : FirstCountableTopology (sp51) :=
  propLogic63 _ _ _ Shared03.fact1130 Shared00.fact1410 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact704 : ¬(SecondCountableTopology (sp51)) :=
  propLogic82 _ _ _ Shared03.fact1147 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact705 : ¬(BaireSpace (sp51)) :=
  propLogic62 _ _ _ Shared00.fact1398 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact706 : T0Space (sp51) :=
  propLogic63 _ _ _ Shared03.fact1150 Shared00.fact1420 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact707 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic62 _ _ _ Shared03.fact1456 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact708 : ¬(T1Space (sp35)) :=
  propLogic82 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact709 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic82 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact710 : ¬(T2Space (sp35)) :=
  propLogic82 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact711 : TopologyByExample.DSpace (sp35) :=
  propLogic63 _ _ _ Shared02.fact286 Shared03.fact1443 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact712 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic62 _ _ _ Shared03.fact1460 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact713 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic62 _ _ _ Shared03.fact1454 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact714 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic62 _ _ _ Shared00.fact808 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact715 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact825 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact716 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact809 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact717 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact811 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact718 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic63 _ _ _ Shared02.fact283 Shared03.fact1440 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact719 : CompactSpace (sp35) :=
  propLogic63 _ _ _ Shared02.fact274 Shared00.fact815 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact720 : LocallyCompactSpace (sp35) :=
  propLogic63 _ _ _ Shared02.fact301 Shared03.fact1448 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact721 : PrespectralSpace (sp35) :=
  propLogic63 _ _ _ Shared02.fact278 Shared00.fact816 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact722 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic63 _ _ _ Shared02.fact271 Shared03.fact1436 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact723 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic82 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact724 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic82 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact725 : ¬(Finite (sp35)) :=
  propLogic82 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact726 : ¬(Countable (sp35)) :=
  propLogic82 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact727 : FirstCountableTopology (sp35) :=
  propLogic63 _ _ _ Shared02.fact293 Shared03.fact1446 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact728 : ¬(SecondCountableTopology (sp35)) :=
  propLogic82 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact729 : ¬(BaireSpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact810 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact730 : T0Space (sp35) :=
  propLogic63 _ _ _ Shared02.fact321 Shared03.fact1458 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact731 : TopologyByExample.TDSpace (sp59) :=
  propLogic25 _ _ _ Shared02.fact318 Shared03.fact724 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact732 : ¬(T1Space (sp59)) :=
  propLogic28 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact733 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact754 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact734 : ¬(T2Space (sp59)) :=
  propLogic21 _ _ _ Shared03.fact765 («conditional_rule.sum-t2» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact735 : TopologyByExample.DSpace (sp59) :=
  propLogic25 _ _ _ Shared02.fact286 Shared03.fact704 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact736 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact721 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact737 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact722 («conditional_rule.sum-sober» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact738 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic21 _ _ _ Shared03.fact736 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact739 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact758 («conditional_rule.sum-scott» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact740 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact740 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact741 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact739 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact742 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic25 _ _ _ Shared02.fact283 Shared03.fact700 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact743 : CompactSpace (sp59) :=
  propLogic25 _ _ _ Shared02.fact274 Shared03.fact693 («conditional_rule.sum-compact» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact744 : LocallyCompactSpace (sp59) :=
  propLogic25 _ _ _ Shared02.fact301 Shared03.fact699 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact745 : PrespectralSpace (sp59) :=
  propLogic25 _ _ _ Shared02.fact278 Shared03.fact697 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact746 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic25 _ _ _ Shared02.fact271 Shared03.fact1192 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact748 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact769 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact749 : ¬(Finite (sp59)) :=
  propLogic21 _ _ _ Shared03.fact751 («conditional_rule.sum-finite» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact750 : ¬(Countable (sp59)) :=
  propLogic28 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact751 : FirstCountableTopology (sp59) :=
  propLogic25 _ _ _ Shared02.fact293 Shared03.fact709 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact752 : ¬(SecondCountableTopology (sp59)) :=
  propLogic28 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact753 : ¬(BaireSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact689 («conditional_rule.sum-baire» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact754 : T0Space (sp59) :=
  propLogic25 _ _ _ Shared02.fact321 Shared03.fact726 («conditional_rule.sum-t0» (X := (sp66)) (Y := (CofiniteTopology ℕ)))
private theorem fact755 : TopologyByExample.TDSpace (sp69) :=
  propLogic25 _ _ _ fact456 Shared03.fact724 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact756 : T1Space (sp69) :=
  propLogic25 _ _ _ fact455 Shared03.fact686 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact757 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact754 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact758 : ¬(T2Space (sp69)) :=
  propLogic21 _ _ _ Shared03.fact765 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact759 : TopologyByExample.DSpace (sp69) :=
  propLogic25 _ _ _ fact461 Shared03.fact704 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact760 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact721 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact761 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact722 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact762 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic21 _ _ _ Shared03.fact736 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact758 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact764 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact740 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact765 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact739 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact766 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic25 _ _ _ fact482 Shared03.fact700 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : CompactSpace (sp69) :=
  propLogic25 _ _ _ fact478 Shared03.fact693 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact768 : LocallyCompactSpace (sp69) :=
  propLogic25 _ _ _ fact481 Shared03.fact699 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact769 : PrespectralSpace (sp69) :=
  propLogic25 _ _ _ fact488 Shared03.fact697 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact770 : TopologyByExample.KCSpace TopologyByExample.DoubleArrow :=
  propLogic7 _ _ fact454 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleArrow)))
private theorem fact771 : TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow :=
  propLogic7 _ _ fact770 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleArrow)))
private theorem fact772 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic25 _ _ _ fact771 Shared03.fact1192 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact773 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic28 _ _ _ fact494 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact774 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact769 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact775 : ¬(Finite (sp69)) :=
  propLogic21 _ _ _ Shared03.fact751 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact776 : ¬(Countable (sp69)) :=
  propLogic28 _ _ _ fact493 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact777 : FirstCountableTopology (sp69) :=
  propLogic25 _ _ _ fact492 Shared03.fact709 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact778 : ¬(SecondCountableTopology (sp69)) :=
  propLogic28 _ _ _ fact466 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact779 : ¬(BaireSpace (sp69)) :=
  propLogic21 _ _ _ Shared03.fact689 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact780 : T0Space (sp69) :=
  propLogic25 _ _ _ fact503 Shared03.fact726 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact781 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic62 _ _ _ Shared00.fact1419 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact782 : ¬(T1Space (sp22)) :=
  propLogic82 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact783 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic82 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact784 : ¬(T2Space (sp22)) :=
  propLogic82 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact785 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic62 _ _ _ Shared00.fact1409 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact786 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic62 _ _ _ Shared00.fact1424 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact787 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic62 _ _ _ Shared00.fact1418 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact788 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic62 _ _ _ Shared00.fact1394 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact789 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic63 _ _ _ Shared02.fact305 Shared00.fact1416 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact790 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic62 _ _ _ Shared00.fact1397 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact791 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic62 _ _ _ Shared00.fact1399 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact792 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic63 _ _ _ Shared02.fact283 Shared00.fact1408 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact793 : CompactSpace (sp22) :=
  propLogic63 _ _ _ Shared02.fact274 Shared00.fact1403 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact794 : LocallyCompactSpace (sp22) :=
  propLogic63 _ _ _ Shared02.fact301 Shared00.fact1414 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact795 : PrespectralSpace (sp22) :=
  propLogic63 _ _ _ Shared02.fact278 Shared00.fact1405 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact796 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic63 _ _ _ Shared02.fact271 Shared00.fact1401 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact797 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic82 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact798 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic82 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact799 : ¬(Finite (sp22)) :=
  propLogic82 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact800 : ¬(Countable (sp22)) :=
  propLogic82 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact801 : FirstCountableTopology (sp22) :=
  propLogic63 _ _ _ Shared02.fact293 Shared00.fact1410 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact802 : ¬(SecondCountableTopology (sp22)) :=
  propLogic82 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact803 : ¬(BaireSpace (sp22)) :=
  propLogic62 _ _ _ Shared00.fact1398 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact804 : T0Space (sp22) :=
  propLogic63 _ _ _ Shared02.fact321 Shared00.fact1420 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact805 : TopologyByExample.TDSpace (sp15) :=
  propLogic63 _ _ _ Shared02.fact318 Shared00.fact802 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact806 : ¬(T1Space (sp15)) :=
  propLogic82 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact807 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic82 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact808 : ¬(T2Space (sp15)) :=
  propLogic82 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact809 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic62 _ _ _ Shared00.fact794 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact810 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic62 _ _ _ Shared00.fact806 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact811 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic62 _ _ _ Shared00.fact801 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact812 : AlexandrovDiscrete (sp15) :=
  propLogic63 _ _ _ fact582 Shared00.fact781 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact813 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic62 _ _ _ Shared00.fact799 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact814 : TopologyByExample.BSpace (sp15) :=
  propLogic63 _ _ _ Shared02.fact260 Shared00.fact783 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact815 : TopologyByExample.CSpace (sp15) :=
  propLogic63 _ _ _ Shared02.fact270 Shared00.fact787 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact816 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic63 _ _ _ Shared02.fact283 Shared00.fact792 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact817 : CompactSpace (sp15) :=
  propLogic63 _ _ _ Shared02.fact274 Shared00.fact790 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact818 : LocallyCompactSpace (sp15) :=
  propLogic63 _ _ _ Shared02.fact301 Shared00.fact798 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact819 : PrespectralSpace (sp15) :=
  propLogic63 _ _ _ Shared02.fact278 Shared00.fact791 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact820 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic63 _ _ _ Shared02.fact271 Shared00.fact789 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact821 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic82 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact822 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic82 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact823 : ¬(Finite (sp15)) :=
  propLogic82 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact824 : ¬(Countable (sp15)) :=
  propLogic82 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact825 : FirstCountableTopology (sp15) :=
  propLogic63 _ _ _ Shared02.fact293 Shared00.fact796 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact826 : ¬(SecondCountableTopology (sp15)) :=
  propLogic82 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact827 : ¬(BaireSpace (sp15)) :=
  propLogic62 _ _ _ Shared00.fact785 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact828 : T0Space (sp15) :=
  propLogic63 _ _ _ Shared02.fact321 Shared00.fact803 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact829 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic62 _ _ _ Shared03.fact1255 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact830 : ¬(T1Space (sp26)) :=
  propLogic82 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact831 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic82 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact832 : ¬(T2Space (sp26)) :=
  propLogic82 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact833 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic62 _ _ _ Shared03.fact1246 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact834 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic62 _ _ _ Shared03.fact1259 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact835 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic62 _ _ _ Shared03.fact1254 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact836 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic62 _ _ _ Shared03.fact1233 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact837 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic63 _ _ _ Shared02.fact305 Shared03.fact1252 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact838 : TopologyByExample.BSpace (sp26) :=
  propLogic63 _ _ _ Shared02.fact260 Shared03.fact1235 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact839 : TopologyByExample.CSpace (sp26) :=
  propLogic63 _ _ _ Shared02.fact270 Shared03.fact1238 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact840 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic63 _ _ _ Shared02.fact283 Shared03.fact1244 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact841 : CompactSpace (sp26) :=
  propLogic63 _ _ _ Shared02.fact274 Shared03.fact1242 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact842 : LocallyCompactSpace (sp26) :=
  propLogic63 _ _ _ Shared02.fact301 Shared03.fact1249 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact843 : PrespectralSpace (sp26) :=
  propLogic63 _ _ _ Shared02.fact278 Shared03.fact1243 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact844 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic63 _ _ _ Shared02.fact271 Shared03.fact1241 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact845 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic82 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact846 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic82 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact847 : ¬(Finite (sp26)) :=
  propLogic82 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact848 : ¬(Countable (sp26)) :=
  propLogic82 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact849 : FirstCountableTopology (sp26) :=
  propLogic63 _ _ _ Shared02.fact293 Shared03.fact1247 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact850 : ¬(SecondCountableTopology (sp26)) :=
  propLogic82 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact851 : ¬(BaireSpace (sp26)) :=
  propLogic62 _ _ _ Shared03.fact1236 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact852 : T0Space (sp26) :=
  propLogic63 _ _ _ Shared02.fact321 Shared03.fact1256 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact853 : TopologyByExample.TDSpace (sp54) :=
  propLogic25 _ _ _ Shared02.fact318 Shared03.fact809 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact854 : ¬(T1Space (sp54)) :=
  propLogic28 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact855 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic28 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact856 : ¬(T2Space (sp54)) :=
  propLogic28 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact857 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic21 _ _ _ Shared03.fact796 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact858 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic21 _ _ _ Shared03.fact1034 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact859 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic21 _ _ _ Shared03.fact1035 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact860 : AlexandrovDiscrete (sp54) :=
  propLogic25 _ _ _ fact582 Shared03.fact788 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact861 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic25 _ _ _ Shared02.fact305 Shared03.fact1251 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact862 : TopologyByExample.BSpace (sp54) :=
  propLogic25 _ _ _ Shared02.fact260 Shared03.fact1234 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact863 : TopologyByExample.CSpace (sp54) :=
  propLogic25 _ _ _ Shared02.fact270 Shared03.fact1237 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact864 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic25 _ _ _ Shared02.fact283 Shared03.fact790 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact865 : CompactSpace (sp54) :=
  propLogic25 _ _ _ Shared02.fact274 Shared03.fact784 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact866 : LocallyCompactSpace (sp54) :=
  propLogic25 _ _ _ Shared02.fact301 Shared03.fact789 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact867 : PrespectralSpace (sp54) :=
  propLogic25 _ _ _ Shared02.fact278 Shared03.fact786 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact868 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic25 _ _ _ Shared02.fact271 Shared03.fact1240 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact869 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic28 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact870 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic28 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact871 : ¬(Finite (sp54)) :=
  propLogic28 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact872 : ¬(Countable (sp54)) :=
  propLogic28 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact873 : FirstCountableTopology (sp54) :=
  propLogic25 _ _ _ Shared02.fact293 Shared03.fact1023 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact874 : ¬(SecondCountableTopology (sp54)) :=
  propLogic28 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact875 : ¬(BaireSpace (sp54)) :=
  propLogic21 _ _ _ Shared03.fact777 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact876 : T0Space (sp54) :=
  propLogic25 _ _ _ Shared02.fact321 Shared03.fact808 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact877 : TopologyByExample.TDSpace (sp62) :=
  propLogic24 _ _ _ Shared00.fact363 Shared03.fact367 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition878 : Nonempty TopologyByExample.ErdosSpace := by
  have h1754 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1754
private theorem fact879 : ¬(T1Space (sp62)) :=
  have _h1755 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1756 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic31 _ _ _ Shared03.fact368 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact880 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1759 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1760 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic74 _ _ _ Shared03.fact362 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact881 : ¬(T2Space (sp62)) :=
  have _h1763 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1764 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic31 _ _ _ Shared03.fact369 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact882 : TopologyByExample.DSpace (sp62) :=
  propLogic24 _ _ _ Shared00.fact355 Shared03.fact359 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact883 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic24 _ _ _ Shared00.fact366 Shared03.fact371 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact884 : TopologyByExample.SoberSpace (sp62) :=
  propLogic24 _ _ _ Shared03.fact398 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact885 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h1773 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1774 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic20 _ _ _ Shared00.fact337 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact886 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h1777 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1778 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic34 _ _ _ _ _ Shared00.fact364 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact887 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h1781 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1782 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic20 _ _ _ Shared00.fact340 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact888 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h1785 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1786 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic20 _ _ _ Shared00.fact349 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact889 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  have _h1789 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1790 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic20 _ _ _ Shared03.fact399 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact890 : ¬(CompactSpace (sp62)) :=
  have _h1793 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1794 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic20 _ _ _ Shared03.fact406 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact891 : ¬(LocallyCompactSpace (sp62)) :=
  have _h1797 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1798 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic66 _ _ _ Shared03.fact385 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact892 : ¬(PrespectralSpace (sp62)) :=
  have _h1801 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1802 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic20 _ _ _ Shared00.fact339 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact893 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h1805 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1806 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic70 _ _ _ _ _ Shared03.fact353 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact894 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h1809 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1810 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic20 _ _ _ Shared03.fact414 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact895 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1813 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1814 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic20 _ _ _ Shared03.fact375 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact896 : ¬(Finite (sp62)) :=
  have _h1817 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1818 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic20 _ _ _ Shared03.fact407 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact897 : ¬(Countable (sp62)) :=
  have _h1821 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1822 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic20 _ _ _ Shared03.fact401 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact898 : FirstCountableTopology (sp62) :=
  propLogic24 _ _ _ Shared03.fact409 Shared03.fact361 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact899 : SecondCountableTopology (sp62) :=
  propLogic24 _ _ _ Shared03.fact381 Shared03.fact364 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact900 : ¬(BaireSpace (sp62)) :=
  have _h1829 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1830 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic68 _ _ _ _ _ _ _ Shared03.fact391 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact901 : T0Space (sp62) :=
  propLogic24 _ _ _ Shared03.fact419 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact902 : TopologyByExample.TDSpace (sp67) :=
  propLogic26 _ _ Shared00.fact363 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact903 : ¬(T1Space (sp67)) :=
  have _h1837 : Nonempty TopologyByExample.ErdosSpace := condition878
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact904 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h1840 : Nonempty TopologyByExample.ErdosSpace := condition878
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact905 : ¬(T2Space (sp67)) :=
  have _h1843 : Nonempty TopologyByExample.ErdosSpace := condition878
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact906 : TopologyByExample.DSpace (sp67) :=
  propLogic26 _ _ Shared00.fact355 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact907 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic26 _ _ Shared00.fact366 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact908 : TopologyByExample.SoberSpace (sp67) :=
  propLogic26 _ _ Shared03.fact398 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact909 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic23 _ _ Shared00.fact337 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact910 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic23 _ _ Shared00.fact364 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ErdosSpace)))
private theorem fact911 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic23 _ _ Shared00.fact340 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact912 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic23 _ _ Shared00.fact349 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact913 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic23 _ _ Shared03.fact399 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact914 : CompactSpace (sp67) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact915 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic23 _ _ Shared03.fact385 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact916 : ¬(PrespectralSpace (sp67)) :=
  propLogic23 _ _ Shared00.fact339 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact917 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic26 _ _ Shared00.fact350 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact918 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic23 _ _ Shared03.fact414 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ErdosSpace)))
private theorem fact919 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h1872 : Nonempty TopologyByExample.ErdosSpace := condition878
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact920 : ¬(Finite (sp67)) :=
  propLogic23 _ _ Shared03.fact407 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact921 : ¬(Countable (sp67)) :=
  propLogic23 _ _ Shared03.fact401 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact922 : FirstCountableTopology (sp67) :=
  propLogic26 _ _ Shared03.fact409 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact923 : SecondCountableTopology (sp67) :=
  propLogic26 _ _ Shared03.fact381 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact924 : ¬(BaireSpace (sp67)) :=
  propLogic23 _ _ Shared03.fact391 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ErdosSpace)))
private theorem fact925 : T0Space (sp67) :=
  propLogic26 _ _ Shared03.fact419 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact926 : TopologyByExample.TDSpace (sp31) :=
  propLogic63 _ _ _ fact4 Shared02.fact714 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact927 : ¬(T1Space (sp31)) :=
  propLogic62 _ _ _ Shared02.fact717 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact928 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact702 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact929 : ¬(T2Space (sp31)) :=
  propLogic62 _ _ _ Shared02.fact718 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact930 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact698 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact931 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact719 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact932 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact712 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact933 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic82 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact934 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic82 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact935 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic82 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact936 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic82 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact937 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic63 _ _ _ fact28 Shared02.fact695 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact938 : CompactSpace (sp31) :=
  propLogic63 _ _ _ fact12 Shared02.fact688 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact939 : LocallyCompactSpace (sp31) :=
  propLogic63 _ _ _ fact27 Shared02.fact703 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact940 : PrespectralSpace (sp31) :=
  propLogic63 _ _ _ fact36 Shared02.fact691 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact941 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact686 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact942 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic82 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact943 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact720 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact944 : ¬(Finite (sp31)) :=
  propLogic82 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact945 : ¬(Countable (sp31)) :=
  propLogic82 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact946 : ¬(FirstCountableTopology (sp31)) :=
  propLogic82 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact947 : ¬(SecondCountableTopology (sp31)) :=
  propLogic82 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact948 : BaireSpace TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact949 : BaireSpace (sp31) :=
  propLogic63 _ _ _ fact948 Shared02.fact684 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact950 : T0Space (sp31) :=
  propLogic63 _ _ _ fact54 Shared02.fact715 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact951 : TopologyByExample.TDSpace (sp61) :=
  propLogic33 _ _ _ fact4 Shared03.fact124 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact952 : T1Space (sp61) :=
  propLogic33 _ _ _ fact3 Shared03.fact89 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition953 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h1941 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h1941
private theorem fact954 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1942 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1943 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic77 _ _ _ Shared03.fact713 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact955 : ¬(T2Space (sp61)) :=
  have _h1946 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1947 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact729 («conditional_rule.product-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact956 : TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact957 : TopologyByExample.DSpace (sp61) :=
  propLogic33 _ _ _ fact956 Shared03.fact90 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact958 : TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space :=
  propLogic39 _ _ _ fact34 fact54 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact959 : TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact958 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact960 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic33 _ _ _ fact959 Shared03.fact888 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact961 : TopologyByExample.SoberSpace (sp61) :=
  propLogic33 _ _ _ fact958 Shared03.fact887 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact962 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h1962 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1963 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact679 («conditional_rule.product-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact963 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h1966 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1967 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic83 _ _ _ _ _ Shared03.fact718 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact964 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1970 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1971 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact683 («conditional_rule.product-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact965 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1974 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1975 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact682 («conditional_rule.product-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact966 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic33 _ _ _ fact28 Shared03.fact76 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact967 : CompactSpace (sp61) :=
  propLogic33 _ _ _ fact12 Shared03.fact694 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact968 : LocallyCompactSpace (sp61) :=
  propLogic33 _ _ _ fact27 Shared03.fact75 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact969 : PrespectralSpace (sp61) :=
  propLogic33 _ _ _ fact36 Shared03.fact74 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact970 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h1986 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1987 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic97 _ _ _ _ _ Shared03.fact54 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact971 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1990 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1991 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact716 («conditional_rule.product-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact972 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1994 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1995 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact677 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact973 : ¬(Finite (sp61)) :=
  have _h1998 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1999 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact706 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact974 : ¬(Countable (sp61)) :=
  have _h2002 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h2003 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact702 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact975 : ¬(FirstCountableTopology (sp61)) :=
  have _h2006 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic17 _ _ fact50 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact976 : ¬(SecondCountableTopology (sp61)) :=
  have _h2009 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic17 _ _ fact14 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact977 : BaireSpace (sp61) :=
  have _h2012 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h2013 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic76 _ _ _ _ _ _ _ fact948 Shared03.fact75 Shared03.fact888 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact978 : T0Space (sp61) :=
  propLogic33 _ _ _ fact54 Shared03.fact131 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact979 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic62 _ _ _ Shared02.fact756 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact980 : ¬(T1Space (sp16)) :=
  propLogic82 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact981 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic82 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact982 : ¬(T2Space (sp16)) :=
  propLogic82 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact983 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic62 _ _ _ Shared02.fact744 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact984 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic62 _ _ _ Shared02.fact762 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact985 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic62 _ _ _ Shared02.fact754 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact986 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic62 _ _ _ Shared02.fact724 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact987 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic62 _ _ _ Shared02.fact752 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact988 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic62 _ _ _ Shared02.fact727 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact989 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic62 _ _ _ Shared02.fact734 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact990 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic63 _ _ _ Shared02.fact283 Shared02.fact741 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact991 : CompactSpace (sp16) :=
  propLogic63 _ _ _ Shared02.fact274 Shared02.fact738 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact992 : LocallyCompactSpace (sp16) :=
  propLogic63 _ _ _ Shared02.fact301 Shared02.fact751 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact993 : PrespectralSpace (sp16) :=
  propLogic63 _ _ _ Shared02.fact278 Shared02.fact739 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact994 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic63 _ _ _ Shared02.fact271 Shared02.fact736 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact995 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic82 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact996 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic82 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact997 : ¬(Finite (sp16)) :=
  propLogic82 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact998 : ¬(Countable (sp16)) :=
  propLogic82 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact999 : ¬(FirstCountableTopology (sp16)) :=
  propLogic62 _ _ _ Shared02.fact748 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1000 : ¬(SecondCountableTopology (sp16)) :=
  propLogic82 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1001 : BaireSpace (sp16) :=
  propLogic63 _ _ _ Shared02.fact267 Shared02.fact733 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1002 : T0Space (sp16) :=
  propLogic63 _ _ _ Shared02.fact321 Shared02.fact758 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1003 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic31 _ _ _ Shared03.fact960 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1004 : ¬(T1Space (sp55)) :=
  propLogic20 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1005 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic20 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1006 : ¬(T2Space (sp55)) :=
  propLogic20 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1007 : TopologyByExample.DSpace (sp55) :=
  propLogic58 _ _ _ Shared02.fact286 Shared03.fact953 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1008 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic58 _ _ _ Shared02.fact330 Shared03.fact945 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1009 : TopologyByExample.SoberSpace (sp55) :=
  propLogic58 _ _ _ Shared02.fact313 Shared03.fact944 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1010 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic31 _ _ _ Shared02.fact722 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1011 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic31 _ _ _ Shared02.fact835 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1012 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic31 _ _ _ Shared02.fact726 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1013 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic31 _ _ _ Shared02.fact725 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1014 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic58 _ _ _ Shared02.fact283 Shared03.fact950 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1015 : CompactSpace (sp55) :=
  propLogic58 _ _ _ Shared02.fact274 Shared02.fact737 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1016 : LocallyCompactSpace (sp55) :=
  propLogic58 _ _ _ Shared02.fact301 Shared03.fact943 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1017 : PrespectralSpace (sp55) :=
  propLogic58 _ _ _ Shared02.fact278 Shared03.fact942 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1018 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic58 _ _ _ Shared02.fact271 Shared01.fact1171 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1019 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic20 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1020 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic20 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1021 : ¬(Finite (sp55)) :=
  propLogic20 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1022 : ¬(Countable (sp55)) :=
  propLogic20 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1023 : ¬(FirstCountableTopology (sp55)) :=
  propLogic31 _ _ _ Shared03.fact955 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1024 : ¬(SecondCountableTopology (sp55)) :=
  propLogic20 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1025 : BaireSpace (sp55) :=
  propLogic58 _ _ _ Shared02.fact267 Shared01.fact1170 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1026 : T0Space (sp55) :=
  propLogic58 _ _ _ Shared02.fact321 Shared03.fact952 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1027 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1028 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic23 _ _ fact190 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1029 : Nonempty (sp68) := by
  have h2120 : Nonempty TopologyByExample.Telophase := condition204
  let : Nonempty TopologyByExample.Telophase := h2120
  have h2121 : Nonempty (WithDiscreteTopology ℝ) := condition205
  let : Nonempty (WithDiscreteTopology ℝ) := h2121
  have h2119 : Nonempty (sp68) := inferInstance
  exact h2119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1030 : Nonempty (sp40) := by
  have h2122 : Nonempty (sp68) := condition1029
  let : Nonempty (sp68) := h2122
  have h2118 : Nonempty (sp40) := inferInstance
  exact h2118
private theorem fact1031 : ¬(T1Space (sp14)) :=
  have _h2123 : Nonempty (sp40) := condition1030
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1032 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2126 : Nonempty (sp40) := condition1030
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1033 : ¬(T2Space (sp14)) :=
  have _h2129 : Nonempty (sp40) := condition1030
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1034 : TopologyByExample.DSpace (sp14) :=
  propLogic26 _ _ fact195 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1035 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic23 _ _ fact196 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1036 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic23 _ _ fact197 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1037 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic22 _ _ fact198 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1038 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic29 _ _ _ fact199 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1039 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic23 _ _ fact200 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1040 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic23 _ _ fact201 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1041 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic26 _ _ fact203 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1042 : ¬(CompactSpace (sp14)) :=
  propLogic23 _ _ fact207 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1043 : LocallyCompactSpace (sp14) :=
  propLogic26 _ _ fact209 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1044 : ¬(PrespectralSpace (sp14)) :=
  propLogic23 _ _ fact211 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1045 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic23 _ _ fact213 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1046 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic23 _ _ fact215 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1047 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2158 : Nonempty (sp40) := condition1030
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1048 : ¬(Finite (sp14)) :=
  propLogic23 _ _ fact217 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1049 : ¬(Countable (sp14)) :=
  propLogic23 _ _ fact219 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1050 : FirstCountableTopology (sp14) :=
  propLogic26 _ _ fact221 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1051 : ¬(SecondCountableTopology (sp14)) :=
  propLogic23 _ _ fact223 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1052 : BaireSpace (sp14) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1053 : T0Space (sp14) :=
  propLogic26 _ _ fact226 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1054 : TopologyByExample.TDSpace (sp68) :=
  propLogic24 _ _ _ Shared03.fact476 Shared01.fact593 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1055 : T1Space (sp68) :=
  propLogic24 _ _ _ Shared03.fact472 Shared03.fact1141 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1056 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h2177 : Nonempty TopologyByExample.Telophase := condition204
  have _h2178 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic66 _ _ _ Shared01.fact1559 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1057 : ¬(T2Space (sp68)) :=
  have _h2181 : Nonempty TopologyByExample.Telophase := condition204
  have _h2182 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic20 _ _ _ Shared01.fact1561 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1058 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic24 _ _ _ Shared01.fact1562 Shared02.fact862 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1059 : TopologyByExample.SoberSpace (sp68) :=
  propLogic24 _ _ _ Shared01.fact1560 Shared02.fact902 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1060 : ¬(AlexandrovDiscrete (sp68)) :=
  have _h2189 : Nonempty TopologyByExample.Telophase := condition204
  have _h2190 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic20 _ _ _ Shared01.fact1120 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1061 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  have _h2193 : Nonempty TopologyByExample.Telophase := condition204
  have _h2194 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic34 _ _ _ _ _ Shared01.fact1144 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1062 : ¬(TopologyByExample.BSpace (sp68)) :=
  have _h2197 : Nonempty TopologyByExample.Telophase := condition204
  have _h2198 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic20 _ _ _ Shared01.fact1119 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1063 : ¬(TopologyByExample.CSpace (sp68)) :=
  have _h2201 : Nonempty TopologyByExample.Telophase := condition204
  have _h2202 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic20 _ _ _ Shared01.fact1125 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1064 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h2205 : Nonempty TopologyByExample.Telophase := condition204
  have _h2206 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic20 _ _ _ Shared01.fact1563 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1065 : ¬(Finite (sp68)) :=
  have _h2209 : Nonempty TopologyByExample.Telophase := condition204
  have _h2210 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic31 _ _ _ Shared03.fact1117 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1066 : BaireSpace (sp68) :=
  have _h2213 : Nonempty TopologyByExample.Telophase := condition204
  have _h2214 : Nonempty (WithDiscreteTopology ℝ) := condition205
  propLogic64 _ _ _ _ _ _ _ Shared01.fact1558 Shared03.fact1123 Shared02.fact862 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1067 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic21 _ _ _ Shared00.fact1067 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1068 : ¬(T1Space (sp29)) :=
  propLogic28 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1069 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic28 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1070 : ¬(T2Space (sp29)) :=
  propLogic28 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1071 : TopologyByExample.DSpace (sp29) :=
  propLogic25 _ _ _ Shared02.fact286 Shared00.fact1053 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1072 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic25 _ _ _ Shared02.fact330 Shared00.fact1073 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1073 : TopologyByExample.SoberSpace (sp29) :=
  propLogic25 _ _ _ Shared02.fact313 Shared00.fact1066 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1074 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic21 _ _ _ Shared00.fact1028 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1075 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic21 _ _ _ Shared00.fact1063 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1076 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic21 _ _ _ Shared00.fact1031 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1077 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic21 _ _ _ Shared00.fact1038 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1078 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic25 _ _ _ Shared02.fact283 Shared00.fact1046 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1079 : CompactSpace (sp29) :=
  propLogic25 _ _ _ Shared02.fact274 Shared00.fact1042 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1080 : LocallyCompactSpace (sp29) :=
  propLogic25 _ _ _ Shared02.fact301 Shared00.fact1059 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1081 : ¬(PrespectralSpace (sp29)) :=
  propLogic21 _ _ _ Shared00.fact1043 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1082 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic21 _ _ _ Shared00.fact1040 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1083 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic28 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1084 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic28 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1085 : ¬(Finite (sp29)) :=
  propLogic28 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1086 : ¬(Countable (sp29)) :=
  propLogic28 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1087 : FirstCountableTopology (sp29) :=
  propLogic25 _ _ _ Shared02.fact293 Shared00.fact1057 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1088 : ¬(SecondCountableTopology (sp29)) :=
  propLogic28 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1089 : BaireSpace (sp29) :=
  propLogic25 _ _ _ Shared02.fact267 Shared00.fact1033 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1090 : T0Space (sp29) :=
  propLogic25 _ _ _ Shared02.fact321 Shared00.fact1069 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1091 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic82 _ _ _ Shared03.fact646 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1092 : ¬(T1Space (sp19)) :=
  propLogic62 _ _ _ Shared02.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1093 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic62 _ _ _ Shared02.fact1162 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1094 : ¬(T2Space (sp19)) :=
  propLogic62 _ _ _ Shared02.fact1176 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1095 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic62 _ _ _ Shared02.fact1156 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1096 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic62 _ _ _ Shared02.fact1177 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1097 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic62 _ _ _ Shared02.fact1171 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1098 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic82 _ _ _ Shared03.fact647 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1099 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic63 _ _ _ Shared03.fact1464 Shared02.fact1166 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1100 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic82 _ _ _ Shared03.fact651 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1101 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic82 _ _ _ Shared03.fact650 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1102 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic63 _ _ _ Shared03.fact665 Shared02.fact1153 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1103 : ¬(CompactSpace (sp19)) :=
  propLogic62 _ _ _ Shared02.fact1146 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1104 : LocallyCompactSpace (sp19) :=
  propLogic63 _ _ _ Shared03.fact655 Shared02.fact1163 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1105 : PrespectralSpace (sp19) :=
  propLogic63 _ _ _ Shared03.fact654 Shared02.fact1149 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1106 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic62 _ _ _ Shared02.fact1145 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1107 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic62 _ _ _ Shared02.fact1164 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1108 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic62 _ _ _ Shared02.fact1180 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1109 : ¬(Finite (sp19)) :=
  propLogic62 _ _ _ Shared02.fact1158 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1110 : ¬(Countable (sp19)) :=
  propLogic62 _ _ _ Shared02.fact1154 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1111 : FirstCountableTopology (sp19) :=
  propLogic63 _ _ _ Shared03.fact669 Shared02.fact1160 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1112 : ¬(SecondCountableTopology (sp19)) :=
  propLogic62 _ _ _ Shared02.fact1167 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1113 : BaireSpace (sp19) :=
  propLogic63 _ _ _ Shared03.fact1500 Shared02.fact1144 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1114 : T0Space (sp19) :=
  propLogic63 _ _ _ Shared03.fact645 Shared02.fact1172 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1115 : ¬(T1Space (sp50)) :=
  propLogic62 _ _ _ Shared02.fact909 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1116 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic62 _ _ _ Shared02.fact892 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1117 : ¬(T2Space (sp50)) :=
  propLogic62 _ _ _ Shared02.fact911 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1118 : TopologyByExample.DSpace (sp50) :=
  propLogic63 _ _ _ Shared02.fact1470 Shared02.fact886 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1119 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic63 _ _ _ Shared03.fact657 Shared02.fact913 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1120 : TopologyByExample.SoberSpace (sp50) :=
  propLogic63 _ _ _ Shared03.fact656 Shared02.fact903 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1121 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic62 _ _ _ Shared02.fact919 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1122 : ¬(Finite (sp50)) :=
  propLogic62 _ _ _ Shared02.fact887 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1123 : BaireSpace (sp50) :=
  propLogic63 _ _ _ Shared03.fact1500 Shared02.fact865 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1124 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic23 _ _ fact391 («conditional_rule.closed-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1125 : Nonempty (sp48) := by
  have h2335 : Nonempty (sp66) := condition412
  let : Nonempty (sp66) := h2335
  have h2336 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2336
  have h2334 : Nonempty (sp48) := inferInstance
  exact h2334
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1126 : Nonempty (sp8) := by
  have h2337 : Nonempty (sp48) := condition1125
  let : Nonempty (sp48) := h2337
  have h2333 : Nonempty (sp8) := inferInstance
  exact h2333
private theorem fact1127 : ¬(T1Space (sp2)) :=
  have _h2338 : Nonempty (sp8) := condition1126
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact1128 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h2341 : Nonempty (sp8) := condition1126
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact1129 : ¬(T2Space (sp2)) :=
  have _h2344 : Nonempty (sp8) := condition1126
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact1130 : TopologyByExample.DSpace (sp2) :=
  propLogic26 _ _ fact396 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1131 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic23 _ _ fact397 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1132 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic23 _ _ fact398 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1133 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic22 _ _ fact399 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1134 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic29 _ _ _ fact400 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1135 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic23 _ _ fact401 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1136 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic23 _ _ fact402 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1137 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic26 _ _ fact404 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1138 : CompactSpace (sp2) :=
  propLogic26 _ _ fact406 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1139 : LocallyCompactSpace (sp2) :=
  propLogic26 _ _ fact408 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1140 : PrespectralSpace (sp2) :=
  propLogic26 _ _ fact410 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1141 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic23 _ _ fact415 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1142 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic23 _ _ fact417 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1143 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h2373 : Nonempty (sp8) := condition1126
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact1144 : ¬(Finite (sp2)) :=
  propLogic23 _ _ fact419 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1145 : ¬(Countable (sp2)) :=
  propLogic23 _ _ fact421 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1146 : FirstCountableTopology (sp2) :=
  propLogic26 _ _ fact423 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1147 : ¬(SecondCountableTopology (sp2)) :=
  propLogic23 _ _ fact425 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1148 : BaireSpace (sp2) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1149 : T0Space (sp2) :=
  propLogic26 _ _ fact428 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1150 : TopologyByExample.TDSpace (sp9) :=
  propLogic26 _ _ fact429 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1151 : Nonempty (sp33) := by
  have h2391 : Nonempty (sp66) := condition412
  let : Nonempty (sp66) := h2391
  have h2390 : Nonempty (sp33) := inferInstance
  exact h2390
private theorem fact1152 : ¬(T1Space (sp9)) :=
  have _h2392 : Nonempty (sp33) := condition1151
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1153 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2395 : Nonempty (sp33) := condition1151
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1154 : ¬(T2Space (sp9)) :=
  have _h2398 : Nonempty (sp33) := condition1151
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1155 : TopologyByExample.DSpace (sp9) :=
  propLogic26 _ _ fact433 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1156 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic23 _ _ fact434 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1157 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic23 _ _ fact435 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1158 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic22 _ _ fact436 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1159 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic29 _ _ _ fact437 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1160 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic23 _ _ fact438 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1161 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic23 _ _ fact439 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1162 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic26 _ _ fact440 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1163 : CompactSpace (sp9) :=
  propLogic26 _ _ fact441 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1164 : LocallyCompactSpace (sp9) :=
  propLogic26 _ _ fact442 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1165 : PrespectralSpace (sp9) :=
  propLogic26 _ _ fact443 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1166 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic23 _ _ fact444 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1167 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic23 _ _ fact445 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1168 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2427 : Nonempty (sp33) := condition1151
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1169 : ¬(Finite (sp9)) :=
  propLogic23 _ _ fact447 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1170 : ¬(Countable (sp9)) :=
  propLogic23 _ _ fact448 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1171 : FirstCountableTopology (sp9) :=
  propLogic26 _ _ fact449 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1172 : ¬(SecondCountableTopology (sp9)) :=
  propLogic23 _ _ fact450 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1173 : BaireSpace (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1174 : T0Space (sp9) :=
  propLogic26 _ _ fact452 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1175 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic62 _ _ _ Shared00.fact739 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1176 : ¬(T1Space (sp20)) :=
  propLogic82 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1177 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic82 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1178 : ¬(T2Space (sp20)) :=
  propLogic82 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1179 : TopologyByExample.DSpace (sp20) :=
  propLogic63 _ _ _ Shared02.fact286 Shared00.fact731 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1180 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic63 _ _ _ Shared02.fact330 Shared00.fact742 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1181 : TopologyByExample.SoberSpace (sp20) :=
  propLogic63 _ _ _ Shared02.fact313 Shared00.fact738 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1182 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic62 _ _ _ Shared00.fact712 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1183 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic62 _ _ _ Shared00.fact737 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1184 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic62 _ _ _ Shared00.fact715 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1185 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic62 _ _ _ Shared00.fact722 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1186 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic63 _ _ _ Shared02.fact283 Shared00.fact729 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1187 : CompactSpace (sp20) :=
  propLogic63 _ _ _ Shared02.fact274 Shared00.fact726 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1188 : LocallyCompactSpace (sp20) :=
  propLogic63 _ _ _ Shared02.fact301 Shared00.fact735 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1189 : PrespectralSpace (sp20) :=
  propLogic63 _ _ _ Shared02.fact278 Shared00.fact727 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1190 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic62 _ _ _ Shared00.fact724 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1191 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic82 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1192 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic82 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1193 : ¬(Finite (sp20)) :=
  propLogic82 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1194 : ¬(Countable (sp20)) :=
  propLogic82 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1195 : FirstCountableTopology (sp20) :=
  propLogic63 _ _ _ Shared02.fact293 Shared00.fact734 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1196 : ¬(SecondCountableTopology (sp20)) :=
  propLogic82 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1197 : BaireSpace (sp20) :=
  propLogic63 _ _ _ Shared02.fact267 Shared00.fact721 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1198 : T0Space (sp20) :=
  propLogic63 _ _ _ Shared02.fact321 Shared00.fact741 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1199 : TopologyByExample.TDSpace (sp48) :=
  propLogic33 _ _ _ Shared02.fact318 Shared03.fact124 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1200 : ¬(T1Space (sp48)) :=
  have _h2492 : Nonempty (sp66) := condition412
  have _h2493 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic28 _ _ _ Shared02.fact324 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1201 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2496 : Nonempty (sp66) := condition412
  have _h2497 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic77 _ _ _ Shared03.fact713 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1202 : ¬(T2Space (sp48)) :=
  have _h2500 : Nonempty (sp66) := condition412
  have _h2501 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact729 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1203 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic33 _ _ _ Shared02.fact330 Shared03.fact888 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1204 : TopologyByExample.SoberSpace (sp48) :=
  propLogic33 _ _ _ Shared02.fact313 Shared03.fact887 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1205 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h2508 : Nonempty (sp66) := condition412
  have _h2509 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact679 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1206 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h2512 : Nonempty (sp66) := condition412
  have _h2513 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic83 _ _ _ _ _ Shared03.fact718 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1207 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h2516 : Nonempty (sp66) := condition412
  have _h2517 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact683 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1208 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h2520 : Nonempty (sp66) := condition412
  have _h2521 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact682 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1209 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2524 : Nonempty (sp66) := condition412
  have _h2525 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact677 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1210 : ¬(Finite (sp48)) :=
  have _h2528 : Nonempty (sp66) := condition412
  have _h2529 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic21 _ _ _ Shared03.fact706 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1211 : BaireSpace (sp48) :=
  have _h2532 : Nonempty (sp66) := condition412
  have _h2533 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition413
  propLogic76 _ _ _ _ _ _ _ Shared02.fact267 Shared03.fact75 Shared03.fact888 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1212 : TopologyByExample.TDSpace (sp63) :=
  propLogic25 _ _ _ fact456 Shared03.fact124 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1213 : T1Space (sp63) :=
  propLogic25 _ _ _ fact455 Shared03.fact89 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1214 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic21 _ _ _ Shared03.fact713 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1215 : ¬(T2Space (sp63)) :=
  propLogic21 _ _ _ Shared03.fact729 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1216 : TopologyByExample.DSpace (sp63) :=
  propLogic25 _ _ _ fact461 Shared03.fact90 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1217 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact770 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1218 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic25 _ _ _ fact1217 Shared03.fact888 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1219 : TopologyByExample.SoberSpace (sp63) :=
  propLogic25 _ _ _ fact491 Shared03.fact887 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1220 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic21 _ _ _ Shared03.fact679 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1221 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic21 _ _ _ Shared03.fact718 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1222 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic21 _ _ _ Shared03.fact683 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1223 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic21 _ _ _ Shared03.fact682 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1224 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic25 _ _ _ fact482 Shared03.fact76 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1225 : CompactSpace (sp63) :=
  propLogic25 _ _ _ fact478 Shared03.fact694 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1226 : LocallyCompactSpace (sp63) :=
  propLogic25 _ _ _ fact481 Shared03.fact75 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1227 : PrespectralSpace (sp63) :=
  propLogic25 _ _ _ fact488 Shared03.fact74 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1228 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  propLogic21 _ _ _ Shared03.fact54 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1229 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic21 _ _ _ Shared03.fact716 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1230 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic21 _ _ _ Shared03.fact677 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1231 : ¬(Finite (sp63)) :=
  propLogic21 _ _ _ Shared03.fact706 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1232 : ¬(Countable (sp63)) :=
  propLogic21 _ _ _ Shared03.fact702 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1233 : FirstCountableTopology (sp63) :=
  propLogic25 _ _ _ fact492 Shared03.fact711 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1234 : ¬(SecondCountableTopology (sp63)) :=
  propLogic28 _ _ _ fact466 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1235 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact478 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1236 : BaireSpace TopologyByExample.DoubleArrow :=
  propLogic24 _ _ _ fact1235 fact480 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1237 : BaireSpace (sp63) :=
  propLogic25 _ _ _ fact1236 Shared02.fact10 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1238 : T0Space (sp63) :=
  propLogic25 _ _ _ fact503 Shared03.fact131 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1239 : ¬(T1Space (sp45)) :=
  have _h2591 : Nonempty (sp66) := condition412
  have _h2592 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic28 _ _ _ Shared02.fact324 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1240 : ¬(T1Space (sp12)) :=
  propLogic62 _ _ _ fact1239 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1241 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2597 : Nonempty (sp66) := condition412
  have _h2598 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic113 _ _ _ Shared02.fact300 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1242 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic62 _ _ _ fact1241 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1243 : ¬(T2Space (sp45)) :=
  have _h2603 : Nonempty (sp66) := condition412
  have _h2604 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic28 _ _ _ Shared02.fact326 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1244 : ¬(T2Space (sp12)) :=
  propLogic62 _ _ _ fact1243 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1245 : TopologyByExample.DSpace (sp12) :=
  propLogic63 _ _ _ Shared02.fact1470 Shared02.fact801 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1246 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic63 _ _ _ Shared03.fact657 Shared02.fact807 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1247 : TopologyByExample.SoberSpace (sp12) :=
  propLogic63 _ _ _ Shared03.fact656 Shared02.fact805 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1248 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2615 : Nonempty (sp66) := condition412
  have _h2616 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic28 _ _ _ Shared02.fact331 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1249 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic62 _ _ _ fact1248 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1250 : ¬(Finite (sp45)) :=
  have _h2621 : Nonempty (sp66) := condition412
  have _h2622 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition534
  propLogic28 _ _ _ Shared02.fact288 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1251 : ¬(Finite (sp12)) :=
  propLogic62 _ _ _ fact1250 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1252 : BaireSpace (sp12) :=
  propLogic63 _ _ _ Shared03.fact1500 Shared02.fact797 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1253 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic21 _ _ _ Shared03.fact931 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1254 : ¬(T1Space (sp27)) :=
  propLogic28 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1255 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic28 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1256 : ¬(T2Space (sp27)) :=
  propLogic28 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1257 : TopologyByExample.DSpace (sp27) :=
  propLogic25 _ _ _ Shared02.fact286 Shared03.fact920 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1258 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic25 _ _ _ Shared02.fact330 Shared03.fact937 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1259 : TopologyByExample.SoberSpace (sp27) :=
  propLogic25 _ _ _ Shared02.fact313 Shared03.fact930 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1260 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic21 _ _ _ Shared03.fact911 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1261 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic25 _ _ _ Shared02.fact305 Shared03.fact928 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1262 : TopologyByExample.BSpace (sp27) :=
  propLogic25 _ _ _ Shared02.fact260 Shared03.fact912 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1263 : TopologyByExample.CSpace (sp27) :=
  propLogic25 _ _ _ Shared02.fact270 Shared03.fact914 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1264 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic25 _ _ _ Shared02.fact283 Shared03.fact918 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1265 : CompactSpace (sp27) :=
  propLogic25 _ _ _ Shared02.fact274 Shared03.fact916 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1266 : LocallyCompactSpace (sp27) :=
  propLogic25 _ _ _ Shared02.fact301 Shared03.fact926 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1267 : PrespectralSpace (sp27) :=
  propLogic25 _ _ _ Shared02.fact278 Shared03.fact917 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1268 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic21 _ _ _ Shared03.fact915 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1269 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic28 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1270 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic28 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1271 : ¬(Finite (sp27)) :=
  propLogic28 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1272 : ¬(Countable (sp27)) :=
  propLogic28 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1273 : FirstCountableTopology (sp27) :=
  propLogic25 _ _ _ Shared02.fact293 Shared03.fact923 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : ¬(SecondCountableTopology (sp27)) :=
  propLogic28 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : BaireSpace (sp27) :=
  propLogic25 _ _ _ Shared02.fact267 Shared03.fact913 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : T0Space (sp27) :=
  propLogic25 _ _ _ Shared02.fact321 Shared03.fact932 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic62 _ _ _ Shared02.fact1456 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1278 : ¬(T1Space (sp46)) :=
  propLogic62 _ _ _ Shared02.fact1457 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1279 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic62 _ _ _ Shared02.fact1454 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1280 : ¬(T2Space (sp46)) :=
  propLogic62 _ _ _ Shared02.fact1458 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1281 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic62 _ _ _ Shared02.fact1403 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1282 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic62 _ _ _ Shared02.fact1420 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1283 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic62 _ _ _ Shared02.fact1415 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1284 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic62 _ _ _ Shared02.fact1445 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1285 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic63 _ _ _ Shared03.fact1143 Shared02.fact1410 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1286 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic62 _ _ _ Shared02.fact1447 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1287 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic62 _ _ _ Shared02.fact1448 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1288 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic63 _ _ _ Shared03.fact1124 Shared02.fact1452 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1289 : ¬(CompactSpace (sp46)) :=
  propLogic82 _ _ _ Shared03.fact1118 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1290 : LocallyCompactSpace (sp46) :=
  propLogic63 _ _ _ Shared03.fact1123 Shared02.fact1455 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1291 : PrespectralSpace (sp46) :=
  propLogic63 _ _ _ Shared02.fact875 Shared02.fact1451 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1292 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic63 _ _ _ Shared03.fact1114 Shared02.fact1401 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1293 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic82 _ _ _ Shared03.fact1139 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1294 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic62 _ _ _ Shared02.fact1459 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1295 : ¬(Finite (sp46)) :=
  propLogic82 _ _ _ Shared03.fact1117 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1296 : ¬(Countable (sp46)) :=
  propLogic82 _ _ _ Shared03.fact1127 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1297 : FirstCountableTopology (sp46) :=
  propLogic63 _ _ _ Shared03.fact1130 Shared02.fact1406 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1298 : ¬(SecondCountableTopology (sp46)) :=
  propLogic82 _ _ _ Shared03.fact1147 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1299 : BaireSpace (sp46) :=
  propLogic63 _ _ _ Shared03.fact1097 Shared02.fact1396 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1300 : T0Space (sp46) :=
  propLogic63 _ _ _ Shared03.fact1150 Shared02.fact1418 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1301 : TopologyByExample.DSpace (sp65) :=
  propLogic25 _ _ _ Shared03.fact1142 Shared02.fact1470 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1302 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic25 _ _ _ Shared02.fact862 Shared03.fact657 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1303 : TopologyByExample.SoberSpace (sp65) :=
  propLogic25 _ _ _ Shared02.fact902 Shared03.fact656 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1304 : PrespectralSpace (sp65) :=
  propLogic25 _ _ _ Shared02.fact875 Shared03.fact654 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1305 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic25 _ _ _ Shared03.fact1114 Shared03.fact1528 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1306 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic62 _ _ _ Shared03.fact674 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1307 : ¬(T1Space (sp10)) :=
  propLogic82 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1308 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic82 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1309 : ¬(T2Space (sp10)) :=
  propLogic82 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1310 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic62 _ _ _ Shared03.fact667 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1311 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic62 _ _ _ Shared03.fact676 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1312 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic62 _ _ _ Shared03.fact673 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1313 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic62 _ _ _ Shared03.fact649 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1314 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic62 _ _ _ Shared03.fact672 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1315 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic62 _ _ _ Shared03.fact652 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1316 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic62 _ _ _ Shared03.fact659 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1317 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic63 _ _ _ Shared02.fact283 Shared03.fact666 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1318 : CompactSpace (sp10) :=
  propLogic63 _ _ _ Shared02.fact274 Shared03.fact663 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1319 : LocallyCompactSpace (sp10) :=
  propLogic63 _ _ _ Shared02.fact301 Shared03.fact671 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1320 : PrespectralSpace (sp10) :=
  propLogic63 _ _ _ Shared02.fact278 Shared03.fact664 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1321 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic63 _ _ _ Shared02.fact271 Shared03.fact661 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1322 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic82 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1323 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic82 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1324 : ¬(Finite (sp10)) :=
  propLogic82 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1325 : ¬(Countable (sp10)) :=
  propLogic82 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1326 : FirstCountableTopology (sp10) :=
  propLogic63 _ _ _ Shared02.fact293 Shared03.fact670 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1327 : ¬(SecondCountableTopology (sp10)) :=
  propLogic82 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1328 : BaireSpace (sp10) :=
  propLogic63 _ _ _ Shared02.fact267 Shared03.fact658 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1329 : T0Space (sp10) :=
  propLogic63 _ _ _ Shared02.fact321 Shared03.fact675 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1330 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic23 _ _ fact707 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1331 : Nonempty (sp35) := by
  have h2785 : Nonempty (sp66) := condition412
  let : Nonempty (sp66) := h2785
  have h2784 : Nonempty (sp35) := inferInstance
  exact h2784
private theorem fact1332 : ¬(T1Space (sp11)) :=
  have _h2786 : Nonempty (sp35) := condition1331
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1333 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2789 : Nonempty (sp35) := condition1331
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1334 : ¬(T2Space (sp11)) :=
  have _h2792 : Nonempty (sp35) := condition1331
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1335 : TopologyByExample.DSpace (sp11) :=
  propLogic26 _ _ fact711 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1336 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic23 _ _ fact712 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1337 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic23 _ _ fact713 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1338 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic22 _ _ fact714 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1339 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic29 _ _ _ fact715 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1340 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic23 _ _ fact716 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1341 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic23 _ _ fact717 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1342 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic26 _ _ fact718 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1343 : CompactSpace (sp11) :=
  propLogic26 _ _ fact719 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1344 : LocallyCompactSpace (sp11) :=
  propLogic26 _ _ fact720 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1345 : PrespectralSpace (sp11) :=
  propLogic26 _ _ fact721 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1346 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic26 _ _ fact722 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1347 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic23 _ _ fact723 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1348 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2821 : Nonempty (sp35) := condition1331
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1349 : ¬(Finite (sp11)) :=
  propLogic23 _ _ fact725 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1350 : ¬(Countable (sp11)) :=
  propLogic23 _ _ fact726 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1351 : FirstCountableTopology (sp11) :=
  propLogic26 _ _ fact727 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1352 : ¬(SecondCountableTopology (sp11)) :=
  propLogic23 _ _ fact728 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1353 : BaireSpace (sp11) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1354 : T0Space (sp11) :=
  propLogic26 _ _ fact730 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1355 : TopologyByExample.TDSpace (sp39) :=
  propLogic26 _ _ fact731 («conditional_rule.closed-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1356 : Nonempty (sp59) := by
  have h2839 : Nonempty (sp66) := condition412
  let : Nonempty (sp66) := h2839
  have h2838 : Nonempty (sp59) := inferInstance
  exact h2838
private theorem fact1357 : ¬(T1Space (sp39)) :=
  have _h2840 : Nonempty (sp59) := condition1356
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact1358 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h2843 : Nonempty (sp59) := condition1356
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact1359 : ¬(T2Space (sp39)) :=
  have _h2846 : Nonempty (sp59) := condition1356
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact1360 : TopologyByExample.DSpace (sp39) :=
  propLogic26 _ _ fact735 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1361 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic23 _ _ fact736 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1362 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic23 _ _ fact737 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1363 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic22 _ _ fact738 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1364 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic29 _ _ _ fact739 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1365 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic23 _ _ fact740 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1366 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic23 _ _ fact741 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1367 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic26 _ _ fact742 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1368 : CompactSpace (sp39) :=
  propLogic26 _ _ fact743 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1369 : LocallyCompactSpace (sp39) :=
  propLogic26 _ _ fact744 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1370 : PrespectralSpace (sp39) :=
  propLogic26 _ _ fact745 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1371 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic26 _ _ fact746 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1372 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic23 _ _ fact747 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1373 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h2875 : Nonempty (sp59) := condition1356
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1374 : ¬(Finite (sp39)) :=
  propLogic23 _ _ fact749 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1375 : ¬(Countable (sp39)) :=
  propLogic23 _ _ fact750 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1376 : FirstCountableTopology (sp39) :=
  propLogic26 _ _ fact751 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1377 : ¬(SecondCountableTopology (sp39)) :=
  propLogic23 _ _ fact752 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1378 : BaireSpace (sp39) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1379 : T0Space (sp39) :=
  propLogic26 _ _ fact754 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1380 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic21 _ _ _ Shared02.fact1456 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1381 : ¬(T1Space (sp17)) :=
  propLogic28 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1382 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic28 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1383 : ¬(T2Space (sp17)) :=
  propLogic28 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1384 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic21 _ _ _ Shared02.fact1403 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1385 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic21 _ _ _ Shared02.fact1420 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1386 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic21 _ _ _ Shared02.fact1415 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1387 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic21 _ _ _ Shared02.fact1445 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1388 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic25 _ _ _ Shared02.fact305 Shared02.fact1410 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1389 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic21 _ _ _ Shared02.fact1447 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1390 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic21 _ _ _ Shared02.fact1448 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1391 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic25 _ _ _ Shared02.fact283 Shared02.fact1452 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1392 : CompactSpace (sp17) :=
  propLogic25 _ _ _ Shared02.fact274 Shared02.fact1450 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1393 : LocallyCompactSpace (sp17) :=
  propLogic25 _ _ _ Shared02.fact301 Shared02.fact1455 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1394 : PrespectralSpace (sp17) :=
  propLogic25 _ _ _ Shared02.fact278 Shared02.fact1451 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1395 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic25 _ _ _ Shared02.fact271 Shared02.fact1401 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1396 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic28 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1397 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic28 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1398 : ¬(Finite (sp17)) :=
  propLogic28 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1399 : ¬(Countable (sp17)) :=
  propLogic28 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1400 : FirstCountableTopology (sp17) :=
  propLogic25 _ _ _ Shared02.fact293 Shared02.fact1406 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1401 : ¬(SecondCountableTopology (sp17)) :=
  propLogic28 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1402 : BaireSpace (sp17) :=
  propLogic25 _ _ _ Shared02.fact267 Shared02.fact1396 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1403 : T0Space (sp17) :=
  propLogic25 _ _ _ Shared02.fact321 Shared02.fact1418 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1404 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact646 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1405 : ¬(T1Space (sp47)) :=
  propLogic20 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1406 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic20 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1407 : ¬(T2Space (sp47)) :=
  propLogic20 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1408 : TopologyByExample.DSpace (sp47) :=
  propLogic58 _ _ _ Shared02.fact286 Shared02.fact1470 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1409 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic58 _ _ _ Shared02.fact330 Shared03.fact657 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1410 : TopologyByExample.SoberSpace (sp47) :=
  propLogic58 _ _ _ Shared02.fact313 Shared03.fact656 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1411 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic31 _ _ _ Shared03.fact647 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1412 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic58 _ _ _ Shared02.fact305 Shared03.fact1464 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1413 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact651 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1414 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact650 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1415 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic58 _ _ _ Shared02.fact283 Shared03.fact665 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1416 : CompactSpace (sp47) :=
  propLogic58 _ _ _ Shared02.fact274 Shared03.fact662 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1417 : LocallyCompactSpace (sp47) :=
  propLogic58 _ _ _ Shared02.fact301 Shared03.fact655 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1418 : PrespectralSpace (sp47) :=
  propLogic58 _ _ _ Shared02.fact278 Shared03.fact654 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1419 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic58 _ _ _ Shared02.fact271 Shared03.fact1528 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1420 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic20 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1421 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic20 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1422 : ¬(Finite (sp47)) :=
  propLogic20 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1423 : ¬(Countable (sp47)) :=
  propLogic20 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1424 : FirstCountableTopology (sp47) :=
  propLogic58 _ _ _ Shared02.fact293 Shared03.fact669 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1425 : ¬(SecondCountableTopology (sp47)) :=
  propLogic20 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1426 : BaireSpace (sp47) :=
  propLogic58 _ _ _ Shared02.fact267 Shared03.fact1500 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1427 : T0Space (sp47) :=
  propLogic58 _ _ _ Shared02.fact321 Shared03.fact645 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1428 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic62 _ _ _ Shared03.fact631 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1429 : ¬(T1Space (sp13)) :=
  propLogic82 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1430 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic82 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1431 : ¬(T2Space (sp13)) :=
  propLogic82 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1432 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic62 _ _ _ Shared03.fact612 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1433 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic62 _ _ _ Shared03.fact637 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1434 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic62 _ _ _ Shared03.fact630 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1435 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic62 _ _ _ Shared03.fact580 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1436 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic62 _ _ _ Shared03.fact626 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1437 : TopologyByExample.BSpace (sp13) :=
  propLogic63 _ _ _ Shared02.fact260 Shared03.fact584 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1438 : TopologyByExample.CSpace (sp13) :=
  propLogic63 _ _ _ Shared02.fact270 Shared03.fact593 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1439 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic63 _ _ _ Shared02.fact283 Shared03.fact607 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1440 : CompactSpace (sp13) :=
  propLogic63 _ _ _ Shared02.fact274 Shared03.fact600 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1441 : LocallyCompactSpace (sp13) :=
  propLogic63 _ _ _ Shared02.fact301 Shared03.fact625 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1442 : PrespectralSpace (sp13) :=
  propLogic63 _ _ _ Shared02.fact278 Shared03.fact603 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1443 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic63 _ _ _ Shared02.fact271 Shared03.fact597 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1444 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic82 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1445 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic82 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1446 : ¬(Finite (sp13)) :=
  propLogic82 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1447 : ¬(Countable (sp13)) :=
  propLogic82 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1448 : FirstCountableTopology (sp13) :=
  propLogic63 _ _ _ Shared02.fact293 Shared03.fact620 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1449 : ¬(SecondCountableTopology (sp13)) :=
  propLogic82 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1450 : BaireSpace (sp13) :=
  propLogic63 _ _ _ Shared02.fact267 Shared03.fact591 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1451 : T0Space (sp13) :=
  propLogic63 _ _ _ Shared02.fact321 Shared03.fact632 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1452 : TopologyByExample.TDSpace (sp42) :=
  propLogic25 _ _ _ Shared02.fact318 Shared02.fact713 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1453 : ¬(T1Space (sp42)) :=
  propLogic21 _ _ _ Shared03.fact633 («conditional_rule.sum-t1» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1454 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic21 _ _ _ Shared03.fact623 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1455 : ¬(T2Space (sp42)) :=
  propLogic21 _ _ _ Shared03.fact635 («conditional_rule.sum-t2» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1456 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic21 _ _ _ Shared03.fact611 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1457 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic21 _ _ _ Shared03.fact622 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1458 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic21 _ _ _ Shared03.fact629 («conditional_rule.sum-sober» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1459 : AlexandrovDiscrete (sp42) :=
  propLogic25 _ _ _ fact582 Shared03.fact581 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1460 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic21 _ _ _ Shared03.fact613 («conditional_rule.sum-scott» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1461 : TopologyByExample.BSpace (sp42) :=
  propLogic25 _ _ _ Shared02.fact260 Shared03.fact582 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1462 : TopologyByExample.CSpace (sp42) :=
  propLogic25 _ _ _ Shared02.fact270 Shared03.fact592 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1463 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic25 _ _ _ Shared02.fact283 Shared03.fact605 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1464 : CompactSpace (sp42) :=
  propLogic25 _ _ _ Shared02.fact274 Shared03.fact598 («conditional_rule.sum-compact» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1465 : LocallyCompactSpace (sp42) :=
  propLogic25 _ _ _ Shared02.fact301 Shared03.fact604 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1466 : PrespectralSpace (sp42) :=
  propLogic25 _ _ _ Shared02.fact278 Shared03.fact601 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1467 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic25 _ _ _ Shared02.fact271 Shared00.fact278 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1468 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1469 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic21 _ _ _ Shared03.fact643 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1470 : ¬(Finite (sp42)) :=
  propLogic21 _ _ _ Shared03.fact614 («conditional_rule.sum-finite» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1471 : ¬(Countable (sp42)) :=
  propLogic21 _ _ _ Shared03.fact609 («conditional_rule.sum-countable» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1472 : FirstCountableTopology (sp42) :=
  propLogic25 _ _ _ Shared02.fact293 Shared03.fact616 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1473 : ¬(SecondCountableTopology (sp42)) :=
  propLogic21 _ _ _ Shared03.fact627 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1474 : BaireSpace (sp42) :=
  propLogic25 _ _ _ Shared02.fact267 Shared03.fact585 («conditional_rule.sum-baire» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1475 : T0Space (sp42) :=
  propLogic25 _ _ _ Shared02.fact321 Shared03.fact621 («conditional_rule.sum-t0» (X := (sp66)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1476 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic21 _ _ _ Shared03.fact576 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1477 : ¬(T1Space (sp52)) :=
  propLogic28 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1478 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic28 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1479 : ¬(T2Space (sp52)) :=
  propLogic28 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1480 : TopologyByExample.DSpace (sp52) :=
  propLogic25 _ _ _ Shared02.fact286 Shared03.fact588 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1481 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic25 _ _ _ Shared02.fact330 Shared03.fact590 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1482 : TopologyByExample.SoberSpace (sp52) :=
  propLogic25 _ _ _ Shared02.fact313 Shared03.fact589 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1483 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic21 _ _ _ Shared03.fact577 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1484 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic25 _ _ _ Shared02.fact305 Shared03.fact1250 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1485 : TopologyByExample.BSpace (sp52) :=
  propLogic25 _ _ _ Shared02.fact260 Shared03.fact583 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1486 : TopologyByExample.CSpace (sp52) :=
  propLogic25 _ _ _ Shared02.fact270 Shared03.fact586 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1487 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic25 _ _ _ Shared02.fact283 Shared03.fact606 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1488 : CompactSpace (sp52) :=
  propLogic25 _ _ _ Shared02.fact274 Shared03.fact599 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1489 : LocallyCompactSpace (sp52) :=
  propLogic25 _ _ _ Shared02.fact301 Shared03.fact587 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1490 : PrespectralSpace (sp52) :=
  propLogic25 _ _ _ Shared02.fact278 Shared03.fact602 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1491 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic25 _ _ _ Shared02.fact271 Shared03.fact1239 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1492 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic28 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1493 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic28 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1494 : ¬(Finite (sp52)) :=
  propLogic28 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1495 : ¬(Countable (sp52)) :=
  propLogic28 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1496 : FirstCountableTopology (sp52) :=
  propLogic25 _ _ _ Shared02.fact293 Shared03.fact619 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1497 : ¬(SecondCountableTopology (sp52)) :=
  propLogic28 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1498 : BaireSpace (sp52) :=
  propLogic25 _ _ _ Shared02.fact267 Shared00.fact465 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1499 : T0Space (sp52) :=
  propLogic25 _ _ _ Shared02.fact321 Shared03.fact575 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1500 : TopologyByExample.TDSpace (sp49) :=
  propLogic25 _ _ _ Shared02.fact318 Shared01.fact643 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1501 : ¬(T1Space (sp49)) :=
  propLogic28 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1502 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1503 : ¬(T2Space (sp49)) :=
  propLogic28 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1504 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic21 _ _ _ Shared03.fact1309 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1505 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic21 _ _ _ Shared03.fact1321 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1506 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic21 _ _ _ Shared03.fact1322 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1507 : AlexandrovDiscrete (sp49) :=
  propLogic25 _ _ _ fact582 Shared03.fact1311 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1508 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic25 _ _ _ Shared02.fact305 Shared03.fact1512 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1509 : TopologyByExample.BSpace (sp49) :=
  propLogic25 _ _ _ Shared02.fact260 Shared01.fact624 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1510 : TopologyByExample.CSpace (sp49) :=
  propLogic25 _ _ _ Shared02.fact270 Shared01.fact626 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1511 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic25 _ _ _ Shared02.fact283 Shared02.fact1152 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1512 : CompactSpace (sp49) :=
  propLogic25 _ _ _ Shared02.fact274 Shared02.fact1191 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1513 : LocallyCompactSpace (sp49) :=
  propLogic25 _ _ _ Shared02.fact301 Shared02.fact1151 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1514 : PrespectralSpace (sp49) :=
  propLogic25 _ _ _ Shared02.fact278 Shared02.fact1148 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1515 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic25 _ _ _ Shared02.fact271 Shared02.fact1400 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1516 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1517 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1518 : ¬(Finite (sp49)) :=
  propLogic28 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1519 : ¬(Countable (sp49)) :=
  propLogic28 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1520 : FirstCountableTopology (sp49) :=
  propLogic25 _ _ _ Shared02.fact293 Shared03.fact1312 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1521 : ¬(SecondCountableTopology (sp49)) :=
  propLogic28 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1522 : BaireSpace (sp49) :=
  propLogic25 _ _ _ Shared02.fact267 Shared03.fact1304 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1523 : T0Space (sp49) :=
  propLogic25 _ _ _ Shared02.fact321 Shared03.fact1320 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1524 : TopologyByExample.DSpace Bool :=
  propLogic7 _ _ Shared02.fact316 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Bool)))
private theorem fact1525 : TopologyByExample.CoherentSpace Bool :=
  propLogic7 _ _ Shared02.fact276 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Bool)))
private theorem fact1526 : Countable Bool :=
  propLogic7 _ _ Shared02.fact257 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
private theorem fact1527 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic20 _ _ _ Shared01.fact1204 («conditional_rule.sum-t-d» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1528 : ¬(T1Space (sp0)) :=
  propLogic20 _ _ _ Shared01.fact1214 («conditional_rule.sum-t1» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1529 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact207 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1530 : ¬(T2Space (sp0)) :=
  propLogic31 _ _ _ Shared03.fact214 («conditional_rule.sum-t2» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1531 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic20 _ _ _ Shared01.fact1201 («conditional_rule.sum-d-space» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1532 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact216 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1533 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact211 («conditional_rule.sum-sober» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1534 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic31 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1535 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact209 («conditional_rule.sum-scott» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1536 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact194 («conditional_rule.sum-b-space» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1537 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact197 («conditional_rule.sum-c-space» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1538 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic58 _ _ _ Shared01.fact1190 Shared03.fact200 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1539 : ¬(CompactSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact199 («conditional_rule.sum-compact» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1540 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact196 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1541 : ¬(PrespectralSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact193 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1542 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact198 («conditional_rule.sum-coherent» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1543 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact208 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1544 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact217 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1545 : ¬(Finite (sp0)) :=
  propLogic31 _ _ _ Shared03.fact206 («conditional_rule.sum-finite» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1546 : Countable (sp0) :=
  propLogic58 _ _ _ Shared01.fact1197 Shared03.fact201 («conditional_rule.sum-countable» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1547 : ¬(FirstCountableTopology (sp0)) :=
  propLogic31 _ _ _ Shared03.fact191 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1548 : ¬(SecondCountableTopology (sp0)) :=
  propLogic31 _ _ _ Shared03.fact210 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1549 : BaireSpace (sp0) :=
  propLogic58 _ _ _ Shared01.fact1182 Shared03.fact195 («conditional_rule.sum-baire» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1550 : T0Space (sp0) :=
  propLogic58 _ _ _ Shared01.fact1211 Shared03.fact213 («conditional_rule.sum-t0» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp60)))
private theorem fact1551 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact471 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1552 : ¬(T1Space (sp1)) :=
  propLogic28 _ _ _ Shared01.fact476 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1553 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact455 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1554 : ¬(T2Space (sp1)) :=
  propLogic28 _ _ _ Shared01.fact477 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1555 : TopologyByExample.DSpace (sp1) :=
  propLogic25 _ _ _ Shared01.fact446 Shared03.fact203 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1556 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact480 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1557 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact468 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1558 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic28 _ _ _ Shared01.fact400 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1559 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1560 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact403 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1561 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact407 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1562 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic25 _ _ _ Shared01.fact430 Shared03.fact200 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1563 : ¬(CompactSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact417 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1564 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic21 _ _ _ Shared03.fact196 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1565 : ¬(PrespectralSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact421 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1566 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact411 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1567 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact459 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1568 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic28 _ _ _ Shared01.fact481 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1569 : ¬(Finite (sp1)) :=
  propLogic28 _ _ _ Shared01.fact449 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1570 : ¬(Countable (sp1)) :=
  propLogic28 _ _ _ Shared01.fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1571 : ¬(FirstCountableTopology (sp1)) :=
  propLogic28 _ _ _ Shared01.fact452 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1572 : ¬(SecondCountableTopology (sp1)) :=
  propLogic28 _ _ _ Shared01.fact465 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1573 : BaireSpace (sp1) :=
  propLogic25 _ _ _ Shared01.fact404 Shared03.fact195 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1574 : T0Space (sp1) :=
  propLogic25 _ _ _ Shared01.fact475 Shared03.fact213 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp60)))
private theorem fact1575 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic31 _ _ _ Shared03.fact576 («conditional_rule.sum-t-d» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1576 : ¬(T1Space (sp38)) :=
  propLogic31 _ _ _ Shared03.fact933 («conditional_rule.sum-t1» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1577 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic20 _ _ _ Shared03.fact207 («conditional_rule.sum-kc-space» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1578 : ¬(T2Space (sp38)) :=
  propLogic20 _ _ _ Shared03.fact214 («conditional_rule.sum-t2» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1579 : TopologyByExample.DSpace (sp38) :=
  propLogic58 _ _ _ Shared03.fact203 Shared03.fact588 («conditional_rule.sum-d-space» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1580 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic20 _ _ _ Shared03.fact216 («conditional_rule.sum-well-filtered» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1581 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic20 _ _ _ Shared03.fact211 («conditional_rule.sum-sober» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1582 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic20 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1583 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic20 _ _ _ Shared03.fact209 («conditional_rule.sum-scott» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1584 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic20 _ _ _ Shared03.fact194 («conditional_rule.sum-b-space» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1585 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic20 _ _ _ Shared03.fact197 («conditional_rule.sum-c-space» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1586 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic58 _ _ _ Shared03.fact200 Shared03.fact606 («conditional_rule.sum-core-compact» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1587 : ¬(CompactSpace (sp38)) :=
  propLogic20 _ _ _ Shared03.fact199 («conditional_rule.sum-compact» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1588 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic20 _ _ _ Shared03.fact196 («conditional_rule.sum-locally-compact» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1589 : ¬(PrespectralSpace (sp38)) :=
  propLogic20 _ _ _ Shared03.fact193 («conditional_rule.sum-compact-open-basis» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1590 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic20 _ _ _ Shared03.fact198 («conditional_rule.sum-coherent» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1591 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic20 _ _ _ Shared03.fact208 («conditional_rule.sum-noetherian» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1592 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic20 _ _ _ Shared03.fact217 («conditional_rule.sum-zero-dimensional» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1593 : ¬(Finite (sp38)) :=
  propLogic20 _ _ _ Shared03.fact206 («conditional_rule.sum-finite» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1594 : Countable (sp38) :=
  propLogic58 _ _ _ Shared03.fact201 Shared03.fact617 («conditional_rule.sum-countable» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1595 : ¬(FirstCountableTopology (sp38)) :=
  propLogic20 _ _ _ Shared03.fact191 («conditional_rule.sum-first-countable» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1596 : ¬(SecondCountableTopology (sp38)) :=
  propLogic20 _ _ _ Shared03.fact210 («conditional_rule.sum-second-countable» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1597 : BaireSpace (sp38) :=
  propLogic58 _ _ _ Shared03.fact195 Shared00.fact465 («conditional_rule.sum-baire» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1598 : T0Space (sp38) :=
  propLogic58 _ _ _ Shared03.fact213 Shared03.fact575 («conditional_rule.sum-t0» (X := (sp60)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1599 : TopologyByExample.TDSpace (sp36) :=
  propLogic58 _ _ _ Shared03.fact212 Shared01.fact643 («conditional_rule.sum-t-d» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1600 : ¬(T1Space (sp36)) :=
  propLogic31 _ _ _ Shared03.fact1326 («conditional_rule.sum-t1» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1601 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact207 («conditional_rule.sum-kc-space» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1602 : ¬(T2Space (sp36)) :=
  propLogic20 _ _ _ Shared03.fact214 («conditional_rule.sum-t2» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1603 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic31 _ _ _ Shared03.fact1309 («conditional_rule.sum-d-space» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1604 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact216 («conditional_rule.sum-well-filtered» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1605 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact211 («conditional_rule.sum-sober» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1606 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic20 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1607 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact209 («conditional_rule.sum-scott» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1608 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact194 («conditional_rule.sum-b-space» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1609 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact197 («conditional_rule.sum-c-space» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1610 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic58 _ _ _ Shared03.fact200 Shared02.fact1152 («conditional_rule.sum-core-compact» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1611 : ¬(CompactSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact199 («conditional_rule.sum-compact» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1612 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact196 («conditional_rule.sum-locally-compact» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1613 : ¬(PrespectralSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact193 («conditional_rule.sum-compact-open-basis» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1614 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact198 («conditional_rule.sum-coherent» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1615 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact208 («conditional_rule.sum-noetherian» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1616 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact217 («conditional_rule.sum-zero-dimensional» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1617 : ¬(Finite (sp36)) :=
  propLogic20 _ _ _ Shared03.fact206 («conditional_rule.sum-finite» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1618 : Countable (sp36) :=
  propLogic58 _ _ _ Shared03.fact201 Shared03.fact1307 («conditional_rule.sum-countable» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1619 : ¬(FirstCountableTopology (sp36)) :=
  propLogic20 _ _ _ Shared03.fact191 («conditional_rule.sum-first-countable» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1620 : ¬(SecondCountableTopology (sp36)) :=
  propLogic20 _ _ _ Shared03.fact210 («conditional_rule.sum-second-countable» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1621 : BaireSpace (sp36) :=
  propLogic58 _ _ _ Shared03.fact195 Shared03.fact1304 («conditional_rule.sum-baire» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1622 : T0Space (sp36) :=
  propLogic58 _ _ _ Shared03.fact213 Shared03.fact1320 («conditional_rule.sum-t0» (X := (sp60)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1623 : TopologyByExample.TDSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact127 Shared03.fact212 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1624 : ¬(T1Space (sp3)) :=
  propLogic28 _ _ _ Shared03.fact135 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1625 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact104 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1626 : ¬(T2Space (sp3)) :=
  propLogic28 _ _ _ Shared03.fact136 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1627 : TopologyByExample.DSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact93 Shared03.fact203 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1628 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact139 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1629 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact121 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1630 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic28 _ _ _ Shared03.fact38 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1631 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact112 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1632 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact47 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1633 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact53 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1634 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact79 Shared03.fact200 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1635 : ¬(CompactSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact62 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1636 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic21 _ _ _ Shared03.fact196 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1637 : ¬(PrespectralSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact65 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1638 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact59 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1639 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact108 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1640 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1641 : ¬(Finite (sp3)) :=
  propLogic28 _ _ _ Shared03.fact97 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1642 : ¬(Countable (sp3)) :=
  propLogic28 _ _ _ Shared03.fact84 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1643 : ¬(FirstCountableTopology (sp3)) :=
  propLogic28 _ _ _ Shared03.fact101 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1644 : ¬(SecondCountableTopology (sp3)) :=
  propLogic28 _ _ _ Shared03.fact116 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1645 : BaireSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact48 Shared03.fact195 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1646 : T0Space (sp3) :=
  propLogic25 _ _ _ Shared03.fact134 Shared03.fact213 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) (Y := (sp60)))
private theorem fact1647 : TopologyByExample.TDSpace (sp43) :=
  propLogic58 _ _ _ Shared03.fact212 Shared00.fact458 («conditional_rule.sum-t-d» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1648 : T1Space (sp43) :=
  propLogic58 _ _ _ Shared03.fact202 Shared00.fact452 («conditional_rule.sum-t1» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1649 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact207 («conditional_rule.sum-kc-space» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1650 : ¬(T2Space (sp43)) :=
  propLogic20 _ _ _ Shared03.fact214 («conditional_rule.sum-t2» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1651 : TopologyByExample.DSpace (sp43) :=
  propLogic58 _ _ _ Shared03.fact203 Shared00.fact453 («conditional_rule.sum-d-space» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1652 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact216 («conditional_rule.sum-well-filtered» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1653 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact211 («conditional_rule.sum-sober» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1654 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic20 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1655 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact209 («conditional_rule.sum-scott» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1656 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact194 («conditional_rule.sum-b-space» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1657 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact197 («conditional_rule.sum-c-space» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1658 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic31 _ _ _ Shared00.fact450 («conditional_rule.sum-core-compact» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1659 : ¬(CompactSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact199 («conditional_rule.sum-compact» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1660 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact196 («conditional_rule.sum-locally-compact» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1661 : ¬(PrespectralSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact193 («conditional_rule.sum-compact-open-basis» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1662 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact198 («conditional_rule.sum-coherent» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1663 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact208 («conditional_rule.sum-noetherian» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1664 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact217 («conditional_rule.sum-zero-dimensional» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1665 : ¬(Finite (sp43)) :=
  propLogic20 _ _ _ Shared03.fact206 («conditional_rule.sum-finite» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1666 : Countable (sp43) :=
  propLogic58 _ _ _ Shared03.fact201 Shared00.fact451 («conditional_rule.sum-countable» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1667 : ¬(FirstCountableTopology (sp43)) :=
  propLogic20 _ _ _ Shared03.fact191 («conditional_rule.sum-first-countable» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1668 : ¬(SecondCountableTopology (sp43)) :=
  propLogic20 _ _ _ Shared03.fact210 («conditional_rule.sum-second-countable» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1669 : BaireSpace (sp43) :=
  propLogic58 _ _ _ Shared03.fact195 Shared00.fact441 («conditional_rule.sum-baire» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1670 : T0Space (sp43) :=
  propLogic58 _ _ _ Shared03.fact213 Shared00.fact459 («conditional_rule.sum-t0» (X := (sp60)) (Y := (TopologyByExample.MetricFan)))
private theorem fact1671 : TopologyByExample.TDSpace (sp58) :=
  propLogic58 _ _ _ Shared03.fact212 Shared03.fact122 («conditional_rule.sum-t-d» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1672 : T1Space (sp58) :=
  propLogic58 _ _ _ Shared03.fact202 Shared03.fact498 («conditional_rule.sum-t1» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1673 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact207 («conditional_rule.sum-kc-space» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1674 : ¬(T2Space (sp58)) :=
  propLogic20 _ _ _ Shared03.fact214 («conditional_rule.sum-t2» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1675 : TopologyByExample.DSpace (sp58) :=
  propLogic58 _ _ _ Shared03.fact203 Shared03.fact86 («conditional_rule.sum-d-space» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1676 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact216 («conditional_rule.sum-well-filtered» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1677 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact211 («conditional_rule.sum-sober» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1678 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic20 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1679 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact209 («conditional_rule.sum-scott» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1680 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact194 («conditional_rule.sum-b-space» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1681 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact197 («conditional_rule.sum-c-space» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1682 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic58 _ _ _ Shared03.fact200 Shared03.fact69 («conditional_rule.sum-core-compact» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1683 : ¬(CompactSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact199 («conditional_rule.sum-compact» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1684 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact196 («conditional_rule.sum-locally-compact» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1685 : ¬(PrespectralSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact193 («conditional_rule.sum-compact-open-basis» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1686 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact198 («conditional_rule.sum-coherent» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1687 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact208 («conditional_rule.sum-noetherian» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1688 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact217 («conditional_rule.sum-zero-dimensional» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1689 : ¬(Finite (sp58)) :=
  propLogic20 _ _ _ Shared03.fact206 («conditional_rule.sum-finite» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1690 : ¬(Countable (sp58)) :=
  propLogic31 _ _ _ Shared03.fact82 («conditional_rule.sum-countable» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1691 : ¬(FirstCountableTopology (sp58)) :=
  propLogic20 _ _ _ Shared03.fact191 («conditional_rule.sum-first-countable» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1692 : ¬(SecondCountableTopology (sp58)) :=
  propLogic20 _ _ _ Shared03.fact210 («conditional_rule.sum-second-countable» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1693 : BaireSpace (sp58) :=
  propLogic58 _ _ _ Shared03.fact195 Shared03.fact487 («conditional_rule.sum-baire» (X := (sp60)) (Y := (ℝ × ℝ)))
private theorem fact1694 : T0Space (sp58) :=
  propLogic58 _ _ _ Shared03.fact213 Shared03.fact129 («conditional_rule.sum-t0» (X := (sp60)) (Y := (ℝ × ℝ)))
-- 10000000000111100000000: sum(fort-two-to-c, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact18, fact20, fact23, fact24, fact29, fact30, fact31, fact37, fact38, fact41, fact42, fact43, fact49, fact51, fact52, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (30721 : Nat).testBit i.val) :=
  Core.mk_realises 30721 (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact18) (dec_false fact20) (dec_false fact23) (dec_false fact24) (dec_true fact29) (dec_true fact30) (dec_true fact31) (dec_true fact37) (dec_false fact38) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact49) (dec_false fact51) (dec_false fact52) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30721 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact55, realises52⟩
-- 11001110000000010000000: sum(erdos-space, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (32883 : Nat).testBit i.val) :=
  Core.mk_realises 32883 (dec_true fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_true fact61) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32883 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact79, realises70⟩
-- 11001110000010010000000: sum(opc-arens-fort, one-point-compactification(erdos-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) := ⟨Shared02.fact1287, Shared02.fact1294, Shared02.fact1276, Shared02.fact1295, Shared02.fact1264, Shared02.fact1298, fact81, Shared02.fact1224, Shared02.fact1283, Shared02.fact1233, Shared02.fact1239, Shared02.fact1254, Shared02.fact1248, Shared02.fact1277, Shared02.fact1250, Shared02.fact1245, Shared02.fact1280, Shared02.fact1300, Shared02.fact1268, Shared02.fact1257, Shared02.fact1274, Shared02.fact1285, Shared02.fact1238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) = (fun i ↦ (36979 : Nat).testBit i.val) :=
  Core.mk_realises 36979 (dec_true Shared02.fact1287) (dec_true Shared02.fact1294) (dec_false Shared02.fact1276) (dec_false Shared02.fact1295) (dec_true Shared02.fact1264) (dec_true Shared02.fact1298) (dec_true fact81) (dec_false Shared02.fact1224) (dec_false Shared02.fact1283) (dec_false Shared02.fact1233) (dec_false Shared02.fact1239) (dec_false Shared02.fact1254) (dec_true Shared02.fact1248) (dec_false Shared02.fact1277) (dec_false Shared02.fact1250) (dec_true Shared02.fact1245) (dec_false Shared02.fact1280) (dec_false Shared02.fact1300) (dec_false Shared02.fact1268) (dec_false Shared02.fact1257) (dec_false Shared02.fact1274) (dec_false Shared02.fact1285) (dec_false Shared02.fact1238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36979 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))), inferInstance, Shared02.fact1293, realises85⟩
-- 11101110000010010000000: one-point-compactification(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (TopologyByExample.TDSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (T1Space (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.KCSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(T2Space (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(FirstCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(SecondCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(BaireSpace (OnePoint (TopologyByExample.ErdosSpace)))) := ⟨Shared03.fact416, Shared03.fact404, Shared03.fact410, Shared03.fact412, Shared03.fact405, Shared03.fact421, fact80, Shared03.fact380, Shared03.fact417, Shared03.fact388, Shared03.fact387, Shared03.fact400, Shared03.fact396, Shared03.fact386, Shared03.fact397, Shared03.fact395, Shared03.fact415, Shared03.fact422, Shared03.fact408, Shared03.fact402, Shared03.fact413, Shared03.fact418, Shared03.fact392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (OnePoint (TopologyByExample.ErdosSpace)) = (fun i ↦ (36983 : Nat).testBit i.val) :=
  Core.mk_realises 36983 (dec_true Shared03.fact416) (dec_true Shared03.fact404) (dec_true Shared03.fact410) (dec_false Shared03.fact412) (dec_true Shared03.fact405) (dec_true Shared03.fact421) (dec_true fact80) (dec_false Shared03.fact380) (dec_false Shared03.fact417) (dec_false Shared03.fact388) (dec_false Shared03.fact387) (dec_false Shared03.fact400) (dec_true Shared03.fact396) (dec_false Shared03.fact386) (dec_false Shared03.fact397) (dec_true Shared03.fact395) (dec_false Shared03.fact415) (dec_false Shared03.fact422) (dec_false Shared03.fact408) (dec_false Shared03.fact402) (dec_false Shared03.fact413) (dec_false Shared03.fact418) (dec_false Shared03.fact392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36983 : Nat).testBit i.val) :=
  ⟨(OnePoint (TopologyByExample.ErdosSpace)), inferInstance, Shared03.fact420, realises86⟩
-- 00000000000111110000000: sum(either-or, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63488 : Nat).testBit i.val) :=
  Core.mk_realises 63488 (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_true fact93) (dec_true fact94) (dec_true fact95) (dec_true fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63488 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact105, realises114⟩
-- 00001000000111110000000: sum(either-or, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63504 : Nat).testBit i.val) :=
  Core.mk_realises 63504 (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact117) (dec_true fact118) (dec_true fact119) (dec_true fact120) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact129, realises116⟩
-- 10001000000111110000000: sum(either-or, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (63505 : Nat).testBit i.val) :=
  Core.mk_realises 63505 (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_true fact142) (dec_true fact143) (dec_true fact144) (dec_true fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63505 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact153, realises117⟩
-- 11111110000000010100000: finite-support-ordinal-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T1Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T2Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) := ⟨fact156, fact155, fact157, fact154, fact158, fact159, fact160, fact163, fact164, fact170, fact169, fact171, fact172, fact168, fact173, fact174, fact175, fact176, fact177, fact179, fact182, fact185, fact188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow (TopologyByExample.FiniteSupportOrdinalPower.Space) = (fun i ↦ (163967 : Nat).testBit i.val) :=
  Core.mk_realises 163967 (dec_true fact156) (dec_true fact155) (dec_true fact157) (dec_true fact154) (dec_true fact158) (dec_true fact159) (dec_true fact160) (dec_false fact163) (dec_false fact164) (dec_false fact170) (dec_false fact169) (dec_false fact171) (dec_false fact172) (dec_false fact168) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact179) (dec_false fact182) (dec_false fact185) (dec_false fact188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (163967 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FiniteSupportOrdinalPower.Space), inferInstance, fact189, realises130⟩
-- 00001000000101000000100: sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness229 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact190, fact191, fact192, fact193, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact203, fact207, fact209, fact211, fact213, fact215, fact216, fact217, fact219, fact221, fact223, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises229 : Core.studyRow (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  Core.mk_realises 1058832 (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact203) (dec_false fact207) (dec_true fact209) (dec_false fact211) (dec_false fact213) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact219) (dec_true fact221) (dec_false fact223) (dec_false fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact226, realises229⟩
-- 00000000100101000000100: sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness232 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact227, fact228, fact229, fact230, Shared02.fact1337, Shared02.fact1357, Shared02.fact1353, fact231, Shared02.fact1347, fact232, fact234, fact236, fact237, fact239, fact240, Shared02.fact1335, fact241, fact242, fact243, fact244, Shared02.fact1343, Shared02.fact1349, fact245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises232 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  Core.mk_realises 1059072 (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false Shared02.fact1337) (dec_false Shared02.fact1357) (dec_false Shared02.fact1353) (dec_false fact231) (dec_true Shared02.fact1347) (dec_false fact232) (dec_false fact234) (dec_true fact236) (dec_false fact237) (dec_true fact239) (dec_false fact240) (dec_false Shared02.fact1335) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_true Shared02.fact1343) (dec_false Shared02.fact1349) (dec_false fact245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, Shared02.fact1356, realises232⟩
-- 00000000101101000000100: sum(real-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness234 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises234 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  Core.mk_realises 1060096 (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_true fact256) (dec_true fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow234 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact269, realises234⟩
-- 10000000000111000000100: sum(either-or, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  Core.mk_realises 1062913 (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_true fact281) (dec_true fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact293, realises236⟩
-- 00000000100111000000100: open-extension(sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness240 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) := ⟨fact294, fact297, fact298, fact299, Shared00.fact665, Shared00.fact706, Shared00.fact699, fact300, Shared00.fact690, fact301, fact302, fact303, Shared00.fact663, fact304, fact305, Shared00.fact662, fact306, fact307, fact308, fact309, Shared00.fact673, Shared00.fact697, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises240 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  Core.mk_realises 1063168 (dec_false fact294) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false Shared00.fact665) (dec_false Shared00.fact706) (dec_false Shared00.fact699) (dec_false fact300) (dec_true Shared00.fact690) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_true Shared00.fact663) (dec_true fact304) (dec_false fact305) (dec_false Shared00.fact662) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true Shared00.fact673) (dec_false Shared00.fact697) (dec_false fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow240 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, Shared00.fact704, realises240⟩
-- 00000000101111000000100: open-extension(sum(real-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness242 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact311, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises242 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1064192 : Nat).testBit i.val) :=
  Core.mk_realises 1064192 (dec_false fact311) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_true fact322) (dec_true fact323) (dec_true fact324) (dec_true fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow242 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064192 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact335, realises242⟩
-- 00000000100101100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness248 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact345, fact346, fact348, fact349, fact350, fact352, fact353, fact355, fact356, fact358, fact359, fact360, fact362, fact363, fact364, fact365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises248 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  Core.mk_realises 1075456 (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact345) (dec_true fact346) (dec_false fact348) (dec_false fact349) (dec_true fact350) (dec_false fact352) (dec_true fact353) (dec_true fact355) (dec_false fact356) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow248 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact366, realises248⟩
-- 10000000000111100000100: sum(either-or, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness254 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises254 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  Core.mk_realises 1079297 (dec_true fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_true fact378) (dec_true fact379) (dec_true fact380) (dec_true fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_true fact387) (dec_false fact388) (dec_false fact389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact390, realises254⟩
-- 00001000000111100000100: sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness255 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact391, fact392, fact393, fact394, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact404, fact406, fact408, fact410, fact415, fact417, fact418, fact419, fact421, fact423, fact425, fact426⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises255 : Core.studyRow (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  Core.mk_realises 1079312 (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact404) (dec_true fact406) (dec_true fact408) (dec_true fact410) (dec_false fact415) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact421) (dec_true fact423) (dec_false fact425) (dec_false fact426)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact428, realises255⟩
-- 10001000000111100000100: sum(either-or, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness256 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises256 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  Core.mk_realises 1079313 (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_true fact441) (dec_true fact442) (dec_true fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_true fact449) (dec_false fact450) (dec_false fact451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact452, realises256⟩
-- 11001000000111100000100: sum(double-arrow, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness257 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact457, fact458, fact459, fact460, fact462, fact463, fact464, fact470, fact472, fact475, fact476, fact483, fact484, fact485, fact489, fact490, fact495, fact496, fact498, fact499, fact500, fact501, fact502⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  Core.mk_realises 1079315 (dec_true fact457) (dec_true fact458) (dec_false fact459) (dec_false fact460) (dec_true fact462) (dec_false fact463) (dec_false fact464) (dec_false fact470) (dec_false fact472) (dec_false fact475) (dec_false fact476) (dec_true fact483) (dec_true fact484) (dec_true fact485) (dec_true fact489) (dec_false fact490) (dec_false fact495) (dec_false fact496) (dec_false fact498) (dec_false fact499) (dec_true fact500) (dec_false fact501) (dec_false fact502)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact504, realises257⟩
-- 00000000100111100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact514, fact516, fact518, fact520, fact523, fact525, fact528, fact531, fact533, fact537, fact538, fact539, fact542, fact544, fact546, fact547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  Core.mk_realises 1079552 (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact514) (dec_true fact516) (dec_false fact518) (dec_false fact520) (dec_true fact523) (dec_true fact525) (dec_true fact528) (dec_true fact531) (dec_false fact533) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact542) (dec_true fact544) (dec_false fact546) (dec_false fact547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact549, realises258⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_true fact558) (dec_true fact559) (dec_true fact560) (dec_true fact561) (dec_true fact562) (dec_true fact563) (dec_true fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact570) (dec_false fact571) (dec_false fact572)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact573, realises261⟩
-- 10000001111111100000100: sum(nat-upper-alexandrov, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact584, fact585, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  Core.mk_realises 1081217 (dec_true fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_true fact584) (dec_true fact585) (dec_true fact587) (dec_true fact588) (dec_true fact589) (dec_true fact590) (dec_true fact591) (dec_true fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_true fact598) (dec_false fact599) (dec_false fact600)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact601, realises262⟩
-- 00000000100101010000100: sum(either-or, sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact602, fact603, fact604, fact605, Shared00.fact606, Shared00.fact656, Shared00.fact644, fact606, Shared00.fact631, fact607, fact608, fact609, fact610, fact611, fact612, Shared00.fact601, fact613, fact614, fact615, fact616, Shared00.fact619, Shared00.fact638, fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises284 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  Core.mk_realises 1091840 (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false Shared00.fact606) (dec_false Shared00.fact656) (dec_false Shared00.fact644) (dec_false fact606) (dec_true Shared00.fact631) (dec_false fact607) (dec_false fact608) (dec_true fact609) (dec_false fact610) (dec_true fact611) (dec_false fact612) (dec_true Shared00.fact601) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_true Shared00.fact619) (dec_false Shared00.fact638) (dec_false fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, Shared00.fact653, realises284⟩
-- 00000000101101010000100: sum(either-or, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises286 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  Core.mk_realises 1092864 (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_true fact626) (dec_false fact627) (dec_true fact628) (dec_true fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_true fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_true fact638) (dec_false fact639) (dec_false fact640)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact641, realises286⟩
-- 00000000100111010000100: open-extension(sum(either-or, sum(real-scott, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness292 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact642, fact644, fact645, fact646, Shared00.fact607, Shared00.fact657, Shared00.fact645, fact647, Shared00.fact632, fact648, fact649, fact650, Shared00.fact603, fact651, fact652, Shared00.fact602, fact653, fact654, fact655, fact656, Shared00.fact620, Shared00.fact639, fact657⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises292 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  Core.mk_realises 1095936 (dec_false fact642) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false Shared00.fact607) (dec_false Shared00.fact657) (dec_false Shared00.fact645) (dec_false fact647) (dec_true Shared00.fact632) (dec_false fact648) (dec_false fact649) (dec_true fact650) (dec_true Shared00.fact603) (dec_true fact651) (dec_false fact652) (dec_true Shared00.fact602) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true Shared00.fact620) (dec_false Shared00.fact639) (dec_false fact657)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, Shared00.fact654, realises292⟩
-- 00000000101111010000100: open-extension(sum(either-or, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness294 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact658, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises294 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  Core.mk_realises 1096960 (dec_false fact658) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true fact667) (dec_false fact668) (dec_true fact669) (dec_true fact670) (dec_true fact671) (dec_true fact672) (dec_false fact673) (dec_true fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_true fact679) (dec_false fact680) (dec_false fact681)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact682, realises294⟩
-- 00000000100101110000100: sum(discrete-reals, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness300 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises300 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  Core.mk_realises 1108224 (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694) (dec_false fact695) (dec_true fact696) (dec_true fact697) (dec_true fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_true fact703) (dec_false fact704) (dec_false fact705)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow300 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact706, realises300⟩
-- 00001000000111110000100: sum(either-or, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness307 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises307 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  Core.mk_realises 1112080 (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_true fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718) (dec_true fact719) (dec_true fact720) (dec_true fact721) (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_true fact727) (dec_false fact728) (dec_false fact729)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact730, realises307⟩
-- 10001000000111110000100: sum(either-or, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness308 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises308 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  Core.mk_realises 1112081 (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_true fact742) (dec_true fact743) (dec_true fact744) (dec_true fact745) (dec_true fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_true fact751) (dec_false fact752) (dec_false fact753)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact754, realises308⟩
-- 11001000000111110000100: sum(double-arrow, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness309 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) := ⟨fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises309 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  Core.mk_realises 1112083 (dec_true fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_true fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_true fact767) (dec_true fact768) (dec_true fact769) (dec_true fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)), inferInstance, fact780, realises309⟩
-- 00000000100111110000100: sum(either-or, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness310 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises310 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  Core.mk_realises 1112320 (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_true fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_true fact793) (dec_true fact794) (dec_true fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact804, realises310⟩
-- 10000001011111110000100: sum(either-or, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness312 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises312 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  Core.mk_realises 1113729 (dec_true fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_true fact814) (dec_true fact815) (dec_true fact816) (dec_true fact817) (dec_true fact818) (dec_true fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact828, realises312⟩
-- 00000000111111110000100: sum(either-or, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness313 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises313 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  Core.mk_realises 1113856 (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_true fact837) (dec_true fact838) (dec_true fact839) (dec_true fact840) (dec_true fact841) (dec_true fact842) (dec_true fact843) (dec_true fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact852, realises313⟩
-- 10000001111111110000100: sum(either-or, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness314 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises314 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  Core.mk_realises 1113985 (dec_true fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_true fact860) (dec_true fact861) (dec_true fact862) (dec_true fact863) (dec_true fact864) (dec_true fact865) (dec_true fact866) (dec_true fact867) (dec_true fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow314 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact876, realises314⟩
-- 10001110000000000000110: product(erdos-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness329 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact877, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises329 : Core.studyRow ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  Core.mk_realises 3145841 (dec_true fact877) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_true fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898) (dec_true fact899) (dec_false fact900)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact901, realises329⟩
-- 11111110000000010000110: erdos-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness378 : (TopologyByExample.TDSpace TopologyByExample.ErdosSpace) ∧ (T1Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ErdosSpace) ∧ (T2Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ErdosSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(CompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ErdosSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace)) ∧ (¬(Finite TopologyByExample.ErdosSpace)) ∧ (¬(Countable TopologyByExample.ErdosSpace)) ∧ (FirstCountableTopology TopologyByExample.ErdosSpace) ∧ (SecondCountableTopology TopologyByExample.ErdosSpace) ∧ (¬(BaireSpace TopologyByExample.ErdosSpace)) := ⟨Shared00.fact363, Shared03.fact403, Shared00.fact338, Shared03.fact394, Shared00.fact355, Shared00.fact366, Shared03.fact398, Shared00.fact337, Shared00.fact364, Shared00.fact340, Shared00.fact349, Shared03.fact399, Shared03.fact406, Shared03.fact385, Shared00.fact339, Shared00.fact350, Shared03.fact414, Shared03.fact375, Shared03.fact407, Shared03.fact401, Shared03.fact409, Shared03.fact381, Shared03.fact391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises378 : Core.studyRow (TopologyByExample.ErdosSpace) = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  Core.mk_realises 3178623 (dec_true Shared00.fact363) (dec_true Shared03.fact403) (dec_true Shared00.fact338) (dec_true Shared03.fact394) (dec_true Shared00.fact355) (dec_true Shared00.fact366) (dec_true Shared03.fact398) (dec_false Shared00.fact337) (dec_false Shared00.fact364) (dec_false Shared00.fact340) (dec_false Shared00.fact349) (dec_false Shared03.fact399) (dec_false Shared03.fact406) (dec_false Shared03.fact385) (dec_false Shared00.fact339) (dec_true Shared00.fact350) (dec_false Shared03.fact414) (dec_false Shared03.fact375) (dec_false Shared03.fact407) (dec_false Shared03.fact401) (dec_true Shared03.fact409) (dec_true Shared03.fact381) (dec_false Shared03.fact391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosSpace), inferInstance, Shared03.fact419, realises378⟩
-- 10001110000010010000110: open-extension(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness385 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) := ⟨fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises385 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)) = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  Core.mk_realises 3182705 (dec_true fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_true fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_true fact923) (dec_false fact924)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)), inferInstance, fact925, realises385⟩
-- 10000000000111100000001: sum(fort-two-to-c, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness566 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact949⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises566 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  Core.mk_realises 4225025 (dec_true fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_true fact938) (dec_true fact939) (dec_true fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_true fact949)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow566 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact950, realises566⟩
-- 11001110000111100000001: product(fort-two-to-c, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness572 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact951, fact952, fact954, fact955, fact957, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises572 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  Core.mk_realises 4225139 (dec_true fact951) (dec_true fact952) (dec_false fact954) (dec_false fact955) (dec_true fact957) (dec_true fact960) (dec_true fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966) (dec_true fact967) (dec_true fact968) (dec_true fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_true fact977)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow572 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact978, realises572⟩
-- 00000000000111110000001: sum(either-or, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness647 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises647 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  Core.mk_realises 4257792 (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_true fact990) (dec_true fact991) (dec_true fact992) (dec_true fact993) (dec_true fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_true fact1001)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow647 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1002, realises647⟩
-- 00001110000111110000001: sum(either-or, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness652 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises652 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  Core.mk_realises 4257904 (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_true fact1007) (dec_true fact1008) (dec_true fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_true fact1014) (dec_true fact1015) (dec_true fact1016) (dec_true fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_true fact1025)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow652 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1026, realises652⟩
-- 11111110000111110100001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness672 : (TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (PrespectralSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (BaireSpace TopologyByExample.FortTwoToC.Space) := ⟨fact4, fact3, fact39, fact2, fact956, fact959, fact958, fact17, fact19, fact22, fact21, fact28, fact12, fact27, fact36, fact1027, fact40, fact35, fact15, fact48, fact50, fact14, fact948⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises672 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  Core.mk_realises 4388991 (dec_true fact4) (dec_true fact3) (dec_true fact39) (dec_true fact2) (dec_true fact956) (dec_true fact959) (dec_true fact958) (dec_false fact17) (dec_false fact19) (dec_false fact22) (dec_false fact21) (dec_true fact28) (dec_true fact12) (dec_true fact27) (dec_true fact36) (dec_true fact1027) (dec_false fact40) (dec_true fact35) (dec_false fact15) (dec_false fact48) (dec_false fact50) (dec_false fact14) (dec_true fact948)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow672 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact54, realises672⟩
-- 00001000000101000000101: closed-extension(sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness758 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1028, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises758 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  Core.mk_realises 5253136 (dec_false fact1028) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_true fact1041) (dec_false fact1042) (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_true fact1050) (dec_false fact1051) (dec_true fact1052)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow758 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1053, realises758⟩
-- 11001110000101000000101: product(telophase, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness762 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) := ⟨fact1054, fact1055, fact1056, fact1057, fact194, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact202, fact206, fact208, fact210, fact212, fact214, fact1064, fact1065, fact218, fact220, fact222, fact1066⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises762 : Core.studyRow ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  Core.mk_realises 5253235 (dec_true fact1054) (dec_true fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact194) (dec_true fact1058) (dec_true fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact202) (dec_false fact206) (dec_true fact208) (dec_false fact210) (dec_false fact212) (dec_false fact214) (dec_false fact1064) (dec_false fact1065) (dec_false fact218) (dec_true fact220) (dec_false fact222) (dec_true fact1066)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow762 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)), inferInstance, fact225, realises762⟩
-- 00001110000111000000101: sum(either-or, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness772 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises772 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  Core.mk_realises 5257328 (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_true fact1071) (dec_true fact1072) (dec_true fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_true fact1079) (dec_true fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_false fact1088) (dec_true fact1089)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow772 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1090, realises772⟩
-- 00000000100101100000101: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness787 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises787 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  Core.mk_realises 5269760 (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_true fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102) (dec_false fact1103) (dec_true fact1104) (dec_true fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_true fact1113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow787 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1114, realises787⟩
-- 00001110100101100000101: sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness788 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact336, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact344, Shared02.fact1346, fact347, fact233, fact235, fact351, fact238, fact354, Shared02.fact1334, fact357, fact1121, fact1122, fact361, Shared02.fact1342, Shared02.fact1348, fact1123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises788 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  Core.mk_realises 5269872 (dec_false fact336) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_true fact1118) (dec_true fact1119) (dec_true fact1120) (dec_false fact344) (dec_true Shared02.fact1346) (dec_false fact347) (dec_false fact233) (dec_true fact235) (dec_false fact351) (dec_true fact238) (dec_true fact354) (dec_false Shared02.fact1334) (dec_false fact357) (dec_false fact1121) (dec_false fact1122) (dec_false fact361) (dec_true Shared02.fact1342) (dec_false Shared02.fact1348) (dec_true fact1123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow788 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, Shared02.fact1355, realises788⟩
-- 00001000000111100000101: closed-extension(sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness797 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1124, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises797 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  Core.mk_realises 5273616 (dec_false fact1124) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_true fact1138) (dec_true fact1139) (dec_true fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146) (dec_false fact1147) (dec_true fact1148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow797 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1149, realises797⟩
-- 10001000000111100000101: closed-extension(sum(either-or, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness798 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1150, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises798 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  Core.mk_realises 5273617 (dec_true fact1150) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_true fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_true fact1162) (dec_true fact1163) (dec_true fact1164) (dec_true fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_true fact1173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow798 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1174, realises798⟩
-- 00001110000111100000101: sum(either-or, product(cantor-two-origins, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness799 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises799 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  Core.mk_realises 5273712 (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_true fact1179) (dec_true fact1180) (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_true fact1187) (dec_true fact1188) (dec_true fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_true fact1195) (dec_false fact1196) (dec_true fact1197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow799 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1198, realises799⟩
-- 10001110000111100000101: product(either-or, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness800 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1199, fact1200, fact1201, fact1202, fact395, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact403, fact405, fact407, fact409, fact414, fact416, fact1209, fact1210, fact420, fact422, fact424, fact1211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises800 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  Core.mk_realises 5273713 (dec_true fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_true fact395) (dec_true fact1203) (dec_true fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact403) (dec_true fact405) (dec_true fact407) (dec_true fact409) (dec_false fact414) (dec_false fact416) (dec_false fact1209) (dec_false fact1210) (dec_false fact420) (dec_true fact422) (dec_false fact424) (dec_true fact1211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow800 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact427, realises800⟩
-- 11001110000111100000101: sum(double-arrow, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness801 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1212, fact1213, fact1214, fact1215, fact1216, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises801 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  Core.mk_realises 5273715 (dec_true fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_true fact1218) (dec_true fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_true fact1225) (dec_true fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_true fact1233) (dec_false fact1234) (dec_true fact1237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow801 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1238, realises801⟩
-- 00001110100111100000101: sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness803 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact505, fact1240, fact1242, fact1244, fact1245, fact1246, fact1247, fact513, fact515, fact517, fact519, fact522, fact524, fact527, fact530, fact532, fact536, fact1249, fact1251, fact541, fact543, fact545, fact1252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises803 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  Core.mk_realises 5273968 (dec_false fact505) (dec_false fact1240) (dec_false fact1242) (dec_false fact1244) (dec_true fact1245) (dec_true fact1246) (dec_true fact1247) (dec_false fact513) (dec_true fact515) (dec_false fact517) (dec_false fact519) (dec_true fact522) (dec_true fact524) (dec_true fact527) (dec_true fact530) (dec_false fact532) (dec_false fact536) (dec_false fact1249) (dec_false fact1251) (dec_false fact541) (dec_true fact543) (dec_false fact545) (dec_true fact1252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow803 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact548, realises803⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_true fact1258) (dec_true fact1259) (dec_false fact1260) (dec_true fact1261) (dec_true fact1262) (dec_true fact1263) (dec_true fact1264) (dec_true fact1265) (dec_true fact1266) (dec_true fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_false fact1274) (dec_true fact1275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1276, realises807⟩
-- 10001111111111100000101: product(either-or, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness809 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact574, fact1239, fact1241, fact1243, Shared02.fact801, Shared02.fact807, Shared02.fact805, fact583, Shared02.fact803, fact586, Shared02.fact798, fact521, Shared02.fact800, fact526, fact529, Shared02.fact799, fact535, fact1248, fact1250, fact540, Shared02.fact802, Shared02.fact804, Shared02.fact797⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises809 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  Core.mk_realises 5275633 (dec_true fact574) (dec_false fact1239) (dec_false fact1241) (dec_false fact1243) (dec_true Shared02.fact801) (dec_true Shared02.fact807) (dec_true Shared02.fact805) (dec_true fact583) (dec_true Shared02.fact803) (dec_true fact586) (dec_true Shared02.fact798) (dec_true fact521) (dec_true Shared02.fact800) (dec_true fact526) (dec_true fact529) (dec_false Shared02.fact799) (dec_false fact535) (dec_false fact1248) (dec_false fact1250) (dec_false fact540) (dec_true Shared02.fact802) (dec_false Shared02.fact804) (dec_true Shared02.fact797)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow809 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared02.fact806, realises809⟩
-- 00000000100101110000101: sum(discrete-reals, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness855 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises855 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  Core.mk_realises 5302528 (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_false fact1289) (dec_true fact1290) (dec_true fact1291) (dec_true fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_true fact1299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow855 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1300, realises855⟩
-- 00001110100101110000101: sum(discrete-reals, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness856 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared01.fact1286, Shared01.fact1289, Shared01.fact1281, Shared01.fact1291, fact1301, fact1302, fact1303, Shared01.fact1264, Shared03.fact1511, Shared01.fact1267, Shared01.fact1270, Shared01.fact1275, Shared01.fact1271, Shared01.fact1282, fact1304, fact1305, Shared01.fact1283, Shared01.fact1294, Shared01.fact1277, Shared01.fact1276, Shared03.fact1508, Shared03.fact1515, Shared03.fact1501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises856 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  Core.mk_realises 5302640 (dec_false Shared01.fact1286) (dec_false Shared01.fact1289) (dec_false Shared01.fact1281) (dec_false Shared01.fact1291) (dec_true fact1301) (dec_true fact1302) (dec_true fact1303) (dec_false Shared01.fact1264) (dec_true Shared03.fact1511) (dec_false Shared01.fact1267) (dec_false Shared01.fact1270) (dec_true Shared01.fact1275) (dec_false Shared01.fact1271) (dec_true Shared01.fact1282) (dec_true fact1304) (dec_true fact1305) (dec_false Shared01.fact1283) (dec_false Shared01.fact1294) (dec_false Shared01.fact1277) (dec_false Shared01.fact1276) (dec_true Shared03.fact1508) (dec_false Shared03.fact1515) (dec_true Shared03.fact1501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow856 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared03.fact1519, realises856⟩
-- 00000000000111110000101: sum(either-or, product(closed-ray-omega-one, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness863 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises863 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  Core.mk_realises 5306368 (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_true fact1318) (dec_true fact1319) (dec_true fact1320) (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_true fact1328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow863 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1329, realises863⟩
-- 00001000000111110000101: closed-extension(sum(either-or, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness865 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1330, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises865 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  Core.mk_realises 5306384 (dec_false fact1330) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_true fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_true fact1342) (dec_true fact1343) (dec_true fact1344) (dec_true fact1345) (dec_true fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_true fact1351) (dec_false fact1352) (dec_true fact1353)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow865 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1354, realises865⟩
-- 10001000000111110000101: closed-extension(sum(either-or, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness866 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1355, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises866 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  Core.mk_realises 5306385 (dec_true fact1355) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_true fact1367) (dec_true fact1368) (dec_true fact1369) (dec_true fact1370) (dec_true fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_true fact1376) (dec_false fact1377) (dec_true fact1378)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow866 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1379, realises866⟩
-- 00000000100111110000101: sum(either-or, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness869 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises869 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  Core.mk_realises 5306624 (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_true fact1391) (dec_true fact1392) (dec_true fact1393) (dec_true fact1394) (dec_true fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_true fact1400) (dec_false fact1401) (dec_true fact1402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow869 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1403, realises869⟩
-- 00001110100111110000101: sum(either-or, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness870 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises870 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  Core.mk_realises 5306736 (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_true fact1409) (dec_true fact1410) (dec_false fact1411) (dec_true fact1412) (dec_false fact1413) (dec_false fact1414) (dec_true fact1415) (dec_true fact1416) (dec_true fact1417) (dec_true fact1418) (dec_true fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_true fact1424) (dec_false fact1425) (dec_true fact1426)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow870 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1427, realises870⟩
-- 00000000011111110000101: sum(either-or, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness871 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises871 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  Core.mk_realises 5307904 (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442) (dec_true fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_false fact1449) (dec_true fact1450)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow871 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1451, realises871⟩
-- 10000001011111110000101: sum(either-or, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness872 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises872 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  Core.mk_realises 5308033 (dec_true fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_false fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463) (dec_true fact1464) (dec_true fact1465) (dec_true fact1466) (dec_true fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_false fact1473) (dec_true fact1474)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow872 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1475, realises872⟩
-- 00001110111111110000101: sum(either-or, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness874 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises874 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  Core.mk_realises 5308272 (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_true fact1480) (dec_true fact1481) (dec_true fact1482) (dec_false fact1483) (dec_true fact1484) (dec_true fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488) (dec_true fact1489) (dec_true fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_false fact1497) (dec_true fact1498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow874 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1499, realises874⟩
-- 10000001111111110000101: sum(either-or, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness875 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises875 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  Core.mk_realises 5308289 (dec_true fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_true fact1507) (dec_true fact1508) (dec_true fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513) (dec_true fact1514) (dec_true fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_false fact1521) (dec_true fact1522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow875 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1523, realises875⟩
-- 10001111111111110000101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness876 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared02.fact318, Shared02.fact324, Shared02.fact300, Shared02.fact326, Shared02.fact286, Shared02.fact330, Shared02.fact313, fact582, Shared02.fact305, Shared02.fact260, Shared02.fact270, Shared02.fact283, Shared02.fact274, Shared02.fact301, Shared02.fact278, Shared02.fact271, Shared02.fact287, Shared02.fact331, Shared02.fact288, Shared02.fact285, Shared02.fact293, Shared02.fact307, Shared02.fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises876 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  Core.mk_realises 5308401 (dec_true Shared02.fact318) (dec_false Shared02.fact324) (dec_false Shared02.fact300) (dec_false Shared02.fact326) (dec_true Shared02.fact286) (dec_true Shared02.fact330) (dec_true Shared02.fact313) (dec_true fact582) (dec_true Shared02.fact305) (dec_true Shared02.fact260) (dec_true Shared02.fact270) (dec_true Shared02.fact283) (dec_true Shared02.fact274) (dec_true Shared02.fact301) (dec_true Shared02.fact278) (dec_true Shared02.fact271) (dec_false Shared02.fact287) (dec_false Shared02.fact331) (dec_false Shared02.fact288) (dec_false Shared02.fact285) (dec_true Shared02.fact293) (dec_false Shared02.fact307) (dec_true Shared02.fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow876 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, Shared02.fact321, realises876⟩
-- 11111110000111110100101: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness887 : (TopologyByExample.TDSpace TopologyByExample.DoubleArrow) ∧ (T1Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleArrow) ∧ (T2Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.SoberSpace TopologyByExample.DoubleArrow) ∧ (¬(AlexandrovDiscrete TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace TopologyByExample.DoubleArrow) ∧ (LocallyCompactSpace TopologyByExample.DoubleArrow) ∧ (PrespectralSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (¬(SecondCountableTopology TopologyByExample.DoubleArrow)) ∧ (BaireSpace TopologyByExample.DoubleArrow) := ⟨fact456, fact455, fact770, fact454, fact461, fact1217, fact491, fact469, fact471, fact474, fact473, fact482, fact478, fact481, fact488, fact771, fact494, fact487, fact497, fact493, fact492, fact466, fact1236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises887 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  Core.mk_realises 5437567 (dec_true fact456) (dec_true fact455) (dec_true fact770) (dec_true fact454) (dec_true fact461) (dec_true fact1217) (dec_true fact491) (dec_false fact469) (dec_false fact471) (dec_false fact474) (dec_false fact473) (dec_true fact482) (dec_true fact478) (dec_true fact481) (dec_true fact488) (dec_true fact771) (dec_false fact494) (dec_true fact487) (dec_false fact497) (dec_false fact493) (dec_true fact492) (dec_false fact466) (dec_true fact1236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow887 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, fact503, realises887⟩
-- 11111111111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1116 : (TopologyByExample.TDSpace Bool) ∧ (T1Space Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (T2Space Bool) ∧ (TopologyByExample.DSpace Bool) ∧ (TopologyByExample.WellFilteredSpace Bool) ∧ (TopologyByExample.SoberSpace Bool) ∧ (AlexandrovDiscrete Bool) ∧ (TopologyByExample.ScottTopologySpace Bool) ∧ (TopologyByExample.BSpace Bool) ∧ (TopologyByExample.CSpace Bool) ∧ (TopologyByExample.CoreCompactSpace Bool) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (PrespectralSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (TopologicalSpace.NoetherianSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (Finite Bool) ∧ (Countable Bool) ∧ (FirstCountableTopology Bool) ∧ (SecondCountableTopology Bool) ∧ (BaireSpace Bool) := ⟨Shared02.fact317, Shared02.fact316, Shared02.fact328, Shared02.fact311, fact1524, Shared02.fact329, Shared02.fact312, Shared02.fact258, Shared02.fact304, Shared02.fact259, Shared02.fact269, Shared02.fact282, Shared02.fact273, Shared02.fact281, Shared02.fact277, fact1525, Shared02.fact276, Shared02.fact335, Shared02.fact257, fact1526, Shared02.fact292, Shared02.fact291, Shared02.fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1116 : Core.studyRow (Bool) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared02.fact317) (dec_true Shared02.fact316) (dec_true Shared02.fact328) (dec_true Shared02.fact311) (dec_true fact1524) (dec_true Shared02.fact329) (dec_true Shared02.fact312) (dec_true Shared02.fact258) (dec_true Shared02.fact304) (dec_true Shared02.fact259) (dec_true Shared02.fact269) (dec_true Shared02.fact282) (dec_true Shared02.fact273) (dec_true Shared02.fact281) (dec_true Shared02.fact277) (dec_true fact1525) (dec_true Shared02.fact276) (dec_true Shared02.fact335) (dec_true Shared02.fact257) (dec_true fact1526) (dec_true Shared02.fact292) (dec_true Shared02.fact291) (dec_true Shared02.fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared02.fact320, realises1116⟩
-- 11001000000100000001001: duplicate-countable-branch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1190 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (¬(CompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) := ⟨Shared03.fact212, Shared03.fact202, Shared03.fact207, Shared03.fact214, Shared03.fact203, Shared03.fact216, Shared03.fact211, Shared03.fact192, Shared03.fact209, Shared03.fact194, Shared03.fact197, Shared03.fact200, Shared03.fact199, Shared03.fact196, Shared03.fact193, Shared03.fact198, Shared03.fact208, Shared03.fact217, Shared03.fact206, Shared03.fact201, Shared03.fact191, Shared03.fact210, Shared03.fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1190 : Core.studyRow (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) = (fun i ↦ (4720659 : Nat).testBit i.val) :=
  Core.mk_realises 4720659 (dec_true Shared03.fact212) (dec_true Shared03.fact202) (dec_false Shared03.fact207) (dec_false Shared03.fact214) (dec_true Shared03.fact203) (dec_false Shared03.fact216) (dec_false Shared03.fact211) (dec_false Shared03.fact192) (dec_false Shared03.fact209) (dec_false Shared03.fact194) (dec_false Shared03.fact197) (dec_true Shared03.fact200) (dec_false Shared03.fact199) (dec_false Shared03.fact196) (dec_false Shared03.fact193) (dec_false Shared03.fact198) (dec_false Shared03.fact208) (dec_false Shared03.fact217) (dec_false Shared03.fact206) (dec_true Shared03.fact201) (dec_false Shared03.fact191) (dec_false Shared03.fact210) (dec_true Shared03.fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4720659 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point), inferInstance, Shared03.fact213, realises1190⟩
-- 00000000000100000001001: sum(sum(closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1193 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (Countable (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1193 : Core.studyRow (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4720640 : Nat).testBit i.val) :=
  Core.mk_realises 4720640 (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_true fact1549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4720640 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1550, realises1193⟩
-- 00001000000100000000001: sum(closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1194 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1194 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4196368 : Nat).testBit i.val) :=
  Core.mk_realises 4196368 (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1574, realises1194⟩
-- 00001000000100000001001: sum(duplicate-countable-branch-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1196 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1196 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4720656 : Nat).testBit i.val) :=
  Core.mk_realises 4720656 (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4720656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1598, realises1196⟩
-- 10000000000100000001001: sum(duplicate-countable-branch-space, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1199 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1199 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4720641 : Nat).testBit i.val) :=
  Core.mk_realises 4720641 (dec_true fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_true fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_true fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4720641 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1622, realises1199⟩
-- 10001000000100000000001: sum(closed-extension(sum(plane, product(cofinite-reals, cantor-two-origins))), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1200 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1200 : Core.studyRow ((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4196369 : Nat).testBit i.val) :=
  Core.mk_realises 4196369 (dec_true fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_true fact1645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1646, realises1200⟩
-- 11001000000000000001001: sum(duplicate-countable-branch-space, metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1203 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan))) := ⟨fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1203 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)) = (fun i ↦ (4718611 : Nat).testBit i.val) :=
  Core.mk_realises 4718611 (dec_true fact1647) (dec_true fact1648) (dec_false fact1649) (dec_false fact1650) (dec_true fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_false fact1667) (dec_false fact1668) (dec_true fact1669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718611 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.MetricFan)), inferInstance, fact1670, realises1203⟩
-- 11001000000100000000001: sum(duplicate-countable-branch-space, plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1204 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ))) := ⟨fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1204 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)) = (fun i ↦ (4196371 : Nat).testBit i.val) :=
  Core.mk_realises 4196371 (dec_true fact1671) (dec_true fact1672) (dec_false fact1673) (dec_false fact1674) (dec_true fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_true fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196371 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (ℝ × ℝ)), inferInstance, fact1694, realises1204⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
