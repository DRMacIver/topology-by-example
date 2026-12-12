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
import TopologyByExample.Spaces.CopiesCoherence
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
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ScaleDcpo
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
import TopologyByExample.Theorems.OrderScott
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
import TopologyByExample.Theorems.RightOrderTopologies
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
private noncomputable abbrev sp15 := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp16 := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp17 := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp18 := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp19 := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp20 := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp21 := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)
private noncomputable abbrev sp22 := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp23 := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp24 := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp25 := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp26 := ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)
private noncomputable abbrev sp27 := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp28 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp30 := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp31 := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)
private noncomputable abbrev sp32 := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp34 := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp35 := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp36 := (TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))
private noncomputable abbrev sp38 := (Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp39 := ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp40 := (TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp41 := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp42 := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp43 := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp44 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp45 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp46 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp47 := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp48 := (Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp49 := (Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp50 := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp51 := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp54 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp55 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp56 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))
private noncomputable abbrev sp58 := (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp59 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))
private noncomputable abbrev sp61 := (TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp62 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp63 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp64 := (TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp65 := (Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp66 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp67 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp68 := (Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp69 := (Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp70 := (Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp71 := TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp72 := (TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp73 := TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp74 := (TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp75 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp76 := (TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp77 := TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)
private noncomputable abbrev sp78 := TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)
private noncomputable abbrev sp79 := (CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp80 := TopologyByExample.OpenExtension (TopologyByExample.Tangora)
private noncomputable abbrev sp81 := (CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp82 := (TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp83 := (ℚ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp84 := TopologyByExample.SmythPowerdomain ℚ
private noncomputable abbrev sp85 := Topology.WithUpper (Icc (0 : ℚ) 1)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic31 _ _ _ Shared00.fact1419 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp76)))
private theorem fact1 : ¬(T1Space (sp67)) :=
  propLogic31 _ _ _ Shared00.fact1421 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp76)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic31 _ _ _ Shared00.fact1417 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp76)))
private theorem fact3 : ¬(T2Space (sp67)) :=
  propLogic31 _ _ _ Shared00.fact1423 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp76)))
private theorem fact4 : TopologyByExample.DSpace (sp67) :=
  propLogic34 _ _ _ Shared03.fact1260 Shared00.fact1414 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp76)))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic34 _ _ _ Shared03.fact1263 Shared00.fact1424 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp76)))
private theorem fact6 : TopologyByExample.SoberSpace (sp67) :=
  propLogic34 _ _ _ Shared03.fact77 Shared00.fact1418 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp76)))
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
private theorem fact9 : ¬(AlexandrovDiscrete (sp76)) :=
  have _h18 : Nonempty TopologyByExample.Telophase := condition7
  have _h20 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic6 _ _ _ Shared01.fact933 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact10 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic31 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp76)))
private theorem fact11 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  have _h25 : Nonempty TopologyByExample.Telophase := condition7
  have _h26 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic17 _ _ _ _ _ Shared00.fact1331 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic31 _ _ _ fact11 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp76)))
private theorem fact13 : ¬(TopologyByExample.BSpace (sp76)) :=
  have _h31 : Nonempty TopologyByExample.Telophase := condition7
  have _h32 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic6 _ _ _ Shared01.fact937 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic31 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp76)))
private theorem fact15 : ¬(TopologyByExample.CSpace (sp76)) :=
  have _h37 : Nonempty TopologyByExample.Telophase := condition7
  have _h38 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic6 _ _ _ Shared01.fact936 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic31 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp76)))
private theorem fact17 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic26 _ _ _ Shared03.fact78 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp76)))
private theorem fact18 : ¬(CompactSpace (sp67)) :=
  propLogic26 _ _ _ Shared03.fact72 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp76)))
private theorem fact19 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic26 _ _ _ Shared03.fact74 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp76)))
private theorem fact20 : ¬(PrespectralSpace (sp76)) :=
  have _h49 : Nonempty TopologyByExample.Telophase := condition7
  have _h50 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic13 _ _ _ Shared03.fact1235 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact21 : ¬(PrespectralSpace (sp67)) :=
  propLogic31 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp76)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp67)) :=
  propLogic31 _ _ _ Shared00.fact1412 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp76)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  have _h57 : Nonempty TopologyByExample.Telophase := condition7
  have _h58 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic13 _ _ _ Shared03.fact1239 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic31 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp76)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp76)) :=
  have _h63 : Nonempty TopologyByExample.Telophase := condition7
  have _h64 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic6 _ _ _ Shared00.fact1446 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic31 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp76)))
private theorem fact27 : ¬(Finite (sp76)) :=
  have _h69 : Nonempty TopologyByExample.Telophase := condition7
  have _h70 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic6 _ _ _ Shared00.fact1415 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact28 : ¬(Finite (sp67)) :=
  propLogic31 _ _ _ fact27 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp76)))
private theorem fact29 : ¬(Countable (sp67)) :=
  propLogic31 _ _ _ Shared00.fact1413 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp76)))
private theorem fact30 : ¬(FirstCountableTopology (sp76)) :=
  have _h77 : Nonempty TopologyByExample.Telophase := condition7
  propLogic15 _ _ Shared03.fact1173 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact31 : ¬(FirstCountableTopology (sp67)) :=
  propLogic31 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp76)))
private theorem fact32 : ¬(SecondCountableTopology (sp76)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition7
  propLogic15 _ _ Shared00.fact1212 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact33 : ¬(SecondCountableTopology (sp67)) :=
  propLogic31 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp76)))
private theorem fact34 : ¬(BaireSpace (sp67)) :=
  propLogic26 _ _ _ Shared03.fact524 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp76)))
private theorem fact35 : T0Space (sp67) :=
  propLogic34 _ _ _ Shared03.fact88 Shared00.fact1420 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp76)))
private theorem fact36 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic6 _ _ _ Shared00.fact1419 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact37 : ¬(T1Space (sp54)) :=
  propLogic6 _ _ _ Shared00.fact1421 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact38 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic6 _ _ _ Shared00.fact1417 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact39 : ¬(T2Space (sp54)) :=
  propLogic6 _ _ _ Shared00.fact1423 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic13 _ _ _ Shared03.fact878 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact41 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic13 _ _ _ Shared03.fact921 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact42 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic13 _ _ _ Shared03.fact922 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact43 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic6 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact44 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic6 _ _ _ fact11 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact45 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic6 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact46 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic6 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact47 : TopologyByExample.CoreCompactSpace (sp76) :=
  propLogic11 _ _ _ Shared03.fact847 Shared03.fact467 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact48 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic20 _ _ _ Shared03.fact1209 fact47 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact49 : ¬(CompactSpace (sp54)) :=
  propLogic13 _ _ _ Shared03.fact1629 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact50 : LocallyCompactSpace (sp76) :=
  propLogic11 _ _ _ Shared03.fact846 Shared03.fact466 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact51 : LocallyCompactSpace (sp54) :=
  propLogic20 _ _ _ Shared03.fact1208 fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact52 : ¬(PrespectralSpace (sp54)) :=
  propLogic6 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact53 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic6 _ _ _ Shared00.fact1412 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact54 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic6 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact55 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic6 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact56 : ¬(Finite (sp54)) :=
  propLogic6 _ _ _ fact27 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact57 : ¬(Countable (sp54)) :=
  propLogic6 _ _ _ Shared00.fact1413 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact58 : ¬(FirstCountableTopology (sp54)) :=
  propLogic6 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact59 : ¬(SecondCountableTopology (sp54)) :=
  propLogic6 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact60 : ¬(BaireSpace (sp54)) :=
  propLogic13 _ _ _ Shared03.fact1203 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact61 : T0Space (sp54) :=
  propLogic20 _ _ _ Shared03.fact920 Shared00.fact1420 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp76)))
private theorem fact62 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1335 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact63 : ¬(T1Space (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1337 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact64 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1329 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact65 : ¬(T2Space (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1339 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact66 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1324 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact67 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1340 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact68 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1334 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact69 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1312 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact70 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1332 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact71 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1315 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact72 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1317 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact73 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic34 _ _ _ Shared03.fact847 Shared00.fact1322 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact74 : CompactSpace (sp55) :=
  propLogic34 _ _ _ Shared03.fact1233 Shared00.fact1320 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact75 : LocallyCompactSpace (sp55) :=
  propLogic34 _ _ _ Shared03.fact846 Shared00.fact1330 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact76 : ¬(PrespectralSpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact1235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact1231 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact78 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact1239 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1343 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact80 : ¬(Finite (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1326 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact81 : ¬(Countable (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1323 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact82 : ¬(FirstCountableTopology (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1327 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact83 : ¬(SecondCountableTopology (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1333 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact84 : ¬(BaireSpace (sp55)) :=
  propLogic31 _ _ _ Shared00.fact1316 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact85 : T0Space (sp55) :=
  propLogic34 _ _ _ Shared03.fact865 Shared00.fact1336 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp74)))
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic31 _ _ _ Shared00.fact1209 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact87 : ¬(T2Space (sp59)) :=
  propLogic31 _ _ _ Shared00.fact1220 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact88 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic31 _ _ _ Shared00.fact1221 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact89 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic31 _ _ _ Shared00.fact1214 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact90 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic31 _ _ _ Shared00.fact1184 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact91 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic31 _ _ _ Shared00.fact1211 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact92 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic31 _ _ _ Shared00.fact1185 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact93 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic31 _ _ _ Shared00.fact1187 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact94 : LocallyCompactSpace (sp59) :=
  propLogic34 _ _ _ Shared03.fact846 Shared00.fact1210 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact95 : ¬(PrespectralSpace (sp59)) :=
  propLogic26 _ _ _ Shared03.fact1235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact96 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic26 _ _ _ Shared03.fact1231 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact97 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic26 _ _ _ Shared03.fact1239 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact98 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic31 _ _ _ Shared00.fact1223 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact99 : ¬(Finite (sp59)) :=
  propLogic31 _ _ _ Shared00.fact1205 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact100 : ¬(FirstCountableTopology (sp59)) :=
  propLogic31 _ _ _ Shared00.fact1207 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact101 : ¬(SecondCountableTopology (sp59)) :=
  propLogic31 _ _ _ Shared00.fact1213 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact102 : ¬(BaireSpace (sp59)) :=
  propLogic31 _ _ _ Shared00.fact1186 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp81)))
private theorem fact103 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact505 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact104 : ¬(T1Space (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1081 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact105 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1071 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact106 : ¬(T2Space (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1082 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact107 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1068 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact108 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1083 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact109 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1076 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact110 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1074 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1058 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1060 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic34 _ _ _ Shared03.fact467 Shared00.fact1066 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : CompactSpace (sp44) :=
  propLogic34 _ _ _ Shared03.fact1100 Shared00.fact1063 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : LocallyCompactSpace (sp44) :=
  propLogic34 _ _ _ Shared03.fact466 Shared00.fact1072 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : PrespectralSpace (sp44) :=
  propLogic34 _ _ _ Shared03.fact465 Shared00.fact1065 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1061 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1073 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1084 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : ¬(Finite (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1069 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact122 : ¬(Countable (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1067 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact123 : ¬(FirstCountableTopology (sp44)) :=
  propLogic26 _ _ _ Shared03.fact1173 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact124 : ¬(SecondCountableTopology (sp44)) :=
  propLogic26 _ _ _ Shared00.fact1212 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact125 : ¬(BaireSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact1059 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact126 : T0Space (sp44) :=
  propLogic34 _ _ _ Shared03.fact474 Shared00.fact1079 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact127 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic26 _ _ _ Shared03.fact505 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact128 : ¬(T1Space (sp56)) :=
  propLogic26 _ _ _ Shared03.fact1115 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact129 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic31 _ _ _ Shared02.fact1156 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact130 : ¬(T2Space (sp56)) :=
  propLogic31 _ _ _ Shared02.fact1168 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact131 : TopologyByExample.DSpace (sp56) :=
  propLogic34 _ _ _ Shared03.fact477 Shared03.fact812 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact132 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact842 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact133 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact831 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact134 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic31 _ _ _ Shared03.fact790 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact135 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact827 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact136 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact794 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact137 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact802 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact138 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic34 _ _ _ Shared03.fact467 Shared02.fact1146 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact139 : CompactSpace (sp56) :=
  propLogic34 _ _ _ Shared03.fact1100 Shared02.fact1144 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact140 : LocallyCompactSpace (sp56) :=
  propLogic34 _ _ _ Shared03.fact466 Shared02.fact1157 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact141 : PrespectralSpace (sp56) :=
  propLogic34 _ _ _ Shared03.fact465 Shared02.fact1145 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact142 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact805 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact143 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact824 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact144 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic31 _ _ _ Shared02.fact1170 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact145 : ¬(Finite (sp56)) :=
  propLogic31 _ _ _ Shared03.fact815 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact146 : ¬(Countable (sp56)) :=
  propLogic31 _ _ _ Shared03.fact808 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact147 : ¬(FirstCountableTopology (sp56)) :=
  propLogic26 _ _ _ Shared03.fact1173 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact148 : ¬(SecondCountableTopology (sp56)) :=
  propLogic26 _ _ _ Shared00.fact1212 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact149 : ¬(BaireSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact800 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact150 : T0Space (sp56) :=
  propLogic34 _ _ _ Shared03.fact474 Shared03.fact838 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact151 : ¬(TopologyByExample.TDSpace (sp83)) :=
  propLogic6 _ _ _ Shared03.fact505 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact152 : ¬(T1Space (sp83)) :=
  propLogic6 _ _ _ Shared03.fact1115 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact153 : ¬(TopologyByExample.KCSpace (sp83)) :=
  propLogic6 _ _ _ Shared00.fact1416 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact154 : ¬(T2Space (sp83)) :=
  propLogic6 _ _ _ Shared00.fact1422 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact155 : TopologyByExample.DSpace (sp83) :=
  propLogic20 _ _ _ Shared03.fact1260 Shared03.fact477 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact156 : TopologyByExample.WellFilteredSpace (sp83) :=
  propLogic20 _ _ _ Shared03.fact1263 Shared03.fact476 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact157 : TopologyByExample.SoberSpace (sp83) :=
  propLogic20 _ _ _ Shared03.fact77 Shared03.fact475 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact158 : ¬(AlexandrovDiscrete (sp83)) :=
  propLogic13 _ _ _ Shared03.fact523 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact159 : ¬(TopologyByExample.ScottTopologySpace (sp83)) :=
  propLogic13 _ _ _ Shared03.fact1261 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact160 : ¬(TopologyByExample.BSpace (sp83)) :=
  propLogic13 _ _ _ Shared03.fact1257 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact161 : ¬(TopologyByExample.CSpace (sp83)) :=
  propLogic13 _ _ _ Shared03.fact1256 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact162 : ¬(TopologyByExample.CoreCompactSpace (sp83)) :=
  propLogic13 _ _ _ Shared03.fact78 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact163 : ¬(CompactSpace (sp83)) :=
  propLogic13 _ _ _ Shared03.fact72 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact164 : ¬(LocallyCompactSpace (sp83)) :=
  propLogic13 _ _ _ Shared03.fact74 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact165 : ¬(PrespectralSpace (sp83)) :=
  propLogic13 _ _ _ Shared03.fact75 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact166 : TopologyByExample.CoherentSpace (sp83) :=
  propLogic20 _ _ _ Shared03.fact1258 Shared00.fact1444 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact167 : ¬(TopologicalSpace.NoetherianSpace (sp83)) :=
  propLogic13 _ _ _ Shared03.fact775 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact168 : ¬(ZeroDimensionalSpace (sp83)) :=
  propLogic6 _ _ _ Shared00.fact1446 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact169 : ¬(Finite (sp83)) :=
  propLogic13 _ _ _ Shared03.fact538 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact170 : ¬(Countable (sp83)) :=
  propLogic6 _ _ _ Shared00.fact1198 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact171 : ¬(FirstCountableTopology (sp83)) :=
  propLogic6 _ _ _ Shared03.fact1173 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact172 : ¬(SecondCountableTopology (sp83)) :=
  propLogic6 _ _ _ Shared00.fact1212 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact173 : ¬(BaireSpace (sp83)) :=
  propLogic13 _ _ _ Shared03.fact524 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact174 : T0Space (sp83) :=
  propLogic20 _ _ _ Shared03.fact88 Shared03.fact474 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact175 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic13 _ _ _ Shared03.fact327 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact176 : ¬(T1Space (sp45)) :=
  propLogic13 _ _ _ Shared03.fact737 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact177 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic13 _ _ _ Shared03.fact735 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact178 : ¬(T2Space (sp45)) :=
  propLogic13 _ _ _ Shared03.fact738 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact179 : TopologyByExample.DSpace (sp72) :=
  propLogic11 _ _ _ Shared01.fact1951 Shared03.fact811 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact180 : TopologyByExample.DSpace (sp45) :=
  propLogic20 _ _ _ Shared03.fact725 fact179 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact181 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic11 _ _ _ Shared01.fact1960 Shared01.fact881 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact182 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic20 _ _ _ Shared03.fact727 fact181 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact183 : TopologyByExample.SoberSpace (sp72) :=
  propLogic11 _ _ _ Shared01.fact1945 Shared01.fact880 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact184 : TopologyByExample.SoberSpace (sp45) :=
  propLogic20 _ _ _ Shared03.fact726 fact183 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact185 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic13 _ _ _ Shared03.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition186 : Nonempty TopologyByExample.Tangora := by
  have h391 : Nonempty TopologyByExample.Tangora := inferInstance
  exact h391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition187 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h393 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h393
private theorem fact188 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  have _h392 : Nonempty TopologyByExample.Tangora := condition186
  have _h394 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic17 _ _ _ _ _ Shared03.fact826 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact189 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic6 _ _ _ fact188 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact190 : ¬(TopologyByExample.BSpace (sp72)) :=
  have _h399 : Nonempty TopologyByExample.Tangora := condition186
  have _h400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic6 _ _ _ Shared03.fact793 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact191 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic6 _ _ _ fact190 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact192 : ¬(TopologyByExample.CSpace (sp72)) :=
  have _h405 : Nonempty TopologyByExample.Tangora := condition186
  have _h406 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic6 _ _ _ Shared03.fact792 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact193 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic6 _ _ _ fact192 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact194 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  have _h411 : Nonempty TopologyByExample.Tangora := condition186
  have _h412 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic13 _ _ _ Shared01.fact1948 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact195 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic6 _ _ _ fact194 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact196 : ¬(CompactSpace (sp72)) :=
  have _h417 : Nonempty TopologyByExample.Tangora := condition186
  have _h418 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic13 _ _ _ Shared01.fact1938 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact197 : ¬(CompactSpace (sp45)) :=
  propLogic6 _ _ _ fact196 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact198 : ¬(LocallyCompactSpace (sp72)) :=
  have _h423 : Nonempty TopologyByExample.Tangora := condition186
  have _h424 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic133 _ _ _ Shared01.fact1947 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact199 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic6 _ _ _ fact198 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact200 : ¬(PrespectralSpace (sp72)) :=
  have _h429 : Nonempty TopologyByExample.Tangora := condition186
  have _h430 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic13 _ _ _ Shared01.fact1943 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact201 : ¬(PrespectralSpace (sp45)) :=
  propLogic6 _ _ _ fact200 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact202 : ¬(TopologyByExample.CoherentSpace (sp72)) :=
  have _h435 : Nonempty TopologyByExample.Tangora := condition186
  have _h436 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic90 _ _ _ _ _ Shared03.fact804 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact203 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic6 _ _ _ fact202 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact204 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  have _h441 : Nonempty TopologyByExample.Tangora := condition186
  have _h442 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic6 _ _ _ Shared03.fact823 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact205 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic6 _ _ _ fact204 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact206 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic13 _ _ _ Shared03.fact740 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact207 : ¬(Finite (sp45)) :=
  propLogic13 _ _ _ Shared03.fact388 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact208 : ¬(Countable (sp72)) :=
  have _h451 : Nonempty TopologyByExample.Tangora := condition186
  have _h452 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic6 _ _ _ Shared03.fact807 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact209 : ¬(Countable (sp45)) :=
  propLogic6 _ _ _ fact208 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact210 : FirstCountableTopology (sp72) :=
  propLogic11 _ _ _ Shared01.fact1954 Shared03.fact818 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact211 : FirstCountableTopology (sp45) :=
  propLogic20 _ _ _ Shared03.fact734 fact210 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact212 : ¬(SecondCountableTopology (sp72)) :=
  have _h461 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic15 _ _ Shared01.fact1958 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact213 : ¬(SecondCountableTopology (sp45)) :=
  propLogic6 _ _ _ fact212 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact214 : ¬(BaireSpace (sp72)) :=
  have _h466 : Nonempty TopologyByExample.Tangora := condition186
  have _h467 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic122 _ _ _ _ _ _ _ Shared01.fact1926 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact215 : ¬(BaireSpace (sp45)) :=
  propLogic6 _ _ _ fact214 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact216 : T0Space (sp72) :=
  propLogic11 _ _ _ Shared01.fact1959 Shared03.fact837 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact217 : T0Space (sp45) :=
  propLogic20 _ _ _ Shared03.fact326 fact216 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact218 : TopologyByExample.TDSpace (sp72) :=
  propLogic11 _ _ _ Shared01.fact1921 Shared03.fact834 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact219 : T1Space (sp72) :=
  propLogic11 _ _ _ Shared01.fact1920 Shared03.fact784 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact220 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h479 : Nonempty TopologyByExample.Tangora := condition186
  have _h480 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic92 _ _ _ Shared03.fact1216 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact221 : ¬(T2Space (sp72)) :=
  have _h483 : Nonempty TopologyByExample.Tangora := condition186
  have _h484 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic6 _ _ _ Shared03.fact1225 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact222 : ¬(AlexandrovDiscrete (sp72)) :=
  have _h487 : Nonempty TopologyByExample.Tangora := condition186
  have _h488 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic6 _ _ _ Shared03.fact787 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact223 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h491 : Nonempty TopologyByExample.Tangora := condition186
  have _h492 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic6 _ _ _ Shared03.fact785 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact224 : ¬(Finite (sp72)) :=
  have _h495 : Nonempty TopologyByExample.Tangora := condition186
  have _h496 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  propLogic6 _ _ _ Shared03.fact814 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact225 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic8 _ _ fact175 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition226 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h502 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition227 : Nonempty (sp45) := by
  have h503 : Nonempty TopologyByExample.NatTopScottSpace := condition226
  let : Nonempty TopologyByExample.NatTopScottSpace := h503
  have h501 : Nonempty (sp45) := inferInstance
  exact h501
private theorem fact228 : ¬(T1Space (sp29)) :=
  have _h504 : Nonempty (sp45) := condition227
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact229 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h507 : Nonempty (sp45) := condition227
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact230 : ¬(T2Space (sp29)) :=
  have _h510 : Nonempty (sp45) := condition227
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact231 : TopologyByExample.DSpace (sp29) :=
  propLogic12 _ _ fact180 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact232 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic12 _ _ fact182 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact233 : TopologyByExample.SoberSpace (sp29) :=
  propLogic12 _ _ fact184 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact234 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic8 _ _ fact185 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact235 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic8 _ _ fact189 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact236 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic8 _ _ fact191 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact237 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic8 _ _ fact193 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact238 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic8 _ _ fact195 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact239 : CompactSpace (sp29) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact240 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic8 _ _ fact199 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact241 : ¬(PrespectralSpace (sp29)) :=
  propLogic8 _ _ fact201 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact242 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic8 _ _ fact203 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact243 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic8 _ _ fact205 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact244 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h539 : Nonempty (sp45) := condition227
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact245 : ¬(Finite (sp29)) :=
  propLogic8 _ _ fact207 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact246 : ¬(Countable (sp29)) :=
  propLogic8 _ _ fact209 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact247 : FirstCountableTopology (sp29) :=
  propLogic12 _ _ fact211 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact248 : ¬(SecondCountableTopology (sp29)) :=
  propLogic8 _ _ fact213 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact249 : ¬(BaireSpace (sp29)) :=
  propLogic8 _ _ fact215 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact250 : T0Space (sp29) :=
  propLogic12 _ _ fact217 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact251 : TopologyByExample.TDSpace (sp53) :=
  propLogic12 _ _ fact218 («conditional_rule.open-extension-t-d» (X := (sp72)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition252 : Nonempty (sp72) := by
  have h557 : Nonempty TopologyByExample.Tangora := condition186
  let : Nonempty TopologyByExample.Tangora := h557
  have h558 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition187
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h558
  have h556 : Nonempty (sp72) := inferInstance
  exact h556
private theorem fact253 : ¬(T1Space (sp53)) :=
  have _h559 : Nonempty (sp72) := condition252
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp72)))
private theorem fact254 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h562 : Nonempty (sp72) := condition252
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp72)))
private theorem fact255 : ¬(T2Space (sp53)) :=
  have _h565 : Nonempty (sp72) := condition252
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp72)))
private theorem fact256 : TopologyByExample.DSpace (sp53) :=
  propLogic12 _ _ fact179 («conditional_rule.open-extension-d-space» (X := (sp72)))
private theorem fact257 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic12 _ _ fact181 («conditional_rule.open-extension-well-filtered» (X := (sp72)))
private theorem fact258 : TopologyByExample.SoberSpace (sp53) :=
  propLogic12 _ _ fact183 («conditional_rule.open-extension-sober» (X := (sp72)))
private theorem fact259 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic8 _ _ fact222 («conditional_rule.open-extension-alexandrov» (X := (sp72)))
private theorem fact260 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic8 _ _ fact188 («conditional_rule.open-extension-scott» (X := (sp72)))
private theorem fact261 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic8 _ _ fact190 («conditional_rule.open-extension-b-space» (X := (sp72)))
private theorem fact262 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic8 _ _ fact192 («conditional_rule.open-extension-c-space» (X := (sp72)))
private theorem fact263 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic8 _ _ fact194 («conditional_rule.open-extension-core-compact» (X := (sp72)))
private theorem fact264 : CompactSpace (sp53) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (sp72)))
private theorem fact265 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic8 _ _ fact198 («conditional_rule.open-extension-locally-compact» (X := (sp72)))
private theorem fact266 : ¬(PrespectralSpace (sp53)) :=
  propLogic8 _ _ fact200 («conditional_rule.open-extension-compact-open-basis» (X := (sp72)))
private theorem fact267 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic8 _ _ fact202 («conditional_rule.open-extension-coherent» (X := (sp72)))
private theorem fact268 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic8 _ _ fact204 («conditional_rule.open-extension-noetherian» (X := (sp72)))
private theorem fact269 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h594 : Nonempty (sp72) := condition252
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact270 : ¬(Finite (sp53)) :=
  propLogic8 _ _ fact224 («conditional_rule.open-extension-finite» (X := (sp72)))
private theorem fact271 : ¬(Countable (sp53)) :=
  propLogic8 _ _ fact208 («conditional_rule.open-extension-countable» (X := (sp72)))
private theorem fact272 : FirstCountableTopology (sp53) :=
  propLogic12 _ _ fact210 («conditional_rule.open-extension-first-countable» (X := (sp72)))
private theorem fact273 : ¬(SecondCountableTopology (sp53)) :=
  propLogic8 _ _ fact212 («conditional_rule.open-extension-second-countable» (X := (sp72)))
private theorem fact274 : ¬(BaireSpace (sp53)) :=
  propLogic8 _ _ fact214 («conditional_rule.open-extension-baire» (X := (sp72)))
private theorem fact275 : T0Space (sp53) :=
  propLogic12 _ _ fact216 («conditional_rule.open-extension-t0» (X := (sp72)))
private theorem fact276 : TopologyByExample.TDSpace (sp80) :=
  propLogic50 _ _ Shared01.fact1921 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact277 : ¬(T1Space (sp80)) :=
  have _h611 : Nonempty TopologyByExample.Tangora := condition186
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Tangora)))
private theorem fact278 : ¬(TopologyByExample.KCSpace (sp80)) :=
  have _h614 : Nonempty TopologyByExample.Tangora := condition186
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Tangora)))
private theorem fact279 : ¬(T2Space (sp80)) :=
  have _h617 : Nonempty TopologyByExample.Tangora := condition186
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Tangora)))
private theorem fact280 : TopologyByExample.DSpace (sp80) :=
  propLogic50 _ _ Shared01.fact1951 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact281 : TopologyByExample.WellFilteredSpace (sp80) :=
  propLogic50 _ _ Shared01.fact1960 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact282 : TopologyByExample.SoberSpace (sp80) :=
  propLogic50 _ _ Shared01.fact1945 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Tangora)))
private theorem fact283 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic47 _ _ Shared01.fact1918 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact284 : ¬(TopologyByExample.ScottTopologySpace (sp80)) :=
  propLogic47 _ _ Shared01.fact1957 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Tangora)))
private theorem fact285 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic47 _ _ Shared01.fact1923 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Tangora)))
private theorem fact286 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic47 _ _ Shared01.fact1922 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact287 : ¬(TopologyByExample.CoreCompactSpace (sp80)) :=
  propLogic47 _ _ Shared01.fact1948 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Tangora)))
private theorem fact288 : CompactSpace (sp80) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Tangora)))
private theorem fact289 : ¬(LocallyCompactSpace (sp80)) :=
  propLogic47 _ _ Shared01.fact1947 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact290 : ¬(PrespectralSpace (sp80)) :=
  propLogic47 _ _ Shared01.fact1943 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Tangora)))
private theorem fact291 : TopologyByExample.CoherentSpace (sp80) :=
  propLogic50 _ _ Shared01.fact1935 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact292 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic47 _ _ Shared01.fact1956 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Tangora)))
private theorem fact293 : ¬(ZeroDimensionalSpace (sp80)) :=
  have _h646 : Nonempty TopologyByExample.Tangora := condition186
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact294 : ¬(Finite (sp80)) :=
  propLogic47 _ _ Shared01.fact1953 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Tangora)))
private theorem fact295 : ¬(Countable (sp80)) :=
  propLogic47 _ _ Shared01.fact1949 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Tangora)))
private theorem fact296 : FirstCountableTopology (sp80) :=
  propLogic50 _ _ Shared01.fact1954 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Tangora)))
private theorem fact297 : ¬(SecondCountableTopology (sp80)) :=
  propLogic47 _ _ Shared01.fact1958 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Tangora)))
private theorem fact298 : ¬(BaireSpace (sp80)) :=
  propLogic47 _ _ Shared01.fact1926 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Tangora)))
private theorem fact299 : T0Space (sp80) :=
  propLogic50 _ _ Shared01.fact1959 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Tangora)))
private theorem fact300 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic8 _ _ fact36 («conditional_rule.closed-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition301 : Nonempty TopologyByExample.RealScottSpace := by
  have h664 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition302 : Nonempty (sp54) := by
  have h665 : Nonempty TopologyByExample.RealScottSpace := condition301
  let : Nonempty TopologyByExample.RealScottSpace := h665
  have h663 : Nonempty (sp54) := inferInstance
  exact h663
private theorem fact303 : ¬(T1Space (sp33)) :=
  have _h666 : Nonempty (sp54) := condition302
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact304 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h669 : Nonempty (sp54) := condition302
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact305 : ¬(T2Space (sp33)) :=
  have _h672 : Nonempty (sp54) := condition302
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact306 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic8 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact307 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic8 _ _ fact41 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact308 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic8 _ _ fact42 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact309 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic7 _ _ fact43 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact310 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic18 _ _ _ fact44 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact311 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic8 _ _ fact45 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact312 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic8 _ _ fact46 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact313 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic12 _ _ fact48 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact314 : ¬(CompactSpace (sp33)) :=
  propLogic8 _ _ fact49 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact315 : LocallyCompactSpace (sp33) :=
  propLogic12 _ _ fact51 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact316 : ¬(PrespectralSpace (sp33)) :=
  propLogic8 _ _ fact52 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact317 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic8 _ _ fact53 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact318 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic8 _ _ fact54 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact319 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h701 : Nonempty (sp54) := condition302
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact320 : ¬(Finite (sp33)) :=
  propLogic8 _ _ fact56 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact321 : ¬(Countable (sp33)) :=
  propLogic8 _ _ fact57 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact322 : ¬(FirstCountableTopology (sp33)) :=
  propLogic8 _ _ fact58 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact323 : ¬(SecondCountableTopology (sp33)) :=
  propLogic8 _ _ fact59 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact324 : BaireSpace (sp33) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact325 : T0Space (sp33) :=
  propLogic12 _ _ fact61 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact326 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic31 _ _ _ Shared01.fact967 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact327 : ¬(T1Space (sp40)) :=
  propLogic31 _ _ _ Shared01.fact970 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact328 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic31 _ _ _ Shared01.fact961 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact329 : ¬(T2Space (sp40)) :=
  propLogic31 _ _ _ Shared01.fact972 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact330 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic31 _ _ _ Shared01.fact955 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact331 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic31 _ _ _ Shared01.fact973 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact332 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic31 _ _ _ Shared01.fact965 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact333 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic31 _ _ _ Shared01.fact935 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact334 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic31 _ _ _ Shared01.fact963 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact335 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic31 _ _ _ Shared01.fact938 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact336 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic31 _ _ _ Shared01.fact945 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact337 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic34 _ _ _ Shared03.fact847 Shared01.fact952 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact338 : CompactSpace (sp40) :=
  propLogic34 _ _ _ Shared03.fact1233 Shared01.fact949 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact339 : LocallyCompactSpace (sp40) :=
  propLogic34 _ _ _ Shared03.fact846 Shared01.fact962 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact340 : ¬(PrespectralSpace (sp40)) :=
  propLogic26 _ _ _ Shared03.fact1235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact341 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic26 _ _ _ Shared03.fact1231 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact342 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic26 _ _ _ Shared03.fact1239 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact343 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic31 _ _ _ Shared01.fact977 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact344 : ¬(Finite (sp40)) :=
  propLogic31 _ _ _ Shared01.fact958 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact345 : ¬(Countable (sp40)) :=
  propLogic31 _ _ _ Shared01.fact954 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact346 : ¬(FirstCountableTopology (sp40)) :=
  propLogic31 _ _ _ Shared01.fact959 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact347 : ¬(SecondCountableTopology (sp40)) :=
  propLogic31 _ _ _ Shared01.fact964 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact348 : BaireSpace (sp40) :=
  propLogic34 _ _ _ Shared03.fact1816 Shared01.fact944 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact349 : T0Space (sp40) :=
  propLogic34 _ _ _ Shared03.fact865 Shared01.fact969 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp62)))
private theorem fact350 : CompactSpace (sp76) :=
  propLogic11 _ _ _ Shared03.fact1233 Shared03.fact1100 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact351 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic26 _ _ _ Shared03.fact505 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact352 : ¬(T1Space (sp36)) :=
  propLogic31 _ _ _ Shared01.fact927 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact353 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic31 _ _ _ Shared01.fact908 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact354 : ¬(T2Space (sp36)) :=
  propLogic31 _ _ _ Shared01.fact929 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact355 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic31 _ _ _ Shared01.fact900 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact356 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic31 _ _ _ Shared01.fact930 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact357 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic31 _ _ _ Shared01.fact920 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact358 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic31 _ _ _ Shared01.fact873 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact359 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic31 _ _ _ Shared01.fact913 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact360 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic31 _ _ _ Shared01.fact876 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact361 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic31 _ _ _ Shared01.fact883 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact362 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic34 _ _ _ Shared03.fact467 Shared01.fact896 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact363 : CompactSpace (sp36) :=
  propLogic34 _ _ _ Shared03.fact1100 Shared01.fact888 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact364 : LocallyCompactSpace (sp36) :=
  propLogic34 _ _ _ Shared03.fact466 Shared01.fact909 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact365 : PrespectralSpace (sp36) :=
  propLogic34 _ _ _ Shared03.fact465 Shared01.fact891 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact366 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic31 _ _ _ Shared01.fact885 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact367 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic31 _ _ _ Shared01.fact911 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact368 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic31 _ _ _ Shared01.fact931 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact369 : ¬(Finite (sp36)) :=
  propLogic31 _ _ _ Shared01.fact902 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact370 : ¬(Countable (sp36)) :=
  propLogic31 _ _ _ Shared01.fact898 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact371 : ¬(FirstCountableTopology (sp36)) :=
  propLogic26 _ _ _ Shared03.fact1173 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact372 : ¬(SecondCountableTopology (sp36)) :=
  propLogic31 _ _ _ Shared01.fact916 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact373 : BaireSpace (sp36) :=
  propLogic34 _ _ _ Shared00.fact1443 Shared01.fact882 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact374 : T0Space (sp36) :=
  propLogic34 _ _ _ Shared03.fact474 Shared01.fact925 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition375 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h814 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h814
private theorem fact376 : ¬(AlexandrovDiscrete (sp75)) :=
  have _h815 : Nonempty TopologyByExample.PosetTwoZeros := condition375
  have _h816 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic23 _ _ _ Shared01.fact933 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact377 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  have _h819 : Nonempty TopologyByExample.PosetTwoZeros := condition375
  have _h820 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic85 _ _ _ _ _ Shared00.fact1331 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact378 : ¬(TopologyByExample.BSpace (sp75)) :=
  have _h823 : Nonempty TopologyByExample.PosetTwoZeros := condition375
  have _h824 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic23 _ _ _ Shared01.fact937 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact379 : ¬(TopologyByExample.CSpace (sp75)) :=
  have _h827 : Nonempty TopologyByExample.PosetTwoZeros := condition375
  have _h828 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic23 _ _ _ Shared01.fact936 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact380 : CompactSpace (sp75) :=
  propLogic3 _ _ _ Shared03.fact1140 Shared03.fact1100 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact381 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  have _h833 : Nonempty TopologyByExample.PosetTwoZeros := condition375
  have _h834 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic19 _ _ _ Shared03.fact1154 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact382 : ¬(Finite (sp75)) :=
  have _h837 : Nonempty TopologyByExample.PosetTwoZeros := condition375
  have _h838 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic19 _ _ _ Shared02.fact1752 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact383 : ¬(Countable (sp75)) :=
  have _h841 : Nonempty TopologyByExample.PosetTwoZeros := condition375
  have _h842 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic23 _ _ _ Shared00.fact1198 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact384 : ¬(SecondCountableTopology (sp75)) :=
  have _h845 : Nonempty TopologyByExample.PosetTwoZeros := condition375
  propLogic15 _ _ Shared00.fact1212 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact385 : FirstCountableTopology (sp71) :=
  propLogic50 _ _ Shared02.fact129 («conditional_rule.closed-extension-first-countable» (X := (sp84)))
private theorem fact386 : SecondCountableTopology (sp71) :=
  propLogic50 _ _ Shared03.fact285 («conditional_rule.closed-extension-second-countable» (X := (sp84)))
private theorem fact387 : SecondCountableTopology (sp73) :=
  propLogic50 _ _ Shared03.fact285 («conditional_rule.open-extension-second-countable» (X := (sp84)))
private theorem fact388 : SecondCountableTopology (sp52) :=
  propLogic50 _ _ fact387 («conditional_rule.closed-extension-second-countable» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition389 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h857 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h857
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition390 : Nonempty (sp85) := by
  have h860 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h861 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h860
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h861
  have h859 : Nonempty (sp85) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h860
    let h_nonempty := h861
    exact (inferInstance))
  exact h859
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition391 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := by
  have h858 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h858
  have h862 : Nonempty (sp85) := condition390
  let : Nonempty (sp85) := h862
  have h856 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := inferInstance
  exact h856
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition392 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h864 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h864
private theorem fact393 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h863 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h865 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic106 _ _ _ Shared03.fact748 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact394 : ¬(T2Space (sp35)) :=
  have _h868 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h869 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic23 _ _ _ Shared03.fact754 («conditional_rule.product-t2» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact395 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) :=
  have _h873 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  have _h874 : Nonempty (sp85) := condition390
  propLogic93 _ _ _ _ _ Shared03.fact419 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact396 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  have _h876 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h877 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic36 _ _ _ _ _ fact395 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact397 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) :=
  have _h881 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  have _h882 : Nonempty (sp85) := condition390
  propLogic13 _ _ _ Shared03.fact420 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact398 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  have _h884 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h885 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic19 _ _ _ fact397 («conditional_rule.product-sober» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact399 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) :=
  have _h889 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  have _h890 : Nonempty (sp85) := condition390
  propLogic13 _ _ _ Shared03.fact444 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact400 : ¬(AlexandrovDiscrete (sp35)) :=
  have _h892 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h893 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic19 _ _ _ fact399 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact401 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) :=
  have _h897 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  have _h898 : Nonempty (sp85) := condition390
  propLogic93 _ _ _ _ _ Shared03.fact409 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact402 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  have _h900 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h901 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic36 _ _ _ _ _ fact401 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact403 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) :=
  have _h905 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  have _h906 : Nonempty (sp85) := condition390
  propLogic13 _ _ _ Shared03.fact332 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact404 : ¬(TopologyByExample.BSpace (sp35)) :=
  have _h908 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h909 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic19 _ _ _ fact403 («conditional_rule.product-b-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact405 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) :=
  have _h913 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  have _h914 : Nonempty (sp85) := condition390
  propLogic13 _ _ _ Shared03.fact331 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact406 : ¬(TopologyByExample.CSpace (sp35)) :=
  have _h916 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h917 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic19 _ _ _ fact405 («conditional_rule.product-c-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact407 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) :=
  propLogic11 _ _ _ Shared03.fact369 Shared03.fact1074 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact408 : LocallyCompactSpace (sp35) :=
  propLogic3 _ _ _ fact407 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact409 : ¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) :=
  have _h925 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  have _h926 : Nonempty (sp85) := condition390
  propLogic6 _ _ _ Shared03.fact1079 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact410 : ¬(PrespectralSpace (sp35)) :=
  have _h928 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h929 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic19 _ _ _ fact409 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact411 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  have _h932 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h933 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic30 _ _ _ _ _ Shared03.fact343 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact412 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  have _h936 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h937 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic23 _ _ _ Shared03.fact749 («conditional_rule.product-noetherian» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact413 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h940 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h941 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic23 _ _ _ Shared03.fact757 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact414 : ¬(Finite (sp35)) :=
  have _h944 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h945 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic23 _ _ _ Shared03.fact746 («conditional_rule.product-finite» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact415 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) :=
  have _h949 : Nonempty (sp85) := condition390
  propLogic15 _ _ Shared03.fact391 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact416 : ¬(FirstCountableTopology (sp35)) :=
  have _h951 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic15 _ _ fact415 («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact417 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) :=
  have _h955 : Nonempty (sp85) := condition390
  propLogic15 _ _ Shared03.fact414 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact418 : ¬(SecondCountableTopology (sp35)) :=
  have _h957 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic15 _ _ fact417 («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact419 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) :=
  have _h961 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  have _h962 : Nonempty (sp85) := condition390
  propLogic122 _ _ _ _ _ _ _ Shared03.fact962 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact420 : ¬(BaireSpace (sp35)) :=
  have _h964 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85)) := condition391
  have _h965 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic86 _ _ _ _ _ _ _ fact419 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition421 : Nonempty (CofiniteTopology ℕ) := by
  have h970 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h970
  have h969 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h970
    exact (inferInstance))
  exact h969
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition422 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := by
  have h971 : Nonempty (CofiniteTopology ℕ) := condition421
  let : Nonempty (CofiniteTopology ℕ) := h971
  have h972 : Nonempty (sp85) := condition390
  let : Nonempty (sp85) := h972
  have h968 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := inferInstance
  exact h968
private theorem fact423 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h973 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h974 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic106 _ _ _ Shared03.fact748 («conditional_rule.product-kc-space-factors» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact424 : ¬(T2Space (sp47)) :=
  have _h977 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h978 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic23 _ _ _ Shared03.fact754 («conditional_rule.product-t2» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact425 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (sp85))) :=
  have _h982 : Nonempty (CofiniteTopology ℕ) := condition421
  have _h983 : Nonempty (sp85) := condition390
  propLogic36 _ _ _ _ _ Shared03.fact10 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact426 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  have _h985 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h986 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic36 _ _ _ _ _ fact425 («conditional_rule.product-well-filtered-transfers» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact427 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (sp85))) :=
  have _h990 : Nonempty (CofiniteTopology ℕ) := condition421
  have _h991 : Nonempty (sp85) := condition390
  propLogic19 _ _ _ Shared03.fact11 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact428 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  have _h993 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h994 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic19 _ _ _ fact427 («conditional_rule.product-sober» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact429 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (sp85))) :=
  have _h998 : Nonempty (CofiniteTopology ℕ) := condition421
  have _h999 : Nonempty (sp85) := condition390
  propLogic19 _ _ _ Shared03.fact1038 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact430 : ¬(AlexandrovDiscrete (sp47)) :=
  have _h1001 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h1002 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic19 _ _ _ fact429 («conditional_rule.product-alexandrov» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact431 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (sp85))) :=
  have _h1006 : Nonempty (CofiniteTopology ℕ) := condition421
  have _h1007 : Nonempty (sp85) := condition390
  propLogic36 _ _ _ _ _ Shared03.fact1060 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact432 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  have _h1009 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h1010 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic36 _ _ _ _ _ fact431 («conditional_rule.product-scott-transfers» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact433 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (sp85))) :=
  have _h1014 : Nonempty (CofiniteTopology ℕ) := condition421
  have _h1015 : Nonempty (sp85) := condition390
  propLogic19 _ _ _ Shared03.fact1041 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact434 : ¬(TopologyByExample.BSpace (sp47)) :=
  have _h1017 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h1018 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic19 _ _ _ fact433 («conditional_rule.product-b-space» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact435 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (sp85))) :=
  have _h1022 : Nonempty (CofiniteTopology ℕ) := condition421
  have _h1023 : Nonempty (sp85) := condition390
  propLogic19 _ _ _ Shared03.fact1040 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact436 : ¬(TopologyByExample.CSpace (sp47)) :=
  have _h1025 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h1026 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic19 _ _ _ fact435 («conditional_rule.product-c-space» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact437 : LocallyCompactSpace ((CofiniteTopology ℕ) × (sp85)) :=
  propLogic3 _ _ _ Shared03.fact26 Shared03.fact1074 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact438 : LocallyCompactSpace (sp47) :=
  propLogic3 _ _ _ fact437 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact439 : ¬(PrespectralSpace ((CofiniteTopology ℕ) × (sp85))) :=
  have _h1034 : Nonempty (CofiniteTopology ℕ) := condition421
  have _h1035 : Nonempty (sp85) := condition390
  propLogic23 _ _ _ Shared03.fact1079 («conditional_rule.product-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact440 : ¬(PrespectralSpace (sp47)) :=
  have _h1037 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h1038 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic19 _ _ _ fact439 («conditional_rule.product-compact-open-basis» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact441 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h1041 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h1042 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic30 _ _ _ _ _ Shared03.fact343 («conditional_rule.product-coherent-transfers» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact442 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h1045 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h1046 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic23 _ _ _ Shared03.fact749 («conditional_rule.product-noetherian» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact443 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1049 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h1050 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic23 _ _ _ Shared03.fact757 («conditional_rule.product-zero-dimensional» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact444 : ¬(Finite (sp47)) :=
  have _h1053 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h1054 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic23 _ _ _ Shared03.fact746 («conditional_rule.product-finite» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact445 : ¬(BaireSpace ((CofiniteTopology ℕ) × (sp85))) :=
  have _h1058 : Nonempty (CofiniteTopology ℕ) := condition421
  have _h1059 : Nonempty (sp85) := condition390
  propLogic86 _ _ _ _ _ _ _ Shared03.fact799 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact446 : ¬(BaireSpace (sp47)) :=
  have _h1061 : Nonempty ((CofiniteTopology ℕ) × (sp85)) := condition422
  have _h1062 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition392
  propLogic86 _ _ _ _ _ _ _ fact445 («conditional_rule.product-baire-transfers» (X := ((CofiniteTopology ℕ) × (sp85))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact447 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact182 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact448 : ¬(T2Space (sp46)) :=
  propLogic19 _ _ _ Shared02.fact194 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact449 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact195 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact450 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact189 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact451 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic19 _ _ _ Shared02.fact158 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact452 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic23 _ _ _ Shared03.fact266 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact453 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact159 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact454 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic23 _ _ _ Shared03.fact226 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact455 : LocallyCompactSpace (sp46) :=
  propLogic79 _ _ _ Shared02.fact183 Shared03.fact242 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact456 : ¬(PrespectralSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact165 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact457 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic23 _ _ _ Shared03.fact233 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact458 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact185 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact459 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic19 _ _ _ Shared02.fact196 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact460 : ¬(Finite (sp46)) :=
  propLogic19 _ _ _ Shared02.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (sp85))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact461 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic6 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact462 : ¬(T1Space (sp63)) :=
  propLogic6 _ _ _ Shared01.fact1273 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact463 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact972 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact464 : ¬(T2Space (sp63)) :=
  propLogic13 _ _ _ Shared03.fact978 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact465 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic6 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact466 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact419 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact467 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact420 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact468 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic13 _ _ _ Shared03.fact444 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact469 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact409 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact470 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact332 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact471 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact331 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact472 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic20 _ _ _ Shared03.fact370 Shared03.fact1075 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact473 : CompactSpace (sp63) :=
  propLogic20 _ _ _ Shared03.fact967 Shared03.fact1071 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact474 : LocallyCompactSpace (sp63) :=
  propLogic20 _ _ _ Shared03.fact369 Shared03.fact1074 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact475 : ¬(PrespectralSpace (sp63)) :=
  propLogic6 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact476 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic20 _ _ _ Shared01.fact48 Shared02.fact161 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact477 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic6 _ _ _ Shared02.fact184 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact478 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact981 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact479 : ¬(Finite (sp63)) :=
  propLogic13 _ _ _ Shared03.fact483 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact480 : Countable (sp63) :=
  propLogic20 _ _ _ Shared03.fact379 Shared03.fact1077 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact481 : ¬(FirstCountableTopology (sp63)) :=
  propLogic13 _ _ _ Shared03.fact391 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact482 : ¬(SecondCountableTopology (sp63)) :=
  propLogic13 _ _ _ Shared03.fact414 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact483 : ¬(BaireSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact962 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact484 : T0Space (sp63) :=
  propLogic20 _ _ _ Shared03.fact432 Shared03.fact1091 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (sp85)))
private theorem fact485 : ¬(TopologyByExample.TDSpace (sp79)) :=
  propLogic23 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact486 : ¬(T1Space (sp79)) :=
  propLogic23 _ _ _ Shared01.fact1273 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact487 : ¬(TopologyByExample.KCSpace (sp79)) :=
  propLogic19 _ _ _ Shared03.fact1057 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact488 : ¬(T2Space (sp79)) :=
  propLogic19 _ _ _ Shared03.fact3 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact489 : ¬(TopologyByExample.DSpace (sp79)) :=
  propLogic23 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact490 : ¬(TopologyByExample.WellFilteredSpace (sp79)) :=
  propLogic19 _ _ _ Shared03.fact10 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact491 : ¬(TopologyByExample.SoberSpace (sp79)) :=
  propLogic19 _ _ _ Shared03.fact11 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact492 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic19 _ _ _ Shared03.fact1038 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact493 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic19 _ _ _ Shared03.fact1060 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact494 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic19 _ _ _ Shared03.fact1041 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact495 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic19 _ _ _ Shared03.fact1040 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact496 : TopologyByExample.CoreCompactSpace (sp79) :=
  propLogic79 _ _ _ Shared03.fact27 Shared03.fact1075 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact497 : CompactSpace (sp79) :=
  propLogic79 _ _ _ Shared03.fact19 Shared03.fact1071 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact498 : LocallyCompactSpace (sp79) :=
  propLogic79 _ _ _ Shared03.fact26 Shared03.fact1074 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact499 : ¬(PrespectralSpace (sp79)) :=
  propLogic23 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact500 : TopologyByExample.CoherentSpace (sp79) :=
  propLogic79 _ _ _ Shared02.fact421 Shared02.fact161 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact501 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic23 _ _ _ Shared02.fact184 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact502 : ¬(ZeroDimensionalSpace (sp79)) :=
  propLogic19 _ _ _ Shared03.fact1069 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact503 : ¬(Finite (sp79)) :=
  propLogic19 _ _ _ Shared03.fact1054 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact504 : Countable (sp79) :=
  propLogic79 _ _ _ Shared03.fact796 Shared03.fact1077 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact505 : FirstCountableTopology (sp79) :=
  propLogic79 _ _ _ Shared03.fact40 Shared03.fact1085 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact506 : SecondCountableTopology (sp79) :=
  propLogic79 _ _ _ Shared03.fact39 Shared03.fact1084 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact507 : ¬(BaireSpace (sp79)) :=
  propLogic19 _ _ _ Shared03.fact799 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact508 : T0Space (sp79) :=
  propLogic79 _ _ _ Shared03.fact52 Shared03.fact1091 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp85)))
private theorem fact509 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic23 _ _ _ Shared03.fact319 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact510 : ¬(T1Space (sp66)) :=
  propLogic19 _ _ _ Shared03.fact1480 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact511 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic19 _ _ _ Shared03.fact1466 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact512 : ¬(T2Space (sp66)) :=
  propLogic19 _ _ _ Shared03.fact1482 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact513 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic19 _ _ _ Shared03.fact1460 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact514 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic19 _ _ _ Shared03.fact1476 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact515 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic19 _ _ _ Shared03.fact1477 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact516 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic23 _ _ _ Shared03.fact287 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact517 : TopologyByExample.ScottTopologySpace (sp66) :=
  propLogic79 _ _ _ Shared03.fact1472 Shared03.fact316 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact518 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic23 _ _ _ Shared03.fact292 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact519 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic23 _ _ _ Shared03.fact291 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact520 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic23 _ _ _ Shared03.fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact521 : ¬(CompactSpace (sp66)) :=
  propLogic23 _ _ _ Shared03.fact298 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact522 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic23 _ _ _ Shared03.fact290 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact523 : ¬(PrespectralSpace (sp66)) :=
  propLogic23 _ _ _ Shared03.fact300 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact524 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic79 _ _ _ Shared03.fact1791 Shared03.fact296 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact525 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic23 _ _ _ Shared03.fact314 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact526 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic19 _ _ _ Shared03.fact1486 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact527 : ¬(Finite (sp66)) :=
  propLogic19 _ _ _ Shared03.fact1462 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact528 : ¬(Countable (sp66)) :=
  propLogic23 _ _ _ Shared03.fact286 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact529 : FirstCountableTopology (sp66) :=
  propLogic79 _ _ _ Shared03.fact1464 Shared02.fact129 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact530 : SecondCountableTopology (sp66) :=
  propLogic79 _ _ _ Shared03.fact1784 Shared03.fact285 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact531 : ¬(BaireSpace (sp66)) :=
  propLogic23 _ _ _ Shared03.fact1562 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact532 : T0Space (sp66) :=
  propLogic79 _ _ _ Shared03.fact1475 Shared03.fact283 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp84)))
private theorem fact533 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic23 _ _ _ Shared03.fact319 («conditional_rule.sum-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact534 : ¬(T1Space (sp61)) :=
  propLogic19 _ _ _ Shared03.fact753 («conditional_rule.sum-t1» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact535 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic19 _ _ _ Shared03.fact748 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact536 : ¬(T2Space (sp61)) :=
  propLogic19 _ _ _ Shared03.fact754 («conditional_rule.sum-t2» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact537 : TopologyByExample.DSpace (sp61) :=
  propLogic79 _ _ _ Shared03.fact745 Shared03.fact307 («conditional_rule.sum-d-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact538 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic79 _ _ _ Shared03.fact756 Shared03.fact306 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact539 : TopologyByExample.SoberSpace (sp61) :=
  propLogic79 _ _ _ Shared03.fact751 Shared03.fact305 («conditional_rule.sum-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact540 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic23 _ _ _ Shared03.fact287 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact541 : TopologyByExample.ScottTopologySpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic32 _ _ _ Shared03.fact742 Shared03.fact745 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact542 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic79 _ _ _ fact541 Shared03.fact316 («conditional_rule.sum-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact543 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic23 _ _ _ Shared03.fact292 («conditional_rule.sum-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact544 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic23 _ _ _ Shared03.fact291 («conditional_rule.sum-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact545 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic23 _ _ _ Shared03.fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact546 : ¬(CompactSpace (sp61)) :=
  propLogic23 _ _ _ Shared03.fact298 («conditional_rule.sum-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact547 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic23 _ _ _ Shared03.fact290 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact548 : ¬(PrespectralSpace (sp61)) :=
  propLogic23 _ _ _ Shared03.fact300 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact549 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  propLogic19 _ _ _ Shared03.fact343 («conditional_rule.sum-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact550 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic19 _ _ _ Shared03.fact749 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact551 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic19 _ _ _ Shared03.fact757 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact552 : ¬(Finite (sp61)) :=
  propLogic19 _ _ _ Shared03.fact746 («conditional_rule.sum-finite» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact553 : ¬(Countable (sp61)) :=
  propLogic23 _ _ _ Shared03.fact286 («conditional_rule.sum-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact554 : FirstCountableTopology (sp61) :=
  propLogic79 _ _ _ Shared03.fact747 Shared02.fact129 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact555 : SecondCountableTopology (sp61) :=
  propLogic79 _ _ _ Shared03.fact750 Shared03.fact285 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact556 : ¬(BaireSpace (sp61)) :=
  propLogic23 _ _ _ Shared03.fact1562 («conditional_rule.sum-baire» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact557 : T0Space (sp61) :=
  propLogic79 _ _ _ Shared03.fact429 Shared03.fact283 («conditional_rule.sum-t0» (X := (TopologyByExample.NonCoherentAlexandrovSpace)) (Y := (sp84)))
private theorem fact558 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic19 _ _ _ Shared03.fact1512 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact559 : ¬(T1Space (sp64)) :=
  propLogic19 _ _ _ Shared02.fact745 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact560 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic19 _ _ _ Shared02.fact741 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact561 : ¬(T2Space (sp64)) :=
  propLogic19 _ _ _ Shared02.fact746 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact562 : TopologyByExample.SoberSpace (sp64) :=
  propLogic79 _ _ _ Shared03.fact1571 Shared03.fact305 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact563 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic19 _ _ _ Shared03.fact1489 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact564 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic23 _ _ _ Shared03.fact292 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact565 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic23 _ _ _ Shared03.fact291 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact566 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic23 _ _ _ Shared03.fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact567 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic23 _ _ _ Shared03.fact290 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact568 : ¬(PrespectralSpace (sp64)) :=
  propLogic23 _ _ _ Shared03.fact300 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact569 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic23 _ _ _ Shared03.fact314 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact570 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic19 _ _ _ Shared02.fact747 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact571 : ¬(Finite (sp64)) :=
  propLogic19 _ _ _ Shared02.fact740 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact572 : ¬(FirstCountableTopology (sp64)) :=
  propLogic19 _ _ _ Shared03.fact1488 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact573 : ¬(SecondCountableTopology (sp64)) :=
  propLogic19 _ _ _ Shared02.fact743 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (sp84)))
private theorem fact574 : T1Space TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact := inferInstance
private theorem fact575 : TopologyByExample.TDSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic4 _ _ fact574 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact576 : TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic79 _ _ _ Shared03.fact152 fact575 («conditional_rule.sum-t-d» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact577 : TopologyByExample.TDSpace (sp22) :=
  propLogic3 _ _ _ fact576 Shared03.fact862 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact578 : T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic79 _ _ _ Shared03.fact151 fact574 («conditional_rule.sum-t1» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact579 : T1Space (sp22) :=
  propLogic3 _ _ _ fact578 Shared03.fact431 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition580 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h1331 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1331
  have h1332 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1331
    exact (inferInstance))
  let : Nonempty Bool := h1332
  have h1330 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h1331
    let h_nonempty := h1332
    exact (inferInstance))
  exact h1330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition581 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := by
  have h1333 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition580
  let : Nonempty (TopologyByExample.LineWithOrigins Bool) := h1333
  have h1329 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := inferInstance
  exact h1329
private theorem fact582 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h1334 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1335 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic106 _ _ _ Shared03.fact972 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact583 : ¬(T2Space (sp22)) :=
  have _h1338 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1339 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic23 _ _ _ Shared03.fact978 («conditional_rule.product-t2» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact584 : TopologyByExample.DSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic4 _ _ fact574 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact585 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic79 _ _ _ Shared03.fact478 fact584 («conditional_rule.sum-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact586 : TopologyByExample.DSpace (sp22) :=
  propLogic3 _ _ _ fact585 Shared03.fact479 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact587 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  have _h1348 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1349 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic85 _ _ _ _ _ Shared03.fact419 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact588 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  have _h1352 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1353 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic23 _ _ _ Shared03.fact420 («conditional_rule.product-sober» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact589 : ¬(AlexandrovDiscrete (sp22)) :=
  have _h1356 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1357 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic23 _ _ _ Shared03.fact444 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact590 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  have _h1360 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1361 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic85 _ _ _ _ _ Shared03.fact409 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact591 : ¬(TopologyByExample.BSpace (sp22)) :=
  have _h1364 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1365 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic23 _ _ _ Shared03.fact332 («conditional_rule.product-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact592 : ¬(TopologyByExample.CSpace (sp22)) :=
  have _h1368 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1369 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic23 _ _ _ Shared03.fact331 («conditional_rule.product-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact593 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact := inferInstance
private theorem fact594 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic79 _ _ _ Shared03.fact167 fact593 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact595 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic3 _ _ _ fact594 Shared03.fact370 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact596 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic19 _ _ _ Shared03.fact161 («conditional_rule.sum-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact597 : ¬(CompactSpace (sp22)) :=
  have _h1378 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1379 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic19 _ _ _ fact596 («conditional_rule.product-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact598 : ¬(LocallyCompactSpace TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) := TopologyByExample.OpenProblemLiteratureSpaces.t1CoreCompact_not_locallyCompact
private theorem fact599 : ¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic23 _ _ _ fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact600 : ¬(LocallyCompactSpace (sp22)) :=
  have _h1384 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1385 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic84 _ _ _ fact599 («conditional_rule.product-locally-compact-factors» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact601 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic19 _ _ _ Shared03.fact141 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact602 : ¬(PrespectralSpace (sp22)) :=
  have _h1390 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1391 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic19 _ _ _ fact601 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact603 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic19 _ _ _ Shared03.fact156 («conditional_rule.sum-coherent» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact604 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  have _h1396 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1397 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic82 _ _ _ _ _ fact603 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact605 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic19 _ _ _ Shared03.fact182 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact606 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  have _h1402 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1403 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic19 _ _ _ fact605 («conditional_rule.product-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact607 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h1406 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1407 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic23 _ _ _ Shared03.fact981 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact608 : ¬(Finite (sp22)) :=
  have _h1410 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1411 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic23 _ _ _ Shared03.fact483 («conditional_rule.product-finite» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact609 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic19 _ _ _ Shared03.fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact610 : ¬(Countable (sp22)) :=
  have _h1416 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1417 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic19 _ _ _ fact609 («conditional_rule.product-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact611 : ¬(FirstCountableTopology TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) := TopologyByExample.CopiesCoherence.not_firstCountableTopology
private theorem fact612 : ¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic23 _ _ _ fact611 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact613 : ¬(FirstCountableTopology (sp22)) :=
  have _h1422 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic15 _ _ fact612 («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact614 : ¬(SecondCountableTopology TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact) :=
  propLogic5 _ _ fact611 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact615 : ¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) :=
  propLogic23 _ _ _ fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact616 : ¬(SecondCountableTopology (sp22)) :=
  have _h1429 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic15 _ _ fact615 («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact617 : ¬(BaireSpace (sp22)) :=
  have _h1432 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) := condition581
  have _h1433 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition389
  propLogic83 _ _ _ _ _ _ _ Shared03.fact962 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact618 : T0Space TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact :=
  propLogic4 _ _ fact574 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact619 : T0Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) :=
  propLogic79 _ _ _ Shared03.fact210 fact618 («conditional_rule.sum-t0» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)))
private theorem fact620 : T0Space (sp22) :=
  propLogic3 _ _ _ fact619 Shared03.fact432 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact621 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact398 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact622 : ¬(T2Space (sp0)) :=
  propLogic13 _ _ _ Shared03.fact438 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact623 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact442 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact624 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact424 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact625 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic13 _ _ _ Shared03.fact330 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact626 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact413 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact627 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact337 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact628 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact342 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact629 : ¬(CompactSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact356 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact630 : LocallyCompactSpace (sp0) :=
  propLogic20 _ _ _ Shared03.fact403 fact455 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact631 : ¬(PrespectralSpace (sp0)) :=
  propLogic6 _ _ _ fact456 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact632 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact349 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact633 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact408 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact634 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact443 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact635 : ¬(Finite (sp0)) :=
  propLogic13 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact636 : ¬(FirstCountableTopology (sp0)) :=
  propLogic13 _ _ _ Shared03.fact395 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact637 : ¬(SecondCountableTopology (sp0)) :=
  propLogic13 _ _ _ Shared03.fact418 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp46)))
private theorem fact638 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic23 _ _ _ Shared03.fact699 («conditional_rule.sum-kc-space» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact639 : ¬(T2Space (sp28)) :=
  propLogic23 _ _ _ Shared03.fact710 («conditional_rule.sum-t2» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact640 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic19 _ _ _ fact449 («conditional_rule.sum-well-filtered» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact641 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic19 _ _ _ fact450 («conditional_rule.sum-sober» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact642 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic19 _ _ _ fact451 («conditional_rule.sum-alexandrov» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact643 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic19 _ _ _ fact452 («conditional_rule.sum-scott» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact644 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic19 _ _ _ fact453 («conditional_rule.sum-b-space» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact645 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic19 _ _ _ fact454 («conditional_rule.sum-c-space» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact646 : ¬(CompactSpace (sp28)) :=
  propLogic23 _ _ _ Shared03.fact352 («conditional_rule.sum-compact» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact647 : LocallyCompactSpace (sp28) :=
  propLogic79 _ _ _ fact455 Shared03.fact362 («conditional_rule.sum-locally-compact» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact648 : ¬(PrespectralSpace (sp28)) :=
  propLogic19 _ _ _ fact456 («conditional_rule.sum-compact-open-basis» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact649 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic19 _ _ _ fact457 («conditional_rule.sum-coherent» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact650 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic23 _ _ _ Shared03.fact404 («conditional_rule.sum-noetherian» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact651 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic23 _ _ _ Shared03.fact698 («conditional_rule.sum-zero-dimensional» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact652 : ¬(Finite (sp28)) :=
  propLogic23 _ _ _ Shared03.fact694 («conditional_rule.sum-finite» (X := (sp46)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact653 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic13 _ _ _ Shared02.fact345 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact654 : ¬(T2Space (sp1)) :=
  propLogic13 _ _ _ Shared02.fact368 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact655 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic13 _ _ _ Shared02.fact370 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact656 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic13 _ _ _ Shared02.fact358 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact657 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic13 _ _ _ Shared02.fact307 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact658 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic13 _ _ _ Shared02.fact354 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact659 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic13 _ _ _ Shared02.fact309 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact660 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic13 _ _ _ Shared02.fact312 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact661 : LocallyCompactSpace (sp1) :=
  propLogic20 _ _ _ Shared02.fact348 fact455 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact662 : ¬(PrespectralSpace (sp1)) :=
  propLogic6 _ _ _ fact456 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact663 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic13 _ _ _ Shared02.fact317 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact664 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic13 _ _ _ Shared02.fact352 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact665 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic13 _ _ _ Shared02.fact371 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact666 : ¬(Finite (sp1)) :=
  propLogic13 _ _ _ Shared02.fact340 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact667 : ¬(FirstCountableTopology (sp1)) :=
  propLogic13 _ _ _ Shared02.fact342 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact668 : ¬(SecondCountableTopology (sp1)) :=
  propLogic13 _ _ _ Shared02.fact356 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp46)))
private theorem fact669 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact320 («conditional_rule.sum-t-d» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact670 : ¬(T1Space (sp6)) :=
  propLogic23 _ _ _ Shared03.fact322 («conditional_rule.sum-t1» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact671 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact312 («conditional_rule.sum-kc-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact672 : ¬(T2Space (sp6)) :=
  propLogic23 _ _ _ Shared03.fact323 («conditional_rule.sum-t2» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact673 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic19 _ _ _ Shared03.fact1712 («conditional_rule.sum-d-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact674 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic19 _ _ _ Shared03.fact1728 («conditional_rule.sum-well-filtered» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact675 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic19 _ _ _ Shared03.fact1723 («conditional_rule.sum-sober» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact676 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic23 _ _ _ Shared03.fact288 («conditional_rule.sum-alexandrov» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact677 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic79 _ _ _ Shared03.fact1720 Shared03.fact317 («conditional_rule.sum-scott» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact678 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact293 («conditional_rule.sum-b-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact679 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact295 («conditional_rule.sum-c-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact680 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact302 («conditional_rule.sum-core-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact681 : ¬(CompactSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact299 («conditional_rule.sum-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact682 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact313 («conditional_rule.sum-locally-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact683 : ¬(PrespectralSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact301 («conditional_rule.sum-compact-open-basis» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact684 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic19 _ _ _ Shared03.fact1710 («conditional_rule.sum-coherent» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact685 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact315 («conditional_rule.sum-noetherian» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact686 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic23 _ _ _ Shared03.fact325 («conditional_rule.sum-zero-dimensional» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact687 : ¬(Finite (sp6)) :=
  propLogic23 _ _ _ Shared03.fact310 («conditional_rule.sum-finite» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact688 : ¬(Countable (sp6)) :=
  propLogic23 _ _ _ Shared03.fact303 («conditional_rule.sum-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact689 : FirstCountableTopology (sp6) :=
  propLogic79 _ _ _ Shared03.fact1715 fact385 («conditional_rule.sum-first-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact690 : ¬(SecondCountableTopology (sp6)) :=
  propLogic19 _ _ _ Shared03.fact1721 («conditional_rule.sum-second-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact691 : BaireSpace (sp6) :=
  propLogic79 _ _ _ Shared03.fact1707 Shared03.fact294 («conditional_rule.sum-baire» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact692 : T0Space (sp6) :=
  propLogic79 _ _ _ Shared03.fact1726 Shared03.fact321 («conditional_rule.sum-t0» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact693 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic19 _ _ _ fact509 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact694 : ¬(T1Space (sp42)) :=
  propLogic23 _ _ _ Shared03.fact1184 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact695 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact1175 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact696 : ¬(T2Space (sp42)) :=
  propLogic23 _ _ _ Shared03.fact1186 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact697 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic19 _ _ _ fact513 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact698 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic19 _ _ _ fact514 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact699 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic19 _ _ _ fact515 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact700 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic19 _ _ _ fact516 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact701 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic79 _ _ _ fact517 Shared03.fact1610 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact702 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic19 _ _ _ fact518 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact703 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic19 _ _ _ fact519 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact704 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic19 _ _ _ fact520 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact705 : ¬(CompactSpace (sp42)) :=
  propLogic19 _ _ _ fact521 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact706 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic19 _ _ _ fact522 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact707 : ¬(PrespectralSpace (sp42)) :=
  propLogic19 _ _ _ fact523 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact708 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact870 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact709 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact1154 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact710 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic23 _ _ _ Shared03.fact1191 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact711 : ¬(Finite (sp42)) :=
  propLogic23 _ _ _ Shared02.fact1752 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact712 : ¬(Countable (sp42)) :=
  propLogic19 _ _ _ fact528 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact713 : FirstCountableTopology (sp42) :=
  propLogic79 _ _ _ fact529 Shared03.fact886 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact714 : SecondCountableTopology (sp42) :=
  propLogic79 _ _ _ fact530 Shared03.fact1157 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact715 : ¬(BaireSpace (sp42)) :=
  propLogic19 _ _ _ fact531 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact716 : T0Space (sp42) :=
  propLogic79 _ _ _ fact532 Shared03.fact927 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact717 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic23 _ _ _ Shared03.fact320 («conditional_rule.sum-t-d» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact718 : ¬(T1Space (sp4)) :=
  propLogic23 _ _ _ Shared03.fact322 («conditional_rule.sum-t1» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact719 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic23 _ _ _ Shared03.fact312 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact720 : ¬(T2Space (sp4)) :=
  propLogic23 _ _ _ Shared03.fact323 («conditional_rule.sum-t2» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact721 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic19 _ _ _ Shared01.fact1840 («conditional_rule.sum-d-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact722 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic19 _ _ _ Shared01.fact1856 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact723 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic19 _ _ _ Shared01.fact1851 («conditional_rule.sum-sober» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact724 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic23 _ _ _ Shared03.fact288 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact725 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic79 _ _ _ Shared01.fact1846 Shared03.fact317 («conditional_rule.sum-scott» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact726 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic23 _ _ _ Shared03.fact293 («conditional_rule.sum-b-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact727 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic23 _ _ _ Shared03.fact295 («conditional_rule.sum-c-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact728 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic23 _ _ _ Shared03.fact302 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact729 : ¬(CompactSpace (sp4)) :=
  propLogic23 _ _ _ Shared03.fact299 («conditional_rule.sum-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact730 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic23 _ _ _ Shared03.fact313 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact731 : ¬(PrespectralSpace (sp4)) :=
  propLogic23 _ _ _ Shared03.fact301 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact732 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic19 _ _ _ Shared01.fact1838 («conditional_rule.sum-coherent» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact733 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic23 _ _ _ Shared03.fact315 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact734 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic23 _ _ _ Shared03.fact325 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact735 : ¬(Finite (sp4)) :=
  propLogic23 _ _ _ Shared03.fact310 («conditional_rule.sum-finite» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact736 : ¬(Countable (sp4)) :=
  propLogic23 _ _ _ Shared03.fact303 («conditional_rule.sum-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact737 : FirstCountableTopology (sp4) :=
  propLogic79 _ _ _ Shared01.fact1843 fact385 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact738 : SecondCountableTopology (sp4) :=
  propLogic79 _ _ _ Shared01.fact1849 fact386 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact739 : BaireSpace (sp4) :=
  propLogic79 _ _ _ Shared01.fact1836 Shared03.fact294 («conditional_rule.sum-baire» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact740 : T0Space (sp4) :=
  propLogic79 _ _ _ Shared01.fact1854 Shared03.fact321 («conditional_rule.sum-t0» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp71)))
private theorem fact741 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic23 _ _ _ Shared03.fact320 («conditional_rule.sum-t-d» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact742 : ¬(T1Space (sp12)) :=
  propLogic23 _ _ _ Shared03.fact322 («conditional_rule.sum-t1» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact743 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic23 _ _ _ Shared03.fact312 («conditional_rule.sum-kc-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact744 : ¬(T2Space (sp12)) :=
  propLogic23 _ _ _ Shared03.fact323 («conditional_rule.sum-t2» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact745 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic19 _ _ _ Shared00.fact1869 («conditional_rule.sum-d-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact746 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic19 _ _ _ Shared00.fact1888 («conditional_rule.sum-well-filtered» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact747 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic19 _ _ _ Shared00.fact1882 («conditional_rule.sum-sober» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact748 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic23 _ _ _ Shared03.fact288 («conditional_rule.sum-alexandrov» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact749 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic79 _ _ _ Shared00.fact1878 Shared03.fact317 («conditional_rule.sum-scott» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact750 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic23 _ _ _ Shared03.fact293 («conditional_rule.sum-b-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact751 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic23 _ _ _ Shared03.fact295 («conditional_rule.sum-c-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact752 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic23 _ _ _ Shared03.fact302 («conditional_rule.sum-core-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact753 : ¬(CompactSpace (sp12)) :=
  propLogic23 _ _ _ Shared03.fact299 («conditional_rule.sum-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact754 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic23 _ _ _ Shared03.fact313 («conditional_rule.sum-locally-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact755 : ¬(PrespectralSpace (sp12)) :=
  propLogic23 _ _ _ Shared03.fact301 («conditional_rule.sum-compact-open-basis» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact756 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic79 _ _ _ Shared00.fact1867 Shared03.fact297 («conditional_rule.sum-coherent» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact757 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic23 _ _ _ Shared03.fact315 («conditional_rule.sum-noetherian» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact758 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic23 _ _ _ Shared03.fact325 («conditional_rule.sum-zero-dimensional» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact759 : ¬(Finite (sp12)) :=
  propLogic23 _ _ _ Shared03.fact310 («conditional_rule.sum-finite» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact760 : ¬(Countable (sp12)) :=
  propLogic23 _ _ _ Shared03.fact303 («conditional_rule.sum-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact761 : FirstCountableTopology (sp12) :=
  propLogic79 _ _ _ Shared00.fact1874 fact385 («conditional_rule.sum-first-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact762 : ¬(SecondCountableTopology (sp12)) :=
  propLogic19 _ _ _ Shared00.fact1880 («conditional_rule.sum-second-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact763 : BaireSpace (sp12) :=
  propLogic79 _ _ _ Shared00.fact1863 Shared03.fact294 («conditional_rule.sum-baire» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact764 : T0Space (sp12) :=
  propLogic79 _ _ _ Shared00.fact1886 Shared03.fact321 («conditional_rule.sum-t0» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact765 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact320 («conditional_rule.sum-t-d» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact766 : ¬(T1Space (sp10)) :=
  propLogic23 _ _ _ Shared03.fact322 («conditional_rule.sum-t1» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact767 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact312 («conditional_rule.sum-kc-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact768 : ¬(T2Space (sp10)) :=
  propLogic23 _ _ _ Shared03.fact323 («conditional_rule.sum-t2» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact769 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic19 _ _ _ Shared02.fact1837 («conditional_rule.sum-d-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact770 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic19 _ _ _ Shared02.fact1850 («conditional_rule.sum-well-filtered» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact771 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic19 _ _ _ Shared02.fact1846 («conditional_rule.sum-sober» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact772 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic23 _ _ _ Shared03.fact288 («conditional_rule.sum-alexandrov» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact773 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic79 _ _ _ Shared02.fact1842 Shared03.fact317 («conditional_rule.sum-scott» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact774 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact293 («conditional_rule.sum-b-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact775 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact295 («conditional_rule.sum-c-space» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact776 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact302 («conditional_rule.sum-core-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact777 : ¬(CompactSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact299 («conditional_rule.sum-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact778 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact313 («conditional_rule.sum-locally-compact» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact779 : ¬(PrespectralSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact301 («conditional_rule.sum-compact-open-basis» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact780 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic79 _ _ _ Shared02.fact1835 Shared03.fact297 («conditional_rule.sum-coherent» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact781 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact315 («conditional_rule.sum-noetherian» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact782 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic23 _ _ _ Shared03.fact325 («conditional_rule.sum-zero-dimensional» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact783 : ¬(Finite (sp10)) :=
  propLogic23 _ _ _ Shared03.fact310 («conditional_rule.sum-finite» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact784 : ¬(Countable (sp10)) :=
  propLogic23 _ _ _ Shared03.fact303 («conditional_rule.sum-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact785 : FirstCountableTopology (sp10) :=
  propLogic79 _ _ _ Shared02.fact1839 fact385 («conditional_rule.sum-first-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact786 : SecondCountableTopology (sp10) :=
  propLogic79 _ _ _ Shared02.fact1844 fact386 («conditional_rule.sum-second-countable» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact787 : BaireSpace (sp10) :=
  propLogic79 _ _ _ Shared02.fact1829 Shared03.fact294 («conditional_rule.sum-baire» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact788 : T0Space (sp10) :=
  propLogic79 _ _ _ Shared02.fact1848 Shared03.fact321 («conditional_rule.sum-t0» (X := (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp71)))
private theorem fact789 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic23 _ _ _ Shared02.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact790 : ¬(T1Space (sp9)) :=
  propLogic23 _ _ _ Shared00.fact865 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact791 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic23 _ _ _ Shared00.fact855 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact792 : ¬(T2Space (sp9)) :=
  propLogic23 _ _ _ Shared00.fact866 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact793 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic19 _ _ _ Shared03.fact880 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact794 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic19 _ _ _ Shared03.fact934 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact795 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic19 _ _ _ Shared03.fact924 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact796 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic23 _ _ _ Shared02.fact90 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact797 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic79 _ _ _ Shared03.fact912 Shared02.fact145 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact798 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic23 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact799 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic23 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact800 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic23 _ _ _ Shared02.fact115 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact801 : CompactSpace (sp9) :=
  propLogic79 _ _ _ Shared03.fact877 Shared02.fact108 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact802 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic23 _ _ _ Shared02.fact143 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact803 : ¬(PrespectralSpace (sp9)) :=
  propLogic23 _ _ _ Shared02.fact111 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact804 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic19 _ _ _ Shared03.fact876 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact805 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic23 _ _ _ Shared02.fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact806 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic23 _ _ _ Shared00.fact869 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact807 : ¬(Finite (sp9)) :=
  propLogic23 _ _ _ Shared02.fact127 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact808 : ¬(Countable (sp9)) :=
  propLogic23 _ _ _ Shared02.fact117 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact809 : FirstCountableTopology (sp9) :=
  propLogic79 _ _ _ Shared03.fact893 Shared02.fact130 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact810 : ¬(SecondCountableTopology (sp9)) :=
  propLogic19 _ _ _ Shared03.fact919 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact811 : ¬(BaireSpace (sp9)) :=
  propLogic23 _ _ _ Shared00.fact834 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact812 : T0Space (sp9) :=
  propLogic79 _ _ _ Shared03.fact932 Shared02.fact149 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) (Y := (sp73)))
private theorem fact813 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic23 _ _ _ Shared02.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact814 : ¬(T1Space (sp13)) :=
  propLogic23 _ _ _ Shared00.fact865 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact815 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic23 _ _ _ Shared00.fact855 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact816 : ¬(T2Space (sp13)) :=
  propLogic23 _ _ _ Shared00.fact866 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact817 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic19 _ _ _ Shared02.fact913 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact818 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic19 _ _ _ Shared02.fact945 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact819 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic19 _ _ _ Shared02.fact939 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact820 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic23 _ _ _ Shared02.fact90 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact821 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic79 _ _ _ Shared02.fact930 Shared02.fact145 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact822 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic23 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact823 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic23 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact824 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic23 _ _ _ Shared02.fact115 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact825 : CompactSpace (sp13) :=
  propLogic79 _ _ _ Shared02.fact910 Shared02.fact108 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact826 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic23 _ _ _ Shared02.fact143 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact827 : ¬(PrespectralSpace (sp13)) :=
  propLogic23 _ _ _ Shared02.fact111 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact828 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic19 _ _ _ Shared02.fact909 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact829 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic23 _ _ _ Shared02.fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact830 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic23 _ _ _ Shared00.fact869 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact831 : ¬(Finite (sp13)) :=
  propLogic23 _ _ _ Shared02.fact127 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact832 : ¬(Countable (sp13)) :=
  propLogic23 _ _ _ Shared02.fact117 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact833 : FirstCountableTopology (sp13) :=
  propLogic79 _ _ _ Shared02.fact921 Shared02.fact130 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact834 : SecondCountableTopology (sp13) :=
  propLogic79 _ _ _ Shared02.fact934 fact387 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact835 : ¬(BaireSpace (sp13)) :=
  propLogic23 _ _ _ Shared00.fact834 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact836 : T0Space (sp13) :=
  propLogic79 _ _ _ Shared02.fact943 Shared02.fact149 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact837 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic23 _ _ _ Shared02.fact139 («conditional_rule.sum-t-d» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact838 : ¬(T1Space (sp5)) :=
  propLogic23 _ _ _ Shared02.fact140 («conditional_rule.sum-t1» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact839 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic23 _ _ _ Shared02.fact142 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact840 : ¬(T2Space (sp5)) :=
  propLogic23 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact841 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic19 _ _ _ Shared02.fact1912 («conditional_rule.sum-d-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact842 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic19 _ _ _ Shared02.fact1918 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact843 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic19 _ _ _ Shared02.fact1916 («conditional_rule.sum-sober» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact844 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic23 _ _ _ Shared02.fact91 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact845 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact1914 Shared02.fact146 («conditional_rule.sum-scott» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact846 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic23 _ _ _ Shared02.fact100 («conditional_rule.sum-b-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact847 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic23 _ _ _ Shared02.fact103 («conditional_rule.sum-c-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact848 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic23 _ _ _ Shared02.fact116 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact849 : CompactSpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact1911 Shared02.fact109 («conditional_rule.sum-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact850 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic23 _ _ _ Shared02.fact144 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact851 : ¬(PrespectralSpace (sp5)) :=
  propLogic23 _ _ _ Shared02.fact112 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact852 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic19 _ _ _ Shared02.fact1910 («conditional_rule.sum-coherent» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact853 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic23 _ _ _ Shared02.fact134 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact854 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic23 _ _ _ Shared02.fact154 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact855 : ¬(Finite (sp5)) :=
  propLogic23 _ _ _ Shared02.fact128 («conditional_rule.sum-finite» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact856 : ¬(Countable (sp5)) :=
  propLogic23 _ _ _ Shared02.fact118 («conditional_rule.sum-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact857 : FirstCountableTopology (sp5) :=
  propLogic79 _ _ _ Shared02.fact1913 Shared02.fact131 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact858 : SecondCountableTopology (sp5) :=
  propLogic79 _ _ _ Shared02.fact1915 fact388 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact859 : BaireSpace (sp5) :=
  propLogic79 _ _ _ Shared02.fact1909 Shared02.fact101 («conditional_rule.sum-baire» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact860 : T0Space (sp5) :=
  propLogic79 _ _ _ Shared02.fact1917 Shared02.fact150 («conditional_rule.sum-t0» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp52)))
private theorem fact861 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic23 _ _ _ Shared02.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact862 : ¬(T1Space (sp8)) :=
  propLogic23 _ _ _ Shared00.fact865 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact863 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic23 _ _ _ Shared00.fact855 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact864 : ¬(T2Space (sp8)) :=
  propLogic23 _ _ _ Shared00.fact866 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact865 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic19 _ _ _ Shared01.fact756 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact866 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic19 _ _ _ Shared01.fact798 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact867 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic19 _ _ _ Shared01.fact789 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact868 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic23 _ _ _ Shared02.fact90 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact869 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic79 _ _ _ Shared01.fact776 Shared02.fact145 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact870 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic23 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact871 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic23 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact872 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic23 _ _ _ Shared02.fact115 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact873 : CompactSpace (sp8) :=
  propLogic79 _ _ _ Shared01.fact752 Shared02.fact108 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact874 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic23 _ _ _ Shared02.fact143 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact875 : ¬(PrespectralSpace (sp8)) :=
  propLogic23 _ _ _ Shared02.fact111 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact876 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic79 _ _ _ Shared01.fact751 Shared02.fact106 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact877 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic23 _ _ _ Shared02.fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact878 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic23 _ _ _ Shared00.fact869 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact879 : ¬(Finite (sp8)) :=
  propLogic23 _ _ _ Shared02.fact127 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact880 : ¬(Countable (sp8)) :=
  propLogic23 _ _ _ Shared02.fact117 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact881 : FirstCountableTopology (sp8) :=
  propLogic79 _ _ _ Shared01.fact766 Shared02.fact130 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact882 : ¬(SecondCountableTopology (sp8)) :=
  propLogic19 _ _ _ Shared01.fact783 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact883 : ¬(BaireSpace (sp8)) :=
  propLogic23 _ _ _ Shared00.fact834 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact884 : T0Space (sp8) :=
  propLogic79 _ _ _ Shared01.fact795 Shared02.fact149 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp73)))
private theorem fact885 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic23 _ _ _ Shared02.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact886 : ¬(T1Space (sp20)) :=
  propLogic23 _ _ _ Shared00.fact865 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact887 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic23 _ _ _ Shared00.fact855 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact888 : ¬(T2Space (sp20)) :=
  propLogic23 _ _ _ Shared00.fact866 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact889 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact801 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact890 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact808 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact891 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic19 _ _ _ Shared01.fact806 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact892 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic23 _ _ _ Shared02.fact90 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact893 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic79 _ _ _ Shared01.fact803 Shared02.fact145 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact894 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic23 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact895 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic23 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact896 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic23 _ _ _ Shared02.fact115 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact897 : CompactSpace (sp20) :=
  propLogic79 _ _ _ Shared01.fact800 Shared02.fact108 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact898 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic23 _ _ _ Shared02.fact143 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact899 : ¬(PrespectralSpace (sp20)) :=
  propLogic23 _ _ _ Shared02.fact111 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact900 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic79 _ _ _ Shared01.fact799 Shared02.fact106 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact901 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic23 _ _ _ Shared02.fact133 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact902 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic23 _ _ _ Shared00.fact869 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact903 : ¬(Finite (sp20)) :=
  propLogic23 _ _ _ Shared02.fact127 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact904 : ¬(Countable (sp20)) :=
  propLogic23 _ _ _ Shared02.fact117 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact905 : FirstCountableTopology (sp20) :=
  propLogic79 _ _ _ Shared01.fact802 Shared02.fact130 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact906 : SecondCountableTopology (sp20) :=
  propLogic79 _ _ _ Shared01.fact805 fact387 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact907 : ¬(BaireSpace (sp20)) :=
  propLogic23 _ _ _ Shared00.fact834 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact908 : T0Space (sp20) :=
  propLogic79 _ _ _ Shared01.fact807 Shared02.fact149 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp73)))
private theorem fact909 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic23 _ _ _ Shared02.fact139 («conditional_rule.sum-t-d» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact910 : ¬(T1Space (sp11)) :=
  propLogic23 _ _ _ Shared02.fact140 («conditional_rule.sum-t1» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact911 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic23 _ _ _ Shared02.fact142 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact912 : ¬(T2Space (sp11)) :=
  propLogic23 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact913 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic19 _ _ _ Shared03.fact1800 («conditional_rule.sum-d-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact914 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic19 _ _ _ Shared03.fact1812 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact915 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic19 _ _ _ Shared03.fact1808 («conditional_rule.sum-sober» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact916 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic23 _ _ _ Shared02.fact91 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact917 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic79 _ _ _ Shared03.fact1804 Shared02.fact146 («conditional_rule.sum-scott» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact918 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic23 _ _ _ Shared02.fact100 («conditional_rule.sum-b-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact919 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic23 _ _ _ Shared02.fact103 («conditional_rule.sum-c-space» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact920 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic23 _ _ _ Shared02.fact116 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact921 : CompactSpace (sp11) :=
  propLogic79 _ _ _ Shared03.fact1798 Shared02.fact109 («conditional_rule.sum-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact922 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic23 _ _ _ Shared02.fact144 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact923 : ¬(PrespectralSpace (sp11)) :=
  propLogic23 _ _ _ Shared02.fact112 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact924 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic79 _ _ _ Shared03.fact1793 Shared02.fact107 («conditional_rule.sum-coherent» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact925 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic23 _ _ _ Shared02.fact134 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact926 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic23 _ _ _ Shared02.fact154 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact927 : ¬(Finite (sp11)) :=
  propLogic23 _ _ _ Shared02.fact128 («conditional_rule.sum-finite» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact928 : ¬(Countable (sp11)) :=
  propLogic23 _ _ _ Shared02.fact118 («conditional_rule.sum-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact929 : FirstCountableTopology (sp11) :=
  propLogic79 _ _ _ Shared03.fact1802 Shared02.fact131 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact930 : SecondCountableTopology (sp11) :=
  propLogic79 _ _ _ Shared03.fact1806 fact388 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact931 : BaireSpace (sp11) :=
  propLogic79 _ _ _ Shared03.fact1790 Shared02.fact101 («conditional_rule.sum-baire» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact932 : T0Space (sp11) :=
  propLogic79 _ _ _ Shared03.fact1810 Shared02.fact150 («conditional_rule.sum-t0» (X := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp52)))
private theorem fact933 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic26 _ _ _ Shared03.fact506 («conditional_rule.sum-t-d» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact934 : ¬(T1Space (sp2)) :=
  propLogic26 _ _ _ Shared00.fact1852 («conditional_rule.sum-t1» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact935 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic31 _ _ _ fact582 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact936 : ¬(T2Space (sp2)) :=
  propLogic31 _ _ _ fact583 («conditional_rule.sum-t2» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact937 : TopologyByExample.DSpace (sp2) :=
  propLogic34 _ _ _ Shared03.fact481 fact586 («conditional_rule.sum-d-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact938 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic31 _ _ _ fact587 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact939 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic31 _ _ _ fact588 («conditional_rule.sum-sober» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact940 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic31 _ _ _ fact589 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact941 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic31 _ _ _ fact590 («conditional_rule.sum-scott» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact942 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic31 _ _ _ fact591 («conditional_rule.sum-b-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact943 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic31 _ _ _ fact592 («conditional_rule.sum-c-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact944 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic34 _ _ _ Shared03.fact469 fact595 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact945 : ¬(CompactSpace (sp2)) :=
  propLogic31 _ _ _ fact597 («conditional_rule.sum-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact946 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic31 _ _ _ fact600 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact947 : ¬(PrespectralSpace (sp2)) :=
  propLogic31 _ _ _ fact602 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact948 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic31 _ _ _ fact604 («conditional_rule.sum-coherent» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact949 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic31 _ _ _ fact606 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact950 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic31 _ _ _ fact607 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact951 : ¬(Finite (sp2)) :=
  propLogic31 _ _ _ fact608 («conditional_rule.sum-finite» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact952 : ¬(Countable (sp2)) :=
  propLogic31 _ _ _ fact610 («conditional_rule.sum-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact953 : ¬(FirstCountableTopology (sp2)) :=
  propLogic31 _ _ _ fact613 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact954 : ¬(SecondCountableTopology (sp2)) :=
  propLogic31 _ _ _ fact616 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact955 : ¬(BaireSpace (sp2)) :=
  propLogic31 _ _ _ fact617 («conditional_rule.sum-baire» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact956 : T0Space (sp2) :=
  propLogic34 _ _ _ Shared03.fact509 fact620 («conditional_rule.sum-t0» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact957 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic19 _ _ _ fact558 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact958 : ¬(T1Space (sp39)) :=
  propLogic23 _ _ _ Shared03.fact1184 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact959 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic23 _ _ _ Shared03.fact1175 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact960 : ¬(T2Space (sp39)) :=
  propLogic23 _ _ _ Shared03.fact1186 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact961 : TopologyByExample.DSpace (sp39) :=
  propLogic79 _ _ _ Shared03.fact1568 Shared03.fact904 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact962 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic79 _ _ _ Shared03.fact1573 Shared03.fact1165 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact963 : TopologyByExample.SoberSpace (sp39) :=
  propLogic79 _ _ _ fact562 Shared03.fact1159 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact964 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic19 _ _ _ fact563 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact965 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic79 _ _ _ Shared03.fact1569 Shared03.fact1610 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact966 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic19 _ _ _ fact564 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact967 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic19 _ _ _ fact565 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact968 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic19 _ _ _ fact566 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact969 : ¬(CompactSpace (sp39)) :=
  propLogic19 _ _ _ Shared03.fact1565 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact970 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic19 _ _ _ fact567 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact971 : ¬(PrespectralSpace (sp39)) :=
  propLogic19 _ _ _ fact568 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact972 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic23 _ _ _ Shared03.fact870 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact973 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic23 _ _ _ Shared03.fact1154 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact974 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic23 _ _ _ Shared03.fact1191 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact975 : ¬(Finite (sp39)) :=
  propLogic23 _ _ _ Shared02.fact1752 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact976 : ¬(Countable (sp39)) :=
  propLogic19 _ _ _ Shared03.fact1567 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact977 : ¬(FirstCountableTopology (sp39)) :=
  propLogic19 _ _ _ fact572 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact978 : ¬(SecondCountableTopology (sp39)) :=
  propLogic19 _ _ _ fact573 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact979 : ¬(BaireSpace (sp39)) :=
  propLogic19 _ _ _ Shared03.fact1563 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact980 : T0Space (sp39) :=
  propLogic79 _ _ _ Shared03.fact1570 Shared03.fact927 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact981 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic19 _ _ _ fact533 («conditional_rule.sum-t-d» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact982 : ¬(T1Space (sp26)) :=
  propLogic23 _ _ _ Shared02.fact668 («conditional_rule.sum-t1» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact983 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic23 _ _ _ Shared02.fact648 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact984 : ¬(T2Space (sp26)) :=
  propLogic23 _ _ _ Shared02.fact670 («conditional_rule.sum-t2» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact985 : TopologyByExample.DSpace (sp26) :=
  propLogic79 _ _ _ fact537 Shared02.fact636 («conditional_rule.sum-d-space» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact986 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic79 _ _ _ fact538 Shared02.fact674 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact987 : TopologyByExample.SoberSpace (sp26) :=
  propLogic79 _ _ _ fact539 Shared02.fact661 («conditional_rule.sum-sober» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact988 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic19 _ _ _ fact540 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact989 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic79 _ _ _ fact542 Shared02.fact653 («conditional_rule.sum-scott» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact990 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic19 _ _ _ fact543 («conditional_rule.sum-b-space» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact991 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic19 _ _ _ fact544 («conditional_rule.sum-c-space» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact992 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic19 _ _ _ fact545 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact993 : ¬(CompactSpace (sp26)) :=
  propLogic19 _ _ _ fact546 («conditional_rule.sum-compact» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact994 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic19 _ _ _ fact547 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact995 : ¬(PrespectralSpace (sp26)) :=
  propLogic19 _ _ _ fact548 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact996 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic19 _ _ _ fact549 («conditional_rule.sum-coherent» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact997 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic23 _ _ _ Shared02.fact637 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact998 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic23 _ _ _ Shared02.fact681 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact999 : ¬(Finite (sp26)) :=
  propLogic23 _ _ _ Shared02.fact638 («conditional_rule.sum-finite» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1000 : ¬(Countable (sp26)) :=
  propLogic23 _ _ _ Shared02.fact635 («conditional_rule.sum-countable» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1001 : FirstCountableTopology (sp26) :=
  propLogic79 _ _ _ fact554 Shared02.fact643 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1002 : ¬(SecondCountableTopology (sp26)) :=
  propLogic23 _ _ _ Shared02.fact655 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1003 : ¬(BaireSpace (sp26)) :=
  propLogic19 _ _ _ fact556 («conditional_rule.sum-baire» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1004 : T0Space (sp26) :=
  propLogic79 _ _ _ fact557 Shared02.fact667 («conditional_rule.sum-t0» (X := (sp61)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1005 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact320 («conditional_rule.sum-t-d» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1006 : ¬(T1Space (sp34)) :=
  propLogic13 _ _ _ Shared03.fact322 («conditional_rule.sum-t1» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1007 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact312 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1008 : ¬(T2Space (sp34)) :=
  propLogic13 _ _ _ Shared03.fact323 («conditional_rule.sum-t2» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1009 : TopologyByExample.DSpace (sp34) :=
  propLogic20 _ _ _ Shared03.fact308 Shared03.fact908 («conditional_rule.sum-d-space» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1010 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic20 _ _ _ Shared03.fact324 Shared02.fact1308 («conditional_rule.sum-well-filtered» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1011 : TopologyByExample.SoberSpace (sp34) :=
  propLogic20 _ _ _ Shared03.fact318 Shared02.fact1299 («conditional_rule.sum-sober» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1012 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic13 _ _ _ Shared03.fact288 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1013 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic20 _ _ _ Shared03.fact317 Shared03.fact909 («conditional_rule.sum-scott» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1014 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact293 («conditional_rule.sum-b-space» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1015 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact295 («conditional_rule.sum-c-space» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1016 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact302 («conditional_rule.sum-core-compact» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1017 : ¬(CompactSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact299 («conditional_rule.sum-compact» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1018 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact313 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1019 : ¬(PrespectralSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact301 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1020 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic6 _ _ _ Shared03.fact873 («conditional_rule.sum-coherent» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1021 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact315 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1022 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact325 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1023 : ¬(Finite (sp34)) :=
  propLogic13 _ _ _ Shared03.fact310 («conditional_rule.sum-finite» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1024 : ¬(Countable (sp34)) :=
  propLogic13 _ _ _ Shared03.fact303 («conditional_rule.sum-countable» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1025 : FirstCountableTopology (sp34) :=
  propLogic20 _ _ _ fact385 Shared03.fact890 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1026 : ¬(SecondCountableTopology (sp34)) :=
  propLogic6 _ _ _ Shared03.fact916 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1027 : BaireSpace (sp34) :=
  propLogic20 _ _ _ Shared03.fact294 Shared03.fact1443 («conditional_rule.sum-baire» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1028 : T0Space (sp34) :=
  propLogic20 _ _ _ Shared03.fact321 Shared03.fact929 («conditional_rule.sum-t0» (X := (sp71)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1029 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic19 _ _ _ Shared03.fact320 («conditional_rule.sum-t-d» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1030 : ¬(T1Space (sp50)) :=
  propLogic19 _ _ _ Shared03.fact322 («conditional_rule.sum-t1» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1031 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic19 _ _ _ Shared03.fact312 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1032 : ¬(T2Space (sp50)) :=
  propLogic19 _ _ _ Shared03.fact323 («conditional_rule.sum-t2» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1033 : TopologyByExample.DSpace (sp50) :=
  propLogic79 _ _ _ Shared03.fact308 Shared03.fact904 («conditional_rule.sum-d-space» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1034 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic79 _ _ _ Shared03.fact324 Shared03.fact1165 («conditional_rule.sum-well-filtered» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1035 : TopologyByExample.SoberSpace (sp50) :=
  propLogic79 _ _ _ Shared03.fact318 Shared03.fact1159 («conditional_rule.sum-sober» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1036 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic19 _ _ _ Shared03.fact288 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1037 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic79 _ _ _ Shared03.fact317 Shared03.fact1610 («conditional_rule.sum-scott» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1038 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic19 _ _ _ Shared03.fact293 («conditional_rule.sum-b-space» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1039 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic19 _ _ _ Shared03.fact295 («conditional_rule.sum-c-space» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1040 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic19 _ _ _ Shared03.fact302 («conditional_rule.sum-core-compact» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1041 : ¬(CompactSpace (sp50)) :=
  propLogic19 _ _ _ Shared03.fact299 («conditional_rule.sum-compact» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1042 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic19 _ _ _ Shared03.fact313 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1043 : ¬(PrespectralSpace (sp50)) :=
  propLogic19 _ _ _ Shared03.fact301 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1044 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic23 _ _ _ Shared03.fact870 («conditional_rule.sum-coherent» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1045 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic19 _ _ _ Shared03.fact315 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1046 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic19 _ _ _ Shared03.fact325 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1047 : ¬(Finite (sp50)) :=
  propLogic19 _ _ _ Shared03.fact310 («conditional_rule.sum-finite» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1048 : ¬(Countable (sp50)) :=
  propLogic19 _ _ _ Shared03.fact303 («conditional_rule.sum-countable» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1049 : FirstCountableTopology (sp50) :=
  propLogic79 _ _ _ fact385 Shared03.fact886 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1050 : SecondCountableTopology (sp50) :=
  propLogic79 _ _ _ fact386 Shared03.fact1157 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1051 : BaireSpace (sp50) :=
  propLogic79 _ _ _ Shared03.fact294 Shared03.fact1136 («conditional_rule.sum-baire» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1052 : T0Space (sp50) :=
  propLogic79 _ _ _ Shared03.fact321 Shared03.fact927 («conditional_rule.sum-t0» (X := (sp71)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1053 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic19 _ _ _ Shared03.fact320 («conditional_rule.sum-t-d» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1054 : ¬(T1Space (sp41)) :=
  propLogic19 _ _ _ Shared03.fact322 («conditional_rule.sum-t1» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1055 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic19 _ _ _ Shared03.fact312 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1056 : ¬(T2Space (sp41)) :=
  propLogic19 _ _ _ Shared03.fact323 («conditional_rule.sum-t2» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1057 : TopologyByExample.SoberSpace (sp41) :=
  propLogic79 _ _ _ Shared03.fact318 Shared03.fact1571 («conditional_rule.sum-sober» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1058 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic19 _ _ _ Shared03.fact288 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1059 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic19 _ _ _ Shared03.fact293 («conditional_rule.sum-b-space» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1060 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic19 _ _ _ Shared03.fact295 («conditional_rule.sum-c-space» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1061 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic19 _ _ _ Shared03.fact302 («conditional_rule.sum-core-compact» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1062 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic19 _ _ _ Shared03.fact313 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1063 : ¬(PrespectralSpace (sp41)) :=
  propLogic19 _ _ _ Shared03.fact301 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1064 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic19 _ _ _ Shared03.fact315 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1065 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic19 _ _ _ Shared03.fact325 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1066 : ¬(Finite (sp41)) :=
  propLogic19 _ _ _ Shared03.fact310 («conditional_rule.sum-finite» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1067 : ¬(FirstCountableTopology (sp41)) :=
  propLogic23 _ _ _ Shared03.fact1488 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1068 : ¬(SecondCountableTopology (sp41)) :=
  propLogic23 _ _ _ Shared02.fact743 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1069 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact320 («conditional_rule.sum-t-d» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1070 : ¬(T1Space (sp31)) :=
  propLogic19 _ _ _ Shared03.fact322 («conditional_rule.sum-t1» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1071 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact312 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1072 : ¬(T2Space (sp31)) :=
  propLogic19 _ _ _ Shared03.fact323 («conditional_rule.sum-t2» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1073 : TopologyByExample.DSpace (sp31) :=
  propLogic79 _ _ _ Shared03.fact308 Shared02.fact636 («conditional_rule.sum-d-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1074 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic79 _ _ _ Shared03.fact324 Shared02.fact674 («conditional_rule.sum-well-filtered» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1075 : TopologyByExample.SoberSpace (sp31) :=
  propLogic79 _ _ _ Shared03.fact318 Shared02.fact661 («conditional_rule.sum-sober» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1076 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic19 _ _ _ Shared03.fact288 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1077 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic79 _ _ _ Shared03.fact317 Shared02.fact653 («conditional_rule.sum-scott» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1078 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact293 («conditional_rule.sum-b-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1079 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact295 («conditional_rule.sum-c-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1080 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact302 («conditional_rule.sum-core-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1081 : ¬(CompactSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact299 («conditional_rule.sum-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1082 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact313 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1083 : ¬(PrespectralSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact301 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1084 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic79 _ _ _ Shared03.fact297 Shared02.fact621 («conditional_rule.sum-coherent» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1085 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact315 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1086 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact325 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1087 : ¬(Finite (sp31)) :=
  propLogic19 _ _ _ Shared03.fact310 («conditional_rule.sum-finite» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1088 : ¬(Countable (sp31)) :=
  propLogic19 _ _ _ Shared03.fact303 («conditional_rule.sum-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1089 : FirstCountableTopology (sp31) :=
  propLogic79 _ _ _ fact385 Shared02.fact643 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1090 : ¬(SecondCountableTopology (sp31)) :=
  propLogic23 _ _ _ Shared02.fact655 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1091 : BaireSpace (sp31) :=
  propLogic79 _ _ _ Shared03.fact294 Shared02.fact617 («conditional_rule.sum-baire» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1092 : T0Space (sp31) :=
  propLogic79 _ _ _ Shared03.fact321 Shared02.fact667 («conditional_rule.sum-t0» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1093 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic13 _ _ _ Shared02.fact138 («conditional_rule.sum-t-d» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1094 : ¬(T1Space (sp19)) :=
  propLogic13 _ _ _ Shared00.fact865 («conditional_rule.sum-t1» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1095 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic13 _ _ _ Shared00.fact855 («conditional_rule.sum-kc-space» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1096 : ¬(T2Space (sp19)) :=
  propLogic13 _ _ _ Shared00.fact866 («conditional_rule.sum-t2» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1097 : TopologyByExample.DSpace (sp19) :=
  propLogic20 _ _ _ Shared02.fact123 Shared00.fact1249 («conditional_rule.sum-d-space» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1098 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic20 _ _ _ Shared02.fact152 Shared00.fact1277 («conditional_rule.sum-well-filtered» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1099 : TopologyByExample.SoberSpace (sp19) :=
  propLogic20 _ _ _ Shared02.fact147 Shared00.fact1268 («conditional_rule.sum-sober» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1100 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic13 _ _ _ Shared02.fact90 («conditional_rule.sum-alexandrov» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1101 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic20 _ _ _ Shared02.fact145 Shared00.fact1256 («conditional_rule.sum-scott» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1102 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic13 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1103 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic13 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1104 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic13 _ _ _ Shared02.fact115 («conditional_rule.sum-core-compact» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1105 : CompactSpace (sp19) :=
  propLogic20 _ _ _ Shared02.fact108 Shared00.fact1247 («conditional_rule.sum-compact» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1106 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic13 _ _ _ Shared02.fact143 («conditional_rule.sum-locally-compact» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1107 : ¬(PrespectralSpace (sp19)) :=
  propLogic13 _ _ _ Shared02.fact111 («conditional_rule.sum-compact-open-basis» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1108 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic6 _ _ _ Shared00.fact1243 («conditional_rule.sum-coherent» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1109 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic13 _ _ _ Shared02.fact133 («conditional_rule.sum-noetherian» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1110 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic13 _ _ _ Shared00.fact869 («conditional_rule.sum-zero-dimensional» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1111 : ¬(Finite (sp19)) :=
  propLogic13 _ _ _ Shared02.fact127 («conditional_rule.sum-finite» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1112 : ¬(Countable (sp19)) :=
  propLogic13 _ _ _ Shared02.fact117 («conditional_rule.sum-countable» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1113 : FirstCountableTopology (sp19) :=
  propLogic20 _ _ _ Shared02.fact130 Shared00.fact1255 («conditional_rule.sum-first-countable» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1114 : ¬(SecondCountableTopology (sp19)) :=
  propLogic6 _ _ _ Shared00.fact1260 («conditional_rule.sum-second-countable» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1115 : ¬(BaireSpace (sp19)) :=
  propLogic13 _ _ _ Shared00.fact834 («conditional_rule.sum-baire» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1116 : T0Space (sp19) :=
  propLogic20 _ _ _ Shared02.fact149 Shared00.fact1272 («conditional_rule.sum-t0» (X := (sp73)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1117 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic13 _ _ _ Shared02.fact139 («conditional_rule.sum-t-d» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1118 : ¬(T1Space (sp14)) :=
  propLogic13 _ _ _ Shared02.fact140 («conditional_rule.sum-t1» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1119 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic13 _ _ _ Shared02.fact142 («conditional_rule.sum-kc-space» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1120 : ¬(T2Space (sp14)) :=
  propLogic13 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1121 : TopologyByExample.DSpace (sp14) :=
  propLogic20 _ _ _ Shared02.fact124 Shared00.fact1249 («conditional_rule.sum-d-space» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1122 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic20 _ _ _ Shared02.fact153 Shared00.fact1277 («conditional_rule.sum-well-filtered» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1123 : TopologyByExample.SoberSpace (sp14) :=
  propLogic20 _ _ _ Shared02.fact148 Shared00.fact1268 («conditional_rule.sum-sober» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1124 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic13 _ _ _ Shared02.fact91 («conditional_rule.sum-alexandrov» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1125 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic20 _ _ _ Shared02.fact146 Shared00.fact1256 («conditional_rule.sum-scott» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1126 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic13 _ _ _ Shared02.fact100 («conditional_rule.sum-b-space» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1127 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic13 _ _ _ Shared02.fact103 («conditional_rule.sum-c-space» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1128 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic13 _ _ _ Shared02.fact116 («conditional_rule.sum-core-compact» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1129 : CompactSpace (sp14) :=
  propLogic20 _ _ _ Shared02.fact109 Shared00.fact1247 («conditional_rule.sum-compact» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1130 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic13 _ _ _ Shared02.fact144 («conditional_rule.sum-locally-compact» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1131 : ¬(PrespectralSpace (sp14)) :=
  propLogic13 _ _ _ Shared02.fact112 («conditional_rule.sum-compact-open-basis» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1132 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic6 _ _ _ Shared00.fact1243 («conditional_rule.sum-coherent» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1133 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic13 _ _ _ Shared02.fact134 («conditional_rule.sum-noetherian» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1134 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic13 _ _ _ Shared02.fact154 («conditional_rule.sum-zero-dimensional» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1135 : ¬(Finite (sp14)) :=
  propLogic13 _ _ _ Shared02.fact128 («conditional_rule.sum-finite» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1136 : ¬(Countable (sp14)) :=
  propLogic13 _ _ _ Shared02.fact118 («conditional_rule.sum-countable» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1137 : FirstCountableTopology (sp14) :=
  propLogic20 _ _ _ Shared02.fact131 Shared00.fact1255 («conditional_rule.sum-first-countable» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1138 : ¬(SecondCountableTopology (sp14)) :=
  propLogic6 _ _ _ Shared00.fact1260 («conditional_rule.sum-second-countable» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1139 : BaireSpace (sp14) :=
  propLogic20 _ _ _ Shared02.fact101 Shared00.fact1233 («conditional_rule.sum-baire» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1140 : T0Space (sp14) :=
  propLogic20 _ _ _ Shared02.fact150 Shared00.fact1272 («conditional_rule.sum-t0» (X := (sp52)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1141 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact138 («conditional_rule.sum-t-d» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1142 : ¬(T1Space (sp51)) :=
  propLogic19 _ _ _ Shared00.fact865 («conditional_rule.sum-t1» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1143 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic19 _ _ _ Shared00.fact855 («conditional_rule.sum-kc-space» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1144 : ¬(T2Space (sp51)) :=
  propLogic19 _ _ _ Shared00.fact866 («conditional_rule.sum-t2» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1145 : TopologyByExample.DSpace (sp51) :=
  propLogic79 _ _ _ Shared02.fact123 Shared03.fact904 («conditional_rule.sum-d-space» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1146 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic79 _ _ _ Shared02.fact152 Shared03.fact1165 («conditional_rule.sum-well-filtered» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1147 : TopologyByExample.SoberSpace (sp51) :=
  propLogic79 _ _ _ Shared02.fact147 Shared03.fact1159 («conditional_rule.sum-sober» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1148 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic19 _ _ _ Shared02.fact90 («conditional_rule.sum-alexandrov» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1149 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic79 _ _ _ Shared02.fact145 Shared03.fact1610 («conditional_rule.sum-scott» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1150 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1151 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1152 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact115 («conditional_rule.sum-core-compact» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1153 : CompactSpace (sp51) :=
  propLogic79 _ _ _ Shared02.fact108 Shared03.fact1140 («conditional_rule.sum-compact» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1154 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact143 («conditional_rule.sum-locally-compact» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1155 : ¬(PrespectralSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact111 («conditional_rule.sum-compact-open-basis» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1156 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic23 _ _ _ Shared03.fact870 («conditional_rule.sum-coherent» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1157 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact133 («conditional_rule.sum-noetherian» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1158 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic19 _ _ _ Shared00.fact869 («conditional_rule.sum-zero-dimensional» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1159 : ¬(Finite (sp51)) :=
  propLogic19 _ _ _ Shared02.fact127 («conditional_rule.sum-finite» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1160 : ¬(Countable (sp51)) :=
  propLogic19 _ _ _ Shared02.fact117 («conditional_rule.sum-countable» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1161 : FirstCountableTopology (sp51) :=
  propLogic79 _ _ _ Shared02.fact130 Shared03.fact886 («conditional_rule.sum-first-countable» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1162 : SecondCountableTopology (sp51) :=
  propLogic79 _ _ _ fact387 Shared03.fact1157 («conditional_rule.sum-second-countable» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1163 : ¬(BaireSpace (sp51)) :=
  propLogic19 _ _ _ Shared00.fact834 («conditional_rule.sum-baire» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1164 : T0Space (sp51) :=
  propLogic79 _ _ _ Shared02.fact149 Shared03.fact927 («conditional_rule.sum-t0» (X := (sp73)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1165 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic19 _ _ _ Shared02.fact139 («conditional_rule.sum-t-d» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1166 : ¬(T1Space (sp30)) :=
  propLogic19 _ _ _ Shared02.fact140 («conditional_rule.sum-t1» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1167 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic19 _ _ _ Shared02.fact142 («conditional_rule.sum-kc-space» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1168 : ¬(T2Space (sp30)) :=
  propLogic19 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1169 : TopologyByExample.DSpace (sp30) :=
  propLogic79 _ _ _ Shared02.fact124 Shared03.fact904 («conditional_rule.sum-d-space» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1170 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic79 _ _ _ Shared02.fact153 Shared03.fact1165 («conditional_rule.sum-well-filtered» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1171 : TopologyByExample.SoberSpace (sp30) :=
  propLogic79 _ _ _ Shared02.fact148 Shared03.fact1159 («conditional_rule.sum-sober» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1172 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic19 _ _ _ Shared02.fact91 («conditional_rule.sum-alexandrov» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1173 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic79 _ _ _ Shared02.fact146 Shared03.fact1610 («conditional_rule.sum-scott» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1174 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic19 _ _ _ Shared02.fact100 («conditional_rule.sum-b-space» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1175 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic19 _ _ _ Shared02.fact103 («conditional_rule.sum-c-space» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1176 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic19 _ _ _ Shared02.fact116 («conditional_rule.sum-core-compact» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1177 : CompactSpace (sp30) :=
  propLogic79 _ _ _ Shared02.fact109 Shared03.fact1140 («conditional_rule.sum-compact» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1178 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic19 _ _ _ Shared02.fact144 («conditional_rule.sum-locally-compact» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1179 : ¬(PrespectralSpace (sp30)) :=
  propLogic19 _ _ _ Shared02.fact112 («conditional_rule.sum-compact-open-basis» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1180 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic23 _ _ _ Shared03.fact870 («conditional_rule.sum-coherent» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1181 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic19 _ _ _ Shared02.fact134 («conditional_rule.sum-noetherian» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1182 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic19 _ _ _ Shared02.fact154 («conditional_rule.sum-zero-dimensional» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1183 : ¬(Finite (sp30)) :=
  propLogic19 _ _ _ Shared02.fact128 («conditional_rule.sum-finite» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1184 : ¬(Countable (sp30)) :=
  propLogic19 _ _ _ Shared02.fact118 («conditional_rule.sum-countable» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1185 : FirstCountableTopology (sp30) :=
  propLogic79 _ _ _ Shared02.fact131 Shared03.fact886 («conditional_rule.sum-first-countable» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1186 : SecondCountableTopology (sp30) :=
  propLogic79 _ _ _ fact388 Shared03.fact1157 («conditional_rule.sum-second-countable» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1187 : BaireSpace (sp30) :=
  propLogic79 _ _ _ Shared02.fact101 Shared03.fact1136 («conditional_rule.sum-baire» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1188 : T0Space (sp30) :=
  propLogic79 _ _ _ Shared02.fact150 Shared03.fact927 («conditional_rule.sum-t0» (X := (sp52)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1189 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic6 _ _ _ Shared03.fact1512 («conditional_rule.sum-t-d» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1190 : ¬(T1Space (sp43)) :=
  propLogic6 _ _ _ Shared02.fact745 («conditional_rule.sum-t1» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1191 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic6 _ _ _ Shared02.fact741 («conditional_rule.sum-kc-space» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1192 : ¬(T2Space (sp43)) :=
  propLogic6 _ _ _ Shared02.fact746 («conditional_rule.sum-t2» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1193 : TopologyByExample.SoberSpace (sp43) :=
  propLogic20 _ _ _ Shared02.fact147 Shared03.fact1571 («conditional_rule.sum-sober» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1194 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic6 _ _ _ Shared03.fact1489 («conditional_rule.sum-alexandrov» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1195 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic13 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1196 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic13 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1197 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic13 _ _ _ Shared02.fact115 («conditional_rule.sum-core-compact» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1198 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic13 _ _ _ Shared02.fact143 («conditional_rule.sum-locally-compact» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1199 : ¬(PrespectralSpace (sp43)) :=
  propLogic13 _ _ _ Shared02.fact111 («conditional_rule.sum-compact-open-basis» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1200 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic13 _ _ _ Shared02.fact133 («conditional_rule.sum-noetherian» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1201 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic6 _ _ _ Shared02.fact747 («conditional_rule.sum-zero-dimensional» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1202 : ¬(Finite (sp43)) :=
  propLogic6 _ _ _ Shared02.fact740 («conditional_rule.sum-finite» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1203 : ¬(FirstCountableTopology (sp43)) :=
  propLogic6 _ _ _ Shared03.fact1488 («conditional_rule.sum-first-countable» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1204 : ¬(SecondCountableTopology (sp43)) :=
  propLogic6 _ _ _ Shared02.fact743 («conditional_rule.sum-second-countable» (X := (sp73)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1205 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic19 _ _ _ Shared02.fact138 («conditional_rule.sum-t-d» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1206 : ¬(T1Space (sp32)) :=
  propLogic23 _ _ _ Shared02.fact668 («conditional_rule.sum-t1» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1207 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic23 _ _ _ Shared02.fact648 («conditional_rule.sum-kc-space» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1208 : ¬(T2Space (sp32)) :=
  propLogic23 _ _ _ Shared02.fact670 («conditional_rule.sum-t2» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1209 : TopologyByExample.DSpace (sp32) :=
  propLogic79 _ _ _ Shared02.fact123 Shared02.fact636 («conditional_rule.sum-d-space» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1210 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic79 _ _ _ Shared02.fact152 Shared02.fact674 («conditional_rule.sum-well-filtered» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1211 : TopologyByExample.SoberSpace (sp32) :=
  propLogic79 _ _ _ Shared02.fact147 Shared02.fact661 («conditional_rule.sum-sober» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1212 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic19 _ _ _ Shared02.fact90 («conditional_rule.sum-alexandrov» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1213 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic79 _ _ _ Shared02.fact145 Shared02.fact653 («conditional_rule.sum-scott» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1214 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic19 _ _ _ Shared02.fact99 («conditional_rule.sum-b-space» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1215 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic19 _ _ _ Shared02.fact102 («conditional_rule.sum-c-space» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1216 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic19 _ _ _ Shared02.fact115 («conditional_rule.sum-core-compact» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1217 : CompactSpace (sp32) :=
  propLogic79 _ _ _ Shared02.fact108 Shared02.fact624 («conditional_rule.sum-compact» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1218 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic19 _ _ _ Shared02.fact143 («conditional_rule.sum-locally-compact» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1219 : ¬(PrespectralSpace (sp32)) :=
  propLogic19 _ _ _ Shared02.fact111 («conditional_rule.sum-compact-open-basis» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1220 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic79 _ _ _ Shared02.fact106 Shared02.fact621 («conditional_rule.sum-coherent» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1221 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic23 _ _ _ Shared02.fact637 («conditional_rule.sum-noetherian» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1222 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic23 _ _ _ Shared02.fact681 («conditional_rule.sum-zero-dimensional» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1223 : ¬(Finite (sp32)) :=
  propLogic23 _ _ _ Shared02.fact638 («conditional_rule.sum-finite» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1224 : ¬(Countable (sp32)) :=
  propLogic23 _ _ _ Shared02.fact635 («conditional_rule.sum-countable» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1225 : FirstCountableTopology (sp32) :=
  propLogic79 _ _ _ Shared02.fact130 Shared02.fact643 («conditional_rule.sum-first-countable» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1226 : ¬(SecondCountableTopology (sp32)) :=
  propLogic23 _ _ _ Shared02.fact655 («conditional_rule.sum-second-countable» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1227 : ¬(BaireSpace (sp32)) :=
  propLogic19 _ _ _ Shared00.fact834 («conditional_rule.sum-baire» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1228 : T0Space (sp32) :=
  propLogic79 _ _ _ Shared02.fact149 Shared02.fact667 («conditional_rule.sum-t0» (X := (sp73)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1229 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic19 _ _ _ Shared02.fact139 («conditional_rule.sum-t-d» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1230 : ¬(T1Space (sp21)) :=
  propLogic19 _ _ _ Shared02.fact140 («conditional_rule.sum-t1» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1231 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic19 _ _ _ Shared02.fact142 («conditional_rule.sum-kc-space» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1232 : ¬(T2Space (sp21)) :=
  propLogic19 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1233 : TopologyByExample.DSpace (sp21) :=
  propLogic79 _ _ _ Shared02.fact124 Shared02.fact636 («conditional_rule.sum-d-space» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1234 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic79 _ _ _ Shared02.fact153 Shared02.fact674 («conditional_rule.sum-well-filtered» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1235 : TopologyByExample.SoberSpace (sp21) :=
  propLogic79 _ _ _ Shared02.fact148 Shared02.fact661 («conditional_rule.sum-sober» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1236 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic19 _ _ _ Shared02.fact91 («conditional_rule.sum-alexandrov» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1237 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic79 _ _ _ Shared02.fact146 Shared02.fact653 («conditional_rule.sum-scott» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1238 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic19 _ _ _ Shared02.fact100 («conditional_rule.sum-b-space» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1239 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic19 _ _ _ Shared02.fact103 («conditional_rule.sum-c-space» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1240 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic19 _ _ _ Shared02.fact116 («conditional_rule.sum-core-compact» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1241 : CompactSpace (sp21) :=
  propLogic79 _ _ _ Shared02.fact109 Shared02.fact624 («conditional_rule.sum-compact» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1242 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic19 _ _ _ Shared02.fact144 («conditional_rule.sum-locally-compact» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1243 : ¬(PrespectralSpace (sp21)) :=
  propLogic19 _ _ _ Shared02.fact112 («conditional_rule.sum-compact-open-basis» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1244 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic79 _ _ _ Shared02.fact107 Shared02.fact621 («conditional_rule.sum-coherent» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1245 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic19 _ _ _ Shared02.fact134 («conditional_rule.sum-noetherian» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1246 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic19 _ _ _ Shared02.fact154 («conditional_rule.sum-zero-dimensional» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1247 : ¬(Finite (sp21)) :=
  propLogic19 _ _ _ Shared02.fact128 («conditional_rule.sum-finite» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1248 : ¬(Countable (sp21)) :=
  propLogic19 _ _ _ Shared02.fact118 («conditional_rule.sum-countable» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1249 : FirstCountableTopology (sp21) :=
  propLogic79 _ _ _ Shared02.fact131 Shared02.fact643 («conditional_rule.sum-first-countable» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1250 : ¬(SecondCountableTopology (sp21)) :=
  propLogic23 _ _ _ Shared02.fact655 («conditional_rule.sum-second-countable» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1251 : BaireSpace (sp21) :=
  propLogic79 _ _ _ Shared02.fact101 Shared02.fact617 («conditional_rule.sum-baire» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1252 : T0Space (sp21) :=
  propLogic79 _ _ _ Shared02.fact150 Shared02.fact667 («conditional_rule.sum-t0» (X := (sp52)) (Y := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
private theorem fact1253 : TopologyByExample.TDSpace (sp3) :=
  propLogic20 _ _ _ Shared01.fact1592 fact577 («conditional_rule.sum-t-d» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1254 : ¬(T1Space (sp3)) :=
  propLogic13 _ _ _ Shared01.fact1596 («conditional_rule.sum-t1» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1255 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic6 _ _ _ fact582 («conditional_rule.sum-kc-space» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1256 : ¬(T2Space (sp3)) :=
  propLogic6 _ _ _ fact583 («conditional_rule.sum-t2» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1257 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic13 _ _ _ Shared01.fact1588 («conditional_rule.sum-d-space» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1258 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic6 _ _ _ fact587 («conditional_rule.sum-well-filtered» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1259 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic6 _ _ _ fact588 («conditional_rule.sum-sober» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1260 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic6 _ _ _ fact589 («conditional_rule.sum-alexandrov» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1261 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic6 _ _ _ fact590 («conditional_rule.sum-scott» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1262 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic6 _ _ _ fact591 («conditional_rule.sum-b-space» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1263 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic6 _ _ _ fact592 («conditional_rule.sum-c-space» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1264 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic20 _ _ _ Shared01.fact1587 fact595 («conditional_rule.sum-core-compact» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1265 : ¬(CompactSpace (sp3)) :=
  propLogic6 _ _ _ fact597 («conditional_rule.sum-compact» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1266 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic6 _ _ _ fact600 («conditional_rule.sum-locally-compact» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1267 : ¬(PrespectralSpace (sp3)) :=
  propLogic6 _ _ _ fact602 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1268 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic6 _ _ _ fact604 («conditional_rule.sum-coherent» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1269 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic6 _ _ _ fact606 («conditional_rule.sum-noetherian» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1270 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic6 _ _ _ fact607 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1271 : ¬(Finite (sp3)) :=
  propLogic6 _ _ _ fact608 («conditional_rule.sum-finite» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1272 : ¬(Countable (sp3)) :=
  propLogic6 _ _ _ fact610 («conditional_rule.sum-countable» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1273 : ¬(FirstCountableTopology (sp3)) :=
  propLogic6 _ _ _ fact613 («conditional_rule.sum-first-countable» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1274 : ¬(SecondCountableTopology (sp3)) :=
  propLogic6 _ _ _ fact616 («conditional_rule.sum-second-countable» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1275 : ¬(BaireSpace (sp3)) :=
  propLogic6 _ _ _ fact617 («conditional_rule.sum-baire» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1276 : T0Space (sp3) :=
  propLogic20 _ _ _ Shared01.fact1595 fact620 («conditional_rule.sum-t0» (X := ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) (Y := (sp22)))
private theorem fact1277 : TopologyByExample.TDSpace (sp7) :=
  propLogic34 _ _ _ Shared02.fact1739 fact577 («conditional_rule.sum-t-d» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1278 : ¬(T1Space (sp7)) :=
  propLogic26 _ _ _ Shared02.fact1743 («conditional_rule.sum-t1» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1279 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic31 _ _ _ fact582 («conditional_rule.sum-kc-space» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1280 : ¬(T2Space (sp7)) :=
  propLogic31 _ _ _ fact583 («conditional_rule.sum-t2» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1281 : TopologyByExample.DSpace (sp7) :=
  propLogic34 _ _ _ Shared02.fact1736 fact586 («conditional_rule.sum-d-space» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1282 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic31 _ _ _ fact587 («conditional_rule.sum-well-filtered» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1283 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic31 _ _ _ fact588 («conditional_rule.sum-sober» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1284 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic31 _ _ _ fact589 («conditional_rule.sum-alexandrov» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1285 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic31 _ _ _ fact590 («conditional_rule.sum-scott» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1286 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic31 _ _ _ fact591 («conditional_rule.sum-b-space» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1287 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic31 _ _ _ fact592 («conditional_rule.sum-c-space» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1288 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic34 _ _ _ Shared02.fact1730 fact595 («conditional_rule.sum-core-compact» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1289 : ¬(CompactSpace (sp7)) :=
  propLogic31 _ _ _ fact597 («conditional_rule.sum-compact» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1290 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic31 _ _ _ fact600 («conditional_rule.sum-locally-compact» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1291 : ¬(PrespectralSpace (sp7)) :=
  propLogic31 _ _ _ fact602 («conditional_rule.sum-compact-open-basis» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1292 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic31 _ _ _ fact604 («conditional_rule.sum-coherent» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1293 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic31 _ _ _ fact606 («conditional_rule.sum-noetherian» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1294 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic31 _ _ _ fact607 («conditional_rule.sum-zero-dimensional» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1295 : ¬(Finite (sp7)) :=
  propLogic31 _ _ _ fact608 («conditional_rule.sum-finite» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1296 : ¬(Countable (sp7)) :=
  propLogic31 _ _ _ fact610 («conditional_rule.sum-countable» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1297 : ¬(FirstCountableTopology (sp7)) :=
  propLogic31 _ _ _ fact613 («conditional_rule.sum-first-countable» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1298 : ¬(SecondCountableTopology (sp7)) :=
  propLogic31 _ _ _ fact616 («conditional_rule.sum-second-countable» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1299 : ¬(BaireSpace (sp7)) :=
  propLogic31 _ _ _ fact617 («conditional_rule.sum-baire» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1300 : T0Space (sp7) :=
  propLogic34 _ _ _ Shared02.fact1742 fact620 («conditional_rule.sum-t0» (X := ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) (Y := (sp22)))
private theorem fact1301 : TopologyByExample.ScottTopologySpace TopologyByExample.ScaleDcpo := inferInstance
private theorem fact1302 : TopologyByExample.DSpace TopologyByExample.ScaleDcpo := inferInstance
private theorem fact1303 : T0Space TopologyByExample.ScaleDcpo :=
  propLogic2 _ _ fact1302 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1304 : SecondCountableTopology TopologyByExample.ScaleDcpo := inferInstance
private theorem fact1305 : ¬(Countable TopologyByExample.ScaleDcpo) := TopologyByExample.ScaleDcpo.not_countable
private theorem fact1306 : ¬(AlexandrovDiscrete TopologyByExample.ScaleDcpo) :=
  propLogic61 _ _ _ _ fact1303 fact1304 fact1305 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1307 : ¬(TopologyByExample.TDSpace TopologyByExample.ScaleDcpo) :=
  propLogic43 _ _ _ fact1301 fact1306 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1308 : ¬(T1Space TopologyByExample.ScaleDcpo) :=
  propLogic5 _ _ fact1307 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1309 : ¬(TopologyByExample.CoherentSpace TopologyByExample.ScaleDcpo) := TopologyByExample.ScaleDcpo.not_coherentSpace
private theorem fact1310 : ¬(TopologyByExample.KCSpace TopologyByExample.ScaleDcpo) :=
  propLogic5 _ _ fact1309 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1311 : ¬(TopologyByExample.SoberSpace TopologyByExample.ScaleDcpo) := TopologyByExample.ScaleDcpo.not_soberSpace
private theorem fact1312 : ¬(T2Space TopologyByExample.ScaleDcpo) :=
  propLogic5 _ _ fact1311 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1313 : FirstCountableTopology TopologyByExample.ScaleDcpo :=
  propLogic4 _ _ fact1304 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1314 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.ScaleDcpo) :=
  propLogic115 _ _ _ _ fact1303 fact1313 fact1311 (fun _ _ _ ↦ «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1315 : ¬(TopologyByExample.CSpace TopologyByExample.ScaleDcpo) :=
  propLogic37 _ _ _ fact1302 fact1311 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1316 : ¬(TopologyByExample.BSpace TopologyByExample.ScaleDcpo) :=
  propLogic0 _ _ fact1315 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1317 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ScaleDcpo) := TopologyByExample.ScaleDcpo.not_coreCompactSpace
private theorem fact1318 : ¬(CompactSpace TopologyByExample.ScaleDcpo) := TopologyByExample.ScaleDcpo.not_compactSpace
private theorem fact1319 : ¬(LocallyCompactSpace TopologyByExample.ScaleDcpo) :=
  propLogic5 _ _ fact1317 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1320 : ¬(PrespectralSpace TopologyByExample.ScaleDcpo) :=
  propLogic138 _ _ _ _ fact1301 fact1302 fact1311 (fun _ _ _ ↦ «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1321 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ScaleDcpo) :=
  propLogic5 _ _ fact1318 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1322 : PreirreducibleSpace TopologyByExample.ScaleDcpo := inferInstance
private theorem fact1323 : TopologyByExample.StronglyConnectedSpace TopologyByExample.ScaleDcpo :=
  propLogic2 _ _ fact1322 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1324 : ¬(IndiscreteTopology TopologyByExample.ScaleDcpo) :=
  propLogic5 _ _ fact1318 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1325 : ¬(CompletelyRegularSpace TopologyByExample.ScaleDcpo) :=
  propLogic59 _ _ _ fact1323 fact1324 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1326 : ¬(ZeroDimensionalSpace TopologyByExample.ScaleDcpo) :=
  propLogic5 _ _ fact1325 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1327 : ¬(Finite TopologyByExample.ScaleDcpo) :=
  propLogic5 _ _ fact1318 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1328 : ¬(BaireSpace TopologyByExample.ScaleDcpo) := TopologyByExample.ScaleDcpo.not_baireSpace
private theorem fact1329 : ¬(TopologyByExample.TDSpace (sp78)) :=
  propLogic47 _ _ fact1307 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ScaleDcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1330 : Nonempty TopologyByExample.ScaleDcpo := by
  have h2840 : Nonempty TopologyByExample.ScaleDcpo := inferInstance
  exact h2840
private theorem fact1331 : ¬(T1Space (sp78)) :=
  have _h2841 : Nonempty TopologyByExample.ScaleDcpo := condition1330
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1332 : ¬(TopologyByExample.KCSpace (sp78)) :=
  have _h2844 : Nonempty TopologyByExample.ScaleDcpo := condition1330
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1333 : ¬(T2Space (sp78)) :=
  have _h2847 : Nonempty TopologyByExample.ScaleDcpo := condition1330
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1334 : TopologyByExample.DSpace (sp78) :=
  propLogic50 _ _ fact1302 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1335 : ¬(TopologyByExample.WellFilteredSpace (sp78)) :=
  propLogic47 _ _ fact1314 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1336 : ¬(TopologyByExample.SoberSpace (sp78)) :=
  propLogic47 _ _ fact1311 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1337 : ¬(AlexandrovDiscrete (sp78)) :=
  propLogic47 _ _ fact1306 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1338 : TopologyByExample.ScottTopologySpace (sp78) :=
  propLogic50 _ _ fact1301 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1339 : ¬(TopologyByExample.BSpace (sp78)) :=
  propLogic47 _ _ fact1316 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1340 : ¬(TopologyByExample.CSpace (sp78)) :=
  propLogic47 _ _ fact1315 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1341 : ¬(TopologyByExample.CoreCompactSpace (sp78)) :=
  propLogic47 _ _ fact1317 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1342 : CompactSpace (sp78) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1343 : ¬(LocallyCompactSpace (sp78)) :=
  propLogic47 _ _ fact1319 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1344 : ¬(PrespectralSpace (sp78)) :=
  propLogic47 _ _ fact1320 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1345 : ¬(TopologyByExample.CoherentSpace (sp78)) :=
  propLogic47 _ _ fact1309 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1346 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  propLogic47 _ _ fact1321 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1347 : ¬(ZeroDimensionalSpace (sp78)) :=
  have _h2876 : Nonempty TopologyByExample.ScaleDcpo := condition1330
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1348 : ¬(Finite (sp78)) :=
  propLogic47 _ _ fact1327 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1349 : ¬(Countable (sp78)) :=
  propLogic47 _ _ fact1305 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1350 : FirstCountableTopology (sp78) :=
  propLogic50 _ _ fact1313 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1351 : SecondCountableTopology (sp78) :=
  propLogic50 _ _ fact1304 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1352 : ¬(BaireSpace (sp78)) :=
  propLogic47 _ _ fact1328 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1353 : T0Space (sp78) :=
  propLogic50 _ _ fact1303 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1354 : ¬(TopologyByExample.TDSpace (sp82)) :=
  propLogic19 _ _ _ fact1307 («conditional_rule.sum-t-d» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1355 : ¬(T1Space (sp82)) :=
  propLogic19 _ _ _ fact1308 («conditional_rule.sum-t1» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1356 : ¬(TopologyByExample.KCSpace (sp82)) :=
  propLogic19 _ _ _ fact1310 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1357 : ¬(T2Space (sp82)) :=
  propLogic19 _ _ _ fact1312 («conditional_rule.sum-t2» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1358 : TopologyByExample.DSpace (sp82) :=
  propLogic79 _ _ _ fact1302 Shared03.fact907 («conditional_rule.sum-d-space» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1359 : ¬(TopologyByExample.WellFilteredSpace (sp82)) :=
  propLogic19 _ _ _ fact1314 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1360 : ¬(TopologyByExample.SoberSpace (sp82)) :=
  propLogic19 _ _ _ fact1311 («conditional_rule.sum-sober» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1361 : ¬(AlexandrovDiscrete (sp82)) :=
  propLogic19 _ _ _ fact1306 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1362 : TopologyByExample.ScottTopologySpace (sp82) :=
  propLogic79 _ _ _ fact1301 Shared03.fact1368 («conditional_rule.sum-scott» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1363 : ¬(TopologyByExample.BSpace (sp82)) :=
  propLogic19 _ _ _ fact1316 («conditional_rule.sum-b-space» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1364 : ¬(TopologyByExample.CSpace (sp82)) :=
  propLogic19 _ _ _ fact1315 («conditional_rule.sum-c-space» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1365 : ¬(TopologyByExample.CoreCompactSpace (sp82)) :=
  propLogic19 _ _ _ fact1317 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1366 : ¬(CompactSpace (sp82)) :=
  propLogic23 _ _ _ Shared03.fact1346 («conditional_rule.sum-compact» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1367 : ¬(LocallyCompactSpace (sp82)) :=
  propLogic19 _ _ _ fact1319 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1368 : ¬(PrespectralSpace (sp82)) :=
  propLogic19 _ _ _ fact1320 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1369 : ¬(TopologyByExample.CoherentSpace (sp82)) :=
  propLogic19 _ _ _ fact1309 («conditional_rule.sum-coherent» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1370 : ¬(TopologicalSpace.NoetherianSpace (sp82)) :=
  propLogic23 _ _ _ Shared03.fact1366 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1371 : ¬(ZeroDimensionalSpace (sp82)) :=
  propLogic19 _ _ _ fact1326 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1372 : ¬(Finite (sp82)) :=
  propLogic23 _ _ _ Shared03.fact1345 («conditional_rule.sum-finite» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1373 : ¬(Countable (sp82)) :=
  propLogic23 _ _ _ Shared03.fact914 («conditional_rule.sum-countable» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1374 : FirstCountableTopology (sp82) :=
  propLogic79 _ _ _ fact1313 Shared03.fact889 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1375 : ¬(SecondCountableTopology (sp82)) :=
  propLogic23 _ _ _ Shared03.fact915 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1376 : ¬(BaireSpace (sp82)) :=
  propLogic19 _ _ _ fact1328 («conditional_rule.sum-baire» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1377 : T0Space (sp82) :=
  propLogic79 _ _ _ fact1303 Shared03.fact928 («conditional_rule.sum-t0» (X := (TopologyByExample.ScaleDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1378 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic8 _ _ fact1354 («conditional_rule.open-extension-t-d» (X := (sp82)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1379 : Nonempty (sp82) := by
  have h2942 : Nonempty TopologyByExample.ScaleDcpo := condition1330
  let : Nonempty TopologyByExample.ScaleDcpo := h2942
  have h2941 : Nonempty (sp82) := inferInstance
  exact h2941
private theorem fact1380 : ¬(T1Space (sp60)) :=
  have _h2943 : Nonempty (sp82) := condition1379
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp82)))
private theorem fact1381 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h2946 : Nonempty (sp82) := condition1379
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp82)))
private theorem fact1382 : ¬(T2Space (sp60)) :=
  have _h2949 : Nonempty (sp82) := condition1379
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp82)))
private theorem fact1383 : TopologyByExample.DSpace (sp60) :=
  propLogic12 _ _ fact1358 («conditional_rule.open-extension-d-space» (X := (sp82)))
private theorem fact1384 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic8 _ _ fact1359 («conditional_rule.open-extension-well-filtered» (X := (sp82)))
private theorem fact1385 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic8 _ _ fact1360 («conditional_rule.open-extension-sober» (X := (sp82)))
private theorem fact1386 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic8 _ _ fact1361 («conditional_rule.open-extension-alexandrov» (X := (sp82)))
private theorem fact1387 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic12 _ _ fact1362 («conditional_rule.open-extension-scott» (X := (sp82)))
private theorem fact1388 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic8 _ _ fact1363 («conditional_rule.open-extension-b-space» (X := (sp82)))
private theorem fact1389 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic8 _ _ fact1364 («conditional_rule.open-extension-c-space» (X := (sp82)))
private theorem fact1390 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic8 _ _ fact1365 («conditional_rule.open-extension-core-compact» (X := (sp82)))
private theorem fact1391 : CompactSpace (sp60) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (sp82)))
private theorem fact1392 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic8 _ _ fact1367 («conditional_rule.open-extension-locally-compact» (X := (sp82)))
private theorem fact1393 : ¬(PrespectralSpace (sp60)) :=
  propLogic8 _ _ fact1368 («conditional_rule.open-extension-compact-open-basis» (X := (sp82)))
private theorem fact1394 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic8 _ _ fact1369 («conditional_rule.open-extension-coherent» (X := (sp82)))
private theorem fact1395 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic8 _ _ fact1370 («conditional_rule.open-extension-noetherian» (X := (sp82)))
private theorem fact1396 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2978 : Nonempty (sp82) := condition1379
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp82)))
private theorem fact1397 : ¬(Finite (sp60)) :=
  propLogic8 _ _ fact1372 («conditional_rule.open-extension-finite» (X := (sp82)))
private theorem fact1398 : ¬(Countable (sp60)) :=
  propLogic8 _ _ fact1373 («conditional_rule.open-extension-countable» (X := (sp82)))
private theorem fact1399 : FirstCountableTopology (sp60) :=
  propLogic12 _ _ fact1374 («conditional_rule.open-extension-first-countable» (X := (sp82)))
private theorem fact1400 : ¬(SecondCountableTopology (sp60)) :=
  propLogic8 _ _ fact1375 («conditional_rule.open-extension-second-countable» (X := (sp82)))
private theorem fact1401 : ¬(BaireSpace (sp60)) :=
  propLogic8 _ _ fact1376 («conditional_rule.open-extension-baire» (X := (sp82)))
private theorem fact1402 : T0Space (sp60) :=
  propLogic12 _ _ fact1377 («conditional_rule.open-extension-t0» (X := (sp82)))
private theorem fact1403 : ¬(TopologyByExample.TDSpace (sp77)) :=
  propLogic47 _ _ fact1307 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1404 : ¬(T1Space (sp77)) :=
  have _h2995 : Nonempty TopologyByExample.ScaleDcpo := condition1330
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1405 : ¬(TopologyByExample.KCSpace (sp77)) :=
  have _h2998 : Nonempty TopologyByExample.ScaleDcpo := condition1330
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1406 : ¬(T2Space (sp77)) :=
  have _h3001 : Nonempty TopologyByExample.ScaleDcpo := condition1330
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1407 : TopologyByExample.DSpace (sp77) :=
  propLogic50 _ _ fact1302 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1408 : ¬(TopologyByExample.WellFilteredSpace (sp77)) :=
  propLogic47 _ _ fact1314 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1409 : ¬(TopologyByExample.SoberSpace (sp77)) :=
  propLogic47 _ _ fact1311 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1410 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic15 _ _ fact1306 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1411 : TopologyByExample.ScottTopologySpace (sp77) :=
  propLogic98 _ _ _ fact1301 fact1302 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1412 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic47 _ _ fact1316 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1413 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic47 _ _ fact1315 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1414 : ¬(TopologyByExample.CoreCompactSpace (sp77)) :=
  propLogic47 _ _ fact1317 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1415 : ¬(CompactSpace (sp77)) :=
  propLogic47 _ _ fact1318 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1416 : ¬(LocallyCompactSpace (sp77)) :=
  propLogic47 _ _ fact1319 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1417 : ¬(PrespectralSpace (sp77)) :=
  propLogic47 _ _ fact1320 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1418 : ¬(TopologyByExample.CoherentSpace (sp77)) :=
  propLogic47 _ _ fact1309 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1419 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic47 _ _ fact1321 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1420 : ¬(ZeroDimensionalSpace (sp77)) :=
  have _h3030 : Nonempty TopologyByExample.ScaleDcpo := condition1330
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1421 : ¬(Finite (sp77)) :=
  propLogic47 _ _ fact1327 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1422 : ¬(Countable (sp77)) :=
  propLogic47 _ _ fact1305 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1423 : FirstCountableTopology (sp77) :=
  propLogic50 _ _ fact1313 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1424 : SecondCountableTopology (sp77) :=
  propLogic50 _ _ fact1304 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1425 : BaireSpace (sp77) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1426 : T0Space (sp77) :=
  propLogic50 _ _ fact1303 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1427 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic8 _ _ fact1403 («conditional_rule.open-extension-t-d» (X := (sp77)))
private theorem fact1428 : ¬(T1Space (sp57)) :=
  propLogic5 _ _ fact1427 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp57)))
private theorem fact1429 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic8 _ _ fact1418 («conditional_rule.open-extension-coherent» (X := (sp77)))
private theorem fact1430 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic5 _ _ fact1429 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp57)))
private theorem fact1431 : LocallyPathConnectedSpace (sp77) :=
  propLogic9 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1432 : LocallyPathConnectedSpace (sp57) :=
  propLogic12 _ _ fact1431 («conditional_rule.open-extension-locally-path-connected» (X := (sp77)))
private theorem fact1433 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp77)) :=
  have _h3059 : Nonempty TopologyByExample.ScaleDcpo := condition1330
  propLogic16 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.ScaleDcpo)))
private theorem fact1434 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp57)) :=
  propLogic158 _ _ _ fact1433 («conditional_rule.open-extension-locally-arc-connected» (X := (sp77)))
private theorem fact1435 : ¬(T2Space (sp57)) :=
  propLogic43 _ _ _ fact1432 fact1434 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (sp57)))
private theorem fact1436 : TopologyByExample.DSpace (sp57) :=
  propLogic12 _ _ fact1407 («conditional_rule.open-extension-d-space» (X := (sp77)))
private theorem fact1437 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic8 _ _ fact1408 («conditional_rule.open-extension-well-filtered» (X := (sp77)))
private theorem fact1438 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic8 _ _ fact1409 («conditional_rule.open-extension-sober» (X := (sp77)))
private theorem fact1439 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic8 _ _ fact1410 («conditional_rule.open-extension-alexandrov» (X := (sp77)))
private theorem fact1440 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic12 _ _ fact1411 («conditional_rule.open-extension-scott» (X := (sp77)))
private theorem fact1441 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic8 _ _ fact1412 («conditional_rule.open-extension-b-space» (X := (sp77)))
private theorem fact1442 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic8 _ _ fact1413 («conditional_rule.open-extension-c-space» (X := (sp77)))
private theorem fact1443 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic8 _ _ fact1414 («conditional_rule.open-extension-core-compact» (X := (sp77)))
private theorem fact1444 : CompactSpace (sp57) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (sp77)))
private theorem fact1445 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic8 _ _ fact1416 («conditional_rule.open-extension-locally-compact» (X := (sp77)))
private theorem fact1446 : ¬(PrespectralSpace (sp57)) :=
  propLogic8 _ _ fact1417 («conditional_rule.open-extension-compact-open-basis» (X := (sp77)))
private theorem fact1447 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic8 _ _ fact1419 («conditional_rule.open-extension-noetherian» (X := (sp77)))
private theorem fact1448 : LocallyConnectedSpace (sp77) :=
  propLogic4 _ _ fact1431 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp77)))
private theorem fact1449 : LocallyConnectedSpace (sp57) :=
  propLogic12 _ _ fact1448 («conditional_rule.open-extension-locally-connected» (X := (sp77)))
private theorem fact1450 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic22 _ _ _ fact1449 fact1439 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp57)))
private theorem fact1451 : ¬(Finite (sp57)) :=
  propLogic8 _ _ fact1421 («conditional_rule.open-extension-finite» (X := (sp77)))
private theorem fact1452 : ¬(Countable (sp57)) :=
  propLogic8 _ _ fact1422 («conditional_rule.open-extension-countable» (X := (sp77)))
private theorem fact1453 : FirstCountableTopology (sp57) :=
  propLogic12 _ _ fact1423 («conditional_rule.open-extension-first-countable» (X := (sp77)))
private theorem fact1454 : SecondCountableTopology (sp57) :=
  propLogic12 _ _ fact1424 («conditional_rule.open-extension-second-countable» (X := (sp77)))
private theorem fact1455 : BaireSpace (sp57) :=
  propLogic12 _ _ fact1425 («conditional_rule.open-extension-baire» (X := (sp77)))
private theorem fact1456 : T0Space (sp57) :=
  propLogic12 _ _ fact1426 («conditional_rule.open-extension-t0» (X := (sp77)))
private theorem fact1457 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic19 _ _ _ fact1403 («conditional_rule.sum-t-d» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1458 : ¬(T1Space (sp58)) :=
  propLogic19 _ _ _ fact1404 («conditional_rule.sum-t1» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1459 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic19 _ _ _ fact1405 («conditional_rule.sum-kc-space» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1460 : ¬(T2Space (sp58)) :=
  propLogic19 _ _ _ fact1406 («conditional_rule.sum-t2» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1461 : TopologyByExample.DSpace (sp58) :=
  propLogic79 _ _ _ fact1407 Shared03.fact907 («conditional_rule.sum-d-space» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1462 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic19 _ _ _ fact1408 («conditional_rule.sum-well-filtered» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1463 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic19 _ _ _ fact1409 («conditional_rule.sum-sober» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1464 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic19 _ _ _ fact1410 («conditional_rule.sum-alexandrov» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1465 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic79 _ _ _ fact1411 Shared03.fact1368 («conditional_rule.sum-scott» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1466 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic19 _ _ _ fact1412 («conditional_rule.sum-b-space» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1467 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic19 _ _ _ fact1413 («conditional_rule.sum-c-space» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1468 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic19 _ _ _ fact1414 («conditional_rule.sum-core-compact» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1469 : ¬(CompactSpace (sp58)) :=
  propLogic19 _ _ _ fact1415 («conditional_rule.sum-compact» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1470 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic19 _ _ _ fact1416 («conditional_rule.sum-locally-compact» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1471 : ¬(PrespectralSpace (sp58)) :=
  propLogic19 _ _ _ fact1417 («conditional_rule.sum-compact-open-basis» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1472 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic19 _ _ _ fact1418 («conditional_rule.sum-coherent» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1473 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic19 _ _ _ fact1419 («conditional_rule.sum-noetherian» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1474 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic19 _ _ _ fact1420 («conditional_rule.sum-zero-dimensional» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1475 : ¬(Finite (sp58)) :=
  propLogic19 _ _ _ fact1421 («conditional_rule.sum-finite» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1476 : ¬(Countable (sp58)) :=
  propLogic19 _ _ _ fact1422 («conditional_rule.sum-countable» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1477 : FirstCountableTopology (sp58) :=
  propLogic79 _ _ _ fact1423 Shared03.fact889 («conditional_rule.sum-first-countable» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1478 : ¬(SecondCountableTopology (sp58)) :=
  propLogic23 _ _ _ Shared03.fact915 («conditional_rule.sum-second-countable» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1479 : BaireSpace (sp58) :=
  propLogic79 _ _ _ fact1425 Shared03.fact1341 («conditional_rule.sum-baire» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1480 : T0Space (sp58) :=
  propLogic79 _ _ _ fact1426 Shared03.fact928 («conditional_rule.sum-t0» (X := (sp77)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1481 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic8 _ _ fact1457 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1482 : Nonempty (WithDiscreteTopology ℝ) := by
  have h3158 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3158
  have h3159 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3158
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3159
  have h3157 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3158
    let h_infinite := h3159
    exact (inferInstance))
  exact h3157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1483 : Nonempty (sp58) := by
  have h3160 : Nonempty (WithDiscreteTopology ℝ) := condition1482
  let : Nonempty (WithDiscreteTopology ℝ) := h3160
  have h3156 : Nonempty (sp58) := inferInstance
  exact h3156
private theorem fact1484 : ¬(T1Space (sp37)) :=
  have _h3161 : Nonempty (sp58) := condition1483
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact1485 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h3164 : Nonempty (sp58) := condition1483
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact1486 : ¬(T2Space (sp37)) :=
  have _h3167 : Nonempty (sp58) := condition1483
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact1487 : TopologyByExample.DSpace (sp37) :=
  propLogic12 _ _ fact1461 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact1488 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic8 _ _ fact1462 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact1489 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic8 _ _ fact1463 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact1490 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic8 _ _ fact1464 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact1491 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic12 _ _ fact1465 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact1492 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic8 _ _ fact1466 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact1493 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic8 _ _ fact1467 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact1494 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic8 _ _ fact1468 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact1495 : CompactSpace (sp37) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact1496 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic8 _ _ fact1470 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact1497 : ¬(PrespectralSpace (sp37)) :=
  propLogic8 _ _ fact1471 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact1498 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic8 _ _ fact1472 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact1499 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic8 _ _ fact1473 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact1500 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h3196 : Nonempty (sp58) := condition1483
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1501 : ¬(Finite (sp37)) :=
  propLogic8 _ _ fact1475 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact1502 : ¬(Countable (sp37)) :=
  propLogic8 _ _ fact1476 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact1503 : FirstCountableTopology (sp37) :=
  propLogic12 _ _ fact1477 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact1504 : ¬(SecondCountableTopology (sp37)) :=
  propLogic8 _ _ fact1478 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact1505 : BaireSpace (sp37) :=
  propLogic12 _ _ fact1479 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact1506 : T0Space (sp37) :=
  propLogic12 _ _ fact1480 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact1507 : ¬(T2Space (sp85)) :=
  propLogic80 _ _ _ _ Shared03.fact1071 Shared03.fact1077 Shared02.fact175 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (sp85)))
private theorem fact1508 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp85)) :=
  propLogic27 _ _ _ Shared03.fact1085 fact1507 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp85)))
private theorem fact1509 : ¬(TopologyByExample.KCSpace (sp85)) :=
  propLogic0 _ _ fact1508 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp85)))
private theorem fact1510 : TopologyByExample.ScottTopologySpace (sp85) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (TopologyByExample.RightOrderTopologies.scottTopologySpace))
private theorem fact1511 : ¬(ZeroDimensionalSpace (sp85)) :=
  propLogic43 _ _ _ Shared03.fact1074 Shared03.fact1079 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp85)))
private theorem fact1512 : PreirreducibleSpace (sp85) :=
  propLogic2 _ _ Shared01.fact1267 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (sp85)))
private theorem fact1513 : ¬ IsMeagre (Set.univ : Set (sp85)) :=
  have h3223 : ∃ x : (Icc (0 : ℚ) 1), IsTop x := ⟨⊤, isTop_top⟩
  have h3224 : ∀ s : Set (Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Icc (0 : ℚ) 1
    let h_has_top := h3223
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_top := h3223
    let h_countable_bounded := h3224
    exact (TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded))
private theorem fact1514 : BaireSpace (sp85) :=
  propLogic3 _ _ _ fact1512 fact1513 (fun _ h2 ↦ «conditional_rule.hyperconnected-second-category-implies-baire» (X := (sp85)) (h2 := h2))
private theorem fact1515 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic23 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1516 : ¬(T1Space (sp16)) :=
  propLogic23 _ _ _ Shared01.fact1273 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1517 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic23 _ _ _ fact1509 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1518 : ¬(T2Space (sp16)) :=
  propLogic23 _ _ _ fact1507 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1519 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic23 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1520 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic23 _ _ _ Shared02.fact187 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1521 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic23 _ _ _ Shared02.fact188 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1522 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic23 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1523 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic79 _ _ _ Shared00.fact1795 fact1510 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1524 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic23 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1525 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic19 _ _ _ Shared00.fact1771 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1526 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic79 _ _ _ Shared00.fact1780 Shared03.fact1075 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1527 : ¬(CompactSpace (sp16)) :=
  propLogic19 _ _ _ Shared00.fact1777 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1528 : LocallyCompactSpace (sp16) :=
  propLogic79 _ _ _ Shared00.fact1790 Shared03.fact1074 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1529 : ¬(PrespectralSpace (sp16)) :=
  propLogic23 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1530 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic19 _ _ _ Shared00.fact1774 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1531 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic23 _ _ _ Shared02.fact184 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1532 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic23 _ _ _ fact1511 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1533 : ¬(Finite (sp16)) :=
  propLogic23 _ _ _ Shared02.fact176 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1534 : Countable (sp16) :=
  propLogic79 _ _ _ Shared00.fact1784 Shared03.fact1077 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1535 : FirstCountableTopology (sp16) :=
  propLogic79 _ _ _ Shared00.fact1787 Shared03.fact1085 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1536 : SecondCountableTopology (sp16) :=
  propLogic79 _ _ _ Shared00.fact1799 Shared03.fact1084 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1537 : ¬(BaireSpace (sp16)) :=
  propLogic19 _ _ _ Shared00.fact1769 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1538 : T0Space (sp16) :=
  propLogic79 _ _ _ Shared00.fact1802 Shared03.fact1091 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1539 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic23 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1540 : ¬(T1Space (sp15)) :=
  propLogic23 _ _ _ Shared01.fact1273 («conditional_rule.sum-t1» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1541 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic23 _ _ _ fact1509 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1542 : ¬(T2Space (sp15)) :=
  propLogic23 _ _ _ fact1507 («conditional_rule.sum-t2» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1543 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic23 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1544 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic23 _ _ _ Shared02.fact187 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1545 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic23 _ _ _ Shared02.fact188 («conditional_rule.sum-sober» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1546 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic23 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1547 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic79 _ _ _ Shared03.fact1783 fact1510 («conditional_rule.sum-scott» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1548 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic23 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1549 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic19 _ _ _ Shared03.fact1767 («conditional_rule.sum-c-space» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1550 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic79 _ _ _ Shared03.fact1773 Shared03.fact1075 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1551 : ¬(CompactSpace (sp15)) :=
  propLogic19 _ _ _ Shared03.fact1771 («conditional_rule.sum-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1552 : LocallyCompactSpace (sp15) :=
  propLogic79 _ _ _ Shared03.fact1781 Shared03.fact1074 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1553 : ¬(PrespectralSpace (sp15)) :=
  propLogic23 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1554 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic19 _ _ _ Shared03.fact1769 («conditional_rule.sum-coherent» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1555 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic23 _ _ _ Shared02.fact184 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1556 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic23 _ _ _ fact1511 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1557 : ¬(Finite (sp15)) :=
  propLogic23 _ _ _ Shared02.fact176 («conditional_rule.sum-finite» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1558 : Countable (sp15) :=
  propLogic79 _ _ _ Shared03.fact1777 Shared03.fact1077 («conditional_rule.sum-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1559 : FirstCountableTopology (sp15) :=
  propLogic79 _ _ _ Shared03.fact1779 Shared03.fact1085 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1560 : SecondCountableTopology (sp15) :=
  propLogic79 _ _ _ Shared03.fact1786 Shared03.fact1084 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1561 : BaireSpace (sp15) :=
  propLogic79 _ _ _ Shared03.fact1766 fact1514 («conditional_rule.sum-baire» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1562 : T0Space (sp15) :=
  propLogic79 _ _ _ Shared03.fact1788 Shared03.fact1091 («conditional_rule.sum-t0» (X := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1563 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic23 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1564 : ¬(T1Space (sp25)) :=
  propLogic23 _ _ _ Shared01.fact1273 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1565 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic23 _ _ _ fact1509 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1566 : ¬(T2Space (sp25)) :=
  propLogic23 _ _ _ fact1507 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1567 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic23 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1568 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic23 _ _ _ Shared02.fact187 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1569 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic23 _ _ _ Shared02.fact188 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1570 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic23 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1571 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic79 _ _ _ Shared01.fact1537 fact1510 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1572 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic23 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1573 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic19 _ _ _ Shared01.fact1504 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1574 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic79 _ _ _ Shared01.fact1516 Shared03.fact1075 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1575 : ¬(CompactSpace (sp25)) :=
  propLogic19 _ _ _ Shared01.fact1511 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1576 : LocallyCompactSpace (sp25) :=
  propLogic79 _ _ _ Shared01.fact1529 Shared03.fact1074 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1577 : ¬(PrespectralSpace (sp25)) :=
  propLogic23 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1578 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic79 _ _ _ Shared01.fact1507 Shared02.fact161 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1579 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic23 _ _ _ Shared02.fact184 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1580 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic23 _ _ _ fact1511 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1581 : ¬(Finite (sp25)) :=
  propLogic23 _ _ _ Shared02.fact176 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1582 : Countable (sp25) :=
  propLogic79 _ _ _ Shared01.fact1520 Shared03.fact1077 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1583 : FirstCountableTopology (sp25) :=
  propLogic79 _ _ _ Shared01.fact1527 Shared03.fact1085 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1584 : SecondCountableTopology (sp25) :=
  propLogic79 _ _ _ Shared01.fact1540 Shared03.fact1084 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1585 : ¬(BaireSpace (sp25)) :=
  propLogic19 _ _ _ Shared01.fact1502 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1586 : T0Space (sp25) :=
  propLogic79 _ _ _ Shared01.fact1548 Shared03.fact1091 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1587 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic23 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1588 : ¬(T1Space (sp23)) :=
  propLogic23 _ _ _ Shared01.fact1273 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1589 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic23 _ _ _ fact1509 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1590 : ¬(T2Space (sp23)) :=
  propLogic23 _ _ _ fact1507 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1591 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic23 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1592 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic23 _ _ _ Shared02.fact187 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1593 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic23 _ _ _ Shared02.fact188 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1594 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic23 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1595 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic79 _ _ _ Shared01.fact1574 fact1510 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1596 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic23 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1597 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic19 _ _ _ Shared01.fact1556 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1598 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic79 _ _ _ Shared01.fact1565 Shared03.fact1075 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1599 : ¬(CompactSpace (sp23)) :=
  propLogic19 _ _ _ Shared01.fact1561 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1600 : LocallyCompactSpace (sp23) :=
  propLogic79 _ _ _ Shared01.fact1571 Shared03.fact1074 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1601 : ¬(PrespectralSpace (sp23)) :=
  propLogic23 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1602 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic79 _ _ _ Shared01.fact1560 Shared02.fact161 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1603 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic23 _ _ _ Shared02.fact184 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1604 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic23 _ _ _ fact1511 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1605 : ¬(Finite (sp23)) :=
  propLogic23 _ _ _ Shared02.fact176 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1606 : Countable (sp23) :=
  propLogic79 _ _ _ Shared01.fact1567 Shared03.fact1077 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1607 : FirstCountableTopology (sp23) :=
  propLogic79 _ _ _ Shared01.fact1569 Shared03.fact1085 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1608 : SecondCountableTopology (sp23) :=
  propLogic79 _ _ _ Shared01.fact1576 Shared03.fact1084 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1609 : BaireSpace (sp23) :=
  propLogic79 _ _ _ Shared01.fact1554 fact1514 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1610 : T0Space (sp23) :=
  propLogic79 _ _ _ Shared01.fact1578 Shared03.fact1091 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1611 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic23 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1612 : ¬(T1Space (sp27)) :=
  propLogic23 _ _ _ Shared01.fact1273 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1613 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic23 _ _ _ fact1509 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1614 : ¬(T2Space (sp27)) :=
  propLogic23 _ _ _ fact1507 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1615 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic23 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1616 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic23 _ _ _ Shared02.fact187 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1617 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic23 _ _ _ Shared02.fact188 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1618 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic23 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1619 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic79 _ _ _ Shared01.fact1803 fact1510 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1620 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic23 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1621 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic19 _ _ _ Shared01.fact1794 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1622 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic79 _ _ _ Shared01.fact1798 Shared03.fact1075 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1623 : CompactSpace (sp27) :=
  propLogic79 _ _ _ Shared01.fact1797 Shared03.fact1071 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1624 : LocallyCompactSpace (sp27) :=
  propLogic79 _ _ _ Shared01.fact1801 Shared03.fact1074 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1625 : ¬(PrespectralSpace (sp27)) :=
  propLogic23 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1626 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic19 _ _ _ Shared01.fact1795 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1627 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic23 _ _ _ Shared02.fact184 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1628 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic23 _ _ _ fact1511 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1629 : ¬(Finite (sp27)) :=
  propLogic23 _ _ _ Shared02.fact176 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1630 : Countable (sp27) :=
  propLogic79 _ _ _ Shared01.fact1799 Shared03.fact1077 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1631 : FirstCountableTopology (sp27) :=
  propLogic79 _ _ _ Shared01.fact1800 Shared03.fact1085 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1632 : SecondCountableTopology (sp27) :=
  propLogic79 _ _ _ Shared01.fact1804 Shared03.fact1084 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1633 : ¬(BaireSpace (sp27)) :=
  propLogic19 _ _ _ Shared01.fact1793 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1634 : T0Space (sp27) :=
  propLogic79 _ _ _ Shared01.fact1805 Shared03.fact1091 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) (Y := (sp85)))
private theorem fact1635 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic23 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1636 : ¬(T1Space (sp24)) :=
  propLogic23 _ _ _ Shared01.fact1273 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1637 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic23 _ _ _ fact1509 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1638 : ¬(T2Space (sp24)) :=
  propLogic23 _ _ _ fact1507 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1639 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic23 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1640 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic23 _ _ _ Shared02.fact187 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1641 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic23 _ _ _ Shared02.fact188 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1642 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic23 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1643 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic79 _ _ _ Shared02.fact1783 fact1510 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1644 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic23 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1645 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic19 _ _ _ Shared02.fact1768 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1646 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic79 _ _ _ Shared02.fact1774 Shared03.fact1075 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1647 : CompactSpace (sp24) :=
  propLogic79 _ _ _ Shared02.fact1772 Shared03.fact1071 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1648 : LocallyCompactSpace (sp24) :=
  propLogic79 _ _ _ Shared02.fact1781 Shared03.fact1074 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1649 : ¬(PrespectralSpace (sp24)) :=
  propLogic23 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1650 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic19 _ _ _ Shared02.fact1769 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1651 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic23 _ _ _ Shared02.fact184 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1652 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic23 _ _ _ fact1511 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1653 : ¬(Finite (sp24)) :=
  propLogic23 _ _ _ Shared02.fact176 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1654 : Countable (sp24) :=
  propLogic79 _ _ _ Shared02.fact1777 Shared03.fact1077 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1655 : FirstCountableTopology (sp24) :=
  propLogic79 _ _ _ Shared02.fact1779 Shared03.fact1085 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1656 : SecondCountableTopology (sp24) :=
  propLogic79 _ _ _ Shared02.fact1785 Shared03.fact1084 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1657 : BaireSpace (sp24) :=
  propLogic79 _ _ _ Shared02.fact1766 fact1514 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1658 : T0Space (sp24) :=
  propLogic79 _ _ _ Shared02.fact1787 Shared03.fact1091 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) (Y := (sp85)))
private theorem fact1659 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic13 _ _ _ Shared00.fact963 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1660 : ¬(T1Space (sp18)) :=
  propLogic13 _ _ _ Shared00.fact969 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1661 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic13 _ _ _ Shared00.fact934 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1662 : ¬(T2Space (sp18)) :=
  propLogic13 _ _ _ Shared00.fact970 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1663 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic13 _ _ _ Shared00.fact918 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1664 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic13 _ _ _ Shared00.fact973 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1665 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic13 _ _ _ Shared00.fact960 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1666 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic13 _ _ _ Shared00.fact875 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1667 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic20 _ _ _ Shared00.fact949 fact1510 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1668 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic13 _ _ _ Shared00.fact880 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1669 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic13 _ _ _ Shared00.fact887 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1670 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic20 _ _ _ Shared00.fact908 Shared03.fact1075 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1671 : CompactSpace (sp18) :=
  propLogic20 _ _ _ Shared00.fact896 Shared03.fact1071 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1672 : LocallyCompactSpace (sp18) :=
  propLogic20 _ _ _ Shared00.fact937 Shared03.fact1074 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1673 : ¬(PrespectralSpace (sp18)) :=
  propLogic6 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1674 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic20 _ _ _ Shared00.fact895 Shared02.fact161 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1675 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic13 _ _ _ Shared00.fact940 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1676 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic13 _ _ _ Shared00.fact974 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1677 : ¬(Finite (sp18)) :=
  propLogic13 _ _ _ Shared00.fact924 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1678 : Countable (sp18) :=
  propLogic20 _ _ _ Shared00.fact914 Shared03.fact1077 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1679 : FirstCountableTopology (sp18) :=
  propLogic20 _ _ _ Shared00.fact931 Shared03.fact1085 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1680 : SecondCountableTopology (sp18) :=
  propLogic20 _ _ _ Shared00.fact954 Shared03.fact1084 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1681 : ¬(BaireSpace (sp18)) :=
  propLogic13 _ _ _ Shared00.fact884 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1682 : T0Space (sp18) :=
  propLogic20 _ _ _ Shared00.fact968 Shared03.fact1091 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) (Y := (sp85)))
private theorem fact1683 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic19 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1684 : ¬(T1Space (sp65)) :=
  propLogic19 _ _ _ Shared01.fact1273 («conditional_rule.sum-t1» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1685 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic19 _ _ _ fact1509 («conditional_rule.sum-kc-space» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1686 : ¬(T2Space (sp65)) :=
  propLogic19 _ _ _ fact1507 («conditional_rule.sum-t2» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1687 : ¬(TopologyByExample.DSpace (sp65)) :=
  propLogic19 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1688 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic19 _ _ _ Shared02.fact187 («conditional_rule.sum-well-filtered» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1689 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic19 _ _ _ Shared02.fact188 («conditional_rule.sum-sober» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1690 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic19 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1691 : TopologyByExample.ScottTopologySpace (sp65) :=
  propLogic79 _ _ _ fact1510 Shared03.fact895 («conditional_rule.sum-scott» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1692 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic19 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1693 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic23 _ _ _ Shared03.fact1337 («conditional_rule.sum-c-space» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1694 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic79 _ _ _ Shared03.fact1075 Shared03.fact1357 («conditional_rule.sum-core-compact» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1695 : CompactSpace (sp65) :=
  propLogic79 _ _ _ Shared03.fact1071 Shared03.fact1795 («conditional_rule.sum-compact» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1696 : LocallyCompactSpace (sp65) :=
  propLogic79 _ _ _ Shared03.fact1074 Shared03.fact1356 («conditional_rule.sum-locally-compact» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1697 : ¬(PrespectralSpace (sp65)) :=
  propLogic19 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1698 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic79 _ _ _ Shared02.fact161 Shared03.fact1690 («conditional_rule.sum-coherent» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1699 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic19 _ _ _ Shared02.fact184 («conditional_rule.sum-noetherian» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1700 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic19 _ _ _ fact1511 («conditional_rule.sum-zero-dimensional» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1701 : ¬(Finite (sp65)) :=
  propLogic19 _ _ _ Shared02.fact176 («conditional_rule.sum-finite» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1702 : Countable (sp65) :=
  propLogic79 _ _ _ Shared03.fact1077 Shared03.fact1774 («conditional_rule.sum-countable» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1703 : FirstCountableTopology (sp65) :=
  propLogic79 _ _ _ Shared03.fact1085 Shared03.fact884 («conditional_rule.sum-first-countable» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1704 : SecondCountableTopology (sp65) :=
  propLogic79 _ _ _ Shared03.fact1084 Shared03.fact883 («conditional_rule.sum-second-countable» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1705 : BaireSpace (sp65) :=
  propLogic79 _ _ _ fact1514 Shared03.fact1342 («conditional_rule.sum-baire» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1706 : T0Space (sp65) :=
  propLogic79 _ _ _ Shared03.fact1091 Shared03.fact925 («conditional_rule.sum-t0» (X := (sp85)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1707 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic23 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1708 : ¬(T1Space (sp17)) :=
  propLogic23 _ _ _ Shared01.fact1273 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1709 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic23 _ _ _ fact1509 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1710 : ¬(T2Space (sp17)) :=
  propLogic23 _ _ _ fact1507 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1711 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic23 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1712 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic23 _ _ _ Shared02.fact187 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1713 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic23 _ _ _ Shared02.fact188 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1714 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic23 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1715 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic79 _ _ _ Shared02.fact1599 fact1510 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1716 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic23 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1717 : TopologyByExample.CSpace (sp17) :=
  propLogic79 _ _ _ Shared02.fact1577 Shared03.fact1073 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1718 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic79 _ _ _ Shared02.fact1586 Shared03.fact1075 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1719 : ¬(CompactSpace (sp17)) :=
  propLogic19 _ _ _ Shared02.fact1584 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1720 : LocallyCompactSpace (sp17) :=
  propLogic79 _ _ _ Shared02.fact1594 Shared03.fact1074 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1721 : ¬(PrespectralSpace (sp17)) :=
  propLogic23 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1722 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic19 _ _ _ Shared02.fact1581 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1723 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic23 _ _ _ Shared02.fact184 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1724 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic23 _ _ _ fact1511 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1725 : ¬(Finite (sp17)) :=
  propLogic23 _ _ _ Shared02.fact176 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1726 : Countable (sp17) :=
  propLogic79 _ _ _ Shared02.fact1588 Shared03.fact1077 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1727 : FirstCountableTopology (sp17) :=
  propLogic79 _ _ _ Shared02.fact1591 Shared03.fact1085 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1728 : SecondCountableTopology (sp17) :=
  propLogic79 _ _ _ Shared02.fact1602 Shared03.fact1084 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1729 : ¬(BaireSpace (sp17)) :=
  propLogic19 _ _ _ Shared02.fact1574 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1730 : T0Space (sp17) :=
  propLogic79 _ _ _ Shared02.fact1604 Shared03.fact1091 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) (Y := (sp85)))
private theorem fact1731 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic13 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1732 : ¬(T1Space (sp38)) :=
  propLogic6 _ _ _ Shared03.fact1130 («conditional_rule.sum-t1» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1733 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic6 _ _ _ Shared03.fact1126 («conditional_rule.sum-kc-space» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1734 : ¬(T2Space (sp38)) :=
  propLogic6 _ _ _ Shared03.fact1131 («conditional_rule.sum-t2» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1735 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic13 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1736 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic13 _ _ _ Shared02.fact187 («conditional_rule.sum-well-filtered» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1737 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic13 _ _ _ Shared02.fact188 («conditional_rule.sum-sober» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1738 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic13 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1739 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic20 _ _ _ fact1510 Shared03.fact1127 («conditional_rule.sum-scott» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1740 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic13 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1741 : TopologyByExample.CSpace (sp38) :=
  propLogic20 _ _ _ Shared03.fact1073 Shared03.fact1121 («conditional_rule.sum-c-space» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1742 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic20 _ _ _ Shared03.fact1075 Shared03.fact367 («conditional_rule.sum-core-compact» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1743 : ¬(CompactSpace (sp38)) :=
  propLogic6 _ _ _ Shared03.fact353 («conditional_rule.sum-compact» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1744 : LocallyCompactSpace (sp38) :=
  propLogic20 _ _ _ Shared03.fact1074 Shared03.fact399 («conditional_rule.sum-locally-compact» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1745 : ¬(PrespectralSpace (sp38)) :=
  propLogic13 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1746 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic6 _ _ _ Shared03.fact346 («conditional_rule.sum-coherent» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1747 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic6 _ _ _ Shared03.fact405 («conditional_rule.sum-noetherian» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1748 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic6 _ _ _ Shared03.fact1133 («conditional_rule.sum-zero-dimensional» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1749 : ¬(Finite (sp38)) :=
  propLogic6 _ _ _ Shared03.fact1124 («conditional_rule.sum-finite» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1750 : Countable (sp38) :=
  propLogic20 _ _ _ Shared03.fact1077 Shared03.fact378 («conditional_rule.sum-countable» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1751 : FirstCountableTopology (sp38) :=
  propLogic20 _ _ _ Shared03.fact1085 Shared03.fact1125 («conditional_rule.sum-first-countable» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1752 : SecondCountableTopology (sp38) :=
  propLogic20 _ _ _ Shared03.fact1084 Shared03.fact1128 («conditional_rule.sum-second-countable» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1753 : BaireSpace (sp38) :=
  propLogic20 _ _ _ fact1514 Shared03.fact1120 («conditional_rule.sum-baire» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1754 : T0Space (sp38) :=
  propLogic20 _ _ _ Shared03.fact1091 Shared03.fact430 («conditional_rule.sum-t0» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1755 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic13 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1756 : ¬(T1Space (sp48)) :=
  propLogic13 _ _ _ Shared01.fact1273 («conditional_rule.sum-t1» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1757 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic13 _ _ _ fact1509 («conditional_rule.sum-kc-space» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1758 : ¬(T2Space (sp48)) :=
  propLogic13 _ _ _ fact1507 («conditional_rule.sum-t2» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1759 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic13 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1760 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic13 _ _ _ Shared02.fact187 («conditional_rule.sum-well-filtered» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1761 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic13 _ _ _ Shared02.fact188 («conditional_rule.sum-sober» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1762 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic13 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1763 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic20 _ _ _ fact1510 Shared02.fact1524 («conditional_rule.sum-scott» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1764 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic13 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1765 : TopologyByExample.CSpace (sp48) :=
  propLogic20 _ _ _ Shared03.fact1073 Shared02.fact1499 («conditional_rule.sum-c-space» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1766 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic20 _ _ _ Shared03.fact1075 Shared02.fact1505 («conditional_rule.sum-core-compact» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1767 : ¬(CompactSpace (sp48)) :=
  propLogic6 _ _ _ Shared02.fact1502 («conditional_rule.sum-compact» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1768 : LocallyCompactSpace (sp48) :=
  propLogic20 _ _ _ Shared03.fact1074 Shared02.fact1519 («conditional_rule.sum-locally-compact» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1769 : ¬(PrespectralSpace (sp48)) :=
  propLogic13 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1770 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic20 _ _ _ Shared02.fact161 Shared02.fact1501 («conditional_rule.sum-coherent» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1771 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic13 _ _ _ Shared02.fact184 («conditional_rule.sum-noetherian» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1772 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic13 _ _ _ fact1511 («conditional_rule.sum-zero-dimensional» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1773 : ¬(Finite (sp48)) :=
  propLogic13 _ _ _ Shared02.fact176 («conditional_rule.sum-finite» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1774 : Countable (sp48) :=
  propLogic20 _ _ _ Shared03.fact1077 Shared02.fact1506 («conditional_rule.sum-countable» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1775 : FirstCountableTopology (sp48) :=
  propLogic20 _ _ _ Shared03.fact1085 Shared02.fact1512 («conditional_rule.sum-first-countable» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1776 : SecondCountableTopology (sp48) :=
  propLogic20 _ _ _ Shared03.fact1084 Shared02.fact1527 («conditional_rule.sum-second-countable» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1777 : ¬(BaireSpace (sp48)) :=
  propLogic6 _ _ _ Shared02.fact1494 («conditional_rule.sum-baire» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1778 : T0Space (sp48) :=
  propLogic20 _ _ _ Shared03.fact1091 Shared02.fact1531 («conditional_rule.sum-t0» (X := (sp85)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1779 : ¬(TopologyByExample.TDSpace (sp68)) :=
  propLogic19 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1780 : ¬(T1Space (sp68)) :=
  propLogic23 _ _ _ Shared03.fact709 («conditional_rule.sum-t1» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1781 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic23 _ _ _ Shared03.fact699 («conditional_rule.sum-kc-space» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1782 : ¬(T2Space (sp68)) :=
  propLogic23 _ _ _ Shared03.fact710 («conditional_rule.sum-t2» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1783 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic19 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1784 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic19 _ _ _ Shared02.fact187 («conditional_rule.sum-well-filtered» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1785 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic19 _ _ _ Shared02.fact188 («conditional_rule.sum-sober» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1786 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic19 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1787 : TopologyByExample.ScottTopologySpace (sp68) :=
  propLogic79 _ _ _ fact1510 Shared03.fact703 («conditional_rule.sum-scott» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1788 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic19 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1789 : TopologyByExample.CSpace (sp68) :=
  propLogic79 _ _ _ Shared03.fact1073 Shared03.fact689 («conditional_rule.sum-c-space» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1790 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic79 _ _ _ Shared03.fact1075 Shared03.fact363 («conditional_rule.sum-core-compact» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1791 : ¬(CompactSpace (sp68)) :=
  propLogic23 _ _ _ Shared03.fact352 («conditional_rule.sum-compact» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1792 : LocallyCompactSpace (sp68) :=
  propLogic79 _ _ _ Shared03.fact1074 Shared03.fact362 («conditional_rule.sum-locally-compact» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1793 : ¬(PrespectralSpace (sp68)) :=
  propLogic19 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1794 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic79 _ _ _ Shared02.fact161 Shared03.fact690 («conditional_rule.sum-coherent» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1795 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic23 _ _ _ Shared03.fact404 («conditional_rule.sum-noetherian» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1796 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic23 _ _ _ Shared03.fact698 («conditional_rule.sum-zero-dimensional» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1797 : ¬(Finite (sp68)) :=
  propLogic23 _ _ _ Shared03.fact694 («conditional_rule.sum-finite» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1798 : Countable (sp68) :=
  propLogic79 _ _ _ Shared03.fact1077 Shared03.fact376 («conditional_rule.sum-countable» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1799 : FirstCountableTopology (sp68) :=
  propLogic79 _ _ _ Shared03.fact1085 Shared03.fact695 («conditional_rule.sum-first-countable» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1800 : SecondCountableTopology (sp68) :=
  propLogic79 _ _ _ Shared03.fact1084 Shared03.fact704 («conditional_rule.sum-second-countable» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1801 : BaireSpace (sp68) :=
  propLogic79 _ _ _ fact1514 Shared03.fact687 («conditional_rule.sum-baire» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1802 : T0Space (sp68) :=
  propLogic79 _ _ _ Shared03.fact1091 Shared03.fact428 («conditional_rule.sum-t0» (X := (sp85)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1803 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic13 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1804 : ¬(T1Space (sp49)) :=
  propLogic13 _ _ _ Shared01.fact1273 («conditional_rule.sum-t1» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1805 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic13 _ _ _ fact1509 («conditional_rule.sum-kc-space» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1806 : ¬(T2Space (sp49)) :=
  propLogic13 _ _ _ fact1507 («conditional_rule.sum-t2» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1807 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic13 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1808 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic13 _ _ _ Shared02.fact187 («conditional_rule.sum-well-filtered» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1809 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic13 _ _ _ Shared02.fact188 («conditional_rule.sum-sober» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1810 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic13 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1811 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic20 _ _ _ fact1510 Shared03.fact1611 («conditional_rule.sum-scott» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1812 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic13 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1813 : TopologyByExample.CSpace (sp49) :=
  propLogic20 _ _ _ Shared03.fact1073 Shared03.fact1602 («conditional_rule.sum-c-space» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1814 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic20 _ _ _ Shared03.fact1075 Shared03.fact1605 («conditional_rule.sum-core-compact» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1815 : CompactSpace (sp49) :=
  propLogic20 _ _ _ Shared03.fact1071 Shared03.fact1604 («conditional_rule.sum-compact» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1816 : LocallyCompactSpace (sp49) :=
  propLogic20 _ _ _ Shared03.fact1074 Shared03.fact1609 («conditional_rule.sum-locally-compact» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1817 : ¬(PrespectralSpace (sp49)) :=
  propLogic13 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1818 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic6 _ _ _ Shared03.fact1603 («conditional_rule.sum-coherent» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1819 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic13 _ _ _ Shared02.fact184 («conditional_rule.sum-noetherian» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1820 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic13 _ _ _ fact1511 («conditional_rule.sum-zero-dimensional» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1821 : ¬(Finite (sp49)) :=
  propLogic13 _ _ _ Shared02.fact176 («conditional_rule.sum-finite» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1822 : Countable (sp49) :=
  propLogic20 _ _ _ Shared03.fact1077 Shared03.fact1606 («conditional_rule.sum-countable» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1823 : FirstCountableTopology (sp49) :=
  propLogic20 _ _ _ Shared03.fact1085 Shared03.fact1608 («conditional_rule.sum-first-countable» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1824 : SecondCountableTopology (sp49) :=
  propLogic20 _ _ _ Shared03.fact1084 Shared03.fact1612 («conditional_rule.sum-second-countable» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1825 : ¬(BaireSpace (sp49)) :=
  propLogic6 _ _ _ Shared03.fact1601 («conditional_rule.sum-baire» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1826 : T0Space (sp49) :=
  propLogic20 _ _ _ Shared03.fact1091 Shared03.fact1613 («conditional_rule.sum-t0» (X := (sp85)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact1827 : ¬(TopologyByExample.TDSpace (sp70)) :=
  propLogic19 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1828 : ¬(T1Space (sp70)) :=
  propLogic23 _ _ _ Shared03.fact1184 («conditional_rule.sum-t1» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1829 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic23 _ _ _ Shared03.fact1175 («conditional_rule.sum-kc-space» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1830 : ¬(T2Space (sp70)) :=
  propLogic23 _ _ _ Shared03.fact1186 («conditional_rule.sum-t2» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1831 : ¬(TopologyByExample.DSpace (sp70)) :=
  propLogic19 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1832 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic19 _ _ _ Shared02.fact187 («conditional_rule.sum-well-filtered» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1833 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic19 _ _ _ Shared02.fact188 («conditional_rule.sum-sober» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1834 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic19 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1835 : TopologyByExample.ScottTopologySpace (sp70) :=
  propLogic79 _ _ _ fact1510 Shared03.fact1610 («conditional_rule.sum-scott» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1836 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic19 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1837 : TopologyByExample.CSpace (sp70) :=
  propLogic79 _ _ _ Shared03.fact1073 Shared03.fact897 («conditional_rule.sum-c-space» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1838 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic79 _ _ _ Shared03.fact1075 Shared03.fact1145 («conditional_rule.sum-core-compact» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1839 : CompactSpace (sp70) :=
  propLogic79 _ _ _ Shared03.fact1071 Shared03.fact1140 («conditional_rule.sum-compact» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1840 : LocallyCompactSpace (sp70) :=
  propLogic79 _ _ _ Shared03.fact1074 Shared03.fact1144 («conditional_rule.sum-locally-compact» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1841 : ¬(PrespectralSpace (sp70)) :=
  propLogic19 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1842 : ¬(TopologyByExample.CoherentSpace (sp70)) :=
  propLogic23 _ _ _ Shared03.fact870 («conditional_rule.sum-coherent» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1843 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic23 _ _ _ Shared03.fact1154 («conditional_rule.sum-noetherian» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1844 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic23 _ _ _ Shared03.fact1191 («conditional_rule.sum-zero-dimensional» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1845 : ¬(Finite (sp70)) :=
  propLogic23 _ _ _ Shared02.fact1752 («conditional_rule.sum-finite» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1846 : Countable (sp70) :=
  propLogic79 _ _ _ Shared03.fact1077 Shared03.fact1147 («conditional_rule.sum-countable» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1847 : FirstCountableTopology (sp70) :=
  propLogic79 _ _ _ Shared03.fact1085 Shared03.fact886 («conditional_rule.sum-first-countable» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1848 : SecondCountableTopology (sp70) :=
  propLogic79 _ _ _ Shared03.fact1084 Shared03.fact1157 («conditional_rule.sum-second-countable» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1849 : BaireSpace (sp70) :=
  propLogic79 _ _ _ fact1514 Shared03.fact1136 («conditional_rule.sum-baire» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1850 : T0Space (sp70) :=
  propLogic79 _ _ _ Shared03.fact1091 Shared03.fact927 («conditional_rule.sum-t0» (X := (sp85)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1851 : ¬(TopologyByExample.TDSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1089 («conditional_rule.sum-t-d» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1852 : ¬(T1Space (sp69)) :=
  propLogic23 _ _ _ Shared03.fact975 («conditional_rule.sum-t1» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1853 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic23 _ _ _ Shared03.fact1247 («conditional_rule.sum-kc-space» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1854 : ¬(T2Space (sp69)) :=
  propLogic23 _ _ _ Shared03.fact1250 («conditional_rule.sum-t2» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1855 : ¬(TopologyByExample.DSpace (sp69)) :=
  propLogic23 _ _ _ Shared03.fact179 («conditional_rule.sum-d-space» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1856 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic23 _ _ _ Shared03.fact203 («conditional_rule.sum-well-filtered» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1857 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic23 _ _ _ Shared03.fact204 («conditional_rule.sum-sober» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1858 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1088 («conditional_rule.sum-alexandrov» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1859 : TopologyByExample.ScottTopologySpace (sp69) :=
  propLogic79 _ _ _ fact1510 Shared03.fact1430 («conditional_rule.sum-scott» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1860 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1080 («conditional_rule.sum-b-space» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1861 : TopologyByExample.CSpace (sp69) :=
  propLogic79 _ _ _ Shared03.fact1073 Shared03.fact992 («conditional_rule.sum-c-space» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1862 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic79 _ _ _ Shared03.fact1075 Shared03.fact170 («conditional_rule.sum-core-compact» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1863 : CompactSpace (sp69) :=
  propLogic79 _ _ _ Shared03.fact1071 Shared03.fact238 («conditional_rule.sum-compact» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1864 : LocallyCompactSpace (sp69) :=
  propLogic79 _ _ _ Shared03.fact1074 Shared03.fact169 («conditional_rule.sum-locally-compact» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1865 : ¬(PrespectralSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1079 («conditional_rule.sum-compact-open-basis» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1866 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic79 _ _ _ Shared02.fact161 Shared03.fact1420 («conditional_rule.sum-coherent» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1867 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic19 _ _ _ Shared02.fact184 («conditional_rule.sum-noetherian» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1868 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic23 _ _ _ Shared03.fact1253 («conditional_rule.sum-zero-dimensional» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1869 : ¬(Finite (sp69)) :=
  propLogic23 _ _ _ Shared03.fact253 («conditional_rule.sum-finite» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1870 : Countable (sp69) :=
  propLogic79 _ _ _ Shared03.fact1077 Shared03.fact198 («conditional_rule.sum-countable» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1871 : FirstCountableTopology (sp69) :=
  propLogic79 _ _ _ Shared03.fact1085 Shared03.fact187 («conditional_rule.sum-first-countable» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1872 : SecondCountableTopology (sp69) :=
  propLogic79 _ _ _ Shared03.fact1084 Shared03.fact199 («conditional_rule.sum-second-countable» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1873 : ¬(BaireSpace (sp69)) :=
  propLogic23 _ _ _ Shared03.fact988 («conditional_rule.sum-baire» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1874 : T0Space (sp69) :=
  propLogic79 _ _ _ Shared03.fact1091 Shared03.fact202 («conditional_rule.sum-t0» (X := (sp85)) (Y := (TopologyByExample.NatUpperSpace)))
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
theorem witness37 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨Shared00.fact1909, Shared00.fact1911, fact86, fact87, Shared00.fact1908, fact88, fact89, fact90, fact91, fact92, fact93, Shared00.fact1906, Shared00.fact1905, fact94, fact95, fact96, fact97, fact98, fact99, Shared00.fact1907, fact100, fact101, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (14352 : Nat).testBit i.val) :=
  Core.mk_realises 14352 (dec_false Shared00.fact1909) (dec_false Shared00.fact1911) (dec_false fact86) (dec_false fact87) (dec_true Shared00.fact1908) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_true Shared00.fact1906) (dec_true Shared00.fact1905) (dec_true fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false Shared00.fact1907) (dec_false fact100) (dec_false fact101) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, Shared00.fact1910, realises37⟩
-- 00000000000111100000000: sum(spec-reals, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (30720 : Nat).testBit i.val) :=
  Core.mk_realises 30720 (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_true fact114) (dec_true fact115) (dec_true fact116) (dec_true fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30720 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact126, realises51⟩
-- 00001000000111100000000: sum(spec-reals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (30736 : Nat).testBit i.val) :=
  Core.mk_realises 30736 (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_true fact139) (dec_true fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact150, realises53⟩
-- 00001110000000010000000: sum(rationals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) := ⟨fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (32880 : Nat).testBit i.val) :=
  Core.mk_realises 32880 (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_true fact155) (dec_true fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32880 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact174, realises68⟩
-- 00000000000111111000000: product(nat-upper-alexandrov, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared00.fact1335, Shared00.fact1337, Shared00.fact1329, Shared00.fact1339, Shared00.fact1324, Shared00.fact1340, Shared00.fact1334, Shared00.fact1312, Shared00.fact1332, Shared00.fact1315, Shared00.fact1317, Shared00.fact1322, Shared00.fact1320, Shared00.fact1330, Shared00.fact1321, Shared00.fact1319, Shared00.fact1318, Shared00.fact1343, Shared00.fact1326, Shared00.fact1323, Shared00.fact1327, Shared00.fact1333, Shared00.fact1316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129024 : Nat).testBit i.val) :=
  Core.mk_realises 129024 (dec_false Shared00.fact1335) (dec_false Shared00.fact1337) (dec_false Shared00.fact1329) (dec_false Shared00.fact1339) (dec_false Shared00.fact1324) (dec_false Shared00.fact1340) (dec_false Shared00.fact1334) (dec_false Shared00.fact1312) (dec_false Shared00.fact1332) (dec_false Shared00.fact1315) (dec_false Shared00.fact1317) (dec_true Shared00.fact1322) (dec_true Shared00.fact1320) (dec_true Shared00.fact1330) (dec_true Shared00.fact1321) (dec_true Shared00.fact1319) (dec_true Shared00.fact1318) (dec_false Shared00.fact1343) (dec_false Shared00.fact1326) (dec_false Shared00.fact1323) (dec_false Shared00.fact1327) (dec_false Shared00.fact1333) (dec_false Shared00.fact1316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact1336, realises122⟩
-- 00001000000111111000000: product(cofinite-naturals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared00.fact1216, Shared00.fact1219, Shared00.fact1209, Shared00.fact1220, Shared00.fact1204, Shared00.fact1221, Shared00.fact1214, Shared00.fact1184, Shared00.fact1211, Shared00.fact1185, Shared00.fact1187, Shared00.fact1197, Shared00.fact1192, Shared00.fact1210, Shared00.fact1194, Shared00.fact1190, Shared00.fact1189, Shared00.fact1223, Shared00.fact1205, Shared00.fact1199, Shared00.fact1207, Shared00.fact1213, Shared00.fact1186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129040 : Nat).testBit i.val) :=
  Core.mk_realises 129040 (dec_false Shared00.fact1216) (dec_false Shared00.fact1219) (dec_false Shared00.fact1209) (dec_false Shared00.fact1220) (dec_true Shared00.fact1204) (dec_false Shared00.fact1221) (dec_false Shared00.fact1214) (dec_false Shared00.fact1184) (dec_false Shared00.fact1211) (dec_false Shared00.fact1185) (dec_false Shared00.fact1187) (dec_true Shared00.fact1197) (dec_true Shared00.fact1192) (dec_true Shared00.fact1210) (dec_true Shared00.fact1194) (dec_true Shared00.fact1190) (dec_true Shared00.fact1189) (dec_false Shared00.fact1223) (dec_false Shared00.fact1205) (dec_false Shared00.fact1199) (dec_false Shared00.fact1207) (dec_false Shared00.fact1213) (dec_false Shared00.fact1186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact1217, realises124⟩
-- 00001110000000000000100: sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact175, fact176, fact177, fact178, fact180, fact182, fact184, fact185, fact189, fact191, fact193, fact195, fact197, fact199, fact201, fact203, fact205, fact206, fact207, fact209, fact211, fact213, fact215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  Core.mk_realises 1048688 (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_true fact180) (dec_true fact182) (dec_true fact184) (dec_false fact185) (dec_false fact189) (dec_false fact191) (dec_false fact193) (dec_false fact195) (dec_false fact197) (dec_false fact199) (dec_false fact201) (dec_false fact203) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact209) (dec_true fact211) (dec_false fact213) (dec_false fact215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact217, realises216⟩
-- 11001110000000000000100: product(tangora-connected-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness218 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact218, fact219, fact220, fact221, fact179, fact181, fact183, fact222, fact188, fact190, fact192, fact194, fact196, fact198, fact200, fact202, fact204, fact223, fact224, fact208, fact210, fact212, fact214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises218 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  Core.mk_realises 1048691 (dec_true fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_true fact179) (dec_true fact181) (dec_true fact183) (dec_false fact222) (dec_false fact188) (dec_false fact190) (dec_false fact192) (dec_false fact194) (dec_false fact196) (dec_false fact198) (dec_false fact200) (dec_false fact202) (dec_false fact204) (dec_false fact223) (dec_false fact224) (dec_false fact208) (dec_true fact210) (dec_false fact212) (dec_false fact214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact216, realises218⟩
-- 00001110000010000000100: open-extension(sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness224 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact225, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises224 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  Core.mk_realises 1052784 (dec_false fact225) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact231) (dec_true fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact250, realises224⟩
-- 10001110000010000000100: open-extension(product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness225 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact251, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises225 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  Core.mk_realises 1052785 (dec_true fact251) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_true fact257) (dec_true fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact275, realises225⟩
-- 11111110000000010000100: tangora-connected-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness270 : (TopologyByExample.TDSpace TopologyByExample.Tangora) ∧ (T1Space TopologyByExample.Tangora) ∧ (TopologyByExample.KCSpace TopologyByExample.Tangora) ∧ (T2Space TopologyByExample.Tangora) ∧ (TopologyByExample.DSpace TopologyByExample.Tangora) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Tangora) ∧ (TopologyByExample.SoberSpace TopologyByExample.Tangora) ∧ (¬(AlexandrovDiscrete TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora)) ∧ (¬(CompactSpace TopologyByExample.Tangora)) ∧ (¬(LocallyCompactSpace TopologyByExample.Tangora)) ∧ (¬(PrespectralSpace TopologyByExample.Tangora)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Tangora) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Tangora)) ∧ (¬(Finite TopologyByExample.Tangora)) ∧ (¬(Countable TopologyByExample.Tangora)) ∧ (FirstCountableTopology TopologyByExample.Tangora) ∧ (¬(SecondCountableTopology TopologyByExample.Tangora)) ∧ (¬(BaireSpace TopologyByExample.Tangora)) := ⟨Shared01.fact1921, Shared01.fact1920, Shared01.fact1934, Shared01.fact1933, Shared01.fact1951, Shared01.fact1960, Shared01.fact1945, Shared01.fact1918, Shared01.fact1957, Shared01.fact1923, Shared01.fact1922, Shared01.fact1948, Shared01.fact1938, Shared01.fact1947, Shared01.fact1943, Shared01.fact1935, Shared01.fact1956, Shared01.fact1942, Shared01.fact1953, Shared01.fact1949, Shared01.fact1954, Shared01.fact1958, Shared01.fact1926⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises270 : Core.studyRow (TopologyByExample.Tangora) = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  Core.mk_realises 1081471 (dec_true Shared01.fact1921) (dec_true Shared01.fact1920) (dec_true Shared01.fact1934) (dec_true Shared01.fact1933) (dec_true Shared01.fact1951) (dec_true Shared01.fact1960) (dec_true Shared01.fact1945) (dec_false Shared01.fact1918) (dec_false Shared01.fact1957) (dec_false Shared01.fact1923) (dec_false Shared01.fact1922) (dec_false Shared01.fact1948) (dec_false Shared01.fact1938) (dec_false Shared01.fact1947) (dec_false Shared01.fact1943) (dec_true Shared01.fact1935) (dec_false Shared01.fact1956) (dec_false Shared01.fact1942) (dec_false Shared01.fact1953) (dec_false Shared01.fact1949) (dec_true Shared01.fact1954) (dec_false Shared01.fact1958) (dec_false Shared01.fact1926)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow270 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Tangora), inferInstance, Shared01.fact1959, realises270⟩
-- 10001110000010010000100: open-extension(tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness277 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) := ⟨fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises277 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Tangora)) = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  Core.mk_realises 1085553 (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_true fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow277 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Tangora)), inferInstance, fact299, realises277⟩
-- 00000000000101000000001: closed-extension(sum(real-scott, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness526 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact300, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises526 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  Core.mk_realises 4204544 (dec_false fact300) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow526 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact325, realises526⟩
-- 00000000000111000000001: sum(telophase, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness539 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises539 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  Core.mk_realises 4208640 (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow539 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact349, realises539⟩
-- 00001110000111000000001: product(telophase, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness544 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := ⟨Shared00.fact1419, Shared00.fact1421, Shared00.fact1417, Shared00.fact1423, Shared00.fact1414, Shared00.fact1424, Shared00.fact1418, fact9, fact11, fact13, fact15, fact47, fact350, fact50, fact20, Shared00.fact1412, fact23, fact25, fact27, Shared00.fact1413, fact30, fact32, Shared00.fact1411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises544 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  Core.mk_realises 4208752 (dec_false Shared00.fact1419) (dec_false Shared00.fact1421) (dec_false Shared00.fact1417) (dec_false Shared00.fact1423) (dec_true Shared00.fact1414) (dec_true Shared00.fact1424) (dec_true Shared00.fact1418) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_true fact47) (dec_true fact350) (dec_true fact50) (dec_false fact20) (dec_false Shared00.fact1412) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false Shared00.fact1413) (dec_false fact30) (dec_false fact32) (dec_true Shared00.fact1411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow544 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact1420, realises544⟩
-- 00000000000111100000001: sum(spec-reals, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness565 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises565 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  Core.mk_realises 4225024 (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_true fact362) (dec_true fact363) (dec_true fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow565 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact374, realises565⟩
-- 00001110000111100000001: product(poset-two-zeros, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness570 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) := ⟨Shared03.fact1179, Shared03.fact1185, Shared03.fact1176, Shared03.fact1187, Shared03.fact1172, Shared03.fact1188, Shared03.fact1178, fact376, fact377, fact378, fact379, Shared03.fact1171, fact380, Shared03.fact1177, Shared03.fact1170, Shared03.fact1169, fact381, Shared03.fact1192, fact382, fact383, Shared03.fact1174, fact384, Shared03.fact1168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises570 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  Core.mk_realises 4225136 (dec_false Shared03.fact1179) (dec_false Shared03.fact1185) (dec_false Shared03.fact1176) (dec_false Shared03.fact1187) (dec_true Shared03.fact1172) (dec_true Shared03.fact1188) (dec_true Shared03.fact1178) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_true Shared03.fact1171) (dec_true fact380) (dec_true Shared03.fact1177) (dec_true Shared03.fact1170) (dec_false Shared03.fact1169) (dec_false fact381) (dec_false Shared03.fact1192) (dec_false fact382) (dec_false fact383) (dec_false Shared03.fact1174) (dec_false fact384) (dec_true Shared03.fact1168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow570 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared03.fact1180, realises570⟩
-- 00000000000111111000001: product(closed-ray-omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness659 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) := ⟨Shared01.fact967, Shared01.fact970, Shared01.fact961, Shared01.fact972, Shared01.fact955, Shared01.fact973, Shared01.fact965, Shared01.fact935, Shared01.fact963, Shared01.fact938, Shared01.fact945, Shared01.fact952, Shared01.fact949, Shared01.fact962, Shared01.fact950, Shared01.fact947, Shared01.fact946, Shared01.fact977, Shared01.fact958, Shared01.fact954, Shared01.fact959, Shared01.fact964, Shared01.fact944⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises659 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  Core.mk_realises 4323328 (dec_false Shared01.fact967) (dec_false Shared01.fact970) (dec_false Shared01.fact961) (dec_false Shared01.fact972) (dec_false Shared01.fact955) (dec_false Shared01.fact973) (dec_false Shared01.fact965) (dec_false Shared01.fact935) (dec_false Shared01.fact963) (dec_false Shared01.fact938) (dec_false Shared01.fact945) (dec_true Shared01.fact952) (dec_true Shared01.fact949) (dec_true Shared01.fact962) (dec_true Shared01.fact950) (dec_true Shared01.fact947) (dec_true Shared01.fact946) (dec_false Shared01.fact977) (dec_false Shared01.fact958) (dec_false Shared01.fact954) (dec_false Shared01.fact959) (dec_false Shared01.fact964) (dec_true Shared01.fact944)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow659 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared01.fact969, realises659⟩
-- 00001110000111111000001: spec-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness664 : (¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T1Space TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T2Space TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace) ∧ (CompactSpace TopologyByExample.SpecRealSpace) ∧ (LocallyCompactSpace TopologyByExample.SpecRealSpace) ∧ (PrespectralSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace)) ∧ (¬(Finite TopologyByExample.SpecRealSpace)) ∧ (¬(Countable TopologyByExample.SpecRealSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.SpecRealSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.SpecRealSpace)) ∧ (BaireSpace TopologyByExample.SpecRealSpace) := ⟨Shared03.fact505, Shared03.fact1115, Shared00.fact1416, Shared00.fact1422, Shared03.fact477, Shared03.fact476, Shared03.fact475, Shared01.fact933, Shared00.fact1331, Shared01.fact937, Shared01.fact936, Shared03.fact467, Shared03.fact1100, Shared03.fact466, Shared03.fact465, Shared00.fact1444, Shared03.fact464, Shared00.fact1446, Shared00.fact1415, Shared00.fact1198, Shared03.fact1173, Shared00.fact1212, Shared00.fact1443⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises664 : Core.studyRow (TopologyByExample.SpecRealSpace) = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  Core.mk_realises 4323440 (dec_false Shared03.fact505) (dec_false Shared03.fact1115) (dec_false Shared00.fact1416) (dec_false Shared00.fact1422) (dec_true Shared03.fact477) (dec_true Shared03.fact476) (dec_true Shared03.fact475) (dec_false Shared01.fact933) (dec_false Shared00.fact1331) (dec_false Shared01.fact937) (dec_false Shared01.fact936) (dec_true Shared03.fact467) (dec_true Shared03.fact1100) (dec_true Shared03.fact466) (dec_true Shared03.fact465) (dec_true Shared00.fact1444) (dec_true Shared03.fact464) (dec_false Shared00.fact1446) (dec_false Shared00.fact1415) (dec_false Shared00.fact1198) (dec_false Shared03.fact1173) (dec_false Shared00.fact1212) (dec_true Shared00.fact1443)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow664 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SpecRealSpace), inferInstance, Shared03.fact474, realises664⟩
-- 00001110100000010000110: smyth-powerdomain-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1117 : (¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T1Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T2Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Finite (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Countable (TopologyByExample.SmythPowerdomain ℚ))) ∧ (FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ))) := ⟨Shared03.fact319, Shared01.fact1296, Shared01.fact1298, Shared01.fact1300, Shared03.fact307, Shared03.fact306, Shared03.fact305, Shared03.fact287, Shared03.fact316, Shared03.fact292, Shared03.fact291, Shared03.fact289, Shared03.fact298, Shared03.fact290, Shared03.fact300, Shared03.fact296, Shared03.fact314, Shared01.fact1302, Shared03.fact309, Shared03.fact286, Shared02.fact129, Shared03.fact285, Shared03.fact1562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1117 : Core.studyRow (TopologyByExample.SmythPowerdomain ℚ) = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  Core.mk_realises 3178864 (dec_false Shared03.fact319) (dec_false Shared01.fact1296) (dec_false Shared01.fact1298) (dec_false Shared01.fact1300) (dec_true Shared03.fact307) (dec_true Shared03.fact306) (dec_true Shared03.fact305) (dec_false Shared03.fact287) (dec_true Shared03.fact316) (dec_false Shared03.fact292) (dec_false Shared03.fact291) (dec_false Shared03.fact289) (dec_false Shared03.fact298) (dec_false Shared03.fact290) (dec_false Shared03.fact300) (dec_true Shared03.fact296) (dec_false Shared03.fact314) (dec_false Shared01.fact1302) (dec_false Shared03.fact309) (dec_false Shared03.fact286) (dec_true Shared02.fact129) (dec_true Shared03.fact285) (dec_false Shared03.fact1562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SmythPowerdomain ℚ), inferInstance, Shared03.fact283, realises1117⟩
-- 00001110100000010000111: closed-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1120 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) := ⟨Shared03.fact320, Shared03.fact322, Shared03.fact312, Shared03.fact323, Shared03.fact308, Shared03.fact324, Shared03.fact318, Shared03.fact288, Shared03.fact317, Shared03.fact293, Shared03.fact295, Shared03.fact302, Shared03.fact299, Shared03.fact313, Shared03.fact301, Shared03.fact297, Shared03.fact315, Shared03.fact325, Shared03.fact310, Shared03.fact303, fact385, fact386, Shared03.fact294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1120 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  Core.mk_realises 7373168 (dec_false Shared03.fact320) (dec_false Shared03.fact322) (dec_false Shared03.fact312) (dec_false Shared03.fact323) (dec_true Shared03.fact308) (dec_true Shared03.fact324) (dec_true Shared03.fact318) (dec_false Shared03.fact288) (dec_true Shared03.fact317) (dec_false Shared03.fact293) (dec_false Shared03.fact295) (dec_false Shared03.fact302) (dec_false Shared03.fact299) (dec_false Shared03.fact313) (dec_false Shared03.fact301) (dec_true Shared03.fact297) (dec_false Shared03.fact315) (dec_false Shared03.fact325) (dec_false Shared03.fact310) (dec_false Shared03.fact303) (dec_true fact385) (dec_true fact386) (dec_true Shared03.fact294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, Shared03.fact321, realises1120⟩
-- 00001110100010010000110: open-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1121 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨Shared02.fact138, Shared00.fact865, Shared00.fact855, Shared00.fact866, Shared02.fact123, Shared02.fact152, Shared02.fact147, Shared02.fact90, Shared02.fact145, Shared02.fact99, Shared02.fact102, Shared02.fact115, Shared02.fact108, Shared02.fact143, Shared02.fact111, Shared02.fact106, Shared02.fact133, Shared00.fact869, Shared02.fact127, Shared02.fact117, Shared02.fact130, fact387, Shared00.fact834⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1121 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  Core.mk_realises 3182960 (dec_false Shared02.fact138) (dec_false Shared00.fact865) (dec_false Shared00.fact855) (dec_false Shared00.fact866) (dec_true Shared02.fact123) (dec_true Shared02.fact152) (dec_true Shared02.fact147) (dec_false Shared02.fact90) (dec_true Shared02.fact145) (dec_false Shared02.fact99) (dec_false Shared02.fact102) (dec_false Shared02.fact115) (dec_true Shared02.fact108) (dec_false Shared02.fact143) (dec_false Shared02.fact111) (dec_true Shared02.fact106) (dec_false Shared02.fact133) (dec_false Shared00.fact869) (dec_false Shared02.fact127) (dec_false Shared02.fact117) (dec_true Shared02.fact130) (dec_true fact387) (dec_false Shared00.fact834)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, Shared02.fact149, realises1121⟩
-- 00001110100010010000111: closed-extension(open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1122 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨Shared02.fact139, Shared02.fact140, Shared02.fact142, Shared02.fact151, Shared02.fact124, Shared02.fact153, Shared02.fact148, Shared02.fact91, Shared02.fact146, Shared02.fact100, Shared02.fact103, Shared02.fact116, Shared02.fact109, Shared02.fact144, Shared02.fact112, Shared02.fact107, Shared02.fact134, Shared02.fact154, Shared02.fact128, Shared02.fact118, Shared02.fact131, fact388, Shared02.fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1122 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  Core.mk_realises 7377264 (dec_false Shared02.fact139) (dec_false Shared02.fact140) (dec_false Shared02.fact142) (dec_false Shared02.fact151) (dec_true Shared02.fact124) (dec_true Shared02.fact153) (dec_true Shared02.fact148) (dec_false Shared02.fact91) (dec_true Shared02.fact146) (dec_false Shared02.fact100) (dec_false Shared02.fact103) (dec_false Shared02.fact116) (dec_true Shared02.fact109) (dec_false Shared02.fact144) (dec_false Shared02.fact112) (dec_true Shared02.fact107) (dec_false Shared02.fact134) (dec_false Shared02.fact154) (dec_false Shared02.fact128) (dec_false Shared02.fact118) (dec_true Shared02.fact131) (dec_true fact388) (dec_true Shared02.fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, Shared02.fact150, realises1122⟩
-- 00000000000111000001000: product(product(almost-disjoint-noetherian-nat, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1127 : (¬(TopologyByExample.TDSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨Shared01.fact1250, Shared01.fact1254, fact393, fact394, Shared01.fact1246, fact396, fact398, fact400, fact402, fact404, fact406, Shared01.fact1236, Shared01.fact1231, fact408, fact410, fact411, fact412, fact413, fact414, Shared01.fact1239, fact416, fact418, fact420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1127 : Core.studyRow (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (538624 : Nat).testBit i.val) :=
  Core.mk_realises 538624 (dec_false Shared01.fact1250) (dec_false Shared01.fact1254) (dec_false fact393) (dec_false fact394) (dec_false Shared01.fact1246) (dec_false fact396) (dec_false fact398) (dec_false fact400) (dec_false fact402) (dec_false fact404) (dec_false fact406) (dec_true Shared01.fact1236) (dec_true Shared01.fact1231) (dec_true fact408) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_true Shared01.fact1239) (dec_false fact416) (dec_false fact418) (dec_false fact420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared01.fact1253, realises1127⟩
-- 00000000000111000001110: product(product(cofinite-naturals, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1128 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨Shared03.fact1200, Shared03.fact1202, fact423, fact424, Shared03.fact1197, fact426, fact428, fact430, fact432, fact434, fact436, Shared03.fact1194, Shared03.fact1193, fact438, fact440, fact441, fact442, fact443, fact444, Shared03.fact1195, Shared03.fact1198, Shared03.fact1199, fact446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1128 : Core.studyRow (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  Core.mk_realises 3684352 (dec_false Shared03.fact1200) (dec_false Shared03.fact1202) (dec_false fact423) (dec_false fact424) (dec_false Shared03.fact1197) (dec_false fact426) (dec_false fact428) (dec_false fact430) (dec_false fact432) (dec_false fact434) (dec_false fact436) (dec_true Shared03.fact1194) (dec_true Shared03.fact1193) (dec_true fact438) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_true Shared03.fact1195) (dec_true Shared03.fact1198) (dec_true Shared03.fact1199) (dec_false fact446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared03.fact1201, realises1128⟩
-- 00000000000111000001111: sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨Shared02.fact1823, Shared00.fact1551, fact447, fact448, Shared02.fact1816, fact449, fact450, fact451, fact452, fact453, fact454, Shared03.fact1312, Shared03.fact1307, fact455, fact456, fact457, fact458, fact459, fact460, Shared03.fact1317, Shared02.fact1819, Shared02.fact1821, Shared03.fact1302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1129 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  Core.mk_realises 7878656 (dec_false Shared02.fact1823) (dec_false Shared00.fact1551) (dec_false fact447) (dec_false fact448) (dec_false Shared02.fact1816) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true Shared03.fact1312) (dec_true Shared03.fact1307) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_true Shared03.fact1317) (dec_true Shared02.fact1819) (dec_true Shared02.fact1821) (dec_true Shared03.fact1302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, Shared03.fact1328, realises1129⟩
-- 00000000000111010001000: sum(almost-disjoint-noetherian-nat, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1130 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1130 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (571392 : Nat).testBit i.val) :=
  Core.mk_realises 571392 (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_true fact473) (dec_true fact474) (dec_false fact475) (dec_true fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_true fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (571392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact484, realises1130⟩
-- 00000000000111010001110: sum(cofinite-naturals, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1131 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1131 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  Core.mk_realises 3717120 (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact496) (dec_true fact497) (dec_true fact498) (dec_false fact499) (dec_true fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_true fact504) (dec_true fact505) (dec_true fact506) (dec_false fact507)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact508, realises1131⟩
-- 00000000100000010000110: sum(nat-two-tops-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1136 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3178752 : Nat).testBit i.val) :=
  Core.mk_realises 3178752 (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_true fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_true fact529) (dec_true fact530) (dec_false fact531)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact532, realises1136⟩
-- 00001110100000000000110: sum(non-coherent-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1138 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1138 : Core.studyRow ((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3146096 : Nat).testBit i.val) :=
  Core.mk_realises 3146096 (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_true fact537) (dec_true fact538) (dec_true fact539) (dec_false fact540) (dec_true fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_true fact554) (dec_true fact555) (dec_false fact556)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3146096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact557, realises1138⟩
-- 00001110100000010000000: sum(omega-one-succ-scott, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1139 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact558, fact559, fact560, fact561, Shared03.fact1568, Shared03.fact1573, fact562, fact563, Shared03.fact1569, fact564, fact565, fact566, Shared03.fact1565, fact567, fact568, Shared03.fact1564, fact569, fact570, fact571, Shared03.fact1567, fact572, fact573, Shared03.fact1563⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1139 : Core.studyRow ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (33136 : Nat).testBit i.val) :=
  Core.mk_realises 33136 (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true Shared03.fact1568) (dec_true Shared03.fact1573) (dec_true fact562) (dec_false fact563) (dec_true Shared03.fact1569) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false Shared03.fact1565) (dec_false fact567) (dec_false fact568) (dec_true Shared03.fact1564) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false Shared03.fact1567) (dec_false fact572) (dec_false fact573) (dec_false Shared03.fact1563)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (33136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, Shared03.fact1570, realises1139⟩
-- 11001000000100000000000: product(sum(line-two-origins, t1-core-compact-non-locally-compact), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1141 : (TopologyByExample.TDSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact577, fact579, fact582, fact583, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact595, fact597, fact600, fact602, fact604, fact606, fact607, fact608, fact610, fact613, fact616, fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1141 : Core.studyRow (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (2067 : Nat).testBit i.val) :=
  Core.mk_realises 2067 (dec_true fact577) (dec_true fact579) (dec_false fact582) (dec_false fact583) (dec_true fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_true fact595) (dec_false fact597) (dec_false fact600) (dec_false fact602) (dec_false fact604) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact610) (dec_false fact613) (dec_false fact616) (dec_false fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2067 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact620, realises1141⟩
-- 00000000000101000001001: sum(closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨Shared02.fact1448, Shared02.fact1457, fact621, fact622, Shared02.fact1445, fact623, fact624, fact625, fact626, fact627, fact628, Shared02.fact1435, fact629, fact630, fact631, fact632, fact633, fact634, fact635, Shared02.fact1441, fact636, fact637, Shared02.fact1429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1143 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  Core.mk_realises 4728832 (dec_false Shared02.fact1448) (dec_false Shared02.fact1457) (dec_false fact621) (dec_false fact622) (dec_false Shared02.fact1445) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_true Shared02.fact1435) (dec_false fact629) (dec_true fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_true Shared02.fact1441) (dec_false fact636) (dec_false fact637) (dec_true Shared02.fact1429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, Shared02.fact1454, realises1143⟩
-- 00000000000101000001111: sum(sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1144 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared02.fact1824, Shared02.fact1826, fact638, fact639, Shared02.fact1817, fact640, fact641, fact642, fact643, fact644, fact645, Shared02.fact1814, fact646, fact647, fact648, fact649, fact650, fact651, fact652, Shared02.fact1815, Shared02.fact1820, Shared02.fact1822, Shared02.fact1813⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1144 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  Core.mk_realises 7874560 (dec_false Shared02.fact1824) (dec_false Shared02.fact1826) (dec_false fact638) (dec_false fact639) (dec_false Shared02.fact1817) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_true Shared02.fact1814) (dec_false fact646) (dec_true fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_true Shared02.fact1815) (dec_true Shared02.fact1820) (dec_true Shared02.fact1822) (dec_true Shared02.fact1813)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared02.fact1825, realises1144⟩
-- 00000000000111000001001: sum(closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1146 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨Shared03.fact1324, Shared03.fact1333, fact653, fact654, Shared03.fact1321, fact655, fact656, fact657, fact658, fact659, fact660, Shared03.fact1313, Shared03.fact1308, fact661, fact662, fact663, fact664, fact665, fact666, Shared03.fact1318, fact667, fact668, Shared03.fact1303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1146 : Core.studyRow ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  Core.mk_realises 4732928 (dec_false Shared03.fact1324) (dec_false Shared03.fact1333) (dec_false fact653) (dec_false fact654) (dec_false Shared03.fact1321) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true Shared03.fact1313) (dec_true Shared03.fact1308) (dec_true fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true Shared03.fact1318) (dec_false fact667) (dec_false fact668) (dec_true Shared03.fact1303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, Shared03.fact1329, realises1146⟩
-- 00000000100000000000101: sum(sum(sum(discrete-reals, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1155 : (¬(TopologyByExample.TDSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1155 : Core.studyRow ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (5243136 : Nat).testBit i.val) :=
  Core.mk_realises 5243136 (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_true fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_true fact689) (dec_false fact690) (dec_true fact691)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5243136 : Nat).testBit i.val) :=
  ⟨((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact692, realises1155⟩
-- 00000000100000000000110: sum(sum(nat-two-tops-alexandrov, smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1156 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1156 : Core.studyRow (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3145984 : Nat).testBit i.val) :=
  Core.mk_realises 3145984 (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_true fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_true fact713) (dec_true fact714) (dec_false fact715)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145984 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact716, realises1156⟩
-- 00000000100000000000111: sum(sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1157 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1157 : Core.studyRow ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7340288 : Nat).testBit i.val) :=
  Core.mk_realises 7340288 (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_true fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737) (dec_true fact738) (dec_true fact739)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340288 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact740, realises1157⟩
-- 00000000100000010000101: sum(sum(sum(discrete-reals, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov)), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1158 : (¬(TopologyByExample.TDSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1158 : Core.studyRow ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (5275904 : Nat).testBit i.val) :=
  Core.mk_realises 5275904 (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_true fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_false fact762) (dec_true fact763)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275904 : Nat).testBit i.val) :=
  ⟨((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact764, realises1158⟩
-- 00000000100000010000111: sum(sum(sum(khalimsky-line, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov)), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1159 : (¬(TopologyByExample.TDSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1159 : Core.studyRow ((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7373056 : Nat).testBit i.val) :=
  Core.mk_realises 7373056 (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785) (dec_true fact786) (dec_true fact787)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7373056 : Nat).testBit i.val) :=
  ⟨((((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact788, realises1159⟩
-- 00000000100010000000100: sum(open-extension(sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1160 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1160 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (1052928 : Nat).testBit i.val) :=
  Core.mk_realises 1052928 (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_true fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_true fact809) (dec_false fact810) (dec_false fact811)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact812, realises1160⟩
-- 00000000100010000000110: sum(open-extension(sum(real-scott, sum(poset-two-zeros, two-chains-top-scott))), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1162 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1162 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (3150080 : Nat).testBit i.val) :=
  Core.mk_realises 3150080 (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_true fact833) (dec_true fact834) (dec_false fact835)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3150080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact836, realises1162⟩
-- 00000000100010000000111: sum(sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1163 : (¬(TopologyByExample.TDSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (SecondCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1163 : Core.studyRow (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (7344384 : Nat).testBit i.val) :=
  Core.mk_realises 7344384 (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_true fact857) (dec_true fact858) (dec_true fact859)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344384 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact860, realises1163⟩
-- 00000000100010010000100: sum(open-extension(sum(either-or, sum(real-scott, two-chains-top-scott))), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1164 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1164 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (1085696 : Nat).testBit i.val) :=
  Core.mk_realises 1085696 (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_true fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_true fact881) (dec_false fact882) (dec_false fact883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact884, realises1164⟩
-- 00000000100010010000110: sum(open-extension(sum(real-scott, two-chains-top-scott)), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1166 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1166 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (3182848 : Nat).testBit i.val) :=
  Core.mk_realises 3182848 (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_true fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_true fact897) (dec_false fact898) (dec_false fact899) (dec_true fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_true fact905) (dec_true fact906) (dec_false fact907)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact908, realises1166⟩
-- 00000000100010010000111: sum(sum(unit-interval-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov)), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1167 : (¬(TopologyByExample.TDSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (SecondCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1167 : Core.studyRow (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (7377152 : Nat).testBit i.val) :=
  Core.mk_realises 7377152 (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_true fact921) (dec_false fact922) (dec_false fact923) (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929) (dec_true fact930) (dec_true fact931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377152 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact932, realises1167⟩
-- 00001000000100000000000: sum(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)), product(sum(line-two-origins, t1-core-compact-non-locally-compact), almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1168 : (¬(TopologyByExample.TDSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1168 : Core.studyRow (((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (2064 : Nat).testBit i.val) :=
  Core.mk_realises 2064 (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_true fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2064 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact956, realises1168⟩
-- 00001110100000000000000: sum(sum(omega-one-succ-scott, smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1170 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1170 : Core.studyRow (((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (368 : Nat).testBit i.val) :=
  Core.mk_realises 368 (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_true fact961) (dec_true fact962) (dec_true fact963) (dec_false fact964) (dec_true fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (368 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact980, realises1170⟩
-- 00001110100000000000100: sum(sum(non-coherent-alexandrov, smyth-powerdomain-rationals), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1172 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(CompactSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(BaireSpace (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) := ⟨fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1172 : Core.studyRow (((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (1048944 : Nat).testBit i.val) :=
  Core.mk_realises 1048944 (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985) (dec_true fact986) (dec_true fact987) (dec_false fact988) (dec_true fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_true fact1001) (dec_false fact1002) (dec_false fact1003)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048944 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NonCoherentAlexandrovSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1004, realises1172⟩
-- 00001110100000000000101: sum(closed-extension(smyth-powerdomain-rationals), product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1173 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1173 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5243248 : Nat).testBit i.val) :=
  Core.mk_realises 5243248 (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_true fact1009) (dec_true fact1010) (dec_true fact1011) (dec_false fact1012) (dec_true fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_true fact1025) (dec_false fact1026) (dec_true fact1027)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5243248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1028, realises1173⟩
-- 00001110100000000000111: sum(closed-extension(smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1174 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1174 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7340400 : Nat).testBit i.val) :=
  Core.mk_realises 7340400 (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_true fact1034) (dec_true fact1035) (dec_false fact1036) (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_true fact1049) (dec_true fact1050) (dec_true fact1051)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1052, realises1174⟩
-- 00001110100000010000001: sum(closed-extension(smyth-powerdomain-rationals), omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1175 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1053, fact1054, fact1055, fact1056, Shared00.fact1563, Shared00.fact1570, fact1057, fact1058, Shared00.fact1566, fact1059, fact1060, fact1061, Shared00.fact1559, fact1062, fact1063, Shared00.fact1557, fact1064, fact1065, fact1066, Shared00.fact1561, fact1067, fact1068, Shared00.fact1554⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1175 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4227440 : Nat).testBit i.val) :=
  Core.mk_realises 4227440 (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_true Shared00.fact1563) (dec_true Shared00.fact1570) (dec_true fact1057) (dec_false fact1058) (dec_true Shared00.fact1566) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false Shared00.fact1559) (dec_false fact1062) (dec_false fact1063) (dec_true Shared00.fact1557) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false Shared00.fact1561) (dec_false fact1067) (dec_false fact1068) (dec_true Shared00.fact1554)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227440 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, Shared00.fact1568, realises1175⟩
-- 00001110100000010000101: sum(closed-extension(smyth-powerdomain-rationals), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1176 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) := ⟨fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1176 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (5276016 : Nat).testBit i.val) :=
  Core.mk_realises 5276016 (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073) (dec_true fact1074) (dec_true fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089) (dec_false fact1090) (dec_true fact1091)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5276016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1092, realises1176⟩
-- 00001110100010000000100: sum(open-extension(smyth-powerdomain-rationals), product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1179 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1179 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1053040 : Nat).testBit i.val) :=
  Core.mk_realises 1053040 (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact1097) (dec_true fact1098) (dec_true fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_true fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113) (dec_false fact1114) (dec_false fact1115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1053040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1116, realises1179⟩
-- 00001110100010000000101: sum(closed-extension(open-extension(smyth-powerdomain-rationals)), product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1180 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1180 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5247344 : Nat).testBit i.val) :=
  Core.mk_realises 5247344 (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_true fact1121) (dec_true fact1122) (dec_true fact1123) (dec_false fact1124) (dec_true fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_true fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_false fact1138) (dec_true fact1139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1140, realises1180⟩
-- 00001110100010000000110: sum(open-extension(smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1181 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1181 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3150192 : Nat).testBit i.val) :=
  Core.mk_realises 3150192 (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_true fact1145) (dec_true fact1146) (dec_true fact1147) (dec_false fact1148) (dec_true fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_true fact1161) (dec_true fact1162) (dec_false fact1163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3150192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1164, realises1181⟩
-- 00001110100010000000111: sum(closed-extension(open-extension(smyth-powerdomain-rationals)), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1182 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1182 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7344496 : Nat).testBit i.val) :=
  Core.mk_realises 7344496 (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169) (dec_true fact1170) (dec_true fact1171) (dec_false fact1172) (dec_true fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185) (dec_true fact1186) (dec_true fact1187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1188, realises1182⟩
-- 00001110100010010000000: sum(open-extension(smyth-powerdomain-rationals), omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1183 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1189, fact1190, fact1191, fact1192, Shared00.fact1810, Shared00.fact1813, fact1193, fact1194, Shared00.fact1811, fact1195, fact1196, fact1197, Shared00.fact1808, fact1198, fact1199, Shared00.fact1807, fact1200, fact1201, fact1202, Shared00.fact1809, fact1203, fact1204, Shared00.fact1806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1183 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (37232 : Nat).testBit i.val) :=
  Core.mk_realises 37232 (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_true Shared00.fact1810) (dec_true Shared00.fact1813) (dec_true fact1193) (dec_false fact1194) (dec_true Shared00.fact1811) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true Shared00.fact1808) (dec_false fact1198) (dec_false fact1199) (dec_true Shared00.fact1807) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false Shared00.fact1809) (dec_false fact1203) (dec_false fact1204) (dec_false Shared00.fact1806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (37232 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, Shared00.fact1812, realises1183⟩
-- 00001110100010010000100: sum(open-extension(smyth-powerdomain-rationals), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1185 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) := ⟨fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1185 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (1085808 : Nat).testBit i.val) :=
  Core.mk_realises 1085808 (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1209) (dec_true fact1210) (dec_true fact1211) (dec_false fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact1225) (dec_false fact1226) (dec_false fact1227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1228, realises1185⟩
-- 00001110100010010000101: sum(closed-extension(open-extension(smyth-powerdomain-rationals)), either-or)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1186 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) := ⟨fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1186 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) = (fun i ↦ (5280112 : Nat).testBit i.val) :=
  Core.mk_realises 5280112 (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_true fact1233) (dec_true fact1234) (dec_true fact1235) (dec_false fact1236) (dec_true fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_false fact1250) (dec_true fact1251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5280112 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ⊕ (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)), inferInstance, fact1252, realises1186⟩
-- 10000000000100000000000: sum(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)), product(sum(line-two-origins, t1-core-compact-non-locally-compact), almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1187 : (TopologyByExample.TDSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.DSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1187 : Core.studyRow (((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (2049 : Nat).testBit i.val) :=
  Core.mk_realises 2049 (dec_true fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2049 : Nat).testBit i.val) :=
  ⟨(((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1276, realises1187⟩
-- 10001000000100000000000: sum(sum(plane, product(poset-two-zeros, almost-disjoint-noetherian-nat)), product(sum(line-two-origins, t1-core-compact-non-locally-compact), almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1188 : (TopologyByExample.TDSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1188 : Core.studyRow (((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (2065 : Nat).testBit i.val) :=
  Core.mk_realises 2065 (dec_true fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2065 : Nat).testBit i.val) :=
  ⟨(((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) ⊕ (((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenProblemLiteratureSpaces.T1CoreCompactNonLocallyCompact)) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1300, realises1188⟩
-- 00001000100000000000110: scale-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1249 : (¬(TopologyByExample.TDSpace TopologyByExample.ScaleDcpo)) ∧ (¬(T1Space TopologyByExample.ScaleDcpo)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.ScaleDcpo)) ∧ (¬(T2Space TopologyByExample.ScaleDcpo)) ∧ (TopologyByExample.DSpace TopologyByExample.ScaleDcpo) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.ScaleDcpo)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.ScaleDcpo)) ∧ (¬(AlexandrovDiscrete TopologyByExample.ScaleDcpo)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.ScaleDcpo) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ScaleDcpo)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ScaleDcpo)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ScaleDcpo)) ∧ (¬(CompactSpace TopologyByExample.ScaleDcpo)) ∧ (¬(LocallyCompactSpace TopologyByExample.ScaleDcpo)) ∧ (¬(PrespectralSpace TopologyByExample.ScaleDcpo)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.ScaleDcpo)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ScaleDcpo)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ScaleDcpo)) ∧ (¬(Finite TopologyByExample.ScaleDcpo)) ∧ (¬(Countable TopologyByExample.ScaleDcpo)) ∧ (FirstCountableTopology TopologyByExample.ScaleDcpo) ∧ (SecondCountableTopology TopologyByExample.ScaleDcpo) ∧ (¬(BaireSpace TopologyByExample.ScaleDcpo)) := ⟨fact1307, fact1308, fact1310, fact1312, fact1302, fact1314, fact1311, fact1306, fact1301, fact1316, fact1315, fact1317, fact1318, fact1319, fact1320, fact1309, fact1321, fact1326, fact1327, fact1305, fact1313, fact1304, fact1328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1249 : Core.studyRow (TopologyByExample.ScaleDcpo) = (fun i ↦ (3146000 : Nat).testBit i.val) :=
  Core.mk_realises 3146000 (dec_false fact1307) (dec_false fact1308) (dec_false fact1310) (dec_false fact1312) (dec_true fact1302) (dec_false fact1314) (dec_false fact1311) (dec_false fact1306) (dec_true fact1301) (dec_false fact1316) (dec_false fact1315) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1309) (dec_false fact1321) (dec_false fact1326) (dec_false fact1327) (dec_false fact1305) (dec_true fact1313) (dec_true fact1304) (dec_false fact1328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1249 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3146000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ScaleDcpo), inferInstance, fact1303, realises1249⟩
-- 00001000100010000000110: open-extension(scale-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1250 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)))) := ⟨fact1329, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1250 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)) = (fun i ↦ (3150096 : Nat).testBit i.val) :=
  Core.mk_realises 3150096 (dec_false fact1329) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_true fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_true fact1350) (dec_true fact1351) (dec_false fact1352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1250 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3150096 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ScaleDcpo)), inferInstance, fact1353, realises1250⟩
-- 00001000100000000000100: sum(scale-dcpo, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1251 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(BaireSpace ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) := ⟨fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1251 : Core.studyRow ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (1048848 : Nat).testBit i.val) :=
  Core.mk_realises 1048848 (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_true fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_false fact1375) (dec_false fact1376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1251 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048848 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1377, realises1251⟩
-- 00001000100010000000100: open-extension(sum(scale-dcpo, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1252 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))))) := ⟨fact1378, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1252 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))) = (fun i ↦ (1052944 : Nat).testBit i.val) :=
  Core.mk_realises 1052944 (dec_false fact1378) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_true fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_true fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_false fact1400) (dec_false fact1401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1252 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.ScaleDcpo) ⊕ (WithDiscreteTopology ℝ))), inferInstance, fact1402, realises1252⟩
-- 00001000100000000000111: closed-extension(scale-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1253 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))) := ⟨fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1253 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) = (fun i ↦ (7340304 : Nat).testBit i.val) :=
  Core.mk_realises 7340304 (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_true fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_true fact1424) (dec_true fact1425)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1253 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340304 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)), inferInstance, fact1426, realises1253⟩
-- 00001000100010000000111: open-extension(closed-extension(scale-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1254 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) := ⟨fact1427, fact1428, fact1430, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1429, fact1447, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1254 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))) = (fun i ↦ (7344400 : Nat).testBit i.val) :=
  Core.mk_realises 7344400 (dec_false fact1427) (dec_false fact1428) (dec_false fact1430) (dec_false fact1435) (dec_true fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1429) (dec_false fact1447) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_true fact1453) (dec_true fact1454) (dec_true fact1455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344400 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))), inferInstance, fact1456, realises1254⟩
-- 00001000100000000000101: sum(closed-extension(scale-dcpo), discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1255 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1255 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5243152 : Nat).testBit i.val) :=
  Core.mk_realises 5243152 (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_true fact1477) (dec_false fact1478) (dec_true fact1479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5243152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1480, realises1255⟩
-- 00001000100010000000101: open-extension(sum(closed-extension(scale-dcpo), discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1256 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ)))) := ⟨fact1481, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1256 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))) = (fun i ↦ (5247248 : Nat).testBit i.val) :=
  Core.mk_realises 5247248 (dec_false fact1481) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_true fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_true fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_true fact1503) (dec_false fact1504) (dec_true fact1505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247248 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) ⊕ (WithDiscreteTopology ℝ))), inferInstance, fact1506, realises1256⟩
-- 00000000101111010001111: right-order-rational-unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1326 : (¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(T1Space (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.KCSpace (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(T2Space (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.WellFilteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.ScottTopologySpace (Topology.WithUpper (Icc (0 : ℚ) 1))) ∧ (¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) ∧ (CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) ∧ (LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) ∧ (¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) ∧ (¬(TopologicalSpace.NoetherianSpace (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(ZeroDimensionalSpace (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(Finite (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (Countable (Topology.WithUpper (Icc (0 : ℚ) 1))) ∧ (FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1))) ∧ (SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1))) ∧ (BaireSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := ⟨Shared03.fact1089, Shared01.fact1273, fact1509, fact1507, Shared03.fact1081, Shared02.fact187, Shared02.fact188, Shared03.fact1088, fact1510, Shared03.fact1080, Shared03.fact1073, Shared03.fact1075, Shared03.fact1071, Shared03.fact1074, Shared03.fact1079, Shared02.fact161, Shared02.fact184, fact1511, Shared02.fact176, Shared03.fact1077, Shared03.fact1085, Shared03.fact1084, fact1514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1326 : Core.studyRow (Topology.WithUpper (Icc (0 : ℚ) 1)) = (fun i ↦ (7912704 : Nat).testBit i.val) :=
  Core.mk_realises 7912704 (dec_false Shared03.fact1089) (dec_false Shared01.fact1273) (dec_false fact1509) (dec_false fact1507) (dec_false Shared03.fact1081) (dec_false Shared02.fact187) (dec_false Shared02.fact188) (dec_false Shared03.fact1088) (dec_true fact1510) (dec_false Shared03.fact1080) (dec_true Shared03.fact1073) (dec_true Shared03.fact1075) (dec_true Shared03.fact1071) (dec_true Shared03.fact1074) (dec_false Shared03.fact1079) (dec_true Shared02.fact161) (dec_false Shared02.fact184) (dec_false fact1511) (dec_false Shared02.fact176) (dec_true Shared03.fact1077) (dec_true Shared03.fact1085) (dec_true Shared03.fact1084) (dec_true fact1514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1326 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7912704 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper (Icc (0 : ℚ) 1)), inferInstance, Shared03.fact1091, realises1326⟩
-- 00000000100101000001110: sum(sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(khalimsky-line, non-coherent-alexandrov))), right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1375 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(CompactSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1375 : Core.studyRow (((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3680512 : Nat).testBit i.val) :=
  Core.mk_realises 3680512 (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_true fact1523) (dec_false fact1524) (dec_false fact1525) (dec_true fact1526) (dec_false fact1527) (dec_true fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_true fact1534) (dec_true fact1535) (dec_true fact1536) (dec_false fact1537)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680512 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1538, realises1375⟩
-- 00000000100101000001111: sum(sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov))), right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1376 : (¬(TopologyByExample.TDSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(CompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (BaireSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) := ⟨fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1376 : Core.studyRow (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (7874816 : Nat).testBit i.val) :=
  Core.mk_realises 7874816 (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_false fact1551) (dec_true fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_true fact1558) (dec_true fact1559) (dec_true fact1560) (dec_true fact1561)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1376 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7874816 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1562, realises1376⟩
-- 00000000100101010001110: sum(sum(khalimsky-line, sum(nat-upper-alexandrov, two-chains-top-scott)), right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1377 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1377 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3713280 : Nat).testBit i.val) :=
  Core.mk_realises 3713280 (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_false fact1575) (dec_true fact1576) (dec_false fact1577) (dec_true fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_true fact1582) (dec_true fact1583) (dec_true fact1584) (dec_false fact1585)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1377 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713280 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1586, realises1377⟩
-- 00000000100101010001111: sum(sum(khalimsky-line, sum(two-chains-top-scott, nat-two-tops-alexandrov)), right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1378 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) := ⟨fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1378 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (7907584 : Nat).testBit i.val) :=
  Core.mk_realises 7907584 (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_false fact1596) (dec_false fact1597) (dec_true fact1598) (dec_false fact1599) (dec_true fact1600) (dec_false fact1601) (dec_true fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7907584 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1610, realises1378⟩
-- 00000000100111000001110: sum(sum(poset-two-zeros, sum(nat-upper-alexandrov, two-chains-top-scott)), right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1385 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1385 : Core.studyRow (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3684608 : Nat).testBit i.val) :=
  Core.mk_realises 3684608 (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_false fact1620) (dec_false fact1621) (dec_true fact1622) (dec_true fact1623) (dec_true fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_true fact1630) (dec_true fact1631) (dec_true fact1632) (dec_false fact1633)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684608 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1634, realises1385⟩
-- 00000000100111000001111: sum(sum(poset-two-zeros, sum(two-chains-top-scott, nat-two-tops-alexandrov)), right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1386 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) := ⟨fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1386 : Core.studyRow (((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (7878912 : Nat).testBit i.val) :=
  Core.mk_realises 7878912 (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_true fact1643) (dec_false fact1644) (dec_false fact1645) (dec_true fact1646) (dec_true fact1647) (dec_true fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656) (dec_true fact1657)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878912 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1658, realises1386⟩
-- 00000000100111010001110: sum(open-extension(sum(khalimsky-line, sum(nat-upper-alexandrov, two-chains-top-scott))), right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1387 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1387 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3717376 : Nat).testBit i.val) :=
  Core.mk_realises 3717376 (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_true fact1667) (dec_false fact1668) (dec_false fact1669) (dec_true fact1670) (dec_true fact1671) (dec_true fact1672) (dec_false fact1673) (dec_true fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_true fact1678) (dec_true fact1679) (dec_true fact1680) (dec_false fact1681)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1387 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3717376 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1682, realises1387⟩
-- 00000000100111010001111: sum(right-order-rational-unit-interval, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1388 : (¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1388 : Core.studyRow ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7911680 : Nat).testBit i.val) :=
  Core.mk_realises 7911680 (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_true fact1691) (dec_false fact1692) (dec_false fact1693) (dec_true fact1694) (dec_true fact1695) (dec_true fact1696) (dec_false fact1697) (dec_true fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1704) (dec_true fact1705)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1388 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7911680 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1706, realises1388⟩
-- 00000000101101000001110: sum(sum(nat-top-scott, sum(nat-upper-alexandrov, product(khalimsky-line, non-coherent-alexandrov))), right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1389 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(CompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1389 : Core.studyRow (((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3681536 : Nat).testBit i.val) :=
  Core.mk_realises 3681536 (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_true fact1715) (dec_false fact1716) (dec_true fact1717) (dec_true fact1718) (dec_false fact1719) (dec_true fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_true fact1726) (dec_true fact1727) (dec_true fact1728) (dec_false fact1729)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1389 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3681536 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1730, realises1389⟩
-- 00000000101101000001111: sum(right-order-rational-unit-interval, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1390 : (¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1390 : Core.studyRow ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7875840 : Nat).testBit i.val) :=
  Core.mk_realises 7875840 (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_true fact1739) (dec_false fact1740) (dec_true fact1741) (dec_true fact1742) (dec_false fact1743) (dec_true fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_true fact1750) (dec_true fact1751) (dec_true fact1752) (dec_true fact1753)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1390 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7875840 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1754, realises1390⟩
-- 00000000101101010001110: sum(right-order-rational-unit-interval, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1391 : (¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1391 : Core.studyRow ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3714304 : Nat).testBit i.val) :=
  Core.mk_realises 3714304 (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_true fact1763) (dec_false fact1764) (dec_true fact1765) (dec_true fact1766) (dec_false fact1767) (dec_true fact1768) (dec_false fact1769) (dec_true fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_true fact1774) (dec_true fact1775) (dec_true fact1776) (dec_false fact1777)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1391 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3714304 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact1778, realises1391⟩
-- 00000000101101010001111: sum(right-order-rational-unit-interval, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1392 : (¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1392 : Core.studyRow ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7908608 : Nat).testBit i.val) :=
  Core.mk_realises 7908608 (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_true fact1787) (dec_false fact1788) (dec_true fact1789) (dec_true fact1790) (dec_false fact1791) (dec_true fact1792) (dec_false fact1793) (dec_true fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_true fact1798) (dec_true fact1799) (dec_true fact1800) (dec_true fact1801)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1392 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7908608 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1802, realises1392⟩
-- 00000000101111000001110: sum(right-order-rational-unit-interval, sum(poset-two-zeros, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1393 : (¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1393 : Core.studyRow ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3685632 : Nat).testBit i.val) :=
  Core.mk_realises 3685632 (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_true fact1811) (dec_false fact1812) (dec_true fact1813) (dec_true fact1814) (dec_true fact1815) (dec_true fact1816) (dec_false fact1817) (dec_false fact1818) (dec_false fact1819) (dec_false fact1820) (dec_false fact1821) (dec_true fact1822) (dec_true fact1823) (dec_true fact1824) (dec_false fact1825)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1393 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3685632 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact1826, realises1393⟩
-- 00000000101111000001111: sum(right-order-rational-unit-interval, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1394 : (¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1849⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1394 : Core.studyRow ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7879936 : Nat).testBit i.val) :=
  Core.mk_realises 7879936 (dec_false fact1827) (dec_false fact1828) (dec_false fact1829) (dec_false fact1830) (dec_false fact1831) (dec_false fact1832) (dec_false fact1833) (dec_false fact1834) (dec_true fact1835) (dec_false fact1836) (dec_true fact1837) (dec_true fact1838) (dec_true fact1839) (dec_true fact1840) (dec_false fact1841) (dec_false fact1842) (dec_false fact1843) (dec_false fact1844) (dec_false fact1845) (dec_true fact1846) (dec_true fact1847) (dec_true fact1848) (dec_true fact1849)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7879936 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1850, realises1394⟩
-- 00000000101111010001110: sum(right-order-rational-unit-interval, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1395 : (¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871, fact1872, fact1873⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1395 : Core.studyRow ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3718400 : Nat).testBit i.val) :=
  Core.mk_realises 3718400 (dec_false fact1851) (dec_false fact1852) (dec_false fact1853) (dec_false fact1854) (dec_false fact1855) (dec_false fact1856) (dec_false fact1857) (dec_false fact1858) (dec_true fact1859) (dec_false fact1860) (dec_true fact1861) (dec_true fact1862) (dec_true fact1863) (dec_true fact1864) (dec_false fact1865) (dec_true fact1866) (dec_false fact1867) (dec_false fact1868) (dec_false fact1869) (dec_true fact1870) (dec_true fact1871) (dec_true fact1872) (dec_false fact1873)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1395 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3718400 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1874, realises1395⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
