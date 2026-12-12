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
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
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
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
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
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp1 := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp2 := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp3 := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp4 := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp5 := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))
private noncomputable abbrev sp6 := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp7 := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp8 := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp9 := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp10 := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp11 := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))
private noncomputable abbrev sp12 := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp13 := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp14 := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp15 := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp16 := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp17 := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)
private noncomputable abbrev sp18 := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp19 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp20 := ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)
private noncomputable abbrev sp21 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp23 := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp24 := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)
private noncomputable abbrev sp25 := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp27 := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp28 := (TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp30 := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp31 := (TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp32 := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp33 := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp34 := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp35 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp37 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp38 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp39 := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp40 := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp41 := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp44 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp45 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp46 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))
private noncomputable abbrev sp48 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp49 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp50 := (TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp51 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp52 := (TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp53 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp54 := (TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp55 := (TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp56 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp57 := TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp58 := (TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp60 := (TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp61 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp62 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)
private noncomputable abbrev sp63 := (TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.Telophase)
private noncomputable abbrev sp65 := (CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.Tangora)
private noncomputable abbrev sp67 := (CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp68 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)
private noncomputable abbrev sp69 := (TopologyByExample.ErdosSpace) × (Prop)
private noncomputable abbrev sp70 := (ℚ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp71 := (TopologyByExample.Tangora) × (Prop)
private noncomputable abbrev sp72 := TopologyByExample.SmythPowerdomain ℚ
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic62 _ _ _ Shared00.fact1084 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp63)))
private theorem fact1 : ¬(T1Space (sp56)) :=
  propLogic62 _ _ _ Shared00.fact1086 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp63)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic62 _ _ _ Shared00.fact1082 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp63)))
private theorem fact3 : ¬(T2Space (sp56)) :=
  propLogic62 _ _ _ Shared00.fact1088 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp63)))
private theorem fact4 : TopologyByExample.DSpace (sp56) :=
  propLogic63 _ _ _ Shared02.fact995 Shared00.fact1079 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp63)))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic63 _ _ _ Shared02.fact1009 Shared00.fact1089 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp63)))
private theorem fact6 : TopologyByExample.SoberSpace (sp56) :=
  propLogic63 _ _ _ Shared03.fact1393 Shared00.fact1083 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty TopologyByExample.Telophase := by
  have h17 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition8 : Nonempty TopologyByExample.SpecRealSpace := by
  have h19 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h19
private theorem fact9 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h18 : Nonempty TopologyByExample.Telophase := condition7
  have _h20 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic21 _ _ _ Shared02.fact722 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact10 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic62 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp63)))
private theorem fact11 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h25 : Nonempty TopologyByExample.Telophase := condition7
  have _h26 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic83 _ _ _ _ _ Shared02.fact835 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic62 _ _ _ fact11 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp63)))
private theorem fact13 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h31 : Nonempty TopologyByExample.Telophase := condition7
  have _h32 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic21 _ _ _ Shared02.fact726 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic62 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp63)))
private theorem fact15 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h37 : Nonempty TopologyByExample.Telophase := condition7
  have _h38 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic21 _ _ _ Shared02.fact725 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic62 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp63)))
private theorem fact17 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic82 _ _ _ Shared03.fact1394 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp63)))
private theorem fact18 : ¬(CompactSpace (sp56)) :=
  propLogic82 _ _ _ Shared03.fact1410 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp63)))
private theorem fact19 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic82 _ _ _ Shared03.fact1389 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp63)))
private theorem fact20 : ¬(PrespectralSpace (sp63)) :=
  have _h49 : Nonempty TopologyByExample.Telophase := condition7
  have _h50 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic28 _ _ _ Shared02.fact928 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact21 : ¬(PrespectralSpace (sp56)) :=
  propLogic62 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp63)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic62 _ _ _ Shared00.fact1076 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp63)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h57 : Nonempty TopologyByExample.Telophase := condition7
  have _h58 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic28 _ _ _ Shared02.fact944 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic62 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp63)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h63 : Nonempty TopologyByExample.Telophase := condition7
  have _h64 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic21 _ _ _ Shared01.fact1177 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic62 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp63)))
private theorem fact27 : ¬(Finite (sp63)) :=
  have _h69 : Nonempty TopologyByExample.Telophase := condition7
  have _h70 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic21 _ _ _ Shared01.fact1172 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact28 : ¬(Finite (sp56)) :=
  propLogic62 _ _ _ fact27 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp63)))
private theorem fact29 : ¬(Countable (sp56)) :=
  propLogic62 _ _ _ Shared00.fact1078 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp63)))
private theorem fact30 : ¬(FirstCountableTopology (sp63)) :=
  have _h77 : Nonempty TopologyByExample.Telophase := condition7
  propLogic17 _ _ Shared03.fact955 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact31 : ¬(FirstCountableTopology (sp56)) :=
  propLogic62 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp63)))
private theorem fact32 : ¬(SecondCountableTopology (sp63)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition7
  propLogic17 _ _ Shared02.fact837 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact33 : ¬(SecondCountableTopology (sp56)) :=
  propLogic62 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp63)))
private theorem fact34 : ¬(BaireSpace (sp56)) :=
  propLogic82 _ _ _ Shared03.fact1381 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp63)))
private theorem fact35 : T0Space (sp56) :=
  propLogic63 _ _ _ Shared03.fact1419 Shared00.fact1085 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp63)))
private theorem fact36 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic21 _ _ _ Shared00.fact1084 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact37 : ¬(T1Space (sp44)) :=
  propLogic21 _ _ _ Shared00.fact1086 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact38 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic21 _ _ _ Shared00.fact1082 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact39 : ¬(T2Space (sp44)) :=
  propLogic21 _ _ _ Shared00.fact1088 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact975 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact41 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact983 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact42 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact984 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact43 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic21 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact44 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic21 _ _ _ fact11 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact45 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic21 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact46 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic21 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact47 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic33 _ _ _ Shared03.fact462 Shared03.fact950 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact48 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic25 _ _ _ Shared03.fact973 fact47 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact49 : ¬(CompactSpace (sp44)) :=
  propLogic28 _ _ _ Shared02.fact1372 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact50 : LocallyCompactSpace (sp63) :=
  propLogic33 _ _ _ Shared03.fact461 Shared03.fact943 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact51 : LocallyCompactSpace (sp44) :=
  propLogic25 _ _ _ Shared03.fact972 fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact52 : ¬(PrespectralSpace (sp44)) :=
  propLogic21 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact53 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic21 _ _ _ Shared00.fact1076 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact54 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic21 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact55 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic21 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact56 : ¬(Finite (sp44)) :=
  propLogic21 _ _ _ fact27 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact57 : ¬(Countable (sp44)) :=
  propLogic21 _ _ _ Shared00.fact1078 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact58 : ¬(FirstCountableTopology (sp44)) :=
  propLogic21 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact59 : ¬(SecondCountableTopology (sp44)) :=
  propLogic21 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact60 : ¬(BaireSpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact967 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact61 : T0Space (sp44) :=
  propLogic25 _ _ _ Shared03.fact982 Shared00.fact1085 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact62 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic62 _ _ _ Shared02.fact840 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact63 : ¬(T1Space (sp45)) :=
  propLogic62 _ _ _ Shared02.fact842 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact64 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic62 _ _ _ Shared02.fact833 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact65 : ¬(T2Space (sp45)) :=
  propLogic62 _ _ _ Shared02.fact843 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact66 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic62 _ _ _ Shared02.fact830 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact67 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic62 _ _ _ Shared02.fact844 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact68 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic62 _ _ _ Shared02.fact839 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact69 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic62 _ _ _ Shared02.fact819 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact70 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic62 _ _ _ Shared02.fact836 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact71 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic62 _ _ _ Shared02.fact820 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact72 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic62 _ _ _ Shared02.fact822 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact73 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic63 _ _ _ Shared03.fact462 Shared02.fact827 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact74 : CompactSpace (sp45) :=
  propLogic63 _ _ _ Shared02.fact926 Shared02.fact825 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact75 : LocallyCompactSpace (sp45) :=
  propLogic63 _ _ _ Shared03.fact461 Shared02.fact834 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact76 : ¬(PrespectralSpace (sp45)) :=
  propLogic82 _ _ _ Shared02.fact928 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic82 _ _ _ Shared02.fact924 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact78 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic82 _ _ _ Shared02.fact944 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic62 _ _ _ Shared02.fact845 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact80 : ¬(Finite (sp45)) :=
  propLogic62 _ _ _ Shared02.fact831 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact81 : ¬(Countable (sp45)) :=
  propLogic62 _ _ _ Shared02.fact829 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact82 : ¬(FirstCountableTopology (sp45)) :=
  propLogic62 _ _ _ Shared02.fact832 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact83 : ¬(SecondCountableTopology (sp45)) :=
  propLogic62 _ _ _ Shared02.fact838 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact84 : ¬(BaireSpace (sp45)) :=
  propLogic62 _ _ _ Shared02.fact821 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact85 : T0Space (sp45) :=
  propLogic63 _ _ _ Shared03.fact479 Shared02.fact841 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp60)))
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic62 _ _ _ Shared01.fact931 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact87 : ¬(T2Space (sp49)) :=
  propLogic62 _ _ _ Shared01.fact941 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact88 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic62 _ _ _ Shared01.fact942 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact89 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic62 _ _ _ Shared01.fact936 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact90 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic62 _ _ _ Shared01.fact915 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact91 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic62 _ _ _ Shared01.fact933 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact92 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic62 _ _ _ Shared01.fact916 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact93 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic62 _ _ _ Shared01.fact918 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact94 : LocallyCompactSpace (sp49) :=
  propLogic63 _ _ _ Shared03.fact461 Shared01.fact932 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact95 : ¬(PrespectralSpace (sp49)) :=
  propLogic82 _ _ _ Shared02.fact928 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact96 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic82 _ _ _ Shared02.fact924 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact97 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic82 _ _ _ Shared02.fact944 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact98 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic62 _ _ _ Shared01.fact943 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact99 : ¬(Finite (sp49)) :=
  propLogic62 _ _ _ Shared01.fact928 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact100 : ¬(FirstCountableTopology (sp49)) :=
  propLogic62 _ _ _ Shared01.fact930 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact101 : ¬(SecondCountableTopology (sp49)) :=
  propLogic62 _ _ _ Shared01.fact935 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
private theorem fact102 : ¬(BaireSpace (sp49)) :=
  propLogic62 _ _ _ Shared01.fact917 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition103 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h226 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition104 : Nonempty (sp54) := by
  have h225 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h225
  have h227 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h227
  have h224 : Nonempty (sp54) := inferInstance
  exact h224
private theorem fact105 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h228 : Nonempty (sp54) := condition104
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact106 : ¬(T2Space (sp36)) :=
  have _h231 : Nonempty (sp54) := condition104
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact107 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic23 _ _ Shared02.fact953 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact108 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic23 _ _ Shared02.fact948 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact109 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic23 _ _ Shared02.fact921 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact110 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic23 _ _ Shared02.fact946 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact111 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic23 _ _ Shared02.fact922 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact112 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic23 _ _ Shared02.fact923 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact113 : LocallyCompactSpace (sp54) :=
  propLogic33 _ _ _ Shared03.fact461 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact114 : LocallyCompactSpace (sp36) :=
  propLogic26 _ _ fact113 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact115 : ¬(PrespectralSpace (sp36)) :=
  propLogic23 _ _ Shared02.fact929 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact116 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic23 _ _ Shared02.fact925 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic23 _ _ Shared02.fact945 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h256 : Nonempty (sp54) := condition104
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact119 : ¬(Finite (sp36)) :=
  propLogic23 _ _ Shared02.fact942 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact120 : ¬(FirstCountableTopology (sp36)) :=
  propLogic23 _ _ Shared02.fact943 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact121 : ¬(SecondCountableTopology (sp36)) :=
  propLogic23 _ _ Shared02.fact947 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact122 : ¬(BaireSpace (sp54)) :=
  have _h266 : Nonempty TopologyByExample.Telophase := condition7
  have _h267 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic98 _ _ _ _ _ _ _ Shared03.fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact123 : ¬(BaireSpace (sp36)) :=
  propLogic23 _ _ fact122 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact124 : T1Space (sp54) :=
  propLogic33 _ _ _ Shared03.fact472 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h273 : Nonempty TopologyByExample.Telophase := condition7
  have _h274 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic77 _ _ _ Shared03.fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : ¬(T2Space (sp54)) :=
  have _h277 : Nonempty TopologyByExample.Telophase := condition7
  have _h278 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic21 _ _ _ Shared03.fact23 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h281 : Nonempty TopologyByExample.Telophase := condition7
  have _h282 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic21 _ _ _ Shared03.fact25 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact128 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic82 _ _ _ Shared03.fact960 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact129 : ¬(T1Space (sp35)) :=
  propLogic62 _ _ _ Shared00.fact776 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact130 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact761 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact131 : ¬(T2Space (sp35)) :=
  propLogic62 _ _ _ Shared00.fact778 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact132 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact755 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact133 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact779 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact134 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact770 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact135 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic62 _ _ _ Shared00.fact743 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact136 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact765 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact137 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact744 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact138 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact747 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact139 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic63 _ _ _ Shared03.fact950 Shared00.fact752 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact140 : CompactSpace (sp35) :=
  propLogic63 _ _ _ Shared02.fact737 Shared00.fact749 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact141 : LocallyCompactSpace (sp35) :=
  propLogic63 _ _ _ Shared03.fact943 Shared00.fact762 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact142 : PrespectralSpace (sp35) :=
  propLogic63 _ _ _ Shared03.fact942 Shared00.fact751 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact143 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact748 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact144 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact764 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact145 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact780 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact146 : ¬(Finite (sp35)) :=
  propLogic62 _ _ _ Shared00.fact757 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact147 : ¬(Countable (sp35)) :=
  propLogic62 _ _ _ Shared00.fact754 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact148 : ¬(FirstCountableTopology (sp35)) :=
  propLogic82 _ _ _ Shared03.fact955 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact149 : ¬(SecondCountableTopology (sp35)) :=
  propLogic82 _ _ _ Shared02.fact837 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact150 : ¬(BaireSpace (sp35)) :=
  propLogic62 _ _ _ Shared00.fact746 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact151 : T0Space (sp35) :=
  propLogic63 _ _ _ Shared03.fact952 Shared00.fact774 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact152 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic82 _ _ _ Shared03.fact960 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact153 : ¬(T1Space (sp46)) :=
  propLogic82 _ _ _ Shared02.fact1440 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact154 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic62 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact155 : ¬(T2Space (sp46)) :=
  propLogic62 _ _ _ Shared03.fact730 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact156 : TopologyByExample.DSpace (sp46) :=
  propLogic63 _ _ _ Shared03.fact953 Shared03.fact705 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact157 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic62 _ _ _ Shared03.fact731 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact158 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic62 _ _ _ Shared03.fact723 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact159 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic62 _ _ _ Shared03.fact681 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact160 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic62 _ _ _ Shared03.fact719 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact161 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic62 _ _ _ Shared03.fact684 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact162 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic62 _ _ _ Shared03.fact691 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact163 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic63 _ _ _ Shared03.fact950 Shared03.fact701 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact164 : CompactSpace (sp46) :=
  propLogic63 _ _ _ Shared02.fact737 Shared03.fact695 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact165 : LocallyCompactSpace (sp46) :=
  propLogic63 _ _ _ Shared03.fact943 Shared03.fact715 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact166 : PrespectralSpace (sp46) :=
  propLogic63 _ _ _ Shared03.fact942 Shared03.fact698 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact167 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic62 _ _ _ Shared03.fact692 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact168 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic62 _ _ _ Shared03.fact717 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact169 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic62 _ _ _ Shared03.fact732 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact170 : ¬(Finite (sp46)) :=
  propLogic62 _ _ _ Shared03.fact707 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact171 : ¬(Countable (sp46)) :=
  propLogic62 _ _ _ Shared03.fact703 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact172 : ¬(FirstCountableTopology (sp46)) :=
  propLogic82 _ _ _ Shared03.fact955 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact173 : ¬(SecondCountableTopology (sp46)) :=
  propLogic82 _ _ _ Shared02.fact837 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact174 : ¬(BaireSpace (sp46)) :=
  propLogic62 _ _ _ Shared03.fact690 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact175 : T0Space (sp46) :=
  propLogic63 _ _ _ Shared03.fact952 Shared03.fact727 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact176 : ¬(TopologyByExample.TDSpace (sp70)) :=
  propLogic21 _ _ _ Shared03.fact960 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact177 : ¬(T1Space (sp70)) :=
  propLogic21 _ _ _ Shared02.fact1440 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact178 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic21 _ _ _ Shared01.fact1173 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact179 : ¬(T2Space (sp70)) :=
  propLogic21 _ _ _ Shared01.fact1175 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact180 : TopologyByExample.DSpace (sp70) :=
  propLogic25 _ _ _ Shared02.fact995 Shared03.fact953 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact181 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic25 _ _ _ Shared02.fact1009 Shared03.fact945 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact182 : TopologyByExample.SoberSpace (sp70) :=
  propLogic25 _ _ _ Shared03.fact1393 Shared03.fact944 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact183 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic28 _ _ _ Shared00.fact1090 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact184 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic28 _ _ _ Shared00.fact1107 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact185 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic28 _ _ _ Shared00.fact1092 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact186 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic28 _ _ _ Shared00.fact1091 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact187 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact1394 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact188 : ¬(CompactSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact1410 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact189 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact1389 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact190 : ¬(PrespectralSpace (sp70)) :=
  propLogic28 _ _ _ Shared00.fact1096 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact191 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic25 _ _ _ Shared00.fact1094 Shared01.fact1171 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact192 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact1411 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic21 _ _ _ Shared01.fact1177 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact194 : ¬(Finite (sp70)) :=
  propLogic28 _ _ _ Shared03.fact1403 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact195 : ¬(Countable (sp70)) :=
  propLogic21 _ _ _ Shared02.fact828 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact196 : ¬(FirstCountableTopology (sp70)) :=
  propLogic21 _ _ _ Shared03.fact955 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact197 : ¬(SecondCountableTopology (sp70)) :=
  propLogic21 _ _ _ Shared02.fact837 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact198 : ¬(BaireSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact1381 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact199 : T0Space (sp70) :=
  propLogic25 _ _ _ Shared03.fact1419 Shared03.fact952 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact200 : T0Space Prop := inferInstance
private theorem fact201 : Finite Prop := inferInstance
private theorem fact202 : AlexandrovDiscrete Prop :=
  propLogic7 _ _ fact201 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact203 : TopologyByExample.TDSpace Prop :=
  propLogic35 _ _ _ fact200 fact202 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Prop)))
private theorem fact204 : TopologyByExample.TDSpace (sp68) :=
  propLogic33 _ _ _ Shared02.fact391 fact203 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact205 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition206 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := by
  have h435 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  exact h435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition207 : Nonempty Prop := by
  have h437 : Nonempty Prop := inferInstance
  exact h437
private theorem fact208 : ¬(T1Space (sp68)) :=
  have _h436 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h438 : Nonempty Prop := condition207
  propLogic21 _ _ _ fact205 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact209 : ¬(TopologyByExample.UniqueSequentialLimitsSpace Prop) :=
  propLogic3 _ _ fact205 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (Prop)))
private theorem fact210 : ¬(TopologyByExample.KCSpace Prop) :=
  propLogic1 _ _ fact209 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Prop)))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h445 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h446 : Nonempty Prop := condition207
  propLogic77 _ _ _ fact210 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact212 : ¬(T2Space Prop) :=
  propLogic3 _ _ fact205 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact213 : ¬(T2Space (sp68)) :=
  have _h451 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h452 : Nonempty Prop := condition207
  propLogic21 _ _ _ fact212 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact214 : TopologyByExample.SoberSpace Prop :=
  propLogic39 _ _ _ fact201 fact200 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (Prop)))
private theorem fact215 : TopologyByExample.WellFilteredSpace Prop :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Prop)))
private theorem fact216 : TopologyByExample.DSpace Prop :=
  propLogic24 _ _ _ fact200 fact215 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Prop)))
private theorem fact217 : TopologyByExample.DSpace (sp68) :=
  propLogic33 _ _ _ Shared02.fact412 fact216 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact218 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic33 _ _ _ Shared02.fact422 fact215 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact219 : TopologyByExample.SoberSpace (sp68) :=
  propLogic33 _ _ _ Shared02.fact407 fact214 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact220 : ¬(AlexandrovDiscrete (sp68)) :=
  have _h467 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h468 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared02.fact388 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact221 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  have _h471 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h472 : Nonempty Prop := condition207
  propLogic78 _ _ _ _ _ Shared02.fact417 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact222 : ¬(TopologyByExample.BSpace (sp68)) :=
  have _h475 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h476 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared02.fact393 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact223 : ¬(TopologyByExample.CSpace (sp68)) :=
  have _h479 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h480 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared02.fact392 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact224 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  have _h483 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h484 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared02.fact408 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact225 : ¬(CompactSpace (sp68)) :=
  have _h487 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h488 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared02.fact401 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact226 : ¬(LocallyCompactSpace (sp68)) :=
  have _h491 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h492 : Nonempty Prop := condition207
  propLogic113 _ _ _ Shared02.fact405 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact227 : ¬(PrespectralSpace (sp68)) :=
  have _h495 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h496 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared02.fact406 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact228 : TopologyByExample.CoherentSpace (sp68) :=
  have _h499 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h500 : Nonempty Prop := condition207
  propLogic146 _ _ _ _ _ Shared02.fact398 fact201 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact229 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  have _h503 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h504 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared02.fact416 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact230 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h507 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h508 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared02.fact423 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact231 : ¬(Finite (sp68)) :=
  have _h511 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h512 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared02.fact414 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact232 : ¬(Countable (sp68)) :=
  have _h515 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h516 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared02.fact411 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact233 : ¬(FirstCountableTopology (sp68)) :=
  have _h519 : Nonempty Prop := condition207
  propLogic17 _ _ Shared02.fact415 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact234 : ¬(SecondCountableTopology (sp68)) :=
  have _h522 : Nonempty Prop := condition207
  propLogic17 _ _ Shared02.fact418 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact235 : ¬(BaireSpace (sp68)) :=
  have _h525 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition206
  have _h526 : Nonempty Prop := condition207
  propLogic110 _ _ _ _ _ _ _ Shared02.fact396 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact236 : T0Space (sp68) :=
  propLogic33 _ _ _ Shared02.fact419 fact200 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact237 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact576 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact238 : ¬(T1Space (sp37)) :=
  propLogic28 _ _ _ Shared03.fact933 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact239 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact924 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact240 : ¬(T2Space (sp37)) :=
  propLogic28 _ _ _ Shared03.fact935 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact241 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
private theorem fact242 : T1Space TopologyByExample.Tangora :=
  propLogic7 _ _ fact241 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
private theorem fact243 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic7 _ _ fact242 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact244 : TopologyByExample.DSpace (sp58) :=
  propLogic33 _ _ _ fact243 Shared03.fact90 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact245 : TopologyByExample.DSpace (sp37) :=
  propLogic25 _ _ _ Shared03.fact588 fact244 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact246 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
private theorem fact247 : TopologyByExample.StronglyKCSpace TopologyByExample.Tangora :=
  propLogic7 _ _ fact246 (fun _ ↦ «conditional_rule.submetrizable-implies-strongly-kc» (X := (TopologyByExample.Tangora)))
private theorem fact248 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic7 _ _ fact247 (fun _ ↦ «conditional_rule.strongly-kc-implies-kc-space» (X := (TopologyByExample.Tangora)))
private theorem fact249 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic6 _ _ fact248 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact250 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic33 _ _ _ fact249 Shared03.fact888 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact251 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic25 _ _ _ Shared03.fact590 fact250 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact252 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic7 _ _ fact246 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
private theorem fact253 : T25Space TopologyByExample.Tangora :=
  propLogic6 _ _ fact252 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
private theorem fact254 : T2Space TopologyByExample.Tangora :=
  propLogic7 _ _ fact253 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
private theorem fact255 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic7 _ _ fact254 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
private theorem fact256 : TopologyByExample.SoberSpace (sp58) :=
  propLogic33 _ _ _ fact255 Shared03.fact887 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact257 : TopologyByExample.SoberSpace (sp37) :=
  propLogic25 _ _ _ Shared03.fact589 fact256 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact258 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic28 _ _ _ Shared03.fact577 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition259 : Nonempty TopologyByExample.Tangora := by
  have h572 : Nonempty TopologyByExample.Tangora := inferInstance
  exact h572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition260 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h574 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h574
private theorem fact261 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have _h573 : Nonempty TopologyByExample.Tangora := condition259
  have _h575 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic83 _ _ _ _ _ Shared03.fact718 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact262 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic21 _ _ _ fact261 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact263 : ¬(TopologyByExample.BSpace (sp58)) :=
  have _h580 : Nonempty TopologyByExample.Tangora := condition259
  have _h581 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic21 _ _ _ Shared03.fact683 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact264 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic21 _ _ _ fact263 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact265 : ¬(TopologyByExample.CSpace (sp58)) :=
  have _h586 : Nonempty TopologyByExample.Tangora := condition259
  have _h587 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic21 _ _ _ Shared03.fact682 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact266 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic21 _ _ _ fact265 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact267 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
private theorem fact268 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h595 : Nonempty TopologyByExample.Tangora := condition259
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
private theorem fact269 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic37 _ _ _ fact249 fact268 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Tangora)))
private theorem fact270 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic16 _ _ _ fact255 fact269 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact271 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  have _h599 : Nonempty TopologyByExample.Tangora := condition259
  have _h600 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic28 _ _ _ fact270 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact272 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic21 _ _ _ fact271 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact273 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
private theorem fact274 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
private theorem fact275 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact274 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
private theorem fact276 : ¬(CompactSpace (sp58)) :=
  have _h609 : Nonempty TopologyByExample.Tangora := condition259
  have _h610 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic28 _ _ _ fact275 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact277 : ¬(CompactSpace (sp37)) :=
  propLogic21 _ _ _ fact276 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact278 : ¬(LocallyCompactSpace (sp58)) :=
  have _h615 : Nonempty TopologyByExample.Tangora := condition259
  have _h616 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic113 _ _ _ fact269 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact279 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic21 _ _ _ fact278 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact280 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
private theorem fact281 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact280 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
private theorem fact282 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact281 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact283 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact282 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
private theorem fact284 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic4 _ _ _ fact248 fact283 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact285 : ¬(PrespectralSpace (sp58)) :=
  have _h629 : Nonempty TopologyByExample.Tangora := condition259
  have _h630 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic28 _ _ _ fact284 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact286 : ¬(PrespectralSpace (sp37)) :=
  propLogic21 _ _ _ fact285 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact287 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  have _h635 : Nonempty TopologyByExample.Tangora := condition259
  have _h636 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic97 _ _ _ _ _ Shared03.fact54 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact288 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic21 _ _ _ fact287 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact289 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  have _h641 : Nonempty TopologyByExample.Tangora := condition259
  have _h642 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic21 _ _ _ Shared03.fact716 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact290 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic21 _ _ _ fact289 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic28 _ _ _ Shared03.fact939 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact292 : ¬(Finite (sp37)) :=
  propLogic28 _ _ _ Shared03.fact921 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact293 : ¬(Countable (sp58)) :=
  have _h651 : Nonempty TopologyByExample.Tangora := condition259
  have _h652 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic21 _ _ _ Shared03.fact702 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact294 : ¬(Countable (sp37)) :=
  propLogic21 _ _ _ fact293 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact295 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
private theorem fact296 : FirstCountableTopology (sp58) :=
  propLogic33 _ _ _ fact295 Shared03.fact711 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact297 : FirstCountableTopology (sp37) :=
  propLogic25 _ _ _ Shared03.fact619 fact296 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact298 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
private theorem fact299 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic93 _ _ fact298 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact300 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact299 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
private theorem fact301 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic3 _ _ fact300 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
private theorem fact302 : ¬(SecondCountableTopology (sp58)) :=
  have _h667 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic17 _ _ fact301 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact303 : ¬(SecondCountableTopology (sp37)) :=
  propLogic21 _ _ _ fact302 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact304 : ¬(BaireSpace (sp58)) :=
  have _h672 : Nonempty TopologyByExample.Tangora := condition259
  have _h673 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic110 _ _ _ _ _ _ _ fact268 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact305 : ¬(BaireSpace (sp37)) :=
  propLogic21 _ _ _ fact304 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact306 : T0Space TopologyByExample.Tangora :=
  propLogic7 _ _ fact242 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
private theorem fact307 : T0Space (sp58) :=
  propLogic33 _ _ _ fact306 Shared03.fact131 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact308 : T0Space (sp37) :=
  propLogic25 _ _ _ Shared03.fact575 fact307 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact309 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic7 _ _ fact242 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact310 : TopologyByExample.TDSpace (sp55) :=
  propLogic33 _ _ _ fact309 Shared03.fact367 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition311 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h688 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h688
private theorem fact312 : ¬(T1Space (sp55)) :=
  have _h687 : Nonempty TopologyByExample.Tangora := condition259
  have _h689 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic21 _ _ _ Shared03.fact368 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact313 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h692 : Nonempty TopologyByExample.Tangora := condition259
  have _h693 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic77 _ _ _ Shared03.fact362 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact314 : ¬(T2Space (sp55)) :=
  have _h696 : Nonempty TopologyByExample.Tangora := condition259
  have _h697 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic21 _ _ _ Shared03.fact369 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact315 : TopologyByExample.DSpace (sp55) :=
  propLogic33 _ _ _ fact243 Shared03.fact359 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact316 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic33 _ _ _ fact249 Shared03.fact371 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact317 : TopologyByExample.SoberSpace (sp55) :=
  propLogic33 _ _ _ fact255 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact318 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
private theorem fact319 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact318 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
private theorem fact320 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic1 _ _ fact319 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
private theorem fact321 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h710 : Nonempty TopologyByExample.Tangora := condition259
  have _h711 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic28 _ _ _ fact320 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact322 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic38 _ _ _ fact309 fact320 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact323 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h716 : Nonempty TopologyByExample.Tangora := condition259
  have _h717 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic78 _ _ _ _ _ fact322 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact324 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic38 _ _ _ fact309 fact320 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact325 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact324 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact326 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h724 : Nonempty TopologyByExample.Tangora := condition259
  have _h725 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic28 _ _ _ fact325 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact327 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h728 : Nonempty TopologyByExample.Tangora := condition259
  have _h729 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic28 _ _ _ fact324 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact328 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  have _h732 : Nonempty TopologyByExample.Tangora := condition259
  have _h733 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic28 _ _ _ fact270 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact329 : ¬(CompactSpace (sp55)) :=
  have _h736 : Nonempty TopologyByExample.Tangora := condition259
  have _h737 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic28 _ _ _ fact275 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact330 : ¬(LocallyCompactSpace (sp55)) :=
  have _h740 : Nonempty TopologyByExample.Tangora := condition259
  have _h741 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic113 _ _ _ fact269 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact331 : ¬(PrespectralSpace (sp55)) :=
  have _h744 : Nonempty TopologyByExample.Tangora := condition259
  have _h745 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic28 _ _ _ fact284 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact332 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h748 : Nonempty TopologyByExample.Tangora := condition259
  have _h749 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic97 _ _ _ _ _ Shared03.fact353 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact333 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h752 : Nonempty TopologyByExample.Tangora := condition259
  have _h753 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic21 _ _ _ Shared03.fact363 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact334 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h756 : Nonempty TopologyByExample.Tangora := condition259
  have _h757 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic21 _ _ _ Shared03.fact372 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact335 : ¬(Finite (sp55)) :=
  have _h760 : Nonempty TopologyByExample.Tangora := condition259
  have _h761 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic21 _ _ _ Shared03.fact360 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact336 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
private theorem fact337 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic93 _ _ fact336 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact338 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic3 _ _ fact337 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
private theorem fact339 : ¬(Countable (sp55)) :=
  have _h768 : Nonempty TopologyByExample.Tangora := condition259
  have _h769 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic28 _ _ _ fact338 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact340 : FirstCountableTopology (sp55) :=
  propLogic33 _ _ _ fact295 Shared03.fact361 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact341 : ¬(SecondCountableTopology (sp55)) :=
  have _h774 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic17 _ _ fact301 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact342 : ¬(BaireSpace (sp55)) :=
  have _h777 : Nonempty TopologyByExample.Tangora := condition259
  have _h778 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic110 _ _ _ _ _ _ _ fact268 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact343 : T0Space (sp55) :=
  propLogic33 _ _ _ fact306 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact344 : TopologyByExample.TDSpace (sp58) :=
  propLogic33 _ _ _ fact309 Shared03.fact124 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact345 : T1Space (sp58) :=
  propLogic33 _ _ _ fact242 Shared03.fact89 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact346 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h787 : Nonempty TopologyByExample.Tangora := condition259
  have _h788 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic77 _ _ _ Shared03.fact713 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact347 : ¬(T2Space (sp58)) :=
  have _h791 : Nonempty TopologyByExample.Tangora := condition259
  have _h792 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic21 _ _ _ Shared03.fact729 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact348 : ¬(AlexandrovDiscrete (sp58)) :=
  have _h795 : Nonempty TopologyByExample.Tangora := condition259
  have _h796 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic21 _ _ _ Shared03.fact679 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact349 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h799 : Nonempty TopologyByExample.Tangora := condition259
  have _h800 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic21 _ _ _ Shared03.fact677 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact350 : ¬(Finite (sp58)) :=
  have _h803 : Nonempty TopologyByExample.Tangora := condition259
  have _h804 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  propLogic21 _ _ _ Shared03.fact706 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact351 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic23 _ _ fact237 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition352 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h810 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h810
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition353 : Nonempty (sp37) := by
  have h811 : Nonempty TopologyByExample.NatTopScottSpace := condition352
  let : Nonempty TopologyByExample.NatTopScottSpace := h811
  have h809 : Nonempty (sp37) := inferInstance
  exact h809
private theorem fact354 : ¬(T1Space (sp22)) :=
  have _h812 : Nonempty (sp37) := condition353
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact355 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h815 : Nonempty (sp37) := condition353
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact356 : ¬(T2Space (sp22)) :=
  have _h818 : Nonempty (sp37) := condition353
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact357 : TopologyByExample.DSpace (sp22) :=
  propLogic26 _ _ fact245 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact358 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic26 _ _ fact251 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact359 : TopologyByExample.SoberSpace (sp22) :=
  propLogic26 _ _ fact257 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact360 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic23 _ _ fact258 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact361 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic23 _ _ fact262 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact362 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic23 _ _ fact264 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact363 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic23 _ _ fact266 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact364 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic23 _ _ fact272 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact365 : CompactSpace (sp22) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact366 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic23 _ _ fact279 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact367 : ¬(PrespectralSpace (sp22)) :=
  propLogic23 _ _ fact286 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact368 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic23 _ _ fact288 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact369 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic23 _ _ fact290 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact370 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h847 : Nonempty (sp37) := condition353
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact371 : ¬(Finite (sp22)) :=
  propLogic23 _ _ fact292 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact372 : ¬(Countable (sp22)) :=
  propLogic23 _ _ fact294 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact373 : FirstCountableTopology (sp22) :=
  propLogic26 _ _ fact297 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact374 : ¬(SecondCountableTopology (sp22)) :=
  propLogic23 _ _ fact303 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact375 : ¬(BaireSpace (sp22)) :=
  propLogic23 _ _ fact305 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact376 : T0Space (sp22) :=
  propLogic26 _ _ fact308 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact377 : TopologyByExample.TDSpace (sp43) :=
  propLogic26 _ _ fact344 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition378 : Nonempty (sp58) := by
  have h865 : Nonempty TopologyByExample.Tangora := condition259
  let : Nonempty TopologyByExample.Tangora := h865
  have h866 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition260
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h866
  have h864 : Nonempty (sp58) := inferInstance
  exact h864
private theorem fact379 : ¬(T1Space (sp43)) :=
  have _h867 : Nonempty (sp58) := condition378
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h870 : Nonempty (sp58) := condition378
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact381 : ¬(T2Space (sp43)) :=
  have _h873 : Nonempty (sp58) := condition378
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact382 : TopologyByExample.DSpace (sp43) :=
  propLogic26 _ _ fact244 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact383 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic26 _ _ fact250 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact384 : TopologyByExample.SoberSpace (sp43) :=
  propLogic26 _ _ fact256 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact385 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic23 _ _ fact348 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact386 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic23 _ _ fact261 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact387 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic23 _ _ fact263 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact388 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic23 _ _ fact265 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact389 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic23 _ _ fact271 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact390 : CompactSpace (sp43) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact391 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic23 _ _ fact278 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact392 : ¬(PrespectralSpace (sp43)) :=
  propLogic23 _ _ fact285 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact393 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic23 _ _ fact287 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact394 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic23 _ _ fact289 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h902 : Nonempty (sp58) := condition378
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact396 : ¬(Finite (sp43)) :=
  propLogic23 _ _ fact350 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact397 : ¬(Countable (sp43)) :=
  propLogic23 _ _ fact293 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact398 : FirstCountableTopology (sp43) :=
  propLogic26 _ _ fact296 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact399 : ¬(SecondCountableTopology (sp43)) :=
  propLogic23 _ _ fact302 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact400 : ¬(BaireSpace (sp43)) :=
  propLogic23 _ _ fact304 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact401 : T0Space (sp43) :=
  propLogic26 _ _ fact307 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact402 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic20 _ _ _ Shared03.fact576 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact403 : ¬(T1Space (sp62)) :=
  propLogic20 _ _ _ Shared03.fact933 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact404 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic20 _ _ _ Shared03.fact924 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact405 : ¬(T2Space (sp62)) :=
  propLogic20 _ _ _ Shared03.fact935 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact406 : TopologyByExample.DSpace (sp62) :=
  propLogic58 _ _ _ Shared03.fact588 fact243 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact407 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic58 _ _ _ Shared03.fact590 fact249 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact408 : TopologyByExample.SoberSpace (sp62) :=
  propLogic58 _ _ _ Shared03.fact589 fact255 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact409 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic20 _ _ _ Shared03.fact577 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact410 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic31 _ _ _ fact322 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact411 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic31 _ _ _ fact325 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact412 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic31 _ _ _ fact324 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact413 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic31 _ _ _ fact270 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact414 : ¬(CompactSpace (sp62)) :=
  propLogic31 _ _ _ fact275 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact415 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic31 _ _ _ fact269 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact416 : ¬(PrespectralSpace (sp62)) :=
  propLogic31 _ _ _ fact284 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact417 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic7 _ _ fact248 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact418 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic58 _ _ _ Shared03.fact1239 fact417 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact419 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact275 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Tangora)))
private theorem fact420 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic31 _ _ _ fact419 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact421 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic20 _ _ _ Shared03.fact939 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact422 : ¬(Finite (sp62)) :=
  propLogic20 _ _ _ Shared03.fact921 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact423 : ¬(Countable (sp62)) :=
  propLogic31 _ _ _ fact338 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact424 : FirstCountableTopology (sp62) :=
  propLogic58 _ _ _ Shared03.fact619 fact295 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact425 : ¬(SecondCountableTopology (sp62)) :=
  propLogic31 _ _ _ fact301 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact426 : ¬(BaireSpace (sp62)) :=
  propLogic31 _ _ _ fact268 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact427 : T0Space (sp62) :=
  propLogic58 _ _ _ Shared03.fact575 fact306 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact428 : TopologyByExample.TDSpace (sp71) :=
  propLogic33 _ _ _ fact309 fact203 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact429 : ¬(T1Space (sp71)) :=
  have _h971 : Nonempty TopologyByExample.Tangora := condition259
  have _h972 : Nonempty Prop := condition207
  propLogic21 _ _ _ fact205 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact430 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h975 : Nonempty TopologyByExample.Tangora := condition259
  have _h976 : Nonempty Prop := condition207
  propLogic77 _ _ _ fact210 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact431 : ¬(T2Space (sp71)) :=
  have _h979 : Nonempty TopologyByExample.Tangora := condition259
  have _h980 : Nonempty Prop := condition207
  propLogic21 _ _ _ fact212 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact432 : TopologyByExample.DSpace (sp71) :=
  propLogic33 _ _ _ fact243 fact216 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact433 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic33 _ _ _ fact249 fact215 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact434 : TopologyByExample.SoberSpace (sp71) :=
  propLogic33 _ _ _ fact255 fact214 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact435 : ¬(AlexandrovDiscrete (sp71)) :=
  have _h989 : Nonempty TopologyByExample.Tangora := condition259
  have _h990 : Nonempty Prop := condition207
  propLogic28 _ _ _ fact320 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact436 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  have _h993 : Nonempty TopologyByExample.Tangora := condition259
  have _h994 : Nonempty Prop := condition207
  propLogic78 _ _ _ _ _ fact322 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact437 : ¬(TopologyByExample.BSpace (sp71)) :=
  have _h997 : Nonempty TopologyByExample.Tangora := condition259
  have _h998 : Nonempty Prop := condition207
  propLogic28 _ _ _ fact325 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact438 : ¬(TopologyByExample.CSpace (sp71)) :=
  have _h1001 : Nonempty TopologyByExample.Tangora := condition259
  have _h1002 : Nonempty Prop := condition207
  propLogic28 _ _ _ fact324 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact439 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  have _h1005 : Nonempty TopologyByExample.Tangora := condition259
  have _h1006 : Nonempty Prop := condition207
  propLogic28 _ _ _ fact270 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact440 : ¬(CompactSpace (sp71)) :=
  have _h1009 : Nonempty TopologyByExample.Tangora := condition259
  have _h1010 : Nonempty Prop := condition207
  propLogic28 _ _ _ fact275 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact441 : ¬(LocallyCompactSpace (sp71)) :=
  have _h1013 : Nonempty TopologyByExample.Tangora := condition259
  have _h1014 : Nonempty Prop := condition207
  propLogic113 _ _ _ fact269 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact442 : ¬(PrespectralSpace (sp71)) :=
  have _h1017 : Nonempty TopologyByExample.Tangora := condition259
  have _h1018 : Nonempty Prop := condition207
  propLogic28 _ _ _ fact284 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact443 : TopologyByExample.CoherentSpace (sp71) :=
  have _h1021 : Nonempty TopologyByExample.Tangora := condition259
  have _h1022 : Nonempty Prop := condition207
  propLogic146 _ _ _ _ _ fact417 fact201 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact444 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  have _h1025 : Nonempty TopologyByExample.Tangora := condition259
  have _h1026 : Nonempty Prop := condition207
  propLogic28 _ _ _ fact419 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact445 : ¬(TotallySeparatedSpace Prop) :=
  propLogic3 _ _ fact212 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact446 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic13 _ _ _ fact200 fact445 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
private theorem fact447 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h1033 : Nonempty TopologyByExample.Tangora := condition259
  have _h1034 : Nonempty Prop := condition207
  propLogic21 _ _ _ fact446 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact448 : PreconnectedSpace TopologyByExample.Tangora := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := by
  have h1039 : (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) → (PreconnectedSpace TopologyByExample.Tangora) → (LocallyConnectedSpace TopologyByExample.Tangora) := by
    clear * -
    let X : Type _ := TopologyByExample.Tangora
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Tangora := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.Tangora)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.Tangora)
  have h1038 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic81 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact448 fact318 h1039
  exact h1038
private theorem fact450 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic14 _ _ _ fact242 fact449 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
private theorem fact451 : ¬(Finite (sp71)) :=
  have _h1041 : Nonempty TopologyByExample.Tangora := condition259
  have _h1042 : Nonempty Prop := condition207
  propLogic28 _ _ _ fact450 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact452 : ¬(Countable (sp71)) :=
  have _h1045 : Nonempty TopologyByExample.Tangora := condition259
  have _h1046 : Nonempty Prop := condition207
  propLogic28 _ _ _ fact338 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact453 : SecondCountableTopology Prop :=
  propLogic6 _ _ fact201 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact454 : FirstCountableTopology Prop :=
  propLogic7 _ _ fact453 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
private theorem fact455 : FirstCountableTopology (sp71) :=
  propLogic33 _ _ _ fact295 fact454 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact456 : ¬(SecondCountableTopology (sp71)) :=
  have _h1055 : Nonempty Prop := condition207
  propLogic17 _ _ fact301 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact457 : ¬(BaireSpace (sp71)) :=
  have _h1058 : Nonempty TopologyByExample.Tangora := condition259
  have _h1059 : Nonempty Prop := condition207
  propLogic110 _ _ _ _ _ _ _ fact268 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact458 : T0Space (sp71) :=
  propLogic33 _ _ _ fact306 fact200 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact459 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic23 _ _ fact402 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition460 : Nonempty (sp62) := by
  have h1067 : Nonempty TopologyByExample.NatTopScottSpace := condition352
  let : Nonempty TopologyByExample.NatTopScottSpace := h1067
  have h1066 : Nonempty (sp62) := inferInstance
  exact h1066
private theorem fact461 : ¬(T1Space (sp47)) :=
  have _h1068 : Nonempty (sp62) := condition460
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact462 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1071 : Nonempty (sp62) := condition460
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact463 : ¬(T2Space (sp47)) :=
  have _h1074 : Nonempty (sp62) := condition460
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact464 : TopologyByExample.DSpace (sp47) :=
  propLogic26 _ _ fact406 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact465 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic26 _ _ fact407 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact466 : TopologyByExample.SoberSpace (sp47) :=
  propLogic26 _ _ fact408 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact467 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic23 _ _ fact409 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact468 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic23 _ _ fact410 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact469 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic23 _ _ fact411 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact470 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic23 _ _ fact412 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact471 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic23 _ _ fact413 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact472 : CompactSpace (sp47) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact473 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic23 _ _ fact415 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact474 : ¬(PrespectralSpace (sp47)) :=
  propLogic23 _ _ fact416 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact475 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic26 _ _ fact418 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact476 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic23 _ _ fact420 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact477 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1103 : Nonempty (sp62) := condition460
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact478 : ¬(Finite (sp47)) :=
  propLogic23 _ _ fact422 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact479 : ¬(Countable (sp47)) :=
  propLogic23 _ _ fact423 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact480 : FirstCountableTopology (sp47) :=
  propLogic26 _ _ fact424 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact481 : ¬(SecondCountableTopology (sp47)) :=
  propLogic23 _ _ fact425 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact482 : ¬(BaireSpace (sp47)) :=
  propLogic23 _ _ fact426 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact483 : T0Space (sp47) :=
  propLogic26 _ _ fact427 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact484 : TopologyByExample.TDSpace (sp66) :=
  propLogic2 _ _ fact309 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact485 : ¬(T1Space (sp66)) :=
  have _h1120 : Nonempty TopologyByExample.Tangora := condition259
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Tangora)))
private theorem fact486 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h1123 : Nonempty TopologyByExample.Tangora := condition259
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Tangora)))
private theorem fact487 : ¬(T2Space (sp66)) :=
  have _h1126 : Nonempty TopologyByExample.Tangora := condition259
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Tangora)))
private theorem fact488 : TopologyByExample.DSpace (sp66) :=
  propLogic2 _ _ fact243 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact489 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic2 _ _ fact249 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact490 : TopologyByExample.SoberSpace (sp66) :=
  propLogic2 _ _ fact255 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Tangora)))
private theorem fact491 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic12 _ _ fact320 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact492 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic12 _ _ fact322 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Tangora)))
private theorem fact493 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic12 _ _ fact325 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Tangora)))
private theorem fact494 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic12 _ _ fact324 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact495 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic12 _ _ fact270 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Tangora)))
private theorem fact496 : CompactSpace (sp66) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Tangora)))
private theorem fact497 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic12 _ _ fact269 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact498 : ¬(PrespectralSpace (sp66)) :=
  propLogic12 _ _ fact284 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Tangora)))
private theorem fact499 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic2 _ _ fact417 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact500 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic12 _ _ fact419 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Tangora)))
private theorem fact501 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h1155 : Nonempty TopologyByExample.Tangora := condition259
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact502 : ¬(Finite (sp66)) :=
  propLogic12 _ _ fact450 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Tangora)))
private theorem fact503 : ¬(Countable (sp66)) :=
  propLogic12 _ _ fact338 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Tangora)))
private theorem fact504 : FirstCountableTopology (sp66) :=
  propLogic2 _ _ fact295 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Tangora)))
private theorem fact505 : ¬(SecondCountableTopology (sp66)) :=
  propLogic12 _ _ fact301 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Tangora)))
private theorem fact506 : ¬(BaireSpace (sp66)) :=
  propLogic12 _ _ fact268 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Tangora)))
private theorem fact507 : T0Space (sp66) :=
  propLogic2 _ _ fact306 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Tangora)))
private theorem fact508 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic62 _ _ _ Shared03.fact1456 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact509 : ¬(T1Space (sp48)) :=
  propLogic62 _ _ _ Shared00.fact830 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact510 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic62 _ _ _ Shared00.fact823 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact511 : ¬(T2Space (sp48)) :=
  propLogic62 _ _ _ Shared00.fact832 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact512 : TopologyByExample.DSpace (sp48) :=
  propLogic63 _ _ _ Shared03.fact473 Shared03.fact1443 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact513 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic62 _ _ _ Shared03.fact1460 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact514 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic62 _ _ _ Shared03.fact1454 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact515 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic62 _ _ _ Shared00.fact808 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact516 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic62 _ _ _ Shared00.fact825 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact517 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic62 _ _ _ Shared00.fact809 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact518 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic62 _ _ _ Shared00.fact811 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact519 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic63 _ _ _ Shared03.fact462 Shared03.fact1440 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact520 : CompactSpace (sp48) :=
  propLogic63 _ _ _ Shared02.fact926 Shared00.fact815 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact521 : LocallyCompactSpace (sp48) :=
  propLogic63 _ _ _ Shared03.fact461 Shared03.fact1448 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact522 : ¬(PrespectralSpace (sp48)) :=
  propLogic82 _ _ _ Shared02.fact928 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact523 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic82 _ _ _ Shared02.fact924 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact524 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic82 _ _ _ Shared02.fact944 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact525 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic62 _ _ _ Shared00.fact836 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact526 : ¬(Finite (sp48)) :=
  propLogic62 _ _ _ Shared00.fact820 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact527 : ¬(Countable (sp48)) :=
  propLogic82 _ _ _ Shared03.fact468 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact528 : FirstCountableTopology (sp48) :=
  propLogic63 _ _ _ Shared01.fact1137 Shared03.fact1446 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : SecondCountableTopology (sp48) :=
  propLogic63 _ _ _ Shared01.fact1136 Shared03.fact1452 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact530 : ¬(BaireSpace (sp48)) :=
  propLogic62 _ _ _ Shared00.fact810 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : T0Space (sp48) :=
  propLogic63 _ _ _ Shared03.fact479 Shared03.fact1458 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact532 : TopologyByExample.TDSpace (sp69) :=
  propLogic33 _ _ _ Shared00.fact363 fact203 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition533 : Nonempty TopologyByExample.ErdosSpace := by
  have h1220 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1220
private theorem fact534 : ¬(T1Space (sp69)) :=
  have _h1221 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1222 : Nonempty Prop := condition207
  propLogic21 _ _ _ fact205 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact535 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h1225 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1226 : Nonempty Prop := condition207
  propLogic77 _ _ _ fact210 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact536 : ¬(T2Space (sp69)) :=
  have _h1229 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1230 : Nonempty Prop := condition207
  propLogic21 _ _ _ fact212 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact537 : TopologyByExample.DSpace (sp69) :=
  propLogic33 _ _ _ Shared00.fact355 fact216 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact538 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic33 _ _ _ Shared00.fact366 fact215 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact539 : TopologyByExample.SoberSpace (sp69) :=
  propLogic33 _ _ _ Shared03.fact398 fact214 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact540 : ¬(AlexandrovDiscrete (sp69)) :=
  have _h1239 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1240 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared00.fact337 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact541 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  have _h1243 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1244 : Nonempty Prop := condition207
  propLogic78 _ _ _ _ _ Shared00.fact364 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact542 : ¬(TopologyByExample.BSpace (sp69)) :=
  have _h1247 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1248 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared00.fact340 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact543 : ¬(TopologyByExample.CSpace (sp69)) :=
  have _h1251 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1252 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared00.fact349 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact544 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  have _h1255 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1256 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared03.fact399 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact545 : ¬(CompactSpace (sp69)) :=
  have _h1259 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1260 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared03.fact406 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact546 : ¬(LocallyCompactSpace (sp69)) :=
  have _h1263 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1264 : Nonempty Prop := condition207
  propLogic113 _ _ _ Shared03.fact385 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact547 : ¬(PrespectralSpace (sp69)) :=
  have _h1267 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1268 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared00.fact339 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact548 : TopologyByExample.CoherentSpace (sp69) :=
  have _h1271 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1272 : Nonempty Prop := condition207
  propLogic146 _ _ _ _ _ Shared00.fact350 fact201 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact549 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  have _h1275 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1276 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared03.fact414 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact550 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h1279 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1280 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared03.fact375 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact551 : ¬(Finite (sp69)) :=
  have _h1283 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1284 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared03.fact407 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact552 : ¬(Countable (sp69)) :=
  have _h1287 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1288 : Nonempty Prop := condition207
  propLogic28 _ _ _ Shared03.fact401 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact553 : FirstCountableTopology (sp69) :=
  propLogic33 _ _ _ Shared03.fact409 fact454 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact554 : SecondCountableTopology (sp69) :=
  propLogic33 _ _ _ Shared03.fact381 fact453 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact555 : ¬(BaireSpace (sp69)) :=
  have _h1295 : Nonempty TopologyByExample.ErdosSpace := condition533
  have _h1296 : Nonempty Prop := condition207
  propLogic110 _ _ _ _ _ _ _ Shared03.fact391 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact556 : T0Space (sp69) :=
  propLogic33 _ _ _ Shared03.fact419 fact200 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact557 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic23 _ _ fact36 («conditional_rule.closed-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition558 : Nonempty TopologyByExample.RealScottSpace := by
  have h1304 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition559 : Nonempty (sp44) := by
  have h1305 : Nonempty TopologyByExample.RealScottSpace := condition558
  let : Nonempty TopologyByExample.RealScottSpace := h1305
  have h1303 : Nonempty (sp44) := inferInstance
  exact h1303
private theorem fact560 : ¬(T1Space (sp26)) :=
  have _h1306 : Nonempty (sp44) := condition559
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact561 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1309 : Nonempty (sp44) := condition559
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact562 : ¬(T2Space (sp26)) :=
  have _h1312 : Nonempty (sp44) := condition559
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact563 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic23 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact564 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic23 _ _ fact41 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact565 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic23 _ _ fact42 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact566 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic22 _ _ fact43 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact567 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic29 _ _ _ fact44 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact568 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic23 _ _ fact45 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact569 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic23 _ _ fact46 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact570 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic26 _ _ fact48 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact571 : ¬(CompactSpace (sp26)) :=
  propLogic23 _ _ fact49 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact572 : LocallyCompactSpace (sp26) :=
  propLogic26 _ _ fact51 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact573 : ¬(PrespectralSpace (sp26)) :=
  propLogic23 _ _ fact52 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact574 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic23 _ _ fact53 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact575 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic23 _ _ fact54 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact576 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1341 : Nonempty (sp44) := condition559
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact577 : ¬(Finite (sp26)) :=
  propLogic23 _ _ fact56 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact578 : ¬(Countable (sp26)) :=
  propLogic23 _ _ fact57 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact579 : ¬(FirstCountableTopology (sp26)) :=
  propLogic23 _ _ fact58 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact580 : ¬(SecondCountableTopology (sp26)) :=
  propLogic23 _ _ fact59 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact581 : BaireSpace (sp26) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact582 : T0Space (sp26) :=
  propLogic26 _ _ fact61 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact583 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact756 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact584 : ¬(T1Space (sp31)) :=
  propLogic62 _ _ _ Shared02.fact759 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact585 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact750 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact586 : ¬(T2Space (sp31)) :=
  propLogic62 _ _ _ Shared02.fact761 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact587 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact744 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact588 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact762 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact589 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact754 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact590 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic62 _ _ _ Shared02.fact724 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact591 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact752 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact592 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact727 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact593 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact734 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact594 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic63 _ _ _ Shared03.fact462 Shared02.fact741 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact595 : CompactSpace (sp31) :=
  propLogic63 _ _ _ Shared02.fact926 Shared02.fact738 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact596 : LocallyCompactSpace (sp31) :=
  propLogic63 _ _ _ Shared03.fact461 Shared02.fact751 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact597 : ¬(PrespectralSpace (sp31)) :=
  propLogic82 _ _ _ Shared02.fact928 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact598 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic82 _ _ _ Shared02.fact924 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact599 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic82 _ _ _ Shared02.fact944 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact600 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic62 _ _ _ Shared02.fact769 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact601 : ¬(Finite (sp31)) :=
  propLogic62 _ _ _ Shared02.fact747 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact602 : ¬(Countable (sp31)) :=
  propLogic62 _ _ _ Shared02.fact743 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact603 : ¬(FirstCountableTopology (sp31)) :=
  propLogic62 _ _ _ Shared02.fact748 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact604 : ¬(SecondCountableTopology (sp31)) :=
  propLogic62 _ _ _ Shared02.fact753 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact605 : BaireSpace (sp31) :=
  propLogic63 _ _ _ Shared01.fact1558 Shared02.fact733 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact606 : T0Space (sp31) :=
  propLogic63 _ _ _ Shared03.fact479 Shared02.fact758 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp51)))
private theorem fact607 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp54)) :=
  propLogic26 _ _ fact113 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact608 : CompactSpace (sp63) :=
  propLogic33 _ _ _ Shared02.fact926 Shared02.fact737 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact609 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic82 _ _ _ Shared03.fact960 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact610 : ¬(T1Space (sp28)) :=
  propLogic62 _ _ _ Shared02.fact717 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact611 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact702 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact612 : ¬(T2Space (sp28)) :=
  propLogic62 _ _ _ Shared02.fact718 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact613 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact698 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact614 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact719 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact615 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact712 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact616 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic62 _ _ _ Shared02.fact681 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact617 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact705 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact618 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact619 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact685 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact620 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic63 _ _ _ Shared03.fact950 Shared02.fact695 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact621 : CompactSpace (sp28) :=
  propLogic63 _ _ _ Shared02.fact737 Shared02.fact688 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact622 : LocallyCompactSpace (sp28) :=
  propLogic63 _ _ _ Shared03.fact943 Shared02.fact703 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact623 : PrespectralSpace (sp28) :=
  propLogic63 _ _ _ Shared03.fact942 Shared02.fact691 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact624 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact686 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact625 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact704 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact626 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact720 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact627 : ¬(Finite (sp28)) :=
  propLogic62 _ _ _ Shared02.fact699 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact628 : ¬(Countable (sp28)) :=
  propLogic62 _ _ _ Shared02.fact696 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact629 : ¬(FirstCountableTopology (sp28)) :=
  propLogic82 _ _ _ Shared03.fact955 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact630 : ¬(SecondCountableTopology (sp28)) :=
  propLogic62 _ _ _ Shared02.fact708 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact631 : BaireSpace (sp28) :=
  propLogic63 _ _ _ Shared01.fact1170 Shared02.fact684 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact632 : T0Space (sp28) :=
  propLogic63 _ _ _ Shared03.fact952 Shared02.fact715 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition633 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1456 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1456
private theorem fact634 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h1457 : Nonempty TopologyByExample.PosetTwoZeros := condition633
  have _h1458 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic31 _ _ _ Shared02.fact722 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact635 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h1461 : Nonempty TopologyByExample.PosetTwoZeros := condition633
  have _h1462 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic67 _ _ _ _ _ Shared02.fact835 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact636 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1465 : Nonempty TopologyByExample.PosetTwoZeros := condition633
  have _h1466 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic31 _ _ _ Shared02.fact726 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact637 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1469 : Nonempty TopologyByExample.PosetTwoZeros := condition633
  have _h1470 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic31 _ _ _ Shared02.fact725 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact638 : CompactSpace (sp61) :=
  propLogic24 _ _ _ Shared03.fact508 Shared02.fact737 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact639 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1475 : Nonempty TopologyByExample.PosetTwoZeros := condition633
  have _h1476 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic20 _ _ _ Shared03.fact520 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact640 : ¬(Finite (sp61)) :=
  have _h1479 : Nonempty TopologyByExample.PosetTwoZeros := condition633
  have _h1480 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic20 _ _ _ Shared03.fact515 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact641 : ¬(Countable (sp61)) :=
  have _h1483 : Nonempty TopologyByExample.PosetTwoZeros := condition633
  have _h1484 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic31 _ _ _ Shared02.fact828 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact642 : ¬(SecondCountableTopology (sp61)) :=
  have _h1487 : Nonempty TopologyByExample.PosetTwoZeros := condition633
  propLogic17 _ _ Shared02.fact837 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact643 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic23 _ _ fact508 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition644 : Nonempty (sp48) := by
  have h1493 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h1493
  have h1492 : Nonempty (sp48) := inferInstance
  exact h1492
private theorem fact645 : ¬(T1Space (sp29)) :=
  have _h1494 : Nonempty (sp48) := condition644
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact646 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1497 : Nonempty (sp48) := condition644
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact647 : ¬(T2Space (sp29)) :=
  have _h1500 : Nonempty (sp48) := condition644
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact648 : TopologyByExample.DSpace (sp29) :=
  propLogic26 _ _ fact512 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact649 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic23 _ _ fact513 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact650 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic23 _ _ fact514 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact651 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic22 _ _ fact515 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact652 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic29 _ _ _ fact516 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact653 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic23 _ _ fact517 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact654 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic23 _ _ fact518 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact655 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic26 _ _ fact519 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact656 : CompactSpace (sp29) :=
  propLogic26 _ _ fact520 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact657 : LocallyCompactSpace (sp29) :=
  propLogic26 _ _ fact521 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact658 : ¬(PrespectralSpace (sp29)) :=
  propLogic23 _ _ fact522 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact659 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic23 _ _ fact523 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic23 _ _ fact524 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact661 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1529 : Nonempty (sp48) := condition644
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact662 : ¬(Finite (sp29)) :=
  propLogic23 _ _ fact526 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact663 : ¬(Countable (sp29)) :=
  propLogic23 _ _ fact527 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact664 : FirstCountableTopology (sp29) :=
  propLogic26 _ _ fact528 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact665 : SecondCountableTopology (sp29) :=
  propLogic26 _ _ fact529 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact666 : BaireSpace (sp29) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact667 : T0Space (sp29) :=
  propLogic26 _ _ fact531 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact668 : TopologyByExample.TDSpace (sp64) :=
  propLogic2 _ _ Shared03.fact476 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Telophase)))
private theorem fact669 : ¬(T1Space (sp64)) :=
  have _h1546 : Nonempty TopologyByExample.Telophase := condition7
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Telophase)))
private theorem fact670 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1549 : Nonempty TopologyByExample.Telophase := condition7
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Telophase)))
private theorem fact671 : ¬(T2Space (sp64)) :=
  have _h1552 : Nonempty TopologyByExample.Telophase := condition7
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Telophase)))
private theorem fact672 : TopologyByExample.DSpace (sp64) :=
  propLogic2 _ _ Shared03.fact473 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Telophase)))
private theorem fact673 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic2 _ _ Shared01.fact1562 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Telophase)))
private theorem fact674 : TopologyByExample.SoberSpace (sp64) :=
  propLogic2 _ _ Shared01.fact1560 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Telophase)))
private theorem fact675 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic12 _ _ Shared01.fact1120 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Telophase)))
private theorem fact676 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic12 _ _ Shared01.fact1144 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Telophase)))
private theorem fact677 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic12 _ _ Shared01.fact1119 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Telophase)))
private theorem fact678 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic12 _ _ Shared01.fact1125 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Telophase)))
private theorem fact679 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic2 _ _ Shared03.fact462 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Telophase)))
private theorem fact680 : CompactSpace (sp64) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Telophase)))
private theorem fact681 : LocallyCompactSpace (sp64) :=
  propLogic2 _ _ Shared03.fact461 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Telophase)))
private theorem fact682 : ¬(PrespectralSpace (sp64)) :=
  propLogic12 _ _ Shared02.fact928 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Telophase)))
private theorem fact683 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  propLogic12 _ _ Shared02.fact924 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Telophase)))
private theorem fact684 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic12 _ _ Shared02.fact944 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Telophase)))
private theorem fact685 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1581 : Nonempty TopologyByExample.Telophase := condition7
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Telophase)))
private theorem fact686 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Telophase) :=
  propLogic43 _ _ _ Shared03.fact465 Shared03.fact467 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
private theorem fact687 : ¬(Finite TopologyByExample.Telophase) :=
  propLogic14 _ _ _ Shared03.fact479 fact686 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Telophase)))
private theorem fact688 : ¬(Finite (sp64)) :=
  propLogic12 _ _ fact687 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Telophase)))
private theorem fact689 : ¬(Countable (sp64)) :=
  propLogic12 _ _ Shared03.fact468 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Telophase)))
private theorem fact690 : FirstCountableTopology (sp64) :=
  propLogic2 _ _ Shared01.fact1137 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Telophase)))
private theorem fact691 : SecondCountableTopology (sp64) :=
  propLogic2 _ _ Shared01.fact1136 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Telophase)))
private theorem fact692 : BaireSpace (sp64) :=
  propLogic2 _ _ Shared01.fact1558 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Telophase)))
private theorem fact693 : T0Space (sp64) :=
  propLogic2 _ _ Shared03.fact479 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Telophase)))
private theorem fact694 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic2 _ _ Shared02.fact548 («conditional_rule.closed-extension-coherent» (X := (sp72)))
private theorem fact695 : FirstCountableTopology (sp57) :=
  propLogic2 _ _ Shared02.fact563 («conditional_rule.closed-extension-first-countable» (X := (sp72)))
private theorem fact696 : SecondCountableTopology (sp57) :=
  propLogic2 _ _ Shared02.fact536 («conditional_rule.closed-extension-second-countable» (X := (sp72)))
private theorem fact697 : SecondCountableTopology (sp59) :=
  propLogic2 _ _ Shared02.fact536 («conditional_rule.open-extension-second-countable» (X := (sp72)))
private theorem fact698 : SecondCountableTopology (sp42) :=
  propLogic2 _ _ fact697 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition699 : Nonempty (CofiniteTopology ℕ) := by
  have h1612 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1612
  have h1611 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1612
    exact (inferInstance))
  exact h1611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition700 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h1615 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h1616 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h1615
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h1616
  have h1614 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h1615
    let h_nonempty := h1616
    exact (inferInstance))
  exact h1614
private theorem fact701 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1613 : Nonempty (CofiniteTopology ℕ) := condition699
  have _h1617 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition700
  propLogic31 _ _ _ Shared03.fact571 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition702 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h1620 : Nonempty (CofiniteTopology ℕ) := condition699
  let : Nonempty (CofiniteTopology ℕ) := h1620
  have h1621 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition700
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h1621
  have h1619 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h1619
private theorem fact703 : ¬(TopologyByExample.TDSpace (sp39)) :=
  have _h1622 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1623 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic20 _ _ _ fact701 («conditional_rule.product-t-d» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact704 : ¬(T1Space (sp39)) :=
  have _h1626 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1627 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic31 _ _ _ Shared03.fact368 («conditional_rule.product-t1» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact705 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h1630 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1631 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic74 _ _ _ Shared03.fact362 («conditional_rule.product-kc-space-factors» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact706 : ¬(T2Space (sp39)) :=
  have _h1634 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1635 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic31 _ _ _ Shared03.fact369 («conditional_rule.product-t2» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact707 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1639 : Nonempty (CofiniteTopology ℕ) := condition699
  have _h1640 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition700
  propLogic31 _ _ _ Shared03.fact567 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact708 : ¬(TopologyByExample.DSpace (sp39)) :=
  have _h1642 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1643 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic20 _ _ _ fact707 («conditional_rule.product-d-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact709 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1647 : Nonempty (CofiniteTopology ℕ) := condition699
  have _h1648 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition700
  propLogic34 _ _ _ _ _ Shared03.fact721 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact710 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  have _h1650 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1651 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic34 _ _ _ _ _ fact709 («conditional_rule.product-well-filtered-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact711 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1655 : Nonempty (CofiniteTopology ℕ) := condition699
  have _h1656 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition700
  propLogic20 _ _ _ Shared03.fact722 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact712 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  have _h1658 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1659 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic20 _ _ _ fact711 («conditional_rule.product-sober» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact713 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1663 : Nonempty (CofiniteTopology ℕ) := condition699
  have _h1664 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition700
  propLogic20 _ _ _ Shared03.fact736 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact714 : ¬(AlexandrovDiscrete (sp39)) :=
  have _h1666 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1667 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic20 _ _ _ fact713 («conditional_rule.product-alexandrov» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact715 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1671 : Nonempty (CofiniteTopology ℕ) := condition699
  have _h1672 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition700
  propLogic34 _ _ _ _ _ Shared03.fact758 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact716 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have _h1674 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1675 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic34 _ _ _ _ _ fact715 («conditional_rule.product-scott-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact717 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1679 : Nonempty (CofiniteTopology ℕ) := condition699
  have _h1680 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition700
  propLogic20 _ _ _ Shared03.fact740 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact718 : ¬(TopologyByExample.BSpace (sp39)) :=
  have _h1682 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1683 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic20 _ _ _ fact717 («conditional_rule.product-b-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact719 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1687 : Nonempty (CofiniteTopology ℕ) := condition699
  have _h1688 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition700
  propLogic20 _ _ _ Shared03.fact739 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact720 : ¬(TopologyByExample.CSpace (sp39)) :=
  have _h1690 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1691 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic20 _ _ _ fact719 («conditional_rule.product-c-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact721 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic24 _ _ _ Shared03.fact700 Shared03.fact561 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact722 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic24 _ _ _ fact721 Shared03.fact357 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact723 : CompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic24 _ _ _ Shared03.fact693 Shared03.fact557 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact724 : CompactSpace (sp39) :=
  propLogic24 _ _ _ fact723 Shared03.fact354 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact725 : LocallyCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic24 _ _ _ Shared03.fact699 Shared03.fact560 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact726 : LocallyCompactSpace (sp39) :=
  propLogic24 _ _ _ fact725 Shared03.fact356 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact727 : ¬(PrespectralSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1707 : Nonempty (CofiniteTopology ℕ) := condition699
  have _h1708 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition700
  propLogic31 _ _ _ Shared03.fact565 («conditional_rule.product-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact728 : ¬(PrespectralSpace (sp39)) :=
  have _h1710 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1711 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic20 _ _ _ fact727 («conditional_rule.product-compact-open-basis» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact729 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  have _h1714 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1715 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic70 _ _ _ _ _ Shared03.fact353 («conditional_rule.product-coherent-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact730 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h1718 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1719 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic31 _ _ _ Shared03.fact363 («conditional_rule.product-noetherian» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact731 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h1722 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1723 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic31 _ _ _ Shared03.fact372 («conditional_rule.product-zero-dimensional» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact732 : ¬(Finite (sp39)) :=
  have _h1726 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1727 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic31 _ _ _ Shared03.fact360 («conditional_rule.product-finite» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact733 : Countable ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic24 _ _ _ Shared03.fact685 Shared03.fact563 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact734 : Countable (sp39) :=
  propLogic24 _ _ _ fact733 Shared03.fact358 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact735 : FirstCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic24 _ _ _ Shared03.fact709 Shared03.fact1485 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact736 : FirstCountableTopology (sp39) :=
  propLogic24 _ _ _ fact735 Shared03.fact361 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact737 : SecondCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic24 _ _ _ Shared03.fact708 Shared03.fact1484 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact738 : SecondCountableTopology (sp39) :=
  propLogic24 _ _ _ fact737 Shared03.fact364 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact739 : ¬(BaireSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1743 : Nonempty (CofiniteTopology ℕ) := condition699
  have _h1744 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition700
  propLogic68 _ _ _ _ _ _ _ Shared03.fact689 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact740 : ¬(BaireSpace (sp39)) :=
  have _h1746 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition702
  have _h1747 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition311
  propLogic68 _ _ _ _ _ _ _ fact739 («conditional_rule.product-baire-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact741 : T0Space ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic24 _ _ _ Shared03.fact726 Shared03.fact573 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact742 : T0Space (sp39) :=
  propLogic24 _ _ _ fact741 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact743 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic20 _ _ _ Shared01.fact267 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact744 : ¬(T1Space (sp38)) :=
  propLogic20 _ _ _ Shared01.fact269 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact745 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic20 _ _ _ Shared01.fact258 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact746 : ¬(T2Space (sp38)) :=
  propLogic20 _ _ _ Shared01.fact270 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact747 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic20 _ _ _ Shared01.fact249 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact748 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic20 _ _ _ Shared01.fact271 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact749 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic20 _ _ _ Shared01.fact265 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact750 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic20 _ _ _ Shared01.fact234 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact751 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic31 _ _ _ Shared03.fact1030 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact752 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic20 _ _ _ Shared01.fact235 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact753 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic31 _ _ _ Shared03.fact1000 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact754 : LocallyCompactSpace (sp38) :=
  propLogic58 _ _ _ Shared01.fact259 Shared03.fact1011 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact755 : ¬(PrespectralSpace (sp38)) :=
  propLogic20 _ _ _ Shared01.fact241 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact756 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic31 _ _ _ Shared03.fact1005 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact757 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic20 _ _ _ Shared01.fact261 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact758 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic20 _ _ _ Shared01.fact272 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact759 : ¬(Finite (sp38)) :=
  propLogic20 _ _ _ Shared01.fact253 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact760 : FirstCountableTopology (sp38) :=
  propLogic58 _ _ _ Shared01.fact256 Shared03.fact1022 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact761 : SecondCountableTopology (sp38) :=
  propLogic58 _ _ _ Shared01.fact262 Shared03.fact1014 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact762 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic31 _ _ _ Shared03.fact571 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact763 : ¬(T1Space (sp65)) :=
  propLogic31 _ _ _ Shared01.fact1166 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact764 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic20 _ _ _ Shared03.fact754 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact765 : ¬(T2Space (sp65)) :=
  propLogic20 _ _ _ Shared03.fact765 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact766 : ¬(TopologyByExample.DSpace (sp65)) :=
  propLogic31 _ _ _ Shared03.fact567 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact767 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic20 _ _ _ Shared03.fact721 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact768 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic20 _ _ _ Shared03.fact722 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact769 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic20 _ _ _ Shared03.fact736 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact770 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic20 _ _ _ Shared03.fact758 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact771 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic20 _ _ _ Shared03.fact740 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact772 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic20 _ _ _ Shared03.fact739 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact773 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic58 _ _ _ Shared03.fact700 Shared03.fact561 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact774 : CompactSpace (sp65) :=
  propLogic58 _ _ _ Shared03.fact693 Shared03.fact557 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact775 : LocallyCompactSpace (sp65) :=
  propLogic58 _ _ _ Shared03.fact699 Shared03.fact560 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact776 : ¬(PrespectralSpace (sp65)) :=
  propLogic31 _ _ _ Shared03.fact565 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact777 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic58 _ _ _ Shared03.fact1192 Shared01.fact237 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact778 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic31 _ _ _ Shared01.fact260 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact779 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic20 _ _ _ Shared03.fact769 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact780 : ¬(Finite (sp65)) :=
  propLogic20 _ _ _ Shared03.fact751 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact781 : Countable (sp65) :=
  propLogic58 _ _ _ Shared03.fact685 Shared03.fact563 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact782 : FirstCountableTopology (sp65) :=
  propLogic58 _ _ _ Shared03.fact709 Shared03.fact1485 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact783 : SecondCountableTopology (sp65) :=
  propLogic58 _ _ _ Shared03.fact708 Shared03.fact1484 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact784 : ¬(BaireSpace (sp65)) :=
  propLogic20 _ _ _ Shared03.fact689 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact785 : T0Space (sp65) :=
  propLogic58 _ _ _ Shared03.fact726 Shared03.fact573 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact786 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic31 _ _ _ Shared02.fact573 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact787 : ¬(T1Space (sp53)) :=
  propLogic20 _ _ _ Shared03.fact1326 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact788 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact1316 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact789 : ¬(T2Space (sp53)) :=
  propLogic20 _ _ _ Shared03.fact1328 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact790 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact1309 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact791 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact1321 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact792 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact1322 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact793 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic31 _ _ _ Shared02.fact538 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact794 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic58 _ _ _ Shared03.fact1512 Shared02.fact570 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact795 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic31 _ _ _ Shared02.fact543 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact796 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic31 _ _ _ Shared02.fact542 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact797 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic31 _ _ _ Shared02.fact540 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact798 : ¬(CompactSpace (sp53)) :=
  propLogic31 _ _ _ Shared02.fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact799 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic31 _ _ _ Shared02.fact541 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact800 : ¬(PrespectralSpace (sp53)) :=
  propLogic31 _ _ _ Shared02.fact551 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact801 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic58 _ _ _ Shared02.fact1400 Shared02.fact548 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact802 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic31 _ _ _ Shared02.fact568 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact803 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact1332 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact804 : ¬(Finite (sp53)) :=
  propLogic20 _ _ _ Shared03.fact1315 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact805 : ¬(Countable (sp53)) :=
  propLogic31 _ _ _ Shared02.fact537 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact806 : FirstCountableTopology (sp53) :=
  propLogic58 _ _ _ Shared03.fact1312 Shared02.fact563 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact807 : SecondCountableTopology (sp53) :=
  propLogic58 _ _ _ Shared03.fact1318 Shared02.fact536 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact808 : ¬(BaireSpace (sp53)) :=
  propLogic31 _ _ _ Shared02.fact545 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact809 : T0Space (sp53) :=
  propLogic58 _ _ _ Shared03.fact1320 Shared02.fact533 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp72)))
private theorem fact810 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact573 («conditional_rule.sum-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact811 : ¬(T1Space (sp50)) :=
  propLogic20 _ _ _ Shared03.fact368 («conditional_rule.sum-t1» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact812 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact362 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact813 : ¬(T2Space (sp50)) :=
  propLogic20 _ _ _ Shared03.fact369 («conditional_rule.sum-t2» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact814 : TopologyByExample.DSpace (sp50) :=
  propLogic58 _ _ _ Shared03.fact359 Shared02.fact558 («conditional_rule.sum-d-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact815 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic58 _ _ _ Shared03.fact371 Shared02.fact557 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact816 : TopologyByExample.SoberSpace (sp50) :=
  propLogic58 _ _ _ Shared03.fact365 Shared02.fact556 («conditional_rule.sum-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact817 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic31 _ _ _ Shared02.fact538 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact818 : TopologyByExample.ScottTopologySpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic45 _ _ _ Shared03.fact352 Shared03.fact359 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact819 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic58 _ _ _ fact818 Shared02.fact570 («conditional_rule.sum-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact820 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact543 («conditional_rule.sum-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact821 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact542 («conditional_rule.sum-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact822 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact540 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact823 : ¬(CompactSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact824 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact541 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact825 : ¬(PrespectralSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact551 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact826 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact353 («conditional_rule.sum-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact827 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact363 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact828 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact372 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact829 : ¬(Finite (sp50)) :=
  propLogic20 _ _ _ Shared03.fact360 («conditional_rule.sum-finite» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact830 : ¬(Countable (sp50)) :=
  propLogic31 _ _ _ Shared02.fact537 («conditional_rule.sum-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact831 : FirstCountableTopology (sp50) :=
  propLogic58 _ _ _ Shared03.fact361 Shared02.fact563 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact832 : SecondCountableTopology (sp50) :=
  propLogic58 _ _ _ Shared03.fact364 Shared02.fact536 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact833 : ¬(BaireSpace (sp50)) :=
  propLogic31 _ _ _ Shared02.fact545 («conditional_rule.sum-baire» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact834 : T0Space (sp50) :=
  propLogic58 _ _ _ Shared03.fact366 Shared02.fact533 («conditional_rule.sum-t0» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp72)))
private theorem fact835 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic20 _ _ _ Shared00.fact494 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact836 : ¬(T1Space (sp52)) :=
  propLogic20 _ _ _ Shared00.fact496 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact837 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic20 _ _ _ Shared00.fact491 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact838 : ¬(T2Space (sp52)) :=
  propLogic20 _ _ _ Shared00.fact497 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact839 : TopologyByExample.DSpace (sp52) :=
  propLogic58 _ _ _ Shared00.fact482 Shared02.fact558 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact840 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic58 _ _ _ Shared00.fact484 Shared02.fact557 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact841 : TopologyByExample.SoberSpace (sp52) :=
  propLogic58 _ _ _ Shared00.fact483 Shared02.fact556 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact842 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic20 _ _ _ Shared00.fact478 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact843 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic58 _ _ _ Shared00.fact492 Shared02.fact570 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact844 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic31 _ _ _ Shared02.fact543 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact845 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic31 _ _ _ Shared02.fact542 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact846 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic31 _ _ _ Shared02.fact540 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact847 : ¬(CompactSpace (sp52)) :=
  propLogic31 _ _ _ Shared02.fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact848 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic31 _ _ _ Shared02.fact541 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact849 : ¬(PrespectralSpace (sp52)) :=
  propLogic31 _ _ _ Shared02.fact551 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact850 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic58 _ _ _ Shared00.fact487 Shared02.fact548 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact851 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic31 _ _ _ Shared02.fact568 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact852 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic20 _ _ _ Shared00.fact499 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact853 : ¬(Finite (sp52)) :=
  propLogic20 _ _ _ Shared00.fact490 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact854 : ¬(Countable (sp52)) :=
  propLogic20 _ _ _ Shared00.fact489 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact855 : ¬(FirstCountableTopology (sp52)) :=
  propLogic20 _ _ _ Shared00.fact477 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact856 : ¬(SecondCountableTopology (sp52)) :=
  propLogic20 _ _ _ Shared00.fact493 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact857 : ¬(BaireSpace (sp52)) :=
  propLogic31 _ _ _ Shared02.fact545 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact858 : T0Space (sp52) :=
  propLogic58 _ _ _ Shared00.fact495 Shared02.fact533 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp72)))
private theorem fact859 : T1Space TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact := inferInstance
private theorem fact860 : TopologyByExample.TDSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic7 _ _ fact859 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact861 : TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic58 _ _ _ Shared03.fact1224 fact860 («conditional_rule.sum-t-d» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact862 : TopologyByExample.TDSpace (sp18) :=
  propLogic24 _ _ _ fact861 Shared03.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact863 : T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic58 _ _ _ Shared03.fact872 fact859 («conditional_rule.sum-t1» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact864 : T1Space (sp18) :=
  propLogic24 _ _ _ fact863 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition865 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h1998 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1998
  have h1999 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1998
    exact (inferInstance))
  let : Nonempty Bool := h1999
  have h1997 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h1998
    let h_nonempty := h1999
    exact (inferInstance))
  exact h1997
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition866 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := by
  have h2000 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition865
  let : Nonempty (TopologyByExample.LineWithOrigins Bool) := h2000
  have h1996 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := inferInstance
  exact h1996
private theorem fact867 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2001 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2002 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic74 _ _ _ Shared03.fact16 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact868 : ¬(T2Space (sp18)) :=
  have _h2005 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2006 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic31 _ _ _ Shared03.fact23 («conditional_rule.product-t2» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact869 : TopologyByExample.DSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic7 _ _ fact859 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact870 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic58 _ _ _ Shared03.fact873 fact869 («conditional_rule.sum-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact871 : TopologyByExample.DSpace (sp18) :=
  propLogic24 _ _ _ fact870 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact872 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  have _h2015 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2016 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic67 _ _ _ _ _ Shared03.fact15 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact873 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  have _h2019 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2020 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic31 _ _ _ Shared03.fact20 («conditional_rule.product-sober» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact874 : ¬(AlexandrovDiscrete (sp18)) :=
  have _h2023 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2024 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic31 _ _ _ Shared03.fact1 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact875 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  have _h2027 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2028 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic67 _ _ _ _ _ Shared03.fact18 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact876 : ¬(TopologyByExample.BSpace (sp18)) :=
  have _h2031 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2032 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic31 _ _ _ Shared03.fact3 («conditional_rule.product-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact877 : ¬(TopologyByExample.CSpace (sp18)) :=
  have _h2035 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2036 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic31 _ _ _ Shared03.fact2 («conditional_rule.product-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact878 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact := inferInstance
private theorem fact879 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic58 _ _ _ Shared03.fact865 fact878 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact880 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic24 _ _ _ fact879 Shared03.fact10 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact881 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic20 _ _ _ Shared03.fact860 («conditional_rule.sum-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact882 : ¬(CompactSpace (sp18)) :=
  have _h2045 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2046 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic20 _ _ _ fact881 («conditional_rule.product-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact883 : ¬(LocallyCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) := TopologyByExample.OpenProblemLiteratureSpaces.t1CoreCompact_not_locallyCompact
private theorem fact884 : ¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic31 _ _ _ fact883 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact885 : ¬(LocallyCompactSpace (sp18)) :=
  have _h2051 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2052 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic66 _ _ _ fact884 («conditional_rule.product-locally-compact-factors» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact886 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic20 _ _ _ Shared03.fact862 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact887 : ¬(PrespectralSpace (sp18)) :=
  have _h2057 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2058 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic20 _ _ _ fact886 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact888 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic20 _ _ _ Shared03.fact856 («conditional_rule.sum-coherent» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact889 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  have _h2063 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2064 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic61 _ _ _ _ _ fact888 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact890 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic20 _ _ _ Shared03.fact877 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact891 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  have _h2069 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2070 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic20 _ _ _ fact890 («conditional_rule.product-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact892 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2073 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2074 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic31 _ _ _ Shared03.fact25 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact893 : ¬(Finite (sp18)) :=
  have _h2077 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2078 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic31 _ _ _ Shared03.fact14 («conditional_rule.product-finite» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact894 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic20 _ _ _ Shared03.fact870 («conditional_rule.sum-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact895 : ¬(Countable (sp18)) :=
  have _h2083 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2084 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic20 _ _ _ fact894 («conditional_rule.product-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact896 : ¬(FirstCountableTopology (sp18)) :=
  have _h2087 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  propLogic17 _ _ Shared03.fact0 («conditional_rule.product-first-countable-second-factor» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact897 : ¬(SecondCountableTopology (sp18)) :=
  have _h2090 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  propLogic17 _ _ Shared03.fact19 («conditional_rule.product-second-countable-second-factor» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact898 : ¬(BaireSpace (sp18)) :=
  have _h2093 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition866
  have _h2094 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition103
  propLogic65 _ _ _ _ _ _ _ Shared03.fact4 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact899 : T0Space TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic7 _ _ fact859 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact900 : T0Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic58 _ _ _ Shared03.fact882 fact899 («conditional_rule.sum-t0» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact901 : T0Space (sp18) :=
  propLogic24 _ _ _ fact900 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact902 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact133 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact903 : ¬(T2Space (sp0)) :=
  propLogic28 _ _ _ Shared02.fact174 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact904 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact178 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact905 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact159 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact906 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic28 _ _ _ Shared02.fact59 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact907 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact148 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact908 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact67 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact909 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact72 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact910 : ¬(CompactSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact86 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact911 : LocallyCompactSpace (sp0) :=
  propLogic25 _ _ _ Shared02.fact138 fact754 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact912 : ¬(PrespectralSpace (sp0)) :=
  propLogic21 _ _ _ fact755 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact913 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact79 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact914 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact143 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact915 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact179 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact916 : ¬(Finite (sp0)) :=
  propLogic28 _ _ _ Shared02.fact125 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact917 : ¬(FirstCountableTopology (sp0)) :=
  propLogic28 _ _ _ Shared02.fact130 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact918 : ¬(SecondCountableTopology (sp0)) :=
  propLogic28 _ _ _ Shared02.fact153 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp38)))
private theorem fact919 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic20 _ _ _ fact743 («conditional_rule.sum-t-d» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact920 : ¬(T1Space (sp21)) :=
  propLogic31 _ _ _ Shared03.fact310 («conditional_rule.sum-t1» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact921 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic31 _ _ _ Shared03.fact298 («conditional_rule.sum-kc-space» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact922 : ¬(T2Space (sp21)) :=
  propLogic31 _ _ _ Shared03.fact311 («conditional_rule.sum-t2» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact923 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic20 _ _ _ fact747 («conditional_rule.sum-d-space» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact924 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic20 _ _ _ fact748 («conditional_rule.sum-well-filtered» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact925 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic20 _ _ _ fact749 («conditional_rule.sum-sober» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact926 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic20 _ _ _ fact750 («conditional_rule.sum-alexandrov» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact927 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic20 _ _ _ fact751 («conditional_rule.sum-scott» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact928 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic20 _ _ _ fact752 («conditional_rule.sum-b-space» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact929 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic20 _ _ _ fact753 («conditional_rule.sum-c-space» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact930 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic58 _ _ _ Shared03.fact1062 Shared03.fact290 («conditional_rule.sum-core-compact» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact931 : ¬(CompactSpace (sp21)) :=
  propLogic31 _ _ _ Shared03.fact286 («conditional_rule.sum-compact» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact932 : LocallyCompactSpace (sp21) :=
  propLogic58 _ _ _ fact754 Shared03.fact289 («conditional_rule.sum-locally-compact» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact933 : ¬(PrespectralSpace (sp21)) :=
  propLogic20 _ _ _ fact755 («conditional_rule.sum-compact-open-basis» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact934 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic20 _ _ _ fact756 («conditional_rule.sum-coherent» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact935 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic31 _ _ _ Shared03.fact299 («conditional_rule.sum-noetherian» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact936 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic31 _ _ _ Shared03.fact297 («conditional_rule.sum-zero-dimensional» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact937 : ¬(Finite (sp21)) :=
  propLogic31 _ _ _ Shared03.fact293 («conditional_rule.sum-finite» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact938 : Countable (sp21) :=
  propLogic58 _ _ _ Shared03.fact1068 Shared03.fact291 («conditional_rule.sum-countable» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact939 : FirstCountableTopology (sp21) :=
  propLogic58 _ _ _ fact760 Shared03.fact294 («conditional_rule.sum-first-countable» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact940 : SecondCountableTopology (sp21) :=
  propLogic58 _ _ _ fact761 Shared03.fact304 («conditional_rule.sum-second-countable» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact941 : BaireSpace (sp21) :=
  propLogic58 _ _ _ Shared03.fact1050 Shared03.fact280 («conditional_rule.sum-baire» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact942 : T0Space (sp21) :=
  propLogic58 _ _ _ Shared03.fact1081 Shared03.fact305 («conditional_rule.sum-t0» (X := (sp38)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact943 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic28 _ _ _ Shared00.fact236 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact944 : ¬(T2Space (sp1)) :=
  propLogic28 _ _ _ Shared00.fact268 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact945 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic28 _ _ _ Shared00.fact271 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact946 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic28 _ _ _ Shared00.fact256 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact947 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic28 _ _ _ Shared00.fact187 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact948 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic28 _ _ _ Shared00.fact248 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact949 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic28 _ _ _ Shared00.fact190 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact950 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic28 _ _ _ Shared00.fact194 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact951 : LocallyCompactSpace (sp1) :=
  propLogic25 _ _ _ Shared00.fact240 fact754 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact952 : ¬(PrespectralSpace (sp1)) :=
  propLogic21 _ _ _ fact755 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact953 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic28 _ _ _ Shared00.fact199 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact954 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic28 _ _ _ Shared00.fact244 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact955 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic28 _ _ _ Shared00.fact272 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact956 : ¬(Finite (sp1)) :=
  propLogic28 _ _ _ Shared00.fact230 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact957 : ¬(FirstCountableTopology (sp1)) :=
  propLogic28 _ _ _ Shared00.fact233 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact958 : ¬(SecondCountableTopology (sp1)) :=
  propLogic28 _ _ _ Shared00.fact251 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp38)))
private theorem fact959 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic20 _ _ _ Shared03.fact1496 («conditional_rule.sum-t-d» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact960 : ¬(T1Space (sp19)) :=
  propLogic31 _ _ _ Shared03.fact527 («conditional_rule.sum-t1» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact961 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic31 _ _ _ Shared03.fact518 («conditional_rule.sum-kc-space» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact962 : ¬(T2Space (sp19)) :=
  propLogic31 _ _ _ Shared03.fact528 («conditional_rule.sum-t2» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact963 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic20 _ _ _ Shared03.fact1483 («conditional_rule.sum-d-space» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact964 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic20 _ _ _ Shared03.fact1499 («conditional_rule.sum-well-filtered» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact965 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic20 _ _ _ Shared03.fact1494 («conditional_rule.sum-sober» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact966 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic20 _ _ _ Shared03.fact1469 («conditional_rule.sum-alexandrov» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact967 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic20 _ _ _ Shared03.fact1491 («conditional_rule.sum-scott» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact968 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic20 _ _ _ Shared03.fact1471 («conditional_rule.sum-b-space» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact969 : TopologyByExample.CSpace (sp19) :=
  propLogic58 _ _ _ Shared03.fact1474 Shared03.fact506 («conditional_rule.sum-c-space» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact970 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic58 _ _ _ Shared03.fact1480 Shared03.fact512 («conditional_rule.sum-core-compact» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact971 : CompactSpace (sp19) :=
  propLogic58 _ _ _ Shared03.fact1476 Shared03.fact508 («conditional_rule.sum-compact» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact972 : LocallyCompactSpace (sp19) :=
  propLogic58 _ _ _ Shared03.fact1489 Shared03.fact511 («conditional_rule.sum-locally-compact» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact973 : ¬(PrespectralSpace (sp19)) :=
  propLogic20 _ _ _ Shared03.fact1478 («conditional_rule.sum-compact-open-basis» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact974 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic31 _ _ _ Shared03.fact507 («conditional_rule.sum-coherent» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact975 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic31 _ _ _ Shared03.fact520 («conditional_rule.sum-noetherian» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact976 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic31 _ _ _ Shared03.fact530 («conditional_rule.sum-zero-dimensional» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact977 : ¬(Finite (sp19)) :=
  propLogic31 _ _ _ Shared03.fact515 («conditional_rule.sum-finite» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact978 : Countable (sp19) :=
  propLogic58 _ _ _ Shared03.fact1482 Shared03.fact513 («conditional_rule.sum-countable» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact979 : FirstCountableTopology (sp19) :=
  propLogic58 _ _ _ Shared03.fact1487 Shared03.fact516 («conditional_rule.sum-first-countable» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact980 : SecondCountableTopology (sp19) :=
  propLogic58 _ _ _ Shared03.fact1493 Shared03.fact523 («conditional_rule.sum-second-countable» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact981 : ¬(BaireSpace (sp19)) :=
  propLogic20 _ _ _ Shared03.fact1472 («conditional_rule.sum-baire» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact982 : T0Space (sp19) :=
  propLogic58 _ _ _ Shared03.fact1498 Shared03.fact524 («conditional_rule.sum-t0» (X := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact983 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic31 _ _ _ Shared01.fact288 («conditional_rule.sum-t-d» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact984 : ¬(T1Space (sp6)) :=
  propLogic31 _ _ _ Shared01.fact290 («conditional_rule.sum-t1» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic31 _ _ _ Shared01.fact283 («conditional_rule.sum-kc-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact986 : ¬(T2Space (sp6)) :=
  propLogic31 _ _ _ Shared01.fact291 («conditional_rule.sum-t2» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact987 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic20 _ _ _ Shared03.fact1507 («conditional_rule.sum-d-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact988 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic20 _ _ _ Shared03.fact1523 («conditional_rule.sum-well-filtered» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact989 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic20 _ _ _ Shared03.fact1518 («conditional_rule.sum-sober» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact990 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic31 _ _ _ Shared01.fact273 («conditional_rule.sum-alexandrov» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact991 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact1514 Shared01.fact286 («conditional_rule.sum-scott» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact992 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic31 _ _ _ Shared01.fact274 («conditional_rule.sum-b-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact993 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic31 _ _ _ Shared01.fact276 («conditional_rule.sum-c-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact994 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic31 _ _ _ Shared01.fact279 («conditional_rule.sum-core-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact995 : ¬(CompactSpace (sp6)) :=
  propLogic31 _ _ _ Shared01.fact277 («conditional_rule.sum-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact996 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic31 _ _ _ Shared01.fact284 («conditional_rule.sum-locally-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact997 : ¬(PrespectralSpace (sp6)) :=
  propLogic31 _ _ _ Shared01.fact278 («conditional_rule.sum-compact-open-basis» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact998 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic20 _ _ _ Shared03.fact1505 («conditional_rule.sum-coherent» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact999 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic31 _ _ _ Shared01.fact285 («conditional_rule.sum-noetherian» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1000 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic31 _ _ _ Shared01.fact293 («conditional_rule.sum-zero-dimensional» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1001 : ¬(Finite (sp6)) :=
  propLogic31 _ _ _ Shared01.fact282 («conditional_rule.sum-finite» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1002 : ¬(Countable (sp6)) :=
  propLogic31 _ _ _ Shared01.fact280 («conditional_rule.sum-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1003 : FirstCountableTopology (sp6) :=
  propLogic58 _ _ _ Shared03.fact1510 fact695 («conditional_rule.sum-first-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1004 : ¬(SecondCountableTopology (sp6)) :=
  propLogic20 _ _ _ Shared03.fact1516 («conditional_rule.sum-second-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1005 : BaireSpace (sp6) :=
  propLogic58 _ _ _ Shared03.fact1503 Shared01.fact275 («conditional_rule.sum-baire» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1006 : T0Space (sp6) :=
  propLogic58 _ _ _ Shared03.fact1521 Shared01.fact289 («conditional_rule.sum-t0» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1007 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic20 _ _ _ fact786 («conditional_rule.sum-t-d» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1008 : ¬(T1Space (sp33)) :=
  propLogic31 _ _ _ Shared03.fact527 («conditional_rule.sum-t1» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1009 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic31 _ _ _ Shared03.fact518 («conditional_rule.sum-kc-space» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1010 : ¬(T2Space (sp33)) :=
  propLogic31 _ _ _ Shared03.fact528 («conditional_rule.sum-t2» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1011 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic20 _ _ _ fact790 («conditional_rule.sum-d-space» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1012 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic20 _ _ _ fact791 («conditional_rule.sum-well-filtered» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1013 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic20 _ _ _ fact792 («conditional_rule.sum-sober» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1014 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic20 _ _ _ fact793 («conditional_rule.sum-alexandrov» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1015 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic58 _ _ _ fact794 Shared03.fact522 («conditional_rule.sum-scott» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1016 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic20 _ _ _ fact795 («conditional_rule.sum-b-space» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1017 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic20 _ _ _ fact796 («conditional_rule.sum-c-space» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1018 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic20 _ _ _ fact797 («conditional_rule.sum-core-compact» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1019 : ¬(CompactSpace (sp33)) :=
  propLogic20 _ _ _ fact798 («conditional_rule.sum-compact» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1020 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic20 _ _ _ fact799 («conditional_rule.sum-locally-compact» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1021 : ¬(PrespectralSpace (sp33)) :=
  propLogic20 _ _ _ fact800 («conditional_rule.sum-compact-open-basis» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1022 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic31 _ _ _ Shared03.fact507 («conditional_rule.sum-coherent» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1023 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic31 _ _ _ Shared03.fact520 («conditional_rule.sum-noetherian» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1024 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic31 _ _ _ Shared03.fact530 («conditional_rule.sum-zero-dimensional» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1025 : ¬(Finite (sp33)) :=
  propLogic31 _ _ _ Shared03.fact515 («conditional_rule.sum-finite» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1026 : ¬(Countable (sp33)) :=
  propLogic20 _ _ _ fact805 («conditional_rule.sum-countable» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1027 : FirstCountableTopology (sp33) :=
  propLogic58 _ _ _ fact806 Shared03.fact516 («conditional_rule.sum-first-countable» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1028 : SecondCountableTopology (sp33) :=
  propLogic58 _ _ _ fact807 Shared03.fact523 («conditional_rule.sum-second-countable» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1029 : ¬(BaireSpace (sp33)) :=
  propLogic20 _ _ _ fact808 («conditional_rule.sum-baire» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1030 : T0Space (sp33) :=
  propLogic58 _ _ _ fact809 Shared03.fact524 («conditional_rule.sum-t0» (X := (sp53)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1031 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic31 _ _ _ Shared01.fact288 («conditional_rule.sum-t-d» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1032 : ¬(T1Space (sp4)) :=
  propLogic31 _ _ _ Shared01.fact290 («conditional_rule.sum-t1» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1033 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic31 _ _ _ Shared01.fact283 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1034 : ¬(T2Space (sp4)) :=
  propLogic31 _ _ _ Shared01.fact291 («conditional_rule.sum-t2» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1035 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic20 _ _ _ Shared01.fact1486 («conditional_rule.sum-d-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1036 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic20 _ _ _ Shared01.fact1498 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1037 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic20 _ _ _ Shared01.fact1494 («conditional_rule.sum-sober» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1038 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic31 _ _ _ Shared01.fact273 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1039 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic58 _ _ _ Shared01.fact1490 Shared01.fact286 («conditional_rule.sum-scott» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1040 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic31 _ _ _ Shared01.fact274 («conditional_rule.sum-b-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1041 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic31 _ _ _ Shared01.fact276 («conditional_rule.sum-c-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1042 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic31 _ _ _ Shared01.fact279 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1043 : ¬(CompactSpace (sp4)) :=
  propLogic31 _ _ _ Shared01.fact277 («conditional_rule.sum-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1044 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic31 _ _ _ Shared01.fact284 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1045 : ¬(PrespectralSpace (sp4)) :=
  propLogic31 _ _ _ Shared01.fact278 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1046 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic20 _ _ _ Shared01.fact1484 («conditional_rule.sum-coherent» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1047 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic31 _ _ _ Shared01.fact285 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1048 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic31 _ _ _ Shared01.fact293 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1049 : ¬(Finite (sp4)) :=
  propLogic31 _ _ _ Shared01.fact282 («conditional_rule.sum-finite» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1050 : ¬(Countable (sp4)) :=
  propLogic31 _ _ _ Shared01.fact280 («conditional_rule.sum-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1051 : FirstCountableTopology (sp4) :=
  propLogic58 _ _ _ Shared01.fact1488 fact695 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1052 : SecondCountableTopology (sp4) :=
  propLogic58 _ _ _ Shared01.fact1492 fact696 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1053 : BaireSpace (sp4) :=
  propLogic58 _ _ _ Shared01.fact1482 Shared01.fact275 («conditional_rule.sum-baire» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1054 : T0Space (sp4) :=
  propLogic58 _ _ _ Shared01.fact1496 Shared01.fact289 («conditional_rule.sum-t0» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp57)))
private theorem fact1055 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic31 _ _ _ Shared01.fact288 («conditional_rule.sum-t-d» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1056 : ¬(T1Space (sp12)) :=
  propLogic31 _ _ _ Shared01.fact290 («conditional_rule.sum-t1» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1057 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic31 _ _ _ Shared01.fact283 («conditional_rule.sum-kc-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1058 : ¬(T2Space (sp12)) :=
  propLogic31 _ _ _ Shared01.fact291 («conditional_rule.sum-t2» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1059 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact1482 («conditional_rule.sum-d-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1060 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact1497 («conditional_rule.sum-well-filtered» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1061 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic20 _ _ _ Shared00.fact1492 («conditional_rule.sum-sober» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1062 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic31 _ _ _ Shared01.fact273 («conditional_rule.sum-alexandrov» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1063 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic58 _ _ _ Shared00.fact1488 Shared01.fact286 («conditional_rule.sum-scott» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1064 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic31 _ _ _ Shared01.fact274 («conditional_rule.sum-b-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1065 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic31 _ _ _ Shared01.fact276 («conditional_rule.sum-c-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1066 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic31 _ _ _ Shared01.fact279 («conditional_rule.sum-core-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1067 : ¬(CompactSpace (sp12)) :=
  propLogic31 _ _ _ Shared01.fact277 («conditional_rule.sum-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1068 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic31 _ _ _ Shared01.fact284 («conditional_rule.sum-locally-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1069 : ¬(PrespectralSpace (sp12)) :=
  propLogic31 _ _ _ Shared01.fact278 («conditional_rule.sum-compact-open-basis» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1070 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic58 _ _ _ Shared00.fact1480 fact694 («conditional_rule.sum-coherent» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1071 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic31 _ _ _ Shared01.fact285 («conditional_rule.sum-noetherian» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1072 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic31 _ _ _ Shared01.fact293 («conditional_rule.sum-zero-dimensional» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1073 : ¬(Finite (sp12)) :=
  propLogic31 _ _ _ Shared01.fact282 («conditional_rule.sum-finite» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1074 : ¬(Countable (sp12)) :=
  propLogic31 _ _ _ Shared01.fact280 («conditional_rule.sum-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1075 : FirstCountableTopology (sp12) :=
  propLogic58 _ _ _ Shared00.fact1485 fact695 («conditional_rule.sum-first-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1076 : ¬(SecondCountableTopology (sp12)) :=
  propLogic20 _ _ _ Shared00.fact1490 («conditional_rule.sum-second-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1077 : BaireSpace (sp12) :=
  propLogic58 _ _ _ Shared00.fact1474 Shared01.fact275 («conditional_rule.sum-baire» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1078 : T0Space (sp12) :=
  propLogic58 _ _ _ Shared00.fact1495 Shared01.fact289 («conditional_rule.sum-t0» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1079 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic31 _ _ _ Shared01.fact288 («conditional_rule.sum-t-d» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1080 : ¬(T1Space (sp10)) :=
  propLogic31 _ _ _ Shared01.fact290 («conditional_rule.sum-t1» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1081 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic31 _ _ _ Shared01.fact283 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1082 : ¬(T2Space (sp10)) :=
  propLogic31 _ _ _ Shared01.fact291 («conditional_rule.sum-t2» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1083 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1404 («conditional_rule.sum-d-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1084 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1421 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1085 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1416 («conditional_rule.sum-sober» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1086 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic31 _ _ _ Shared01.fact273 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1087 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic58 _ _ _ Shared02.fact1411 Shared01.fact286 («conditional_rule.sum-scott» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1088 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic31 _ _ _ Shared01.fact274 («conditional_rule.sum-b-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1089 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic31 _ _ _ Shared01.fact276 («conditional_rule.sum-c-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1090 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic31 _ _ _ Shared01.fact279 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1091 : ¬(CompactSpace (sp10)) :=
  propLogic31 _ _ _ Shared01.fact277 («conditional_rule.sum-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1092 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic31 _ _ _ Shared01.fact284 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1093 : ¬(PrespectralSpace (sp10)) :=
  propLogic31 _ _ _ Shared01.fact278 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1094 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic58 _ _ _ Shared02.fact1402 fact694 («conditional_rule.sum-coherent» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1095 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic31 _ _ _ Shared01.fact285 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1096 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic31 _ _ _ Shared01.fact293 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1097 : ¬(Finite (sp10)) :=
  propLogic31 _ _ _ Shared01.fact282 («conditional_rule.sum-finite» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1098 : ¬(Countable (sp10)) :=
  propLogic31 _ _ _ Shared01.fact280 («conditional_rule.sum-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1099 : FirstCountableTopology (sp10) :=
  propLogic58 _ _ _ Shared02.fact1407 fact695 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1100 : SecondCountableTopology (sp10) :=
  propLogic58 _ _ _ Shared02.fact1414 fact696 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1101 : BaireSpace (sp10) :=
  propLogic58 _ _ _ Shared02.fact1397 Shared01.fact275 («conditional_rule.sum-baire» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1102 : T0Space (sp10) :=
  propLogic58 _ _ _ Shared02.fact1419 Shared01.fact289 («conditional_rule.sum-t0» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp57)))
private theorem fact1103 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic31 _ _ _ Shared02.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1104 : ¬(T1Space (sp9)) :=
  propLogic31 _ _ _ Shared02.fact576 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1105 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic31 _ _ _ Shared02.fact566 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1106 : ¬(T2Space (sp9)) :=
  propLogic31 _ _ _ Shared02.fact577 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1107 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic20 _ _ _ Shared00.fact665 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1108 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic20 _ _ _ Shared00.fact706 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1109 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic20 _ _ _ Shared00.fact699 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1110 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic31 _ _ _ Shared02.fact539 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1111 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic58 _ _ _ Shared00.fact690 Shared02.fact571 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1112 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic31 _ _ _ Shared02.fact544 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1113 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic31 _ _ _ Shared02.fact547 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1114 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic31 _ _ _ Shared02.fact553 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1115 : CompactSpace (sp9) :=
  propLogic58 _ _ _ Shared00.fact663 Shared02.fact550 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1116 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic31 _ _ _ Shared02.fact567 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1117 : ¬(PrespectralSpace (sp9)) :=
  propLogic31 _ _ _ Shared02.fact552 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1118 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic20 _ _ _ Shared00.fact662 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1119 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic31 _ _ _ Shared02.fact569 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1120 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic31 _ _ _ Shared02.fact580 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1121 : ¬(Finite (sp9)) :=
  propLogic31 _ _ _ Shared02.fact562 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1122 : ¬(Countable (sp9)) :=
  propLogic31 _ _ _ Shared02.fact554 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1123 : FirstCountableTopology (sp9) :=
  propLogic58 _ _ _ Shared00.fact673 Shared02.fact564 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1124 : ¬(SecondCountableTopology (sp9)) :=
  propLogic20 _ _ _ Shared00.fact697 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1125 : ¬(BaireSpace (sp9)) :=
  propLogic31 _ _ _ Shared02.fact546 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1126 : T0Space (sp9) :=
  propLogic58 _ _ _ Shared00.fact704 Shared02.fact575 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp59)))
private theorem fact1127 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1128 : ¬(T1Space (sp13)) :=
  propLogic31 _ _ _ Shared02.fact576 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1129 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact566 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1130 : ¬(T2Space (sp13)) :=
  propLogic31 _ _ _ Shared02.fact577 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1131 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic20 _ _ _ Shared01.fact758 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1132 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic20 _ _ _ Shared01.fact794 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1133 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic20 _ _ _ Shared01.fact786 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1134 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic31 _ _ _ Shared02.fact539 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1135 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic58 _ _ _ Shared01.fact776 Shared02.fact571 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1136 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact544 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1137 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact547 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1138 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact553 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1139 : CompactSpace (sp13) :=
  propLogic58 _ _ _ Shared01.fact755 Shared02.fact550 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1140 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact567 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1141 : ¬(PrespectralSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact552 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1142 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic20 _ _ _ Shared01.fact754 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1143 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact569 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1144 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact580 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1145 : ¬(Finite (sp13)) :=
  propLogic31 _ _ _ Shared02.fact562 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1146 : ¬(Countable (sp13)) :=
  propLogic31 _ _ _ Shared02.fact554 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1147 : FirstCountableTopology (sp13) :=
  propLogic58 _ _ _ Shared01.fact767 Shared02.fact564 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1148 : SecondCountableTopology (sp13) :=
  propLogic58 _ _ _ Shared01.fact781 fact697 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1149 : ¬(BaireSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact546 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1150 : T0Space (sp13) :=
  propLogic58 _ _ _ Shared01.fact792 Shared02.fact575 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1151 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic31 _ _ _ Shared01.fact139 («conditional_rule.sum-t-d» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1152 : ¬(T1Space (sp5)) :=
  propLogic31 _ _ _ Shared01.fact140 («conditional_rule.sum-t1» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1153 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic31 _ _ _ Shared01.fact142 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1154 : ¬(T2Space (sp5)) :=
  propLogic31 _ _ _ Shared01.fact151 («conditional_rule.sum-t2» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1155 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic20 _ _ _ Shared00.fact1517 («conditional_rule.sum-d-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1156 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic20 _ _ _ Shared00.fact1536 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1157 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic20 _ _ _ Shared00.fact1531 («conditional_rule.sum-sober» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1158 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic31 _ _ _ Shared01.fact91 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1159 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic58 _ _ _ Shared00.fact1525 Shared01.fact146 («conditional_rule.sum-scott» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1160 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic31 _ _ _ Shared01.fact100 («conditional_rule.sum-b-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1161 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic31 _ _ _ Shared01.fact103 («conditional_rule.sum-c-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1162 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic31 _ _ _ Shared01.fact116 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1163 : CompactSpace (sp5) :=
  propLogic58 _ _ _ Shared00.fact1515 Shared01.fact109 («conditional_rule.sum-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1164 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic31 _ _ _ Shared01.fact144 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1165 : ¬(PrespectralSpace (sp5)) :=
  propLogic31 _ _ _ Shared01.fact112 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1166 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic20 _ _ _ Shared00.fact1510 («conditional_rule.sum-coherent» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1167 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic31 _ _ _ Shared01.fact134 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1168 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic31 _ _ _ Shared01.fact154 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1169 : ¬(Finite (sp5)) :=
  propLogic31 _ _ _ Shared01.fact128 («conditional_rule.sum-finite» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1170 : ¬(Countable (sp5)) :=
  propLogic31 _ _ _ Shared01.fact118 («conditional_rule.sum-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1171 : FirstCountableTopology (sp5) :=
  propLogic58 _ _ _ Shared00.fact1520 Shared01.fact131 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1172 : SecondCountableTopology (sp5) :=
  propLogic58 _ _ _ Shared00.fact1529 fact698 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1173 : BaireSpace (sp5) :=
  propLogic58 _ _ _ Shared00.fact1507 Shared01.fact101 («conditional_rule.sum-baire» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1174 : T0Space (sp5) :=
  propLogic58 _ _ _ Shared00.fact1534 Shared01.fact150 («conditional_rule.sum-t0» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp42)))
private theorem fact1175 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic31 _ _ _ Shared02.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1176 : ¬(T1Space (sp8)) :=
  propLogic31 _ _ _ Shared02.fact576 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1177 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic31 _ _ _ Shared02.fact566 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1178 : ¬(T2Space (sp8)) :=
  propLogic31 _ _ _ Shared02.fact577 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1179 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic20 _ _ _ Shared00.fact607 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1180 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic20 _ _ _ Shared00.fact657 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1181 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic20 _ _ _ Shared00.fact645 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1182 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic31 _ _ _ Shared02.fact539 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1183 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic58 _ _ _ Shared00.fact632 Shared02.fact571 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1184 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic31 _ _ _ Shared02.fact544 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1185 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic31 _ _ _ Shared02.fact547 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1186 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic31 _ _ _ Shared02.fact553 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1187 : CompactSpace (sp8) :=
  propLogic58 _ _ _ Shared00.fact603 Shared02.fact550 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1188 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic31 _ _ _ Shared02.fact567 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1189 : ¬(PrespectralSpace (sp8)) :=
  propLogic31 _ _ _ Shared02.fact552 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1190 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic58 _ _ _ Shared00.fact602 Shared02.fact549 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1191 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic31 _ _ _ Shared02.fact569 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1192 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic31 _ _ _ Shared02.fact580 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1193 : ¬(Finite (sp8)) :=
  propLogic31 _ _ _ Shared02.fact562 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1194 : ¬(Countable (sp8)) :=
  propLogic31 _ _ _ Shared02.fact554 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1195 : FirstCountableTopology (sp8) :=
  propLogic58 _ _ _ Shared00.fact620 Shared02.fact564 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1196 : ¬(SecondCountableTopology (sp8)) :=
  propLogic20 _ _ _ Shared00.fact639 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1197 : ¬(BaireSpace (sp8)) :=
  propLogic31 _ _ _ Shared02.fact546 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1198 : T0Space (sp8) :=
  propLogic58 _ _ _ Shared00.fact654 Shared02.fact575 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp59)))
private theorem fact1199 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic31 _ _ _ Shared02.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1200 : ¬(T1Space (sp16)) :=
  propLogic31 _ _ _ Shared02.fact576 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1201 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic31 _ _ _ Shared02.fact566 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1202 : ¬(T2Space (sp16)) :=
  propLogic31 _ _ _ Shared02.fact577 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1203 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic20 _ _ _ Shared01.fact802 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1204 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic20 _ _ _ Shared01.fact814 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1205 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic20 _ _ _ Shared01.fact810 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1206 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic31 _ _ _ Shared02.fact539 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1207 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic58 _ _ _ Shared01.fact806 Shared02.fact571 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1208 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic31 _ _ _ Shared02.fact544 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1209 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic31 _ _ _ Shared02.fact547 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1210 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic31 _ _ _ Shared02.fact553 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1211 : CompactSpace (sp16) :=
  propLogic58 _ _ _ Shared01.fact800 Shared02.fact550 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1212 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic31 _ _ _ Shared02.fact567 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1213 : ¬(PrespectralSpace (sp16)) :=
  propLogic31 _ _ _ Shared02.fact552 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1214 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic58 _ _ _ Shared01.fact799 Shared02.fact549 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1215 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic31 _ _ _ Shared02.fact569 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1216 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic31 _ _ _ Shared02.fact580 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1217 : ¬(Finite (sp16)) :=
  propLogic31 _ _ _ Shared02.fact562 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1218 : ¬(Countable (sp16)) :=
  propLogic31 _ _ _ Shared02.fact554 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1219 : FirstCountableTopology (sp16) :=
  propLogic58 _ _ _ Shared01.fact804 Shared02.fact564 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1220 : SecondCountableTopology (sp16) :=
  propLogic58 _ _ _ Shared01.fact808 fact697 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1221 : ¬(BaireSpace (sp16)) :=
  propLogic31 _ _ _ Shared02.fact546 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1222 : T0Space (sp16) :=
  propLogic58 _ _ _ Shared01.fact812 Shared02.fact575 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp59)))
private theorem fact1223 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic31 _ _ _ Shared01.fact139 («conditional_rule.sum-t-d» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1224 : ¬(T1Space (sp11)) :=
  propLogic31 _ _ _ Shared01.fact140 («conditional_rule.sum-t1» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1225 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic31 _ _ _ Shared01.fact142 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1226 : ¬(T2Space (sp11)) :=
  propLogic31 _ _ _ Shared01.fact151 («conditional_rule.sum-t2» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1227 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic20 _ _ _ Shared02.fact1463 («conditional_rule.sum-d-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1228 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic20 _ _ _ Shared02.fact1469 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1229 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic20 _ _ _ Shared02.fact1467 («conditional_rule.sum-sober» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1230 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic31 _ _ _ Shared01.fact91 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1231 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic58 _ _ _ Shared02.fact1465 Shared01.fact146 («conditional_rule.sum-scott» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1232 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic31 _ _ _ Shared01.fact100 («conditional_rule.sum-b-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1233 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic31 _ _ _ Shared01.fact103 («conditional_rule.sum-c-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1234 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic31 _ _ _ Shared01.fact116 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1235 : CompactSpace (sp11) :=
  propLogic58 _ _ _ Shared02.fact1462 Shared01.fact109 («conditional_rule.sum-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1236 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic31 _ _ _ Shared01.fact144 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1237 : ¬(PrespectralSpace (sp11)) :=
  propLogic31 _ _ _ Shared01.fact112 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1238 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic58 _ _ _ Shared02.fact1461 Shared01.fact107 («conditional_rule.sum-coherent» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1239 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic31 _ _ _ Shared01.fact134 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1240 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic31 _ _ _ Shared01.fact154 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1241 : ¬(Finite (sp11)) :=
  propLogic31 _ _ _ Shared01.fact128 («conditional_rule.sum-finite» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1242 : ¬(Countable (sp11)) :=
  propLogic31 _ _ _ Shared01.fact118 («conditional_rule.sum-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1243 : FirstCountableTopology (sp11) :=
  propLogic58 _ _ _ Shared02.fact1464 Shared01.fact131 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1244 : SecondCountableTopology (sp11) :=
  propLogic58 _ _ _ Shared02.fact1466 fact698 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1245 : BaireSpace (sp11) :=
  propLogic58 _ _ _ Shared02.fact1460 Shared01.fact101 («conditional_rule.sum-baire» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1246 : T0Space (sp11) :=
  propLogic58 _ _ _ Shared02.fact1468 Shared01.fact150 («conditional_rule.sum-t0» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp42)))
private theorem fact1247 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic82 _ _ _ Shared01.fact470 («conditional_rule.sum-t-d» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1248 : ¬(T1Space (sp2)) :=
  propLogic82 _ _ _ Shared00.fact1468 («conditional_rule.sum-t1» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1249 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic62 _ _ _ fact867 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1250 : ¬(T2Space (sp2)) :=
  propLogic62 _ _ _ fact868 («conditional_rule.sum-t2» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1251 : TopologyByExample.DSpace (sp2) :=
  propLogic63 _ _ _ Shared01.fact445 fact871 («conditional_rule.sum-d-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1252 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic62 _ _ _ fact872 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1253 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic62 _ _ _ fact873 («conditional_rule.sum-sober» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1254 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic62 _ _ _ fact874 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1255 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic62 _ _ _ fact875 («conditional_rule.sum-scott» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1256 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic62 _ _ _ fact876 («conditional_rule.sum-b-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1257 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic62 _ _ _ fact877 («conditional_rule.sum-c-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1258 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic63 _ _ _ Shared01.fact429 fact880 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1259 : ¬(CompactSpace (sp2)) :=
  propLogic62 _ _ _ fact882 («conditional_rule.sum-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1260 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic62 _ _ _ fact885 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1261 : ¬(PrespectralSpace (sp2)) :=
  propLogic62 _ _ _ fact887 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1262 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic62 _ _ _ fact889 («conditional_rule.sum-coherent» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1263 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic62 _ _ _ fact891 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1264 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic62 _ _ _ fact892 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1265 : ¬(Finite (sp2)) :=
  propLogic62 _ _ _ fact893 («conditional_rule.sum-finite» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1266 : ¬(Countable (sp2)) :=
  propLogic62 _ _ _ fact895 («conditional_rule.sum-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1267 : ¬(FirstCountableTopology (sp2)) :=
  propLogic62 _ _ _ fact896 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1268 : ¬(SecondCountableTopology (sp2)) :=
  propLogic62 _ _ _ fact897 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1269 : ¬(BaireSpace (sp2)) :=
  propLogic62 _ _ _ fact898 («conditional_rule.sum-baire» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1270 : T0Space (sp2) :=
  propLogic63 _ _ _ Shared01.fact474 fact901 («conditional_rule.sum-t0» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1271 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic20 _ _ _ fact835 («conditional_rule.sum-t-d» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1272 : ¬(T1Space (sp30)) :=
  propLogic31 _ _ _ Shared03.fact527 («conditional_rule.sum-t1» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1273 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic31 _ _ _ Shared03.fact518 («conditional_rule.sum-kc-space» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1274 : ¬(T2Space (sp30)) :=
  propLogic31 _ _ _ Shared03.fact528 («conditional_rule.sum-t2» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1275 : TopologyByExample.DSpace (sp30) :=
  propLogic58 _ _ _ fact839 Shared03.fact514 («conditional_rule.sum-d-space» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1276 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic58 _ _ _ fact840 Shared03.fact529 («conditional_rule.sum-well-filtered» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1277 : TopologyByExample.SoberSpace (sp30) :=
  propLogic58 _ _ _ fact841 Shared03.fact525 («conditional_rule.sum-sober» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1278 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic20 _ _ _ fact842 («conditional_rule.sum-alexandrov» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1279 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic58 _ _ _ fact843 Shared03.fact522 («conditional_rule.sum-scott» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1280 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic20 _ _ _ fact844 («conditional_rule.sum-b-space» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1281 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic20 _ _ _ fact845 («conditional_rule.sum-c-space» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1282 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic20 _ _ _ fact846 («conditional_rule.sum-core-compact» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1283 : ¬(CompactSpace (sp30)) :=
  propLogic20 _ _ _ fact847 («conditional_rule.sum-compact» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1284 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic20 _ _ _ fact848 («conditional_rule.sum-locally-compact» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1285 : ¬(PrespectralSpace (sp30)) :=
  propLogic20 _ _ _ fact849 («conditional_rule.sum-compact-open-basis» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1286 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic31 _ _ _ Shared03.fact507 («conditional_rule.sum-coherent» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1287 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic31 _ _ _ Shared03.fact520 («conditional_rule.sum-noetherian» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1288 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic31 _ _ _ Shared03.fact530 («conditional_rule.sum-zero-dimensional» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1289 : ¬(Finite (sp30)) :=
  propLogic31 _ _ _ Shared03.fact515 («conditional_rule.sum-finite» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1290 : ¬(Countable (sp30)) :=
  propLogic20 _ _ _ fact854 («conditional_rule.sum-countable» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1291 : ¬(FirstCountableTopology (sp30)) :=
  propLogic20 _ _ _ fact855 («conditional_rule.sum-first-countable» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1292 : ¬(SecondCountableTopology (sp30)) :=
  propLogic20 _ _ _ fact856 («conditional_rule.sum-second-countable» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1293 : ¬(BaireSpace (sp30)) :=
  propLogic20 _ _ _ fact857 («conditional_rule.sum-baire» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1294 : T0Space (sp30) :=
  propLogic58 _ _ _ fact858 Shared03.fact524 («conditional_rule.sum-t0» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1295 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic20 _ _ _ fact810 («conditional_rule.sum-t-d» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1296 : ¬(T1Space (sp20)) :=
  propLogic31 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1297 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic31 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1298 : ¬(T2Space (sp20)) :=
  propLogic31 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1299 : TopologyByExample.DSpace (sp20) :=
  propLogic58 _ _ _ fact814 Shared02.fact286 («conditional_rule.sum-d-space» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1300 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic58 _ _ _ fact815 Shared02.fact330 («conditional_rule.sum-well-filtered» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1301 : TopologyByExample.SoberSpace (sp20) :=
  propLogic58 _ _ _ fact816 Shared02.fact313 («conditional_rule.sum-sober» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1302 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic20 _ _ _ fact817 («conditional_rule.sum-alexandrov» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1303 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic58 _ _ _ fact819 Shared02.fact305 («conditional_rule.sum-scott» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1304 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic20 _ _ _ fact820 («conditional_rule.sum-b-space» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1305 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic20 _ _ _ fact821 («conditional_rule.sum-c-space» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1306 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic20 _ _ _ fact822 («conditional_rule.sum-core-compact» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1307 : ¬(CompactSpace (sp20)) :=
  propLogic20 _ _ _ fact823 («conditional_rule.sum-compact» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1308 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic20 _ _ _ fact824 («conditional_rule.sum-locally-compact» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1309 : ¬(PrespectralSpace (sp20)) :=
  propLogic20 _ _ _ fact825 («conditional_rule.sum-compact-open-basis» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1310 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic20 _ _ _ fact826 («conditional_rule.sum-coherent» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1311 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic31 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1312 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic31 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1313 : ¬(Finite (sp20)) :=
  propLogic31 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1314 : ¬(Countable (sp20)) :=
  propLogic31 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1315 : FirstCountableTopology (sp20) :=
  propLogic58 _ _ _ fact831 Shared02.fact293 («conditional_rule.sum-first-countable» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1316 : ¬(SecondCountableTopology (sp20)) :=
  propLogic31 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1317 : ¬(BaireSpace (sp20)) :=
  propLogic20 _ _ _ fact833 («conditional_rule.sum-baire» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1318 : T0Space (sp20) :=
  propLogic58 _ _ _ fact834 Shared02.fact321 («conditional_rule.sum-t0» (X := (sp50)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1319 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic28 _ _ _ Shared01.fact288 («conditional_rule.sum-t-d» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1320 : ¬(T1Space (sp27)) :=
  propLogic28 _ _ _ Shared01.fact290 («conditional_rule.sum-t1» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1321 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic28 _ _ _ Shared01.fact283 («conditional_rule.sum-kc-space» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1322 : ¬(T2Space (sp27)) :=
  propLogic28 _ _ _ Shared01.fact291 («conditional_rule.sum-t2» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1323 : TopologyByExample.DSpace (sp27) :=
  propLogic25 _ _ _ Shared01.fact281 Shared02.fact886 («conditional_rule.sum-d-space» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1324 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic25 _ _ _ Shared01.fact292 Shared02.fact913 («conditional_rule.sum-well-filtered» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1325 : TopologyByExample.SoberSpace (sp27) :=
  propLogic25 _ _ _ Shared01.fact287 Shared02.fact903 («conditional_rule.sum-sober» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1326 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic28 _ _ _ Shared01.fact273 («conditional_rule.sum-alexandrov» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1327 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic25 _ _ _ Shared01.fact286 Shared02.fact896 («conditional_rule.sum-scott» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1328 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic28 _ _ _ Shared01.fact274 («conditional_rule.sum-b-space» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1329 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic28 _ _ _ Shared01.fact276 («conditional_rule.sum-c-space» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1330 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic28 _ _ _ Shared01.fact279 («conditional_rule.sum-core-compact» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1331 : ¬(CompactSpace (sp27)) :=
  propLogic28 _ _ _ Shared01.fact277 («conditional_rule.sum-compact» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1332 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic28 _ _ _ Shared01.fact284 («conditional_rule.sum-locally-compact» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1333 : ¬(PrespectralSpace (sp27)) :=
  propLogic28 _ _ _ Shared01.fact278 («conditional_rule.sum-compact-open-basis» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1334 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic21 _ _ _ Shared02.fact870 («conditional_rule.sum-coherent» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1335 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic28 _ _ _ Shared01.fact285 («conditional_rule.sum-noetherian» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1336 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic28 _ _ _ Shared01.fact293 («conditional_rule.sum-zero-dimensional» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1337 : ¬(Finite (sp27)) :=
  propLogic28 _ _ _ Shared01.fact282 («conditional_rule.sum-finite» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1338 : ¬(Countable (sp27)) :=
  propLogic28 _ _ _ Shared01.fact280 («conditional_rule.sum-countable» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1339 : FirstCountableTopology (sp27) :=
  propLogic25 _ _ _ fact695 Shared02.fact890 («conditional_rule.sum-first-countable» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1340 : ¬(SecondCountableTopology (sp27)) :=
  propLogic21 _ _ _ Shared02.fact899 («conditional_rule.sum-second-countable» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1341 : BaireSpace (sp27) :=
  propLogic25 _ _ _ Shared01.fact275 Shared02.fact865 («conditional_rule.sum-baire» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1342 : T0Space (sp27) :=
  propLogic25 _ _ _ Shared01.fact289 Shared02.fact905 («conditional_rule.sum-t0» (X := (sp57)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1343 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic20 _ _ _ Shared01.fact288 («conditional_rule.sum-t-d» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1344 : ¬(T1Space (sp40)) :=
  propLogic20 _ _ _ Shared01.fact290 («conditional_rule.sum-t1» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1345 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic20 _ _ _ Shared01.fact283 («conditional_rule.sum-kc-space» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1346 : ¬(T2Space (sp40)) :=
  propLogic20 _ _ _ Shared01.fact291 («conditional_rule.sum-t2» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1347 : TopologyByExample.DSpace (sp40) :=
  propLogic58 _ _ _ Shared01.fact281 Shared03.fact514 («conditional_rule.sum-d-space» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1348 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic58 _ _ _ Shared01.fact292 Shared03.fact529 («conditional_rule.sum-well-filtered» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1349 : TopologyByExample.SoberSpace (sp40) :=
  propLogic58 _ _ _ Shared01.fact287 Shared03.fact525 («conditional_rule.sum-sober» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1350 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic20 _ _ _ Shared01.fact273 («conditional_rule.sum-alexandrov» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1351 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic58 _ _ _ Shared01.fact286 Shared03.fact522 («conditional_rule.sum-scott» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1352 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic20 _ _ _ Shared01.fact274 («conditional_rule.sum-b-space» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1353 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic20 _ _ _ Shared01.fact276 («conditional_rule.sum-c-space» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1354 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic20 _ _ _ Shared01.fact279 («conditional_rule.sum-core-compact» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1355 : ¬(CompactSpace (sp40)) :=
  propLogic20 _ _ _ Shared01.fact277 («conditional_rule.sum-compact» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1356 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic20 _ _ _ Shared01.fact284 («conditional_rule.sum-locally-compact» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1357 : ¬(PrespectralSpace (sp40)) :=
  propLogic20 _ _ _ Shared01.fact278 («conditional_rule.sum-compact-open-basis» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1358 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic31 _ _ _ Shared03.fact507 («conditional_rule.sum-coherent» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1359 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic20 _ _ _ Shared01.fact285 («conditional_rule.sum-noetherian» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1360 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic20 _ _ _ Shared01.fact293 («conditional_rule.sum-zero-dimensional» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1361 : ¬(Finite (sp40)) :=
  propLogic20 _ _ _ Shared01.fact282 («conditional_rule.sum-finite» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1362 : ¬(Countable (sp40)) :=
  propLogic20 _ _ _ Shared01.fact280 («conditional_rule.sum-countable» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1363 : FirstCountableTopology (sp40) :=
  propLogic58 _ _ _ fact695 Shared03.fact516 («conditional_rule.sum-first-countable» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1364 : SecondCountableTopology (sp40) :=
  propLogic58 _ _ _ fact696 Shared03.fact523 («conditional_rule.sum-second-countable» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1365 : BaireSpace (sp40) :=
  propLogic58 _ _ _ Shared01.fact275 Shared03.fact505 («conditional_rule.sum-baire» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1366 : T0Space (sp40) :=
  propLogic58 _ _ _ Shared01.fact289 Shared03.fact524 («conditional_rule.sum-t0» (X := (sp57)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1367 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic20 _ _ _ Shared01.fact288 («conditional_rule.sum-t-d» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1368 : ¬(T1Space (sp32)) :=
  propLogic20 _ _ _ Shared01.fact290 («conditional_rule.sum-t1» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1369 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic20 _ _ _ Shared01.fact283 («conditional_rule.sum-kc-space» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1370 : ¬(T2Space (sp32)) :=
  propLogic20 _ _ _ Shared01.fact291 («conditional_rule.sum-t2» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1371 : TopologyByExample.DSpace (sp32) :=
  propLogic58 _ _ _ Shared01.fact281 Shared00.fact482 («conditional_rule.sum-d-space» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1372 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic58 _ _ _ Shared01.fact292 Shared00.fact484 («conditional_rule.sum-well-filtered» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1373 : TopologyByExample.SoberSpace (sp32) :=
  propLogic58 _ _ _ Shared01.fact287 Shared00.fact483 («conditional_rule.sum-sober» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1374 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic20 _ _ _ Shared01.fact273 («conditional_rule.sum-alexandrov» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1375 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic58 _ _ _ Shared01.fact286 Shared00.fact492 («conditional_rule.sum-scott» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1376 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic20 _ _ _ Shared01.fact274 («conditional_rule.sum-b-space» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1377 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic20 _ _ _ Shared01.fact276 («conditional_rule.sum-c-space» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1378 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic20 _ _ _ Shared01.fact279 («conditional_rule.sum-core-compact» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1379 : ¬(CompactSpace (sp32)) :=
  propLogic20 _ _ _ Shared01.fact277 («conditional_rule.sum-compact» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1380 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic20 _ _ _ Shared01.fact284 («conditional_rule.sum-locally-compact» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1381 : ¬(PrespectralSpace (sp32)) :=
  propLogic20 _ _ _ Shared01.fact278 («conditional_rule.sum-compact-open-basis» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1382 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic58 _ _ _ fact694 Shared00.fact487 («conditional_rule.sum-coherent» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1383 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic20 _ _ _ Shared01.fact285 («conditional_rule.sum-noetherian» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1384 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic20 _ _ _ Shared01.fact293 («conditional_rule.sum-zero-dimensional» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1385 : ¬(Finite (sp32)) :=
  propLogic20 _ _ _ Shared01.fact282 («conditional_rule.sum-finite» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1386 : ¬(Countable (sp32)) :=
  propLogic20 _ _ _ Shared01.fact280 («conditional_rule.sum-countable» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1387 : ¬(FirstCountableTopology (sp32)) :=
  propLogic31 _ _ _ Shared00.fact477 («conditional_rule.sum-first-countable» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1388 : ¬(SecondCountableTopology (sp32)) :=
  propLogic31 _ _ _ Shared00.fact493 («conditional_rule.sum-second-countable» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1389 : BaireSpace (sp32) :=
  propLogic58 _ _ _ Shared01.fact275 Shared00.fact485 («conditional_rule.sum-baire» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1390 : T0Space (sp32) :=
  propLogic58 _ _ _ Shared01.fact289 Shared00.fact495 («conditional_rule.sum-t0» (X := (sp57)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1391 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic20 _ _ _ Shared01.fact288 («conditional_rule.sum-t-d» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1392 : ¬(T1Space (sp24)) :=
  propLogic20 _ _ _ Shared01.fact290 («conditional_rule.sum-t1» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1393 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic20 _ _ _ Shared01.fact283 («conditional_rule.sum-kc-space» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1394 : ¬(T2Space (sp24)) :=
  propLogic20 _ _ _ Shared01.fact291 («conditional_rule.sum-t2» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1395 : TopologyByExample.DSpace (sp24) :=
  propLogic58 _ _ _ Shared01.fact281 Shared02.fact286 («conditional_rule.sum-d-space» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1396 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic58 _ _ _ Shared01.fact292 Shared02.fact330 («conditional_rule.sum-well-filtered» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1397 : TopologyByExample.SoberSpace (sp24) :=
  propLogic58 _ _ _ Shared01.fact287 Shared02.fact313 («conditional_rule.sum-sober» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1398 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic20 _ _ _ Shared01.fact273 («conditional_rule.sum-alexandrov» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1399 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic58 _ _ _ Shared01.fact286 Shared02.fact305 («conditional_rule.sum-scott» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1400 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic20 _ _ _ Shared01.fact274 («conditional_rule.sum-b-space» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1401 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic20 _ _ _ Shared01.fact276 («conditional_rule.sum-c-space» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1402 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic20 _ _ _ Shared01.fact279 («conditional_rule.sum-core-compact» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1403 : ¬(CompactSpace (sp24)) :=
  propLogic20 _ _ _ Shared01.fact277 («conditional_rule.sum-compact» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1404 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic20 _ _ _ Shared01.fact284 («conditional_rule.sum-locally-compact» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1405 : ¬(PrespectralSpace (sp24)) :=
  propLogic20 _ _ _ Shared01.fact278 («conditional_rule.sum-compact-open-basis» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1406 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic58 _ _ _ fact694 Shared02.fact271 («conditional_rule.sum-coherent» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1407 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic20 _ _ _ Shared01.fact285 («conditional_rule.sum-noetherian» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1408 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic20 _ _ _ Shared01.fact293 («conditional_rule.sum-zero-dimensional» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1409 : ¬(Finite (sp24)) :=
  propLogic20 _ _ _ Shared01.fact282 («conditional_rule.sum-finite» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1410 : ¬(Countable (sp24)) :=
  propLogic20 _ _ _ Shared01.fact280 («conditional_rule.sum-countable» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1411 : FirstCountableTopology (sp24) :=
  propLogic58 _ _ _ fact695 Shared02.fact293 («conditional_rule.sum-first-countable» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1412 : ¬(SecondCountableTopology (sp24)) :=
  propLogic31 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1413 : BaireSpace (sp24) :=
  propLogic58 _ _ _ Shared01.fact275 Shared02.fact267 («conditional_rule.sum-baire» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1414 : T0Space (sp24) :=
  propLogic58 _ _ _ Shared01.fact289 Shared02.fact321 («conditional_rule.sum-t0» (X := (sp57)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1415 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic28 _ _ _ Shared02.fact574 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1416 : ¬(T1Space (sp15)) :=
  propLogic28 _ _ _ Shared02.fact576 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1417 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic28 _ _ _ Shared02.fact566 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1418 : ¬(T2Space (sp15)) :=
  propLogic28 _ _ _ Shared02.fact577 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1419 : TopologyByExample.DSpace (sp15) :=
  propLogic25 _ _ _ Shared02.fact559 Shared02.fact801 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1420 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic25 _ _ _ Shared02.fact579 Shared02.fact807 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1421 : TopologyByExample.SoberSpace (sp15) :=
  propLogic25 _ _ _ Shared02.fact572 Shared02.fact805 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1422 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic28 _ _ _ Shared02.fact539 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1423 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic25 _ _ _ Shared02.fact571 Shared02.fact803 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1424 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic28 _ _ _ Shared02.fact544 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1425 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic28 _ _ _ Shared02.fact547 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1426 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic28 _ _ _ Shared02.fact553 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1427 : CompactSpace (sp15) :=
  propLogic25 _ _ _ Shared02.fact550 Shared02.fact800 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1428 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic28 _ _ _ Shared02.fact567 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1429 : ¬(PrespectralSpace (sp15)) :=
  propLogic28 _ _ _ Shared02.fact552 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1430 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic21 _ _ _ Shared02.fact799 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1431 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic28 _ _ _ Shared02.fact569 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1432 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic28 _ _ _ Shared02.fact580 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1433 : ¬(Finite (sp15)) :=
  propLogic28 _ _ _ Shared02.fact562 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1434 : ¬(Countable (sp15)) :=
  propLogic28 _ _ _ Shared02.fact554 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1435 : FirstCountableTopology (sp15) :=
  propLogic25 _ _ _ Shared02.fact564 Shared02.fact802 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1436 : ¬(SecondCountableTopology (sp15)) :=
  propLogic21 _ _ _ Shared02.fact804 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1437 : ¬(BaireSpace (sp15)) :=
  propLogic28 _ _ _ Shared02.fact546 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1438 : T0Space (sp15) :=
  propLogic25 _ _ _ Shared02.fact575 Shared02.fact806 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1439 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic28 _ _ _ Shared01.fact139 («conditional_rule.sum-t-d» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1440 : ¬(T1Space (sp14)) :=
  propLogic28 _ _ _ Shared01.fact140 («conditional_rule.sum-t1» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1441 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic28 _ _ _ Shared01.fact142 («conditional_rule.sum-kc-space» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1442 : ¬(T2Space (sp14)) :=
  propLogic28 _ _ _ Shared01.fact151 («conditional_rule.sum-t2» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1443 : TopologyByExample.DSpace (sp14) :=
  propLogic25 _ _ _ Shared01.fact124 Shared02.fact801 («conditional_rule.sum-d-space» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1444 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic25 _ _ _ Shared01.fact153 Shared02.fact807 («conditional_rule.sum-well-filtered» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1445 : TopologyByExample.SoberSpace (sp14) :=
  propLogic25 _ _ _ Shared01.fact148 Shared02.fact805 («conditional_rule.sum-sober» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1446 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic28 _ _ _ Shared01.fact91 («conditional_rule.sum-alexandrov» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1447 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic25 _ _ _ Shared01.fact146 Shared02.fact803 («conditional_rule.sum-scott» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1448 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic28 _ _ _ Shared01.fact100 («conditional_rule.sum-b-space» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1449 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic28 _ _ _ Shared01.fact103 («conditional_rule.sum-c-space» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1450 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic28 _ _ _ Shared01.fact116 («conditional_rule.sum-core-compact» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1451 : CompactSpace (sp14) :=
  propLogic25 _ _ _ Shared01.fact109 Shared02.fact800 («conditional_rule.sum-compact» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1452 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic28 _ _ _ Shared01.fact144 («conditional_rule.sum-locally-compact» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1453 : ¬(PrespectralSpace (sp14)) :=
  propLogic28 _ _ _ Shared01.fact112 («conditional_rule.sum-compact-open-basis» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1454 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic21 _ _ _ Shared02.fact799 («conditional_rule.sum-coherent» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1455 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic28 _ _ _ Shared01.fact134 («conditional_rule.sum-noetherian» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1456 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic28 _ _ _ Shared01.fact154 («conditional_rule.sum-zero-dimensional» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1457 : ¬(Finite (sp14)) :=
  propLogic28 _ _ _ Shared01.fact128 («conditional_rule.sum-finite» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1458 : ¬(Countable (sp14)) :=
  propLogic28 _ _ _ Shared01.fact118 («conditional_rule.sum-countable» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1459 : FirstCountableTopology (sp14) :=
  propLogic25 _ _ _ Shared01.fact131 Shared02.fact802 («conditional_rule.sum-first-countable» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1460 : ¬(SecondCountableTopology (sp14)) :=
  propLogic21 _ _ _ Shared02.fact804 («conditional_rule.sum-second-countable» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1461 : BaireSpace (sp14) :=
  propLogic25 _ _ _ Shared01.fact101 Shared02.fact797 («conditional_rule.sum-baire» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1462 : T0Space (sp14) :=
  propLogic25 _ _ _ Shared01.fact150 Shared02.fact806 («conditional_rule.sum-t0» (X := (sp42)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1463 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic20 _ _ _ Shared02.fact574 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1464 : ¬(T1Space (sp41)) :=
  propLogic20 _ _ _ Shared02.fact576 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1465 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic20 _ _ _ Shared02.fact566 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1466 : ¬(T2Space (sp41)) :=
  propLogic20 _ _ _ Shared02.fact577 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1467 : TopologyByExample.DSpace (sp41) :=
  propLogic58 _ _ _ Shared02.fact559 Shared03.fact514 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1468 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic58 _ _ _ Shared02.fact579 Shared03.fact529 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1469 : TopologyByExample.SoberSpace (sp41) :=
  propLogic58 _ _ _ Shared02.fact572 Shared03.fact525 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1470 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic20 _ _ _ Shared02.fact539 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1471 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic58 _ _ _ Shared02.fact571 Shared03.fact522 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1472 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic20 _ _ _ Shared02.fact544 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1473 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic20 _ _ _ Shared02.fact547 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1474 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic20 _ _ _ Shared02.fact553 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1475 : CompactSpace (sp41) :=
  propLogic58 _ _ _ Shared02.fact550 Shared03.fact508 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1476 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic20 _ _ _ Shared02.fact567 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1477 : ¬(PrespectralSpace (sp41)) :=
  propLogic20 _ _ _ Shared02.fact552 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1478 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic31 _ _ _ Shared03.fact507 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1479 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic20 _ _ _ Shared02.fact569 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1480 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic20 _ _ _ Shared02.fact580 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1481 : ¬(Finite (sp41)) :=
  propLogic20 _ _ _ Shared02.fact562 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1482 : ¬(Countable (sp41)) :=
  propLogic20 _ _ _ Shared02.fact554 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1483 : FirstCountableTopology (sp41) :=
  propLogic58 _ _ _ Shared02.fact564 Shared03.fact516 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1484 : SecondCountableTopology (sp41) :=
  propLogic58 _ _ _ fact697 Shared03.fact523 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1485 : ¬(BaireSpace (sp41)) :=
  propLogic20 _ _ _ Shared02.fact546 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1486 : T0Space (sp41) :=
  propLogic58 _ _ _ Shared02.fact575 Shared03.fact524 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1487 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic20 _ _ _ Shared01.fact139 («conditional_rule.sum-t-d» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1488 : ¬(T1Space (sp23)) :=
  propLogic20 _ _ _ Shared01.fact140 («conditional_rule.sum-t1» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1489 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic20 _ _ _ Shared01.fact142 («conditional_rule.sum-kc-space» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1490 : ¬(T2Space (sp23)) :=
  propLogic20 _ _ _ Shared01.fact151 («conditional_rule.sum-t2» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1491 : TopologyByExample.DSpace (sp23) :=
  propLogic58 _ _ _ Shared01.fact124 Shared03.fact514 («conditional_rule.sum-d-space» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1492 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic58 _ _ _ Shared01.fact153 Shared03.fact529 («conditional_rule.sum-well-filtered» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1493 : TopologyByExample.SoberSpace (sp23) :=
  propLogic58 _ _ _ Shared01.fact148 Shared03.fact525 («conditional_rule.sum-sober» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1494 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic20 _ _ _ Shared01.fact91 («conditional_rule.sum-alexandrov» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1495 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic58 _ _ _ Shared01.fact146 Shared03.fact522 («conditional_rule.sum-scott» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1496 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic20 _ _ _ Shared01.fact100 («conditional_rule.sum-b-space» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1497 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic20 _ _ _ Shared01.fact103 («conditional_rule.sum-c-space» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1498 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic20 _ _ _ Shared01.fact116 («conditional_rule.sum-core-compact» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1499 : CompactSpace (sp23) :=
  propLogic58 _ _ _ Shared01.fact109 Shared03.fact508 («conditional_rule.sum-compact» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1500 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic20 _ _ _ Shared01.fact144 («conditional_rule.sum-locally-compact» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1501 : ¬(PrespectralSpace (sp23)) :=
  propLogic20 _ _ _ Shared01.fact112 («conditional_rule.sum-compact-open-basis» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1502 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic31 _ _ _ Shared03.fact507 («conditional_rule.sum-coherent» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1503 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic20 _ _ _ Shared01.fact134 («conditional_rule.sum-noetherian» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1504 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic20 _ _ _ Shared01.fact154 («conditional_rule.sum-zero-dimensional» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1505 : ¬(Finite (sp23)) :=
  propLogic20 _ _ _ Shared01.fact128 («conditional_rule.sum-finite» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1506 : ¬(Countable (sp23)) :=
  propLogic20 _ _ _ Shared01.fact118 («conditional_rule.sum-countable» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1507 : FirstCountableTopology (sp23) :=
  propLogic58 _ _ _ Shared01.fact131 Shared03.fact516 («conditional_rule.sum-first-countable» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1508 : SecondCountableTopology (sp23) :=
  propLogic58 _ _ _ fact698 Shared03.fact523 («conditional_rule.sum-second-countable» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1509 : BaireSpace (sp23) :=
  propLogic58 _ _ _ Shared01.fact101 Shared03.fact505 («conditional_rule.sum-baire» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1510 : T0Space (sp23) :=
  propLogic58 _ _ _ Shared01.fact150 Shared03.fact524 («conditional_rule.sum-t0» (X := (sp42)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1511 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic21 _ _ _ Shared00.fact494 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1512 : ¬(T1Space (sp34)) :=
  propLogic21 _ _ _ Shared00.fact496 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1513 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic21 _ _ _ Shared00.fact491 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1514 : ¬(T2Space (sp34)) :=
  propLogic21 _ _ _ Shared00.fact497 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1515 : TopologyByExample.DSpace (sp34) :=
  propLogic25 _ _ _ Shared02.fact559 Shared00.fact482 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1516 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic25 _ _ _ Shared02.fact579 Shared00.fact484 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1517 : TopologyByExample.SoberSpace (sp34) :=
  propLogic25 _ _ _ Shared02.fact572 Shared00.fact483 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1518 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic21 _ _ _ Shared00.fact478 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1519 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic25 _ _ _ Shared02.fact571 Shared00.fact492 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1520 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact544 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1521 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact547 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1522 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact553 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1523 : CompactSpace (sp34) :=
  propLogic25 _ _ _ Shared02.fact550 Shared00.fact488 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1524 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact567 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1525 : ¬(PrespectralSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact552 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1526 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic25 _ _ _ Shared02.fact549 Shared00.fact487 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1527 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact569 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1528 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic21 _ _ _ Shared00.fact499 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1529 : ¬(Finite (sp34)) :=
  propLogic21 _ _ _ Shared00.fact490 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1530 : ¬(Countable (sp34)) :=
  propLogic21 _ _ _ Shared00.fact489 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1531 : ¬(FirstCountableTopology (sp34)) :=
  propLogic21 _ _ _ Shared00.fact477 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1532 : ¬(SecondCountableTopology (sp34)) :=
  propLogic21 _ _ _ Shared00.fact493 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1533 : ¬(BaireSpace (sp34)) :=
  propLogic28 _ _ _ Shared02.fact546 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1534 : T0Space (sp34) :=
  propLogic25 _ _ _ Shared02.fact575 Shared00.fact495 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1535 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic20 _ _ _ Shared02.fact574 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1536 : ¬(T1Space (sp25)) :=
  propLogic31 _ _ _ Shared02.fact324 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1537 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic31 _ _ _ Shared02.fact300 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1538 : ¬(T2Space (sp25)) :=
  propLogic31 _ _ _ Shared02.fact326 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1539 : TopologyByExample.DSpace (sp25) :=
  propLogic58 _ _ _ Shared02.fact559 Shared02.fact286 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1540 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic58 _ _ _ Shared02.fact579 Shared02.fact330 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1541 : TopologyByExample.SoberSpace (sp25) :=
  propLogic58 _ _ _ Shared02.fact572 Shared02.fact313 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1542 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic20 _ _ _ Shared02.fact539 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1543 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic58 _ _ _ Shared02.fact571 Shared02.fact305 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1544 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic20 _ _ _ Shared02.fact544 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1545 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic20 _ _ _ Shared02.fact547 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1546 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic20 _ _ _ Shared02.fact553 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1547 : CompactSpace (sp25) :=
  propLogic58 _ _ _ Shared02.fact550 Shared02.fact274 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1548 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic20 _ _ _ Shared02.fact567 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1549 : ¬(PrespectralSpace (sp25)) :=
  propLogic20 _ _ _ Shared02.fact552 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1550 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic58 _ _ _ Shared02.fact549 Shared02.fact271 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1551 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic31 _ _ _ Shared02.fact287 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1552 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic31 _ _ _ Shared02.fact331 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1553 : ¬(Finite (sp25)) :=
  propLogic31 _ _ _ Shared02.fact288 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1554 : ¬(Countable (sp25)) :=
  propLogic31 _ _ _ Shared02.fact285 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1555 : FirstCountableTopology (sp25) :=
  propLogic58 _ _ _ Shared02.fact564 Shared02.fact293 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1556 : ¬(SecondCountableTopology (sp25)) :=
  propLogic31 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1557 : ¬(BaireSpace (sp25)) :=
  propLogic20 _ _ _ Shared02.fact546 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1558 : T0Space (sp25) :=
  propLogic58 _ _ _ Shared02.fact575 Shared02.fact321 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1559 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic20 _ _ _ Shared01.fact139 («conditional_rule.sum-t-d» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1560 : ¬(T1Space (sp17)) :=
  propLogic20 _ _ _ Shared01.fact140 («conditional_rule.sum-t1» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1561 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic20 _ _ _ Shared01.fact142 («conditional_rule.sum-kc-space» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1562 : ¬(T2Space (sp17)) :=
  propLogic20 _ _ _ Shared01.fact151 («conditional_rule.sum-t2» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1563 : TopologyByExample.DSpace (sp17) :=
  propLogic58 _ _ _ Shared01.fact124 Shared02.fact286 («conditional_rule.sum-d-space» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1564 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic58 _ _ _ Shared01.fact153 Shared02.fact330 («conditional_rule.sum-well-filtered» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1565 : TopologyByExample.SoberSpace (sp17) :=
  propLogic58 _ _ _ Shared01.fact148 Shared02.fact313 («conditional_rule.sum-sober» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1566 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic20 _ _ _ Shared01.fact91 («conditional_rule.sum-alexandrov» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1567 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic58 _ _ _ Shared01.fact146 Shared02.fact305 («conditional_rule.sum-scott» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1568 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic20 _ _ _ Shared01.fact100 («conditional_rule.sum-b-space» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1569 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic20 _ _ _ Shared01.fact103 («conditional_rule.sum-c-space» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1570 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic20 _ _ _ Shared01.fact116 («conditional_rule.sum-core-compact» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1571 : CompactSpace (sp17) :=
  propLogic58 _ _ _ Shared01.fact109 Shared02.fact274 («conditional_rule.sum-compact» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1572 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic20 _ _ _ Shared01.fact144 («conditional_rule.sum-locally-compact» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1573 : ¬(PrespectralSpace (sp17)) :=
  propLogic20 _ _ _ Shared01.fact112 («conditional_rule.sum-compact-open-basis» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1574 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic58 _ _ _ Shared01.fact107 Shared02.fact271 («conditional_rule.sum-coherent» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1575 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic20 _ _ _ Shared01.fact134 («conditional_rule.sum-noetherian» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1576 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic20 _ _ _ Shared01.fact154 («conditional_rule.sum-zero-dimensional» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1577 : ¬(Finite (sp17)) :=
  propLogic20 _ _ _ Shared01.fact128 («conditional_rule.sum-finite» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1578 : ¬(Countable (sp17)) :=
  propLogic20 _ _ _ Shared01.fact118 («conditional_rule.sum-countable» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1579 : FirstCountableTopology (sp17) :=
  propLogic58 _ _ _ Shared01.fact131 Shared02.fact293 («conditional_rule.sum-first-countable» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1580 : ¬(SecondCountableTopology (sp17)) :=
  propLogic31 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1581 : BaireSpace (sp17) :=
  propLogic58 _ _ _ Shared01.fact101 Shared02.fact267 («conditional_rule.sum-baire» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1582 : T0Space (sp17) :=
  propLogic58 _ _ _ Shared01.fact150 Shared02.fact321 («conditional_rule.sum-t0» (X := (sp42)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1583 : TopologyByExample.TDSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact1226 fact862 («conditional_rule.sum-t-d» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1584 : ¬(T1Space (sp3)) :=
  propLogic28 _ _ _ Shared03.fact1232 («conditional_rule.sum-t1» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1585 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic21 _ _ _ fact867 («conditional_rule.sum-kc-space» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1586 : ¬(T2Space (sp3)) :=
  propLogic21 _ _ _ fact868 («conditional_rule.sum-t2» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1587 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic28 _ _ _ Shared03.fact1220 («conditional_rule.sum-d-space» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1588 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic21 _ _ _ fact872 («conditional_rule.sum-well-filtered» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1589 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic21 _ _ _ fact873 («conditional_rule.sum-sober» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1590 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic21 _ _ _ fact874 («conditional_rule.sum-alexandrov» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1591 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic21 _ _ _ fact875 («conditional_rule.sum-scott» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1592 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic21 _ _ _ fact876 («conditional_rule.sum-b-space» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1593 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic21 _ _ _ fact877 («conditional_rule.sum-c-space» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1594 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic25 _ _ _ Shared03.fact1218 fact880 («conditional_rule.sum-core-compact» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1595 : ¬(CompactSpace (sp3)) :=
  propLogic21 _ _ _ fact882 («conditional_rule.sum-compact» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1596 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic21 _ _ _ fact885 («conditional_rule.sum-locally-compact» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1597 : ¬(PrespectralSpace (sp3)) :=
  propLogic21 _ _ _ fact887 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1598 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic21 _ _ _ fact889 («conditional_rule.sum-coherent» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1599 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic21 _ _ _ fact891 («conditional_rule.sum-noetherian» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1600 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic21 _ _ _ fact892 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1601 : ¬(Finite (sp3)) :=
  propLogic21 _ _ _ fact893 («conditional_rule.sum-finite» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1602 : ¬(Countable (sp3)) :=
  propLogic21 _ _ _ fact895 («conditional_rule.sum-countable» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1603 : ¬(FirstCountableTopology (sp3)) :=
  propLogic21 _ _ _ fact896 («conditional_rule.sum-first-countable» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1604 : ¬(SecondCountableTopology (sp3)) :=
  propLogic21 _ _ _ fact897 («conditional_rule.sum-second-countable» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1605 : ¬(BaireSpace (sp3)) :=
  propLogic21 _ _ _ fact898 («conditional_rule.sum-baire» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1606 : T0Space (sp3) :=
  propLogic25 _ _ _ Shared03.fact1230 fact901 («conditional_rule.sum-t0» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp18)))
private theorem fact1607 : TopologyByExample.TDSpace (sp7) :=
  propLogic63 _ _ _ Shared01.fact1478 fact862 («conditional_rule.sum-t-d» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1608 : ¬(T1Space (sp7)) :=
  propLogic82 _ _ _ Shared01.fact1480 («conditional_rule.sum-t1» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1609 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic62 _ _ _ fact867 («conditional_rule.sum-kc-space» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1610 : ¬(T2Space (sp7)) :=
  propLogic62 _ _ _ fact868 («conditional_rule.sum-t2» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1611 : TopologyByExample.DSpace (sp7) :=
  propLogic63 _ _ _ Shared01.fact1477 fact871 («conditional_rule.sum-d-space» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1612 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic62 _ _ _ fact872 («conditional_rule.sum-well-filtered» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1613 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic62 _ _ _ fact873 («conditional_rule.sum-sober» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1614 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic62 _ _ _ fact874 («conditional_rule.sum-alexandrov» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1615 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic62 _ _ _ fact875 («conditional_rule.sum-scott» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1616 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic62 _ _ _ fact876 («conditional_rule.sum-b-space» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1617 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic62 _ _ _ fact877 («conditional_rule.sum-c-space» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1618 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic63 _ _ _ Shared01.fact1476 fact880 («conditional_rule.sum-core-compact» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1619 : ¬(CompactSpace (sp7)) :=
  propLogic62 _ _ _ fact882 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1620 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic62 _ _ _ fact885 («conditional_rule.sum-locally-compact» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1621 : ¬(PrespectralSpace (sp7)) :=
  propLogic62 _ _ _ fact887 («conditional_rule.sum-compact-open-basis» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1622 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic62 _ _ _ fact889 («conditional_rule.sum-coherent» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1623 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic62 _ _ _ fact891 («conditional_rule.sum-noetherian» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1624 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic62 _ _ _ fact892 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1625 : ¬(Finite (sp7)) :=
  propLogic62 _ _ _ fact893 («conditional_rule.sum-finite» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1626 : ¬(Countable (sp7)) :=
  propLogic62 _ _ _ fact895 («conditional_rule.sum-countable» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1627 : ¬(FirstCountableTopology (sp7)) :=
  propLogic62 _ _ _ fact896 («conditional_rule.sum-first-countable» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1628 : ¬(SecondCountableTopology (sp7)) :=
  propLogic62 _ _ _ fact897 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1629 : ¬(BaireSpace (sp7)) :=
  propLogic62 _ _ _ fact898 («conditional_rule.sum-baire» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
private theorem fact1630 : T0Space (sp7) :=
  propLogic63 _ _ _ Shared01.fact1479 fact901 («conditional_rule.sum-t0» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp18)))
-- 00001110000000000000000: sum(rationals, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact10, fact12, fact14, fact16, fact17, fact18, fact19, fact21, fact22, fact24, fact26, fact28, fact29, fact31, fact33, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (112 : Nat).testBit i.val) :=
  Core.mk_realises 112 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_true fact5) (dec_true fact6) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact21) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact29) (dec_false fact31) (dec_false fact33) (dec_false fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (112 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact35, realises8⟩
-- 00000000000101000000000: sum(real-scott, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact48, fact49, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (10240 : Nat).testBit i.val) :=
  Core.mk_realises 10240 (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_true fact48) (dec_false fact49) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact61, realises27⟩
-- 00000000000111000000000: sum(telophase, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (14336 : Nat).testBit i.val) :=
  Core.mk_realises 14336 (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_true fact74) (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact85, realises35⟩
-- 00001000000111000000000: sum(telophase, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨Shared02.fact1437, Shared02.fact1442, fact86, fact87, Shared02.fact1435, fact88, fact89, fact90, fact91, fact92, fact93, Shared02.fact1430, Shared02.fact1424, fact94, fact95, fact96, fact97, fact98, fact99, Shared02.fact1432, fact100, fact101, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (14352 : Nat).testBit i.val) :=
  Core.mk_realises 14352 (dec_false Shared02.fact1437) (dec_false Shared02.fact1442) (dec_false fact86) (dec_false fact87) (dec_true Shared02.fact1435) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_true Shared02.fact1430) (dec_true Shared02.fact1424) (dec_true fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false Shared02.fact1432) (dec_false fact100) (dec_false fact101) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, Shared02.fact1439, realises37⟩
-- 10001000000111000000000: open-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared03.fact478, Shared03.fact483, fact105, fact106, Shared03.fact475, fact107, fact108, fact109, fact110, fact111, fact112, Shared03.fact464, Shared03.fact460, fact114, fact115, fact116, fact117, fact118, fact119, Shared03.fact471, fact120, fact121, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (14353 : Nat).testBit i.val) :=
  Core.mk_realises 14353 (dec_true Shared03.fact478) (dec_false Shared03.fact483) (dec_false fact105) (dec_false fact106) (dec_true Shared03.fact475) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_true Shared03.fact464) (dec_true Shared03.fact460) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false Shared03.fact471) (dec_false fact120) (dec_false fact121) (dec_false fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14353 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared03.fact481, realises38⟩
-- 11001000000111000000000: product(telophase, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared03.fact477, fact124, fact125, fact126, Shared03.fact474, Shared02.fact953, Shared02.fact948, Shared02.fact921, Shared02.fact946, Shared02.fact922, Shared02.fact923, Shared03.fact463, Shared02.fact927, fact113, Shared02.fact929, Shared02.fact925, Shared02.fact945, fact127, Shared02.fact942, Shared03.fact470, Shared02.fact943, Shared02.fact947, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (14355 : Nat).testBit i.val) :=
  Core.mk_realises 14355 (dec_true Shared03.fact477) (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_true Shared03.fact474) (dec_false Shared02.fact953) (dec_false Shared02.fact948) (dec_false Shared02.fact921) (dec_false Shared02.fact946) (dec_false Shared02.fact922) (dec_false Shared02.fact923) (dec_true Shared03.fact463) (dec_true Shared02.fact927) (dec_true fact113) (dec_false Shared02.fact929) (dec_false Shared02.fact925) (dec_false Shared02.fact945) (dec_false fact127) (dec_false Shared02.fact942) (dec_false Shared03.fact470) (dec_false Shared02.fact943) (dec_false Shared02.fact947) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact480, realises39⟩
-- 00000000000111100000000: sum(spec-reals, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (30720 : Nat).testBit i.val) :=
  Core.mk_realises 30720 (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_true fact140) (dec_true fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30720 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact151, realises51⟩
-- 00001000000111100000000: sum(spec-reals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (30736 : Nat).testBit i.val) :=
  Core.mk_realises 30736 (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_true fact164) (dec_true fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact175, realises53⟩
-- 00001110000000010000000: sum(rationals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) := ⟨fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (32880 : Nat).testBit i.val) :=
  Core.mk_realises 32880 (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_true fact181) (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32880 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact199, realises68⟩
-- 10001110000000010000000: product(misra-sparse-limit, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) := ⟨fact204, fact208, fact211, fact213, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)) = (fun i ↦ (32881 : Nat).testBit i.val) :=
  Core.mk_realises 32881 (dec_true fact204) (dec_false fact208) (dec_false fact211) (dec_false fact213) (dec_true fact217) (dec_true fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)), inferInstance, fact236, realises69⟩
-- 00000000000111111000000: product(nat-upper-alexandrov, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared02.fact840, Shared02.fact842, Shared02.fact833, Shared02.fact843, Shared02.fact830, Shared02.fact844, Shared02.fact839, Shared02.fact819, Shared02.fact836, Shared02.fact820, Shared02.fact822, Shared02.fact827, Shared02.fact825, Shared02.fact834, Shared02.fact826, Shared02.fact824, Shared02.fact823, Shared02.fact845, Shared02.fact831, Shared02.fact829, Shared02.fact832, Shared02.fact838, Shared02.fact821⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129024 : Nat).testBit i.val) :=
  Core.mk_realises 129024 (dec_false Shared02.fact840) (dec_false Shared02.fact842) (dec_false Shared02.fact833) (dec_false Shared02.fact843) (dec_false Shared02.fact830) (dec_false Shared02.fact844) (dec_false Shared02.fact839) (dec_false Shared02.fact819) (dec_false Shared02.fact836) (dec_false Shared02.fact820) (dec_false Shared02.fact822) (dec_true Shared02.fact827) (dec_true Shared02.fact825) (dec_true Shared02.fact834) (dec_true Shared02.fact826) (dec_true Shared02.fact824) (dec_true Shared02.fact823) (dec_false Shared02.fact845) (dec_false Shared02.fact831) (dec_false Shared02.fact829) (dec_false Shared02.fact832) (dec_false Shared02.fact838) (dec_false Shared02.fact821)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact841, realises122⟩
-- 00001000000111111000000: product(cofinite-naturals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared02.fact1436, Shared02.fact1441, Shared01.fact931, Shared01.fact941, Shared02.fact1434, Shared01.fact942, Shared01.fact936, Shared01.fact915, Shared01.fact933, Shared01.fact916, Shared01.fact918, Shared02.fact1429, Shared02.fact1423, Shared01.fact932, Shared01.fact923, Shared01.fact920, Shared01.fact919, Shared01.fact943, Shared01.fact928, Shared02.fact1431, Shared01.fact930, Shared01.fact935, Shared01.fact917⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129040 : Nat).testBit i.val) :=
  Core.mk_realises 129040 (dec_false Shared02.fact1436) (dec_false Shared02.fact1441) (dec_false Shared01.fact931) (dec_false Shared01.fact941) (dec_true Shared02.fact1434) (dec_false Shared01.fact942) (dec_false Shared01.fact936) (dec_false Shared01.fact915) (dec_false Shared01.fact933) (dec_false Shared01.fact916) (dec_false Shared01.fact918) (dec_true Shared02.fact1429) (dec_true Shared02.fact1423) (dec_true Shared01.fact932) (dec_true Shared01.fact923) (dec_true Shared01.fact920) (dec_true Shared01.fact919) (dec_false Shared01.fact943) (dec_false Shared01.fact928) (dec_false Shared02.fact1431) (dec_false Shared01.fact930) (dec_false Shared01.fact935) (dec_false Shared01.fact917)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact1438, realises124⟩
-- 00001110000000000000100: sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact237, fact238, fact239, fact240, fact245, fact251, fact257, fact258, fact262, fact264, fact266, fact272, fact277, fact279, fact286, fact288, fact290, fact291, fact292, fact294, fact297, fact303, fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  Core.mk_realises 1048688 (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_true fact245) (dec_true fact251) (dec_true fact257) (dec_false fact258) (dec_false fact262) (dec_false fact264) (dec_false fact266) (dec_false fact272) (dec_false fact277) (dec_false fact279) (dec_false fact286) (dec_false fact288) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact294) (dec_true fact297) (dec_false fact303) (dec_false fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact308, realises216⟩
-- 10001110000000000000100: product(tangora-connected-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact310, fact312, fact313, fact314, fact315, fact316, fact317, fact321, fact323, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact339, fact340, fact341, fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  Core.mk_realises 1048689 (dec_true fact310) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_true fact316) (dec_true fact317) (dec_false fact321) (dec_false fact323) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact343, realises217⟩
-- 11001110000000000000100: product(tangora-connected-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness218 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact344, fact345, fact346, fact347, fact244, fact250, fact256, fact348, fact261, fact263, fact265, fact271, fact276, fact278, fact285, fact287, fact289, fact349, fact350, fact293, fact296, fact302, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises218 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  Core.mk_realises 1048691 (dec_true fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_true fact244) (dec_true fact250) (dec_true fact256) (dec_false fact348) (dec_false fact261) (dec_false fact263) (dec_false fact265) (dec_false fact271) (dec_false fact276) (dec_false fact278) (dec_false fact285) (dec_false fact287) (dec_false fact289) (dec_false fact349) (dec_false fact350) (dec_false fact293) (dec_true fact296) (dec_false fact302) (dec_false fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact307, realises218⟩
-- 00001110000010000000100: open-extension(sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness224 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact351, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises224 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  Core.mk_realises 1052784 (dec_false fact351) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_true fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_false fact374) (dec_false fact375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact376, realises224⟩
-- 10001110000010000000100: open-extension(product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness225 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact377, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises225 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  Core.mk_realises 1052785 (dec_true fact377) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_true fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact401, realises225⟩
-- 00001110000000010000100: sum(nat-top-scott, tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness268 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) := ⟨fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact418, fact420, fact421, fact422, fact423, fact424, fact425, fact426⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises268 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)) = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  Core.mk_realises 1081456 (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_true fact407) (dec_true fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact418) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_false fact425) (dec_false fact426)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow268 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)), inferInstance, fact427, realises268⟩
-- 10001110000000010000100: product(tangora-connected-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness269 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (Prop)))) := ⟨fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact447, fact451, fact452, fact455, fact456, fact457⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises269 : Core.studyRow ((TopologyByExample.Tangora) × (Prop)) = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  Core.mk_realises 1081457 (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_true fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_false fact444) (dec_false fact447) (dec_false fact451) (dec_false fact452) (dec_true fact455) (dec_false fact456) (dec_false fact457)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow269 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (Prop)), inferInstance, fact458, realises269⟩
-- 11111110000000010000100: tangora-connected-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness270 : (TopologyByExample.TDSpace TopologyByExample.Tangora) ∧ (T1Space TopologyByExample.Tangora) ∧ (TopologyByExample.KCSpace TopologyByExample.Tangora) ∧ (T2Space TopologyByExample.Tangora) ∧ (TopologyByExample.DSpace TopologyByExample.Tangora) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Tangora) ∧ (TopologyByExample.SoberSpace TopologyByExample.Tangora) ∧ (¬(AlexandrovDiscrete TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora)) ∧ (¬(CompactSpace TopologyByExample.Tangora)) ∧ (¬(LocallyCompactSpace TopologyByExample.Tangora)) ∧ (¬(PrespectralSpace TopologyByExample.Tangora)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Tangora) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Tangora)) ∧ (¬(Finite TopologyByExample.Tangora)) ∧ (¬(Countable TopologyByExample.Tangora)) ∧ (FirstCountableTopology TopologyByExample.Tangora) ∧ (¬(SecondCountableTopology TopologyByExample.Tangora)) ∧ (¬(BaireSpace TopologyByExample.Tangora)) := ⟨fact309, fact242, fact248, fact254, fact243, fact249, fact255, fact320, fact322, fact325, fact324, fact270, fact275, fact269, fact284, fact417, fact419, fact283, fact450, fact338, fact295, fact301, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises270 : Core.studyRow (TopologyByExample.Tangora) = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  Core.mk_realises 1081471 (dec_true fact309) (dec_true fact242) (dec_true fact248) (dec_true fact254) (dec_true fact243) (dec_true fact249) (dec_true fact255) (dec_false fact320) (dec_false fact322) (dec_false fact325) (dec_false fact324) (dec_false fact270) (dec_false fact275) (dec_false fact269) (dec_false fact284) (dec_true fact417) (dec_false fact419) (dec_false fact283) (dec_false fact450) (dec_false fact338) (dec_true fact295) (dec_false fact301) (dec_false fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow270 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Tangora), inferInstance, fact306, realises270⟩
-- 00001110000010010000100: open-extension(sum(nat-top-scott, tangora-connected-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness276 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) := ⟨fact459, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises276 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  Core.mk_realises 1085552 (dec_false fact459) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_true fact465) (dec_true fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_false fact473) (dec_false fact474) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_true fact480) (dec_false fact481) (dec_false fact482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow276 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))), inferInstance, fact483, realises276⟩
-- 10001110000010010000100: open-extension(tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness277 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) := ⟨fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises277 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Tangora)) = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  Core.mk_realises 1085553 (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true fact488) (dec_true fact489) (dec_true fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact496) (dec_false fact497) (dec_false fact498) (dec_true fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_true fact504) (dec_false fact505) (dec_false fact506)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow277 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Tangora)), inferInstance, fact507, realises277⟩
-- 00001000000111000000110: sum(telophase, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness349 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises349 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  Core.mk_realises 3160080 (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_true fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_true fact519) (dec_true fact520) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_true fact528) (dec_true fact529) (dec_false fact530)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow349 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact531, realises349⟩
-- 10001110000000010000110: product(erdos-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness377 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (Prop)))) := ⟨fact532, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises377 : Core.studyRow ((TopologyByExample.ErdosSpace) × (Prop)) = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  Core.mk_realises 3178609 (dec_true fact532) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_true fact537) (dec_true fact538) (dec_true fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_true fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_true fact554) (dec_false fact555)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow377 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (Prop)), inferInstance, fact556, realises377⟩
-- 00000000000101000000001: closed-extension(sum(real-scott, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness526 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact557, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises526 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  Core.mk_realises 4204544 (dec_false fact557) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact570) (dec_false fact571) (dec_true fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_true fact581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow526 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact582, realises526⟩
-- 00000000000111000000001: sum(telophase, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness539 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises539 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  Core.mk_realises 4208640 (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_true fact594) (dec_true fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_true fact605)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow539 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact606, realises539⟩
-- 10001000000111000000001: closed-extension(product(telophase, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness542 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared01.fact221, Shared01.fact226, Shared01.fact204, Shared01.fact227, Shared01.fact197, Shared01.fact229, Shared01.fact217, Shared01.fact160, Shared01.fact210, Shared01.fact164, Shared01.fact167, Shared01.fact185, Shared01.fact175, fact607, Shared01.fact178, Shared01.fact170, Shared01.fact207, Shared01.fact230, Shared01.fact200, Shared01.fact191, Shared01.fact202, Shared01.fact213, Shared01.fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises542 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  Core.mk_realises 4208657 (dec_true Shared01.fact221) (dec_false Shared01.fact226) (dec_false Shared01.fact204) (dec_false Shared01.fact227) (dec_true Shared01.fact197) (dec_false Shared01.fact229) (dec_false Shared01.fact217) (dec_false Shared01.fact160) (dec_false Shared01.fact210) (dec_false Shared01.fact164) (dec_false Shared01.fact167) (dec_true Shared01.fact185) (dec_true Shared01.fact175) (dec_true fact607) (dec_false Shared01.fact178) (dec_false Shared01.fact170) (dec_false Shared01.fact207) (dec_false Shared01.fact230) (dec_false Shared01.fact200) (dec_false Shared01.fact191) (dec_false Shared01.fact202) (dec_false Shared01.fact213) (dec_true Shared01.fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow542 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208657 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared01.fact225, realises542⟩
-- 00001110000111000000001: product(telophase, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness544 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := ⟨Shared00.fact1084, Shared00.fact1086, Shared00.fact1082, Shared00.fact1088, Shared00.fact1079, Shared00.fact1089, Shared00.fact1083, fact9, fact11, fact13, fact15, fact47, fact608, fact50, fact20, Shared00.fact1076, fact23, fact25, fact27, Shared00.fact1078, fact30, fact32, Shared00.fact1075⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises544 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  Core.mk_realises 4208752 (dec_false Shared00.fact1084) (dec_false Shared00.fact1086) (dec_false Shared00.fact1082) (dec_false Shared00.fact1088) (dec_true Shared00.fact1079) (dec_true Shared00.fact1089) (dec_true Shared00.fact1083) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_true fact47) (dec_true fact608) (dec_true fact50) (dec_false fact20) (dec_false Shared00.fact1076) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false Shared00.fact1078) (dec_false fact30) (dec_false fact32) (dec_true Shared00.fact1075)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow544 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact1085, realises544⟩
-- 00000000000111100000001: sum(spec-reals, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness565 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises565 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  Core.mk_realises 4225024 (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_true fact620) (dec_true fact621) (dec_true fact622) (dec_true fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow565 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact632, realises565⟩
-- 00001110000111100000001: product(poset-two-zeros, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness570 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) := ⟨Shared03.fact961, Shared03.fact963, Shared03.fact957, Shared03.fact964, Shared03.fact954, Shared03.fact965, Shared03.fact959, fact634, fact635, fact636, fact637, Shared03.fact951, fact638, Shared03.fact958, Shared03.fact949, Shared03.fact948, fact639, Shared03.fact966, fact640, fact641, Shared03.fact956, fact642, Shared03.fact947⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises570 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  Core.mk_realises 4225136 (dec_false Shared03.fact961) (dec_false Shared03.fact963) (dec_false Shared03.fact957) (dec_false Shared03.fact964) (dec_true Shared03.fact954) (dec_true Shared03.fact965) (dec_true Shared03.fact959) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_true Shared03.fact951) (dec_true fact638) (dec_true Shared03.fact958) (dec_true Shared03.fact949) (dec_false Shared03.fact948) (dec_false fact639) (dec_false Shared03.fact966) (dec_false fact640) (dec_false fact641) (dec_false Shared03.fact956) (dec_false fact642) (dec_true Shared03.fact947)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow570 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact962, realises570⟩
-- 00000000000111111000001: product(closed-ray-omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness659 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) := ⟨Shared02.fact756, Shared02.fact759, Shared02.fact750, Shared02.fact761, Shared02.fact744, Shared02.fact762, Shared02.fact754, Shared02.fact724, Shared02.fact752, Shared02.fact727, Shared02.fact734, Shared02.fact741, Shared02.fact738, Shared02.fact751, Shared02.fact739, Shared02.fact736, Shared02.fact735, Shared02.fact769, Shared02.fact747, Shared02.fact743, Shared02.fact748, Shared02.fact753, Shared02.fact733⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises659 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  Core.mk_realises 4323328 (dec_false Shared02.fact756) (dec_false Shared02.fact759) (dec_false Shared02.fact750) (dec_false Shared02.fact761) (dec_false Shared02.fact744) (dec_false Shared02.fact762) (dec_false Shared02.fact754) (dec_false Shared02.fact724) (dec_false Shared02.fact752) (dec_false Shared02.fact727) (dec_false Shared02.fact734) (dec_true Shared02.fact741) (dec_true Shared02.fact738) (dec_true Shared02.fact751) (dec_true Shared02.fact739) (dec_true Shared02.fact736) (dec_true Shared02.fact735) (dec_false Shared02.fact769) (dec_false Shared02.fact747) (dec_false Shared02.fact743) (dec_false Shared02.fact748) (dec_false Shared02.fact753) (dec_true Shared02.fact733)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow659 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact758, realises659⟩
-- 00001110000111111000001: spec-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness664 : (¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T1Space TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T2Space TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace) ∧ (CompactSpace TopologyByExample.SpecRealSpace) ∧ (LocallyCompactSpace TopologyByExample.SpecRealSpace) ∧ (PrespectralSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace)) ∧ (¬(Finite TopologyByExample.SpecRealSpace)) ∧ (¬(Countable TopologyByExample.SpecRealSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.SpecRealSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.SpecRealSpace)) ∧ (BaireSpace TopologyByExample.SpecRealSpace) := ⟨Shared03.fact960, Shared02.fact1440, Shared01.fact1173, Shared01.fact1175, Shared03.fact953, Shared03.fact945, Shared03.fact944, Shared02.fact722, Shared02.fact835, Shared02.fact726, Shared02.fact725, Shared03.fact950, Shared02.fact737, Shared03.fact943, Shared03.fact942, Shared01.fact1171, Shared03.fact941, Shared01.fact1177, Shared01.fact1172, Shared02.fact828, Shared03.fact955, Shared02.fact837, Shared01.fact1170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises664 : Core.studyRow (TopologyByExample.SpecRealSpace) = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  Core.mk_realises 4323440 (dec_false Shared03.fact960) (dec_false Shared02.fact1440) (dec_false Shared01.fact1173) (dec_false Shared01.fact1175) (dec_true Shared03.fact953) (dec_true Shared03.fact945) (dec_true Shared03.fact944) (dec_false Shared02.fact722) (dec_false Shared02.fact835) (dec_false Shared02.fact726) (dec_false Shared02.fact725) (dec_true Shared03.fact950) (dec_true Shared02.fact737) (dec_true Shared03.fact943) (dec_true Shared03.fact942) (dec_true Shared01.fact1171) (dec_true Shared03.fact941) (dec_false Shared01.fact1177) (dec_false Shared01.fact1172) (dec_false Shared02.fact828) (dec_false Shared03.fact955) (dec_false Shared02.fact837) (dec_true Shared01.fact1170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow664 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SpecRealSpace), inferInstance, Shared03.fact952, realises664⟩
-- 00001000000111000000111: closed-extension(sum(telophase, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness917 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact643, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises917 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  Core.mk_realises 7354384 (dec_false fact643) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_true fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_true fact655) (dec_true fact656) (dec_true fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_true fact665) (dec_true fact666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow917 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact667, realises917⟩
-- 10001110000111000000111: open-extension(telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness920 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) := ⟨fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact688, fact689, fact690, fact691, fact692⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises920 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Telophase)) = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  Core.mk_realises 7354481 (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_true fact672) (dec_true fact673) (dec_true fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_true fact679) (dec_true fact680) (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact688) (dec_false fact689) (dec_true fact690) (dec_true fact691) (dec_true fact692)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow920 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Telophase)), inferInstance, fact693, realises920⟩
-- 11001110000111000000111: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness921 : (TopologyByExample.TDSpace TopologyByExample.Telophase) ∧ (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (TopologyByExample.DSpace TopologyByExample.Telophase) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Telophase) ∧ (TopologyByExample.SoberSpace TopologyByExample.Telophase) ∧ (¬(AlexandrovDiscrete TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Telophase) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(PrespectralSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Telophase)) ∧ (¬(Finite TopologyByExample.Telophase)) ∧ (¬(Countable TopologyByExample.Telophase)) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (SecondCountableTopology TopologyByExample.Telophase) ∧ (BaireSpace TopologyByExample.Telophase) := ⟨Shared03.fact476, Shared03.fact472, Shared01.fact1559, Shared01.fact1561, Shared03.fact473, Shared01.fact1562, Shared01.fact1560, Shared01.fact1120, Shared01.fact1144, Shared01.fact1119, Shared01.fact1125, Shared03.fact462, Shared02.fact926, Shared03.fact461, Shared02.fact928, Shared02.fact924, Shared02.fact944, Shared01.fact1563, fact687, Shared03.fact468, Shared01.fact1137, Shared01.fact1136, Shared01.fact1558⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises921 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  Core.mk_realises 7354483 (dec_true Shared03.fact476) (dec_true Shared03.fact472) (dec_false Shared01.fact1559) (dec_false Shared01.fact1561) (dec_true Shared03.fact473) (dec_true Shared01.fact1562) (dec_true Shared01.fact1560) (dec_false Shared01.fact1120) (dec_false Shared01.fact1144) (dec_false Shared01.fact1119) (dec_false Shared01.fact1125) (dec_true Shared03.fact462) (dec_true Shared02.fact926) (dec_true Shared03.fact461) (dec_false Shared02.fact928) (dec_false Shared02.fact924) (dec_false Shared02.fact944) (dec_false Shared01.fact1563) (dec_false fact687) (dec_false Shared03.fact468) (dec_true Shared01.fact1137) (dec_true Shared01.fact1136) (dec_true Shared01.fact1558)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow921 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Telophase), inferInstance, Shared03.fact479, realises921⟩
-- 00001110100000010000110: smyth-powerdomain-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1117 : (¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T1Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T2Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Finite (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Countable (TopologyByExample.SmythPowerdomain ℚ))) ∧ (FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ))) := ⟨Shared02.fact573, Shared00.fact1147, Shared00.fact1149, Shared00.fact1151, Shared02.fact558, Shared02.fact557, Shared02.fact556, Shared02.fact538, Shared02.fact570, Shared02.fact543, Shared02.fact542, Shared02.fact540, Shared02.fact560, Shared02.fact541, Shared02.fact551, Shared02.fact548, Shared02.fact568, Shared00.fact1153, Shared02.fact561, Shared02.fact537, Shared02.fact563, Shared02.fact536, Shared02.fact545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1117 : Core.studyRow (TopologyByExample.SmythPowerdomain ℚ) = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  Core.mk_realises 3178864 (dec_false Shared02.fact573) (dec_false Shared00.fact1147) (dec_false Shared00.fact1149) (dec_false Shared00.fact1151) (dec_true Shared02.fact558) (dec_true Shared02.fact557) (dec_true Shared02.fact556) (dec_false Shared02.fact538) (dec_true Shared02.fact570) (dec_false Shared02.fact543) (dec_false Shared02.fact542) (dec_false Shared02.fact540) (dec_false Shared02.fact560) (dec_false Shared02.fact541) (dec_false Shared02.fact551) (dec_true Shared02.fact548) (dec_false Shared02.fact568) (dec_false Shared00.fact1153) (dec_false Shared02.fact561) (dec_false Shared02.fact537) (dec_true Shared02.fact563) (dec_true Shared02.fact536) (dec_false Shared02.fact545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SmythPowerdomain ℚ), inferInstance, Shared02.fact533, realises1117⟩
-- 00001110100000010000111: closed-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1120 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) := ⟨Shared01.fact288, Shared01.fact290, Shared01.fact283, Shared01.fact291, Shared01.fact281, Shared01.fact292, Shared01.fact287, Shared01.fact273, Shared01.fact286, Shared01.fact274, Shared01.fact276, Shared01.fact279, Shared01.fact277, Shared01.fact284, Shared01.fact278, fact694, Shared01.fact285, Shared01.fact293, Shared01.fact282, Shared01.fact280, fact695, fact696, Shared01.fact275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1120 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  Core.mk_realises 7373168 (dec_false Shared01.fact288) (dec_false Shared01.fact290) (dec_false Shared01.fact283) (dec_false Shared01.fact291) (dec_true Shared01.fact281) (dec_true Shared01.fact292) (dec_true Shared01.fact287) (dec_false Shared01.fact273) (dec_true Shared01.fact286) (dec_false Shared01.fact274) (dec_false Shared01.fact276) (dec_false Shared01.fact279) (dec_false Shared01.fact277) (dec_false Shared01.fact284) (dec_false Shared01.fact278) (dec_true fact694) (dec_false Shared01.fact285) (dec_false Shared01.fact293) (dec_false Shared01.fact282) (dec_false Shared01.fact280) (dec_true fact695) (dec_true fact696) (dec_true Shared01.fact275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, Shared01.fact289, realises1120⟩
-- 00001110100010010000110: open-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1121 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨Shared02.fact574, Shared02.fact576, Shared02.fact566, Shared02.fact577, Shared02.fact559, Shared02.fact579, Shared02.fact572, Shared02.fact539, Shared02.fact571, Shared02.fact544, Shared02.fact547, Shared02.fact553, Shared02.fact550, Shared02.fact567, Shared02.fact552, Shared02.fact549, Shared02.fact569, Shared02.fact580, Shared02.fact562, Shared02.fact554, Shared02.fact564, fact697, Shared02.fact546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1121 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  Core.mk_realises 3182960 (dec_false Shared02.fact574) (dec_false Shared02.fact576) (dec_false Shared02.fact566) (dec_false Shared02.fact577) (dec_true Shared02.fact559) (dec_true Shared02.fact579) (dec_true Shared02.fact572) (dec_false Shared02.fact539) (dec_true Shared02.fact571) (dec_false Shared02.fact544) (dec_false Shared02.fact547) (dec_false Shared02.fact553) (dec_true Shared02.fact550) (dec_false Shared02.fact567) (dec_false Shared02.fact552) (dec_true Shared02.fact549) (dec_false Shared02.fact569) (dec_false Shared02.fact580) (dec_false Shared02.fact562) (dec_false Shared02.fact554) (dec_true Shared02.fact564) (dec_true fact697) (dec_false Shared02.fact546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, Shared02.fact575, realises1121⟩
-- 00001110100010010000111: closed-extension(open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1122 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨Shared01.fact139, Shared01.fact140, Shared01.fact142, Shared01.fact151, Shared01.fact124, Shared01.fact153, Shared01.fact148, Shared01.fact91, Shared01.fact146, Shared01.fact100, Shared01.fact103, Shared01.fact116, Shared01.fact109, Shared01.fact144, Shared01.fact112, Shared01.fact107, Shared01.fact134, Shared01.fact154, Shared01.fact128, Shared01.fact118, Shared01.fact131, fact698, Shared01.fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1122 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  Core.mk_realises 7377264 (dec_false Shared01.fact139) (dec_false Shared01.fact140) (dec_false Shared01.fact142) (dec_false Shared01.fact151) (dec_true Shared01.fact124) (dec_true Shared01.fact153) (dec_true Shared01.fact148) (dec_false Shared01.fact91) (dec_true Shared01.fact146) (dec_false Shared01.fact100) (dec_false Shared01.fact103) (dec_false Shared01.fact116) (dec_true Shared01.fact109) (dec_false Shared01.fact144) (dec_false Shared01.fact112) (dec_true Shared01.fact107) (dec_false Shared01.fact134) (dec_false Shared01.fact154) (dec_false Shared01.fact128) (dec_false Shared01.fact118) (dec_true Shared01.fact131) (dec_true fact698) (dec_true Shared01.fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, Shared01.fact150, realises1122⟩
-- 00000000000111000001110: product(product(cofinite-naturals, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1128 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact703, fact704, fact705, fact706, fact708, fact710, fact712, fact714, fact716, fact718, fact720, fact722, fact724, fact726, fact728, fact729, fact730, fact731, fact732, fact734, fact736, fact738, fact740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1128 : Core.studyRow (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  Core.mk_realises 3684352 (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact708) (dec_false fact710) (dec_false fact712) (dec_false fact714) (dec_false fact716) (dec_false fact718) (dec_false fact720) (dec_true fact722) (dec_true fact724) (dec_true fact726) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_true fact734) (dec_true fact736) (dec_true fact738) (dec_false fact740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact742, realises1128⟩
-- 00000000000111000001111: sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, Shared03.fact1062, Shared03.fact1056, fact754, fact755, fact756, fact757, fact758, fact759, Shared03.fact1068, fact760, fact761, Shared03.fact1050⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1129 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  Core.mk_realises 7878656 (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_true Shared03.fact1062) (dec_true Shared03.fact1056) (dec_true fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true Shared03.fact1068) (dec_true fact760) (dec_true fact761) (dec_true Shared03.fact1050)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, Shared03.fact1081, realises1129⟩
-- 00000000000111010001110: sum(cofinite-naturals, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1131 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1131 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  Core.mk_realises 3717120 (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773) (dec_true fact774) (dec_true fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_true fact782) (dec_true fact783) (dec_false fact784)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact785, realises1131⟩
-- 00000000100000010000110: sum(nat-two-tops-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1136 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3178752 : Nat).testBit i.val) :=
  Core.mk_realises 3178752 (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_true fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806) (dec_true fact807) (dec_false fact808)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact809, realises1136⟩
-- 00001110100000000000110: sum(non-coherent-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1138 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1138 : Core.studyRow ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3146096 : Nat).testBit i.val) :=
  Core.mk_realises 3146096 (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_true fact815) (dec_true fact816) (dec_false fact817) (dec_true fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_true fact831) (dec_true fact832) (dec_false fact833)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3146096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact834, realises1138⟩
-- 00001110100000010000000: sum(omega-one-succ-scott, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1139 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1139 : Core.studyRow ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (33136 : Nat).testBit i.val) :=
  Core.mk_realises 33136 (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839) (dec_true fact840) (dec_true fact841) (dec_false fact842) (dec_true fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_true fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact858, realises1139⟩
-- 11001000000100000000000: product(sum(line-two-origins, t1-core-compact-non-locally-compact), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1141 : (TopologyByExample.TDSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact862, fact864, fact867, fact868, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact880, fact882, fact885, fact887, fact889, fact891, fact892, fact893, fact895, fact896, fact897, fact898⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1141 : Core.studyRow (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (2067 : Nat).testBit i.val) :=
  Core.mk_realises 2067 (dec_true fact862) (dec_true fact864) (dec_false fact867) (dec_false fact868) (dec_true fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_true fact880) (dec_false fact882) (dec_false fact885) (dec_false fact887) (dec_false fact889) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2067 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact901, realises1141⟩
-- 00000000000101000001001: sum(closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨Shared01.fact1204, Shared01.fact1214, fact902, fact903, Shared01.fact1201, fact904, fact905, fact906, fact907, fact908, fact909, Shared01.fact1190, fact910, fact911, fact912, fact913, fact914, fact915, fact916, Shared01.fact1197, fact917, fact918, Shared01.fact1182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1143 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  Core.mk_realises 4728832 (dec_false Shared01.fact1204) (dec_false Shared01.fact1214) (dec_false fact902) (dec_false fact903) (dec_false Shared01.fact1201) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_true Shared01.fact1190) (dec_false fact910) (dec_true fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true Shared01.fact1197) (dec_false fact917) (dec_false fact918) (dec_true Shared01.fact1182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, Shared01.fact1211, realises1143⟩
-- 00000000000101000001111: sum(sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1144 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1144 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  Core.mk_realises 7874560 (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_true fact930) (dec_false fact931) (dec_true fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_true fact939) (dec_true fact940) (dec_true fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact942, realises1144⟩
-- 00000000000111000001001: sum(closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1146 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨Shared03.fact1076, Shared03.fact1086, fact943, fact944, Shared03.fact1073, fact945, fact946, fact947, fact948, fact949, fact950, Shared03.fact1063, Shared03.fact1057, fact951, fact952, fact953, fact954, fact955, fact956, Shared03.fact1069, fact957, fact958, Shared03.fact1051⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1146 : Core.studyRow ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  Core.mk_realises 4732928 (dec_false Shared03.fact1076) (dec_false Shared03.fact1086) (dec_false fact943) (dec_false fact944) (dec_false Shared03.fact1073) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_true Shared03.fact1063) (dec_true Shared03.fact1057) (dec_true fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true Shared03.fact1069) (dec_false fact957) (dec_false fact958) (dec_true Shared03.fact1051)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, Shared03.fact1082, realises1146⟩
-- 00000000001111000001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1152 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1152 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3685376 : Nat).testBit i.val) :=
  Core.mk_realises 3685376 (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_true fact969) (dec_true fact970) (dec_true fact971) (dec_true fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_true fact979) (dec_true fact980) (dec_false fact981)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3685376 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact982, realises1152⟩
-- 00000000100000000000101: sum(sum(sum(discrete-reals, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1155 : (¬(TopologyByExample.TDSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1155 : Core.studyRow ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (5243136 : Nat).testBit i.val) :=
  Core.mk_realises 5243136 (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_true fact1003) (dec_false fact1004) (dec_true fact1005)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5243136 : Nat).testBit i.val) :=
  ⟨((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1006, realises1155⟩
-- 00000000100000000000110: sum(sum(nat-two-tops-alexandrov, smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1156 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1156 : Core.studyRow (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3145984 : Nat).testBit i.val) :=
  Core.mk_realises 3145984 (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027) (dec_true fact1028) (dec_false fact1029)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145984 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1030, realises1156⟩
-- 00000000100000000000111: sum(sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1157 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1157 : Core.studyRow ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7340288 : Nat).testBit i.val) :=
  Core.mk_realises 7340288 (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_true fact1051) (dec_true fact1052) (dec_true fact1053)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340288 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1054, realises1157⟩
-- 00000000100000010000101: sum(sum(sum(discrete-reals, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov)), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1158 : (¬(TopologyByExample.TDSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1158 : Core.studyRow ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (5275904 : Nat).testBit i.val) :=
  Core.mk_realises 5275904 (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_true fact1075) (dec_false fact1076) (dec_true fact1077)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275904 : Nat).testBit i.val) :=
  ⟨((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1078, realises1158⟩
-- 00000000100000010000111: sum(sum(sum(khalimsky-line, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov)), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1159 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1159 : Core.studyRow ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7373056 : Nat).testBit i.val) :=
  Core.mk_realises 7373056 (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_true fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_true fact1099) (dec_true fact1100) (dec_true fact1101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7373056 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1102, realises1159⟩
-- 00000000100010000000100: sum(open-extension(sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1160 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1160 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (1052928 : Nat).testBit i.val) :=
  Core.mk_realises 1052928 (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_true fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1124) (dec_false fact1125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1126, realises1160⟩
-- 00000000100010000000110: sum(open-extension(sum(real-scott, sum(poset-two-zeros, two-chains-top-scott))), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1162 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1162 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (3150080 : Nat).testBit i.val) :=
  Core.mk_realises 3150080 (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_true fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_true fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_true fact1147) (dec_true fact1148) (dec_false fact1149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3150080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1150, realises1162⟩
-- 00000000100010000000111: sum(sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1163 : (¬(TopologyByExample.TDSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (SecondCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1163 : Core.studyRow (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (7344384 : Nat).testBit i.val) :=
  Core.mk_realises 7344384 (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_true fact1172) (dec_true fact1173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344384 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1174, realises1163⟩
-- 00000000100010010000100: sum(open-extension(sum(either-or, sum(real-scott, two-chains-top-scott))), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1164 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1164 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (1085696 : Nat).testBit i.val) :=
  Core.mk_realises 1085696 (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_true fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_true fact1195) (dec_false fact1196) (dec_false fact1197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1198, realises1164⟩
-- 00000000100010010000110: sum(open-extension(sum(real-scott, two-chains-top-scott)), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1166 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1166 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (3182848 : Nat).testBit i.val) :=
  Core.mk_realises 3182848 (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_true fact1219) (dec_true fact1220) (dec_false fact1221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1222, realises1166⟩
-- 00000000100010010000111: sum(sum(unit-interval-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov)), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1167 : (¬(TopologyByExample.TDSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (SecondCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1167 : Core.studyRow (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (7377152 : Nat).testBit i.val) :=
  Core.mk_realises 7377152 (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_true fact1243) (dec_true fact1244) (dec_true fact1245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377152 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1246, realises1167⟩
-- 00001000000100000000000: sum(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)), product(sum(line-two-origins, t1-core-compact-non-locally-compact), almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1168 : (¬(TopologyByExample.TDSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1168 : Core.studyRow (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (2064 : Nat).testBit i.val) :=
  Core.mk_realises 2064 (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2064 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1270, realises1168⟩
-- 00001110100000000000000: sum(sum(omega-one-succ-scott, smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1170 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1170 : Core.studyRow (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (368 : Nat).testBit i.val) :=
  Core.mk_realises 368 (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_true fact1275) (dec_true fact1276) (dec_true fact1277) (dec_false fact1278) (dec_true fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (368 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1294, realises1170⟩
-- 00001110100000000000100: sum(sum(non-coherent-alexandrov, smyth-powerdomain-rationals), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1172 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(CompactSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(BaireSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) := ⟨fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1172 : Core.studyRow (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (1048944 : Nat).testBit i.val) :=
  Core.mk_realises 1048944 (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_true fact1299) (dec_true fact1300) (dec_true fact1301) (dec_false fact1302) (dec_true fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1315) (dec_false fact1316) (dec_false fact1317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048944 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1318, realises1172⟩
-- 00001110100000000000101: sum(closed-extension(smyth-powerdomain-rationals), product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1173 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1173 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5243248 : Nat).testBit i.val) :=
  Core.mk_realises 5243248 (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_true fact1323) (dec_true fact1324) (dec_true fact1325) (dec_false fact1326) (dec_true fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_true fact1339) (dec_false fact1340) (dec_true fact1341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5243248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1342, realises1173⟩
-- 00001110100000000000111: sum(closed-extension(smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1174 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1174 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7340400 : Nat).testBit i.val) :=
  Core.mk_realises 7340400 (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_true fact1347) (dec_true fact1348) (dec_true fact1349) (dec_false fact1350) (dec_true fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_true fact1363) (dec_true fact1364) (dec_true fact1365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1366, realises1174⟩
-- 00001110100000010000001: sum(closed-extension(smyth-powerdomain-rationals), omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1175 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1175 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4227440 : Nat).testBit i.val) :=
  Core.mk_realises 4227440 (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_true fact1372) (dec_true fact1373) (dec_false fact1374) (dec_true fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227440 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1390, realises1175⟩
-- 00001110100000010000101: sum(closed-extension(smyth-powerdomain-rationals), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1176 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) := ⟨fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1176 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (5276016 : Nat).testBit i.val) :=
  Core.mk_realises 5276016 (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_true fact1395) (dec_true fact1396) (dec_true fact1397) (dec_false fact1398) (dec_true fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_true fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_false fact1412) (dec_true fact1413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5276016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1414, realises1176⟩
-- 00001110100010000000100: sum(open-extension(smyth-powerdomain-rationals), product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1179 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1179 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1053040 : Nat).testBit i.val) :=
  Core.mk_realises 1053040 (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_true fact1419) (dec_true fact1420) (dec_true fact1421) (dec_false fact1422) (dec_true fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_true fact1435) (dec_false fact1436) (dec_false fact1437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1053040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1438, realises1179⟩
-- 00001110100010000000101: sum(closed-extension(open-extension(smyth-powerdomain-rationals)), product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1180 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5247344 : Nat).testBit i.val) :=
  Core.mk_realises 5247344 (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact1443) (dec_true fact1444) (dec_true fact1445) (dec_false fact1446) (dec_true fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_false fact1460) (dec_true fact1461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1462, realises1180⟩
-- 00001110100010000000110: sum(open-extension(smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1181 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1181 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3150192 : Nat).testBit i.val) :=
  Core.mk_realises 3150192 (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_true fact1468) (dec_true fact1469) (dec_false fact1470) (dec_true fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_true fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_true fact1484) (dec_false fact1485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3150192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1486, realises1181⟩
-- 00001110100010000000111: sum(closed-extension(open-extension(smyth-powerdomain-rationals)), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1182 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1182 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7344496 : Nat).testBit i.val) :=
  Core.mk_realises 7344496 (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_true fact1492) (dec_true fact1493) (dec_false fact1494) (dec_true fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_true fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_true fact1507) (dec_true fact1508) (dec_true fact1509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1510, realises1182⟩
-- 00001110100010010000000: sum(open-extension(smyth-powerdomain-rationals), omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1183 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1183 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (37232 : Nat).testBit i.val) :=
  Core.mk_realises 37232 (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517) (dec_false fact1518) (dec_true fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_true fact1523) (dec_false fact1524) (dec_false fact1525) (dec_true fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37232 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1534, realises1183⟩
-- 00001110100010010000100: sum(open-extension(smyth-powerdomain-rationals), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1185 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) := ⟨fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1185 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (1085808 : Nat).testBit i.val) :=
  Core.mk_realises 1085808 (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_false fact1542) (dec_true fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_false fact1556) (dec_false fact1557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1558, realises1185⟩
-- 00001110100010010000101: sum(closed-extension(open-extension(smyth-powerdomain-rationals)), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1186 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) := ⟨fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1186 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (5280112 : Nat).testBit i.val) :=
  Core.mk_realises 5280112 (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_false fact1566) (dec_true fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_false fact1580) (dec_true fact1581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5280112 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1582, realises1186⟩
-- 10000000000100000000000: sum(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)), product(sum(line-two-origins, t1-core-compact-non-locally-compact), almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1187 : (TopologyByExample.TDSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.DSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1187 : Core.studyRow (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (2049 : Nat).testBit i.val) :=
  Core.mk_realises 2049 (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2049 : Nat).testBit i.val) :=
  ⟨(((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1606, realises1187⟩
-- 10001000000100000000000: sum(sum(plane, product(poset-two-zeros, almost-disjoint-noetherian-nat)), product(sum(line-two-origins, t1-core-compact-non-locally-compact), almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1188 : (TopologyByExample.TDSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1188 : Core.studyRow (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (2065 : Nat).testBit i.val) :=
  Core.mk_realises 2065 (dec_true fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_true fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_true fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2065 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1630, realises1188⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
