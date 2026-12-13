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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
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
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.DomainTheoryMainClosures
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
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))
private noncomputable abbrev sp1 := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))
private noncomputable abbrev sp2 := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))
private noncomputable abbrev sp3 := ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))
private noncomputable abbrev sp4 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp5 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private noncomputable abbrev sp7 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp8 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp9 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp10 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp11 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp12 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp14 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp15 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp18 := (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp19 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp20 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp21 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp22 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp23 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp24 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp25 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp26 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp27 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp28 := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp29 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp30 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp31 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp33 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp35 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp37 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp38 := (ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp39 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp40 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp41 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp42 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp43 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp44 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp45 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp46 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp47 := (OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp48 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)
private noncomputable abbrev sp49 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp50 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp52 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp53 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)
private noncomputable abbrev sp54 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp55 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp56 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp57 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp58 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp59 := (TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp60 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp61 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp62 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp63 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp64 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp65 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp66 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp67 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp68 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp69 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp70 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp71 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp72 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp73 := (CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp74 := TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp75 := (OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp76 := (CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp77 := (OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp78 := (OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp79 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp80 := (OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp81 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp82 := (ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp83 := TopologyByExample.OpenExtension (OnePoint ℚ)
private noncomputable abbrev sp84 := OnePoint TopologyByExample.ArensFort
private noncomputable abbrev sp85 := (OnePoint ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp86 := (OnePoint ℚ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp57) :=
  propLogic52 _ _ _ Shared03.fact691 Shared00.fact1151 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1 : ¬(T1Space (sp57)) :=
  propLogic51 _ _ _ Shared00.fact1154 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic51 _ _ _ Shared00.fact1147 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact3 : ¬(T2Space (sp57)) :=
  propLogic49 _ _ _ Shared03.fact697 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp57) :=
  propLogic52 _ _ _ Shared03.fact682 Shared00.fact1145 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic51 _ _ _ Shared00.fact1156 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic51 _ _ _ Shared00.fact1149 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic49 _ _ _ Shared03.fact657 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact692 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact661 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact12 : CompactSpace (sp57) :=
  propLogic52 _ _ _ Shared03.fact673 Shared00.fact1137 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic51 _ _ _ Shared00.fact1135 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact699 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact18 : ¬(Finite (sp57)) :=
  propLogic49 _ _ _ Shared03.fact685 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact19 : ¬(Countable (sp57)) :=
  propLogic51 _ _ _ Shared00.fact1143 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp57)) :=
  propLogic49 _ _ _ Shared03.fact656 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp57)) :=
  propLogic49 _ _ _ Shared03.fact693 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact22 : ¬(BaireSpace (sp57)) :=
  propLogic49 _ _ _ Shared03.fact671 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact23 : T0Space (sp57) :=
  propLogic52 _ _ _ Shared03.fact696 Shared00.fact1152 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp63) :=
  propLogic52 _ _ _ Shared03.fact691 Shared03.fact1074 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact25 : T1Space (sp63) :=
  propLogic52 _ _ _ Shared03.fact681 Shared03.fact1076 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic51 _ _ _ Shared03.fact1068 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact27 : ¬(T2Space (sp63)) :=
  propLogic49 _ _ _ Shared03.fact697 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp63) :=
  propLogic52 _ _ _ Shared03.fact682 Shared03.fact1065 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic51 _ _ _ Shared03.fact1078 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic51 _ _ _ Shared03.fact1073 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic49 _ _ _ Shared03.fact657 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic49 _ _ _ Shared03.fact692 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic49 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic49 _ _ _ Shared03.fact661 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic49 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact36 : CompactSpace (sp63) :=
  propLogic52 _ _ _ Shared03.fact673 Shared03.fact1060 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic49 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp63)) :=
  propLogic49 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  propLogic51 _ _ _ Shared03.fact1059 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic49 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic49 _ _ _ Shared03.fact699 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(Finite (sp63)) :=
  propLogic49 _ _ _ Shared03.fact685 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : ¬(Countable (sp63)) :=
  propLogic51 _ _ _ Shared03.fact1063 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp63)) :=
  propLogic49 _ _ _ Shared03.fact656 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp63)) :=
  propLogic49 _ _ _ Shared03.fact693 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact46 : ¬(BaireSpace (sp63)) :=
  propLogic49 _ _ _ Shared03.fact671 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : T0Space (sp63) :=
  propLogic52 _ _ _ Shared03.fact696 Shared03.fact1075 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp51) :=
  propLogic16 _ _ Shared03.fact1140 («conditional_rule.open-extension-t-d» (X := (sp78)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition49 : Nonempty (OnePoint ℚ) := by
  have h101 : Nonempty (OnePoint ℚ) := inferInstance
  exact h101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h103 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty (sp78) := by
  have h102 : Nonempty (OnePoint ℚ) := condition49
  let : Nonempty (OnePoint ℚ) := h102
  have h104 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h104
  have h100 : Nonempty (sp78) := inferInstance
  exact h100
private theorem fact52 : ¬(T1Space (sp51)) :=
  have _h105 : Nonempty (sp78) := condition51
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp78)))
private theorem fact53 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h108 : Nonempty (sp78) := condition51
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp78)))
private theorem fact54 : ¬(T2Space (sp51)) :=
  have _h111 : Nonempty (sp78) := condition51
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp78)))
private theorem fact55 : TopologyByExample.DSpace (sp51) :=
  propLogic16 _ _ Shared03.fact1131 («conditional_rule.open-extension-d-space» (X := (sp78)))
private theorem fact56 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic16 _ _ Shared03.fact1144 («conditional_rule.open-extension-well-filtered» (X := (sp78)))
private theorem fact57 : TopologyByExample.SoberSpace (sp51) :=
  propLogic16 _ _ Shared03.fact1139 («conditional_rule.open-extension-sober» (X := (sp78)))
private theorem fact58 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic18 _ _ Shared03.fact1122 («conditional_rule.open-extension-alexandrov» (X := (sp78)))
private theorem fact59 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic18 _ _ Shared03.fact1137 («conditional_rule.open-extension-scott» (X := (sp78)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic18 _ _ Shared03.fact1123 («conditional_rule.open-extension-b-space» (X := (sp78)))
private theorem fact61 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic18 _ _ Shared03.fact1125 («conditional_rule.open-extension-c-space» (X := (sp78)))
private theorem fact62 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic18 _ _ Shared03.fact1129 («conditional_rule.open-extension-core-compact» (X := (sp78)))
private theorem fact63 : CompactSpace (sp51) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp78)))
private theorem fact64 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic18 _ _ Shared03.fact1135 («conditional_rule.open-extension-locally-compact» (X := (sp78)))
private theorem fact65 : ¬(PrespectralSpace (sp51)) :=
  propLogic18 _ _ Shared03.fact1128 («conditional_rule.open-extension-compact-open-basis» (X := (sp78)))
private theorem fact66 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic18 _ _ Shared03.fact1126 («conditional_rule.open-extension-coherent» (X := (sp78)))
private theorem fact67 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic18 _ _ Shared03.fact1136 («conditional_rule.open-extension-noetherian» (X := (sp78)))
private theorem fact68 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h140 : Nonempty (sp78) := condition51
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp78)))
private theorem fact69 : ¬(Finite (sp51)) :=
  propLogic18 _ _ Shared03.fact1132 («conditional_rule.open-extension-finite» (X := (sp78)))
private theorem fact70 : ¬(Countable (sp51)) :=
  propLogic18 _ _ Shared03.fact1130 («conditional_rule.open-extension-countable» (X := (sp78)))
private theorem fact71 : ¬(FirstCountableTopology (sp51)) :=
  propLogic18 _ _ Shared03.fact1133 («conditional_rule.open-extension-first-countable» (X := (sp78)))
private theorem fact72 : ¬(SecondCountableTopology (sp51)) :=
  propLogic18 _ _ Shared03.fact1138 («conditional_rule.open-extension-second-countable» (X := (sp78)))
private theorem fact73 : ¬(BaireSpace (sp51)) :=
  propLogic18 _ _ Shared03.fact1124 («conditional_rule.open-extension-baire» (X := (sp78)))
private theorem fact74 : T0Space (sp51) :=
  propLogic16 _ _ Shared03.fact1141 («conditional_rule.open-extension-t0» (X := (sp78)))
private theorem fact75 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact1691 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact76 : ¬(T1Space (sp35)) :=
  propLogic51 _ _ _ Shared01.fact1206 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact77 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic51 _ _ _ Shared01.fact1195 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact78 : ¬(T2Space (sp35)) :=
  propLogic51 _ _ _ Shared01.fact1208 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact79 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact811 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact80 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1474 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact81 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1469 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact82 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic51 _ _ _ Shared02.fact1665 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact83 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic52 _ _ _ Shared03.fact818 Shared02.fact1688 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact84 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1732 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact85 : TopologyByExample.CSpace (sp35) :=
  propLogic52 _ _ _ Shared03.fact801 Shared02.fact1672 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact86 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic52 _ _ _ Shared03.fact803 Shared02.fact1679 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact87 : ¬(CompactSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1738 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact88 : LocallyCompactSpace (sp35) :=
  propLogic52 _ _ _ Shared03.fact802 Shared02.fact1685 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact89 : ¬(PrespectralSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1731 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact90 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact1674 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact91 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic51 _ _ _ Shared01.fact1197 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic51 _ _ _ Shared01.fact1215 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition93 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h192 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition94 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := by
  have h194 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  exact h194
private theorem fact95 : ¬(Finite (sp68)) :=
  have _h193 : Nonempty TopologyByExample.PosetTwoZeros := condition93
  have _h195 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition94
  propLogic44 _ _ _ Shared01.fact1193 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact96 : ¬(Finite (sp35)) :=
  propLogic51 _ _ _ fact95 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact97 : ¬(Countable (sp68)) :=
  have _h200 : Nonempty TopologyByExample.PosetTwoZeros := condition93
  have _h201 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition94
  propLogic44 _ _ _ Shared03.fact1671 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact98 : ¬(Countable (sp35)) :=
  propLogic51 _ _ _ fact97 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact99 : ¬(FirstCountableTopology (sp35)) :=
  propLogic51 _ _ _ Shared02.fact1682 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact100 : ¬(SecondCountableTopology (sp68)) :=
  have _h208 : Nonempty TopologyByExample.PosetTwoZeros := condition93
  propLogic12 _ _ Shared01.fact1213 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact101 : ¬(SecondCountableTopology (sp35)) :=
  propLogic51 _ _ _ fact100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact102 : ¬(BaireSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact1468 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact103 : T0Space (sp35) :=
  propLogic52 _ _ _ Shared03.fact831 Shared02.fact1693 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp68)))
private theorem fact104 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic18 _ _ fact75 («conditional_rule.open-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition105 : Nonempty TopologyByExample.RealScottSpace := by
  have h219 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition106 : Nonempty (sp35) := by
  have h220 : Nonempty TopologyByExample.RealScottSpace := condition105
  let : Nonempty TopologyByExample.RealScottSpace := h220
  have h218 : Nonempty (sp35) := inferInstance
  exact h218
private theorem fact107 : ¬(T1Space (sp16)) :=
  have _h221 : Nonempty (sp35) := condition106
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact108 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h224 : Nonempty (sp35) := condition106
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact109 : ¬(T2Space (sp16)) :=
  have _h227 : Nonempty (sp35) := condition106
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact110 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic18 _ _ fact79 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact111 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic18 _ _ fact80 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact112 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic18 _ _ fact81 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact113 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic18 _ _ fact82 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact114 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic16 _ _ fact83 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact115 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic18 _ _ fact84 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact116 : TopologyByExample.CSpace (sp16) :=
  propLogic16 _ _ fact85 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact117 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic16 _ _ fact86 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact118 : CompactSpace (sp16) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact119 : LocallyCompactSpace (sp16) :=
  propLogic16 _ _ fact88 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact120 : ¬(PrespectralSpace (sp16)) :=
  propLogic18 _ _ fact89 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact121 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic18 _ _ fact90 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic18 _ _ fact91 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h256 : Nonempty (sp35) := condition106
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact124 : ¬(Finite (sp16)) :=
  propLogic18 _ _ fact96 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact125 : ¬(Countable (sp16)) :=
  propLogic18 _ _ fact98 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact126 : ¬(FirstCountableTopology (sp16)) :=
  propLogic18 _ _ fact99 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact127 : ¬(SecondCountableTopology (sp16)) :=
  propLogic18 _ _ fact101 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact128 : ¬(BaireSpace (sp16)) :=
  propLogic18 _ _ fact102 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact129 : T0Space (sp16) :=
  propLogic16 _ _ fact103 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact130 : CompactSpace (sp36) :=
  propLogic55 _ _ _ Shared03.fact267 Shared01.fact1185 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact131 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic44 _ _ _ Shared01.fact1197 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact132 : ¬(Finite (sp36)) :=
  propLogic41 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact133 : ¬(Countable (sp36)) :=
  propLogic44 _ _ _ fact97 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact134 : ¬(SecondCountableTopology (sp36)) :=
  propLogic44 _ _ _ fact100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp68)))
private theorem fact135 : TopologyByExample.TDSpace (sp46) :=
  propLogic87 _ _ _ Shared02.fact1948 Shared03.fact533 («conditional_rule.sum-t-d» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact136 : TopologyByExample.TDSpace (sp38) :=
  propLogic52 _ _ _ Shared03.fact888 fact135 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact137 : T1Space (sp46) :=
  propLogic87 _ _ _ Shared02.fact1941 Shared03.fact512 («conditional_rule.sum-t1» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact138 : T1Space (sp38) :=
  propLogic52 _ _ _ Shared03.fact891 fact137 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact139 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic50 _ _ _ Shared02.fact1944 («conditional_rule.sum-kc-space» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact140 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic51 _ _ _ fact139 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact141 : ¬(T2Space (sp46)) :=
  propLogic53 _ _ _ Shared03.fact535 («conditional_rule.sum-t2» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact142 : ¬(T2Space (sp38)) :=
  propLogic51 _ _ _ fact141 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact143 : TopologyByExample.DSpace (sp46) :=
  propLogic87 _ _ _ Shared02.fact1942 Shared03.fact520 («conditional_rule.sum-d-space» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact144 : TopologyByExample.DSpace (sp38) :=
  propLogic52 _ _ _ Shared03.fact874 fact143 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact145 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic87 _ _ _ Shared02.fact1959 Shared03.fact537 («conditional_rule.sum-well-filtered» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact146 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic52 _ _ _ Shared03.fact892 fact145 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact147 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic53 _ _ _ Shared03.fact532 («conditional_rule.sum-sober» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact148 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic51 _ _ _ fact147 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact149 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic49 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact150 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact151 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact152 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact153 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic53 _ _ _ Shared03.fact521 («conditional_rule.sum-core-compact» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact154 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic51 _ _ _ fact153 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact155 : ¬(CompactSpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact156 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic53 _ _ _ Shared03.fact504 («conditional_rule.sum-locally-compact» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact157 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic51 _ _ _ fact156 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact158 : ¬(PrespectralSpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact159 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic87 _ _ _ Shared02.fact1926 Shared03.fact517 («conditional_rule.sum-coherent» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact160 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic52 _ _ _ Shared03.fact865 fact159 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact161 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact162 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact163 : ¬(Finite (sp38)) :=
  propLogic49 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact164 : ¬(Countable (sp38)) :=
  propLogic49 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact165 : ¬(FirstCountableTopology (sp46)) :=
  propLogic53 _ _ _ Shared03.fact526 («conditional_rule.sum-first-countable» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact166 : ¬(FirstCountableTopology (sp38)) :=
  propLogic51 _ _ _ fact165 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact167 : ¬(SecondCountableTopology (sp46)) :=
  propLogic53 _ _ _ Shared03.fact531 («conditional_rule.sum-second-countable» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact168 : ¬(SecondCountableTopology (sp38)) :=
  propLogic51 _ _ _ fact167 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact169 : ¬(BaireSpace (sp46)) :=
  propLogic53 _ _ _ Shared03.fact516 («conditional_rule.sum-baire» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact170 : ¬(BaireSpace (sp38)) :=
  propLogic51 _ _ _ fact169 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact171 : T0Space (sp46) :=
  propLogic87 _ _ _ Shared02.fact1954 Shared03.fact534 («conditional_rule.sum-t0» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact172 : T0Space (sp38) :=
  propLogic52 _ _ _ Shared03.fact890 fact171 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp46)))
private theorem fact173 : TopologyByExample.TDSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact691 Shared03.fact424 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact174 : ¬(T1Space (sp75)) :=
  propLogic53 _ _ _ Shared03.fact425 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact175 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact421 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact176 : ¬(T2Space (sp75)) :=
  propLogic53 _ _ _ Shared03.fact426 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact177 : ¬(TopologyByExample.DSpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact414 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact178 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact420 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact179 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact423 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact180 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic50 _ _ _ Shared03.fact657 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact181 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact182 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact183 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact661 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact184 : ¬(TopologyByExample.CoreCompactSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact185 : CompactSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact673 Shared03.fact408 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact186 : ¬(LocallyCompactSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact187 : ¬(PrespectralSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact188 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic87 _ _ _ Shared03.fact672 Shared03.fact407 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact189 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact190 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact429 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact191 : ¬(Finite (sp75)) :=
  propLogic53 _ _ _ Shared03.fact416 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact192 : ¬(Countable (sp75)) :=
  propLogic53 _ _ _ Shared03.fact413 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact193 : ¬(FirstCountableTopology (sp75)) :=
  propLogic50 _ _ _ Shared03.fact656 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact194 : ¬(SecondCountableTopology (sp75)) :=
  propLogic53 _ _ _ Shared03.fact422 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact195 : ¬(BaireSpace (sp75)) :=
  propLogic50 _ _ _ Shared03.fact671 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact196 : T0Space (sp75) :=
  propLogic87 _ _ _ Shared03.fact696 Shared03.fact419 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact197 : TopologyByExample.TDSpace (sp86) :=
  propLogic55 _ _ _ Shared03.fact691 Shared03.fact378 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact198 : T1Space (sp86) :=
  propLogic55 _ _ _ Shared03.fact681 Shared03.fact330 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact199 : ¬(TopologyByExample.KCSpace (sp86)) :=
  propLogic44 _ _ _ Shared01.fact434 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact200 : ¬(T2Space (sp86)) :=
  propLogic44 _ _ _ Shared01.fact438 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact201 : TopologyByExample.DSpace (sp86) :=
  propLogic55 _ _ _ Shared03.fact682 Shared03.fact331 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact202 : ¬(TopologyByExample.WellFilteredSpace (sp86)) :=
  propLogic44 _ _ _ Shared03.fact332 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact203 : ¬(TopologyByExample.SoberSpace (sp86)) :=
  propLogic44 _ _ _ Shared03.fact333 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact204 : ¬(AlexandrovDiscrete (sp86)) :=
  propLogic44 _ _ _ Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact205 : ¬(TopologyByExample.ScottTopologySpace (sp86)) :=
  propLogic44 _ _ _ Shared03.fact379 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact206 : ¬(TopologyByExample.BSpace (sp86)) :=
  propLogic44 _ _ _ Shared03.fact335 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact207 : ¬(TopologyByExample.CSpace (sp86)) :=
  propLogic44 _ _ _ Shared03.fact334 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact208 : ¬(TopologyByExample.CoreCompactSpace (sp86)) :=
  propLogic41 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact209 : CompactSpace (sp86) :=
  propLogic55 _ _ _ Shared03.fact673 Shared03.fact345 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact210 : ¬(LocallyCompactSpace (sp86)) :=
  propLogic41 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact211 : ¬(PrespectralSpace (sp86)) :=
  propLogic41 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact212 : TopologyByExample.CoherentSpace (sp86) :=
  propLogic55 _ _ _ Shared03.fact672 Shared01.fact424 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact213 : ¬(TopologicalSpace.NoetherianSpace (sp86)) :=
  propLogic41 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact214 : ¬(ZeroDimensionalSpace (sp86)) :=
  propLogic44 _ _ _ Shared01.fact440 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact215 : ¬(Finite (sp86)) :=
  propLogic44 _ _ _ Shared03.fact367 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact216 : ¬(Countable (sp86)) :=
  propLogic44 _ _ _ Shared03.fact359 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact217 : ¬(FirstCountableTopology (sp86)) :=
  propLogic44 _ _ _ Shared03.fact324 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact218 : ¬(SecondCountableTopology (sp86)) :=
  propLogic44 _ _ _ Shared03.fact366 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact219 : ¬(BaireSpace (sp86)) :=
  propLogic41 _ _ _ Shared03.fact671 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact220 : T0Space (sp86) :=
  propLogic55 _ _ _ Shared03.fact696 Shared03.fact392 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact221 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic44 _ _ _ Shared03.fact1593 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact222 : ¬(T1Space (sp66)) :=
  propLogic44 _ _ _ Shared01.fact1205 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact223 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic44 _ _ _ Shared01.fact1194 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact224 : ¬(T2Space (sp66)) :=
  propLogic44 _ _ _ Shared01.fact1207 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact225 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact811 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact226 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact1474 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact227 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact1469 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact228 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic44 _ _ _ Shared03.fact1576 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact229 : TopologyByExample.ScottTopologySpace (sp66) :=
  propLogic55 _ _ _ Shared03.fact818 Shared03.fact1331 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact230 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact1732 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact231 : TopologyByExample.CSpace (sp66) :=
  propLogic55 _ _ _ Shared03.fact801 Shared03.fact1305 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact232 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic55 _ _ _ Shared03.fact803 Shared03.fact1585 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact233 : ¬(CompactSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact1738 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact234 : LocallyCompactSpace (sp66) :=
  propLogic55 _ _ _ Shared03.fact802 Shared03.fact1584 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact235 : ¬(PrespectralSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact1731 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact236 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic55 _ _ _ Shared03.fact1454 Shared03.fact1314 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact237 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic41 _ _ _ Shared01.fact1294 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact238 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic44 _ _ _ Shared01.fact1214 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact239 : ¬(Finite (sp66)) :=
  propLogic44 _ _ _ Shared01.fact1193 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact240 : ¬(Countable (sp66)) :=
  propLogic44 _ _ _ Shared03.fact1671 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact241 : ¬(FirstCountableTopology (sp66)) :=
  propLogic44 _ _ _ Shared03.fact1575 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact242 : ¬(SecondCountableTopology (sp66)) :=
  propLogic44 _ _ _ Shared01.fact1213 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact243 : ¬(BaireSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact1468 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact244 : T0Space (sp66) :=
  propLogic55 _ _ _ Shared03.fact831 Shared03.fact1334 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact245 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic18 _ _ fact221 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition246 : Nonempty (sp66) := by
  have h504 : Nonempty TopologyByExample.RealScottSpace := condition105
  let : Nonempty TopologyByExample.RealScottSpace := h504
  have h503 : Nonempty (sp66) := inferInstance
  exact h503
private theorem fact247 : ¬(T1Space (sp39)) :=
  have _h505 : Nonempty (sp66) := condition246
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact248 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h508 : Nonempty (sp66) := condition246
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact249 : ¬(T2Space (sp39)) :=
  have _h511 : Nonempty (sp66) := condition246
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact250 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic18 _ _ fact225 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact251 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic18 _ _ fact226 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact252 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic18 _ _ fact227 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact253 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic18 _ _ fact228 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact254 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic16 _ _ fact229 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact255 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic18 _ _ fact230 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact256 : TopologyByExample.CSpace (sp39) :=
  propLogic16 _ _ fact231 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact257 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic16 _ _ fact232 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact258 : CompactSpace (sp39) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact259 : LocallyCompactSpace (sp39) :=
  propLogic16 _ _ fact234 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact260 : ¬(PrespectralSpace (sp39)) :=
  propLogic18 _ _ fact235 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact261 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic16 _ _ fact236 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact262 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic18 _ _ fact237 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h540 : Nonempty (sp66) := condition246
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact264 : ¬(Finite (sp39)) :=
  propLogic18 _ _ fact239 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact265 : ¬(Countable (sp39)) :=
  propLogic18 _ _ fact240 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact266 : ¬(FirstCountableTopology (sp39)) :=
  propLogic18 _ _ fact241 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact267 : ¬(SecondCountableTopology (sp39)) :=
  propLogic18 _ _ fact242 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact268 : ¬(BaireSpace (sp39)) :=
  propLogic18 _ _ fact243 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact269 : T0Space (sp39) :=
  propLogic16 _ _ fact244 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact270 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1727 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact271 : ¬(T1Space (sp4)) :=
  propLogic49 _ _ _ Shared03.fact1451 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact272 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic49 _ _ _ Shared00.fact705 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact273 : ¬(T2Space (sp4)) :=
  propLogic49 _ _ _ Shared00.fact727 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact274 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1722 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact275 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1729 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact276 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1726 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact277 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1714 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact278 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1725 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact279 : TopologyByExample.BSpace (sp4) :=
  propLogic52 _ _ _ Shared00.fact667 Shared02.fact1715 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact280 : TopologyByExample.CSpace (sp4) :=
  propLogic52 _ _ _ Shared00.fact677 Shared02.fact1717 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact281 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic52 _ _ _ Shared03.fact1104 Shared02.fact1721 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact282 : CompactSpace (sp4) :=
  propLogic52 _ _ _ Shared03.fact1090 Shared02.fact1719 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact283 : LocallyCompactSpace (sp4) :=
  propLogic52 _ _ _ Shared00.fact706 Shared02.fact1724 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact284 : PrespectralSpace (sp4) :=
  propLogic52 _ _ _ Shared00.fact685 Shared02.fact1720 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact285 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic52 _ _ _ Shared03.fact1453 Shared02.fact1718 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact286 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic49 _ _ _ Shared00.fact694 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact287 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic49 _ _ _ Shared00.fact738 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact288 : ¬(Finite (sp4)) :=
  propLogic49 _ _ _ Shared00.fact695 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact289 : ¬(Countable (sp4)) :=
  propLogic49 _ _ _ Shared03.fact1442 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact290 : ¬(FirstCountableTopology (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1723 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact291 : ¬(SecondCountableTopology (sp4)) :=
  propLogic49 _ _ _ Shared03.fact1106 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact292 : ¬(BaireSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1716 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact293 : T0Space (sp4) :=
  propLogic52 _ _ _ Shared03.fact1115 Shared02.fact1728 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact294 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic51 _ _ _ Shared03.fact1594 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact295 : ¬(T1Space (sp17)) :=
  propLogic49 _ _ _ Shared03.fact1451 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact296 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic49 _ _ _ Shared00.fact705 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact297 : ¬(T2Space (sp17)) :=
  propLogic49 _ _ _ Shared00.fact727 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact298 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic51 _ _ _ Shared03.fact1587 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact299 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic51 _ _ _ Shared03.fact1598 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact300 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic51 _ _ _ Shared03.fact1592 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact301 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic51 _ _ _ Shared03.fact1577 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact302 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic52 _ _ _ Shared03.fact1100 Shared03.fact1591 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact303 : TopologyByExample.BSpace (sp17) :=
  propLogic52 _ _ _ Shared00.fact667 Shared03.fact1578 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact304 : TopologyByExample.CSpace (sp17) :=
  propLogic52 _ _ _ Shared00.fact677 Shared03.fact1580 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact305 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic52 _ _ _ Shared03.fact1104 Shared03.fact1586 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact306 : CompactSpace (sp67) :=
  propLogic87 _ _ _ Shared03.fact267 Shared03.fact1669 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact307 : CompactSpace (sp17) :=
  propLogic52 _ _ _ Shared03.fact1090 fact306 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact308 : LocallyCompactSpace (sp17) :=
  propLogic52 _ _ _ Shared00.fact706 Shared03.fact1590 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact309 : PrespectralSpace (sp17) :=
  propLogic52 _ _ _ Shared00.fact685 Shared03.fact1583 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact310 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic52 _ _ _ Shared03.fact1453 Shared03.fact1581 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact311 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic49 _ _ _ Shared00.fact694 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact312 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic49 _ _ _ Shared00.fact738 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact313 : ¬(Finite (sp17)) :=
  propLogic49 _ _ _ Shared00.fact695 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact314 : ¬(Countable (sp17)) :=
  propLogic49 _ _ _ Shared03.fact1442 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact315 : ¬(FirstCountableTopology (sp17)) :=
  propLogic51 _ _ _ Shared03.fact1588 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact316 : ¬(SecondCountableTopology (sp17)) :=
  propLogic49 _ _ _ Shared03.fact1106 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact317 : ¬(BaireSpace (sp17)) :=
  propLogic51 _ _ _ Shared03.fact1579 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact318 : T0Space (sp17) :=
  propLogic52 _ _ _ Shared03.fact1115 Shared03.fact1595 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact319 : TopologicalSpace.NoetherianSpace (sp67) :=
  propLogic87 _ _ _ Shared03.fact266 Shared03.fact1313 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact320 : ¬(Finite (sp67)) :=
  propLogic50 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact321 : ¬(Countable (sp67)) :=
  propLogic53 _ _ _ Shared03.fact1671 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact322 : ¬(SecondCountableTopology (sp67)) :=
  propLogic53 _ _ _ Shared01.fact1213 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact323 : TopologyByExample.TDSpace (sp77) :=
  propLogic33 _ _ _ Shared03.fact691 Shared03.fact634 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition324 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h664 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h664
private theorem fact325 : ¬(T1Space (sp77)) :=
  have _h663 : Nonempty (OnePoint ℚ) := condition49
  have _h665 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic53 _ _ _ Shared03.fact635 («conditional_rule.product-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact326 : ¬(TopologyByExample.KCSpace (sp77)) :=
  have _h668 : Nonempty (OnePoint ℚ) := condition49
  have _h669 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic91 _ _ _ Shared03.fact627 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact327 : ¬(T2Space (sp77)) :=
  have _h672 : Nonempty (OnePoint ℚ) := condition49
  have _h673 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic53 _ _ _ Shared03.fact636 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact328 : ¬(AlexandrovDiscrete (sp77)) :=
  have _h676 : Nonempty (OnePoint ℚ) := condition49
  have _h677 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic50 _ _ _ Shared03.fact657 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact329 : ¬(ZeroDimensionalSpace (sp77)) :=
  have _h680 : Nonempty (OnePoint ℚ) := condition49
  have _h681 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic53 _ _ _ Shared03.fact638 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact330 : ¬(Finite (sp77)) :=
  have _h684 : Nonempty (OnePoint ℚ) := condition49
  have _h685 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic53 _ _ _ Shared03.fact625 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact331 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic53 _ _ _ Shared03.fact505 («conditional_rule.sum-alexandrov» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact332 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic53 _ _ _ Shared03.fact530 («conditional_rule.sum-scott» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact333 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic53 _ _ _ Shared03.fact508 («conditional_rule.sum-b-space» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact334 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic53 _ _ _ Shared03.fact507 («conditional_rule.sum-c-space» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact335 : ¬(CompactSpace (sp46)) :=
  propLogic53 _ _ _ Shared03.fact518 («conditional_rule.sum-compact» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact336 : ¬(PrespectralSpace (sp46)) :=
  propLogic53 _ _ _ Shared03.fact519 («conditional_rule.sum-compact-open-basis» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact337 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic53 _ _ _ Shared03.fact528 («conditional_rule.sum-noetherian» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact338 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic53 _ _ _ Shared03.fact538 («conditional_rule.sum-zero-dimensional» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact339 : ¬(Finite (sp46)) :=
  propLogic53 _ _ _ Shared03.fact523 («conditional_rule.sum-finite» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact340 : Countable (sp46) :=
  propLogic87 _ _ _ Shared00.fact780 Shared03.fact510 («conditional_rule.sum-countable» (X := (sp84)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact341 : TopologyByExample.TDSpace (sp82) :=
  propLogic55 _ _ _ Shared02.fact1390 Shared02.fact1948 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp84)))
private theorem fact342 : T1Space (sp82) :=
  propLogic55 _ _ _ Shared03.fact675 Shared02.fact1941 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp84)))
private theorem fact343 : ¬(TopologyByExample.KCSpace (sp82)) :=
  propLogic44 _ _ _ Shared02.fact1944 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp84)))
private theorem fact344 : ¬(T2Space (sp82)) :=
  propLogic44 _ _ _ Shared00.fact792 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp84)))
private theorem fact345 : TopologyByExample.DSpace (sp82) :=
  propLogic55 _ _ _ Shared02.fact1383 Shared02.fact1942 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp84)))
private theorem fact346 : TopologyByExample.WellFilteredSpace (sp82) :=
  propLogic55 _ _ _ Shared02.fact1398 Shared02.fact1959 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp84)))
private theorem fact347 : TopologyByExample.SoberSpace (sp82) :=
  propLogic55 _ _ _ Shared03.fact677 Shared00.fact789 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp84)))
private theorem fact348 : ¬(AlexandrovDiscrete (sp82)) :=
  propLogic44 _ _ _ Shared00.fact770 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp84)))
private theorem fact349 : ¬(TopologyByExample.ScottTopologySpace (sp82)) :=
  propLogic44 _ _ _ Shared00.fact787 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp84)))
private theorem fact350 : ¬(TopologyByExample.BSpace (sp82)) :=
  propLogic44 _ _ _ Shared00.fact773 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp84)))
private theorem fact351 : ¬(TopologyByExample.CSpace (sp82)) :=
  propLogic44 _ _ _ Shared00.fact772 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp84)))
private theorem fact352 : ¬(TopologyByExample.CoreCompactSpace (sp82)) :=
  propLogic44 _ _ _ Shared00.fact779 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp84)))
private theorem fact353 : ¬(CompactSpace (sp82)) :=
  propLogic41 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp84)))
private theorem fact354 : ¬(LocallyCompactSpace (sp82)) :=
  propLogic44 _ _ _ Shared00.fact771 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp84)))
private theorem fact355 : ¬(PrespectralSpace (sp82)) :=
  propLogic44 _ _ _ Shared00.fact777 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp84)))
private theorem fact356 : TopologyByExample.CoherentSpace (sp82) :=
  propLogic55 _ _ _ Shared01.fact1268 Shared02.fact1926 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp84)))
private theorem fact357 : ¬(TopologicalSpace.NoetherianSpace (sp82)) :=
  propLogic44 _ _ _ Shared00.fact785 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp84)))
private theorem fact358 : ¬(ZeroDimensionalSpace (sp82)) :=
  propLogic44 _ _ _ Shared00.fact794 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp84)))
private theorem fact359 : ¬(Finite (sp82)) :=
  propLogic44 _ _ _ Shared00.fact783 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp84)))
private theorem fact360 : Countable (sp82) :=
  propLogic55 _ _ _ Shared03.fact666 Shared00.fact780 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp84)))
private theorem fact361 : ¬(FirstCountableTopology (sp82)) :=
  propLogic44 _ _ _ Shared00.fact769 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp84)))
private theorem fact362 : ¬(SecondCountableTopology (sp82)) :=
  propLogic44 _ _ _ Shared00.fact788 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp84)))
private theorem fact363 : ¬(BaireSpace (sp82)) :=
  propLogic41 _ _ _ Shared03.fact670 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp84)))
private theorem fact364 : T0Space (sp82) :=
  propLogic55 _ _ _ Shared03.fact695 Shared02.fact1954 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp84)))
private theorem fact365 : TopologyByExample.TDSpace (sp80) :=
  propLogic87 _ _ _ Shared03.fact691 Shared03.fact90 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact366 : ¬(T1Space (sp80)) :=
  propLogic53 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact367 : ¬(TopologyByExample.KCSpace (sp80)) :=
  propLogic53 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact368 : ¬(T2Space (sp80)) :=
  propLogic53 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact369 : ¬(TopologyByExample.DSpace (sp80)) :=
  propLogic53 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact370 : ¬(TopologyByExample.WellFilteredSpace (sp80)) :=
  propLogic53 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact371 : ¬(TopologyByExample.SoberSpace (sp80)) :=
  propLogic53 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact372 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic50 _ _ _ Shared03.fact657 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact373 : ¬(TopologyByExample.ScottTopologySpace (sp80)) :=
  propLogic50 _ _ _ Shared03.fact692 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact374 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic50 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact375 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic50 _ _ _ Shared03.fact661 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact376 : ¬(TopologyByExample.CoreCompactSpace (sp80)) :=
  propLogic50 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact377 : CompactSpace (sp80) :=
  propLogic87 _ _ _ Shared03.fact673 Shared03.fact267 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact378 : ¬(LocallyCompactSpace (sp80)) :=
  propLogic50 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact379 : ¬(PrespectralSpace (sp80)) :=
  propLogic50 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact380 : TopologyByExample.CoherentSpace (sp80) :=
  propLogic87 _ _ _ Shared03.fact672 Shared03.fact603 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact381 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic50 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact382 : ¬(ZeroDimensionalSpace (sp80)) :=
  propLogic53 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact383 : ¬(Finite (sp80)) :=
  propLogic53 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact384 : Countable (sp80) :=
  propLogic87 _ _ _ Shared03.fact680 Shared03.fact80 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact385 : ¬(FirstCountableTopology (sp80)) :=
  propLogic50 _ _ _ Shared03.fact656 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact386 : ¬(SecondCountableTopology (sp80)) :=
  propLogic50 _ _ _ Shared03.fact693 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact387 : ¬(BaireSpace (sp80)) :=
  propLogic53 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact388 : T0Space (sp80) :=
  propLogic87 _ _ _ Shared03.fact696 Shared03.fact89 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact389 : TopologyByExample.TDSpace (sp85) :=
  propLogic55 _ _ _ Shared03.fact691 Shared03.fact1044 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact390 : TopologyByExample.TDSpace (sp74) :=
  propLogic16 _ _ fact389 («conditional_rule.open-extension-t-d» (X := (sp85)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition391 : Nonempty (sp85) := by
  have h809 : Nonempty (OnePoint ℚ) := condition49
  let : Nonempty (OnePoint ℚ) := h809
  have h808 : Nonempty (sp85) := inferInstance
  exact h808
private theorem fact392 : ¬(T1Space (sp74)) :=
  have _h810 : Nonempty (sp85) := condition391
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp85)))
private theorem fact393 : ¬(TopologyByExample.KCSpace (sp74)) :=
  have _h813 : Nonempty (sp85) := condition391
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp85)))
private theorem fact394 : ¬(T2Space (sp74)) :=
  have _h816 : Nonempty (sp85) := condition391
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp85)))
private theorem fact395 : TopologyByExample.DSpace (sp85) :=
  propLogic55 _ _ _ Shared03.fact682 Shared03.fact206 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact396 : TopologyByExample.DSpace (sp74) :=
  propLogic16 _ _ fact395 («conditional_rule.open-extension-d-space» (X := (sp85)))
private theorem fact397 : ¬(TopologyByExample.WellFilteredSpace (sp85)) :=
  propLogic44 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact398 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic18 _ _ fact397 («conditional_rule.open-extension-well-filtered» (X := (sp85)))
private theorem fact399 : ¬(TopologyByExample.SoberSpace (sp85)) :=
  propLogic44 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact400 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic18 _ _ fact399 («conditional_rule.open-extension-sober» (X := (sp85)))
private theorem fact401 : ¬(AlexandrovDiscrete (sp85)) :=
  propLogic44 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact402 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic18 _ _ fact401 («conditional_rule.open-extension-alexandrov» (X := (sp85)))
private theorem fact403 : ¬(TopologyByExample.ScottTopologySpace (sp85)) :=
  propLogic44 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact404 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic18 _ _ fact403 («conditional_rule.open-extension-scott» (X := (sp85)))
private theorem fact405 : ¬(TopologyByExample.BSpace (sp85)) :=
  propLogic44 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact406 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic18 _ _ fact405 («conditional_rule.open-extension-b-space» (X := (sp85)))
private theorem fact407 : ¬(TopologyByExample.CSpace (sp85)) :=
  propLogic44 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact408 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic18 _ _ fact407 («conditional_rule.open-extension-c-space» (X := (sp85)))
private theorem fact409 : ¬(TopologyByExample.CoreCompactSpace (sp85)) :=
  propLogic41 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact410 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic18 _ _ fact409 («conditional_rule.open-extension-core-compact» (X := (sp85)))
private theorem fact411 : CompactSpace (sp74) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp85)))
private theorem fact412 : ¬(LocallyCompactSpace (sp85)) :=
  propLogic41 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact413 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic18 _ _ fact412 («conditional_rule.open-extension-locally-compact» (X := (sp85)))
private theorem fact414 : ¬(PrespectralSpace (sp85)) :=
  propLogic41 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact415 : ¬(PrespectralSpace (sp74)) :=
  propLogic18 _ _ fact414 («conditional_rule.open-extension-compact-open-basis» (X := (sp85)))
private theorem fact416 : TopologyByExample.CoherentSpace (sp85) :=
  propLogic55 _ _ _ Shared03.fact672 Shared02.fact422 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact417 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic16 _ _ fact416 («conditional_rule.open-extension-coherent» (X := (sp85)))
private theorem fact418 : ¬(TopologicalSpace.NoetherianSpace (sp85)) :=
  propLogic41 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact419 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic18 _ _ fact418 («conditional_rule.open-extension-noetherian» (X := (sp85)))
private theorem fact420 : ¬(ZeroDimensionalSpace (sp74)) :=
  have _h869 : Nonempty (sp85) := condition391
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp85)))
private theorem fact421 : ¬(Finite (sp85)) :=
  propLogic44 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact422 : ¬(Finite (sp74)) :=
  propLogic18 _ _ fact421 («conditional_rule.open-extension-finite» (X := (sp85)))
private theorem fact423 : Countable (sp85) :=
  propLogic55 _ _ _ Shared03.fact680 Shared03.fact1018 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact424 : Countable (sp74) :=
  propLogic16 _ _ fact423 («conditional_rule.open-extension-countable» (X := (sp85)))
private theorem fact425 : ¬(FirstCountableTopology (sp85)) :=
  propLogic41 _ _ _ Shared03.fact656 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact426 : ¬(FirstCountableTopology (sp74)) :=
  propLogic18 _ _ fact425 («conditional_rule.open-extension-first-countable» (X := (sp85)))
private theorem fact427 : ¬(SecondCountableTopology (sp85)) :=
  propLogic41 _ _ _ Shared03.fact693 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact428 : ¬(SecondCountableTopology (sp74)) :=
  propLogic18 _ _ fact427 («conditional_rule.open-extension-second-countable» (X := (sp85)))
private theorem fact429 : ¬(BaireSpace (sp85)) :=
  propLogic44 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact430 : ¬(BaireSpace (sp74)) :=
  propLogic18 _ _ fact429 («conditional_rule.open-extension-baire» (X := (sp85)))
private theorem fact431 : T0Space (sp85) :=
  propLogic55 _ _ _ Shared03.fact696 Shared03.fact241 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact432 : T0Space (sp74) :=
  propLogic16 _ _ fact431 («conditional_rule.open-extension-t0» (X := (sp85)))
private theorem fact433 : T1Space (sp85) :=
  propLogic55 _ _ _ Shared03.fact681 Shared03.fact205 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact434 : ¬(TopologyByExample.KCSpace (sp85)) :=
  propLogic44 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact435 : ¬(T2Space (sp85)) :=
  propLogic44 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact436 : CompactSpace (sp85) :=
  propLogic55 _ _ _ Shared03.fact673 Shared03.fact1025 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact437 : ¬(ZeroDimensionalSpace (sp85)) :=
  propLogic44 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact438 : ¬(TopologyByExample.TDSpace (sp79)) :=
  propLogic41 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact439 : ¬(T1Space (sp79)) :=
  propLogic41 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact440 : ¬(TopologyByExample.KCSpace (sp79)) :=
  propLogic41 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact441 : ¬(T2Space (sp79)) :=
  propLogic41 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact442 : TopologyByExample.DSpace (sp79) :=
  propLogic55 _ _ _ Shared03.fact207 Shared03.fact682 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact443 : TopologyByExample.WellFilteredSpace (sp79) :=
  propLogic55 _ _ _ Shared03.fact797 Shared03.fact698 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact444 : TopologyByExample.SoberSpace (sp79) :=
  propLogic55 _ _ _ Shared03.fact796 Shared03.fact694 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact445 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic41 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact446 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic44 _ _ _ Shared03.fact692 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact447 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic44 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact448 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic44 _ _ _ Shared03.fact661 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact449 : ¬(TopologyByExample.CoreCompactSpace (sp79)) :=
  propLogic44 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact450 : CompactSpace (sp79) :=
  propLogic55 _ _ _ Shared03.fact1609 Shared03.fact673 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact451 : ¬(LocallyCompactSpace (sp79)) :=
  propLogic44 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact452 : ¬(PrespectralSpace (sp79)) :=
  propLogic44 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact453 : TopologyByExample.CoherentSpace (sp79) :=
  propLogic55 _ _ _ Shared03.fact766 Shared03.fact672 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact454 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic44 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact455 : ¬(ZeroDimensionalSpace (sp79)) :=
  propLogic41 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact456 : ¬(Finite (sp79)) :=
  propLogic41 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact457 : Countable (sp79) :=
  propLogic55 _ _ _ Shared03.fact215 Shared03.fact680 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact458 : ¬(FirstCountableTopology (sp79)) :=
  propLogic44 _ _ _ Shared03.fact656 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact459 : ¬(SecondCountableTopology (sp79)) :=
  propLogic44 _ _ _ Shared03.fact693 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact460 : ¬(BaireSpace (sp79)) :=
  propLogic44 _ _ _ Shared03.fact671 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact461 : T0Space (sp79) :=
  propLogic55 _ _ _ Shared03.fact242 Shared03.fact696 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact462 : TopologyByExample.TDSpace (sp83) :=
  propLogic16 _ _ Shared03.fact691 («conditional_rule.open-extension-t-d» (X := (OnePoint ℚ)))
private theorem fact463 : ¬(T1Space (sp83)) :=
  have _h956 : Nonempty (OnePoint ℚ) := condition49
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint ℚ)))
private theorem fact464 : ¬(TopologyByExample.KCSpace (sp83)) :=
  have _h959 : Nonempty (OnePoint ℚ) := condition49
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (OnePoint ℚ)))
private theorem fact465 : ¬(T2Space (sp83)) :=
  have _h962 : Nonempty (OnePoint ℚ) := condition49
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint ℚ)))
private theorem fact466 : TopologyByExample.DSpace (sp83) :=
  propLogic16 _ _ Shared03.fact682 («conditional_rule.open-extension-d-space» (X := (OnePoint ℚ)))
private theorem fact467 : TopologyByExample.WellFilteredSpace (sp83) :=
  propLogic16 _ _ Shared03.fact698 («conditional_rule.open-extension-well-filtered» (X := (OnePoint ℚ)))
private theorem fact468 : TopologyByExample.SoberSpace (sp83) :=
  propLogic16 _ _ Shared03.fact694 («conditional_rule.open-extension-sober» (X := (OnePoint ℚ)))
private theorem fact469 : ¬(AlexandrovDiscrete (sp83)) :=
  propLogic18 _ _ Shared03.fact657 («conditional_rule.open-extension-alexandrov» (X := (OnePoint ℚ)))
private theorem fact470 : ¬(TopologyByExample.ScottTopologySpace (sp83)) :=
  propLogic18 _ _ Shared03.fact692 («conditional_rule.open-extension-scott» (X := (OnePoint ℚ)))
private theorem fact471 : ¬(TopologyByExample.BSpace (sp83)) :=
  propLogic18 _ _ Shared03.fact662 («conditional_rule.open-extension-b-space» (X := (OnePoint ℚ)))
private theorem fact472 : ¬(TopologyByExample.CSpace (sp83)) :=
  propLogic18 _ _ Shared03.fact661 («conditional_rule.open-extension-c-space» (X := (OnePoint ℚ)))
private theorem fact473 : ¬(TopologyByExample.CoreCompactSpace (sp83)) :=
  propLogic18 _ _ Shared03.fact679 («conditional_rule.open-extension-core-compact» (X := (OnePoint ℚ)))
private theorem fact474 : CompactSpace (sp83) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (OnePoint ℚ)))
private theorem fact475 : ¬(LocallyCompactSpace (sp83)) :=
  propLogic18 _ _ Shared03.fact660 («conditional_rule.open-extension-locally-compact» (X := (OnePoint ℚ)))
private theorem fact476 : ¬(PrespectralSpace (sp83)) :=
  propLogic18 _ _ Shared03.fact674 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint ℚ)))
private theorem fact477 : TopologyByExample.CoherentSpace (sp83) :=
  propLogic16 _ _ Shared03.fact672 («conditional_rule.open-extension-coherent» (X := (OnePoint ℚ)))
private theorem fact478 : ¬(TopologicalSpace.NoetherianSpace (sp83)) :=
  propLogic18 _ _ Shared03.fact690 («conditional_rule.open-extension-noetherian» (X := (OnePoint ℚ)))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp83)) :=
  have _h991 : Nonempty (OnePoint ℚ) := condition49
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint ℚ)))
private theorem fact480 : ¬(Finite (sp83)) :=
  propLogic18 _ _ Shared03.fact685 («conditional_rule.open-extension-finite» (X := (OnePoint ℚ)))
private theorem fact481 : Countable (sp83) :=
  propLogic16 _ _ Shared03.fact680 («conditional_rule.open-extension-countable» (X := (OnePoint ℚ)))
private theorem fact482 : ¬(FirstCountableTopology (sp83)) :=
  propLogic18 _ _ Shared03.fact656 («conditional_rule.open-extension-first-countable» (X := (OnePoint ℚ)))
private theorem fact483 : ¬(SecondCountableTopology (sp83)) :=
  propLogic18 _ _ Shared03.fact693 («conditional_rule.open-extension-second-countable» (X := (OnePoint ℚ)))
private theorem fact484 : ¬(BaireSpace (sp83)) :=
  propLogic18 _ _ Shared03.fact671 («conditional_rule.open-extension-baire» (X := (OnePoint ℚ)))
private theorem fact485 : T0Space (sp83) :=
  propLogic16 _ _ Shared03.fact696 («conditional_rule.open-extension-t0» (X := (OnePoint ℚ)))
private theorem fact486 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic49 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact487 : ¬(T1Space (sp41)) :=
  propLogic49 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact488 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic49 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact489 : ¬(T2Space (sp41)) :=
  propLogic49 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact490 : ¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_dSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition491 : Nonempty (CofiniteTopology ℕ) := by
  have h1016 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1016
  have h1015 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1016
    exact (inferInstance))
  exact h1015
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition492 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := by
  have h1018 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := inferInstance
  exact h1018
private theorem fact493 : ¬(TopologyByExample.DSpace (sp73)) :=
  have _h1017 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1019 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic53 _ _ _ fact490 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact494 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic51 _ _ _ fact493 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact495 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  have _h1024 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1025 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic54 _ _ _ _ _ Shared03.fact230 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact496 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic51 _ _ _ fact495 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact497 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  have _h1030 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1031 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic50 _ _ _ Shared03.fact231 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact498 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic51 _ _ _ fact497 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact499 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic49 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact500 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  have _h1038 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1039 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic54 _ _ _ _ _ Shared03.fact1040 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact501 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic51 _ _ _ fact500 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact502 : ¬(TopologyByExample.BSpace (sp73)) :=
  have _h1044 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1045 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic50 _ _ _ Shared03.fact1016 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact503 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic51 _ _ _ fact502 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact504 : ¬(TopologyByExample.CSpace (sp73)) :=
  have _h1050 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1051 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic50 _ _ _ Shared03.fact1015 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact505 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic51 _ _ _ fact504 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact506 : AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instAlexandrovDiscrete
private theorem fact507 : LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic6 _ _ fact506 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact508 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic9 _ _ fact507 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact509 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic33 _ _ _ Shared03.fact194 fact508 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact510 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic52 _ _ _ Shared03.fact198 fact509 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact511 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instNoetherianSpace
private theorem fact512 : CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic9 _ _ fact511 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact513 : CompactSpace (sp73) :=
  propLogic33 _ _ _ Shared03.fact1025 fact512 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact514 : CompactSpace (sp41) :=
  propLogic52 _ _ _ Shared03.fact1609 fact513 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact515 : LocallyCompactSpace (sp73) :=
  propLogic33 _ _ _ Shared03.fact193 fact507 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact516 : LocallyCompactSpace (sp41) :=
  propLogic52 _ _ _ Shared03.fact197 fact515 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact517 : PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic9 _ _ fact511 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact518 : PrespectralSpace (sp73) :=
  propLogic33 _ _ _ Shared03.fact192 fact517 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact519 : PrespectralSpace (sp41) :=
  propLogic52 _ _ _ Shared03.fact1612 fact518 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact520 : TopologicalSpace.NoetherianSpace (sp73) :=
  propLogic33 _ _ _ Shared03.fact191 fact511 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact521 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic9 _ _ fact520 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp73)))
private theorem fact522 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic52 _ _ _ Shared03.fact766 fact521 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact523 : TopologicalSpace.NoetherianSpace (sp41) :=
  propLogic52 _ _ _ Shared03.fact765 fact520 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact524 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic49 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact525 : ¬(Finite (sp41)) :=
  propLogic49 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact526 : ¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_countable
private theorem fact527 : ¬(Countable (sp73)) :=
  have _h1092 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1093 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic53 _ _ _ fact526 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact528 : ¬(Countable (sp41)) :=
  propLogic51 _ _ _ fact527 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact529 : FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic6 _ _ fact506 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact530 : FirstCountableTopology (sp73) :=
  propLogic33 _ _ _ Shared03.fact214 fact529 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact531 : FirstCountableTopology (sp41) :=
  propLogic52 _ _ _ Shared03.fact217 fact530 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact532 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.omegaOneTwoCopiesAlexSpace_not_separableSpace
private theorem fact533 : ¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic1 _ _ fact532 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact534 : ¬(SecondCountableTopology (sp73)) :=
  have _h1106 : Nonempty (CofiniteTopology ℕ) := condition491
  propLogic12 _ _ fact533 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact535 : ¬(SecondCountableTopology (sp41)) :=
  propLogic51 _ _ _ fact534 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact536 : ¬(BaireSpace (sp73)) :=
  have _h1111 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1112 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic84 _ _ _ _ _ _ _ Shared03.fact1021 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact537 : ¬(BaireSpace (sp41)) :=
  propLogic51 _ _ _ fact536 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact538 : T0Space TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instT0Space
private theorem fact539 : T0Space (sp73) :=
  propLogic33 _ _ _ Shared03.fact241 fact538 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact540 : T0Space (sp41) :=
  propLogic52 _ _ _ Shared03.fact242 fact539 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact541 : TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic47 _ _ _ fact538 fact506 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact542 : TopologyByExample.TDSpace (sp73) :=
  propLogic33 _ _ _ Shared03.fact1044 fact541 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact543 : ¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_t1Space
private theorem fact544 : ¬(T1Space (sp73)) :=
  have _h1124 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1125 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic53 _ _ _ fact543 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact545 : ¬(TopologyByExample.KCSpace (sp73)) :=
  have _h1128 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1129 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic89 _ _ _ Shared03.fact1036 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact546 : ¬(T2Space (sp73)) :=
  have _h1132 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1133 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic50 _ _ _ Shared03.fact1048 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact547 : ¬(AlexandrovDiscrete (sp73)) :=
  have _h1136 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1137 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic50 _ _ _ Shared03.fact1012 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact548 : ¬(ZeroDimensionalSpace (sp73)) :=
  have _h1140 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1141 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic50 _ _ _ Shared03.fact1052 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact549 : ¬(Finite (sp73)) :=
  have _h1144 : Nonempty (CofiniteTopology ℕ) := condition491
  have _h1145 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  propLogic50 _ _ _ Shared03.fact1032 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact550 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1401 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact551 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic44 _ _ _ fact550 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact552 : ¬(T1Space (sp24)) :=
  propLogic41 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact553 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic41 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact554 : ¬(T2Space (sp24)) :=
  propLogic41 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact555 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic41 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact556 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic41 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact557 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic41 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact558 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1402 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact559 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic44 _ _ _ fact558 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact560 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instScottTopologySpace
private theorem fact561 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic55 _ _ _ Shared03.fact1427 fact560 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact562 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic55 _ _ _ Shared03.fact607 fact561 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact563 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1405 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact564 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic44 _ _ _ fact563 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact565 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1404 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact566 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic44 _ _ _ fact565 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact567 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic55 _ _ _ Shared03.fact1414 fact508 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact568 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic55 _ _ _ Shared03.fact51 fact567 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact569 : CompactSpace (sp49) :=
  propLogic55 _ _ _ Shared02.fact1161 fact512 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact570 : CompactSpace (sp24) :=
  propLogic55 _ _ _ Shared03.fact267 fact569 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact571 : LocallyCompactSpace (sp49) :=
  propLogic55 _ _ _ Shared03.fact1413 fact507 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact572 : LocallyCompactSpace (sp24) :=
  propLogic55 _ _ _ Shared03.fact50 fact571 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact573 : PrespectralSpace (sp49) :=
  propLogic55 _ _ _ Shared03.fact1412 fact517 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact574 : PrespectralSpace (sp24) :=
  propLogic55 _ _ _ Shared03.fact604 fact573 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact575 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic9 _ _ fact511 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact576 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic55 _ _ _ Shared03.fact1455 fact575 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact577 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic55 _ _ _ Shared03.fact603 fact576 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact578 : TopologicalSpace.NoetherianSpace (sp49) :=
  propLogic55 _ _ _ Shared03.fact1411 fact511 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact579 : TopologicalSpace.NoetherianSpace (sp24) :=
  propLogic55 _ _ _ Shared03.fact266 fact578 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact580 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic41 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact581 : ¬(Finite (sp24)) :=
  propLogic41 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact582 : ¬(Countable (sp49)) :=
  propLogic44 _ _ _ fact526 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact583 : ¬(Countable (sp24)) :=
  propLogic44 _ _ _ fact582 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact584 : FirstCountableTopology (sp49) :=
  propLogic55 _ _ _ Shared03.fact1420 fact529 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact585 : FirstCountableTopology (sp24) :=
  propLogic55 _ _ _ Shared03.fact68 fact584 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact586 : ¬(SecondCountableTopology (sp49)) :=
  propLogic44 _ _ _ fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact587 : ¬(SecondCountableTopology (sp24)) :=
  propLogic44 _ _ _ fact586 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact588 : ¬(BaireSpace (sp24)) :=
  propLogic41 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact589 : T0Space (sp49) :=
  propLogic55 _ _ _ Shared03.fact1400 fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact590 : T0Space (sp24) :=
  propLogic55 _ _ _ Shared03.fact89 fact589 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp49)))
private theorem fact591 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic41 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact592 : ¬(T1Space (sp30)) :=
  propLogic41 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact593 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact594 : ¬(T2Space (sp30)) :=
  propLogic41 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact595 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic50 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact596 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic44 _ _ _ fact595 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact597 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic50 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact598 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic44 _ _ _ fact597 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact599 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic50 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact600 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic44 _ _ _ fact599 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact601 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic41 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact602 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact607 fact560 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact603 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact1626 fact602 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact604 : TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic6 _ _ fact506 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact605 : TopologyByExample.BSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact601 fact604 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact606 : TopologyByExample.BSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact195 fact605 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact607 : TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic6 _ _ fact604 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact608 : TopologyByExample.CSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact602 fact607 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact609 : TopologyByExample.CSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact196 fact608 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact610 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact51 fact508 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact611 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact198 fact610 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact612 : CompactSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact267 fact512 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact613 : CompactSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact1609 fact612 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact614 : LocallyCompactSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact50 fact507 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact615 : LocallyCompactSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact197 fact614 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact616 : PrespectralSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact604 fact517 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact617 : PrespectralSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact1612 fact616 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact618 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact603 fact575 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact619 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact766 fact618 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact620 : TopologicalSpace.NoetherianSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact266 fact511 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact621 : TopologicalSpace.NoetherianSpace (sp30) :=
  propLogic55 _ _ _ Shared03.fact765 fact620 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact622 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic41 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact623 : ¬(Finite (sp30)) :=
  propLogic41 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact624 : ¬(Countable (sp61)) :=
  propLogic53 _ _ _ fact526 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact625 : ¬(Countable (sp30)) :=
  propLogic44 _ _ _ fact624 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact626 : FirstCountableTopology (sp61) :=
  propLogic87 _ _ _ Shared03.fact68 fact529 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact627 : FirstCountableTopology (sp30) :=
  propLogic55 _ _ _ Shared03.fact217 fact626 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact628 : ¬(SecondCountableTopology (sp61)) :=
  propLogic53 _ _ _ fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact629 : ¬(SecondCountableTopology (sp30)) :=
  propLogic44 _ _ _ fact628 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact630 : ¬(BaireSpace (sp61)) :=
  propLogic50 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact631 : ¬(BaireSpace (sp30)) :=
  propLogic44 _ _ _ fact630 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact632 : T0Space (sp61) :=
  propLogic87 _ _ _ Shared03.fact89 fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact633 : T0Space (sp30) :=
  propLogic55 _ _ _ Shared03.fact242 fact632 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact634 : TopologyByExample.TDSpace (sp61) :=
  propLogic87 _ _ _ Shared03.fact90 fact541 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact635 : ¬(T1Space (sp61)) :=
  propLogic50 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact636 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic50 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact637 : ¬(T2Space (sp61)) :=
  propLogic50 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact638 : AlexandrovDiscrete (sp61) :=
  propLogic87 _ _ _ Shared03.fact49 fact506 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact639 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic50 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact640 : ¬(Finite (sp61)) :=
  propLogic50 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact641 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact262 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact642 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic51 _ _ _ fact641 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact643 : ¬(T1Space (sp11)) :=
  propLogic49 _ _ _ Shared03.fact1165 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact644 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic49 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact645 : ¬(T2Space (sp11)) :=
  propLogic49 _ _ _ Shared03.fact1167 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact646 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic41 _ _ _ fact490 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact647 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic51 _ _ _ fact646 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact648 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact267 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact649 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic51 _ _ _ fact648 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact650 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact260 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact651 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic51 _ _ _ fact650 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact652 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic44 _ _ _ Shared00.fact229 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact653 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic51 _ _ _ fact652 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact654 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic55 _ _ _ fact560 Shared00.fact255 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact655 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic52 _ _ _ Shared03.fact822 fact654 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact656 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact234 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact657 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic51 _ _ _ fact656 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact658 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact236 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact659 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic51 _ _ _ fact658 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact660 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact244 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact661 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic51 _ _ _ fact660 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact662 : ¬(CompactSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact240 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact663 : ¬(CompactSpace (sp11)) :=
  propLogic51 _ _ _ fact662 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact664 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact250 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact665 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic51 _ _ _ fact664 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact666 : ¬(PrespectralSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact242 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact667 : ¬(PrespectralSpace (sp11)) :=
  propLogic51 _ _ _ fact666 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact668 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic49 _ _ _ Shared03.fact262 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact669 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic49 _ _ _ Shared03.fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact670 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic49 _ _ _ Shared03.fact1173 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact671 : ¬(Finite (sp11)) :=
  propLogic49 _ _ _ Shared03.fact285 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact672 : ¬(Countable (sp32)) :=
  propLogic41 _ _ _ fact526 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact673 : ¬(Countable (sp11)) :=
  propLogic51 _ _ _ fact672 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact674 : ¬(FirstCountableTopology (sp32)) :=
  propLogic44 _ _ _ Shared00.fact247 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact675 : ¬(FirstCountableTopology (sp11)) :=
  propLogic51 _ _ _ fact674 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact676 : ¬(SecondCountableTopology (sp32)) :=
  propLogic44 _ _ _ Shared00.fact257 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact677 : ¬(SecondCountableTopology (sp11)) :=
  propLogic51 _ _ _ fact676 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact678 : BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instBaireSpace
private theorem fact679 : BaireSpace (sp32) :=
  propLogic55 _ _ _ fact678 Shared00.fact235 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact680 : BaireSpace (sp11) :=
  propLogic52 _ _ _ Shared03.fact1146 fact679 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact681 : T0Space (sp32) :=
  propLogic55 _ _ _ fact538 Shared00.fact264 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact682 : T0Space (sp11) :=
  propLogic52 _ _ _ Shared03.fact310 fact681 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp32)))
private theorem fact683 : TopologyByExample.TDSpace (sp21) :=
  propLogic55 _ _ _ Shared02.fact1948 Shared03.fact963 («conditional_rule.sum-t-d» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact684 : ¬(T1Space (sp21)) :=
  propLogic44 _ _ _ Shared03.fact966 («conditional_rule.sum-t1» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact685 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic41 _ _ _ Shared02.fact1944 («conditional_rule.sum-kc-space» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact686 : ¬(T2Space (sp21)) :=
  propLogic41 _ _ _ Shared00.fact792 («conditional_rule.sum-t2» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact687 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic44 _ _ _ Shared03.fact947 («conditional_rule.sum-d-space» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact688 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic44 _ _ _ Shared03.fact969 («conditional_rule.sum-well-filtered» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact689 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic44 _ _ _ Shared03.fact961 («conditional_rule.sum-sober» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact690 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic41 _ _ _ Shared00.fact770 («conditional_rule.sum-alexandrov» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact691 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic41 _ _ _ Shared00.fact787 («conditional_rule.sum-scott» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact692 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic41 _ _ _ Shared00.fact773 («conditional_rule.sum-b-space» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact693 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic41 _ _ _ Shared00.fact772 («conditional_rule.sum-c-space» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact694 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic41 _ _ _ Shared00.fact779 («conditional_rule.sum-core-compact» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact695 : CompactSpace (sp21) :=
  propLogic55 _ _ _ Shared02.fact1929 Shared03.fact941 («conditional_rule.sum-compact» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact696 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic41 _ _ _ Shared00.fact771 («conditional_rule.sum-locally-compact» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact697 : ¬(PrespectralSpace (sp21)) :=
  propLogic41 _ _ _ Shared00.fact777 («conditional_rule.sum-compact-open-basis» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact698 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic44 _ _ _ Shared03.fact939 («conditional_rule.sum-coherent» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact699 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic41 _ _ _ Shared00.fact785 («conditional_rule.sum-noetherian» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact700 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic41 _ _ _ Shared00.fact794 («conditional_rule.sum-zero-dimensional» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact701 : ¬(Finite (sp21)) :=
  propLogic41 _ _ _ Shared00.fact783 («conditional_rule.sum-finite» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact702 : ¬(Countable (sp21)) :=
  propLogic44 _ _ _ Shared03.fact946 («conditional_rule.sum-countable» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact703 : ¬(FirstCountableTopology (sp21)) :=
  propLogic41 _ _ _ Shared00.fact769 («conditional_rule.sum-first-countable» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact704 : ¬(SecondCountableTopology (sp21)) :=
  propLogic41 _ _ _ Shared00.fact788 («conditional_rule.sum-second-countable» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact705 : BaireSpace (sp21) :=
  propLogic55 _ _ _ Shared02.fact1920 Shared03.fact936 («conditional_rule.sum-baire» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact706 : T0Space (sp21) :=
  propLogic55 _ _ _ Shared02.fact1954 Shared03.fact965 («conditional_rule.sum-t0» (X := (sp84)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact707 : TopologyByExample.TDSpace (sp52) :=
  propLogic33 _ _ _ Shared02.fact1948 Shared03.fact634 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact708 : TopologyByExample.TDSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact378 fact707 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition709 : Nonempty (sp84) := by
  have h1463 : Nonempty (sp84) := inferInstance
  exact h1463
private theorem fact710 : ¬(T1Space (sp52)) :=
  have _h1464 : Nonempty (sp84) := condition709
  have _h1465 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic53 _ _ _ Shared03.fact635 («conditional_rule.product-t1» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact711 : ¬(T1Space (sp40)) :=
  propLogic44 _ _ _ fact710 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact712 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic41 _ _ _ Shared01.fact434 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact713 : ¬(T2Space (sp40)) :=
  propLogic41 _ _ _ Shared01.fact438 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact714 : TopologyByExample.DSpace (sp52) :=
  propLogic33 _ _ _ Shared02.fact1942 Shared03.fact624 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact715 : TopologyByExample.DSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact331 fact714 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact716 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact332 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact717 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact333 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact718 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic41 _ _ _ Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact719 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact379 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact720 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact335 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact721 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact334 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact722 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  have _h1490 : Nonempty (sp84) := condition709
  have _h1491 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic50 _ _ _ Shared00.fact779 («conditional_rule.product-core-compact» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact723 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic44 _ _ _ fact722 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact724 : CompactSpace (sp52) :=
  propLogic33 _ _ _ Shared02.fact1929 Shared03.fact616 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact725 : CompactSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact345 fact724 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact726 : ¬(LocallyCompactSpace (sp52)) :=
  have _h1500 : Nonempty (sp84) := condition709
  have _h1501 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic89 _ _ _ Shared00.fact771 («conditional_rule.product-locally-compact-factors» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact727 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic44 _ _ _ fact726 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact728 : ¬(PrespectralSpace (sp52)) :=
  have _h1506 : Nonempty (sp84) := condition709
  have _h1507 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic50 _ _ _ Shared00.fact777 («conditional_rule.product-compact-open-basis» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact729 : ¬(PrespectralSpace (sp40)) :=
  propLogic44 _ _ _ fact728 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact730 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h1512 : Nonempty (sp84) := condition709
  have _h1513 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic85 _ _ _ _ _ Shared03.fact615 («conditional_rule.product-coherent-transfers» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact731 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic44 _ _ _ fact730 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact732 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h1518 : Nonempty (sp84) := condition709
  have _h1519 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic53 _ _ _ Shared03.fact628 («conditional_rule.product-noetherian» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact733 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic44 _ _ _ fact732 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact734 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic41 _ _ _ Shared01.fact440 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact735 : ¬(Finite (sp40)) :=
  propLogic41 _ _ _ Shared03.fact367 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact736 : ¬(Countable (sp40)) :=
  propLogic41 _ _ _ Shared03.fact359 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact737 : ¬(FirstCountableTopology (sp40)) :=
  propLogic41 _ _ _ Shared03.fact324 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact738 : ¬(SecondCountableTopology (sp40)) :=
  propLogic41 _ _ _ Shared03.fact366 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact739 : BaireSpace (sp52) :=
  have _h1534 : Nonempty (sp84) := condition709
  have _h1535 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic90 _ _ _ _ _ _ _ Shared02.fact1920 Shared03.fact621 Shared03.fact637 («conditional_rule.product-baire-transfers» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact740 : BaireSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact1056 fact739 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact741 : T0Space (sp52) :=
  propLogic33 _ _ _ Shared02.fact1954 Shared03.fact632 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact742 : T0Space (sp40) :=
  propLogic55 _ _ _ Shared03.fact392 fact741 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp52)))
private theorem fact743 : TopologyByExample.TDSpace (sp60) :=
  propLogic33 _ _ _ Shared02.fact1948 Shared03.fact962 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact744 : TopologyByExample.TDSpace (sp44) :=
  propLogic55 _ _ _ Shared03.fact378 fact743 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact745 : T1Space (sp60) :=
  propLogic33 _ _ _ Shared02.fact1941 Shared03.fact922 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact746 : T1Space (sp44) :=
  propLogic55 _ _ _ Shared03.fact330 fact745 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact747 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic41 _ _ _ Shared01.fact434 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact748 : ¬(T2Space (sp44)) :=
  propLogic41 _ _ _ Shared01.fact438 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact749 : TopologyByExample.DSpace (sp60) :=
  propLogic33 _ _ _ Shared02.fact1942 Shared03.fact1064 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact750 : TopologyByExample.DSpace (sp44) :=
  propLogic55 _ _ _ Shared03.fact331 fact749 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact751 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact332 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact752 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact333 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact753 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic41 _ _ _ Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact754 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact379 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact755 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact335 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact756 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic41 _ _ _ Shared03.fact334 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact757 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  have _h1572 : Nonempty (sp84) := condition709
  have _h1573 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic50 _ _ _ Shared00.fact779 («conditional_rule.product-core-compact» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact758 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic44 _ _ _ fact757 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact759 : CompactSpace (sp60) :=
  propLogic33 _ _ _ Shared02.fact1929 Shared03.fact940 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact760 : CompactSpace (sp44) :=
  propLogic55 _ _ _ Shared03.fact345 fact759 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact761 : ¬(LocallyCompactSpace (sp60)) :=
  have _h1582 : Nonempty (sp84) := condition709
  have _h1583 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic89 _ _ _ Shared00.fact771 («conditional_rule.product-locally-compact-factors» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact762 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic44 _ _ _ fact761 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact763 : ¬(PrespectralSpace (sp60)) :=
  have _h1588 : Nonempty (sp84) := condition709
  have _h1589 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic50 _ _ _ Shared00.fact777 («conditional_rule.product-compact-open-basis» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact764 : ¬(PrespectralSpace (sp44)) :=
  propLogic44 _ _ _ fact763 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact765 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h1594 : Nonempty (sp84) := condition709
  have _h1595 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic85 _ _ _ _ _ Shared03.fact938 («conditional_rule.product-coherent-transfers» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact766 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic44 _ _ _ fact765 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact767 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h1600 : Nonempty (sp84) := condition709
  have _h1601 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic53 _ _ _ Shared03.fact956 («conditional_rule.product-noetherian» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact768 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic44 _ _ _ fact767 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact769 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic41 _ _ _ Shared01.fact440 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact770 : ¬(Finite (sp44)) :=
  propLogic41 _ _ _ Shared03.fact367 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact771 : ¬(Countable (sp44)) :=
  propLogic41 _ _ _ Shared03.fact359 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact772 : ¬(FirstCountableTopology (sp44)) :=
  propLogic41 _ _ _ Shared03.fact324 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact773 : ¬(SecondCountableTopology (sp44)) :=
  propLogic41 _ _ _ Shared03.fact366 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact774 : BaireSpace (sp60) :=
  have _h1616 : Nonempty (sp84) := condition709
  have _h1617 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic90 _ _ _ _ _ _ _ Shared02.fact1920 Shared03.fact933 Shared03.fact935 («conditional_rule.product-baire-transfers» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact775 : BaireSpace (sp44) :=
  propLogic55 _ _ _ Shared03.fact1056 fact774 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact776 : T0Space (sp60) :=
  propLogic33 _ _ _ Shared02.fact1954 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact777 : T0Space (sp44) :=
  propLogic55 _ _ _ Shared03.fact392 fact776 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp60)))
private theorem fact778 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic49 _ _ _ Shared03.fact1001 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact779 : ¬(T1Space (sp34)) :=
  propLogic49 _ _ _ Shared03.fact1851 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact780 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1630 : Nonempty (sp84) := condition709
  have _h1631 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic91 _ _ _ Shared03.fact953 («conditional_rule.product-kc-space-factors» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact781 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic51 _ _ _ fact780 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact782 : ¬(T2Space (sp60)) :=
  have _h1636 : Nonempty (sp84) := condition709
  have _h1637 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic53 _ _ _ Shared03.fact967 («conditional_rule.product-t2» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact783 : ¬(T2Space (sp34)) :=
  propLogic51 _ _ _ fact782 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact784 : TopologyByExample.DSpace (sp34) :=
  propLogic52 _ _ _ Shared03.fact1152 fact749 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact785 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic33 _ _ _ Shared02.fact1959 Shared03.fact935 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact786 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic52 _ _ _ Shared03.fact982 fact785 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact787 : TopologyByExample.SoberSpace (sp60) :=
  propLogic33 _ _ _ Shared00.fact789 Shared03.fact934 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact788 : TopologyByExample.SoberSpace (sp34) :=
  propLogic52 _ _ _ Shared03.fact981 fact787 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact789 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h1652 : Nonempty (sp84) := condition709
  have _h1653 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic53 _ _ _ Shared03.fact925 («conditional_rule.product-alexandrov» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact790 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic51 _ _ _ fact789 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact791 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h1658 : Nonempty (sp84) := condition709
  have _h1659 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic86 _ _ _ _ _ Shared03.fact958 («conditional_rule.product-scott-transfers» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact792 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic51 _ _ _ fact791 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact793 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h1664 : Nonempty (sp84) := condition709
  have _h1665 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic53 _ _ _ Shared03.fact930 («conditional_rule.product-b-space» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact794 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic51 _ _ _ fact793 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact795 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h1670 : Nonempty (sp84) := condition709
  have _h1671 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic53 _ _ _ Shared03.fact929 («conditional_rule.product-c-space» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact796 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic51 _ _ _ fact795 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact797 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic51 _ _ _ fact757 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact798 : CompactSpace (sp34) :=
  propLogic52 _ _ _ Shared03.fact987 fact759 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact799 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic51 _ _ _ fact761 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact800 : ¬(PrespectralSpace (sp34)) :=
  propLogic51 _ _ _ fact763 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact801 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic51 _ _ _ fact765 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact802 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic51 _ _ _ fact767 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact803 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1688 : Nonempty (sp84) := condition709
  have _h1689 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic53 _ _ _ Shared03.fact923 («conditional_rule.product-zero-dimensional» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact804 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic51 _ _ _ fact803 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact805 : ¬(Finite (sp60)) :=
  have _h1694 : Nonempty (sp84) := condition709
  have _h1695 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic53 _ _ _ Shared03.fact948 («conditional_rule.product-finite» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact806 : ¬(Finite (sp34)) :=
  propLogic51 _ _ _ fact805 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact807 : ¬(Countable (sp60)) :=
  have _h1700 : Nonempty (sp84) := condition709
  have _h1701 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic53 _ _ _ Shared03.fact945 («conditional_rule.product-countable» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact808 : ¬(Countable (sp34)) :=
  propLogic51 _ _ _ fact807 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact809 : ¬(FirstCountableTopology (sp60)) :=
  have _h1706 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic12 _ _ Shared00.fact769 («conditional_rule.product-first-countable-first-factor» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact810 : ¬(FirstCountableTopology (sp34)) :=
  propLogic51 _ _ _ fact809 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact811 : ¬(SecondCountableTopology (sp60)) :=
  have _h1711 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition50
  propLogic12 _ _ Shared00.fact788 («conditional_rule.product-second-countable-first-factor» (X := (sp84)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact812 : ¬(SecondCountableTopology (sp34)) :=
  propLogic51 _ _ _ fact811 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact813 : BaireSpace (sp34) :=
  propLogic52 _ _ _ Shared01.fact1329 fact774 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact814 : T0Space (sp34) :=
  propLogic52 _ _ _ Shared03.fact1003 fact776 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp60)))
private theorem fact815 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic18 _ _ fact642 («conditional_rule.open-extension-t-d» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition816 : Nonempty (sp11) := by
  have h1722 : Nonempty TopologyByExample.PosetTwoZeros := condition93
  let : Nonempty TopologyByExample.PosetTwoZeros := h1722
  have h1721 : Nonempty (sp11) := inferInstance
  exact h1721
private theorem fact817 : ¬(T1Space (sp6)) :=
  have _h1723 : Nonempty (sp11) := condition816
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp11)))
private theorem fact818 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h1726 : Nonempty (sp11) := condition816
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp11)))
private theorem fact819 : ¬(T2Space (sp6)) :=
  have _h1729 : Nonempty (sp11) := condition816
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp11)))
private theorem fact820 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic18 _ _ fact647 («conditional_rule.open-extension-d-space» (X := (sp11)))
private theorem fact821 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic18 _ _ fact649 («conditional_rule.open-extension-well-filtered» (X := (sp11)))
private theorem fact822 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic18 _ _ fact651 («conditional_rule.open-extension-sober» (X := (sp11)))
private theorem fact823 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic18 _ _ fact653 («conditional_rule.open-extension-alexandrov» (X := (sp11)))
private theorem fact824 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic16 _ _ fact655 («conditional_rule.open-extension-scott» (X := (sp11)))
private theorem fact825 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic18 _ _ fact657 («conditional_rule.open-extension-b-space» (X := (sp11)))
private theorem fact826 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic18 _ _ fact659 («conditional_rule.open-extension-c-space» (X := (sp11)))
private theorem fact827 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic18 _ _ fact661 («conditional_rule.open-extension-core-compact» (X := (sp11)))
private theorem fact828 : CompactSpace (sp6) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp11)))
private theorem fact829 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic18 _ _ fact665 («conditional_rule.open-extension-locally-compact» (X := (sp11)))
private theorem fact830 : ¬(PrespectralSpace (sp6)) :=
  propLogic18 _ _ fact667 («conditional_rule.open-extension-compact-open-basis» (X := (sp11)))
private theorem fact831 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic18 _ _ fact668 («conditional_rule.open-extension-coherent» (X := (sp11)))
private theorem fact832 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic18 _ _ fact669 («conditional_rule.open-extension-noetherian» (X := (sp11)))
private theorem fact833 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h1758 : Nonempty (sp11) := condition816
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact834 : ¬(Finite (sp6)) :=
  propLogic18 _ _ fact671 («conditional_rule.open-extension-finite» (X := (sp11)))
private theorem fact835 : ¬(Countable (sp6)) :=
  propLogic18 _ _ fact673 («conditional_rule.open-extension-countable» (X := (sp11)))
private theorem fact836 : ¬(FirstCountableTopology (sp6)) :=
  propLogic18 _ _ fact675 («conditional_rule.open-extension-first-countable» (X := (sp11)))
private theorem fact837 : ¬(SecondCountableTopology (sp6)) :=
  propLogic18 _ _ fact677 («conditional_rule.open-extension-second-countable» (X := (sp11)))
private theorem fact838 : BaireSpace (sp6) :=
  propLogic16 _ _ fact680 («conditional_rule.open-extension-baire» (X := (sp11)))
private theorem fact839 : T0Space (sp6) :=
  propLogic16 _ _ fact682 («conditional_rule.open-extension-t0» (X := (sp11)))
private theorem fact840 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic41 _ _ _ Shared02.fact1529 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact841 : ¬(T1Space (sp5)) :=
  propLogic41 _ _ _ Shared02.fact1531 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact842 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic41 _ _ _ Shared02.fact1522 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact843 : ¬(T2Space (sp5)) :=
  propLogic41 _ _ _ Shared02.fact1533 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact844 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic44 _ _ _ Shared02.fact1681 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact845 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic44 _ _ _ Shared02.fact1697 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact846 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic44 _ _ _ Shared02.fact1690 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact847 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic41 _ _ _ Shared02.fact1490 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact848 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic55 _ _ _ Shared03.fact1809 Shared02.fact1689 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact849 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic41 _ _ _ Shared02.fact1493 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact850 : TopologyByExample.CSpace (sp5) :=
  propLogic55 _ _ _ Shared02.fact1502 Shared02.fact1673 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact851 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic55 _ _ _ Shared02.fact1513 Shared02.fact1680 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact852 : ¬(CompactSpace (sp5)) :=
  propLogic41 _ _ _ Shared02.fact1509 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact853 : LocallyCompactSpace (sp5) :=
  propLogic55 _ _ _ Shared02.fact1523 Shared02.fact1686 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact854 : ¬(PrespectralSpace (sp5)) :=
  propLogic41 _ _ _ Shared02.fact1510 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact855 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic44 _ _ _ Shared02.fact1675 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact856 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic41 _ _ _ Shared02.fact1525 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact857 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic41 _ _ _ Shared02.fact1536 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact858 : ¬(Finite (sp5)) :=
  propLogic41 _ _ _ Shared02.fact1515 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact859 : ¬(Countable (sp5)) :=
  propLogic41 _ _ _ Shared02.fact1514 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact860 : ¬(FirstCountableTopology (sp5)) :=
  propLogic44 _ _ _ Shared02.fact1683 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact861 : ¬(SecondCountableTopology (sp5)) :=
  propLogic41 _ _ _ Shared03.fact1812 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact862 : BaireSpace (sp5) :=
  propLogic55 _ _ _ Shared03.fact1791 Shared02.fact1671 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact863 : T0Space (sp5) :=
  propLogic55 _ _ _ Shared03.fact1817 Shared02.fact1694 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp33)))
private theorem fact864 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic51 _ _ _ Shared02.fact1691 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact865 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic51 _ _ _ fact864 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact866 : ¬(T1Space (sp29)) :=
  propLogic51 _ _ _ Shared01.fact1206 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact867 : ¬(T1Space (sp15)) :=
  propLogic51 _ _ _ fact866 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact868 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic51 _ _ _ Shared01.fact1195 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact869 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic51 _ _ _ fact868 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact870 : ¬(T2Space (sp29)) :=
  propLogic51 _ _ _ Shared01.fact1208 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact871 : ¬(T2Space (sp15)) :=
  propLogic51 _ _ _ fact870 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact872 : TopologyByExample.DSpace (sp29) :=
  propLogic52 _ _ _ Shared03.fact1787 Shared01.fact1190 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact873 : TopologyByExample.DSpace (sp15) :=
  propLogic52 _ _ _ Shared03.fact1377 fact872 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact874 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic52 _ _ _ Shared03.fact1920 Shared01.fact1209 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact875 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic52 _ _ _ Shared01.fact568 fact874 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact876 : TopologyByExample.SoberSpace (sp29) :=
  propLogic52 _ _ _ Shared03.fact1788 Shared01.fact1200 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact877 : TopologyByExample.SoberSpace (sp15) :=
  propLogic52 _ _ _ Shared01.fact565 fact876 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact878 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic51 _ _ _ Shared02.fact1665 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact879 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic51 _ _ _ fact878 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact880 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic52 _ _ _ Shared03.fact1808 Shared02.fact1688 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact881 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic52 _ _ _ Shared03.fact1378 fact880 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact882 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic49 _ _ _ Shared03.fact1909 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact883 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic51 _ _ _ fact882 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact884 : TopologyByExample.CSpace (sp29) :=
  propLogic52 _ _ _ Shared03.fact1786 Shared02.fact1672 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact885 : TopologyByExample.CSpace (sp15) :=
  propLogic52 _ _ _ Shared03.fact1373 fact884 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact886 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic52 _ _ _ Shared03.fact1912 Shared02.fact1679 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact887 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic52 _ _ _ Shared03.fact1352 fact886 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact888 : ¬(CompactSpace (sp15)) :=
  propLogic49 _ _ _ Shared03.fact1345 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact889 : LocallyCompactSpace (sp29) :=
  propLogic52 _ _ _ Shared03.fact1911 Shared02.fact1685 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact890 : LocallyCompactSpace (sp15) :=
  propLogic52 _ _ _ Shared03.fact1351 fact889 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact891 : ¬(PrespectralSpace (sp29)) :=
  propLogic49 _ _ _ Shared03.fact1908 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact892 : ¬(PrespectralSpace (sp15)) :=
  propLogic51 _ _ _ fact891 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact893 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic51 _ _ _ Shared02.fact1674 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact894 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic51 _ _ _ fact893 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact895 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic49 _ _ _ Shared03.fact1367 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact896 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic51 _ _ _ Shared01.fact1215 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact897 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic51 _ _ _ fact896 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact898 : ¬(Finite (sp15)) :=
  propLogic49 _ _ _ Shared03.fact1344 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact899 : ¬(Countable (sp15)) :=
  propLogic49 _ _ _ Shared03.fact1357 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact900 : ¬(FirstCountableTopology (sp29)) :=
  propLogic51 _ _ _ Shared02.fact1682 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact901 : ¬(FirstCountableTopology (sp15)) :=
  propLogic51 _ _ _ fact900 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact902 : ¬(SecondCountableTopology (sp15)) :=
  propLogic49 _ _ _ Shared03.fact1382 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact903 : BaireSpace (sp29) :=
  propLogic52 _ _ _ Shared03.fact1790 Shared02.fact1670 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact904 : BaireSpace (sp15) :=
  propLogic52 _ _ _ Shared03.fact1341 fact903 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact905 : T0Space (sp29) :=
  propLogic52 _ _ _ Shared03.fact1816 Shared02.fact1693 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact906 : T0Space (sp15) :=
  propLogic52 _ _ _ Shared03.fact1388 fact905 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact907 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1139 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact908 : ¬(T1Space (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1143 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact909 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1131 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact910 : ¬(T2Space (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1145 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact911 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1123 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact912 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1146 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact913 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1137 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact914 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1091 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact915 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1133 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact916 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic41 _ _ _ Shared00.fact1319 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact917 : TopologyByExample.CSpace (sp7) :=
  propLogic55 _ _ _ Shared00.fact1326 Shared02.fact1104 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact918 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic55 _ _ _ Shared01.fact1581 Shared02.fact1118 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact919 : CompactSpace (sp7) :=
  propLogic55 _ _ _ Shared01.fact1542 Shared02.fact1111 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact920 : LocallyCompactSpace (sp7) :=
  propLogic55 _ _ _ Shared00.fact1335 Shared02.fact1132 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact921 : ¬(PrespectralSpace (sp7)) :=
  propLogic41 _ _ _ Shared00.fact1330 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact922 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic41 _ _ _ Shared02.fact1840 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact923 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic41 _ _ _ Shared00.fact1336 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact924 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1151 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact925 : ¬(Finite (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1126 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact926 : ¬(Countable (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1121 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact927 : ¬(FirstCountableTopology (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1127 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact928 : ¬(SecondCountableTopology (sp7)) :=
  propLogic44 _ _ _ Shared02.fact1135 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact929 : BaireSpace (sp7) :=
  propLogic55 _ _ _ Shared02.fact1837 Shared02.fact1102 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact930 : T0Space (sp7) :=
  propLogic55 _ _ _ Shared02.fact1858 Shared02.fact1141 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact931 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact1692 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact932 : ¬(T1Space (sp9)) :=
  propLogic51 _ _ _ Shared02.fact1695 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact933 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact1684 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact934 : ¬(T2Space (sp9)) :=
  propLogic51 _ _ _ Shared02.fact1696 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact935 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact1681 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact936 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact1697 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact937 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact1690 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact938 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic51 _ _ _ Shared02.fact1666 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact939 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic52 _ _ _ Shared03.fact1808 Shared02.fact1689 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact940 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic49 _ _ _ Shared03.fact1909 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact941 : TopologyByExample.CSpace (sp9) :=
  propLogic52 _ _ _ Shared03.fact1786 Shared02.fact1673 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact942 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic52 _ _ _ Shared03.fact1912 Shared02.fact1680 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact943 : CompactSpace (sp33) :=
  propLogic55 _ _ _ Shared02.fact731 Shared01.fact1185 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact944 : CompactSpace (sp9) :=
  propLogic52 _ _ _ Shared03.fact1910 fact943 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact945 : LocallyCompactSpace (sp9) :=
  propLogic52 _ _ _ Shared03.fact1911 Shared02.fact1686 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact946 : ¬(PrespectralSpace (sp9)) :=
  propLogic49 _ _ _ Shared03.fact1908 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact947 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact1675 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact948 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic44 _ _ _ Shared01.fact1197 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact949 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic51 _ _ _ fact948 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact950 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact1698 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact951 : ¬(Finite (sp33)) :=
  propLogic41 _ _ _ Shared03.fact1363 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact952 : ¬(Finite (sp9)) :=
  propLogic51 _ _ _ fact951 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact953 : ¬(Countable (sp33)) :=
  propLogic44 _ _ _ fact97 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact954 : ¬(Countable (sp9)) :=
  propLogic51 _ _ _ fact953 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact955 : ¬(FirstCountableTopology (sp9)) :=
  propLogic51 _ _ _ Shared02.fact1683 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact956 : ¬(SecondCountableTopology (sp33)) :=
  propLogic44 _ _ _ fact100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp68)))
private theorem fact957 : ¬(SecondCountableTopology (sp9)) :=
  propLogic51 _ _ _ fact956 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact958 : BaireSpace (sp9) :=
  propLogic52 _ _ _ Shared03.fact1790 Shared02.fact1671 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact959 : T0Space (sp9) :=
  propLogic52 _ _ _ Shared03.fact1816 Shared02.fact1694 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp33)))
private theorem fact960 : CompactSpace (sp29) :=
  propLogic52 _ _ _ Shared03.fact1910 Shared01.fact1185 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact961 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic51 _ _ _ Shared01.fact1197 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact962 : ¬(Finite (sp29)) :=
  propLogic51 _ _ _ fact95 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact963 : ¬(Countable (sp29)) :=
  propLogic51 _ _ _ fact97 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact964 : ¬(SecondCountableTopology (sp29)) :=
  propLogic51 _ _ _ fact100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact965 : TopologyByExample.TDSpace (sp81) :=
  propLogic55 _ _ _ Shared03.fact888 Shared02.fact1948 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact966 : T1Space (sp81) :=
  propLogic55 _ _ _ Shared03.fact891 Shared02.fact1941 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact967 : ¬(TopologyByExample.KCSpace (sp81)) :=
  propLogic44 _ _ _ Shared02.fact1944 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact968 : ¬(T2Space (sp81)) :=
  propLogic44 _ _ _ Shared00.fact792 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact969 : TopologyByExample.DSpace (sp81) :=
  propLogic55 _ _ _ Shared03.fact874 Shared02.fact1942 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact970 : TopologyByExample.WellFilteredSpace (sp81) :=
  propLogic55 _ _ _ Shared03.fact892 Shared02.fact1959 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact971 : TopologyByExample.SoberSpace (sp81) :=
  propLogic55 _ _ _ Shared03.fact887 Shared00.fact789 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact972 : ¬(AlexandrovDiscrete (sp81)) :=
  propLogic44 _ _ _ Shared00.fact770 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact973 : ¬(TopologyByExample.ScottTopologySpace (sp81)) :=
  propLogic44 _ _ _ Shared00.fact787 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact974 : ¬(TopologyByExample.BSpace (sp81)) :=
  propLogic44 _ _ _ Shared00.fact773 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact975 : ¬(TopologyByExample.CSpace (sp81)) :=
  propLogic44 _ _ _ Shared00.fact772 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact976 : ¬(TopologyByExample.CoreCompactSpace (sp81)) :=
  propLogic44 _ _ _ Shared00.fact779 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact977 : ¬(CompactSpace (sp81)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact978 : ¬(LocallyCompactSpace (sp81)) :=
  propLogic44 _ _ _ Shared00.fact771 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact979 : ¬(PrespectralSpace (sp81)) :=
  propLogic44 _ _ _ Shared00.fact777 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact980 : TopologyByExample.CoherentSpace (sp81) :=
  propLogic55 _ _ _ Shared03.fact865 Shared02.fact1926 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact981 : ¬(TopologicalSpace.NoetherianSpace (sp81)) :=
  propLogic44 _ _ _ Shared00.fact785 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact982 : ¬(ZeroDimensionalSpace (sp81)) :=
  propLogic44 _ _ _ Shared00.fact794 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact983 : ¬(Finite (sp81)) :=
  propLogic44 _ _ _ Shared00.fact783 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact984 : ¬(Countable (sp81)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact985 : ¬(FirstCountableTopology (sp81)) :=
  propLogic44 _ _ _ Shared00.fact769 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact986 : ¬(SecondCountableTopology (sp81)) :=
  propLogic44 _ _ _ Shared00.fact788 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact987 : BaireSpace (sp81) :=
  propLogic55 _ _ _ Shared03.fact859 Shared02.fact1920 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact988 : T0Space (sp81) :=
  propLogic55 _ _ _ Shared03.fact890 Shared02.fact1954 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp84)))
private theorem fact989 : ¬(T1Space (sp32)) :=
  propLogic44 _ _ _ Shared00.fact265 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact990 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact249 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact991 : ¬(T2Space (sp32)) :=
  propLogic44 _ _ _ Shared00.fact266 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact992 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic55 _ _ _ fact575 Shared00.fact238 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact993 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact252 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact994 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact268 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact995 : ¬(Finite (sp32)) :=
  propLogic44 _ _ _ Shared00.fact246 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact996 : TopologyByExample.TDSpace (sp47) :=
  propLogic87 _ _ _ Shared02.fact1948 Shared03.fact424 («conditional_rule.sum-t-d» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact997 : ¬(T1Space (sp47)) :=
  propLogic53 _ _ _ Shared03.fact425 («conditional_rule.sum-t1» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact998 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic53 _ _ _ Shared03.fact421 («conditional_rule.sum-kc-space» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact999 : ¬(T2Space (sp47)) :=
  propLogic53 _ _ _ Shared03.fact426 («conditional_rule.sum-t2» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1000 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic53 _ _ _ Shared03.fact414 («conditional_rule.sum-d-space» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1001 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic53 _ _ _ Shared03.fact420 («conditional_rule.sum-well-filtered» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1002 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic53 _ _ _ Shared03.fact423 («conditional_rule.sum-sober» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1003 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic50 _ _ _ Shared00.fact770 («conditional_rule.sum-alexandrov» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1004 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic53 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1005 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic50 _ _ _ Shared00.fact773 («conditional_rule.sum-b-space» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1006 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic50 _ _ _ Shared00.fact772 («conditional_rule.sum-c-space» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1007 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic50 _ _ _ Shared00.fact779 («conditional_rule.sum-core-compact» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1008 : CompactSpace (sp47) :=
  propLogic87 _ _ _ Shared02.fact1929 Shared03.fact408 («conditional_rule.sum-compact» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1009 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic50 _ _ _ Shared00.fact771 («conditional_rule.sum-locally-compact» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1010 : ¬(PrespectralSpace (sp47)) :=
  propLogic50 _ _ _ Shared00.fact777 («conditional_rule.sum-compact-open-basis» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1011 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic87 _ _ _ Shared02.fact1926 Shared03.fact407 («conditional_rule.sum-coherent» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1012 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic50 _ _ _ Shared00.fact785 («conditional_rule.sum-noetherian» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1013 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic53 _ _ _ Shared03.fact429 («conditional_rule.sum-zero-dimensional» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1014 : ¬(Finite (sp47)) :=
  propLogic53 _ _ _ Shared03.fact416 («conditional_rule.sum-finite» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1015 : ¬(Countable (sp47)) :=
  propLogic53 _ _ _ Shared03.fact413 («conditional_rule.sum-countable» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1016 : ¬(FirstCountableTopology (sp47)) :=
  propLogic50 _ _ _ Shared00.fact769 («conditional_rule.sum-first-countable» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1017 : ¬(SecondCountableTopology (sp47)) :=
  propLogic53 _ _ _ Shared03.fact422 («conditional_rule.sum-second-countable» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1018 : BaireSpace (sp47) :=
  propLogic87 _ _ _ Shared02.fact1920 Shared03.fact404 («conditional_rule.sum-baire» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1019 : T0Space (sp47) :=
  propLogic87 _ _ _ Shared02.fact1954 Shared03.fact419 («conditional_rule.sum-t0» (X := (sp84)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1020 : TopologyByExample.TDSpace (sp76) :=
  propLogic87 _ _ _ Shared03.fact378 Shared02.fact1948 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1021 : T1Space (sp76) :=
  propLogic87 _ _ _ Shared03.fact330 Shared02.fact1941 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1022 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic50 _ _ _ Shared01.fact434 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1023 : ¬(T2Space (sp76)) :=
  propLogic50 _ _ _ Shared01.fact438 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1024 : TopologyByExample.DSpace (sp76) :=
  propLogic87 _ _ _ Shared03.fact331 Shared02.fact1942 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1025 : ¬(TopologyByExample.WellFilteredSpace (sp76)) :=
  propLogic50 _ _ _ Shared03.fact332 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1026 : ¬(TopologyByExample.SoberSpace (sp76)) :=
  propLogic50 _ _ _ Shared03.fact333 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1027 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic50 _ _ _ Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1028 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic50 _ _ _ Shared03.fact379 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1029 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic50 _ _ _ Shared03.fact335 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1030 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic50 _ _ _ Shared03.fact334 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1031 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  propLogic53 _ _ _ Shared00.fact779 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1032 : CompactSpace (sp76) :=
  propLogic87 _ _ _ Shared03.fact345 Shared02.fact1929 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1033 : ¬(LocallyCompactSpace (sp76)) :=
  propLogic53 _ _ _ Shared00.fact771 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1034 : ¬(PrespectralSpace (sp76)) :=
  propLogic53 _ _ _ Shared00.fact777 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1035 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic87 _ _ _ Shared01.fact424 Shared02.fact1926 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1036 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic53 _ _ _ Shared00.fact785 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1037 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic50 _ _ _ Shared01.fact440 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1038 : ¬(Finite (sp76)) :=
  propLogic50 _ _ _ Shared03.fact367 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1039 : ¬(Countable (sp76)) :=
  propLogic50 _ _ _ Shared03.fact359 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1040 : ¬(FirstCountableTopology (sp76)) :=
  propLogic50 _ _ _ Shared03.fact324 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1041 : ¬(SecondCountableTopology (sp76)) :=
  propLogic50 _ _ _ Shared03.fact366 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1042 : BaireSpace (sp76) :=
  propLogic87 _ _ _ Shared03.fact1056 Shared02.fact1920 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1043 : T0Space (sp76) :=
  propLogic87 _ _ _ Shared03.fact392 Shared02.fact1954 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp84)))
private theorem fact1044 : ¬(TopologyByExample.TDSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact1001 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1045 : ¬(T1Space (sp71)) :=
  propLogic41 _ _ _ Shared03.fact1851 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1046 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic44 _ _ _ Shared02.fact1944 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1047 : ¬(T2Space (sp71)) :=
  propLogic44 _ _ _ Shared00.fact792 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1048 : TopologyByExample.DSpace (sp71) :=
  propLogic55 _ _ _ Shared03.fact1152 Shared02.fact1942 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1049 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic55 _ _ _ Shared03.fact982 Shared02.fact1959 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1050 : TopologyByExample.SoberSpace (sp71) :=
  propLogic55 _ _ _ Shared03.fact981 Shared00.fact789 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1051 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic44 _ _ _ Shared00.fact770 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1052 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic44 _ _ _ Shared00.fact787 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1053 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic44 _ _ _ Shared00.fact773 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1054 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic44 _ _ _ Shared00.fact772 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1055 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic44 _ _ _ Shared00.fact779 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1056 : CompactSpace (sp71) :=
  propLogic55 _ _ _ Shared03.fact987 Shared02.fact1929 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1057 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic44 _ _ _ Shared00.fact771 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1058 : ¬(PrespectralSpace (sp71)) :=
  propLogic44 _ _ _ Shared00.fact777 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1059 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic55 _ _ _ Shared01.fact1330 Shared02.fact1926 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1060 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic44 _ _ _ Shared00.fact785 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1061 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic44 _ _ _ Shared00.fact794 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1062 : ¬(Finite (sp71)) :=
  propLogic44 _ _ _ Shared00.fact783 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1063 : ¬(Countable (sp71)) :=
  propLogic41 _ _ _ Shared03.fact1842 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1064 : ¬(FirstCountableTopology (sp71)) :=
  propLogic44 _ _ _ Shared00.fact769 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1065 : ¬(SecondCountableTopology (sp71)) :=
  propLogic44 _ _ _ Shared00.fact788 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1066 : BaireSpace (sp71) :=
  propLogic55 _ _ _ Shared01.fact1329 Shared02.fact1920 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1067 : T0Space (sp71) :=
  propLogic55 _ _ _ Shared03.fact1003 Shared02.fact1954 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp84)))
private theorem fact1068 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic18 _ _ fact641 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1069 : Nonempty (sp32) := by
  have h2232 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h2232
  have h2231 : Nonempty (sp32) := inferInstance
  exact h2231
private theorem fact1070 : ¬(T1Space (sp13)) :=
  have _h2233 : Nonempty (sp32) := condition1069
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact1071 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2236 : Nonempty (sp32) := condition1069
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact1072 : ¬(T2Space (sp13)) :=
  have _h2239 : Nonempty (sp32) := condition1069
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact1073 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic18 _ _ fact646 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact1074 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic18 _ _ fact648 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact1075 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic18 _ _ fact650 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact1076 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic18 _ _ fact652 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact1077 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic16 _ _ fact654 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact1078 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic18 _ _ fact656 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact1079 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic18 _ _ fact658 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact1080 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic18 _ _ fact660 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact1081 : CompactSpace (sp13) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact1082 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic18 _ _ fact664 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact1083 : ¬(PrespectralSpace (sp13)) :=
  propLogic18 _ _ fact666 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact1084 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic16 _ _ fact992 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact1085 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic18 _ _ fact993 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact1086 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2268 : Nonempty (sp32) := condition1069
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1087 : ¬(Finite (sp13)) :=
  propLogic18 _ _ fact995 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact1088 : ¬(Countable (sp13)) :=
  propLogic18 _ _ fact672 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact1089 : ¬(FirstCountableTopology (sp13)) :=
  propLogic18 _ _ fact674 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact1090 : ¬(SecondCountableTopology (sp13)) :=
  propLogic18 _ _ fact676 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact1091 : BaireSpace (sp13) :=
  propLogic16 _ _ fact679 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact1092 : T0Space (sp13) :=
  propLogic16 _ _ fact681 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact1093 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic41 _ _ _ Shared02.fact1529 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1094 : ¬(T1Space (sp12)) :=
  propLogic41 _ _ _ Shared02.fact1531 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1095 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic41 _ _ _ Shared02.fact1522 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1096 : ¬(T2Space (sp12)) :=
  propLogic41 _ _ _ Shared02.fact1533 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1097 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic44 _ _ _ Shared01.fact1613 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1098 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic44 _ _ _ Shared01.fact1627 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1099 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic44 _ _ _ Shared01.fact1620 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1100 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic41 _ _ _ Shared02.fact1490 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1101 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic55 _ _ _ Shared03.fact1809 Shared01.fact1619 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1102 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic41 _ _ _ Shared02.fact1493 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1103 : TopologyByExample.CSpace (sp12) :=
  propLogic55 _ _ _ Shared02.fact1502 Shared01.fact1606 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1104 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic55 _ _ _ Shared02.fact1513 Shared01.fact1612 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1105 : ¬(CompactSpace (sp12)) :=
  propLogic41 _ _ _ Shared02.fact1509 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1106 : LocallyCompactSpace (sp12) :=
  propLogic55 _ _ _ Shared02.fact1523 Shared01.fact1618 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1107 : ¬(PrespectralSpace (sp12)) :=
  propLogic41 _ _ _ Shared02.fact1510 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1108 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic55 _ _ _ Shared03.fact1797 Shared01.fact1609 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1109 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic41 _ _ _ Shared02.fact1525 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1110 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic41 _ _ _ Shared02.fact1536 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1111 : ¬(Finite (sp12)) :=
  propLogic41 _ _ _ Shared02.fact1515 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1112 : ¬(Countable (sp12)) :=
  propLogic41 _ _ _ Shared02.fact1514 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1113 : ¬(FirstCountableTopology (sp12)) :=
  propLogic44 _ _ _ Shared01.fact1614 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1114 : ¬(SecondCountableTopology (sp12)) :=
  propLogic41 _ _ _ Shared03.fact1812 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1115 : BaireSpace (sp12) :=
  propLogic55 _ _ _ Shared03.fact1791 Shared01.fact1604 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1116 : T0Space (sp12) :=
  propLogic55 _ _ _ Shared03.fact1817 Shared01.fact1622 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp59)))
private theorem fact1117 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact1593 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1118 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic51 _ _ _ fact1117 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1119 : ¬(T1Space (sp56)) :=
  propLogic44 _ _ _ Shared01.fact1205 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1120 : ¬(T1Space (sp37)) :=
  propLogic51 _ _ _ fact1119 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1121 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic44 _ _ _ Shared01.fact1194 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1122 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic51 _ _ _ fact1121 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1123 : ¬(T2Space (sp56)) :=
  propLogic44 _ _ _ Shared01.fact1207 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1124 : ¬(T2Space (sp37)) :=
  propLogic51 _ _ _ fact1123 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1125 : TopologyByExample.DSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact1787 Shared03.fact1306 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1126 : TopologyByExample.DSpace (sp37) :=
  propLogic52 _ _ _ Shared03.fact1377 fact1125 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1127 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact1920 Shared03.fact1337 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1128 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic52 _ _ _ Shared01.fact568 fact1127 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1129 : TopologyByExample.SoberSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact1788 Shared03.fact1307 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1130 : TopologyByExample.SoberSpace (sp37) :=
  propLogic52 _ _ _ Shared01.fact565 fact1129 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1131 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic44 _ _ _ Shared03.fact1576 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1132 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic51 _ _ _ fact1131 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1133 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact1808 Shared03.fact1331 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1134 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic52 _ _ _ Shared03.fact1378 fact1133 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1135 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic41 _ _ _ Shared03.fact1909 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1136 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic51 _ _ _ fact1135 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1137 : TopologyByExample.CSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact1786 Shared03.fact1305 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1138 : TopologyByExample.CSpace (sp37) :=
  propLogic52 _ _ _ Shared03.fact1373 fact1137 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1139 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact1912 Shared03.fact1585 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1140 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic52 _ _ _ Shared03.fact1352 fact1139 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1141 : ¬(CompactSpace (sp37)) :=
  propLogic49 _ _ _ Shared03.fact1345 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1142 : LocallyCompactSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact1911 Shared03.fact1584 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1143 : LocallyCompactSpace (sp37) :=
  propLogic52 _ _ _ Shared03.fact1351 fact1142 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1144 : ¬(PrespectralSpace (sp56)) :=
  propLogic41 _ _ _ Shared03.fact1908 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1145 : ¬(PrespectralSpace (sp37)) :=
  propLogic51 _ _ _ fact1144 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1146 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact1796 Shared03.fact1314 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1147 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic52 _ _ _ Shared03.fact1795 fact1146 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1148 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic49 _ _ _ Shared03.fact1367 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1149 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic44 _ _ _ Shared01.fact1214 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1150 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic51 _ _ _ fact1149 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1151 : ¬(Finite (sp37)) :=
  propLogic49 _ _ _ Shared03.fact1344 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1152 : ¬(Countable (sp37)) :=
  propLogic49 _ _ _ Shared03.fact1357 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1153 : ¬(FirstCountableTopology (sp56)) :=
  propLogic44 _ _ _ Shared03.fact1575 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1154 : ¬(FirstCountableTopology (sp37)) :=
  propLogic51 _ _ _ fact1153 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1155 : ¬(SecondCountableTopology (sp37)) :=
  propLogic49 _ _ _ Shared03.fact1382 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1156 : BaireSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact1790 Shared03.fact1309 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1157 : BaireSpace (sp37) :=
  propLogic52 _ _ _ Shared03.fact1341 fact1156 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1158 : T0Space (sp56) :=
  propLogic55 _ _ _ Shared03.fact1816 Shared03.fact1334 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1159 : T0Space (sp37) :=
  propLogic52 _ _ _ Shared03.fact1388 fact1158 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1160 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1139 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1161 : ¬(T1Space (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1143 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1162 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1131 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1163 : ¬(T2Space (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1145 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1164 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1123 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1165 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1146 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1166 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1137 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1167 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1091 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1168 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1133 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1169 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic49 _ _ _ Shared03.fact1909 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1170 : TopologyByExample.CSpace (sp19) :=
  propLogic52 _ _ _ Shared03.fact1786 Shared02.fact1104 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1171 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic52 _ _ _ Shared03.fact1912 Shared02.fact1118 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1172 : CompactSpace (sp19) :=
  propLogic52 _ _ _ Shared03.fact1910 Shared02.fact1111 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1173 : LocallyCompactSpace (sp19) :=
  propLogic52 _ _ _ Shared03.fact1911 Shared02.fact1132 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1174 : ¬(PrespectralSpace (sp19)) :=
  propLogic49 _ _ _ Shared03.fact1908 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1175 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic52 _ _ _ Shared03.fact1796 Shared02.fact1108 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1176 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic49 _ _ _ Shared03.fact1918 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1177 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1151 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1178 : ¬(Finite (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1126 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1179 : ¬(Countable (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1121 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1180 : ¬(FirstCountableTopology (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1127 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1181 : ¬(SecondCountableTopology (sp19)) :=
  propLogic51 _ _ _ Shared02.fact1135 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1182 : BaireSpace (sp19) :=
  propLogic52 _ _ _ Shared03.fact1790 Shared02.fact1102 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1183 : T0Space (sp19) :=
  propLogic52 _ _ _ Shared03.fact1816 Shared02.fact1141 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1184 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic51 _ _ _ Shared01.fact1621 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1185 : ¬(T1Space (sp23)) :=
  propLogic51 _ _ _ Shared01.fact1624 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1186 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic51 _ _ _ Shared01.fact1617 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1187 : ¬(T2Space (sp23)) :=
  propLogic51 _ _ _ Shared01.fact1626 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1188 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic51 _ _ _ Shared01.fact1613 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1189 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic51 _ _ _ Shared01.fact1627 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1190 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic51 _ _ _ Shared01.fact1620 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1191 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic51 _ _ _ Shared01.fact1600 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1192 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic52 _ _ _ Shared03.fact1808 Shared01.fact1619 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1193 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic49 _ _ _ Shared03.fact1909 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1194 : TopologyByExample.CSpace (sp23) :=
  propLogic52 _ _ _ Shared03.fact1786 Shared01.fact1606 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1195 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic52 _ _ _ Shared03.fact1912 Shared01.fact1612 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1196 : CompactSpace (sp59) :=
  propLogic55 _ _ _ Shared03.fact1669 Shared02.fact731 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1197 : CompactSpace (sp23) :=
  propLogic52 _ _ _ Shared03.fact1910 fact1196 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1198 : LocallyCompactSpace (sp23) :=
  propLogic52 _ _ _ Shared03.fact1911 Shared01.fact1618 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1199 : ¬(PrespectralSpace (sp23)) :=
  propLogic49 _ _ _ Shared03.fact1908 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1200 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic52 _ _ _ Shared03.fact1796 Shared01.fact1609 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1201 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic49 _ _ _ Shared03.fact1918 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1202 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic51 _ _ _ Shared01.fact1632 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1203 : ¬(Finite (sp59)) :=
  propLogic44 _ _ _ Shared03.fact1363 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1204 : ¬(Finite (sp23)) :=
  propLogic51 _ _ _ fact1203 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1205 : ¬(Countable (sp59)) :=
  propLogic41 _ _ _ Shared03.fact1671 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1206 : ¬(Countable (sp23)) :=
  propLogic51 _ _ _ fact1205 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1207 : ¬(FirstCountableTopology (sp23)) :=
  propLogic51 _ _ _ Shared01.fact1614 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1208 : ¬(SecondCountableTopology (sp59)) :=
  propLogic41 _ _ _ Shared01.fact1213 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1209 : ¬(SecondCountableTopology (sp23)) :=
  propLogic51 _ _ _ fact1208 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1210 : BaireSpace (sp23) :=
  propLogic52 _ _ _ Shared03.fact1790 Shared01.fact1604 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1211 : T0Space (sp23) :=
  propLogic52 _ _ _ Shared03.fact1816 Shared01.fact1622 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp59)))
private theorem fact1212 : CompactSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact1910 Shared03.fact1669 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1213 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic41 _ _ _ Shared03.fact1918 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1214 : ¬(Finite (sp56)) :=
  propLogic44 _ _ _ Shared01.fact1193 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1215 : ¬(Countable (sp56)) :=
  propLogic44 _ _ _ Shared03.fact1671 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1216 : ¬(SecondCountableTopology (sp56)) :=
  propLogic44 _ _ _ Shared01.fact1213 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1217 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic51 _ _ _ Shared02.fact1139 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1218 : ¬(T1Space (sp10)) :=
  propLogic49 _ _ _ Shared03.fact1451 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1219 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic49 _ _ _ Shared00.fact705 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1220 : ¬(T2Space (sp10)) :=
  propLogic49 _ _ _ Shared00.fact727 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1221 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic51 _ _ _ Shared02.fact1123 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1222 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic51 _ _ _ Shared02.fact1146 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1223 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic51 _ _ _ Shared02.fact1137 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1224 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic51 _ _ _ Shared02.fact1091 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1225 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic51 _ _ _ Shared02.fact1133 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1226 : TopologyByExample.BSpace (sp10) :=
  propLogic52 _ _ _ Shared00.fact667 Shared02.fact1095 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1227 : TopologyByExample.CSpace (sp10) :=
  propLogic52 _ _ _ Shared00.fact677 Shared02.fact1104 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1228 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic52 _ _ _ Shared03.fact1104 Shared02.fact1118 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1229 : CompactSpace (sp10) :=
  propLogic52 _ _ _ Shared03.fact1090 Shared02.fact1111 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1230 : LocallyCompactSpace (sp10) :=
  propLogic52 _ _ _ Shared00.fact706 Shared02.fact1132 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1231 : PrespectralSpace (sp10) :=
  propLogic52 _ _ _ Shared00.fact685 Shared02.fact1114 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1232 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic52 _ _ _ Shared03.fact1453 Shared02.fact1108 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1233 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic49 _ _ _ Shared00.fact694 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1234 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic49 _ _ _ Shared00.fact738 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1235 : ¬(Finite (sp10)) :=
  propLogic49 _ _ _ Shared00.fact695 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1236 : ¬(Countable (sp10)) :=
  propLogic49 _ _ _ Shared03.fact1442 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1237 : ¬(FirstCountableTopology (sp10)) :=
  propLogic51 _ _ _ Shared02.fact1127 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1238 : ¬(SecondCountableTopology (sp10)) :=
  propLogic49 _ _ _ Shared03.fact1106 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1239 : BaireSpace (sp10) :=
  propLogic52 _ _ _ Shared03.fact1083 Shared02.fact1102 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1240 : T0Space (sp10) :=
  propLogic52 _ _ _ Shared03.fact1115 Shared02.fact1141 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1241 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic51 _ _ _ Shared01.fact1621 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1242 : ¬(T1Space (sp14)) :=
  propLogic49 _ _ _ Shared03.fact1451 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1243 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic49 _ _ _ Shared00.fact705 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1244 : ¬(T2Space (sp14)) :=
  propLogic49 _ _ _ Shared00.fact727 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1245 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic51 _ _ _ Shared01.fact1613 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1246 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic51 _ _ _ Shared01.fact1627 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1247 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic51 _ _ _ Shared01.fact1620 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1248 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic51 _ _ _ Shared01.fact1600 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1249 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic52 _ _ _ Shared03.fact1100 Shared01.fact1619 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1250 : TopologyByExample.BSpace (sp14) :=
  propLogic52 _ _ _ Shared00.fact667 Shared01.fact1602 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1251 : TopologyByExample.CSpace (sp14) :=
  propLogic52 _ _ _ Shared00.fact677 Shared01.fact1606 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1252 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic52 _ _ _ Shared03.fact1104 Shared01.fact1612 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1253 : CompactSpace (sp14) :=
  propLogic52 _ _ _ Shared03.fact1090 fact1196 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1254 : LocallyCompactSpace (sp14) :=
  propLogic52 _ _ _ Shared00.fact706 Shared01.fact1618 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1255 : PrespectralSpace (sp14) :=
  propLogic52 _ _ _ Shared00.fact685 Shared01.fact1611 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1256 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic52 _ _ _ Shared03.fact1453 Shared01.fact1609 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1257 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic49 _ _ _ Shared00.fact694 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1258 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic49 _ _ _ Shared00.fact738 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1259 : ¬(Finite (sp14)) :=
  propLogic49 _ _ _ Shared00.fact695 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1260 : ¬(Countable (sp14)) :=
  propLogic49 _ _ _ Shared03.fact1442 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1261 : ¬(FirstCountableTopology (sp14)) :=
  propLogic51 _ _ _ Shared01.fact1614 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1262 : ¬(SecondCountableTopology (sp14)) :=
  propLogic49 _ _ _ Shared03.fact1106 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1263 : BaireSpace (sp14) :=
  propLogic52 _ _ _ Shared03.fact1083 Shared01.fact1604 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1264 : T0Space (sp14) :=
  propLogic52 _ _ _ Shared03.fact1115 Shared01.fact1622 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact1265 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic44 _ _ _ Shared03.fact1593 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1266 : ¬(T1Space (sp42)) :=
  propLogic41 _ _ _ Shared03.fact1451 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1267 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic41 _ _ _ Shared00.fact705 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1268 : ¬(T2Space (sp42)) :=
  propLogic41 _ _ _ Shared00.fact727 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1269 : TopologyByExample.DSpace (sp42) :=
  propLogic55 _ _ _ Shared03.fact1092 Shared03.fact1306 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1270 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic55 _ _ _ Shared03.fact1119 Shared03.fact1337 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1271 : TopologyByExample.SoberSpace (sp42) :=
  propLogic55 _ _ _ Shared03.fact1111 Shared03.fact1307 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1272 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic44 _ _ _ Shared03.fact1576 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1273 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic55 _ _ _ Shared03.fact1100 Shared03.fact1331 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1274 : TopologyByExample.BSpace (sp42) :=
  propLogic55 _ _ _ Shared00.fact667 Shared03.fact1304 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1275 : TopologyByExample.CSpace (sp42) :=
  propLogic55 _ _ _ Shared00.fact677 Shared03.fact1305 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1276 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic55 _ _ _ Shared03.fact1104 Shared03.fact1585 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1277 : CompactSpace (sp42) :=
  propLogic55 _ _ _ Shared03.fact1090 Shared03.fact1669 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1278 : LocallyCompactSpace (sp42) :=
  propLogic55 _ _ _ Shared00.fact706 Shared03.fact1584 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1279 : PrespectralSpace (sp42) :=
  propLogic55 _ _ _ Shared00.fact685 Shared03.fact1582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1280 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic55 _ _ _ Shared03.fact1453 Shared03.fact1314 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1281 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic41 _ _ _ Shared00.fact694 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1282 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic41 _ _ _ Shared00.fact738 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1283 : ¬(Finite (sp42)) :=
  propLogic41 _ _ _ Shared00.fact695 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1284 : ¬(Countable (sp42)) :=
  propLogic41 _ _ _ Shared03.fact1442 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1285 : ¬(FirstCountableTopology (sp42)) :=
  propLogic44 _ _ _ Shared03.fact1575 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1286 : ¬(SecondCountableTopology (sp42)) :=
  propLogic41 _ _ _ Shared03.fact1106 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1287 : BaireSpace (sp42) :=
  propLogic55 _ _ _ Shared03.fact1083 Shared03.fact1309 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1288 : T0Space (sp42) :=
  propLogic55 _ _ _ Shared03.fact1115 Shared03.fact1334 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1289 : TopologicalSpace.NoetherianSpace (sp59) :=
  propLogic55 _ _ _ Shared03.fact1313 Shared03.fact1362 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1290 : TopologyByExample.TDSpace (sp22) :=
  propLogic55 _ _ _ Shared02.fact1948 Shared02.fact1081 («conditional_rule.sum-t-d» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1291 : ¬(T1Space (sp22)) :=
  propLogic44 _ _ _ Shared02.fact1083 («conditional_rule.sum-t1» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1292 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic41 _ _ _ Shared02.fact1944 («conditional_rule.sum-kc-space» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1293 : ¬(T2Space (sp22)) :=
  propLogic41 _ _ _ Shared00.fact792 («conditional_rule.sum-t2» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1294 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic44 _ _ _ Shared02.fact1071 («conditional_rule.sum-d-space» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1295 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic44 _ _ _ Shared02.fact1085 («conditional_rule.sum-well-filtered» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1296 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic44 _ _ _ Shared02.fact1079 («conditional_rule.sum-sober» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1297 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic41 _ _ _ Shared00.fact770 («conditional_rule.sum-alexandrov» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1298 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic41 _ _ _ Shared00.fact787 («conditional_rule.sum-scott» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1299 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic41 _ _ _ Shared00.fact773 («conditional_rule.sum-b-space» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1300 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic41 _ _ _ Shared00.fact772 («conditional_rule.sum-c-space» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1301 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic41 _ _ _ Shared00.fact779 («conditional_rule.sum-core-compact» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1302 : CompactSpace (sp22) :=
  propLogic55 _ _ _ Shared02.fact1929 Shared02.fact1064 («conditional_rule.sum-compact» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1303 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic41 _ _ _ Shared00.fact771 («conditional_rule.sum-locally-compact» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1304 : ¬(PrespectralSpace (sp22)) :=
  propLogic41 _ _ _ Shared00.fact777 («conditional_rule.sum-compact-open-basis» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1305 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic44 _ _ _ Shared02.fact1062 («conditional_rule.sum-coherent» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1306 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic41 _ _ _ Shared00.fact785 («conditional_rule.sum-noetherian» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1307 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic41 _ _ _ Shared00.fact794 («conditional_rule.sum-zero-dimensional» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1308 : ¬(Finite (sp22)) :=
  propLogic41 _ _ _ Shared00.fact783 («conditional_rule.sum-finite» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1309 : Countable (sp22) :=
  propLogic55 _ _ _ Shared00.fact780 Shared02.fact1070 («conditional_rule.sum-countable» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1310 : ¬(FirstCountableTopology (sp22)) :=
  propLogic41 _ _ _ Shared00.fact769 («conditional_rule.sum-first-countable» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1311 : ¬(SecondCountableTopology (sp22)) :=
  propLogic41 _ _ _ Shared00.fact788 («conditional_rule.sum-second-countable» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1312 : BaireSpace (sp22) :=
  propLogic55 _ _ _ Shared02.fact1920 Shared02.fact1058 («conditional_rule.sum-baire» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1313 : T0Space (sp22) :=
  propLogic55 _ _ _ Shared02.fact1954 Shared02.fact1082 («conditional_rule.sum-t0» (X := (sp84)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1314 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic49 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1315 : ¬(T1Space (sp27)) :=
  propLogic49 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1316 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic49 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1317 : ¬(T2Space (sp27)) :=
  propLogic49 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1318 : TopologyByExample.DSpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact207 fact714 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1319 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic33 _ _ _ Shared02.fact1959 Shared03.fact637 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1320 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact797 fact1319 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1321 : TopologyByExample.SoberSpace (sp52) :=
  propLogic33 _ _ _ Shared00.fact789 Shared03.fact633 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1322 : TopologyByExample.SoberSpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact796 fact1321 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1323 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic49 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1324 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h2746 : Nonempty (sp84) := condition709
  have _h2747 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic54 _ _ _ _ _ Shared00.fact787 («conditional_rule.product-scott-transfers» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1325 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic51 _ _ _ fact1324 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1326 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h2752 : Nonempty (sp84) := condition709
  have _h2753 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic50 _ _ _ Shared00.fact773 («conditional_rule.product-b-space» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1327 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic51 _ _ _ fact1326 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1328 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h2758 : Nonempty (sp84) := condition709
  have _h2759 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic50 _ _ _ Shared00.fact772 («conditional_rule.product-c-space» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1329 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic51 _ _ _ fact1328 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1330 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic51 _ _ _ fact722 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1331 : CompactSpace (sp27) :=
  propLogic52 _ _ _ Shared03.fact1609 fact724 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1332 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic51 _ _ _ fact726 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1333 : ¬(PrespectralSpace (sp27)) :=
  propLogic51 _ _ _ fact728 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1334 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic51 _ _ _ fact730 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1335 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic51 _ _ _ fact732 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1336 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic49 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1337 : ¬(Finite (sp27)) :=
  propLogic49 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1338 : Countable (sp52) :=
  propLogic33 _ _ _ Shared00.fact780 Shared03.fact623 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1339 : Countable (sp27) :=
  propLogic52 _ _ _ Shared03.fact215 fact1338 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1340 : ¬(FirstCountableTopology (sp52)) :=
  have _h2784 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic12 _ _ Shared00.fact769 («conditional_rule.product-first-countable-first-factor» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1341 : ¬(FirstCountableTopology (sp27)) :=
  propLogic51 _ _ _ fact1340 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1342 : ¬(SecondCountableTopology (sp52)) :=
  have _h2789 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic12 _ _ Shared00.fact788 («conditional_rule.product-second-countable-first-factor» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1343 : ¬(SecondCountableTopology (sp27)) :=
  propLogic51 _ _ _ fact1342 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1344 : BaireSpace (sp27) :=
  propLogic52 _ _ _ Shared02.fact714 fact739 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1345 : T0Space (sp27) :=
  propLogic52 _ _ _ Shared03.fact242 fact741 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1346 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2797 : Nonempty (sp84) := condition709
  have _h2798 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic91 _ _ _ Shared03.fact627 («conditional_rule.product-kc-space-factors» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1347 : ¬(T2Space (sp52)) :=
  have _h2801 : Nonempty (sp84) := condition709
  have _h2802 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic53 _ _ _ Shared03.fact636 («conditional_rule.product-t2» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1348 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h2805 : Nonempty (sp84) := condition709
  have _h2806 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic50 _ _ _ Shared00.fact770 («conditional_rule.product-alexandrov» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1349 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2809 : Nonempty (sp84) := condition709
  have _h2810 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic53 _ _ _ Shared03.fact638 («conditional_rule.product-zero-dimensional» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1350 : ¬(Finite (sp52)) :=
  have _h2813 : Nonempty (sp84) := condition709
  have _h2814 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition324
  propLogic53 _ _ _ Shared03.fact625 («conditional_rule.product-finite» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1351 : TopologyByExample.TDSpace (sp69) :=
  propLogic87 _ _ _ Shared02.fact1948 Shared03.fact1891 («conditional_rule.sum-t-d» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1352 : T1Space (sp69) :=
  propLogic87 _ _ _ Shared02.fact1941 Shared03.fact1297 («conditional_rule.sum-t1» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1353 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic50 _ _ _ Shared02.fact1944 («conditional_rule.sum-kc-space» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1354 : ¬(T2Space (sp69)) :=
  propLogic50 _ _ _ Shared00.fact792 («conditional_rule.sum-t2» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1355 : TopologyByExample.DSpace (sp69) :=
  propLogic87 _ _ _ Shared02.fact1942 Shared03.fact1895 («conditional_rule.sum-d-space» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1356 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic87 _ _ _ Shared02.fact1959 Shared03.fact1902 («conditional_rule.sum-well-filtered» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1357 : TopologyByExample.SoberSpace (sp69) :=
  propLogic87 _ _ _ Shared00.fact789 Shared03.fact1899 («conditional_rule.sum-sober» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1358 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic50 _ _ _ Shared00.fact770 («conditional_rule.sum-alexandrov» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1359 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic50 _ _ _ Shared00.fact787 («conditional_rule.sum-scott» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1360 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic50 _ _ _ Shared00.fact773 («conditional_rule.sum-b-space» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1361 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic50 _ _ _ Shared00.fact772 («conditional_rule.sum-c-space» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1362 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic50 _ _ _ Shared00.fact779 («conditional_rule.sum-core-compact» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1363 : CompactSpace (sp69) :=
  propLogic87 _ _ _ Shared02.fact1929 Shared03.fact1264 («conditional_rule.sum-compact» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1364 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic50 _ _ _ Shared00.fact771 («conditional_rule.sum-locally-compact» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1365 : ¬(PrespectralSpace (sp69)) :=
  propLogic50 _ _ _ Shared00.fact777 («conditional_rule.sum-compact-open-basis» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1366 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  propLogic53 _ _ _ Shared03.fact1894 («conditional_rule.sum-coherent» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1367 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic50 _ _ _ Shared00.fact785 («conditional_rule.sum-noetherian» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1368 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic50 _ _ _ Shared00.fact794 («conditional_rule.sum-zero-dimensional» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1369 : ¬(Finite (sp69)) :=
  propLogic50 _ _ _ Shared00.fact783 («conditional_rule.sum-finite» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1370 : Countable (sp69) :=
  propLogic87 _ _ _ Shared00.fact780 Shared03.fact1276 («conditional_rule.sum-countable» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1371 : ¬(FirstCountableTopology (sp69)) :=
  propLogic50 _ _ _ Shared00.fact769 («conditional_rule.sum-first-countable» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1372 : ¬(SecondCountableTopology (sp69)) :=
  propLogic50 _ _ _ Shared00.fact788 («conditional_rule.sum-second-countable» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1373 : BaireSpace (sp69) :=
  propLogic87 _ _ _ Shared02.fact1920 Shared03.fact1260 («conditional_rule.sum-baire» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1374 : T0Space (sp69) :=
  propLogic87 _ _ _ Shared02.fact1954 Shared03.fact1298 («conditional_rule.sum-t0» (X := (sp84)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1375 : TopologyByExample.TDSpace (sp65) :=
  propLogic87 _ _ _ Shared02.fact1948 Shared02.fact748 («conditional_rule.sum-t-d» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1376 : ¬(T1Space (sp65)) :=
  propLogic53 _ _ _ Shared03.fact1390 («conditional_rule.sum-t1» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1377 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic53 _ _ _ Shared03.fact1364 («conditional_rule.sum-kc-space» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1378 : ¬(T2Space (sp65)) :=
  propLogic53 _ _ _ Shared03.fact1392 («conditional_rule.sum-t2» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1379 : ¬(TopologyByExample.DSpace (sp65)) :=
  propLogic53 _ _ _ Shared03.fact1359 («conditional_rule.sum-d-space» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1380 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic53 _ _ _ Shared03.fact1385 («conditional_rule.sum-well-filtered» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1381 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic53 _ _ _ Shared03.fact1386 («conditional_rule.sum-sober» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1382 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic50 _ _ _ Shared00.fact770 («conditional_rule.sum-alexandrov» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1383 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic50 _ _ _ Shared00.fact787 («conditional_rule.sum-scott» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1384 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic50 _ _ _ Shared00.fact773 («conditional_rule.sum-b-space» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1385 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic50 _ _ _ Shared00.fact772 («conditional_rule.sum-c-space» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1386 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic50 _ _ _ Shared00.fact779 («conditional_rule.sum-core-compact» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1387 : CompactSpace (sp65) :=
  propLogic87 _ _ _ Shared02.fact1929 Shared02.fact731 («conditional_rule.sum-compact» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1388 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic50 _ _ _ Shared00.fact771 («conditional_rule.sum-locally-compact» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1389 : ¬(PrespectralSpace (sp65)) :=
  propLogic50 _ _ _ Shared00.fact777 («conditional_rule.sum-compact-open-basis» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1390 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic87 _ _ _ Shared02.fact1926 Shared03.fact1798 («conditional_rule.sum-coherent» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1391 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic50 _ _ _ Shared00.fact785 («conditional_rule.sum-noetherian» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1392 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic53 _ _ _ Shared03.fact1398 («conditional_rule.sum-zero-dimensional» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1393 : ¬(Finite (sp65)) :=
  propLogic53 _ _ _ Shared03.fact1363 («conditional_rule.sum-finite» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1394 : Countable (sp65) :=
  propLogic87 _ _ _ Shared00.fact780 Shared03.fact1550 («conditional_rule.sum-countable» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1395 : ¬(FirstCountableTopology (sp65)) :=
  propLogic50 _ _ _ Shared00.fact769 («conditional_rule.sum-first-countable» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1396 : ¬(SecondCountableTopology (sp65)) :=
  propLogic50 _ _ _ Shared00.fact788 («conditional_rule.sum-second-countable» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1397 : BaireSpace (sp65) :=
  propLogic87 _ _ _ Shared02.fact1920 Shared03.fact1342 («conditional_rule.sum-baire» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1398 : T0Space (sp65) :=
  propLogic87 _ _ _ Shared02.fact1954 Shared03.fact1384 («conditional_rule.sum-t0» (X := (sp84)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1399 : TopologyByExample.TDSpace (sp72) :=
  propLogic16 _ _ fact389 («conditional_rule.closed-extension-t-d» (X := (sp85)))
private theorem fact1400 : ¬(T1Space (sp72)) :=
  have _h2915 : Nonempty (sp85) := condition391
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp85)))
private theorem fact1401 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h2918 : Nonempty (sp85) := condition391
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp85)))
private theorem fact1402 : ¬(T2Space (sp72)) :=
  have _h2921 : Nonempty (sp85) := condition391
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp85)))
private theorem fact1403 : TopologyByExample.DSpace (sp72) :=
  propLogic16 _ _ fact395 («conditional_rule.closed-extension-d-space» (X := (sp85)))
private theorem fact1404 : ¬(TopologyByExample.WellFilteredSpace (sp72)) :=
  propLogic18 _ _ fact397 («conditional_rule.closed-extension-well-filtered» (X := (sp85)))
private theorem fact1405 : ¬(TopologyByExample.SoberSpace (sp72)) :=
  propLogic18 _ _ fact399 («conditional_rule.closed-extension-sober» (X := (sp85)))
private theorem fact1406 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic15 _ _ fact401 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp85)))
private theorem fact1407 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic46 _ _ _ fact403 («conditional_rule.closed-extension-scott» (X := (sp85)))
private theorem fact1408 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic18 _ _ fact405 («conditional_rule.closed-extension-b-space» (X := (sp85)))
private theorem fact1409 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic18 _ _ fact407 («conditional_rule.closed-extension-c-space» (X := (sp85)))
private theorem fact1410 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  propLogic18 _ _ fact409 («conditional_rule.closed-extension-core-compact» (X := (sp85)))
private theorem fact1411 : CompactSpace (sp72) :=
  propLogic16 _ _ fact436 («conditional_rule.closed-extension-compact» (X := (sp85)))
private theorem fact1412 : ¬(LocallyCompactSpace (sp72)) :=
  propLogic18 _ _ fact412 («conditional_rule.closed-extension-locally-compact» (X := (sp85)))
private theorem fact1413 : ¬(PrespectralSpace (sp72)) :=
  propLogic18 _ _ fact414 («conditional_rule.closed-extension-compact-open-basis» (X := (sp85)))
private theorem fact1414 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic16 _ _ fact416 («conditional_rule.closed-extension-coherent» (X := (sp85)))
private theorem fact1415 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic18 _ _ fact418 («conditional_rule.closed-extension-noetherian» (X := (sp85)))
private theorem fact1416 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h2950 : Nonempty (sp85) := condition391
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp85)))
private theorem fact1417 : ¬(Finite (sp72)) :=
  propLogic18 _ _ fact421 («conditional_rule.closed-extension-finite» (X := (sp85)))
private theorem fact1418 : Countable (sp72) :=
  propLogic16 _ _ fact423 («conditional_rule.closed-extension-countable» (X := (sp85)))
private theorem fact1419 : ¬(FirstCountableTopology (sp72)) :=
  propLogic18 _ _ fact425 («conditional_rule.closed-extension-first-countable» (X := (sp85)))
private theorem fact1420 : ¬(SecondCountableTopology (sp72)) :=
  propLogic18 _ _ fact427 («conditional_rule.closed-extension-second-countable» (X := (sp85)))
private theorem fact1421 : BaireSpace (sp72) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp85)))
private theorem fact1422 : T0Space (sp72) :=
  propLogic16 _ _ fact431 («conditional_rule.closed-extension-t0» (X := (sp85)))
private theorem fact1423 : ¬(TopologyByExample.TDSpace (sp70)) :=
  propLogic41 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1424 : ¬(T1Space (sp70)) :=
  propLogic41 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1425 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic41 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1426 : ¬(T2Space (sp70)) :=
  propLogic41 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1427 : TopologyByExample.DSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact207 Shared02.fact1942 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1428 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact797 Shared02.fact1959 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1429 : TopologyByExample.SoberSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact796 Shared00.fact789 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1430 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic41 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1431 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic44 _ _ _ Shared00.fact787 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1432 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic44 _ _ _ Shared00.fact773 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1433 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic44 _ _ _ Shared00.fact772 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1434 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic44 _ _ _ Shared00.fact779 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1435 : CompactSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact1609 Shared02.fact1929 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1436 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic44 _ _ _ Shared00.fact771 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1437 : ¬(PrespectralSpace (sp70)) :=
  propLogic44 _ _ _ Shared00.fact777 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1438 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact766 Shared02.fact1926 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1439 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic44 _ _ _ Shared00.fact785 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1440 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic41 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1441 : ¬(Finite (sp70)) :=
  propLogic41 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1442 : Countable (sp70) :=
  propLogic55 _ _ _ Shared03.fact215 Shared00.fact780 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1443 : ¬(FirstCountableTopology (sp70)) :=
  propLogic44 _ _ _ Shared00.fact769 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1444 : ¬(SecondCountableTopology (sp70)) :=
  propLogic44 _ _ _ Shared00.fact788 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1445 : BaireSpace (sp70) :=
  propLogic55 _ _ _ Shared02.fact714 Shared02.fact1920 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1446 : T0Space (sp70) :=
  propLogic55 _ _ _ Shared03.fact242 Shared02.fact1954 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact1447 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic44 _ _ _ Shared00.fact1341 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1448 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic51 _ _ _ fact1447 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1449 : ¬(T1Space (sp25)) :=
  propLogic41 _ _ _ fact543 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1450 : ¬(T1Space (sp8)) :=
  propLogic51 _ _ _ fact1449 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1451 : ¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_finite
private theorem fact1452 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic20 _ _ _ fact511 fact1451 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1453 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic41 _ _ _ fact1452 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1454 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic51 _ _ _ fact1453 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1455 : ¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic3 _ _ fact543 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1456 : ¬(T2Space (sp25)) :=
  propLogic41 _ _ _ fact1455 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1457 : ¬(T2Space (sp8)) :=
  propLogic51 _ _ _ fact1456 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1458 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic41 _ _ _ fact490 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1459 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic51 _ _ _ fact1458 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1460 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic7 _ _ _ fact538 fact490 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1461 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic41 _ _ _ fact1460 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1462 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic51 _ _ _ fact1461 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1463 : ¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic1 _ _ fact1460 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1464 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic41 _ _ _ fact1463 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1465 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic51 _ _ _ fact1464 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1466 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic44 _ _ _ Shared00.fact1316 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1467 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic51 _ _ _ fact1466 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1468 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic55 _ _ _ fact560 Shared02.fact1850 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1469 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic52 _ _ _ Shared03.fact1427 fact1468 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1470 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic44 _ _ _ Shared00.fact1319 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1471 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic51 _ _ _ fact1470 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1472 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic49 _ _ _ Shared03.fact1404 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1473 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic55 _ _ _ fact508 Shared01.fact1581 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1474 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic52 _ _ _ Shared03.fact1414 fact1473 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1475 : CompactSpace (sp25) :=
  propLogic55 _ _ _ fact512 Shared01.fact1542 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1476 : CompactSpace (sp8) :=
  propLogic52 _ _ _ Shared02.fact1161 fact1475 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1477 : LocallyCompactSpace (sp25) :=
  propLogic55 _ _ _ fact507 Shared00.fact1335 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1478 : LocallyCompactSpace (sp8) :=
  propLogic52 _ _ _ Shared03.fact1413 fact1477 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1479 : ¬(PrespectralSpace (sp25)) :=
  propLogic44 _ _ _ Shared00.fact1330 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1480 : ¬(PrespectralSpace (sp8)) :=
  propLogic51 _ _ _ fact1479 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1481 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic44 _ _ _ Shared02.fact1840 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1482 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic51 _ _ _ fact1481 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1483 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic44 _ _ _ Shared00.fact1336 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1484 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic51 _ _ _ fact1483 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1485 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic38 _ _ _ _ fact538 fact511 fact526 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-noetherian-implies-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1486 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic3 _ _ fact1485 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1487 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic41 _ _ _ fact1486 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1488 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic51 _ _ _ fact1487 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1489 : ¬(Finite (sp25)) :=
  propLogic41 _ _ _ fact1451 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1490 : ¬(Finite (sp8)) :=
  propLogic51 _ _ _ fact1489 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1491 : ¬(Countable (sp25)) :=
  propLogic41 _ _ _ fact526 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1492 : ¬(Countable (sp8)) :=
  propLogic51 _ _ _ fact1491 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1493 : FirstCountableTopology (sp25) :=
  propLogic55 _ _ _ fact529 Shared02.fact1846 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1494 : FirstCountableTopology (sp8) :=
  propLogic52 _ _ _ Shared03.fact1420 fact1493 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1495 : ¬(SecondCountableTopology (sp25)) :=
  propLogic41 _ _ _ fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1496 : ¬(SecondCountableTopology (sp8)) :=
  propLogic51 _ _ _ fact1495 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1497 : BaireSpace (sp25) :=
  propLogic55 _ _ _ fact678 Shared02.fact1837 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1498 : BaireSpace (sp8) :=
  propLogic52 _ _ _ Shared03.fact1407 fact1497 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1499 : T0Space (sp25) :=
  propLogic55 _ _ _ fact538 Shared02.fact1858 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1500 : T0Space (sp8) :=
  propLogic52 _ _ _ Shared03.fact1400 fact1499 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp25)))
private theorem fact1501 : TopologyByExample.CSpace (sp25) :=
  propLogic55 _ _ _ fact607 Shared00.fact1326 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1502 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic44 _ _ _ fact550 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1503 : ¬(T1Space (sp26)) :=
  propLogic41 _ _ _ Shared03.fact1165 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1504 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic41 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1505 : ¬(T2Space (sp26)) :=
  propLogic41 _ _ _ Shared03.fact1167 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1506 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic44 _ _ _ fact490 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1507 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic44 _ _ _ fact1506 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1508 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic44 _ _ _ fact1460 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1509 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic44 _ _ _ fact1508 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1510 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic44 _ _ _ fact1463 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1511 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic44 _ _ _ fact1510 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1512 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic44 _ _ _ fact558 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1513 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact822 fact561 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1514 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic44 _ _ _ fact563 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1515 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic44 _ _ _ fact565 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1516 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact273 fact567 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1517 : CompactSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact265 fact569 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1518 : LocallyCompactSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact272 fact571 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1519 : PrespectralSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact1149 fact573 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1520 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic41 _ _ _ Shared03.fact262 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1521 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic41 _ _ _ Shared03.fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1522 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic41 _ _ _ Shared03.fact1173 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1523 : ¬(Finite (sp26)) :=
  propLogic41 _ _ _ Shared03.fact285 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1524 : ¬(Countable (sp26)) :=
  propLogic44 _ _ _ fact582 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1525 : FirstCountableTopology (sp26) :=
  propLogic55 _ _ _ Shared03.fact1620 fact584 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1526 : ¬(SecondCountableTopology (sp26)) :=
  propLogic44 _ _ _ fact586 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1527 : BaireSpace (sp49) :=
  propLogic55 _ _ _ Shared03.fact1407 fact678 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1528 : BaireSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact1146 fact1527 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1529 : T0Space (sp26) :=
  propLogic55 _ _ _ Shared03.fact310 fact589 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp49)))
private theorem fact1530 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact1633 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1531 : ¬(T1Space (sp31)) :=
  propLogic41 _ _ _ fact543 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1532 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic41 _ _ _ fact1452 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1533 : ¬(T2Space (sp31)) :=
  propLogic41 _ _ _ fact1455 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1534 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic41 _ _ _ fact490 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1535 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic41 _ _ _ fact1460 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1536 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic41 _ _ _ fact1463 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1537 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic44 _ _ _ Shared03.fact1600 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1538 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic55 _ _ _ fact560 Shared03.fact1627 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1539 : TopologyByExample.BSpace (sp31) :=
  propLogic55 _ _ _ fact604 Shared03.fact1602 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1540 : TopologyByExample.CSpace (sp31) :=
  propLogic55 _ _ _ fact607 Shared03.fact1605 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1541 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic55 _ _ _ fact508 Shared03.fact1615 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1542 : CompactSpace (sp31) :=
  propLogic55 _ _ _ fact512 Shared03.fact1610 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1543 : LocallyCompactSpace (sp31) :=
  propLogic55 _ _ _ fact507 Shared03.fact1624 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1544 : PrespectralSpace (sp31) :=
  propLogic55 _ _ _ fact517 Shared03.fact1613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1545 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact1607 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1546 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic44 _ _ _ Shared03.fact1720 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1547 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic41 _ _ _ fact1486 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1548 : ¬(Finite (sp31)) :=
  propLogic41 _ _ _ fact1451 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1549 : ¬(Countable (sp31)) :=
  propLogic41 _ _ _ fact526 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1550 : FirstCountableTopology (sp31) :=
  propLogic55 _ _ _ fact529 Shared03.fact1621 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1551 : ¬(SecondCountableTopology (sp31)) :=
  propLogic41 _ _ _ fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1552 : BaireSpace (sp31) :=
  propLogic55 _ _ _ fact678 Shared01.fact1134 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1553 : T0Space (sp31) :=
  propLogic55 _ _ _ fact538 Shared03.fact1635 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1554 : TopologyByExample.TDSpace (sp62) :=
  propLogic55 _ _ _ Shared03.fact311 fact541 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1555 : ¬(T1Space (sp62)) :=
  propLogic44 _ _ _ fact543 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1556 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic44 _ _ _ fact1452 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1557 : ¬(T2Space (sp62)) :=
  propLogic44 _ _ _ fact1455 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1558 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic44 _ _ _ fact490 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1559 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic44 _ _ _ fact1460 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1560 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic44 _ _ _ fact1463 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1561 : AlexandrovDiscrete (sp62) :=
  propLogic55 _ _ _ Shared03.fact271 fact506 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1562 : TopologyByExample.ScottTopologySpace (sp62) :=
  propLogic55 _ _ _ Shared03.fact822 fact560 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1563 : TopologyByExample.BSpace (sp62) :=
  propLogic55 _ _ _ Shared03.fact819 fact604 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1564 : TopologyByExample.CSpace (sp62) :=
  propLogic55 _ _ _ Shared03.fact820 fact607 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1565 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic55 _ _ _ Shared03.fact273 fact508 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1566 : CompactSpace (sp62) :=
  propLogic55 _ _ _ Shared03.fact265 fact512 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1567 : LocallyCompactSpace (sp62) :=
  propLogic55 _ _ _ Shared03.fact272 fact507 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1568 : PrespectralSpace (sp62) :=
  propLogic55 _ _ _ Shared03.fact1149 fact517 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1569 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  propLogic41 _ _ _ Shared03.fact262 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1570 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic41 _ _ _ Shared03.fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1571 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic44 _ _ _ fact1486 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1572 : ¬(Finite (sp62)) :=
  propLogic44 _ _ _ fact1451 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1573 : ¬(Countable (sp62)) :=
  propLogic44 _ _ _ fact526 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1574 : FirstCountableTopology (sp62) :=
  propLogic55 _ _ _ Shared03.fact1620 fact529 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1575 : ¬(SecondCountableTopology (sp62)) :=
  propLogic44 _ _ _ fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1576 : BaireSpace (sp62) :=
  propLogic55 _ _ _ Shared03.fact1146 fact678 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1577 : T0Space (sp62) :=
  propLogic55 _ _ _ Shared03.fact310 fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1578 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic51 _ _ _ fact550 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1579 : ¬(T1Space (sp49)) :=
  propLogic44 _ _ _ fact543 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1580 : ¬(T1Space (sp20)) :=
  propLogic51 _ _ _ fact1579 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1581 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic44 _ _ _ fact1452 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1582 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic51 _ _ _ fact1581 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1583 : ¬(T2Space (sp49)) :=
  propLogic44 _ _ _ fact1455 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1584 : ¬(T2Space (sp20)) :=
  propLogic51 _ _ _ fact1583 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1585 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic51 _ _ _ fact1506 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1586 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic51 _ _ _ fact1508 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1587 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic51 _ _ _ fact1510 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1588 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic51 _ _ _ fact558 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1589 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic52 _ _ _ Shared03.fact1808 fact561 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1590 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic51 _ _ _ fact563 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1591 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic51 _ _ _ fact565 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1592 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic52 _ _ _ Shared03.fact1912 fact567 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1593 : CompactSpace (sp20) :=
  propLogic52 _ _ _ Shared03.fact1910 fact569 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1594 : LocallyCompactSpace (sp20) :=
  propLogic52 _ _ _ Shared03.fact1911 fact571 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1595 : ¬(PrespectralSpace (sp20)) :=
  propLogic49 _ _ _ Shared03.fact1908 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1596 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic52 _ _ _ Shared03.fact1796 fact576 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1597 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic49 _ _ _ Shared03.fact1918 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1598 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic44 _ _ _ fact1486 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1599 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic51 _ _ _ fact1598 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1600 : ¬(Finite (sp49)) :=
  propLogic44 _ _ _ fact1451 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1601 : ¬(Finite (sp20)) :=
  propLogic51 _ _ _ fact1600 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1602 : ¬(Countable (sp20)) :=
  propLogic51 _ _ _ fact582 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1603 : FirstCountableTopology (sp20) :=
  propLogic52 _ _ _ Shared03.fact1804 fact584 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1604 : ¬(SecondCountableTopology (sp20)) :=
  propLogic51 _ _ _ fact586 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1605 : BaireSpace (sp20) :=
  propLogic52 _ _ _ Shared03.fact1790 fact1527 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1606 : T0Space (sp20) :=
  propLogic52 _ _ _ Shared03.fact1816 fact589 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp49)))
private theorem fact1607 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic41 _ _ _ Shared03.fact1913 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1608 : ¬(T1Space (sp50)) :=
  propLogic44 _ _ _ fact543 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1609 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic44 _ _ _ fact1452 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1610 : ¬(T2Space (sp50)) :=
  propLogic44 _ _ _ fact1455 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1611 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic44 _ _ _ fact490 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1612 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic44 _ _ _ fact1460 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1613 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic44 _ _ _ fact1463 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1614 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic41 _ _ _ Shared03.fact1907 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1615 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic55 _ _ _ Shared03.fact1808 fact560 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1616 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic41 _ _ _ Shared03.fact1909 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1617 : TopologyByExample.CSpace (sp50) :=
  propLogic55 _ _ _ Shared03.fact1786 fact607 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1618 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic55 _ _ _ Shared03.fact1912 fact508 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1619 : CompactSpace (sp50) :=
  propLogic55 _ _ _ Shared03.fact1910 fact512 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1620 : LocallyCompactSpace (sp50) :=
  propLogic55 _ _ _ Shared03.fact1911 fact507 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1621 : ¬(PrespectralSpace (sp50)) :=
  propLogic41 _ _ _ Shared03.fact1908 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1622 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic55 _ _ _ Shared03.fact1796 fact575 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1623 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic41 _ _ _ Shared03.fact1918 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1624 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic44 _ _ _ fact1486 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1625 : ¬(Finite (sp50)) :=
  propLogic44 _ _ _ fact1451 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1626 : ¬(Countable (sp50)) :=
  propLogic44 _ _ _ fact526 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1627 : FirstCountableTopology (sp50) :=
  propLogic55 _ _ _ Shared03.fact1804 fact529 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1628 : ¬(SecondCountableTopology (sp50)) :=
  propLogic44 _ _ _ fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1629 : BaireSpace (sp50) :=
  propLogic55 _ _ _ Shared03.fact1790 fact678 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1630 : T0Space (sp50) :=
  propLogic55 _ _ _ Shared03.fact1816 fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1631 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1632 : ¬(T1Space (sp55)) :=
  propLogic44 _ _ _ fact543 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1633 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic44 _ _ _ fact1452 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1634 : ¬(T2Space (sp55)) :=
  propLogic44 _ _ _ fact1455 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1635 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic44 _ _ _ fact490 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1636 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic44 _ _ _ fact1460 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1637 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic44 _ _ _ fact1463 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1638 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic41 _ _ _ Shared03.fact897 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1639 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic55 _ _ _ Shared03.fact919 fact560 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1640 : TopologyByExample.BSpace (sp55) :=
  propLogic55 _ _ _ Shared03.fact898 fact604 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1641 : TopologyByExample.CSpace (sp55) :=
  propLogic55 _ _ _ Shared03.fact899 fact607 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1642 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic55 _ _ _ Shared03.fact909 fact508 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1643 : CompactSpace (sp55) :=
  propLogic55 _ _ _ Shared03.fact905 fact512 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1644 : LocallyCompactSpace (sp55) :=
  propLogic55 _ _ _ Shared03.fact908 fact507 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1645 : PrespectralSpace (sp55) :=
  propLogic55 _ _ _ Shared03.fact906 fact517 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1646 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic55 _ _ _ Shared03.fact904 fact575 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1647 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact917 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1648 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic44 _ _ _ fact1486 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1649 : ¬(Finite (sp55)) :=
  propLogic44 _ _ _ fact1451 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1650 : ¬(Countable (sp55)) :=
  propLogic44 _ _ _ fact526 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1651 : FirstCountableTopology (sp55) :=
  propLogic55 _ _ _ Shared03.fact911 fact529 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1652 : ¬(SecondCountableTopology (sp55)) :=
  propLogic44 _ _ _ fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1653 : BaireSpace (sp55) :=
  propLogic55 _ _ _ Shared03.fact903 fact678 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1654 : T0Space (sp55) :=
  propLogic55 _ _ _ Shared03.fact894 fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1655 : TopologyByExample.TDSpace (sp45) :=
  propLogic16 _ _ fact542 («conditional_rule.closed-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1656 : Nonempty (sp73) := by
  have h3430 : Nonempty (CofiniteTopology ℕ) := condition491
  let : Nonempty (CofiniteTopology ℕ) := h3430
  have h3431 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition492
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h3431
  have h3429 : Nonempty (sp73) := inferInstance
  exact h3429
private theorem fact1657 : ¬(T1Space (sp45)) :=
  have _h3432 : Nonempty (sp73) := condition1656
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp73)))
private theorem fact1658 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h3435 : Nonempty (sp73) := condition1656
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp73)))
private theorem fact1659 : ¬(T2Space (sp45)) :=
  have _h3438 : Nonempty (sp73) := condition1656
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp73)))
private theorem fact1660 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic18 _ _ fact493 («conditional_rule.closed-extension-d-space» (X := (sp73)))
private theorem fact1661 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic18 _ _ fact495 («conditional_rule.closed-extension-well-filtered» (X := (sp73)))
private theorem fact1662 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic18 _ _ fact497 («conditional_rule.closed-extension-sober» (X := (sp73)))
private theorem fact1663 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic15 _ _ fact547 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp73)))
private theorem fact1664 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic46 _ _ _ fact500 («conditional_rule.closed-extension-scott» (X := (sp73)))
private theorem fact1665 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic18 _ _ fact502 («conditional_rule.closed-extension-b-space» (X := (sp73)))
private theorem fact1666 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic18 _ _ fact504 («conditional_rule.closed-extension-c-space» (X := (sp73)))
private theorem fact1667 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic16 _ _ fact509 («conditional_rule.closed-extension-core-compact» (X := (sp73)))
private theorem fact1668 : CompactSpace (sp45) :=
  propLogic16 _ _ fact513 («conditional_rule.closed-extension-compact» (X := (sp73)))
private theorem fact1669 : LocallyCompactSpace (sp45) :=
  propLogic16 _ _ fact515 («conditional_rule.closed-extension-locally-compact» (X := (sp73)))
private theorem fact1670 : PrespectralSpace (sp45) :=
  propLogic16 _ _ fact518 («conditional_rule.closed-extension-compact-open-basis» (X := (sp73)))
private theorem fact1671 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic16 _ _ fact521 («conditional_rule.closed-extension-coherent» (X := (sp73)))
private theorem fact1672 : TopologicalSpace.NoetherianSpace (sp45) :=
  propLogic16 _ _ fact520 («conditional_rule.closed-extension-noetherian» (X := (sp73)))
private theorem fact1673 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h3467 : Nonempty (sp73) := condition1656
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact1674 : ¬(Finite (sp45)) :=
  propLogic18 _ _ fact549 («conditional_rule.closed-extension-finite» (X := (sp73)))
private theorem fact1675 : ¬(Countable (sp45)) :=
  propLogic18 _ _ fact527 («conditional_rule.closed-extension-countable» (X := (sp73)))
private theorem fact1676 : FirstCountableTopology (sp45) :=
  propLogic16 _ _ fact530 («conditional_rule.closed-extension-first-countable» (X := (sp73)))
private theorem fact1677 : ¬(SecondCountableTopology (sp45)) :=
  propLogic18 _ _ fact534 («conditional_rule.closed-extension-second-countable» (X := (sp73)))
private theorem fact1678 : BaireSpace (sp45) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp73)))
private theorem fact1679 : T0Space (sp45) :=
  propLogic16 _ _ fact539 («conditional_rule.closed-extension-t0» (X := (sp73)))
private theorem fact1680 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic50 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1681 : ¬(T1Space (sp58)) :=
  propLogic50 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1682 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic50 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1683 : ¬(T2Space (sp58)) :=
  propLogic50 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1684 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic53 _ _ _ fact490 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1685 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic53 _ _ _ fact1460 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1686 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic53 _ _ _ fact1463 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1687 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic50 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1688 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact1626 fact560 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1689 : TopologyByExample.BSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact195 fact604 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1690 : TopologyByExample.CSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact196 fact607 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1691 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact198 fact508 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1692 : CompactSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact1609 fact512 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1693 : LocallyCompactSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact197 fact507 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1694 : PrespectralSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact1612 fact517 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1695 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact766 fact575 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1696 : TopologicalSpace.NoetherianSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact765 fact511 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1697 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic50 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1698 : ¬(Finite (sp58)) :=
  propLogic50 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1699 : ¬(Countable (sp58)) :=
  propLogic53 _ _ _ fact526 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1700 : FirstCountableTopology (sp58) :=
  propLogic87 _ _ _ Shared03.fact217 fact529 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1701 : ¬(SecondCountableTopology (sp58)) :=
  propLogic53 _ _ _ fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1702 : BaireSpace (sp58) :=
  propLogic87 _ _ _ Shared02.fact714 fact678 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1703 : T0Space (sp58) :=
  propLogic87 _ _ _ Shared03.fact242 fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1704 : ¬(T1Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic53 _ _ _ Shared02.fact1413 («conditional_rule.sum-t1» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1705 : ¬(T1Space (sp43)) :=
  propLogic50 _ _ _ fact1704 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1706 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic53 _ _ _ Shared02.fact1552 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1707 : ¬(T2Space (sp43)) :=
  propLogic53 _ _ _ Shared01.fact917 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1708 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic53 _ _ _ Shared03.fact161 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1709 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic53 _ _ _ Shared03.fact162 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1710 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic53 _ _ _ Shared03.fact103 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1711 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic53 _ _ _ Shared03.fact155 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1712 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic53 _ _ _ Shared03.fact109 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1713 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic53 _ _ _ Shared03.fact108 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1714 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic162 _ _ _ Shared02.fact523 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1715 : ¬(CompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic50 _ _ _ fact1714 («conditional_rule.sum-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1716 : ¬(CompactSpace (sp43)) :=
  propLogic50 _ _ _ fact1715 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1717 : TopologyByExample.SoberSpace (OnePoint ℕ) :=
  propLogic80 _ _ _ _ _ _ _ _ _ _ Shared03.fact641 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1718 : LocallyCompactSpace (OnePoint ℕ) :=
  propLogic47 _ _ _ fact1717 Shared03.fact647 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1719 : LocallyCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic106 _ _ _ fact1718 Shared03.fact645 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1720 : LocallyCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic87 _ _ _ fact1719 Shared03.fact1266 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1721 : LocallyCompactSpace (sp43) :=
  propLogic87 _ _ _ fact1720 Shared03.fact129 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1722 : ¬(PrespectralSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic53 _ _ _ Shared03.fact1279 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1723 : ¬(PrespectralSpace (sp43)) :=
  propLogic50 _ _ _ fact1722 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1724 : TopologyByExample.CoherentSpace (OnePoint ℕ) :=
  propLogic77 _ _ _ _ _ _ _ _ _ _ Shared03.fact641 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1725 : TopologyByExample.CoherentSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic106 _ _ _ fact1724 Shared02.fact521 («conditional_rule.sum-coherent» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1726 : TopologyByExample.CoherentSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic87 _ _ _ fact1725 Shared02.fact1403 («conditional_rule.sum-coherent» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1727 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic87 _ _ _ fact1726 Shared03.fact705 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1728 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic162 _ _ _ Shared02.fact535 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1729 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic50 _ _ _ fact1728 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1730 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic50 _ _ _ fact1729 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1731 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic53 _ _ _ Shared01.fact923 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1732 : ¬(Finite (sp43)) :=
  propLogic53 _ _ _ Shared03.fact145 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1733 : ¬(FirstCountableTopology (sp43)) :=
  propLogic53 _ _ _ Shared03.fact102 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1734 : ¬(SecondCountableTopology (sp43)) :=
  propLogic53 _ _ _ Shared03.fact158 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1735 : ¬(BaireSpace (sp43)) :=
  propLogic53 _ _ _ Shared03.fact702 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1736 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic50 _ _ _ Shared03.fact1831 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1737 : ¬(T1Space (sp64)) :=
  propLogic50 _ _ _ fact1704 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1738 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic53 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1739 : ¬(T2Space (sp64)) :=
  propLogic53 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1740 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic50 _ _ _ Shared03.fact1828 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1741 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic53 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1742 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic53 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1743 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic53 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1744 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic53 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1745 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic53 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1746 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic53 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1747 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic87 _ _ _ Shared03.fact1822 Shared03.fact194 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1748 : ¬(CompactSpace (sp64)) :=
  propLogic50 _ _ _ fact1715 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1749 : LocallyCompactSpace (sp64) :=
  propLogic87 _ _ _ fact1720 Shared03.fact193 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1750 : ¬(PrespectralSpace (sp64)) :=
  propLogic50 _ _ _ fact1722 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1751 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic87 _ _ _ fact1726 Shared02.fact422 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1752 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic50 _ _ _ fact1729 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1753 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic53 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1754 : ¬(Finite (sp64)) :=
  propLogic53 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1755 : Countable (sp64) :=
  propLogic87 _ _ _ Shared03.fact1825 Shared03.fact1018 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1756 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3638 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder)))
    have h3637 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := propLogic143 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) Shared03.fact648 Shared03.fact639 h3638
    exact h3637
private theorem fact1757 : ∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ Shared02.fact530 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1758 : FirstCountableTopology (OnePoint ℕ) := by
  first
  | infer_instance
  |
    have h3641 : (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) → (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint ℕ)) := by
      clear * -
      let X : Type _ := OnePoint ℕ
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
    have h3636 : FirstCountableTopology (OnePoint ℕ) := propLogic47 (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint ℕ)) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) fact1756 fact1757 h3641
    exact h3636
private theorem fact1759 : FirstCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic106 _ _ _ fact1758 Shared02.fact534 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1760 : FirstCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic87 _ _ _ fact1759 Shared03.fact1285 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1761 : FirstCountableTopology (sp64) :=
  propLogic87 _ _ _ fact1760 Shared03.fact214 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1762 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic144 _ _ _ _ _ _ _ _ Shared03.fact639 Shared03.fact648 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact1763 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic6 _ _ fact1762 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact1764 : SecondCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic106 _ _ _ fact1763 Shared02.fact533 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1765 : SecondCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic87 _ _ _ fact1764 Shared03.fact1284 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1766 : SecondCountableTopology (sp64) :=
  propLogic87 _ _ _ fact1765 Shared03.fact213 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1767 : ¬(BaireSpace (sp64)) :=
  propLogic53 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1768 : T0Space (sp64) :=
  propLogic87 _ _ _ Shared03.fact1834 Shared03.fact241 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1769 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact1293 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1770 : ¬(T1Space (sp48)) :=
  propLogic41 _ _ _ Shared03.fact1301 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1771 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic41 _ _ _ Shared01.fact168 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1772 : ¬(T2Space (sp48)) :=
  propLogic41 _ _ _ Shared01.fact180 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1773 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact1282 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1774 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic41 _ _ _ Shared01.fact181 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1775 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic41 _ _ _ Shared01.fact175 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1776 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic41 _ _ _ Shared01.fact144 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1777 : T1Space (OnePoint ℕ) :=
  propLogic2 _ _ Shared02.fact531 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact1778 : TopologyByExample.TDSpace (OnePoint ℕ) :=
  propLogic9 _ _ fact1777 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℕ)))
private theorem fact1779 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic15 _ _ Shared02.fact523 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1780 : ¬(AlexandrovDiscrete (OnePoint ℕ)) :=
  propLogic32 _ _ _ fact1777 fact1779 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact1781 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ)) :=
  propLogic20 _ _ _ fact1778 fact1780 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1782 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic163 _ _ _ fact1781 («conditional_rule.sum-scott» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1783 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic44 _ _ _ fact1782 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1784 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic41 _ _ _ Shared01.fact145 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1785 : ¬(TopologyByExample.CSpace (OnePoint ℕ)) :=
  propLogic20 _ _ _ fact1778 fact1780 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1786 : ¬(TopologyByExample.CSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic163 _ _ _ fact1785 («conditional_rule.sum-c-space» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1787 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic44 _ _ _ fact1786 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1788 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact1268 Shared03.fact653 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1789 : ¬(CompactSpace (sp48)) :=
  propLogic44 _ _ _ fact1714 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1790 : LocallyCompactSpace (sp48) :=
  propLogic55 _ _ _ Shared01.fact169 fact1719 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1791 : ¬(PrespectralSpace (sp48)) :=
  propLogic41 _ _ _ Shared01.fact151 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1792 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic55 _ _ _ Shared01.fact148 fact1725 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1793 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic41 _ _ _ Shared01.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1794 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic41 _ _ _ Shared01.fact182 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1795 : ¬(Finite (sp48)) :=
  propLogic41 _ _ _ Shared01.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1796 : Countable (sp48) :=
  propLogic55 _ _ _ Shared03.fact1274 Shared03.fact654 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1797 : FirstCountableTopology (sp48) :=
  propLogic55 _ _ _ Shared03.fact1286 fact1759 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1798 : SecondCountableTopology (sp48) :=
  propLogic55 _ _ _ Shared03.fact1289 fact1764 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1799 : BaireSpace (OnePoint ℕ) :=
  propLogic76 _ _ Shared02.fact516 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1800 : BaireSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic106 _ _ _ fact1799 Shared02.fact516 («conditional_rule.sum-baire» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1801 : BaireSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact1258 fact1800 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1802 : T0Space (sp48) :=
  propLogic55 _ _ _ Shared03.fact1296 Shared03.fact655 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1803 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic41 _ _ _ Shared03.fact1293 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1804 : ¬(T1Space (sp53)) :=
  propLogic41 _ _ _ Shared03.fact1301 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1805 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact168 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1806 : ¬(T2Space (sp53)) :=
  propLogic41 _ _ _ Shared01.fact180 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1807 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic41 _ _ _ Shared03.fact1282 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1808 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact181 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1809 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact175 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1810 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic41 _ _ _ Shared01.fact144 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1811 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic44 _ _ _ fact1781 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1812 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact145 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1813 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic44 _ _ _ fact1785 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1814 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic55 _ _ _ Shared03.fact1268 Shared03.fact647 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1815 : CompactSpace (OnePoint ℕ) :=
  propLogic5 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact1816 : CompactSpace (sp53) :=
  propLogic55 _ _ _ Shared03.fact1263 fact1815 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1817 : LocallyCompactSpace (sp53) :=
  propLogic55 _ _ _ Shared01.fact169 fact1718 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1818 : ¬(PrespectralSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact151 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1819 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic55 _ _ _ Shared01.fact148 fact1724 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1820 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1821 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic41 _ _ _ Shared01.fact182 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1822 : ¬(Finite (sp53)) :=
  propLogic41 _ _ _ Shared01.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1823 : Countable (sp53) :=
  propLogic55 _ _ _ Shared03.fact1274 Shared03.fact649 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1824 : FirstCountableTopology (sp53) :=
  propLogic55 _ _ _ Shared03.fact1286 fact1758 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1825 : SecondCountableTopology (sp53) :=
  propLogic55 _ _ _ Shared03.fact1289 fact1763 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1826 : BaireSpace (sp53) :=
  propLogic55 _ _ _ Shared03.fact1258 fact1799 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1827 : T0Space (sp53) :=
  propLogic55 _ _ _ Shared03.fact1296 Shared03.fact652 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1828 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic53 _ _ _ Shared02.fact55 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1829 : ¬(T1Space (sp54)) :=
  propLogic50 _ _ _ fact543 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1830 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic50 _ _ _ fact1452 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1831 : ¬(T2Space (sp54)) :=
  propLogic50 _ _ _ fact1455 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1832 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic50 _ _ _ fact490 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1833 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic50 _ _ _ fact1460 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1834 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic50 _ _ _ fact1463 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1835 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic53 _ _ _ Shared02.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1836 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic87 _ _ _ fact560 Shared03.fact1329 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1837 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic53 _ _ _ Shared02.fact9 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1838 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic53 _ _ _ Shared02.fact8 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1839 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic53 _ _ _ Shared02.fact0 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1840 : ¬(CompactSpace (sp54)) :=
  propLogic53 _ _ _ Shared03.fact1316 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1841 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic53 _ _ _ Shared02.fact1 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1842 : ¬(PrespectralSpace (sp54)) :=
  propLogic53 _ _ _ Shared02.fact22 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1843 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic87 _ _ _ fact575 Shared03.fact1311 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1844 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic53 _ _ _ Shared02.fact50 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1845 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic50 _ _ _ fact1486 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1846 : ¬(Finite (sp54)) :=
  propLogic50 _ _ _ fact1451 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1847 : ¬(Countable (sp54)) :=
  propLogic50 _ _ _ fact526 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1848 : FirstCountableTopology (sp54) :=
  propLogic87 _ _ _ fact529 Shared02.fact47 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1849 : ¬(SecondCountableTopology (sp54)) :=
  propLogic50 _ _ _ fact533 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1850 : ¬(BaireSpace (sp54)) :=
  propLogic53 _ _ _ Shared03.fact1663 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1851 : T0Space (sp54) :=
  propLogic87 _ _ _ fact538 Shared03.fact1322 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1852 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic53 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1853 : ¬(T2Space (sp18)) :=
  propLogic53 _ _ _ Shared03.fact1167 («conditional_rule.sum-t2» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1854 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic50 _ _ _ fact1708 («conditional_rule.sum-well-filtered» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1855 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic50 _ _ _ fact1709 («conditional_rule.sum-sober» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1856 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic50 _ _ _ fact1710 («conditional_rule.sum-alexandrov» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1857 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic50 _ _ _ fact1711 («conditional_rule.sum-scott» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1858 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic50 _ _ _ fact1712 («conditional_rule.sum-b-space» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1859 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic50 _ _ _ fact1713 («conditional_rule.sum-c-space» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1860 : ¬(CompactSpace (sp18)) :=
  propLogic50 _ _ _ fact1716 («conditional_rule.sum-compact» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1861 : LocallyCompactSpace (sp18) :=
  propLogic87 _ _ _ fact1721 Shared03.fact272 («conditional_rule.sum-locally-compact» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1862 : ¬(PrespectralSpace (sp18)) :=
  propLogic50 _ _ _ fact1723 («conditional_rule.sum-compact-open-basis» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1863 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic53 _ _ _ Shared03.fact262 («conditional_rule.sum-coherent» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1864 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic53 _ _ _ Shared03.fact297 («conditional_rule.sum-noetherian» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1865 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic53 _ _ _ Shared03.fact1173 («conditional_rule.sum-zero-dimensional» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1866 : ¬(Finite (sp18)) :=
  propLogic53 _ _ _ Shared03.fact285 («conditional_rule.sum-finite» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1867 : ¬(FirstCountableTopology (sp18)) :=
  propLogic50 _ _ _ fact1733 («conditional_rule.sum-first-countable» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1868 : ¬(SecondCountableTopology (sp18)) :=
  propLogic50 _ _ _ fact1734 («conditional_rule.sum-second-countable» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1869 : ¬(BaireSpace (sp18)) :=
  propLogic50 _ _ _ fact1735 («conditional_rule.sum-baire» (X := (sp43)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1870 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact429 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1871 : ¬(T1Space (sp0)) :=
  propLogic41 _ _ _ Shared00.fact436 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1872 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact407 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1873 : ¬(T2Space (sp0)) :=
  propLogic41 _ _ _ Shared00.fact437 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1874 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact397 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1875 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact441 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1876 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact427 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1877 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic41 _ _ _ Shared00.fact352 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1878 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact419 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1879 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact357 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1880 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact362 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1881 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic55 _ _ _ Shared00.fact387 fact1788 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1882 : ¬(CompactSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact376 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1883 : LocallyCompactSpace (sp0) :=
  propLogic55 _ _ _ Shared00.fact411 fact1790 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1884 : ¬(PrespectralSpace (sp0)) :=
  propLogic44 _ _ _ fact1791 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1885 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic55 _ _ _ Shared00.fact370 fact1792 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1886 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact415 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1887 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic41 _ _ _ Shared00.fact442 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1888 : ¬(Finite (sp0)) :=
  propLogic41 _ _ _ Shared00.fact400 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1889 : Countable (sp0) :=
  propLogic55 _ _ _ Shared00.fact393 fact1796 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1890 : ¬(FirstCountableTopology (sp0)) :=
  propLogic41 _ _ _ Shared00.fact404 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1891 : ¬(SecondCountableTopology (sp0)) :=
  propLogic41 _ _ _ Shared00.fact423 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1892 : BaireSpace (sp0) :=
  propLogic55 _ _ _ Shared00.fact358 fact1801 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1893 : T0Space (sp0) :=
  propLogic55 _ _ _ Shared00.fact435 fact1802 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp48)))
private theorem fact1894 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic41 _ _ _ Shared02.fact178 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1895 : ¬(T1Space (sp2)) :=
  propLogic41 _ _ _ Shared02.fact185 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1896 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic41 _ _ _ Shared02.fact157 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1897 : ¬(T2Space (sp2)) :=
  propLogic41 _ _ _ Shared02.fact186 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1898 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic41 _ _ _ Shared02.fact147 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1899 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic41 _ _ _ Shared02.fact188 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1900 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic41 _ _ _ Shared02.fact174 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1901 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic41 _ _ _ Shared02.fact101 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1902 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic41 _ _ _ Shared02.fact166 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1903 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic41 _ _ _ Shared02.fact106 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1904 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic41 _ _ _ Shared02.fact110 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1905 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact136 fact1814 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1906 : CompactSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact123 fact1816 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1907 : LocallyCompactSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact160 fact1817 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1908 : ¬(PrespectralSpace (sp2)) :=
  propLogic44 _ _ _ fact1818 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1909 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact117 fact1819 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1910 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic41 _ _ _ Shared02.fact163 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1911 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic41 _ _ _ Shared02.fact189 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1912 : ¬(Finite (sp2)) :=
  propLogic41 _ _ _ Shared02.fact151 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1913 : Countable (sp2) :=
  propLogic55 _ _ _ Shared02.fact144 fact1823 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1914 : ¬(FirstCountableTopology (sp2)) :=
  propLogic41 _ _ _ Shared02.fact154 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1915 : ¬(SecondCountableTopology (sp2)) :=
  propLogic41 _ _ _ Shared02.fact170 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1916 : BaireSpace (sp2) :=
  propLogic55 _ _ _ Shared02.fact107 fact1826 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1917 : T0Space (sp2) :=
  propLogic55 _ _ _ Shared02.fact184 fact1827 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp53)))
private theorem fact1918 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic50 _ _ _ fact1828 («conditional_rule.sum-t-d» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1919 : ¬(T1Space (sp28)) :=
  propLogic53 _ _ _ Shared03.fact1165 («conditional_rule.sum-t1» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1920 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic53 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1921 : ¬(T2Space (sp28)) :=
  propLogic53 _ _ _ Shared03.fact1167 («conditional_rule.sum-t2» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1922 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic50 _ _ _ fact1832 («conditional_rule.sum-d-space» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1923 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic50 _ _ _ fact1833 («conditional_rule.sum-well-filtered» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1924 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic50 _ _ _ fact1834 («conditional_rule.sum-sober» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1925 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic50 _ _ _ fact1835 («conditional_rule.sum-alexandrov» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1926 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic87 _ _ _ fact1836 Shared03.fact822 («conditional_rule.sum-scott» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1927 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic50 _ _ _ fact1837 («conditional_rule.sum-b-space» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1928 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic50 _ _ _ fact1838 («conditional_rule.sum-c-space» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1929 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic50 _ _ _ fact1839 («conditional_rule.sum-core-compact» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1930 : ¬(CompactSpace (sp28)) :=
  propLogic50 _ _ _ fact1840 («conditional_rule.sum-compact» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1931 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic50 _ _ _ fact1841 («conditional_rule.sum-locally-compact» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1932 : ¬(PrespectralSpace (sp28)) :=
  propLogic50 _ _ _ fact1842 («conditional_rule.sum-compact-open-basis» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1933 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic53 _ _ _ Shared03.fact262 («conditional_rule.sum-coherent» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1934 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic53 _ _ _ Shared03.fact297 («conditional_rule.sum-noetherian» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1935 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic53 _ _ _ Shared03.fact1173 («conditional_rule.sum-zero-dimensional» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1936 : ¬(Finite (sp28)) :=
  propLogic53 _ _ _ Shared03.fact285 («conditional_rule.sum-finite» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1937 : ¬(Countable (sp28)) :=
  propLogic50 _ _ _ fact1847 («conditional_rule.sum-countable» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1938 : FirstCountableTopology (sp28) :=
  propLogic87 _ _ _ fact1848 Shared03.fact1620 («conditional_rule.sum-first-countable» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1939 : ¬(SecondCountableTopology (sp28)) :=
  propLogic50 _ _ _ fact1849 («conditional_rule.sum-second-countable» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1940 : ¬(BaireSpace (sp28)) :=
  propLogic50 _ _ _ fact1850 («conditional_rule.sum-baire» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1941 : T0Space (sp28) :=
  propLogic87 _ _ _ fact1851 Shared03.fact310 («conditional_rule.sum-t0» (X := (sp54)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1942 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic53 _ _ _ Shared02.fact57 («conditional_rule.sum-t-d» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1943 : ¬(T1Space (sp1)) :=
  propLogic53 _ _ _ Shared02.fact58 («conditional_rule.sum-t1» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1944 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic53 _ _ _ Shared02.fact60 («conditional_rule.sum-kc-space» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1945 : ¬(T2Space (sp1)) :=
  propLogic53 _ _ _ Shared02.fact69 («conditional_rule.sum-t2» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1946 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic50 _ _ _ fact1459 («conditional_rule.sum-d-space» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1947 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic50 _ _ _ fact1462 («conditional_rule.sum-well-filtered» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1948 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic50 _ _ _ fact1465 («conditional_rule.sum-sober» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1949 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic53 _ _ _ Shared02.fact4 («conditional_rule.sum-alexandrov» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1950 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic87 _ _ _ fact1469 Shared02.fact64 («conditional_rule.sum-scott» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1951 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic53 _ _ _ Shared02.fact11 («conditional_rule.sum-b-space» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1952 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic53 _ _ _ Shared02.fact14 («conditional_rule.sum-c-space» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1953 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared02.fact28 («conditional_rule.sum-core-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1954 : CompactSpace (sp1) :=
  propLogic87 _ _ _ fact1476 Shared02.fact21 («conditional_rule.sum-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1955 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic53 _ _ _ Shared02.fact62 («conditional_rule.sum-locally-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1956 : ¬(PrespectralSpace (sp1)) :=
  propLogic53 _ _ _ Shared02.fact24 («conditional_rule.sum-compact-open-basis» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1957 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic50 _ _ _ fact1482 («conditional_rule.sum-coherent» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1958 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic53 _ _ _ Shared02.fact52 («conditional_rule.sum-noetherian» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1959 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic53 _ _ _ Shared02.fact72 («conditional_rule.sum-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1960 : ¬(Finite (sp1)) :=
  propLogic53 _ _ _ Shared02.fact42 («conditional_rule.sum-finite» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1961 : ¬(Countable (sp1)) :=
  propLogic53 _ _ _ Shared02.fact31 («conditional_rule.sum-countable» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1962 : FirstCountableTopology (sp1) :=
  propLogic87 _ _ _ fact1494 Shared02.fact49 («conditional_rule.sum-first-countable» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1963 : ¬(SecondCountableTopology (sp1)) :=
  propLogic50 _ _ _ fact1496 («conditional_rule.sum-second-countable» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1964 : BaireSpace (sp1) :=
  propLogic87 _ _ _ fact1498 Shared02.fact12 («conditional_rule.sum-baire» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1965 : T0Space (sp1) :=
  propLogic87 _ _ _ fact1500 Shared02.fact68 («conditional_rule.sum-t0» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1966 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic53 _ _ _ Shared02.fact57 («conditional_rule.sum-t-d» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1967 : ¬(T1Space (sp3)) :=
  propLogic53 _ _ _ Shared02.fact58 («conditional_rule.sum-t1» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1968 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic53 _ _ _ Shared02.fact60 («conditional_rule.sum-kc-space» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1969 : ¬(T2Space (sp3)) :=
  propLogic53 _ _ _ Shared02.fact69 («conditional_rule.sum-t2» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1970 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic50 _ _ _ fact1585 («conditional_rule.sum-d-space» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1971 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic50 _ _ _ fact1586 («conditional_rule.sum-well-filtered» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1972 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic50 _ _ _ fact1587 («conditional_rule.sum-sober» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1973 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic53 _ _ _ Shared02.fact4 («conditional_rule.sum-alexandrov» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1974 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic87 _ _ _ fact1589 Shared02.fact64 («conditional_rule.sum-scott» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1975 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic53 _ _ _ Shared02.fact11 («conditional_rule.sum-b-space» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1976 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic53 _ _ _ Shared02.fact14 («conditional_rule.sum-c-space» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1977 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic53 _ _ _ Shared02.fact28 («conditional_rule.sum-core-compact» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1978 : CompactSpace (sp3) :=
  propLogic87 _ _ _ fact1593 Shared02.fact21 («conditional_rule.sum-compact» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1979 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic53 _ _ _ Shared02.fact62 («conditional_rule.sum-locally-compact» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1980 : ¬(PrespectralSpace (sp3)) :=
  propLogic53 _ _ _ Shared02.fact24 («conditional_rule.sum-compact-open-basis» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1981 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic87 _ _ _ fact1596 Shared02.fact19 («conditional_rule.sum-coherent» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1982 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic53 _ _ _ Shared02.fact52 («conditional_rule.sum-noetherian» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1983 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic53 _ _ _ Shared02.fact72 («conditional_rule.sum-zero-dimensional» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1984 : ¬(Finite (sp3)) :=
  propLogic53 _ _ _ Shared02.fact42 («conditional_rule.sum-finite» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1985 : ¬(Countable (sp3)) :=
  propLogic53 _ _ _ Shared02.fact31 («conditional_rule.sum-countable» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1986 : FirstCountableTopology (sp3) :=
  propLogic87 _ _ _ fact1603 Shared02.fact49 («conditional_rule.sum-first-countable» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1987 : ¬(SecondCountableTopology (sp3)) :=
  propLogic50 _ _ _ fact1604 («conditional_rule.sum-second-countable» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1988 : BaireSpace (sp3) :=
  propLogic87 _ _ _ fact1605 Shared02.fact12 («conditional_rule.sum-baire» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1989 : T0Space (sp3) :=
  propLogic87 _ _ _ fact1606 Shared02.fact68 («conditional_rule.sum-t0» (X := (sp20)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
-- 10001000000010000000000: sum(opc-rationals, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4113 : Nat).testBit i.val) :=
  Core.mk_realises 4113 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_true fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4113 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact23, realises17⟩
-- 11001000000010000000000: sum(opc-rationals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4115 : Nat).testBit i.val) :=
  Core.mk_realises 4115 (dec_true fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4115 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact47, realises18⟩
-- 10001110000010000000000: open-extension(product(opc-rationals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact48, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4209 : Nat).testBit i.val) :=
  Core.mk_realises 4209 (dec_true fact48) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_true fact55) (dec_true fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact74, realises22⟩
-- 11001110000010000000000: product(opc-rationals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared03.fact1140, Shared03.fact1142, Shared03.fact1134, Shared03.fact1143, Shared03.fact1131, Shared03.fact1144, Shared03.fact1139, Shared03.fact1122, Shared03.fact1137, Shared03.fact1123, Shared03.fact1125, Shared03.fact1129, Shared03.fact1127, Shared03.fact1135, Shared03.fact1128, Shared03.fact1126, Shared03.fact1136, Shared03.fact1145, Shared03.fact1132, Shared03.fact1130, Shared03.fact1133, Shared03.fact1138, Shared03.fact1124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4211 : Nat).testBit i.val) :=
  Core.mk_realises 4211 (dec_true Shared03.fact1140) (dec_true Shared03.fact1142) (dec_false Shared03.fact1134) (dec_false Shared03.fact1143) (dec_true Shared03.fact1131) (dec_true Shared03.fact1144) (dec_true Shared03.fact1139) (dec_false Shared03.fact1122) (dec_false Shared03.fact1137) (dec_false Shared03.fact1123) (dec_false Shared03.fact1125) (dec_false Shared03.fact1129) (dec_true Shared03.fact1127) (dec_false Shared03.fact1135) (dec_false Shared03.fact1128) (dec_false Shared03.fact1126) (dec_false Shared03.fact1136) (dec_false Shared03.fact1145) (dec_false Shared03.fact1132) (dec_false Shared03.fact1130) (dec_false Shared03.fact1133) (dec_false Shared03.fact1138) (dec_false Shared03.fact1124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4211 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared03.fact1141, realises23⟩
-- 00000000101101000000000: sum(real-scott, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact96, fact98, fact99, fact101, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (11520 : Nat).testBit i.val) :=
  Core.mk_realises 11520 (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_true fact83) (dec_false fact84) (dec_true fact85) (dec_true fact86) (dec_false fact87) (dec_true fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact96) (dec_false fact98) (dec_false fact99) (dec_false fact101) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11520 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact103, realises34⟩
-- 00000000101111000000000: open-extension(sum(real-scott, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact104, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (15616 : Nat).testBit i.val) :=
  Core.mk_realises 15616 (dec_false fact104) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_true fact114) (dec_false fact115) (dec_true fact116) (dec_true fact117) (dec_true fact118) (dec_true fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact129, realises42⟩
-- 00000000111111100000000: sum(nat-upper-alexandrov, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨Shared00.fact1716, Shared00.fact1719, Shared00.fact1708, Shared00.fact1721, Shared00.fact1704, Shared00.fact1722, Shared00.fact1714, Shared00.fact1690, Shared00.fact1713, Shared00.fact1693, Shared00.fact1697, Shared00.fact1703, fact130, Shared00.fact1710, Shared00.fact1701, Shared00.fact1699, fact131, Shared00.fact1725, fact132, fact133, Shared00.fact1706, fact134, Shared00.fact1694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (32512 : Nat).testBit i.val) :=
  Core.mk_realises 32512 (dec_false Shared00.fact1716) (dec_false Shared00.fact1719) (dec_false Shared00.fact1708) (dec_false Shared00.fact1721) (dec_false Shared00.fact1704) (dec_false Shared00.fact1722) (dec_false Shared00.fact1714) (dec_false Shared00.fact1690) (dec_true Shared00.fact1713) (dec_true Shared00.fact1693) (dec_true Shared00.fact1697) (dec_true Shared00.fact1703) (dec_true fact130) (dec_true Shared00.fact1710) (dec_true Shared00.fact1701) (dec_false Shared00.fact1699) (dec_false fact131) (dec_false Shared00.fact1725) (dec_false fact132) (dec_false fact133) (dec_false Shared00.fact1706) (dec_false fact134) (dec_false Shared00.fact1694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, Shared00.fact1718, realises58⟩
-- 11001100000000010000000: sum(plane, sum(opc-arens-fort, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact136, fact138, fact140, fact142, fact144, fact146, fact148, fact149, fact150, fact151, fact152, fact154, fact155, fact157, fact158, fact160, fact161, fact162, fact163, fact164, fact166, fact168, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32819 : Nat).testBit i.val) :=
  Core.mk_realises 32819 (dec_true fact136) (dec_true fact138) (dec_false fact140) (dec_false fact142) (dec_true fact144) (dec_true fact146) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact154) (dec_false fact155) (dec_false fact157) (dec_false fact158) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact166) (dec_false fact168) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32819 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact172, realises66⟩
-- 10000000000010010000000: sum(opc-rationals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (36865 : Nat).testBit i.val) :=
  Core.mk_realises 36865 (dec_true fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36865 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact196, realises77⟩
-- 11001000000010010000000: sum(opc-rationals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (36883 : Nat).testBit i.val) :=
  Core.mk_realises 36883 (dec_true fact197) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36883 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact220, realises80⟩
-- 00000000101101010000000: sum(real-scott, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (44288 : Nat).testBit i.val) :=
  Core.mk_realises 44288 (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_true fact229) (dec_false fact230) (dec_true fact231) (dec_true fact232) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_true fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (44288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact244, realises97⟩
-- 00000000101111010000000: open-extension(sum(real-scott, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact245, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (48384 : Nat).testBit i.val) :=
  Core.mk_realises 48384 (dec_false fact245) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_true fact256) (dec_true fact257) (dec_true fact258) (dec_true fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (48384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact269, realises105⟩
-- 00000000011111110000000: sum(either-or, sum(nat-upper-alexandrov, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (65024 : Nat).testBit i.val) :=
  Core.mk_realises 65024 (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_true fact280) (dec_true fact281) (dec_true fact282) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (65024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact293, realises120⟩
-- 00000000111111110000000: sum(either-or, sum(nat-upper-alexandrov, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (65280 : Nat).testBit i.val) :=
  Core.mk_realises 65280 (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_true fact303) (dec_true fact304) (dec_true fact305) (dec_true fact307) (dec_true fact308) (dec_true fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (65280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact318, realises121⟩
-- 00000000111111111000000: sum(nat-upper-alexandrov, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨Shared03.fact1594, Shared03.fact1596, Shared03.fact1589, Shared03.fact1597, Shared03.fact1587, Shared03.fact1598, Shared03.fact1592, Shared03.fact1577, Shared03.fact1591, Shared03.fact1578, Shared03.fact1580, Shared03.fact1586, fact306, Shared03.fact1590, Shared03.fact1583, Shared03.fact1581, fact319, Shared03.fact1599, fact320, fact321, Shared03.fact1588, fact322, Shared03.fact1579⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (130816 : Nat).testBit i.val) :=
  Core.mk_realises 130816 (dec_false Shared03.fact1594) (dec_false Shared03.fact1596) (dec_false Shared03.fact1589) (dec_false Shared03.fact1597) (dec_false Shared03.fact1587) (dec_false Shared03.fact1598) (dec_false Shared03.fact1592) (dec_false Shared03.fact1577) (dec_true Shared03.fact1591) (dec_true Shared03.fact1578) (dec_true Shared03.fact1580) (dec_true Shared03.fact1586) (dec_true fact306) (dec_true Shared03.fact1590) (dec_true Shared03.fact1583) (dec_true Shared03.fact1581) (dec_true fact319) (dec_false Shared03.fact1599) (dec_false fact320) (dec_false fact321) (dec_false Shared03.fact1588) (dec_false fact322) (dec_false Shared03.fact1579)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (130816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, Shared03.fact1595, realises129⟩
-- 10001110000010000001000: product(opc-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact323, fact325, fact326, fact327, Shared02.fact1288, Shared02.fact1305, Shared02.fact1301, fact328, Shared02.fact1297, Shared02.fact1272, Shared02.fact1275, Shared02.fact1282, Shared02.fact1278, Shared02.fact1291, Shared02.fact1280, Shared02.fact1276, Shared02.fact1293, fact329, fact330, Shared02.fact1284, Shared02.fact1290, Shared02.fact1299, Shared02.fact1274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (528497 : Nat).testBit i.val) :=
  Core.mk_realises 528497 (dec_true fact323) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true Shared02.fact1288) (dec_true Shared02.fact1305) (dec_true Shared02.fact1301) (dec_false fact328) (dec_false Shared02.fact1297) (dec_false Shared02.fact1272) (dec_false Shared02.fact1275) (dec_false Shared02.fact1282) (dec_true Shared02.fact1278) (dec_false Shared02.fact1291) (dec_false Shared02.fact1280) (dec_false Shared02.fact1276) (dec_false Shared02.fact1293) (dec_false fact329) (dec_false fact330) (dec_true Shared02.fact1284) (dec_false Shared02.fact1290) (dec_false Shared02.fact1299) (dec_false Shared02.fact1274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528497 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared02.fact1303, realises152⟩
-- 11001100000000010001000: sum(opc-arens-fort, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact135, fact137, fact139, fact141, fact143, fact145, fact147, fact331, fact332, fact333, fact334, fact153, fact335, fact156, fact336, fact159, fact337, fact338, fact339, fact340, fact165, fact167, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557107 : Nat).testBit i.val) :=
  Core.mk_realises 557107 (dec_true fact135) (dec_true fact137) (dec_false fact139) (dec_false fact141) (dec_true fact143) (dec_true fact145) (dec_false fact147) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact153) (dec_false fact335) (dec_false fact156) (dec_false fact336) (dec_true fact159) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact165) (dec_false fact167) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557107 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact171, realises173⟩
-- 11001110000000010001000: sum(rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (557171 : Nat).testBit i.val) :=
  Core.mk_realises 557171 (dec_true fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_true fact346) (dec_true fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557171 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact364, realises177⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact388, realises183⟩
-- 10001000000010010001000: open-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact390, fact392, fact393, fact394, fact396, fact398, fact400, fact402, fact404, fact406, fact408, fact410, fact411, fact413, fact415, fact417, fact419, fact420, fact422, fact424, fact426, fact428, fact430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (561169 : Nat).testBit i.val) :=
  Core.mk_realises 561169 (dec_true fact390) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact396) (dec_false fact398) (dec_false fact400) (dec_false fact402) (dec_false fact404) (dec_false fact406) (dec_false fact408) (dec_false fact410) (dec_true fact411) (dec_false fact413) (dec_false fact415) (dec_true fact417) (dec_false fact419) (dec_false fact420) (dec_false fact422) (dec_true fact424) (dec_false fact426) (dec_false fact428) (dec_false fact430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561169 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact432, realises185⟩
-- 11001000000010010001000: sum(opc-rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact389, fact433, fact434, fact435, fact395, fact397, fact399, fact401, fact403, fact405, fact407, fact409, fact436, fact412, fact414, fact416, fact418, fact437, fact421, fact423, fact425, fact427, fact429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (561171 : Nat).testBit i.val) :=
  Core.mk_realises 561171 (dec_true fact389) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_true fact395) (dec_false fact397) (dec_false fact399) (dec_false fact401) (dec_false fact403) (dec_false fact405) (dec_false fact407) (dec_false fact409) (dec_true fact436) (dec_false fact412) (dec_false fact414) (dec_true fact416) (dec_false fact418) (dec_false fact437) (dec_false fact421) (dec_true fact423) (dec_false fact425) (dec_false fact427) (dec_false fact429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561171 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact431, realises186⟩
-- 00001110000010010001000: sum(nat-top-scott, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) := ⟨fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (561264 : Nat).testBit i.val) :=
  Core.mk_realises 561264 (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_true fact443) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)), inferInstance, fact461, realises189⟩
-- 10001110000010010001000: open-extension(opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) := ⟨fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint ℚ)) = (fun i ↦ (561265 : Nat).testBit i.val) :=
  Core.mk_realises 561265 (dec_true fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_true fact466) (dec_true fact467) (dec_true fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact474) (dec_false fact475) (dec_false fact476) (dec_true fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint ℚ)), inferInstance, fact485, realises190⟩
-- 11101110000010010001000: opc-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (TopologyByExample.TDSpace (OnePoint ℚ)) ∧ (T1Space (OnePoint ℚ)) ∧ (TopologyByExample.KCSpace (OnePoint ℚ)) ∧ (¬(T2Space (OnePoint ℚ))) ∧ (TopologyByExample.DSpace (OnePoint ℚ)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint ℚ)) ∧ (TopologyByExample.SoberSpace (OnePoint ℚ)) ∧ (¬(AlexandrovDiscrete (OnePoint ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.BSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ))) ∧ (CompactSpace (OnePoint ℚ)) ∧ (¬(LocallyCompactSpace (OnePoint ℚ))) ∧ (¬(PrespectralSpace (OnePoint ℚ))) ∧ (TopologyByExample.CoherentSpace (OnePoint ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ))) ∧ (¬(ZeroDimensionalSpace (OnePoint ℚ))) ∧ (¬(Finite (OnePoint ℚ))) ∧ (Countable (OnePoint ℚ)) ∧ (¬(FirstCountableTopology (OnePoint ℚ))) ∧ (¬(SecondCountableTopology (OnePoint ℚ))) ∧ (¬(BaireSpace (OnePoint ℚ))) := ⟨Shared03.fact691, Shared03.fact681, Shared03.fact687, Shared03.fact697, Shared03.fact682, Shared03.fact698, Shared03.fact694, Shared03.fact657, Shared03.fact692, Shared03.fact662, Shared03.fact661, Shared03.fact679, Shared03.fact673, Shared03.fact660, Shared03.fact674, Shared03.fact672, Shared03.fact690, Shared03.fact699, Shared03.fact685, Shared03.fact680, Shared03.fact656, Shared03.fact693, Shared03.fact671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (OnePoint ℚ) = (fun i ↦ (561271 : Nat).testBit i.val) :=
  Core.mk_realises 561271 (dec_true Shared03.fact691) (dec_true Shared03.fact681) (dec_true Shared03.fact687) (dec_false Shared03.fact697) (dec_true Shared03.fact682) (dec_true Shared03.fact698) (dec_true Shared03.fact694) (dec_false Shared03.fact657) (dec_false Shared03.fact692) (dec_false Shared03.fact662) (dec_false Shared03.fact661) (dec_false Shared03.fact679) (dec_true Shared03.fact673) (dec_false Shared03.fact660) (dec_false Shared03.fact674) (dec_true Shared03.fact672) (dec_false Shared03.fact690) (dec_false Shared03.fact699) (dec_false Shared03.fact685) (dec_true Shared03.fact680) (dec_false Shared03.fact656) (dec_false Shared03.fact693) (dec_false Shared03.fact671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561271 : Nat).testBit i.val) :=
  ⟨(OnePoint ℚ), inferInstance, Shared03.fact696, realises192⟩
-- 00000000000111111000100: sum(nat-top-scott, product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness315 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact486, fact487, fact488, fact489, fact494, fact496, fact498, fact499, fact501, fact503, fact505, fact510, fact514, fact516, fact519, fact522, fact523, fact524, fact525, fact528, fact531, fact535, fact537⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises315 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  Core.mk_realises 1177600 (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact494) (dec_false fact496) (dec_false fact498) (dec_false fact499) (dec_false fact501) (dec_false fact503) (dec_false fact505) (dec_true fact510) (dec_true fact514) (dec_true fact516) (dec_true fact519) (dec_true fact522) (dec_true fact523) (dec_false fact524) (dec_false fact525) (dec_false fact528) (dec_true fact531) (dec_false fact535) (dec_false fact537)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow315 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact540, realises315⟩
-- 10000000000111111000100: product(cofinite-naturals, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness316 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact542, fact544, fact545, fact546, fact493, fact495, fact497, fact547, fact500, fact502, fact504, fact509, fact513, fact515, fact518, fact521, fact520, fact548, fact549, fact527, fact530, fact534, fact536⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises316 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  Core.mk_realises 1177601 (dec_true fact542) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact493) (dec_false fact495) (dec_false fact497) (dec_false fact547) (dec_false fact500) (dec_false fact502) (dec_false fact504) (dec_true fact509) (dec_true fact513) (dec_true fact515) (dec_true fact518) (dec_true fact521) (dec_true fact520) (dec_false fact548) (dec_false fact549) (dec_false fact527) (dec_true fact530) (dec_false fact534) (dec_false fact536)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow316 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact539, realises316⟩
-- 00000000100111111000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness317 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact559, fact562, fact564, fact566, fact568, fact570, fact572, fact574, fact577, fact579, fact580, fact581, fact583, fact585, fact587, fact588⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises317 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  Core.mk_realises 1177856 (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact559) (dec_true fact562) (dec_false fact564) (dec_false fact566) (dec_true fact568) (dec_true fact570) (dec_true fact572) (dec_true fact574) (dec_true fact577) (dec_true fact579) (dec_false fact580) (dec_false fact581) (dec_false fact583) (dec_true fact585) (dec_false fact587) (dec_false fact588)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow317 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact590, realises317⟩
-- 00000000111111111000100: sum(nat-top-scott, sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness320 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact591, fact592, fact593, fact594, fact596, fact598, fact600, fact601, fact603, fact606, fact609, fact611, fact613, fact615, fact617, fact619, fact621, fact622, fact623, fact625, fact627, fact629, fact631⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises320 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  Core.mk_realises 1179392 (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact596) (dec_false fact598) (dec_false fact600) (dec_false fact601) (dec_true fact603) (dec_true fact606) (dec_true fact609) (dec_true fact611) (dec_true fact613) (dec_true fact615) (dec_true fact617) (dec_true fact619) (dec_true fact621) (dec_false fact622) (dec_false fact623) (dec_false fact625) (dec_true fact627) (dec_false fact629) (dec_false fact631)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow320 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact633, realises320⟩
-- 10000001111111111000100: sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness321 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact634, fact635, fact636, fact637, fact595, fact597, fact599, fact638, fact602, fact605, fact608, fact610, fact612, fact614, fact616, fact618, fact620, fact639, fact640, fact624, fact626, fact628, fact630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises321 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  Core.mk_realises 1179521 (dec_true fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact595) (dec_false fact597) (dec_false fact599) (dec_true fact638) (dec_true fact602) (dec_true fact605) (dec_true fact608) (dec_true fact610) (dec_true fact612) (dec_true fact614) (dec_true fact616) (dec_true fact618) (dec_true fact620) (dec_false fact639) (dec_false fact640) (dec_false fact624) (dec_true fact626) (dec_false fact628) (dec_false fact630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow321 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact632, realises321⟩
-- 00000000100000000000001: sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness510 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact642, fact643, fact644, fact645, fact647, fact649, fact651, fact653, fact655, fact657, fact659, fact661, fact663, fact665, fact667, fact668, fact669, fact670, fact671, fact673, fact675, fact677, fact680⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises510 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  Core.mk_realises 4194560 (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact647) (dec_false fact649) (dec_false fact651) (dec_false fact653) (dec_true fact655) (dec_false fact657) (dec_false fact659) (dec_false fact661) (dec_false fact663) (dec_false fact665) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact673) (dec_false fact675) (dec_false fact677) (dec_true fact680)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow510 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact682, realises510⟩
-- 10000000000010000000001: sum(opc-arens-fort, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness514 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises514 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  Core.mk_realises 4198401 (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_true fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow514 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact706, realises514⟩
-- 10001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness516 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact708, fact711, fact712, fact713, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact723, fact725, fact727, fact729, fact731, fact733, fact734, fact735, fact736, fact737, fact738, fact740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises516 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  Core.mk_realises 4198417 (dec_true fact708) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact723) (dec_true fact725) (dec_false fact727) (dec_false fact729) (dec_false fact731) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow516 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact742, realises516⟩
-- 11001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness517 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact744, fact746, fact747, fact748, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact758, fact760, fact762, fact764, fact766, fact768, fact769, fact770, fact771, fact772, fact773, fact775⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises517 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  Core.mk_realises 4198419 (dec_true fact744) (dec_true fact746) (dec_false fact747) (dec_false fact748) (dec_true fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact758) (dec_true fact760) (dec_false fact762) (dec_false fact764) (dec_false fact766) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_true fact775)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow517 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact777, realises517⟩
-- 00001110000010000000001: sum(spec-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness520 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact778, fact779, fact781, fact783, fact784, fact786, fact788, fact790, fact792, fact794, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact804, fact806, fact808, fact810, fact812, fact813⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises520 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  Core.mk_realises 4198512 (dec_false fact778) (dec_false fact779) (dec_false fact781) (dec_false fact783) (dec_true fact784) (dec_true fact786) (dec_true fact788) (dec_false fact790) (dec_false fact792) (dec_false fact794) (dec_false fact796) (dec_false fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact804) (dec_false fact806) (dec_false fact808) (dec_false fact810) (dec_false fact812) (dec_true fact813)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow520 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact814, realises520⟩
-- 11001110000010000000001: product(opc-arens-fort, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness522 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact743, fact745, fact780, fact782, fact749, fact785, fact787, fact789, fact791, fact793, fact795, fact757, fact759, fact761, fact763, fact765, fact767, fact803, fact805, fact807, fact809, fact811, fact774⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises522 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  Core.mk_realises 4198515 (dec_true fact743) (dec_true fact745) (dec_false fact780) (dec_false fact782) (dec_true fact749) (dec_true fact785) (dec_true fact787) (dec_false fact789) (dec_false fact791) (dec_false fact793) (dec_false fact795) (dec_false fact757) (dec_true fact759) (dec_false fact761) (dec_false fact763) (dec_false fact765) (dec_false fact767) (dec_false fact803) (dec_false fact805) (dec_false fact807) (dec_false fact809) (dec_false fact811) (dec_true fact774)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow522 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact776, realises522⟩
-- 00000000100010000000001: open-extension(sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness523 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact815, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises523 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  Core.mk_realises 4198656 (dec_false fact815) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_true fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_true fact838)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow523 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact839, realises523⟩
-- 00000000101101000000001: sum(sum(discrete-reals, unit-interval-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness537 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises537 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4205824 : Nat).testBit i.val) :=
  Core.mk_realises 4205824 (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_true fact848) (dec_false fact849) (dec_true fact850) (dec_true fact851) (dec_false fact852) (dec_true fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_true fact862)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow537 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205824 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact863, realises537⟩
-- 00001110101101000000001: sum(discrete-reals, sum(unit-interval-scott, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness538 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact865, fact867, fact869, fact871, fact873, fact875, fact877, fact879, fact881, fact883, fact885, fact887, fact888, fact890, fact892, fact894, fact895, fact897, fact898, fact899, fact901, fact902, fact904⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises538 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4205936 : Nat).testBit i.val) :=
  Core.mk_realises 4205936 (dec_false fact865) (dec_false fact867) (dec_false fact869) (dec_false fact871) (dec_true fact873) (dec_true fact875) (dec_true fact877) (dec_false fact879) (dec_true fact881) (dec_false fact883) (dec_true fact885) (dec_true fact887) (dec_false fact888) (dec_true fact890) (dec_false fact892) (dec_false fact894) (dec_false fact895) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact901) (dec_false fact902) (dec_true fact904)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow538 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205936 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact906, realises538⟩
-- 00000000001111000000001: sum(product(poset-two-zeros, unit-interval-scott), product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness549 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises549 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4209664 : Nat).testBit i.val) :=
  Core.mk_realises 4209664 (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917) (dec_true fact918) (dec_true fact919) (dec_true fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow549 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209664 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact930, realises549⟩
-- 00000000101111000000001: sum(unit-interval-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness550 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact944, fact945, fact946, fact947, fact949, fact950, fact952, fact954, fact955, fact957, fact958⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises550 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  Core.mk_realises 4209920 (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_true fact939) (dec_false fact940) (dec_true fact941) (dec_true fact942) (dec_true fact944) (dec_true fact945) (dec_false fact946) (dec_false fact947) (dec_false fact949) (dec_false fact950) (dec_false fact952) (dec_false fact954) (dec_false fact955) (dec_false fact957) (dec_true fact958)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow550 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact959, realises550⟩
-- 00001110101111000000001: sum(unit-interval-scott, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness551 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact864, fact866, fact868, fact870, fact872, fact874, fact876, fact878, fact880, fact882, fact884, fact886, fact960, fact889, fact891, fact893, fact961, fact896, fact962, fact963, fact900, fact964, fact903⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises551 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  Core.mk_realises 4210032 (dec_false fact864) (dec_false fact866) (dec_false fact868) (dec_false fact870) (dec_true fact872) (dec_true fact874) (dec_true fact876) (dec_false fact878) (dec_true fact880) (dec_false fact882) (dec_true fact884) (dec_true fact886) (dec_true fact960) (dec_true fact889) (dec_false fact891) (dec_false fact893) (dec_false fact961) (dec_false fact896) (dec_false fact962) (dec_false fact963) (dec_false fact900) (dec_false fact964) (dec_true fact903)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow551 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact905, realises551⟩
-- 00000000111111100000001: sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness576 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨Shared02.fact1692, Shared02.fact1695, Shared02.fact1684, Shared02.fact1696, Shared02.fact1681, Shared02.fact1697, Shared02.fact1690, Shared02.fact1666, Shared02.fact1689, Shared02.fact1668, Shared02.fact1673, Shared02.fact1680, fact943, Shared02.fact1686, Shared02.fact1678, Shared02.fact1675, fact948, Shared02.fact1698, fact951, fact953, Shared02.fact1683, fact956, Shared02.fact1671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises576 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4226816 : Nat).testBit i.val) :=
  Core.mk_realises 4226816 (dec_false Shared02.fact1692) (dec_false Shared02.fact1695) (dec_false Shared02.fact1684) (dec_false Shared02.fact1696) (dec_false Shared02.fact1681) (dec_false Shared02.fact1697) (dec_false Shared02.fact1690) (dec_false Shared02.fact1666) (dec_true Shared02.fact1689) (dec_true Shared02.fact1668) (dec_true Shared02.fact1673) (dec_true Shared02.fact1680) (dec_true fact943) (dec_true Shared02.fact1686) (dec_true Shared02.fact1678) (dec_false Shared02.fact1675) (dec_false fact948) (dec_false Shared02.fact1698) (dec_false fact951) (dec_false fact953) (dec_false Shared02.fact1683) (dec_false fact956) (dec_true Shared02.fact1671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow576 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, Shared02.fact1694, realises576⟩
-- 00001110111111100000001: product(poset-two-zeros, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness577 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨Shared02.fact1691, Shared01.fact1206, Shared01.fact1195, Shared01.fact1208, Shared01.fact1190, Shared01.fact1209, Shared01.fact1200, Shared02.fact1665, Shared02.fact1688, Shared02.fact1667, Shared02.fact1672, Shared02.fact1679, Shared01.fact1185, Shared02.fact1685, Shared02.fact1677, Shared02.fact1674, Shared01.fact1197, Shared01.fact1215, fact95, fact97, Shared02.fact1682, fact100, Shared02.fact1670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises577 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4226928 : Nat).testBit i.val) :=
  Core.mk_realises 4226928 (dec_false Shared02.fact1691) (dec_false Shared01.fact1206) (dec_false Shared01.fact1195) (dec_false Shared01.fact1208) (dec_true Shared01.fact1190) (dec_true Shared01.fact1209) (dec_true Shared01.fact1200) (dec_false Shared02.fact1665) (dec_true Shared02.fact1688) (dec_true Shared02.fact1667) (dec_true Shared02.fact1672) (dec_true Shared02.fact1679) (dec_true Shared01.fact1185) (dec_true Shared02.fact1685) (dec_true Shared02.fact1677) (dec_false Shared02.fact1674) (dec_false Shared01.fact1197) (dec_false Shared01.fact1215) (dec_false fact95) (dec_false fact97) (dec_false Shared02.fact1682) (dec_false fact100) (dec_true Shared02.fact1670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow577 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, Shared02.fact1693, realises577⟩
-- 11001110000000010000001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness589 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises589 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  Core.mk_realises 4227187 (dec_true fact965) (dec_true fact966) (dec_false fact967) (dec_false fact968) (dec_true fact969) (dec_true fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow589 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact988, realises589⟩
-- 00000000100000010000001: sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness592 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact641, fact989, fact990, fact991, fact646, fact648, fact650, fact652, fact654, fact656, fact658, fact660, fact662, fact664, fact666, fact992, fact993, fact994, fact995, fact672, fact674, fact676, fact679⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises592 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  Core.mk_realises 4227328 (dec_false fact641) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact646) (dec_false fact648) (dec_false fact650) (dec_false fact652) (dec_true fact654) (dec_false fact656) (dec_false fact658) (dec_false fact660) (dec_false fact662) (dec_false fact664) (dec_false fact666) (dec_true fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact672) (dec_false fact674) (dec_false fact676) (dec_true fact679)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow592 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact681, realises592⟩
-- 10000000000010010000001: sum(opc-arens-fort, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness596 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises596 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  Core.mk_realises 4231169 (dec_true fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1018)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow596 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1019, realises596⟩
-- 11001000000010010000001: sum(cofinite-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness599 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises599 : Core.studyRow ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  Core.mk_realises 4231187 (dec_true fact1020) (dec_true fact1021) (dec_false fact1022) (dec_false fact1023) (dec_true fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow599 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1043, realises599⟩
-- 00001110000010010000001: sum(spec-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness602 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises602 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  Core.mk_realises 4231280 (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048) (dec_true fact1049) (dec_true fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow602 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1067, realises602⟩
-- 00000000100010010000001: open-extension(sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness606 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1068, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises606 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  Core.mk_realises 4231424 (dec_false fact1068) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_true fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_true fact1091)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow606 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1092, realises606⟩
-- 00000000101101010000001: sum(sum(discrete-reals, unit-interval-scott), sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness620 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises620 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4238592 : Nat).testBit i.val) :=
  Core.mk_realises 4238592 (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_true fact1103) (dec_true fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1107) (dec_true fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_true fact1115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow620 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238592 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1116, realises620⟩
-- 00001110101101010000001: sum(discrete-reals, sum(unit-interval-scott, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness621 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1118, fact1120, fact1122, fact1124, fact1126, fact1128, fact1130, fact1132, fact1134, fact1136, fact1138, fact1140, fact1141, fact1143, fact1145, fact1147, fact1148, fact1150, fact1151, fact1152, fact1154, fact1155, fact1157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises621 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4238704 : Nat).testBit i.val) :=
  Core.mk_realises 4238704 (dec_false fact1118) (dec_false fact1120) (dec_false fact1122) (dec_false fact1124) (dec_true fact1126) (dec_true fact1128) (dec_true fact1130) (dec_false fact1132) (dec_true fact1134) (dec_false fact1136) (dec_true fact1138) (dec_true fact1140) (dec_false fact1141) (dec_true fact1143) (dec_false fact1145) (dec_true fact1147) (dec_false fact1148) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1154) (dec_false fact1155) (dec_true fact1157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow621 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238704 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1159, realises621⟩
-- 00000000001111010000001: sum(unit-interval-scott, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness632 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises632 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4242432 : Nat).testBit i.val) :=
  Core.mk_realises 4242432 (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1170) (dec_true fact1171) (dec_true fact1172) (dec_true fact1173) (dec_false fact1174) (dec_true fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_true fact1182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow632 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1183, realises632⟩
-- 00000000101111010000001: sum(unit-interval-scott, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness633 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1204, fact1206, fact1207, fact1209, fact1210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises633 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  Core.mk_realises 4242688 (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_false fact1193) (dec_true fact1194) (dec_true fact1195) (dec_true fact1197) (dec_true fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1204) (dec_false fact1206) (dec_false fact1207) (dec_false fact1209) (dec_true fact1210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow633 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1211, realises633⟩
-- 00001110101111010000001: sum(unit-interval-scott, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness634 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1117, fact1119, fact1121, fact1123, fact1125, fact1127, fact1129, fact1131, fact1133, fact1135, fact1137, fact1139, fact1212, fact1142, fact1144, fact1146, fact1213, fact1149, fact1214, fact1215, fact1153, fact1216, fact1156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises634 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4242800 : Nat).testBit i.val) :=
  Core.mk_realises 4242800 (dec_false fact1117) (dec_false fact1119) (dec_false fact1121) (dec_false fact1123) (dec_true fact1125) (dec_true fact1127) (dec_true fact1129) (dec_false fact1131) (dec_true fact1133) (dec_false fact1135) (dec_true fact1137) (dec_true fact1139) (dec_true fact1212) (dec_true fact1142) (dec_false fact1144) (dec_true fact1146) (dec_false fact1213) (dec_false fact1149) (dec_false fact1214) (dec_false fact1215) (dec_false fact1153) (dec_false fact1216) (dec_true fact1156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow634 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1158, realises634⟩
-- 00000000011111110000001: sum(either-or, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness656 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises656 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4259328 : Nat).testBit i.val) :=
  Core.mk_realises 4259328 (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_true fact1227) (dec_true fact1228) (dec_true fact1229) (dec_true fact1230) (dec_true fact1231) (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_true fact1239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow656 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1240, realises656⟩
-- 00000000111111110000001: sum(either-or, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness657 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises657 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4259584 : Nat).testBit i.val) :=
  Core.mk_realises 4259584 (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_true fact1250) (dec_true fact1251) (dec_true fact1252) (dec_true fact1253) (dec_true fact1254) (dec_true fact1255) (dec_true fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_true fact1263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow657 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1264, realises657⟩
-- 00001110111111110000001: sum(either-or, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness658 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises658 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4259696 : Nat).testBit i.val) :=
  Core.mk_realises 4259696 (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_true fact1270) (dec_true fact1271) (dec_false fact1272) (dec_true fact1273) (dec_true fact1274) (dec_true fact1275) (dec_true fact1276) (dec_true fact1277) (dec_true fact1278) (dec_true fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow658 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1288, realises658⟩
-- 00000000111111111000001: sum(omega-one-succ-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness668 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨Shared01.fact1621, Shared01.fact1624, Shared01.fact1617, Shared01.fact1626, Shared01.fact1613, Shared01.fact1627, Shared01.fact1620, Shared01.fact1600, Shared01.fact1619, Shared01.fact1602, Shared01.fact1606, Shared01.fact1612, fact1196, Shared01.fact1618, Shared01.fact1611, Shared01.fact1609, fact1289, Shared01.fact1632, fact1203, fact1205, Shared01.fact1614, fact1208, Shared01.fact1604⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises668 : Core.studyRow ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4325120 : Nat).testBit i.val) :=
  Core.mk_realises 4325120 (dec_false Shared01.fact1621) (dec_false Shared01.fact1624) (dec_false Shared01.fact1617) (dec_false Shared01.fact1626) (dec_false Shared01.fact1613) (dec_false Shared01.fact1627) (dec_false Shared01.fact1620) (dec_false Shared01.fact1600) (dec_true Shared01.fact1619) (dec_true Shared01.fact1602) (dec_true Shared01.fact1606) (dec_true Shared01.fact1612) (dec_true fact1196) (dec_true Shared01.fact1618) (dec_true Shared01.fact1611) (dec_true Shared01.fact1609) (dec_true fact1289) (dec_false Shared01.fact1632) (dec_false fact1203) (dec_false fact1205) (dec_false Shared01.fact1614) (dec_false fact1208) (dec_true Shared01.fact1604)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow668 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4325120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared01.fact1622, realises668⟩
-- 10000000000010000001001: sum(opc-arens-fort, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness685 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises685 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  Core.mk_realises 4722689 (dec_true fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_true fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow685 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1313, realises685⟩
-- 00001110000010000001001: sum(nat-top-scott, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness690 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1314, fact1315, fact1316, fact1317, fact1318, fact1320, fact1322, fact1323, fact1325, fact1327, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1339, fact1341, fact1343, fact1344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises690 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  Core.mk_realises 4722800 (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_true fact1318) (dec_true fact1320) (dec_true fact1322) (dec_false fact1323) (dec_false fact1325) (dec_false fact1327) (dec_false fact1329) (dec_false fact1330) (dec_true fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact1339) (dec_false fact1341) (dec_false fact1343) (dec_true fact1344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow690 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1345, realises690⟩
-- 10001110000010000001001: product(opc-arens-fort, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness691 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact707, fact710, fact1346, fact1347, fact714, fact1319, fact1321, fact1348, fact1324, fact1326, fact1328, fact722, fact724, fact726, fact728, fact730, fact732, fact1349, fact1350, fact1338, fact1340, fact1342, fact739⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises691 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  Core.mk_realises 4722801 (dec_true fact707) (dec_false fact710) (dec_false fact1346) (dec_false fact1347) (dec_true fact714) (dec_true fact1319) (dec_true fact1321) (dec_false fact1348) (dec_false fact1324) (dec_false fact1326) (dec_false fact1328) (dec_false fact722) (dec_true fact724) (dec_false fact726) (dec_false fact728) (dec_false fact730) (dec_false fact732) (dec_false fact1349) (dec_false fact1350) (dec_true fact1338) (dec_false fact1340) (dec_false fact1342) (dec_true fact739)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow691 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact741, realises691⟩
-- 11001110000010000001001: sum(opc-arens-fort, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness692 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises692 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  Core.mk_realises 4722803 (dec_true fact1351) (dec_true fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1355) (dec_true fact1356) (dec_true fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_true fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow692 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1374, realises692⟩
-- 10000000000010010001001: sum(opc-arens-fort, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness717 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises717 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  Core.mk_realises 4755457 (dec_true fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_true fact1387) (dec_false fact1388) (dec_false fact1389) (dec_true fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_true fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow717 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1398, realises717⟩
-- 10001000000010010001001: closed-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness719 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises719 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  Core.mk_realises 4755473 (dec_true fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_true fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact1421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow719 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1422, realises719⟩
-- 00001110000010010001001: sum(nat-top-scott, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness722 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises722 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  Core.mk_realises 4755568 (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact1427) (dec_true fact1428) (dec_true fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_true fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_true fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow722 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1446, realises722⟩
-- 11001110000010010001001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness724 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort)) ∧ (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(Finite (OnePoint TopologyByExample.ArensFort))) ∧ (Countable (OnePoint TopologyByExample.ArensFort)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (BaireSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared02.fact1948, Shared02.fact1941, Shared02.fact1944, Shared00.fact792, Shared02.fact1942, Shared02.fact1959, Shared00.fact789, Shared00.fact770, Shared00.fact787, Shared00.fact773, Shared00.fact772, Shared00.fact779, Shared02.fact1929, Shared00.fact771, Shared00.fact777, Shared02.fact1926, Shared00.fact785, Shared00.fact794, Shared00.fact783, Shared00.fact780, Shared00.fact769, Shared00.fact788, Shared02.fact1920⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises724 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  Core.mk_realises 4755571 (dec_true Shared02.fact1948) (dec_true Shared02.fact1941) (dec_false Shared02.fact1944) (dec_false Shared00.fact792) (dec_true Shared02.fact1942) (dec_true Shared02.fact1959) (dec_true Shared00.fact789) (dec_false Shared00.fact770) (dec_false Shared00.fact787) (dec_false Shared00.fact773) (dec_false Shared00.fact772) (dec_false Shared00.fact779) (dec_true Shared02.fact1929) (dec_false Shared00.fact771) (dec_false Shared00.fact777) (dec_true Shared02.fact1926) (dec_false Shared00.fact785) (dec_false Shared00.fact794) (dec_false Shared00.fact783) (dec_true Shared00.fact780) (dec_false Shared00.fact769) (dec_false Shared00.fact788) (dec_true Shared02.fact1920)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow724 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, Shared02.fact1954, realises724⟩
-- 00000000100111000000101: sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness775 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1448, fact1450, fact1454, fact1457, fact1459, fact1462, fact1465, fact1467, fact1469, fact1471, fact1472, fact1474, fact1476, fact1478, fact1480, fact1482, fact1484, fact1488, fact1490, fact1492, fact1494, fact1496, fact1498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises775 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  Core.mk_realises 5257472 (dec_false fact1448) (dec_false fact1450) (dec_false fact1454) (dec_false fact1457) (dec_false fact1459) (dec_false fact1462) (dec_false fact1465) (dec_false fact1467) (dec_true fact1469) (dec_false fact1471) (dec_false fact1472) (dec_true fact1474) (dec_true fact1476) (dec_true fact1478) (dec_false fact1480) (dec_false fact1482) (dec_false fact1484) (dec_false fact1488) (dec_false fact1490) (dec_false fact1492) (dec_true fact1494) (dec_false fact1496) (dec_true fact1498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow775 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1500, realises775⟩
-- 00000000101111000000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness778 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1447, fact1449, fact1453, fact1456, fact1458, fact1461, fact1464, fact1466, fact1468, fact1470, fact1501, fact1473, fact1475, fact1477, fact1479, fact1481, fact1483, fact1487, fact1489, fact1491, fact1493, fact1495, fact1497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises778 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  Core.mk_realises 5258496 (dec_false fact1447) (dec_false fact1449) (dec_false fact1453) (dec_false fact1456) (dec_false fact1458) (dec_false fact1461) (dec_false fact1464) (dec_false fact1466) (dec_true fact1468) (dec_false fact1470) (dec_true fact1501) (dec_true fact1473) (dec_true fact1475) (dec_true fact1477) (dec_false fact1479) (dec_false fact1481) (dec_false fact1483) (dec_false fact1487) (dec_false fact1489) (dec_false fact1491) (dec_true fact1493) (dec_false fact1495) (dec_true fact1497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow778 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1499, realises778⟩
-- 00000000100111100000101: sum(poset-two-zeros, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness802 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1502, fact1503, fact1504, fact1505, fact1507, fact1509, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1528⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises802 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  Core.mk_realises 5273856 (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1507) (dec_false fact1509) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_true fact1516) (dec_true fact1517) (dec_true fact1518) (dec_true fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_true fact1525) (dec_false fact1526) (dec_true fact1528)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow802 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1529, realises802⟩
-- 00000000111111100000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness806 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises806 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  Core.mk_realises 5275392 (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542) (dec_true fact1543) (dec_true fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_false fact1551) (dec_true fact1552)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow806 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1553, realises806⟩
-- 10000001111111100000101: sum(poset-two-zeros, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness808 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises808 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  Core.mk_realises 5275521 (dec_true fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_true fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_false fact1575) (dec_true fact1576)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow808 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1577, realises808⟩
-- 00000000100111010000101: sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness844 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1578, fact1580, fact1582, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1599, fact1601, fact1602, fact1603, fact1604, fact1605⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises844 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  Core.mk_realises 5290240 (dec_false fact1578) (dec_false fact1580) (dec_false fact1582) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_true fact1589) (dec_false fact1590) (dec_false fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_false fact1595) (dec_true fact1596) (dec_false fact1597) (dec_false fact1599) (dec_false fact1601) (dec_false fact1602) (dec_true fact1603) (dec_false fact1604) (dec_true fact1605)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow844 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1606, realises844⟩
-- 00000000101111010000101: sum(unit-interval-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness847 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises847 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  Core.mk_realises 5291264 (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_true fact1615) (dec_false fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619) (dec_true fact1620) (dec_false fact1621) (dec_true fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_false fact1628) (dec_true fact1629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow847 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1630, realises847⟩
-- 00000000111111110000101: sum(power-nat-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness873 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises873 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  Core.mk_realises 5308160 (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_true fact1639) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644) (dec_true fact1645) (dec_true fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_true fact1651) (dec_false fact1652) (dec_true fact1653)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow873 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1654, realises873⟩
-- 10000000000111111000101: closed-extension(product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness878 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1655, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises878 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  Core.mk_realises 5371905 (dec_true fact1655) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_true fact1667) (dec_true fact1668) (dec_true fact1669) (dec_true fact1670) (dec_true fact1671) (dec_true fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_true fact1676) (dec_false fact1677) (dec_true fact1678)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow878 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1679, realises878⟩
-- 00000000100111111000101: sum(two-chains-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness879 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact550, fact1579, fact1581, fact1583, fact1506, fact1508, fact1510, fact558, fact561, fact563, fact565, fact567, fact569, fact571, fact573, fact576, fact578, fact1598, fact1600, fact582, fact584, fact586, fact1527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises879 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  Core.mk_realises 5372160 (dec_false fact550) (dec_false fact1579) (dec_false fact1581) (dec_false fact1583) (dec_false fact1506) (dec_false fact1508) (dec_false fact1510) (dec_false fact558) (dec_true fact561) (dec_false fact563) (dec_false fact565) (dec_true fact567) (dec_true fact569) (dec_true fact571) (dec_true fact573) (dec_true fact576) (dec_true fact578) (dec_false fact1598) (dec_false fact1600) (dec_false fact582) (dec_true fact584) (dec_false fact586) (dec_true fact1527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow879 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact589, realises879⟩
-- 00000000111111111000101: sum(nat-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness882 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises882 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  Core.mk_realises 5373696 (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_true fact1688) (dec_true fact1689) (dec_true fact1690) (dec_true fact1691) (dec_true fact1692) (dec_true fact1693) (dec_true fact1694) (dec_true fact1695) (dec_true fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_true fact1700) (dec_false fact1701) (dec_true fact1702)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow882 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1703, realises882⟩
-- 10000001111111111000101: omega-one-two-copies-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness883 : (TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := ⟨fact541, fact543, fact1452, fact1455, fact490, fact1460, fact1463, fact506, fact560, fact604, fact607, fact508, fact512, fact507, fact517, fact575, fact511, fact1486, fact1451, fact526, fact529, fact533, fact678⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises883 : Core.studyRow (TopologyByExample.OmegaOneTwoCopiesAlexSpace) = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  Core.mk_realises 5373825 (dec_true fact541) (dec_false fact543) (dec_false fact1452) (dec_false fact1455) (dec_false fact490) (dec_false fact1460) (dec_false fact1463) (dec_true fact506) (dec_true fact560) (dec_true fact604) (dec_true fact607) (dec_true fact508) (dec_true fact512) (dec_true fact507) (dec_true fact517) (dec_true fact575) (dec_true fact511) (dec_false fact1486) (dec_false fact1451) (dec_false fact526) (dec_true fact529) (dec_false fact533) (dec_true fact678)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow883 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOneTwoCopiesAlexSpace), inferInstance, fact538, realises883⟩
-- 00000000000101010001000: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1124 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared03.fact1832, fact1705, fact1706, fact1707, Shared03.fact1829, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, Shared03.fact1823, fact1716, fact1721, fact1723, fact1727, fact1730, fact1731, fact1732, Shared03.fact1826, fact1733, fact1734, fact1735⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1124 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (567296 : Nat).testBit i.val) :=
  Core.mk_realises 567296 (dec_false Shared03.fact1832) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false Shared03.fact1829) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_true Shared03.fact1823) (dec_false fact1716) (dec_true fact1721) (dec_false fact1723) (dec_true fact1727) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_true Shared03.fact1826) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (567296 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact1835, realises1124⟩
-- 00000000000101010001110: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1125 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1761, fact1766, fact1767⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1125 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  Core.mk_realises 3713024 (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_true fact1747) (dec_false fact1748) (dec_true fact1749) (dec_false fact1750) (dec_true fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_true fact1755) (dec_true fact1761) (dec_true fact1766) (dec_false fact1767)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1768, realises1125⟩
-- 00000000000101010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1126 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) := ⟨fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1783, fact1784, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1801⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1126 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)) = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  Core.mk_realises 7907328 (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1783) (dec_false fact1784) (dec_false fact1787) (dec_true fact1788) (dec_false fact1789) (dec_true fact1790) (dec_false fact1791) (dec_true fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_true fact1796) (dec_true fact1797) (dec_true fact1798) (dec_true fact1801)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)), inferInstance, fact1802, realises1126⟩
-- 00000000000111010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1132 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) := ⟨fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1132 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)) = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  Core.mk_realises 7911424 (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_false fact1811) (dec_false fact1812) (dec_false fact1813) (dec_true fact1814) (dec_true fact1816) (dec_true fact1817) (dec_false fact1818) (dec_true fact1819) (dec_false fact1820) (dec_false fact1821) (dec_false fact1822) (dec_true fact1823) (dec_true fact1824) (dec_true fact1825) (dec_true fact1826)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)), inferInstance, fact1827, realises1132⟩
-- 00000000100000010000100: sum(omega-one-two-copies-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1135 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1849, fact1850⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1135 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (1081600 : Nat).testBit i.val) :=
  Core.mk_realises 1081600 (dec_false fact1828) (dec_false fact1829) (dec_false fact1830) (dec_false fact1831) (dec_false fact1832) (dec_false fact1833) (dec_false fact1834) (dec_false fact1835) (dec_true fact1836) (dec_false fact1837) (dec_false fact1838) (dec_false fact1839) (dec_false fact1840) (dec_false fact1841) (dec_false fact1842) (dec_true fact1843) (dec_false fact1844) (dec_false fact1845) (dec_false fact1846) (dec_false fact1847) (dec_true fact1848) (dec_false fact1849) (dec_false fact1850)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1851, realises1135⟩
-- 00000000000101000001000: sum(sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1142 : (¬(TopologyByExample.TDSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨Shared03.fact1833, Shared03.fact1837, fact1852, fact1853, Shared03.fact1830, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, Shared03.fact1824, fact1860, fact1861, fact1862, fact1863, fact1864, fact1865, fact1866, Shared03.fact1827, fact1867, fact1868, fact1869⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1142 : Core.studyRow ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (534528 : Nat).testBit i.val) :=
  Core.mk_realises 534528 (dec_false Shared03.fact1833) (dec_false Shared03.fact1837) (dec_false fact1852) (dec_false fact1853) (dec_false Shared03.fact1830) (dec_false fact1854) (dec_false fact1855) (dec_false fact1856) (dec_false fact1857) (dec_false fact1858) (dec_false fact1859) (dec_true Shared03.fact1824) (dec_false fact1860) (dec_true fact1861) (dec_false fact1862) (dec_false fact1863) (dec_false fact1864) (dec_false fact1865) (dec_false fact1866) (dec_true Shared03.fact1827) (dec_false fact1867) (dec_false fact1868) (dec_false fact1869)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (534528 : Nat).testBit i.val) :=
  ⟨((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, Shared03.fact1836, realises1142⟩
-- 00000000000101010001001: sum(closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1145 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) := ⟨fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885, fact1886, fact1887, fact1888, fact1889, fact1890, fact1891, fact1892⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1145 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  Core.mk_realises 4761600 (dec_false fact1870) (dec_false fact1871) (dec_false fact1872) (dec_false fact1873) (dec_false fact1874) (dec_false fact1875) (dec_false fact1876) (dec_false fact1877) (dec_false fact1878) (dec_false fact1879) (dec_false fact1880) (dec_true fact1881) (dec_false fact1882) (dec_true fact1883) (dec_false fact1884) (dec_true fact1885) (dec_false fact1886) (dec_false fact1887) (dec_false fact1888) (dec_true fact1889) (dec_false fact1890) (dec_false fact1891) (dec_true fact1892)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))), inferInstance, fact1893, realises1145⟩
-- 00000000000111010001001: sum(closed-extension(sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1147 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) := ⟨fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907, fact1908, fact1909, fact1910, fact1911, fact1912, fact1913, fact1914, fact1915, fact1916⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1147 : Core.studyRow ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  Core.mk_realises 4765696 (dec_false fact1894) (dec_false fact1895) (dec_false fact1896) (dec_false fact1897) (dec_false fact1898) (dec_false fact1899) (dec_false fact1900) (dec_false fact1901) (dec_false fact1902) (dec_false fact1903) (dec_false fact1904) (dec_true fact1905) (dec_true fact1906) (dec_true fact1907) (dec_false fact1908) (dec_true fact1909) (dec_false fact1910) (dec_false fact1911) (dec_false fact1912) (dec_true fact1913) (dec_false fact1914) (dec_false fact1915) (dec_true fact1916)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))), inferInstance, fact1917, realises1147⟩
-- 00000000100000000000100: sum(sum(omega-one-two-copies-alexandrov, smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1154 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1918, fact1919, fact1920, fact1921, fact1922, fact1923, fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930, fact1931, fact1932, fact1933, fact1934, fact1935, fact1936, fact1937, fact1938, fact1939, fact1940⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1154 : Core.studyRow (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (1048832 : Nat).testBit i.val) :=
  Core.mk_realises 1048832 (dec_false fact1918) (dec_false fact1919) (dec_false fact1920) (dec_false fact1921) (dec_false fact1922) (dec_false fact1923) (dec_false fact1924) (dec_false fact1925) (dec_true fact1926) (dec_false fact1927) (dec_false fact1928) (dec_false fact1929) (dec_false fact1930) (dec_false fact1931) (dec_false fact1932) (dec_false fact1933) (dec_false fact1934) (dec_false fact1935) (dec_false fact1936) (dec_false fact1937) (dec_true fact1938) (dec_false fact1939) (dec_false fact1940)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1941, realises1154⟩
-- 00000000100010000000101: sum(sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1161 : (¬(TopologyByExample.TDSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (BaireSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1942, fact1943, fact1944, fact1945, fact1946, fact1947, fact1948, fact1949, fact1950, fact1951, fact1952, fact1953, fact1954, fact1955, fact1956, fact1957, fact1958, fact1959, fact1960, fact1961, fact1962, fact1963, fact1964⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1161 : Core.studyRow (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (5247232 : Nat).testBit i.val) :=
  Core.mk_realises 5247232 (dec_false fact1942) (dec_false fact1943) (dec_false fact1944) (dec_false fact1945) (dec_false fact1946) (dec_false fact1947) (dec_false fact1948) (dec_false fact1949) (dec_true fact1950) (dec_false fact1951) (dec_false fact1952) (dec_false fact1953) (dec_true fact1954) (dec_false fact1955) (dec_false fact1956) (dec_false fact1957) (dec_false fact1958) (dec_false fact1959) (dec_false fact1960) (dec_false fact1961) (dec_true fact1962) (dec_false fact1963) (dec_true fact1964)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247232 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1965, realises1161⟩
-- 00000000100010010000101: sum(sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov)), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1165 : (¬(TopologyByExample.TDSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (BaireSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1966, fact1967, fact1968, fact1969, fact1970, fact1971, fact1972, fact1973, fact1974, fact1975, fact1976, fact1977, fact1978, fact1979, fact1980, fact1981, fact1982, fact1983, fact1984, fact1985, fact1986, fact1987, fact1988⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1165 : Core.studyRow (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (5280000 : Nat).testBit i.val) :=
  Core.mk_realises 5280000 (dec_false fact1966) (dec_false fact1967) (dec_false fact1968) (dec_false fact1969) (dec_false fact1970) (dec_false fact1971) (dec_false fact1972) (dec_false fact1973) (dec_true fact1974) (dec_false fact1975) (dec_false fact1976) (dec_false fact1977) (dec_true fact1978) (dec_false fact1979) (dec_false fact1980) (dec_true fact1981) (dec_false fact1982) (dec_false fact1983) (dec_false fact1984) (dec_false fact1985) (dec_true fact1986) (dec_false fact1987) (dec_true fact1988)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5280000 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1989, realises1165⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
