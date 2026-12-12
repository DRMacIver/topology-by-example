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
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpcSequentialFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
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
import TopologyByExample.Theorems.DensePointMetacompact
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
import TopologyByExample.Theorems.ParticularPointTopologies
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
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private noncomputable abbrev sp5 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp7 := (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp8 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp9 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp10 := (OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp11 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp12 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp13 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp14 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp15 := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp16 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp17 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp18 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp20 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp21 := (ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp22 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp23 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp24 := (CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp26 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp27 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp28 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp29 := (OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp30 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)
private noncomputable abbrev sp31 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp32 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp35 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp36 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp37 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)
private noncomputable abbrev sp38 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp39 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp40 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp41 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp42 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp43 := (OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp44 := (OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp45 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp46 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp47 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp48 := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp49 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp50 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp51 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp52 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp53 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp56 := (OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp57 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp58 := (CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp59 := (OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp60 := TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)
private noncomputable abbrev sp61 := (ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp62 := (OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp63 := (OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp64 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp65 := (TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp66 := (OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp67 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp68 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp69 := (ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp70 := TopologyByExample.OpenExtension (OnePoint ℚ)
private noncomputable abbrev sp71 := TopologyByExample.ClosedExtension (ℝ × ℝ)
private noncomputable abbrev sp72 := OnePoint TopologyByExample.SequentialFan
private noncomputable abbrev sp73 := TopologyByExample.OpenExtension (ℝ × ℝ)
private noncomputable abbrev sp74 := OnePoint TopologyByExample.ArensFort
private noncomputable abbrev sp75 := (OnePoint ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp76 := (OnePoint ℚ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp44) :=
  propLogic66 _ _ _ Shared01.fact735 Shared03.fact1412 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact1 : ¬(T1Space (sp44)) :=
  propLogic12 _ _ _ Shared03.fact1417 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic12 _ _ _ Shared00.fact1231 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact3 : ¬(T2Space (sp44)) :=
  propLogic19 _ _ _ Shared01.fact740 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic12 _ _ _ Shared03.fact1403 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic12 _ _ _ Shared01.fact213 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic12 _ _ _ Shared01.fact203 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic19 _ _ _ Shared01.fact707 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact736 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact712 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact711 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace (sp44) :=
  propLogic66 _ _ _ Shared01.fact719 Shared02.fact1392 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic12 _ _ _ Shared01.fact155 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact742 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact18 : ¬(Finite (sp44)) :=
  propLogic19 _ _ _ Shared01.fact731 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(Countable (sp44)) :=
  propLogic12 _ _ _ Shared01.fact175 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp44)) :=
  propLogic19 _ _ _ Shared01.fact706 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp44)) :=
  propLogic19 _ _ _ Shared01.fact737 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact22 : ¬(BaireSpace (sp44)) :=
  propLogic19 _ _ _ Shared01.fact718 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact23 : T0Space (sp44) :=
  propLogic66 _ _ _ Shared01.fact739 Shared03.fact1415 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp41) :=
  propLogic37 _ _ _ Shared01.fact735 Shared01.fact1035 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact25 : ¬(T1Space (sp41)) :=
  propLogic36 _ _ _ Shared01.fact1038 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic36 _ _ _ Shared01.fact1031 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact27 : ¬(T2Space (sp41)) :=
  propLogic34 _ _ _ Shared01.fact740 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp41) :=
  propLogic37 _ _ _ Shared01.fact728 Shared01.fact1029 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic36 _ _ _ Shared01.fact1040 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic36 _ _ _ Shared01.fact1033 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic34 _ _ _ Shared01.fact707 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact736 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact712 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact711 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact36 : CompactSpace (sp41) :=
  propLogic37 _ _ _ Shared01.fact719 Shared01.fact1024 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic36 _ _ _ Shared01.fact1023 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact742 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact42 : ¬(Finite (sp41)) :=
  propLogic34 _ _ _ Shared01.fact731 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact43 : ¬(Countable (sp41)) :=
  propLogic36 _ _ _ Shared01.fact1028 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp41)) :=
  propLogic34 _ _ _ Shared01.fact706 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp41)) :=
  propLogic34 _ _ _ Shared01.fact737 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact46 : ¬(BaireSpace (sp41)) :=
  propLogic34 _ _ _ Shared01.fact718 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact47 : T0Space (sp41) :=
  propLogic37 _ _ _ Shared01.fact739 Shared01.fact1036 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp47) :=
  propLogic37 _ _ _ Shared01.fact735 Shared02.fact418 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact49 : T1Space (sp47) :=
  propLogic37 _ _ _ Shared01.fact727 Shared00.fact1049 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic36 _ _ _ Shared00.fact1040 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact51 : ¬(T2Space (sp47)) :=
  propLogic34 _ _ _ Shared01.fact740 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact52 : TopologyByExample.DSpace (sp47) :=
  propLogic37 _ _ _ Shared01.fact728 Shared02.fact384 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic36 _ _ _ Shared02.fact430 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic36 _ _ _ Shared02.fact412 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact55 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic34 _ _ _ Shared01.fact707 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic34 _ _ _ Shared01.fact736 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic34 _ _ _ Shared01.fact712 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic34 _ _ _ Shared01.fact711 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact59 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic34 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact60 : CompactSpace (sp47) :=
  propLogic37 _ _ _ Shared01.fact719 Shared00.fact1033 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact61 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic34 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact62 : ¬(PrespectralSpace (sp47)) :=
  propLogic34 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact63 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic36 _ _ _ Shared02.fact350 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic34 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic34 _ _ _ Shared01.fact742 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact66 : ¬(Finite (sp47)) :=
  propLogic34 _ _ _ Shared01.fact731 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact67 : ¬(Countable (sp47)) :=
  propLogic36 _ _ _ Shared00.fact1036 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact68 : ¬(FirstCountableTopology (sp47)) :=
  propLogic34 _ _ _ Shared01.fact706 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact69 : ¬(SecondCountableTopology (sp47)) :=
  propLogic34 _ _ _ Shared01.fact737 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact70 : ¬(BaireSpace (sp47)) :=
  propLogic34 _ _ _ Shared01.fact718 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact71 : T0Space (sp47) :=
  propLogic37 _ _ _ Shared01.fact739 Shared02.fact425 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact72 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic34 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact73 : ¬(T1Space (sp28)) :=
  propLogic34 _ _ _ Shared03.fact950 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1164 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact75 : ¬(T2Space (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1177 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact76 : TopologyByExample.DSpace (sp28) :=
  propLogic37 _ _ _ Shared03.fact937 Shared01.fact1159 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact77 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic37 _ _ _ Shared03.fact877 Shared01.fact1180 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact78 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic105 _ _ _ _ _ _ _ _ _ _ Shared03.fact167 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact79 : TopologyByExample.SoberSpace (sp62) :=
  propLogic6 _ _ _ fact78 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact80 : TopologyByExample.SoberSpace (sp28) :=
  propLogic37 _ _ _ Shared03.fact876 fact79 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact81 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1144 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact82 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1169 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact83 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1147 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact84 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1149 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact85 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1155 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact86 : CompactSpace (sp28) :=
  propLogic37 _ _ _ Shared03.fact884 Shared01.fact1153 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact87 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1165 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact88 : ¬(PrespectralSpace (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1154 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact89 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1151 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact90 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1167 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact91 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1181 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact92 : ¬(Finite (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1161 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact93 : ¬(Countable (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1157 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact94 : ¬(FirstCountableTopology (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1162 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact95 : ¬(SecondCountableTopology (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1170 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact96 : ¬(BaireSpace (sp28)) :=
  propLogic36 _ _ _ Shared01.fact1148 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact97 : T0Space (sp28) :=
  propLogic37 _ _ _ Shared03.fact914 Shared01.fact1174 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp62)))
private theorem fact98 : TopologyByExample.TDSpace (sp34) :=
  propLogic18 _ _ Shared01.fact1172 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition99 : Nonempty (OnePoint ℚ) := by
  have h201 : Nonempty (OnePoint ℚ) := inferInstance
  exact h201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition100 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h203 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition101 : Nonempty (sp62) := by
  have h202 : Nonempty (OnePoint ℚ) := condition99
  let : Nonempty (OnePoint ℚ) := h202
  have h204 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h204
  have h200 : Nonempty (sp62) := inferInstance
  exact h200
private theorem fact102 : ¬(T1Space (sp34)) :=
  have _h205 : Nonempty (sp62) := condition101
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h208 : Nonempty (sp62) := condition101
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact104 : ¬(T2Space (sp34)) :=
  have _h211 : Nonempty (sp62) := condition101
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact105 : TopologyByExample.DSpace (sp34) :=
  propLogic18 _ _ Shared01.fact1159 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact106 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic18 _ _ Shared01.fact1180 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact107 : TopologyByExample.SoberSpace (sp34) :=
  propLogic18 _ _ fact79 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact108 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic14 _ _ Shared01.fact1144 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact109 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic14 _ _ Shared01.fact1169 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact110 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic14 _ _ Shared01.fact1147 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact111 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic14 _ _ Shared01.fact1149 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic14 _ _ Shared01.fact1155 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact113 : CompactSpace (sp34) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact114 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic14 _ _ Shared01.fact1165 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact115 : ¬(PrespectralSpace (sp34)) :=
  propLogic14 _ _ Shared01.fact1154 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact116 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic14 _ _ Shared01.fact1151 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic14 _ _ Shared01.fact1167 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h240 : Nonempty (sp62) := condition101
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact119 : ¬(Finite (sp34)) :=
  propLogic14 _ _ Shared01.fact1161 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact120 : ¬(Countable (sp34)) :=
  propLogic14 _ _ Shared01.fact1157 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact121 : ¬(FirstCountableTopology (sp34)) :=
  propLogic14 _ _ Shared01.fact1162 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact122 : ¬(SecondCountableTopology (sp34)) :=
  propLogic14 _ _ Shared01.fact1170 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact123 : ¬(BaireSpace (sp34)) :=
  propLogic14 _ _ Shared01.fact1148 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact124 : T0Space (sp34) :=
  propLogic18 _ _ Shared01.fact1174 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact125 : TopologyByExample.TDSpace (sp25) :=
  propLogic83 _ _ _ Shared03.fact1587 Shared02.fact762 («conditional_rule.sum-t-d» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact126 : TopologyByExample.TDSpace (sp21) :=
  propLogic37 _ _ _ Shared03.fact1608 fact125 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact127 : T1Space (sp25) :=
  propLogic83 _ _ _ Shared03.fact1561 Shared02.fact726 («conditional_rule.sum-t1» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact128 : T1Space (sp21) :=
  propLogic37 _ _ _ Shared02.fact930 fact127 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact129 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic35 _ _ _ Shared03.fact1576 («conditional_rule.sum-kc-space» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact130 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic36 _ _ _ fact129 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact131 : ¬(T2Space (sp25)) :=
  propLogic38 _ _ _ Shared01.fact597 («conditional_rule.sum-t2» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact132 : ¬(T2Space (sp21)) :=
  propLogic36 _ _ _ fact131 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact133 : TopologyByExample.DSpace (sp25) :=
  propLogic83 _ _ _ Shared03.fact1562 Shared02.fact745 («conditional_rule.sum-d-space» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact134 : TopologyByExample.DSpace (sp21) :=
  propLogic37 _ _ _ Shared03.fact1605 fact133 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact135 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic83 _ _ _ Shared03.fact1597 Shared02.fact768 («conditional_rule.sum-well-filtered» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact136 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic37 _ _ _ Shared02.fact931 fact135 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact137 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact760 («conditional_rule.sum-sober» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact138 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic36 _ _ _ fact137 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact139 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic34 _ _ _ Shared02.fact329 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact140 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic34 _ _ _ Shared02.fact403 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact141 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic34 _ _ _ Shared02.fact338 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact142 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic34 _ _ _ Shared02.fact344 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact143 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact747 («conditional_rule.sum-core-compact» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact144 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic36 _ _ _ fact143 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact145 : ¬(CompactSpace (sp21)) :=
  propLogic34 _ _ _ Shared02.fact353 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact146 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact746 («conditional_rule.sum-locally-compact» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact147 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic36 _ _ _ fact146 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact148 : ¬(PrespectralSpace (sp21)) :=
  propLogic34 _ _ _ Shared02.fact356 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact149 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic83 _ _ _ Shared03.fact1543 Shared02.fact744 («conditional_rule.sum-coherent» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact150 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic37 _ _ _ Shared02.fact922 fact149 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact151 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic34 _ _ _ Shared02.fact399 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact152 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic34 _ _ _ Shared02.fact932 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact153 : ¬(Finite (sp21)) :=
  propLogic34 _ _ _ Shared02.fact388 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact154 : ¬(Countable (sp21)) :=
  propLogic34 _ _ _ Shared02.fact375 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact155 : ¬(FirstCountableTopology (sp25)) :=
  propLogic38 _ _ _ Shared02.fact753 («conditional_rule.sum-first-countable» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact156 : ¬(FirstCountableTopology (sp21)) :=
  propLogic36 _ _ _ fact155 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact157 : ¬(SecondCountableTopology (sp25)) :=
  propLogic38 _ _ _ Shared02.fact758 («conditional_rule.sum-second-countable» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact158 : ¬(SecondCountableTopology (sp21)) :=
  propLogic36 _ _ _ fact157 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact159 : ¬(BaireSpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact736 («conditional_rule.sum-baire» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact160 : ¬(BaireSpace (sp21)) :=
  propLogic36 _ _ _ fact159 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact161 : T0Space (sp25) :=
  propLogic83 _ _ _ Shared03.fact1591 Shared02.fact764 («conditional_rule.sum-t0» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact162 : T0Space (sp21) :=
  propLogic37 _ _ _ Shared03.fact1612 fact161 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp25)))
private theorem fact163 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared03.fact1608 Shared01.fact735 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact164 : T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared02.fact930 Shared01.fact727 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact165 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic137 _ _ _ _ _ _ _ _ _ _ Shared03.fact167 Shared03.fact1126 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact166 : TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared02.fact921 fact165 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact167 : ¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact740 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact168 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared03.fact1605 Shared01.fact728 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact169 : TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared02.fact931 Shared01.fact741 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact170 : TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared02.fact929 fact78 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact171 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact707 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact172 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact736 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact173 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact712 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact174 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact711 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact175 : ¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact176 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic19 _ _ _ Shared02.fact353 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact177 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact178 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact179 : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogic56 _ _ _ _ _ _ _ _ _ _ Shared03.fact167 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
private theorem fact180 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared02.fact922 fact179 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact181 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact182 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact742 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact183 : ¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact731 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact184 : ¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic19 _ _ _ Shared02.fact375 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact185 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact706 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact186 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact737 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact187 : ¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact718 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact188 : T0Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared03.fact1612 Shared01.fact739 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact189 : TopologyByExample.TDSpace (sp56) :=
  propLogic83 _ _ _ Shared01.fact735 Shared03.fact1806 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact190 : ¬(T1Space (sp56)) :=
  propLogic38 _ _ _ Shared03.fact916 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact191 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic38 _ _ _ Shared03.fact904 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact192 : ¬(T2Space (sp56)) :=
  propLogic38 _ _ _ Shared03.fact918 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact193 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic38 _ _ _ Shared03.fact896 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact194 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic38 _ _ _ Shared03.fact903 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact195 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic38 _ _ _ Shared03.fact910 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact196 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic35 _ _ _ Shared01.fact707 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact197 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic38 _ _ _ Shared03.fact898 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact198 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic35 _ _ _ Shared01.fact712 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact199 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic35 _ _ _ Shared01.fact711 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact200 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic35 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact201 : CompactSpace (sp56) :=
  propLogic83 _ _ _ Shared01.fact719 Shared03.fact883 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact202 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic35 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact203 : ¬(PrespectralSpace (sp56)) :=
  propLogic35 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact204 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic83 _ _ _ fact179 Shared02.fact439 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact205 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic35 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact206 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic38 _ _ _ Shared03.fact923 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact207 : ¬(Finite (sp56)) :=
  propLogic38 _ _ _ Shared03.fact899 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact208 : ¬(Countable (sp56)) :=
  propLogic38 _ _ _ Shared03.fact894 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact209 : ¬(FirstCountableTopology (sp56)) :=
  propLogic35 _ _ _ Shared01.fact706 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact210 : ¬(SecondCountableTopology (sp56)) :=
  propLogic38 _ _ _ Shared03.fact908 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact211 : ¬(BaireSpace (sp56)) :=
  propLogic35 _ _ _ Shared01.fact718 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact212 : T0Space (sp56) :=
  propLogic83 _ _ _ Shared01.fact739 Shared03.fact902 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact213 : TopologyByExample.TDSpace (sp76) :=
  propLogic66 _ _ _ Shared01.fact735 Shared03.fact436 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact214 : T1Space (sp76) :=
  propLogic66 _ _ _ Shared01.fact727 Shared03.fact417 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact215 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic12 _ _ _ Shared03.fact435 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact216 : ¬(T2Space (sp76)) :=
  propLogic12 _ _ _ Shared03.fact439 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact217 : TopologyByExample.DSpace (sp76) :=
  propLogic66 _ _ _ Shared01.fact728 Shared03.fact418 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact218 : ¬(TopologyByExample.WellFilteredSpace (sp76)) :=
  propLogic12 _ _ _ Shared03.fact419 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact219 : ¬(TopologyByExample.SoberSpace (sp76)) :=
  propLogic12 _ _ _ Shared03.fact420 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact220 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic12 _ _ _ Shared03.fact416 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact221 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic12 _ _ _ Shared03.fact437 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact222 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic12 _ _ _ Shared03.fact422 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact223 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic12 _ _ _ Shared03.fact421 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact224 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  propLogic19 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact225 : CompactSpace (sp76) :=
  propLogic66 _ _ _ Shared01.fact719 Shared03.fact426 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact226 : ¬(LocallyCompactSpace (sp76)) :=
  propLogic19 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact227 : ¬(PrespectralSpace (sp76)) :=
  propLogic19 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact228 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic66 _ _ _ fact179 Shared03.fact425 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact229 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic19 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact230 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic12 _ _ _ Shared03.fact441 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact231 : ¬(Finite (sp76)) :=
  propLogic12 _ _ _ Shared03.fact434 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact232 : ¬(Countable (sp76)) :=
  propLogic12 _ _ _ Shared03.fact432 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact233 : ¬(FirstCountableTopology (sp76)) :=
  propLogic12 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact234 : ¬(SecondCountableTopology (sp76)) :=
  propLogic12 _ _ _ Shared03.fact433 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact235 : ¬(BaireSpace (sp76)) :=
  propLogic19 _ _ _ Shared01.fact718 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact236 : T0Space (sp76) :=
  propLogic66 _ _ _ Shared01.fact739 Shared03.fact438 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact237 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic19 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact238 : ¬(T1Space (sp67)) :=
  propLogic19 _ _ _ Shared03.fact950 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact239 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic19 _ _ _ Shared02.fact1249 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact240 : ¬(T2Space (sp67)) :=
  propLogic12 _ _ _ Shared01.fact740 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact241 : TopologyByExample.DSpace (sp67) :=
  propLogic66 _ _ _ Shared03.fact937 Shared01.fact728 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact242 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic66 _ _ _ Shared03.fact877 Shared01.fact741 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact243 : TopologyByExample.SoberSpace (sp67) :=
  propLogic66 _ _ _ Shared03.fact876 fact78 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact244 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic12 _ _ _ Shared01.fact707 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact245 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic12 _ _ _ Shared01.fact736 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact246 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic12 _ _ _ Shared01.fact712 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact247 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic12 _ _ _ Shared01.fact711 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact248 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic12 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact249 : CompactSpace (sp67) :=
  propLogic66 _ _ _ Shared03.fact884 Shared01.fact719 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact250 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic12 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact251 : ¬(PrespectralSpace (sp67)) :=
  propLogic12 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact252 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic66 _ _ _ Shared02.fact1342 fact179 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact253 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic12 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact254 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic12 _ _ _ Shared01.fact742 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact255 : ¬(Finite (sp67)) :=
  propLogic12 _ _ _ Shared01.fact731 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact256 : ¬(Countable (sp67)) :=
  propLogic19 _ _ _ Shared03.fact935 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact257 : ¬(FirstCountableTopology (sp67)) :=
  propLogic12 _ _ _ Shared01.fact706 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact258 : ¬(SecondCountableTopology (sp67)) :=
  propLogic12 _ _ _ Shared01.fact737 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact259 : ¬(BaireSpace (sp67)) :=
  propLogic12 _ _ _ Shared01.fact718 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact260 : T0Space (sp67) :=
  propLogic66 _ _ _ Shared03.fact914 Shared01.fact739 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact261 : TopologyByExample.TDSpace (sp61) :=
  propLogic66 _ _ _ Shared03.fact1608 Shared03.fact812 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact262 : T1Space (sp61) :=
  propLogic66 _ _ _ Shared02.fact930 Shared03.fact351 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact263 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic12 _ _ _ Shared03.fact808 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact264 : ¬(T2Space (sp61)) :=
  propLogic12 _ _ _ Shared03.fact816 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact265 : TopologyByExample.DSpace (sp61) :=
  propLogic66 _ _ _ Shared03.fact1605 Shared03.fact805 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact266 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic12 _ _ _ Shared03.fact340 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact267 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic12 _ _ _ Shared03.fact341 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact268 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic12 _ _ _ Shared03.fact265 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact269 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic12 _ _ _ Shared03.fact332 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact270 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic12 _ _ _ Shared03.fact271 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact271 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic12 _ _ _ Shared03.fact270 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact272 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic66 _ _ _ Shared03.fact1602 Shared03.fact301 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact273 : ¬(CompactSpace (sp61)) :=
  propLogic19 _ _ _ Shared02.fact353 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact274 : LocallyCompactSpace (sp61) :=
  propLogic66 _ _ _ Shared02.fact926 Shared03.fact300 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact275 : ¬(PrespectralSpace (sp61)) :=
  propLogic19 _ _ _ Shared02.fact356 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact276 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic66 _ _ _ Shared02.fact922 Shared02.fact700 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact277 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic19 _ _ _ Shared02.fact399 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact278 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic12 _ _ _ Shared03.fact820 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact279 : ¬(Finite (sp61)) :=
  propLogic12 _ _ _ Shared03.fact314 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact280 : ¬(Countable (sp61)) :=
  propLogic19 _ _ _ Shared02.fact375 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact281 : ¬(FirstCountableTopology (sp61)) :=
  propLogic12 _ _ _ Shared03.fact264 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact282 : ¬(SecondCountableTopology (sp61)) :=
  propLogic12 _ _ _ Shared03.fact336 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact283 : ¬(BaireSpace (sp61)) :=
  propLogic12 _ _ _ Shared03.fact799 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact284 : T0Space (sp61) :=
  propLogic66 _ _ _ Shared03.fact1612 Shared03.fact352 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact285 : TopologyByExample.TDSpace (sp33) :=
  propLogic18 _ _ fact261 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition286 : Nonempty ℝ := by
  have h579 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition287 : Nonempty (ℝ × ℝ) := by
  have h580 : Nonempty ℝ := condition286
  let : Nonempty ℝ := h580
  have h581 : Nonempty ℝ := condition286
  let : Nonempty ℝ := h581
  have h578 : Nonempty (ℝ × ℝ) := inferInstance
  exact h578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition288 : Nonempty (sp61) := by
  have h582 : Nonempty (ℝ × ℝ) := condition287
  let : Nonempty (ℝ × ℝ) := h582
  have h577 : Nonempty (sp61) := inferInstance
  exact h577
private theorem fact289 : ¬(T1Space (sp33)) :=
  have _h583 : Nonempty (sp61) := condition288
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact290 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h586 : Nonempty (sp61) := condition288
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact291 : ¬(T2Space (sp33)) :=
  have _h589 : Nonempty (sp61) := condition288
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact292 : TopologyByExample.DSpace (sp33) :=
  propLogic18 _ _ fact265 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact293 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic14 _ _ fact266 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact294 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic14 _ _ fact267 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact295 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic14 _ _ fact268 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact296 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic14 _ _ fact269 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact297 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic14 _ _ fact270 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact298 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic14 _ _ fact271 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact299 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic18 _ _ fact272 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact300 : CompactSpace (sp33) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact301 : LocallyCompactSpace (sp33) :=
  propLogic18 _ _ fact274 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact302 : ¬(PrespectralSpace (sp33)) :=
  propLogic14 _ _ fact275 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact303 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic18 _ _ fact276 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact304 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic14 _ _ fact277 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact305 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h618 : Nonempty (sp61) := condition288
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact306 : ¬(Finite (sp33)) :=
  propLogic14 _ _ fact279 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact307 : ¬(Countable (sp33)) :=
  propLogic14 _ _ fact280 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact308 : ¬(FirstCountableTopology (sp33)) :=
  propLogic14 _ _ fact281 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact309 : ¬(SecondCountableTopology (sp33)) :=
  propLogic14 _ _ fact282 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact310 : ¬(BaireSpace (sp33)) :=
  propLogic14 _ _ fact283 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact311 : T0Space (sp33) :=
  propLogic18 _ _ fact284 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact312 : TopologyByExample.TDSpace (sp35) :=
  propLogic66 _ _ _ Shared01.fact735 Shared02.fact1296 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact313 : ¬(T1Space (sp35)) :=
  propLogic12 _ _ _ Shared02.fact1299 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact314 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic12 _ _ _ Shared02.fact1290 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact315 : ¬(T2Space (sp35)) :=
  propLogic19 _ _ _ Shared01.fact740 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact316 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic12 _ _ _ Shared02.fact1285 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact317 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic12 _ _ _ Shared02.fact1302 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic12 _ _ _ Shared02.fact1295 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic19 _ _ _ Shared01.fact707 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact320 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact736 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact321 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact712 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact322 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact711 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact323 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact324 : CompactSpace (sp35) :=
  propLogic66 _ _ _ Shared01.fact719 Shared02.fact1275 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact325 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact326 : ¬(PrespectralSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact327 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic12 _ _ _ Shared02.fact1273 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact328 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact329 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact742 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact330 : ¬(Finite (sp35)) :=
  propLogic19 _ _ _ Shared01.fact731 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact331 : Countable (sp35) :=
  propLogic66 _ _ _ Shared01.fact726 Shared02.fact1284 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact332 : ¬(FirstCountableTopology (sp35)) :=
  propLogic19 _ _ _ Shared01.fact706 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact333 : ¬(SecondCountableTopology (sp35)) :=
  propLogic19 _ _ _ Shared01.fact737 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact334 : ¬(BaireSpace (sp35)) :=
  propLogic19 _ _ _ Shared01.fact718 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact335 : T0Space (sp35) :=
  propLogic66 _ _ _ Shared01.fact739 Shared02.fact1298 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact336 : TopologyByExample.TDSpace (sp40) :=
  propLogic37 _ _ _ Shared01.fact735 Shared02.fact996 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact337 : ¬(T1Space (sp40)) :=
  propLogic36 _ _ _ Shared02.fact998 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact338 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic36 _ _ _ Shared02.fact990 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact339 : ¬(T2Space (sp40)) :=
  propLogic34 _ _ _ Shared01.fact740 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact340 : TopologyByExample.DSpace (sp40) :=
  propLogic37 _ _ _ Shared01.fact728 Shared02.fact986 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact341 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic36 _ _ _ Shared02.fact1000 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact342 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic36 _ _ _ Shared02.fact995 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact343 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic34 _ _ _ Shared01.fact707 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact344 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic34 _ _ _ Shared01.fact736 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact345 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic34 _ _ _ Shared01.fact712 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact346 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic34 _ _ _ Shared01.fact711 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact347 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic34 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact348 : CompactSpace (sp40) :=
  propLogic37 _ _ _ Shared01.fact719 Shared02.fact982 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact349 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic34 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact350 : ¬(PrespectralSpace (sp40)) :=
  propLogic34 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact351 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic36 _ _ _ Shared02.fact981 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact352 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic34 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact353 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic34 _ _ _ Shared01.fact742 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact354 : ¬(Finite (sp40)) :=
  propLogic34 _ _ _ Shared01.fact731 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact355 : Countable (sp40) :=
  propLogic37 _ _ _ Shared01.fact726 Shared02.fact985 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact356 : ¬(FirstCountableTopology (sp40)) :=
  propLogic34 _ _ _ Shared01.fact706 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact357 : ¬(SecondCountableTopology (sp40)) :=
  propLogic34 _ _ _ Shared01.fact737 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact358 : ¬(BaireSpace (sp40)) :=
  propLogic34 _ _ _ Shared01.fact718 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact359 : T0Space (sp40) :=
  propLogic37 _ _ _ Shared01.fact739 Shared02.fact997 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact360 : TopologyByExample.TDSpace (sp26) :=
  propLogic66 _ _ _ Shared01.fact735 Shared01.fact1309 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact361 : T1Space (sp26) :=
  propLogic66 _ _ _ Shared01.fact727 Shared01.fact1312 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact362 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic12 _ _ _ Shared01.fact1301 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact363 : ¬(T2Space (sp26)) :=
  propLogic19 _ _ _ Shared01.fact740 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact364 : TopologyByExample.DSpace (sp26) :=
  propLogic66 _ _ _ Shared01.fact728 Shared01.fact1298 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact365 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic12 _ _ _ Shared01.fact1314 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact366 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic12 _ _ _ Shared01.fact1307 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact367 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic19 _ _ _ Shared01.fact707 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact368 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic19 _ _ _ Shared01.fact736 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact369 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic19 _ _ _ Shared01.fact712 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact370 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic19 _ _ _ Shared01.fact711 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact371 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic19 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact372 : CompactSpace (sp26) :=
  propLogic66 _ _ _ Shared01.fact719 Shared01.fact1286 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact373 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic19 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact374 : ¬(PrespectralSpace (sp26)) :=
  propLogic19 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact375 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic12 _ _ _ Shared01.fact1284 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact376 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic19 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact377 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic19 _ _ _ Shared01.fact742 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact378 : ¬(Finite (sp26)) :=
  propLogic19 _ _ _ Shared01.fact731 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact379 : Countable (sp26) :=
  propLogic66 _ _ _ Shared01.fact726 Shared01.fact1295 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact380 : ¬(FirstCountableTopology (sp26)) :=
  propLogic19 _ _ _ Shared01.fact706 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact381 : ¬(SecondCountableTopology (sp26)) :=
  propLogic19 _ _ _ Shared01.fact737 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact382 : ¬(BaireSpace (sp26)) :=
  propLogic19 _ _ _ Shared01.fact718 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact383 : T0Space (sp26) :=
  propLogic66 _ _ _ Shared01.fact739 Shared01.fact1311 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact384 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic34 _ _ _ Shared03.fact249 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact385 : ¬(T1Space (sp27)) :=
  propLogic34 _ _ _ Shared03.fact1092 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact386 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic34 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact387 : ¬(T2Space (sp27)) :=
  propLogic34 _ _ _ Shared03.fact1094 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact388 : TopologyByExample.DSpace (sp59) :=
  propLogic6 _ _ _ Shared01.fact728 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact389 : TopologyByExample.DSpace (sp27) :=
  propLogic37 _ _ _ Shared03.fact219 fact388 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact390 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic6 _ _ _ Shared01.fact741 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact391 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic37 _ _ _ Shared03.fact1059 fact390 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact392 : TopologyByExample.SoberSpace (sp59) :=
  propLogic6 _ _ _ fact78 Shared03.fact965 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact393 : TopologyByExample.SoberSpace (sp27) :=
  propLogic37 _ _ _ Shared03.fact1058 fact392 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact394 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic34 _ _ _ Shared03.fact1052 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition395 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h801 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h801
private theorem fact396 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h800 : Nonempty (OnePoint ℚ) := condition99
  have _h802 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic39 _ _ _ _ _ Shared01.fact736 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact397 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic36 _ _ _ fact396 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact398 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h807 : Nonempty (OnePoint ℚ) := condition99
  have _h808 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic35 _ _ _ Shared01.fact712 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact399 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic36 _ _ _ fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact400 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h813 : Nonempty (OnePoint ℚ) := condition99
  have _h814 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic35 _ _ _ Shared01.fact711 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact401 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic36 _ _ _ fact400 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact402 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h819 : Nonempty (OnePoint ℚ) := condition99
  have _h820 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic35 _ _ _ Shared01.fact725 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact403 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic36 _ _ _ fact402 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact404 : CompactSpace (sp59) :=
  propLogic6 _ _ _ Shared01.fact719 Shared03.fact974 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact405 : CompactSpace (sp27) :=
  propLogic37 _ _ _ Shared03.fact286 fact404 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact406 : ¬(LocallyCompactSpace (sp59)) :=
  have _h829 : Nonempty (OnePoint ℚ) := condition99
  have _h830 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic67 _ _ _ Shared01.fact710 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact407 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic36 _ _ _ fact406 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact408 : ¬(PrespectralSpace (sp59)) :=
  have _h835 : Nonempty (OnePoint ℚ) := condition99
  have _h836 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic35 _ _ _ Shared01.fact720 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact409 : ¬(PrespectralSpace (sp27)) :=
  propLogic36 _ _ _ fact408 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact410 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h841 : Nonempty (OnePoint ℚ) := condition99
  have _h842 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic63 _ _ _ _ _ Shared03.fact972 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact411 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic36 _ _ _ fact410 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact412 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h847 : Nonempty (OnePoint ℚ) := condition99
  have _h848 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic38 _ _ _ Shared02.fact651 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact413 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic36 _ _ _ fact412 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact414 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic34 _ _ _ Shared03.fact1099 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact415 : ¬(Finite (sp27)) :=
  propLogic34 _ _ _ Shared03.fact1077 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact416 : Countable (sp59) :=
  propLogic6 _ _ _ Shared01.fact726 Shared03.fact1474 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact417 : Countable (sp27) :=
  propLogic37 _ _ _ Shared03.fact227 fact416 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact418 : ¬(FirstCountableTopology (sp59)) :=
  have _h861 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic21 _ _ Shared01.fact706 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact419 : ¬(FirstCountableTopology (sp27)) :=
  propLogic36 _ _ _ fact418 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact420 : ¬(SecondCountableTopology (sp59)) :=
  have _h866 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic21 _ _ Shared01.fact737 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact421 : ¬(SecondCountableTopology (sp27)) :=
  propLogic36 _ _ _ fact420 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact422 : ¬(BaireSpace (sp59)) :=
  have _h871 : Nonempty (OnePoint ℚ) := condition99
  have _h872 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic62 _ _ _ _ _ _ _ Shared01.fact718 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact423 : ¬(BaireSpace (sp27)) :=
  propLogic36 _ _ _ fact422 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact424 : T0Space (sp59) :=
  propLogic6 _ _ _ Shared01.fact739 Shared03.fact991 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact425 : T0Space (sp27) :=
  propLogic37 _ _ _ Shared03.fact254 fact424 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact426 : TopologyByExample.TDSpace (sp59) :=
  propLogic6 _ _ _ Shared01.fact735 Shared03.fact992 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact427 : ¬(T1Space (sp59)) :=
  have _h882 : Nonempty (OnePoint ℚ) := condition99
  have _h883 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic38 _ _ _ Shared02.fact656 («conditional_rule.product-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact428 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h886 : Nonempty (OnePoint ℚ) := condition99
  have _h887 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic70 _ _ _ Shared02.fact650 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact429 : ¬(T2Space (sp59)) :=
  have _h890 : Nonempty (OnePoint ℚ) := condition99
  have _h891 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic38 _ _ _ Shared02.fact657 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact430 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h894 : Nonempty (OnePoint ℚ) := condition99
  have _h895 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic35 _ _ _ Shared01.fact707 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact431 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h898 : Nonempty (OnePoint ℚ) := condition99
  have _h899 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic38 _ _ _ Shared02.fact660 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact432 : ¬(Finite (sp59)) :=
  have _h902 : Nonempty (OnePoint ℚ) := condition99
  have _h903 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic38 _ _ _ Shared02.fact648 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact433 : TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic83 _ _ _ fact78 Shared03.fact1838 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact434 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic38 _ _ _ Shared01.fact562 («conditional_rule.sum-alexandrov» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact435 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic38 _ _ _ Shared01.fact593 («conditional_rule.sum-scott» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact436 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic38 _ _ _ Shared01.fact565 («conditional_rule.sum-b-space» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact437 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic38 _ _ _ Shared01.fact564 («conditional_rule.sum-c-space» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact438 : ¬(CompactSpace (sp25)) :=
  propLogic38 _ _ _ Shared02.fact731 («conditional_rule.sum-compact» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact439 : ¬(PrespectralSpace (sp25)) :=
  propLogic38 _ _ _ Shared01.fact579 («conditional_rule.sum-compact-open-basis» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact440 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic38 _ _ _ Shared01.fact591 («conditional_rule.sum-noetherian» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact441 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic38 _ _ _ Shared01.fact600 («conditional_rule.sum-zero-dimensional» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact442 : ¬(Finite (sp25)) :=
  propLogic38 _ _ _ Shared01.fact586 («conditional_rule.sum-finite» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact443 : Countable (sp25) :=
  propLogic83 _ _ _ Shared01.fact669 Shared02.fact725 («conditional_rule.sum-countable» (X := (sp74)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact444 : TopologyByExample.TDSpace (sp69) :=
  propLogic66 _ _ _ Shared03.fact1130 Shared03.fact1587 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp74)))
private theorem fact445 : T1Space (sp69) :=
  propLogic66 _ _ _ Shared03.fact1123 Shared03.fact1561 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp74)))
private theorem fact446 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic12 _ _ _ Shared03.fact1576 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp74)))
private theorem fact447 : ¬(T2Space (sp69)) :=
  propLogic12 _ _ _ Shared01.fact686 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp74)))
private theorem fact448 : TopologyByExample.DSpace (sp69) :=
  propLogic66 _ _ _ Shared03.fact1124 Shared03.fact1562 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp74)))
private theorem fact449 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic66 _ _ _ Shared03.fact1132 Shared03.fact1597 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp74)))
private theorem fact450 : TopologyByExample.SoberSpace (sp69) :=
  propLogic66 _ _ _ Shared03.fact1121 Shared01.fact683 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp74)))
private theorem fact451 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic12 _ _ _ Shared01.fact647 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp74)))
private theorem fact452 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic12 _ _ _ Shared01.fact680 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp74)))
private theorem fact453 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic12 _ _ _ Shared01.fact657 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp74)))
private theorem fact454 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic12 _ _ _ Shared01.fact656 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp74)))
private theorem fact455 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic12 _ _ _ Shared01.fact667 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp74)))
private theorem fact456 : ¬(CompactSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1114 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp74)))
private theorem fact457 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic12 _ _ _ Shared01.fact655 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp74)))
private theorem fact458 : ¬(PrespectralSpace (sp69)) :=
  propLogic12 _ _ _ Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp74)))
private theorem fact459 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic66 _ _ _ Shared03.fact1113 Shared03.fact1543 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp74)))
private theorem fact460 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic12 _ _ _ Shared01.fact678 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp74)))
private theorem fact461 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic12 _ _ _ Shared01.fact688 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp74)))
private theorem fact462 : ¬(Finite (sp69)) :=
  propLogic12 _ _ _ Shared01.fact674 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp74)))
private theorem fact463 : Countable (sp69) :=
  propLogic66 _ _ _ Shared03.fact1109 Shared01.fact669 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp74)))
private theorem fact464 : ¬(FirstCountableTopology (sp69)) :=
  propLogic12 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp74)))
private theorem fact465 : ¬(SecondCountableTopology (sp69)) :=
  propLogic12 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp74)))
private theorem fact466 : ¬(BaireSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1111 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp74)))
private theorem fact467 : T0Space (sp69) :=
  propLogic66 _ _ _ Shared03.fact1131 Shared03.fact1591 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp74)))
private theorem fact468 : TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared03.fact1130 Shared01.fact735 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact469 : T1Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared03.fact1123 Shared01.fact727 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact470 : TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared03.fact1112 fact165 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact471 : ¬(T2Space ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact740 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact472 : TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared03.fact1124 Shared01.fact728 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact473 : TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared03.fact1132 Shared01.fact741 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact474 : TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared03.fact1121 fact78 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact475 : ¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact707 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact476 : ¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact736 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact477 : ¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact712 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact478 : ¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact711 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact479 : ¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact480 : ¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic19 _ _ _ Shared03.fact1114 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact481 : ¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact482 : ¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact483 : TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared03.fact1113 fact179 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact484 : ¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact485 : ¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact742 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact486 : ¬(Finite ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact731 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact487 : Countable ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared03.fact1109 Shared01.fact726 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact488 : ¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact706 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact489 : ¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact737 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact490 : ¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic12 _ _ _ Shared01.fact718 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact491 : T0Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic66 _ _ _ Shared03.fact1131 Shared01.fact739 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact492 : TopologyByExample.TDSpace (sp66) :=
  propLogic83 _ _ _ Shared01.fact735 Shared03.fact138 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact493 : ¬(T1Space (sp66)) :=
  propLogic38 _ _ _ Shared03.fact686 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact494 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact684 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact495 : ¬(T2Space (sp66)) :=
  propLogic38 _ _ _ Shared03.fact687 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact496 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact109 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact497 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact134 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact498 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact135 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact499 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic35 _ _ _ Shared01.fact707 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic35 _ _ _ Shared01.fact736 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact501 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic35 _ _ _ Shared01.fact712 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact502 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic35 _ _ _ Shared01.fact711 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact503 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic35 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact504 : CompactSpace (sp66) :=
  propLogic83 _ _ _ Shared01.fact719 Shared03.fact291 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact505 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic35 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact506 : ¬(PrespectralSpace (sp66)) :=
  propLogic35 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact507 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic83 _ _ _ fact179 Shared03.fact681 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact508 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic35 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact509 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact689 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact510 : ¬(Finite (sp66)) :=
  propLogic38 _ _ _ Shared03.fact683 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact511 : Countable (sp66) :=
  propLogic83 _ _ _ Shared01.fact726 Shared03.fact129 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact512 : ¬(FirstCountableTopology (sp66)) :=
  propLogic35 _ _ _ Shared01.fact706 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact513 : ¬(SecondCountableTopology (sp66)) :=
  propLogic35 _ _ _ Shared01.fact737 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact514 : ¬(BaireSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact679 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact515 : T0Space (sp66) :=
  propLogic83 _ _ _ Shared01.fact739 Shared03.fact133 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact516 : TopologyByExample.TDSpace (sp75) :=
  propLogic66 _ _ _ Shared01.fact735 Shared03.fact744 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact517 : TopologyByExample.TDSpace (sp55) :=
  propLogic18 _ _ fact516 («conditional_rule.open-extension-t-d» (X := (sp75)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition518 : Nonempty (sp75) := by
  have h1077 : Nonempty (OnePoint ℚ) := condition99
  let : Nonempty (OnePoint ℚ) := h1077
  have h1076 : Nonempty (sp75) := inferInstance
  exact h1076
private theorem fact519 : ¬(T1Space (sp55)) :=
  have _h1078 : Nonempty (sp75) := condition518
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp75)))
private theorem fact520 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1081 : Nonempty (sp75) := condition518
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp75)))
private theorem fact521 : ¬(T2Space (sp55)) :=
  have _h1084 : Nonempty (sp75) := condition518
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp75)))
private theorem fact522 : TopologyByExample.DSpace (sp75) :=
  propLogic66 _ _ _ Shared01.fact728 Shared03.fact218 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact523 : TopologyByExample.DSpace (sp55) :=
  propLogic18 _ _ fact522 («conditional_rule.open-extension-d-space» (X := (sp75)))
private theorem fact524 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact242 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact525 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic14 _ _ fact524 («conditional_rule.open-extension-well-filtered» (X := (sp75)))
private theorem fact526 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact243 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact527 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic14 _ _ fact526 («conditional_rule.open-extension-sober» (X := (sp75)))
private theorem fact528 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic12 _ _ _ Shared03.fact716 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact529 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic14 _ _ fact528 («conditional_rule.open-extension-alexandrov» (X := (sp75)))
private theorem fact530 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact740 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact531 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic14 _ _ fact530 («conditional_rule.open-extension-scott» (X := (sp75)))
private theorem fact532 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact719 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact533 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic14 _ _ fact532 («conditional_rule.open-extension-b-space» (X := (sp75)))
private theorem fact534 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact718 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact535 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic14 _ _ fact534 («conditional_rule.open-extension-c-space» (X := (sp75)))
private theorem fact536 : ¬(TopologyByExample.CoreCompactSpace (sp75)) :=
  propLogic19 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact537 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic14 _ _ fact536 («conditional_rule.open-extension-core-compact» (X := (sp75)))
private theorem fact538 : CompactSpace (sp55) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp75)))
private theorem fact539 : ¬(LocallyCompactSpace (sp75)) :=
  propLogic19 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact540 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic14 _ _ fact539 («conditional_rule.open-extension-locally-compact» (X := (sp75)))
private theorem fact541 : ¬(PrespectralSpace (sp75)) :=
  propLogic19 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact542 : ¬(PrespectralSpace (sp55)) :=
  propLogic14 _ _ fact541 («conditional_rule.open-extension-compact-open-basis» (X := (sp75)))
private theorem fact543 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic66 _ _ _ fact179 Shared03.fact727 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact544 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic18 _ _ fact543 («conditional_rule.open-extension-coherent» (X := (sp75)))
private theorem fact545 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic19 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact546 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic14 _ _ fact545 («conditional_rule.open-extension-noetherian» (X := (sp75)))
private theorem fact547 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1137 : Nonempty (sp75) := condition518
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp75)))
private theorem fact548 : ¬(Finite (sp75)) :=
  propLogic12 _ _ _ Shared03.fact735 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact549 : ¬(Finite (sp55)) :=
  propLogic14 _ _ fact548 («conditional_rule.open-extension-finite» (X := (sp75)))
private theorem fact550 : Countable (sp75) :=
  propLogic66 _ _ _ Shared01.fact726 Shared03.fact721 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact551 : Countable (sp55) :=
  propLogic18 _ _ fact550 («conditional_rule.open-extension-countable» (X := (sp75)))
private theorem fact552 : ¬(FirstCountableTopology (sp75)) :=
  propLogic19 _ _ _ Shared01.fact706 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact553 : ¬(FirstCountableTopology (sp55)) :=
  propLogic14 _ _ fact552 («conditional_rule.open-extension-first-countable» (X := (sp75)))
private theorem fact554 : ¬(SecondCountableTopology (sp75)) :=
  propLogic19 _ _ _ Shared01.fact737 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact555 : ¬(SecondCountableTopology (sp55)) :=
  propLogic14 _ _ fact554 («conditional_rule.open-extension-second-countable» (X := (sp75)))
private theorem fact556 : ¬(BaireSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact724 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact557 : ¬(BaireSpace (sp55)) :=
  propLogic14 _ _ fact556 («conditional_rule.open-extension-baire» (X := (sp75)))
private theorem fact558 : T0Space (sp75) :=
  propLogic66 _ _ _ Shared01.fact739 Shared03.fact253 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact559 : T0Space (sp55) :=
  propLogic18 _ _ fact558 («conditional_rule.open-extension-t0» (X := (sp75)))
private theorem fact560 : T1Space (sp75) :=
  propLogic66 _ _ _ Shared01.fact727 Shared03.fact217 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact561 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact941 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact562 : ¬(T2Space (sp75)) :=
  propLogic12 _ _ _ Shared03.fact952 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact563 : CompactSpace (sp75) :=
  propLogic66 _ _ _ Shared01.fact719 Shared03.fact931 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact564 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic12 _ _ _ Shared03.fact956 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact565 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic19 _ _ _ Shared03.fact249 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact566 : ¬(T1Space (sp65)) :=
  propLogic19 _ _ _ Shared03.fact1092 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact567 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic19 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact568 : ¬(T2Space (sp65)) :=
  propLogic19 _ _ _ Shared03.fact1094 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact569 : TopologyByExample.DSpace (sp65) :=
  propLogic66 _ _ _ Shared03.fact219 Shared01.fact728 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact570 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic66 _ _ _ Shared03.fact1059 Shared01.fact741 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact571 : TopologyByExample.SoberSpace (sp65) :=
  propLogic66 _ _ _ Shared03.fact1058 fact78 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact572 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic19 _ _ _ Shared03.fact1052 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact573 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic12 _ _ _ Shared01.fact736 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact574 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic12 _ _ _ Shared01.fact712 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact575 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic12 _ _ _ Shared01.fact711 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact576 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic12 _ _ _ Shared01.fact725 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact577 : CompactSpace (sp65) :=
  propLogic66 _ _ _ Shared03.fact286 Shared01.fact719 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact578 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic12 _ _ _ Shared01.fact710 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact579 : ¬(PrespectralSpace (sp65)) :=
  propLogic12 _ _ _ Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact580 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic66 _ _ _ Shared03.fact1423 fact179 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact581 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic12 _ _ _ Shared01.fact734 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact582 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic19 _ _ _ Shared03.fact1099 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact583 : ¬(Finite (sp65)) :=
  propLogic19 _ _ _ Shared03.fact1077 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact584 : Countable (sp65) :=
  propLogic66 _ _ _ Shared03.fact227 Shared01.fact726 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact585 : ¬(FirstCountableTopology (sp65)) :=
  propLogic12 _ _ _ Shared01.fact706 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact586 : ¬(SecondCountableTopology (sp65)) :=
  propLogic12 _ _ _ Shared01.fact737 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact587 : ¬(BaireSpace (sp65)) :=
  propLogic12 _ _ _ Shared01.fact718 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact588 : T0Space (sp65) :=
  propLogic66 _ _ _ Shared03.fact254 Shared01.fact739 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (OnePoint ℚ)))
private theorem fact589 : TopologyByExample.TDSpace (sp70) :=
  propLogic18 _ _ Shared01.fact735 («conditional_rule.open-extension-t-d» (X := (OnePoint ℚ)))
private theorem fact590 : ¬(T1Space (sp70)) :=
  have _h1224 : Nonempty (OnePoint ℚ) := condition99
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint ℚ)))
private theorem fact591 : ¬(TopologyByExample.KCSpace (sp70)) :=
  have _h1227 : Nonempty (OnePoint ℚ) := condition99
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (OnePoint ℚ)))
private theorem fact592 : ¬(T2Space (sp70)) :=
  have _h1230 : Nonempty (OnePoint ℚ) := condition99
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint ℚ)))
private theorem fact593 : TopologyByExample.DSpace (sp70) :=
  propLogic18 _ _ Shared01.fact728 («conditional_rule.open-extension-d-space» (X := (OnePoint ℚ)))
private theorem fact594 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic18 _ _ Shared01.fact741 («conditional_rule.open-extension-well-filtered» (X := (OnePoint ℚ)))
private theorem fact595 : TopologyByExample.SoberSpace (sp70) :=
  propLogic18 _ _ fact78 («conditional_rule.open-extension-sober» (X := (OnePoint ℚ)))
private theorem fact596 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic14 _ _ Shared01.fact707 («conditional_rule.open-extension-alexandrov» (X := (OnePoint ℚ)))
private theorem fact597 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic14 _ _ Shared01.fact736 («conditional_rule.open-extension-scott» (X := (OnePoint ℚ)))
private theorem fact598 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic14 _ _ Shared01.fact712 («conditional_rule.open-extension-b-space» (X := (OnePoint ℚ)))
private theorem fact599 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic14 _ _ Shared01.fact711 («conditional_rule.open-extension-c-space» (X := (OnePoint ℚ)))
private theorem fact600 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic14 _ _ Shared01.fact725 («conditional_rule.open-extension-core-compact» (X := (OnePoint ℚ)))
private theorem fact601 : CompactSpace (sp70) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (OnePoint ℚ)))
private theorem fact602 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic14 _ _ Shared01.fact710 («conditional_rule.open-extension-locally-compact» (X := (OnePoint ℚ)))
private theorem fact603 : ¬(PrespectralSpace (sp70)) :=
  propLogic14 _ _ Shared01.fact720 («conditional_rule.open-extension-compact-open-basis» (X := (OnePoint ℚ)))
private theorem fact604 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic18 _ _ fact179 («conditional_rule.open-extension-coherent» (X := (OnePoint ℚ)))
private theorem fact605 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic14 _ _ Shared01.fact734 («conditional_rule.open-extension-noetherian» (X := (OnePoint ℚ)))
private theorem fact606 : ¬(ZeroDimensionalSpace (sp70)) :=
  have _h1259 : Nonempty (OnePoint ℚ) := condition99
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint ℚ)))
private theorem fact607 : ¬(Finite (sp70)) :=
  propLogic14 _ _ Shared01.fact731 («conditional_rule.open-extension-finite» (X := (OnePoint ℚ)))
private theorem fact608 : Countable (sp70) :=
  propLogic18 _ _ Shared01.fact726 («conditional_rule.open-extension-countable» (X := (OnePoint ℚ)))
private theorem fact609 : ¬(FirstCountableTopology (sp70)) :=
  propLogic14 _ _ Shared01.fact706 («conditional_rule.open-extension-first-countable» (X := (OnePoint ℚ)))
private theorem fact610 : ¬(SecondCountableTopology (sp70)) :=
  propLogic14 _ _ Shared01.fact737 («conditional_rule.open-extension-second-countable» (X := (OnePoint ℚ)))
private theorem fact611 : ¬(BaireSpace (sp70)) :=
  propLogic14 _ _ Shared01.fact718 («conditional_rule.open-extension-baire» (X := (OnePoint ℚ)))
private theorem fact612 : T0Space (sp70) :=
  propLogic18 _ _ Shared01.fact739 («conditional_rule.open-extension-t0» (X := (OnePoint ℚ)))
private theorem fact613 : TopologyByExample.TDSpace (sp63) :=
  propLogic66 _ _ _ Shared01.fact735 Shared03.fact1587 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact614 : T1Space (sp63) :=
  propLogic66 _ _ _ Shared01.fact727 Shared03.fact1561 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact615 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic12 _ _ _ Shared03.fact1576 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact616 : ¬(T2Space (sp63)) :=
  propLogic12 _ _ _ Shared01.fact686 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact617 : TopologyByExample.DSpace (sp63) :=
  propLogic66 _ _ _ Shared01.fact728 Shared03.fact1562 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact618 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic66 _ _ _ Shared01.fact741 Shared03.fact1597 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact619 : TopologyByExample.SoberSpace (sp63) :=
  propLogic66 _ _ _ fact78 Shared01.fact683 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact620 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic12 _ _ _ Shared01.fact647 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact621 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic12 _ _ _ Shared01.fact680 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact622 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic12 _ _ _ Shared01.fact657 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact623 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic12 _ _ _ Shared01.fact656 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact624 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic12 _ _ _ Shared01.fact667 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact625 : CompactSpace (sp63) :=
  propLogic66 _ _ _ Shared01.fact719 Shared03.fact1548 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact626 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic12 _ _ _ Shared01.fact655 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact627 : ¬(PrespectralSpace (sp63)) :=
  propLogic12 _ _ _ Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact628 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic66 _ _ _ fact179 Shared03.fact1543 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact629 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic12 _ _ _ Shared01.fact678 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact630 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic12 _ _ _ Shared01.fact688 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact631 : ¬(Finite (sp63)) :=
  propLogic12 _ _ _ Shared01.fact674 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact632 : Countable (sp63) :=
  propLogic66 _ _ _ Shared01.fact726 Shared01.fact669 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact633 : ¬(FirstCountableTopology (sp63)) :=
  propLogic12 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact634 : ¬(SecondCountableTopology (sp63)) :=
  propLogic12 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact635 : ¬(BaireSpace (sp63)) :=
  propLogic19 _ _ _ Shared01.fact718 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact636 : T0Space (sp63) :=
  propLogic66 _ _ _ Shared01.fact739 Shared03.fact1591 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (sp74)))
private theorem fact637 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact1341 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact638 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic12 _ _ _ fact637 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact639 : ¬(T1Space (sp11)) :=
  propLogic19 _ _ _ Shared03.fact686 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact640 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic19 _ _ _ Shared03.fact684 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact641 : ¬(T2Space (sp11)) :=
  propLogic19 _ _ _ Shared03.fact687 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact642 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic19 _ _ _ Shared03.fact109 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact643 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic19 _ _ _ Shared03.fact134 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact644 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic19 _ _ _ Shared03.fact135 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact645 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic19 _ _ _ Shared03.fact1342 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact646 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic12 _ _ _ fact645 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact647 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic66 _ _ _ Shared03.fact771 Shared02.fact1568 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact648 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic66 _ _ _ Shared03.fact685 fact647 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact649 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact1345 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact650 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic12 _ _ _ fact649 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact651 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact1344 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact652 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic12 _ _ _ fact651 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact653 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic66 _ _ _ Shared03.fact1358 Shared00.fact605 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact654 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic66 _ _ _ Shared03.fact100 fact653 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact655 : CompactSpace (sp31) :=
  propLogic66 _ _ _ Shared02.fact1534 Shared00.fact602 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact656 : CompactSpace (sp11) :=
  propLogic66 _ _ _ Shared03.fact291 fact655 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact657 : LocallyCompactSpace (sp31) :=
  propLogic66 _ _ _ Shared03.fact1357 Shared00.fact604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact658 : LocallyCompactSpace (sp11) :=
  propLogic66 _ _ _ Shared03.fact99 fact657 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact659 : PrespectralSpace (sp31) :=
  propLogic66 _ _ _ Shared03.fact1355 Shared00.fact603 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact660 : PrespectralSpace (sp11) :=
  propLogic66 _ _ _ Shared03.fact682 fact659 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact661 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic66 _ _ _ Shared03.fact1717 Shared02.fact1556 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact662 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic66 _ _ _ Shared03.fact681 fact661 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact663 : TopologicalSpace.NoetherianSpace (sp31) :=
  propLogic66 _ _ _ Shared03.fact1354 Shared02.fact1555 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact664 : TopologicalSpace.NoetherianSpace (sp11) :=
  propLogic66 _ _ _ Shared03.fact290 fact663 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact665 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic19 _ _ _ Shared03.fact689 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact666 : ¬(Finite (sp11)) :=
  propLogic19 _ _ _ Shared03.fact683 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact667 : ¬(Countable (sp31)) :=
  propLogic12 _ _ _ Shared02.fact1560 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact668 : ¬(Countable (sp11)) :=
  propLogic12 _ _ _ fact667 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact669 : FirstCountableTopology (sp31) :=
  propLogic66 _ _ _ Shared03.fact762 Shared00.fact611 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact670 : FirstCountableTopology (sp11) :=
  propLogic66 _ _ _ Shared03.fact117 fact669 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact671 : ¬(SecondCountableTopology (sp31)) :=
  propLogic12 _ _ _ Shared00.fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact672 : ¬(SecondCountableTopology (sp11)) :=
  propLogic12 _ _ _ fact671 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact673 : ¬(BaireSpace (sp11)) :=
  propLogic19 _ _ _ Shared03.fact679 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact674 : T0Space (sp31) :=
  propLogic66 _ _ _ Shared03.fact784 Shared02.fact1573 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact675 : T0Space (sp11) :=
  propLogic66 _ _ _ Shared03.fact133 fact674 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp31)))
private theorem fact676 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic19 _ _ _ Shared03.fact249 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact677 : ¬(T1Space (sp16)) :=
  propLogic19 _ _ _ Shared03.fact1092 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact678 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic19 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact679 : ¬(T2Space (sp16)) :=
  propLogic19 _ _ _ Shared03.fact1094 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact680 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic35 _ _ _ Shared03.fact109 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact681 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic12 _ _ _ fact680 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact682 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic35 _ _ _ Shared03.fact134 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact683 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic12 _ _ _ fact682 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact684 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic35 _ _ _ Shared03.fact135 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact685 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic12 _ _ _ fact684 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact686 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic19 _ _ _ Shared03.fact1052 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact687 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact685 Shared02.fact1568 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact688 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic66 _ _ _ Shared03.fact1434 fact687 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact689 : TopologyByExample.BSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact678 Shared00.fact597 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact690 : TopologyByExample.BSpace (sp16) :=
  propLogic66 _ _ _ Shared03.fact207 fact689 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact691 : TopologyByExample.CSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact680 Shared00.fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact692 : TopologyByExample.CSpace (sp16) :=
  propLogic66 _ _ _ Shared03.fact208 fact691 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact693 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact100 Shared00.fact605 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact694 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic66 _ _ _ Shared03.fact210 fact693 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact695 : CompactSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact291 Shared00.fact602 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact696 : CompactSpace (sp16) :=
  propLogic66 _ _ _ Shared03.fact286 fact695 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact697 : LocallyCompactSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact99 Shared00.fact604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact698 : LocallyCompactSpace (sp16) :=
  propLogic66 _ _ _ Shared03.fact209 fact697 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact699 : PrespectralSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact682 Shared00.fact603 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact700 : PrespectralSpace (sp16) :=
  propLogic66 _ _ _ Shared03.fact1426 fact699 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact701 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact681 Shared02.fact1556 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact702 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic66 _ _ _ Shared03.fact1423 fact701 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact703 : TopologicalSpace.NoetherianSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact290 Shared02.fact1555 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact704 : TopologicalSpace.NoetherianSpace (sp16) :=
  propLogic66 _ _ _ Shared03.fact285 fact703 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact705 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic19 _ _ _ Shared03.fact1099 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact706 : ¬(Finite (sp16)) :=
  propLogic19 _ _ _ Shared03.fact1077 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact707 : ¬(Countable (sp45)) :=
  propLogic38 _ _ _ Shared02.fact1560 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact708 : ¬(Countable (sp16)) :=
  propLogic12 _ _ _ fact707 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact709 : FirstCountableTopology (sp45) :=
  propLogic83 _ _ _ Shared03.fact117 Shared00.fact611 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact710 : FirstCountableTopology (sp16) :=
  propLogic66 _ _ _ Shared03.fact229 fact709 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact711 : ¬(SecondCountableTopology (sp45)) :=
  propLogic38 _ _ _ Shared00.fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact712 : ¬(SecondCountableTopology (sp16)) :=
  propLogic12 _ _ _ fact711 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact713 : ¬(BaireSpace (sp45)) :=
  propLogic35 _ _ _ Shared03.fact679 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact714 : ¬(BaireSpace (sp16)) :=
  propLogic12 _ _ _ fact713 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact715 : T0Space (sp45) :=
  propLogic83 _ _ _ Shared03.fact133 Shared02.fact1573 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact716 : T0Space (sp16) :=
  propLogic66 _ _ _ Shared03.fact254 fact715 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact717 : TopologyByExample.TDSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact138 Shared00.fact617 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact718 : ¬(T1Space (sp45)) :=
  propLogic35 _ _ _ Shared03.fact686 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact719 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic35 _ _ _ Shared03.fact684 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact720 : ¬(T2Space (sp45)) :=
  propLogic35 _ _ _ Shared03.fact687 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact721 : AlexandrovDiscrete (sp45) :=
  propLogic83 _ _ _ Shared03.fact98 Shared00.fact596 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact722 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic35 _ _ _ Shared03.fact689 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact723 : ¬(Finite (sp45)) :=
  propLogic35 _ _ _ Shared03.fact683 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact724 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact1572 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact725 : ¬(T1Space (sp6)) :=
  propLogic34 _ _ _ Shared03.fact1618 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact726 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic34 _ _ _ Shared02.fact1195 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact727 : ¬(T2Space (sp6)) :=
  propLogic34 _ _ _ Shared02.fact1202 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact728 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact1563 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact729 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact1575 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact730 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact1571 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact731 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic36 _ _ _ Shared02.fact1550 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact732 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact770 Shared02.fact1569 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact733 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact1551 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact734 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact1554 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact735 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact1559 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact736 : ¬(CompactSpace (sp18)) :=
  propLogic12 _ _ _ Shared02.fact201 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact737 : ¬(CompactSpace (sp6)) :=
  propLogic36 _ _ _ fact736 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact738 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact1566 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact739 : ¬(PrespectralSpace (sp6)) :=
  propLogic36 _ _ _ Shared02.fact1558 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact740 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic34 _ _ _ Shared03.fact279 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact741 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic34 _ _ _ Shared03.fact328 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact742 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic34 _ _ _ Shared02.fact1207 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact743 : ¬(Finite (sp6)) :=
  propLogic34 _ _ _ Shared03.fact1653 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact744 : ¬(Countable (sp6)) :=
  propLogic36 _ _ _ Shared02.fact1561 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact745 : ¬(FirstCountableTopology (sp6)) :=
  propLogic36 _ _ _ Shared02.fact1565 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact746 : ¬(SecondCountableTopology (sp6)) :=
  propLogic36 _ _ _ Shared02.fact1570 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact747 : BaireSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact1500 Shared02.fact1553 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact748 : T0Space (sp6) :=
  propLogic37 _ _ _ Shared03.fact349 Shared02.fact1574 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp18)))
private theorem fact749 : TopologyByExample.TDSpace (sp9) :=
  propLogic66 _ _ _ Shared03.fact1587 Shared03.fact1807 («conditional_rule.sum-t-d» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact750 : ¬(T1Space (sp9)) :=
  propLogic12 _ _ _ Shared03.fact1815 («conditional_rule.sum-t1» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact751 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic19 _ _ _ Shared03.fact1576 («conditional_rule.sum-kc-space» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact752 : ¬(T2Space (sp9)) :=
  propLogic19 _ _ _ Shared01.fact686 («conditional_rule.sum-t2» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact753 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic12 _ _ _ Shared03.fact1794 («conditional_rule.sum-d-space» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact754 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic12 _ _ _ Shared00.fact982 («conditional_rule.sum-well-filtered» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact755 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic12 _ _ _ Shared00.fact974 («conditional_rule.sum-sober» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact756 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic19 _ _ _ Shared01.fact647 («conditional_rule.sum-alexandrov» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact757 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic19 _ _ _ Shared01.fact680 («conditional_rule.sum-scott» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact758 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic19 _ _ _ Shared01.fact657 («conditional_rule.sum-b-space» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact759 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic19 _ _ _ Shared01.fact656 («conditional_rule.sum-c-space» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact760 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic19 _ _ _ Shared01.fact667 («conditional_rule.sum-core-compact» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact761 : CompactSpace (sp9) :=
  propLogic66 _ _ _ Shared03.fact1548 Shared03.fact1786 («conditional_rule.sum-compact» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact762 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic19 _ _ _ Shared01.fact655 («conditional_rule.sum-locally-compact» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact763 : ¬(PrespectralSpace (sp9)) :=
  propLogic19 _ _ _ Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact764 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic12 _ _ _ Shared00.fact947 («conditional_rule.sum-coherent» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact765 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic19 _ _ _ Shared01.fact678 («conditional_rule.sum-noetherian» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact766 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic19 _ _ _ Shared01.fact688 («conditional_rule.sum-zero-dimensional» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact767 : ¬(Finite (sp9)) :=
  propLogic19 _ _ _ Shared01.fact674 («conditional_rule.sum-finite» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact768 : ¬(Countable (sp9)) :=
  propLogic12 _ _ _ Shared03.fact1792 («conditional_rule.sum-countable» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact769 : ¬(FirstCountableTopology (sp9)) :=
  propLogic19 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact770 : ¬(SecondCountableTopology (sp9)) :=
  propLogic19 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact771 : BaireSpace (sp9) :=
  propLogic66 _ _ _ Shared01.fact660 Shared03.fact1783 («conditional_rule.sum-baire» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact772 : T0Space (sp9) :=
  propLogic66 _ _ _ Shared03.fact1591 Shared03.fact1813 («conditional_rule.sum-t0» (X := (sp74)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact773 : TopologyByExample.TDSpace (sp36) :=
  propLogic6 _ _ _ Shared03.fact1587 Shared03.fact992 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact774 : TopologyByExample.TDSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact436 fact773 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition775 : Nonempty (sp74) := by
  have h1599 : Nonempty (sp74) := inferInstance
  exact h1599
private theorem fact776 : ¬(T1Space (sp36)) :=
  have _h1600 : Nonempty (sp74) := condition775
  have _h1601 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic38 _ _ _ Shared02.fact656 («conditional_rule.product-t1» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact777 : ¬(T1Space (sp22)) :=
  propLogic12 _ _ _ fact776 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact778 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic19 _ _ _ Shared03.fact435 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact779 : ¬(T2Space (sp22)) :=
  propLogic19 _ _ _ Shared03.fact439 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact780 : TopologyByExample.DSpace (sp36) :=
  propLogic6 _ _ _ Shared03.fact1562 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact781 : TopologyByExample.DSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact418 fact780 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact782 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic19 _ _ _ Shared03.fact419 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact783 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic19 _ _ _ Shared03.fact420 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact784 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic19 _ _ _ Shared03.fact416 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact785 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic19 _ _ _ Shared03.fact437 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact786 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic19 _ _ _ Shared03.fact422 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact787 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic19 _ _ _ Shared03.fact421 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact788 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  have _h1626 : Nonempty (sp74) := condition775
  have _h1627 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic35 _ _ _ Shared01.fact667 («conditional_rule.product-core-compact» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact789 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic12 _ _ _ fact788 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact790 : CompactSpace (sp36) :=
  propLogic6 _ _ _ Shared03.fact1548 Shared03.fact974 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact791 : CompactSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact426 fact790 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact792 : ¬(LocallyCompactSpace (sp36)) :=
  have _h1636 : Nonempty (sp74) := condition775
  have _h1637 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic67 _ _ _ Shared01.fact655 («conditional_rule.product-locally-compact-factors» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact793 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic12 _ _ _ fact792 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact794 : ¬(PrespectralSpace (sp36)) :=
  have _h1642 : Nonempty (sp74) := condition775
  have _h1643 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic35 _ _ _ Shared01.fact663 («conditional_rule.product-compact-open-basis» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact795 : ¬(PrespectralSpace (sp22)) :=
  propLogic12 _ _ _ fact794 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact796 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  have _h1648 : Nonempty (sp74) := condition775
  have _h1649 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic63 _ _ _ _ _ Shared03.fact972 («conditional_rule.product-coherent-transfers» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact797 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic12 _ _ _ fact796 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact798 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  have _h1654 : Nonempty (sp74) := condition775
  have _h1655 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic38 _ _ _ Shared02.fact651 («conditional_rule.product-noetherian» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact799 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic12 _ _ _ fact798 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact800 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic19 _ _ _ Shared03.fact441 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact801 : ¬(Finite (sp22)) :=
  propLogic19 _ _ _ Shared03.fact434 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact802 : ¬(Countable (sp22)) :=
  propLogic19 _ _ _ Shared03.fact432 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact803 : ¬(FirstCountableTopology (sp22)) :=
  propLogic19 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact804 : ¬(SecondCountableTopology (sp22)) :=
  propLogic19 _ _ _ Shared03.fact433 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact805 : BaireSpace (sp36) :=
  have _h1670 : Nonempty (sp74) := condition775
  have _h1671 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic68 _ _ _ _ _ _ _ Shared01.fact660 Shared03.fact962 Shared03.fact966 («conditional_rule.product-baire-transfers» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact806 : BaireSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact423 fact805 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact807 : T0Space (sp36) :=
  propLogic6 _ _ _ Shared03.fact1591 Shared03.fact991 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact808 : T0Space (sp22) :=
  propLogic66 _ _ _ Shared03.fact438 fact807 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp36)))
private theorem fact809 : TopologyByExample.TDSpace (sp43) :=
  propLogic6 _ _ _ Shared03.fact1587 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact810 : TopologyByExample.TDSpace (sp24) :=
  propLogic66 _ _ _ Shared03.fact436 fact809 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact811 : T1Space (sp43) :=
  propLogic6 _ _ _ Shared03.fact1561 Shared03.fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact812 : T1Space (sp24) :=
  propLogic66 _ _ _ Shared03.fact417 fact811 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact813 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic19 _ _ _ Shared03.fact435 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact814 : ¬(T2Space (sp24)) :=
  propLogic19 _ _ _ Shared03.fact439 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact815 : TopologyByExample.DSpace (sp43) :=
  propLogic6 _ _ _ Shared03.fact1562 Shared03.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact816 : TopologyByExample.DSpace (sp24) :=
  propLogic66 _ _ _ Shared03.fact418 fact815 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact817 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic19 _ _ _ Shared03.fact419 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact818 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic19 _ _ _ Shared03.fact420 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact819 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic19 _ _ _ Shared03.fact416 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact820 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic19 _ _ _ Shared03.fact437 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact821 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic19 _ _ _ Shared03.fact422 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact822 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic19 _ _ _ Shared03.fact421 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact823 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  have _h1708 : Nonempty (sp74) := condition775
  have _h1709 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic35 _ _ _ Shared01.fact667 («conditional_rule.product-core-compact» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact824 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic12 _ _ _ fact823 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact825 : CompactSpace (sp43) :=
  propLogic6 _ _ _ Shared03.fact1548 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact826 : CompactSpace (sp24) :=
  propLogic66 _ _ _ Shared03.fact426 fact825 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact827 : ¬(LocallyCompactSpace (sp43)) :=
  have _h1718 : Nonempty (sp74) := condition775
  have _h1719 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic67 _ _ _ Shared01.fact655 («conditional_rule.product-locally-compact-factors» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact828 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic12 _ _ _ fact827 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact829 : ¬(PrespectralSpace (sp43)) :=
  have _h1724 : Nonempty (sp74) := condition775
  have _h1725 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic35 _ _ _ Shared01.fact663 («conditional_rule.product-compact-open-basis» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact830 : ¬(PrespectralSpace (sp24)) :=
  propLogic12 _ _ _ fact829 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact831 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h1730 : Nonempty (sp74) := condition775
  have _h1731 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic63 _ _ _ _ _ Shared03.fact11 («conditional_rule.product-coherent-transfers» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact832 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic12 _ _ _ fact831 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact833 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h1736 : Nonempty (sp74) := condition775
  have _h1737 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic38 _ _ _ Shared03.fact20 («conditional_rule.product-noetherian» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact834 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic12 _ _ _ fact833 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact835 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic19 _ _ _ Shared03.fact441 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact836 : ¬(Finite (sp24)) :=
  propLogic19 _ _ _ Shared03.fact434 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact837 : ¬(Countable (sp24)) :=
  propLogic19 _ _ _ Shared03.fact432 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact838 : ¬(FirstCountableTopology (sp24)) :=
  propLogic19 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact839 : ¬(SecondCountableTopology (sp24)) :=
  propLogic19 _ _ _ Shared03.fact433 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact840 : BaireSpace (sp43) :=
  have _h1752 : Nonempty (sp74) := condition775
  have _h1753 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic68 _ _ _ _ _ _ _ Shared01.fact660 Shared03.fact7 Shared03.fact9 («conditional_rule.product-baire-transfers» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact841 : BaireSpace (sp24) :=
  propLogic66 _ _ _ Shared03.fact423 fact840 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact842 : T0Space (sp43) :=
  propLogic6 _ _ _ Shared03.fact1591 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact843 : T0Space (sp24) :=
  propLogic66 _ _ _ Shared03.fact438 fact842 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp43)))
private theorem fact844 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic34 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact845 : ¬(T1Space (sp20)) :=
  propLogic34 _ _ _ Shared03.fact950 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1766 : Nonempty (sp74) := condition775
  have _h1767 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic70 _ _ _ Shared03.fact19 («conditional_rule.product-kc-space-factors» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact847 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic36 _ _ _ fact846 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact848 : ¬(T2Space (sp43)) :=
  have _h1772 : Nonempty (sp74) := condition775
  have _h1773 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic38 _ _ _ Shared03.fact24 («conditional_rule.product-t2» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact849 : ¬(T2Space (sp20)) :=
  propLogic36 _ _ _ fact848 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact850 : TopologyByExample.DSpace (sp20) :=
  propLogic37 _ _ _ Shared03.fact937 fact815 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact851 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic6 _ _ _ Shared03.fact1597 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact852 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic37 _ _ _ Shared03.fact877 fact851 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact853 : TopologyByExample.SoberSpace (sp43) :=
  propLogic6 _ _ _ Shared01.fact683 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact854 : TopologyByExample.SoberSpace (sp20) :=
  propLogic37 _ _ _ Shared03.fact876 fact853 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact855 : ¬(AlexandrovDiscrete (sp43)) :=
  have _h1788 : Nonempty (sp74) := condition775
  have _h1789 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic38 _ _ _ Shared03.fact3 («conditional_rule.product-alexandrov» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact856 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic36 _ _ _ fact855 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact857 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  have _h1794 : Nonempty (sp74) := condition775
  have _h1795 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic64 _ _ _ _ _ Shared03.fact21 («conditional_rule.product-scott-transfers» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact858 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic36 _ _ _ fact857 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact859 : ¬(TopologyByExample.BSpace (sp43)) :=
  have _h1800 : Nonempty (sp74) := condition775
  have _h1801 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic38 _ _ _ Shared03.fact5 («conditional_rule.product-b-space» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact860 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic36 _ _ _ fact859 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact861 : ¬(TopologyByExample.CSpace (sp43)) :=
  have _h1806 : Nonempty (sp74) := condition775
  have _h1807 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic38 _ _ _ Shared03.fact4 («conditional_rule.product-c-space» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact862 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic36 _ _ _ fact861 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact863 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic36 _ _ _ fact823 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact864 : CompactSpace (sp20) :=
  propLogic37 _ _ _ Shared03.fact884 fact825 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact865 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic36 _ _ _ fact827 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact866 : ¬(PrespectralSpace (sp20)) :=
  propLogic36 _ _ _ fact829 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact867 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic36 _ _ _ fact831 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact868 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic36 _ _ _ fact833 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact869 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1824 : Nonempty (sp74) := condition775
  have _h1825 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic38 _ _ _ Shared03.fact1 («conditional_rule.product-zero-dimensional» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact870 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic36 _ _ _ fact869 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact871 : ¬(Finite (sp43)) :=
  have _h1830 : Nonempty (sp74) := condition775
  have _h1831 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic38 _ _ _ Shared03.fact16 («conditional_rule.product-finite» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact872 : ¬(Finite (sp20)) :=
  propLogic36 _ _ _ fact871 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact873 : ¬(Countable (sp43)) :=
  have _h1836 : Nonempty (sp74) := condition775
  have _h1837 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic38 _ _ _ Shared03.fact14 («conditional_rule.product-countable» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact874 : ¬(Countable (sp20)) :=
  propLogic36 _ _ _ fact873 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact875 : ¬(FirstCountableTopology (sp43)) :=
  have _h1842 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic21 _ _ Shared01.fact646 («conditional_rule.product-first-countable-first-factor» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact876 : ¬(FirstCountableTopology (sp20)) :=
  propLogic36 _ _ _ fact875 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact877 : ¬(SecondCountableTopology (sp43)) :=
  have _h1847 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition100
  propLogic21 _ _ Shared01.fact682 («conditional_rule.product-second-countable-first-factor» (X := (sp74)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact878 : ¬(SecondCountableTopology (sp20)) :=
  propLogic36 _ _ _ fact877 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact879 : BaireSpace (sp20) :=
  propLogic37 _ _ _ Shared02.fact1341 fact840 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact880 : T0Space (sp20) :=
  propLogic37 _ _ _ Shared03.fact914 fact842 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact881 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic14 _ _ fact724 («conditional_rule.open-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition882 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1858 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1858
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition883 : Nonempty (sp6) := by
  have h1859 : Nonempty TopologyByExample.PosetTwoZeros := condition882
  let : Nonempty TopologyByExample.PosetTwoZeros := h1859
  have h1857 : Nonempty (sp6) := inferInstance
  exact h1857
private theorem fact884 : ¬(T1Space (sp4)) :=
  have _h1860 : Nonempty (sp6) := condition883
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp6)))
private theorem fact885 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1863 : Nonempty (sp6) := condition883
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp6)))
private theorem fact886 : ¬(T2Space (sp4)) :=
  have _h1866 : Nonempty (sp6) := condition883
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp6)))
private theorem fact887 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic14 _ _ fact728 («conditional_rule.open-extension-d-space» (X := (sp6)))
private theorem fact888 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic14 _ _ fact729 («conditional_rule.open-extension-well-filtered» (X := (sp6)))
private theorem fact889 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic14 _ _ fact730 («conditional_rule.open-extension-sober» (X := (sp6)))
private theorem fact890 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic14 _ _ fact731 («conditional_rule.open-extension-alexandrov» (X := (sp6)))
private theorem fact891 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic18 _ _ fact732 («conditional_rule.open-extension-scott» (X := (sp6)))
private theorem fact892 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic14 _ _ fact733 («conditional_rule.open-extension-b-space» (X := (sp6)))
private theorem fact893 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic14 _ _ fact734 («conditional_rule.open-extension-c-space» (X := (sp6)))
private theorem fact894 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic14 _ _ fact735 («conditional_rule.open-extension-core-compact» (X := (sp6)))
private theorem fact895 : CompactSpace (sp4) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp6)))
private theorem fact896 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic14 _ _ fact738 («conditional_rule.open-extension-locally-compact» (X := (sp6)))
private theorem fact897 : ¬(PrespectralSpace (sp4)) :=
  propLogic14 _ _ fact739 («conditional_rule.open-extension-compact-open-basis» (X := (sp6)))
private theorem fact898 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic14 _ _ fact740 («conditional_rule.open-extension-coherent» (X := (sp6)))
private theorem fact899 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic14 _ _ fact741 («conditional_rule.open-extension-noetherian» (X := (sp6)))
private theorem fact900 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1895 : Nonempty (sp6) := condition883
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact901 : ¬(Finite (sp4)) :=
  propLogic14 _ _ fact743 («conditional_rule.open-extension-finite» (X := (sp6)))
private theorem fact902 : ¬(Countable (sp4)) :=
  propLogic14 _ _ fact744 («conditional_rule.open-extension-countable» (X := (sp6)))
private theorem fact903 : ¬(FirstCountableTopology (sp4)) :=
  propLogic14 _ _ fact745 («conditional_rule.open-extension-first-countable» (X := (sp6)))
private theorem fact904 : ¬(SecondCountableTopology (sp4)) :=
  propLogic14 _ _ fact746 («conditional_rule.open-extension-second-countable» (X := (sp6)))
private theorem fact905 : BaireSpace (sp4) :=
  propLogic18 _ _ fact747 («conditional_rule.open-extension-baire» (X := (sp6)))
private theorem fact906 : T0Space (sp4) :=
  propLogic18 _ _ fact748 («conditional_rule.open-extension-t0» (X := (sp6)))
private theorem fact907 : TopologyByExample.TDSpace (sp68) :=
  propLogic66 _ _ _ Shared03.fact1608 Shared03.fact1587 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact908 : T1Space (sp68) :=
  propLogic66 _ _ _ Shared02.fact930 Shared03.fact1561 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact909 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic12 _ _ _ Shared03.fact1576 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact910 : ¬(T2Space (sp68)) :=
  propLogic12 _ _ _ Shared01.fact686 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact911 : TopologyByExample.DSpace (sp68) :=
  propLogic66 _ _ _ Shared03.fact1605 Shared03.fact1562 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact912 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic66 _ _ _ Shared02.fact931 Shared03.fact1597 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact913 : TopologyByExample.SoberSpace (sp68) :=
  propLogic66 _ _ _ Shared02.fact929 Shared01.fact683 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact914 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic12 _ _ _ Shared01.fact647 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact915 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact680 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact916 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact657 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact917 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact656 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact918 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact667 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact919 : ¬(CompactSpace (sp68)) :=
  propLogic19 _ _ _ Shared02.fact353 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact920 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact655 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact921 : ¬(PrespectralSpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact922 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic66 _ _ _ Shared02.fact922 Shared03.fact1543 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact923 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact678 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact924 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact688 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact925 : ¬(Finite (sp68)) :=
  propLogic12 _ _ _ Shared01.fact674 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact926 : ¬(Countable (sp68)) :=
  propLogic19 _ _ _ Shared02.fact375 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact927 : ¬(FirstCountableTopology (sp68)) :=
  propLogic12 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact928 : ¬(SecondCountableTopology (sp68)) :=
  propLogic12 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact929 : BaireSpace (sp68) :=
  propLogic66 _ _ _ Shared02.fact919 Shared01.fact660 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact930 : T0Space (sp68) :=
  propLogic66 _ _ _ Shared03.fact1612 Shared03.fact1591 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp74)))
private theorem fact931 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact932 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact931 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact933 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact932 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact934 : R0Space TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact933 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact935 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact936 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact935 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact937 : T0Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact936 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact938 : T1Space TopologyByExample.SequentialFan :=
  propLogic46 _ _ _ fact934 fact937 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact939 : T1Space (sp72) :=
  propLogic29 _ _ fact938 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact940 : TopologyByExample.TDSpace (sp72) :=
  propLogic1 _ _ fact939 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp72)))
private theorem fact941 : TopologyByExample.TDSpace (sp64) :=
  propLogic66 _ _ _ Shared03.fact1608 fact940 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact942 : T1Space (sp64) :=
  propLogic66 _ _ _ Shared02.fact930 fact939 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact943 : TopologyByExample.KCSpace (sp72) := TopologyByExample.DomainTheorySeedValues.opcSequentialFan_kcSpace
private theorem fact944 : TopologyByExample.KCSpace (sp64) :=
  propLogic66 _ _ _ Shared02.fact921 fact943 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact945 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact946 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact945 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact947 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic47 _ _ _ fact933 fact946 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact948 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact949 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic31 _ _ _ fact947 fact948 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact950 : ¬(T2Space (sp72)) :=
  propLogic59 _ _ _ fact949 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact951 : ¬(T2Space (sp64)) :=
  propLogic12 _ _ _ fact950 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact952 : TopologyByExample.DSpace (sp72) :=
  propLogic1 _ _ fact939 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp72)))
private theorem fact953 : TopologyByExample.DSpace (sp64) :=
  propLogic66 _ _ _ Shared03.fact1605 fact952 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact954 : T25Space TopologyByExample.SequentialFan :=
  propLogic8 _ _ _ fact937 fact933 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact955 : T2Space TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact954 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact956 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic60 _ _ _ _ _ _ _ _ _ _ fact955 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact957 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic66 _ _ _ Shared02.fact931 fact956 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact958 : TopologyByExample.SoberSpace (sp72) :=
  propLogic105 _ _ _ _ _ _ _ _ _ _ fact955 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact959 : TopologyByExample.SoberSpace (sp64) :=
  propLogic66 _ _ _ Shared02.fact929 fact958 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact960 : ¬(FirstCountableTopology (sp72)) :=
  propLogic21 _ _ fact948 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact961 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic2 _ _ fact960 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp72)))
private theorem fact962 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic12 _ _ _ fact961 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact963 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic7 _ _ _ fact940 fact961 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp72)))
private theorem fact964 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic12 _ _ _ fact963 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact965 : ¬(LocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact949 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact966 : ¬(LocallyCompactSpace (sp72)) :=
  propLogic54 _ _ _ _ _ _ _ _ _ _ fact965 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact967 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic2 _ _ fact966 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp72)))
private theorem fact968 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic2 _ _ fact967 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp72)))
private theorem fact969 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic12 _ _ _ fact968 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact970 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic12 _ _ _ fact967 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact971 : TopologyByExample.SoberSpace TopologyByExample.SequentialFan :=
  propLogic10 _ _ _ fact936 fact937 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.SequentialFan)))
private theorem fact972 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.SequentialFan) :=
  propLogic33 _ _ _ fact971 fact965 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact973 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  propLogic57 _ _ _ _ fact972 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact974 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic12 _ _ _ fact973 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact975 : ¬(CompactSpace (sp64)) :=
  propLogic19 _ _ _ Shared02.fact353 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact976 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic12 _ _ _ fact966 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact977 : ¬(PrespectralSpace (sp72)) :=
  propLogic2 _ _ fact966 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp72)))
private theorem fact978 : ¬(PrespectralSpace (sp64)) :=
  propLogic12 _ _ _ fact977 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact979 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic56 _ _ _ _ _ _ _ _ _ _ fact955 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact980 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic66 _ _ _ Shared02.fact922 fact979 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact981 : BaireSpace TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact936 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact982 : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogic23 _ _ fact948 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact983 : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact982 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact984 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.SequentialFan) :=
  propLogic113 _ _ _ _ _ fact945 fact938 fact981 fact983 (fun _ _ _ _ ↦ «conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact985 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic21 _ _ fact984 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.SequentialFan)))
private theorem fact986 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic12 _ _ _ fact985 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact987 : ¬(CompletelyRegularSpace (sp72)) :=
  propLogic84 _ _ _ _ fact938 fact949 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.SequentialFan)))
private theorem fact988 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic23 _ _ fact987 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp72)))
private theorem fact989 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic12 _ _ _ fact988 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact990 : ¬(Finite (sp72)) :=
  propLogic27 _ _ fact983 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact991 : ¬(Finite (sp64)) :=
  propLogic12 _ _ _ fact990 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact992 : ¬(Countable (sp64)) :=
  propLogic19 _ _ _ Shared02.fact375 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact993 : ¬(FirstCountableTopology (sp64)) :=
  propLogic12 _ _ _ fact960 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact994 : ¬(SecondCountableTopology (sp72)) :=
  propLogic21 _ _ fact982 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact995 : ¬(SecondCountableTopology (sp64)) :=
  propLogic12 _ _ _ fact994 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact996 : BaireSpace (sp72) :=
  propLogic81 _ _ fact981 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact997 : BaireSpace (sp64) :=
  propLogic66 _ _ _ Shared02.fact919 fact996 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact998 : T0Space (sp72) :=
  propLogic29 _ _ fact937 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact999 : T0Space (sp64) :=
  propLogic66 _ _ _ Shared03.fact1612 fact998 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact1000 : ¬(T1Space (sp18)) :=
  propLogic12 _ _ _ Shared02.fact227 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1001 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic12 _ _ _ Shared02.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1002 : ¬(T2Space (sp18)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1003 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1004 : TopologyByExample.TDSpace (sp29) :=
  propLogic83 _ _ _ Shared03.fact1587 Shared03.fact1806 («conditional_rule.sum-t-d» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1005 : ¬(T1Space (sp29)) :=
  propLogic38 _ _ _ Shared03.fact916 («conditional_rule.sum-t1» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1006 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact904 («conditional_rule.sum-kc-space» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1007 : ¬(T2Space (sp29)) :=
  propLogic38 _ _ _ Shared03.fact918 («conditional_rule.sum-t2» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1008 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact896 («conditional_rule.sum-d-space» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1009 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact903 («conditional_rule.sum-well-filtered» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1010 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact910 («conditional_rule.sum-sober» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1011 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic35 _ _ _ Shared01.fact647 («conditional_rule.sum-alexandrov» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1012 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact898 («conditional_rule.sum-scott» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1013 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic35 _ _ _ Shared01.fact657 («conditional_rule.sum-b-space» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1014 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic35 _ _ _ Shared01.fact656 («conditional_rule.sum-c-space» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1015 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic35 _ _ _ Shared01.fact667 («conditional_rule.sum-core-compact» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1016 : CompactSpace (sp29) :=
  propLogic83 _ _ _ Shared03.fact1548 Shared03.fact883 («conditional_rule.sum-compact» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1017 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic35 _ _ _ Shared01.fact655 («conditional_rule.sum-locally-compact» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1018 : ¬(PrespectralSpace (sp29)) :=
  propLogic35 _ _ _ Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1019 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic83 _ _ _ Shared03.fact1543 Shared02.fact439 («conditional_rule.sum-coherent» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1020 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic35 _ _ _ Shared01.fact678 («conditional_rule.sum-noetherian» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1021 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact923 («conditional_rule.sum-zero-dimensional» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1022 : ¬(Finite (sp29)) :=
  propLogic38 _ _ _ Shared03.fact899 («conditional_rule.sum-finite» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1023 : ¬(Countable (sp29)) :=
  propLogic38 _ _ _ Shared03.fact894 («conditional_rule.sum-countable» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1024 : ¬(FirstCountableTopology (sp29)) :=
  propLogic35 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1025 : ¬(SecondCountableTopology (sp29)) :=
  propLogic38 _ _ _ Shared03.fact908 («conditional_rule.sum-second-countable» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1026 : BaireSpace (sp29) :=
  propLogic83 _ _ _ Shared01.fact660 Shared03.fact872 («conditional_rule.sum-baire» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1027 : T0Space (sp29) :=
  propLogic83 _ _ _ Shared03.fact1591 Shared03.fact902 («conditional_rule.sum-t0» (X := (sp74)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1028 : TopologyByExample.TDSpace (sp58) :=
  propLogic83 _ _ _ Shared03.fact436 Shared03.fact1587 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1029 : T1Space (sp58) :=
  propLogic83 _ _ _ Shared03.fact417 Shared03.fact1561 («conditional_rule.sum-t1» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1030 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic35 _ _ _ Shared03.fact435 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1031 : ¬(T2Space (sp58)) :=
  propLogic35 _ _ _ Shared03.fact439 («conditional_rule.sum-t2» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1032 : TopologyByExample.DSpace (sp58) :=
  propLogic83 _ _ _ Shared03.fact418 Shared03.fact1562 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1033 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic35 _ _ _ Shared03.fact419 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1034 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic35 _ _ _ Shared03.fact420 («conditional_rule.sum-sober» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1035 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic35 _ _ _ Shared03.fact416 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1036 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic35 _ _ _ Shared03.fact437 («conditional_rule.sum-scott» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1037 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic35 _ _ _ Shared03.fact422 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1038 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic35 _ _ _ Shared03.fact421 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1039 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic38 _ _ _ Shared01.fact667 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1040 : CompactSpace (sp58) :=
  propLogic83 _ _ _ Shared03.fact426 Shared03.fact1548 («conditional_rule.sum-compact» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1041 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic38 _ _ _ Shared01.fact655 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1042 : ¬(PrespectralSpace (sp58)) :=
  propLogic38 _ _ _ Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1043 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic83 _ _ _ Shared03.fact425 Shared03.fact1543 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1044 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic38 _ _ _ Shared01.fact678 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1045 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic35 _ _ _ Shared03.fact441 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1046 : ¬(Finite (sp58)) :=
  propLogic35 _ _ _ Shared03.fact434 («conditional_rule.sum-finite» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1047 : ¬(Countable (sp58)) :=
  propLogic35 _ _ _ Shared03.fact432 («conditional_rule.sum-countable» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1048 : ¬(FirstCountableTopology (sp58)) :=
  propLogic35 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1049 : ¬(SecondCountableTopology (sp58)) :=
  propLogic35 _ _ _ Shared03.fact433 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1050 : BaireSpace (sp58) :=
  propLogic83 _ _ _ Shared03.fact423 Shared01.fact660 («conditional_rule.sum-baire» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1051 : T0Space (sp58) :=
  propLogic83 _ _ _ Shared03.fact438 Shared03.fact1591 («conditional_rule.sum-t0» (X := (CofiniteTopology ℝ)) (Y := (sp74)))
private theorem fact1052 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic19 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1053 : ¬(T1Space (sp53)) :=
  propLogic19 _ _ _ Shared03.fact950 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1054 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic12 _ _ _ Shared03.fact1576 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1055 : ¬(T2Space (sp53)) :=
  propLogic12 _ _ _ Shared01.fact686 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1056 : TopologyByExample.DSpace (sp53) :=
  propLogic66 _ _ _ Shared03.fact937 Shared03.fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1057 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic66 _ _ _ Shared03.fact877 Shared03.fact1597 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1058 : TopologyByExample.SoberSpace (sp53) :=
  propLogic66 _ _ _ Shared03.fact876 Shared01.fact683 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1059 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic12 _ _ _ Shared01.fact647 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1060 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact680 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1061 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact657 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1062 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact656 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1063 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact667 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1064 : CompactSpace (sp53) :=
  propLogic66 _ _ _ Shared03.fact884 Shared03.fact1548 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1065 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact655 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1066 : ¬(PrespectralSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1067 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic66 _ _ _ Shared02.fact1342 Shared03.fact1543 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1068 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact678 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1069 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact688 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1070 : ¬(Finite (sp53)) :=
  propLogic12 _ _ _ Shared01.fact674 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1071 : ¬(Countable (sp53)) :=
  propLogic19 _ _ _ Shared03.fact935 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1072 : ¬(FirstCountableTopology (sp53)) :=
  propLogic12 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1073 : ¬(SecondCountableTopology (sp53)) :=
  propLogic12 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1074 : BaireSpace (sp53) :=
  propLogic66 _ _ _ Shared02.fact1341 Shared01.fact660 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1075 : T0Space (sp53) :=
  propLogic66 _ _ _ Shared03.fact914 Shared03.fact1591 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp74)))
private theorem fact1076 : TopologyByExample.TDSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact1805 fact940 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1077 : T1Space (sp57) :=
  propLogic83 _ _ _ Shared02.fact1735 fact939 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1078 : TopologyByExample.KCSpace (sp57) :=
  propLogic83 _ _ _ Shared02.fact1713 fact943 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1079 : ¬(T2Space (sp57)) :=
  propLogic38 _ _ _ fact950 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1080 : TopologyByExample.DSpace (sp57) :=
  propLogic83 _ _ _ Shared02.fact1725 fact952 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1081 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic83 _ _ _ Shared02.fact1736 fact956 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1082 : TopologyByExample.SoberSpace (sp57) :=
  propLogic83 _ _ _ Shared02.fact1729 fact958 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1083 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic38 _ _ _ fact961 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1084 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic38 _ _ _ fact963 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1085 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic38 _ _ _ fact968 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1086 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic38 _ _ _ fact967 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1087 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic38 _ _ _ fact973 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1088 : CompactSpace (sp72) :=
  propLogic15 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1089 : CompactSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact1785 fact1088 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1090 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic38 _ _ _ fact966 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1091 : ¬(PrespectralSpace (sp57)) :=
  propLogic38 _ _ _ fact977 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1092 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic83 _ _ _ Shared02.fact1714 fact979 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1093 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic38 _ _ _ fact985 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1094 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic38 _ _ _ fact988 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1095 : ¬(Finite (sp57)) :=
  propLogic38 _ _ _ fact990 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1096 : ¬(Countable (sp57)) :=
  propLogic35 _ _ _ Shared02.fact1722 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1097 : ¬(FirstCountableTopology (sp57)) :=
  propLogic38 _ _ _ fact960 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1098 : ¬(SecondCountableTopology (sp57)) :=
  propLogic38 _ _ _ fact994 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1099 : BaireSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact1782 fact996 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1100 : T0Space (sp57) :=
  propLogic83 _ _ _ Shared03.fact1812 fact998 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp72)))
private theorem fact1101 : TopologyByExample.TDSpace (sp10) :=
  propLogic66 _ _ _ Shared03.fact1587 Shared00.fact926 («conditional_rule.sum-t-d» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1102 : ¬(T1Space (sp10)) :=
  propLogic12 _ _ _ Shared00.fact929 («conditional_rule.sum-t1» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1103 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic19 _ _ _ Shared03.fact1576 («conditional_rule.sum-kc-space» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1104 : ¬(T2Space (sp10)) :=
  propLogic19 _ _ _ Shared01.fact686 («conditional_rule.sum-t2» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1105 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic12 _ _ _ Shared00.fact909 («conditional_rule.sum-d-space» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1106 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic12 _ _ _ Shared00.fact932 («conditional_rule.sum-well-filtered» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1107 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic12 _ _ _ Shared00.fact922 («conditional_rule.sum-sober» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1108 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic19 _ _ _ Shared01.fact647 («conditional_rule.sum-alexandrov» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1109 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic19 _ _ _ Shared01.fact680 («conditional_rule.sum-scott» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1110 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic19 _ _ _ Shared01.fact657 («conditional_rule.sum-b-space» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1111 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic19 _ _ _ Shared01.fact656 («conditional_rule.sum-c-space» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1112 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic19 _ _ _ Shared01.fact667 («conditional_rule.sum-core-compact» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1113 : CompactSpace (sp10) :=
  propLogic66 _ _ _ Shared03.fact1548 Shared00.fact895 («conditional_rule.sum-compact» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1114 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic19 _ _ _ Shared01.fact655 («conditional_rule.sum-locally-compact» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1115 : ¬(PrespectralSpace (sp10)) :=
  propLogic19 _ _ _ Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1116 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic12 _ _ _ Shared00.fact892 («conditional_rule.sum-coherent» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1117 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic19 _ _ _ Shared01.fact678 («conditional_rule.sum-noetherian» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1118 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic19 _ _ _ Shared01.fact688 («conditional_rule.sum-zero-dimensional» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1119 : ¬(Finite (sp10)) :=
  propLogic19 _ _ _ Shared01.fact674 («conditional_rule.sum-finite» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1120 : Countable (sp10) :=
  propLogic66 _ _ _ Shared01.fact669 Shared00.fact907 («conditional_rule.sum-countable» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1121 : ¬(FirstCountableTopology (sp10)) :=
  propLogic19 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1122 : ¬(SecondCountableTopology (sp10)) :=
  propLogic19 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1123 : BaireSpace (sp10) :=
  propLogic66 _ _ _ Shared01.fact660 Shared00.fact888 («conditional_rule.sum-baire» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1124 : T0Space (sp10) :=
  propLogic66 _ _ _ Shared03.fact1591 Shared00.fact927 («conditional_rule.sum-t0» (X := (sp74)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1125 : TopologyByExample.TDSpace (sp19) :=
  propLogic18 _ _ fact336 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1126 : Nonempty (sp40) := by
  have h2339 : Nonempty (OnePoint ℚ) := condition99
  let : Nonempty (OnePoint ℚ) := h2339
  have h2338 : Nonempty (sp40) := inferInstance
  exact h2338
private theorem fact1127 : ¬(T1Space (sp19)) :=
  have _h2340 : Nonempty (sp40) := condition1126
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1128 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2343 : Nonempty (sp40) := condition1126
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1129 : ¬(T2Space (sp19)) :=
  have _h2346 : Nonempty (sp40) := condition1126
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1130 : TopologyByExample.DSpace (sp19) :=
  propLogic18 _ _ fact340 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1131 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic14 _ _ fact341 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1132 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic14 _ _ fact342 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1133 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic13 _ _ fact343 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1134 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic25 _ _ _ fact344 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1135 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic14 _ _ fact345 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1136 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic14 _ _ fact346 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1137 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic14 _ _ fact347 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1138 : CompactSpace (sp19) :=
  propLogic18 _ _ fact348 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1139 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic14 _ _ fact349 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1140 : ¬(PrespectralSpace (sp19)) :=
  propLogic14 _ _ fact350 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1141 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic14 _ _ fact351 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1142 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic14 _ _ fact352 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1143 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2375 : Nonempty (sp40) := condition1126
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1144 : ¬(Finite (sp19)) :=
  propLogic14 _ _ fact354 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1145 : Countable (sp19) :=
  propLogic18 _ _ fact355 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1146 : ¬(FirstCountableTopology (sp19)) :=
  propLogic14 _ _ fact356 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1147 : ¬(SecondCountableTopology (sp19)) :=
  propLogic14 _ _ fact357 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1148 : BaireSpace (sp19) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1149 : T0Space (sp19) :=
  propLogic18 _ _ fact359 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1150 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic34 _ _ _ Shared03.fact249 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1151 : ¬(T1Space (sp14)) :=
  propLogic34 _ _ _ Shared03.fact1092 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1152 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic34 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1153 : ¬(T2Space (sp14)) :=
  propLogic34 _ _ _ Shared03.fact1094 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1154 : TopologyByExample.DSpace (sp14) :=
  propLogic37 _ _ _ Shared03.fact219 fact780 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1155 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic6 _ _ _ Shared03.fact1597 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1156 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic37 _ _ _ Shared03.fact1059 fact1155 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1157 : TopologyByExample.SoberSpace (sp36) :=
  propLogic6 _ _ _ Shared01.fact683 Shared03.fact965 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1158 : TopologyByExample.SoberSpace (sp14) :=
  propLogic37 _ _ _ Shared03.fact1058 fact1157 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1159 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic34 _ _ _ Shared03.fact1052 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1160 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  have _h2411 : Nonempty (sp74) := condition775
  have _h2412 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic39 _ _ _ _ _ Shared01.fact680 («conditional_rule.product-scott-transfers» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1161 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic36 _ _ _ fact1160 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1162 : ¬(TopologyByExample.BSpace (sp36)) :=
  have _h2417 : Nonempty (sp74) := condition775
  have _h2418 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic35 _ _ _ Shared01.fact657 («conditional_rule.product-b-space» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1163 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic36 _ _ _ fact1162 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1164 : ¬(TopologyByExample.CSpace (sp36)) :=
  have _h2423 : Nonempty (sp74) := condition775
  have _h2424 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic35 _ _ _ Shared01.fact656 («conditional_rule.product-c-space» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1165 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic36 _ _ _ fact1164 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1166 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic36 _ _ _ fact788 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1167 : CompactSpace (sp14) :=
  propLogic37 _ _ _ Shared03.fact286 fact790 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1168 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic36 _ _ _ fact792 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1169 : ¬(PrespectralSpace (sp14)) :=
  propLogic36 _ _ _ fact794 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1170 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic36 _ _ _ fact796 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1171 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic36 _ _ _ fact798 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1172 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic34 _ _ _ Shared03.fact1099 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1173 : ¬(Finite (sp14)) :=
  propLogic34 _ _ _ Shared03.fact1077 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1174 : Countable (sp36) :=
  propLogic6 _ _ _ Shared01.fact669 Shared03.fact1474 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1175 : Countable (sp14) :=
  propLogic37 _ _ _ Shared03.fact227 fact1174 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1176 : ¬(FirstCountableTopology (sp36)) :=
  have _h2449 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic21 _ _ Shared01.fact646 («conditional_rule.product-first-countable-first-factor» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1177 : ¬(FirstCountableTopology (sp14)) :=
  propLogic36 _ _ _ fact1176 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1178 : ¬(SecondCountableTopology (sp36)) :=
  have _h2454 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic21 _ _ Shared01.fact682 («conditional_rule.product-second-countable-first-factor» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1179 : ¬(SecondCountableTopology (sp14)) :=
  propLogic36 _ _ _ fact1178 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1180 : BaireSpace (sp14) :=
  propLogic37 _ _ _ Shared02.fact1487 fact805 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1181 : T0Space (sp14) :=
  propLogic37 _ _ _ Shared03.fact254 fact807 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact1182 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h2462 : Nonempty (sp74) := condition775
  have _h2463 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic70 _ _ _ Shared02.fact650 («conditional_rule.product-kc-space-factors» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1183 : ¬(T2Space (sp36)) :=
  have _h2466 : Nonempty (sp74) := condition775
  have _h2467 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic38 _ _ _ Shared02.fact657 («conditional_rule.product-t2» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1184 : ¬(AlexandrovDiscrete (sp36)) :=
  have _h2470 : Nonempty (sp74) := condition775
  have _h2471 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic35 _ _ _ Shared01.fact647 («conditional_rule.product-alexandrov» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1185 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h2474 : Nonempty (sp74) := condition775
  have _h2475 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic38 _ _ _ Shared02.fact660 («conditional_rule.product-zero-dimensional» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1186 : ¬(Finite (sp36)) :=
  have _h2478 : Nonempty (sp74) := condition775
  have _h2479 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition395
  propLogic38 _ _ _ Shared02.fact648 («conditional_rule.product-finite» (X := (sp74)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1187 : TopologyByExample.TDSpace (sp50) :=
  propLogic83 _ _ _ Shared03.fact1587 Shared03.fact1821 («conditional_rule.sum-t-d» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1188 : T1Space (sp50) :=
  propLogic83 _ _ _ Shared03.fact1561 Shared03.fact1817 («conditional_rule.sum-t1» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1189 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic35 _ _ _ Shared03.fact1576 («conditional_rule.sum-kc-space» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1190 : ¬(T2Space (sp50)) :=
  propLogic35 _ _ _ Shared01.fact686 («conditional_rule.sum-t2» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1191 : TopologyByExample.DSpace (sp50) :=
  propLogic83 _ _ _ Shared03.fact1562 Shared03.fact1833 («conditional_rule.sum-d-space» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1192 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic83 _ _ _ Shared03.fact1597 Shared03.fact1842 («conditional_rule.sum-well-filtered» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1193 : TopologyByExample.SoberSpace (sp50) :=
  propLogic83 _ _ _ Shared01.fact683 Shared03.fact1838 («conditional_rule.sum-sober» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1194 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic35 _ _ _ Shared01.fact647 («conditional_rule.sum-alexandrov» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1195 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic35 _ _ _ Shared01.fact680 («conditional_rule.sum-scott» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1196 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic35 _ _ _ Shared01.fact657 («conditional_rule.sum-b-space» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1197 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic35 _ _ _ Shared01.fact656 («conditional_rule.sum-c-space» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1198 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic35 _ _ _ Shared01.fact667 («conditional_rule.sum-core-compact» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1199 : CompactSpace (sp50) :=
  propLogic83 _ _ _ Shared03.fact1548 Shared03.fact1827 («conditional_rule.sum-compact» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1200 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic35 _ _ _ Shared01.fact655 («conditional_rule.sum-locally-compact» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1201 : ¬(PrespectralSpace (sp50)) :=
  propLogic35 _ _ _ Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1202 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1826 («conditional_rule.sum-coherent» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1203 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic35 _ _ _ Shared01.fact678 («conditional_rule.sum-noetherian» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1204 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic35 _ _ _ Shared01.fact688 («conditional_rule.sum-zero-dimensional» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1205 : ¬(Finite (sp50)) :=
  propLogic35 _ _ _ Shared01.fact674 («conditional_rule.sum-finite» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1206 : Countable (sp50) :=
  propLogic83 _ _ _ Shared01.fact669 Shared03.fact1832 («conditional_rule.sum-countable» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1207 : ¬(FirstCountableTopology (sp50)) :=
  propLogic35 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1208 : ¬(SecondCountableTopology (sp50)) :=
  propLogic35 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1209 : BaireSpace (sp50) :=
  propLogic83 _ _ _ Shared01.fact660 Shared03.fact1825 («conditional_rule.sum-baire» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1210 : T0Space (sp50) :=
  propLogic83 _ _ _ Shared03.fact1591 Shared03.fact1839 («conditional_rule.sum-t0» (X := (sp74)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1211 : TopologyByExample.TDSpace (sp52) :=
  propLogic66 _ _ _ Shared00.fact593 fact940 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1212 : T1Space (sp52) :=
  propLogic66 _ _ _ Shared03.fact1228 fact939 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1213 : TopologyByExample.KCSpace (sp52) :=
  propLogic66 _ _ _ Shared00.fact579 fact943 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1214 : ¬(T2Space (sp52)) :=
  propLogic12 _ _ _ fact950 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1215 : TopologyByExample.DSpace (sp52) :=
  propLogic66 _ _ _ Shared00.fact588 fact952 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1216 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic66 _ _ _ Shared00.fact595 fact956 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1217 : TopologyByExample.SoberSpace (sp52) :=
  propLogic66 _ _ _ Shared03.fact1218 fact958 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1218 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic19 _ _ _ Shared00.fact571 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1219 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic19 _ _ _ Shared00.fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1220 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic19 _ _ _ Shared00.fact574 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1221 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic19 _ _ _ Shared00.fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1222 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic19 _ _ _ Shared03.fact1219 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1223 : ¬(CompactSpace (sp52)) :=
  propLogic19 _ _ _ Shared00.fact582 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1224 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic19 _ _ _ Shared03.fact1212 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1225 : ¬(PrespectralSpace (sp52)) :=
  propLogic19 _ _ _ Shared03.fact1213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1226 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic66 _ _ _ Shared00.fact580 fact979 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1227 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic19 _ _ _ Shared00.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1228 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic12 _ _ _ fact988 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1229 : ¬(Finite (sp52)) :=
  propLogic19 _ _ _ Shared00.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1230 : Countable (sp72) :=
  propLogic29 _ _ fact945 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1231 : Countable (sp52) :=
  propLogic66 _ _ _ Shared03.fact1223 fact1230 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1232 : ¬(FirstCountableTopology (sp52)) :=
  propLogic12 _ _ _ fact960 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1233 : ¬(SecondCountableTopology (sp52)) :=
  propLogic12 _ _ _ fact994 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1234 : BaireSpace (sp52) :=
  propLogic66 _ _ _ Shared03.fact1203 fact996 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1235 : T0Space (sp52) :=
  propLogic66 _ _ _ Shared03.fact1250 fact998 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp72)))
private theorem fact1236 : TopologyByExample.TDSpace (sp49) :=
  propLogic83 _ _ _ Shared03.fact1587 Shared03.fact1016 («conditional_rule.sum-t-d» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1237 : ¬(T1Space (sp49)) :=
  propLogic38 _ _ _ Shared03.fact1019 («conditional_rule.sum-t1» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1238 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic38 _ _ _ Shared03.fact1274 («conditional_rule.sum-kc-space» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1239 : ¬(T2Space (sp49)) :=
  propLogic38 _ _ _ Shared03.fact1291 («conditional_rule.sum-t2» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1240 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic38 _ _ _ Shared03.fact1003 («conditional_rule.sum-d-space» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1241 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic38 _ _ _ Shared03.fact1013 («conditional_rule.sum-well-filtered» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1242 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic38 _ _ _ Shared03.fact1014 («conditional_rule.sum-sober» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1243 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic35 _ _ _ Shared01.fact647 («conditional_rule.sum-alexandrov» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1244 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic35 _ _ _ Shared01.fact680 («conditional_rule.sum-scott» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1245 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic35 _ _ _ Shared01.fact657 («conditional_rule.sum-b-space» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1246 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic35 _ _ _ Shared01.fact656 («conditional_rule.sum-c-space» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic35 _ _ _ Shared01.fact667 («conditional_rule.sum-core-compact» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1248 : CompactSpace (sp49) :=
  propLogic83 _ _ _ Shared03.fact1548 Shared02.fact619 («conditional_rule.sum-compact» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1249 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic35 _ _ _ Shared01.fact655 («conditional_rule.sum-locally-compact» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1250 : ¬(PrespectralSpace (sp49)) :=
  propLogic35 _ _ _ Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1251 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic83 _ _ _ Shared03.fact1543 Shared02.fact618 («conditional_rule.sum-coherent» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1252 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic35 _ _ _ Shared01.fact678 («conditional_rule.sum-noetherian» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1253 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic38 _ _ _ Shared03.fact1295 («conditional_rule.sum-zero-dimensional» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1254 : ¬(Finite (sp49)) :=
  propLogic38 _ _ _ Shared03.fact1273 («conditional_rule.sum-finite» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1255 : Countable (sp49) :=
  propLogic83 _ _ _ Shared01.fact669 Shared03.fact1009 («conditional_rule.sum-countable» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1256 : ¬(FirstCountableTopology (sp49)) :=
  propLogic35 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1257 : ¬(SecondCountableTopology (sp49)) :=
  propLogic35 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1258 : BaireSpace (sp49) :=
  propLogic83 _ _ _ Shared01.fact660 Shared03.fact999 («conditional_rule.sum-baire» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1259 : T0Space (sp49) :=
  propLogic83 _ _ _ Shared03.fact1591 Shared03.fact1012 («conditional_rule.sum-t0» (X := (sp74)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1260 : TopologyByExample.TDSpace (sp54) :=
  propLogic18 _ _ fact516 («conditional_rule.closed-extension-t-d» (X := (sp75)))
private theorem fact1261 : ¬(T1Space (sp54)) :=
  have _h2630 : Nonempty (sp75) := condition518
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp75)))
private theorem fact1262 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2633 : Nonempty (sp75) := condition518
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp75)))
private theorem fact1263 : ¬(T2Space (sp54)) :=
  have _h2636 : Nonempty (sp75) := condition518
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp75)))
private theorem fact1264 : TopologyByExample.DSpace (sp54) :=
  propLogic18 _ _ fact522 («conditional_rule.closed-extension-d-space» (X := (sp75)))
private theorem fact1265 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic14 _ _ fact524 («conditional_rule.closed-extension-well-filtered» (X := (sp75)))
private theorem fact1266 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic14 _ _ fact526 («conditional_rule.closed-extension-sober» (X := (sp75)))
private theorem fact1267 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic13 _ _ fact528 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp75)))
private theorem fact1268 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic25 _ _ _ fact530 («conditional_rule.closed-extension-scott» (X := (sp75)))
private theorem fact1269 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic14 _ _ fact532 («conditional_rule.closed-extension-b-space» (X := (sp75)))
private theorem fact1270 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic14 _ _ fact534 («conditional_rule.closed-extension-c-space» (X := (sp75)))
private theorem fact1271 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic14 _ _ fact536 («conditional_rule.closed-extension-core-compact» (X := (sp75)))
private theorem fact1272 : CompactSpace (sp54) :=
  propLogic18 _ _ fact563 («conditional_rule.closed-extension-compact» (X := (sp75)))
private theorem fact1273 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic14 _ _ fact539 («conditional_rule.closed-extension-locally-compact» (X := (sp75)))
private theorem fact1274 : ¬(PrespectralSpace (sp54)) :=
  propLogic14 _ _ fact541 («conditional_rule.closed-extension-compact-open-basis» (X := (sp75)))
private theorem fact1275 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic18 _ _ fact543 («conditional_rule.closed-extension-coherent» (X := (sp75)))
private theorem fact1276 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic14 _ _ fact545 («conditional_rule.closed-extension-noetherian» (X := (sp75)))
private theorem fact1277 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2665 : Nonempty (sp75) := condition518
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp75)))
private theorem fact1278 : ¬(Finite (sp54)) :=
  propLogic14 _ _ fact548 («conditional_rule.closed-extension-finite» (X := (sp75)))
private theorem fact1279 : Countable (sp54) :=
  propLogic18 _ _ fact550 («conditional_rule.closed-extension-countable» (X := (sp75)))
private theorem fact1280 : ¬(FirstCountableTopology (sp54)) :=
  propLogic14 _ _ fact552 («conditional_rule.closed-extension-first-countable» (X := (sp75)))
private theorem fact1281 : ¬(SecondCountableTopology (sp54)) :=
  propLogic14 _ _ fact554 («conditional_rule.closed-extension-second-countable» (X := (sp75)))
private theorem fact1282 : BaireSpace (sp54) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp75)))
private theorem fact1283 : T0Space (sp54) :=
  propLogic18 _ _ fact558 («conditional_rule.closed-extension-t0» (X := (sp75)))
private theorem fact1284 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic19 _ _ _ Shared03.fact249 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1285 : ¬(T1Space (sp51)) :=
  propLogic19 _ _ _ Shared03.fact1092 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1286 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic19 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1287 : ¬(T2Space (sp51)) :=
  propLogic19 _ _ _ Shared03.fact1094 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1288 : TopologyByExample.DSpace (sp51) :=
  propLogic66 _ _ _ Shared03.fact219 Shared03.fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1289 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic66 _ _ _ Shared03.fact1059 Shared03.fact1597 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1290 : TopologyByExample.SoberSpace (sp51) :=
  propLogic66 _ _ _ Shared03.fact1058 Shared01.fact683 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1291 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic19 _ _ _ Shared03.fact1052 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1292 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic12 _ _ _ Shared01.fact680 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1293 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic12 _ _ _ Shared01.fact657 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1294 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic12 _ _ _ Shared01.fact656 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1295 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic12 _ _ _ Shared01.fact667 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1296 : CompactSpace (sp51) :=
  propLogic66 _ _ _ Shared03.fact286 Shared03.fact1548 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1297 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic12 _ _ _ Shared01.fact655 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1298 : ¬(PrespectralSpace (sp51)) :=
  propLogic12 _ _ _ Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1299 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic66 _ _ _ Shared03.fact1423 Shared03.fact1543 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1300 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic12 _ _ _ Shared01.fact678 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1301 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic19 _ _ _ Shared03.fact1099 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1302 : ¬(Finite (sp51)) :=
  propLogic19 _ _ _ Shared03.fact1077 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1303 : Countable (sp51) :=
  propLogic66 _ _ _ Shared03.fact227 Shared01.fact669 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1304 : ¬(FirstCountableTopology (sp51)) :=
  propLogic12 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1305 : ¬(SecondCountableTopology (sp51)) :=
  propLogic12 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1306 : BaireSpace (sp51) :=
  propLogic66 _ _ _ Shared02.fact1487 Shared01.fact660 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1307 : T0Space (sp51) :=
  propLogic66 _ _ _ Shared03.fact254 Shared03.fact1591 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact1308 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic12 _ _ _ Shared01.fact1265 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1309 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic36 _ _ _ fact1308 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1310 : ¬(T1Space (sp12)) :=
  propLogic19 _ _ _ Shared00.fact618 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1311 : ¬(T1Space (sp5)) :=
  propLogic36 _ _ _ fact1310 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1312 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic19 _ _ _ Shared00.fact612 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1313 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic36 _ _ _ fact1312 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1314 : ¬(T2Space (sp12)) :=
  propLogic19 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1315 : ¬(T2Space (sp5)) :=
  propLogic36 _ _ _ fact1314 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1316 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic19 _ _ _ Shared02.fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1317 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic36 _ _ _ fact1316 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1318 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic19 _ _ _ Shared00.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1319 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic36 _ _ _ fact1318 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1320 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic19 _ _ _ Shared00.fact616 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1321 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic36 _ _ _ fact1320 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1322 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic12 _ _ _ Shared01.fact1240 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1323 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic36 _ _ _ fact1322 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1324 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic66 _ _ _ Shared02.fact1568 Shared03.fact1757 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1325 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic37 _ _ _ Shared03.fact771 fact1324 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1326 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic12 _ _ _ Shared01.fact1243 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1327 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic36 _ _ _ fact1326 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1328 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic34 _ _ _ Shared03.fact1344 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1329 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic66 _ _ _ Shared00.fact605 Shared01.fact1256 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1330 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic37 _ _ _ Shared03.fact1358 fact1329 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1331 : CompactSpace (sp12) :=
  propLogic66 _ _ _ Shared00.fact602 Shared02.fact1509 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1332 : CompactSpace (sp5) :=
  propLogic37 _ _ _ Shared02.fact1534 fact1331 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1333 : LocallyCompactSpace (sp12) :=
  propLogic66 _ _ _ Shared00.fact604 Shared01.fact1260 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1334 : LocallyCompactSpace (sp5) :=
  propLogic37 _ _ _ Shared03.fact1357 fact1333 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1335 : ¬(PrespectralSpace (sp12)) :=
  propLogic12 _ _ _ Shared01.fact1254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1336 : ¬(PrespectralSpace (sp5)) :=
  propLogic36 _ _ _ fact1335 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1337 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic12 _ _ _ Shared03.fact1745 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1338 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic36 _ _ _ fact1337 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1339 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic12 _ _ _ Shared01.fact1261 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1340 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic36 _ _ _ fact1339 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1341 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic19 _ _ _ Shared00.fact620 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1342 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic36 _ _ _ fact1341 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1343 : ¬(Finite (sp12)) :=
  propLogic19 _ _ _ Shared00.fact610 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1344 : ¬(Finite (sp5)) :=
  propLogic36 _ _ _ fact1343 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1345 : ¬(Countable (sp12)) :=
  propLogic19 _ _ _ Shared02.fact1560 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1346 : ¬(Countable (sp5)) :=
  propLogic36 _ _ _ fact1345 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1347 : FirstCountableTopology (sp12) :=
  propLogic66 _ _ _ Shared00.fact611 Shared03.fact1752 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1348 : FirstCountableTopology (sp5) :=
  propLogic37 _ _ _ Shared03.fact762 fact1347 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1349 : ¬(SecondCountableTopology (sp12)) :=
  propLogic19 _ _ _ Shared00.fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1350 : ¬(SecondCountableTopology (sp5)) :=
  propLogic36 _ _ _ fact1349 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1351 : BaireSpace (sp12) :=
  propLogic66 _ _ _ Shared02.fact1552 Shared03.fact1742 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1352 : BaireSpace (sp5) :=
  propLogic37 _ _ _ Shared03.fact1348 fact1351 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1353 : T0Space (sp12) :=
  propLogic66 _ _ _ Shared02.fact1573 Shared03.fact1766 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1354 : T0Space (sp5) :=
  propLogic37 _ _ _ Shared03.fact784 fact1353 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp12)))
private theorem fact1355 : TopologyByExample.CSpace (sp12) :=
  propLogic66 _ _ _ Shared00.fact599 Shared03.fact1755 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1356 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic12 _ _ _ fact637 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1357 : ¬(T1Space (sp13)) :=
  propLogic19 _ _ _ Shared03.fact1618 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1358 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic19 _ _ _ Shared02.fact1195 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1359 : ¬(T2Space (sp13)) :=
  propLogic19 _ _ _ Shared02.fact1202 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1360 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic12 _ _ _ Shared02.fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1361 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic12 _ _ _ fact1360 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1362 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic12 _ _ _ Shared00.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1363 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic12 _ _ _ fact1362 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1364 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic12 _ _ _ Shared00.fact616 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1365 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic12 _ _ _ fact1364 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1366 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic12 _ _ _ fact645 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1367 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact770 fact647 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1368 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic12 _ _ _ fact649 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1369 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic12 _ _ _ fact651 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1370 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact297 fact653 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1371 : CompactSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact284 fact655 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1372 : LocallyCompactSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact296 fact657 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1373 : PrespectralSpace (sp13) :=
  propLogic66 _ _ _ Shared02.fact1111 fact659 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1374 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic19 _ _ _ Shared03.fact279 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1375 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic19 _ _ _ Shared03.fact328 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1376 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic19 _ _ _ Shared02.fact1207 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1377 : ¬(Finite (sp13)) :=
  propLogic19 _ _ _ Shared03.fact1653 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1378 : ¬(Countable (sp13)) :=
  propLogic12 _ _ _ fact667 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1379 : FirstCountableTopology (sp13) :=
  propLogic66 _ _ _ Shared03.fact760 fact669 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1380 : ¬(SecondCountableTopology (sp13)) :=
  propLogic12 _ _ _ fact671 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1381 : BaireSpace (sp31) :=
  propLogic66 _ _ _ Shared03.fact1348 Shared02.fact1552 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1382 : BaireSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact1500 fact1381 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1383 : T0Space (sp13) :=
  propLogic66 _ _ _ Shared03.fact349 fact674 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp31)))
private theorem fact1384 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic12 _ _ _ Shared03.fact345 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1385 : ¬(T1Space (sp17)) :=
  propLogic19 _ _ _ Shared00.fact618 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1386 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic19 _ _ _ Shared00.fact612 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1387 : ¬(T2Space (sp17)) :=
  propLogic19 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1388 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic19 _ _ _ Shared02.fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1389 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic19 _ _ _ Shared00.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1390 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic19 _ _ _ Shared00.fact616 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1391 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic12 _ _ _ Shared02.fact1145 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1392 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic66 _ _ _ Shared02.fact1568 Shared02.fact1172 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1393 : TopologyByExample.BSpace (sp17) :=
  propLogic66 _ _ _ Shared00.fact597 Shared02.fact1146 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1394 : TopologyByExample.CSpace (sp17) :=
  propLogic66 _ _ _ Shared00.fact599 Shared02.fact1153 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1395 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic66 _ _ _ Shared00.fact605 Shared03.fact298 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1396 : CompactSpace (sp17) :=
  propLogic66 _ _ _ Shared00.fact602 Shared03.fact287 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1397 : LocallyCompactSpace (sp17) :=
  propLogic66 _ _ _ Shared00.fact604 Shared03.fact324 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1398 : PrespectralSpace (sp17) :=
  propLogic66 _ _ _ Shared00.fact603 Shared02.fact1158 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1399 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic12 _ _ _ Shared03.fact281 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1400 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic12 _ _ _ Shared03.fact329 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1401 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic19 _ _ _ Shared00.fact620 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1402 : ¬(Finite (sp17)) :=
  propLogic19 _ _ _ Shared00.fact610 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1403 : ¬(Countable (sp17)) :=
  propLogic19 _ _ _ Shared02.fact1560 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1404 : FirstCountableTopology (sp17) :=
  propLogic66 _ _ _ Shared00.fact611 Shared03.fact1506 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1405 : ¬(SecondCountableTopology (sp17)) :=
  propLogic19 _ _ _ Shared00.fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1406 : BaireSpace (sp17) :=
  propLogic66 _ _ _ Shared02.fact1552 Shared03.fact1501 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1407 : T0Space (sp17) :=
  propLogic66 _ _ _ Shared02.fact1573 Shared03.fact350 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1408 : TopologyByExample.TDSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact1609 Shared00.fact617 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1409 : ¬(T1Space (sp46)) :=
  propLogic12 _ _ _ Shared00.fact618 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1410 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact612 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1411 : ¬(T2Space (sp46)) :=
  propLogic12 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1412 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic12 _ _ _ Shared02.fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1413 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1414 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact616 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1415 : AlexandrovDiscrete (sp46) :=
  propLogic66 _ _ _ Shared03.fact295 Shared00.fact596 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1416 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact770 Shared02.fact1568 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1417 : TopologyByExample.BSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact767 Shared00.fact597 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1418 : TopologyByExample.CSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact768 Shared00.fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1419 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact297 Shared00.fact605 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1420 : CompactSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact284 Shared00.fact602 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1421 : LocallyCompactSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact296 Shared00.fact604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1422 : PrespectralSpace (sp46) :=
  propLogic66 _ _ _ Shared02.fact1111 Shared00.fact603 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1423 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic19 _ _ _ Shared03.fact279 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1424 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic19 _ _ _ Shared03.fact328 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1425 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact620 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1426 : ¬(Finite (sp46)) :=
  propLogic12 _ _ _ Shared00.fact610 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1427 : ¬(Countable (sp46)) :=
  propLogic12 _ _ _ Shared02.fact1560 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1428 : FirstCountableTopology (sp46) :=
  propLogic66 _ _ _ Shared03.fact760 Shared00.fact611 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1429 : ¬(SecondCountableTopology (sp46)) :=
  propLogic12 _ _ _ Shared00.fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1430 : BaireSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact1500 Shared02.fact1552 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1431 : T0Space (sp46) :=
  propLogic66 _ _ _ Shared03.fact349 Shared02.fact1573 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1432 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic36 _ _ _ fact637 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1433 : ¬(T1Space (sp31)) :=
  propLogic12 _ _ _ Shared00.fact618 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1434 : ¬(T1Space (sp8)) :=
  propLogic36 _ _ _ fact1433 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1435 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic12 _ _ _ Shared00.fact612 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1436 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic36 _ _ _ fact1435 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1437 : ¬(T2Space (sp31)) :=
  propLogic12 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1438 : ¬(T2Space (sp8)) :=
  propLogic36 _ _ _ fact1437 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1439 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic36 _ _ _ fact1360 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1440 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic36 _ _ _ fact1362 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1441 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic36 _ _ _ fact1364 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1442 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic36 _ _ _ fact645 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1443 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic37 _ _ _ Shared02.fact1380 fact647 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1444 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic36 _ _ _ fact649 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1445 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic36 _ _ _ fact651 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1446 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic37 _ _ _ Shared02.fact1367 fact653 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1447 : CompactSpace (sp8) :=
  propLogic37 _ _ _ Shared02.fact1508 fact655 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1448 : LocallyCompactSpace (sp8) :=
  propLogic37 _ _ _ Shared03.fact1737 fact657 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1449 : ¬(PrespectralSpace (sp8)) :=
  propLogic34 _ _ _ Shared02.fact1352 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1450 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic37 _ _ _ Shared02.fact1363 fact661 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1451 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic34 _ _ _ Shared01.fact1679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1452 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic12 _ _ _ Shared00.fact620 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1453 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic36 _ _ _ fact1452 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1454 : ¬(Finite (sp31)) :=
  propLogic12 _ _ _ Shared00.fact610 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1455 : ¬(Finite (sp8)) :=
  propLogic36 _ _ _ fact1454 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1456 : ¬(Countable (sp8)) :=
  propLogic36 _ _ _ fact667 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1457 : FirstCountableTopology (sp8) :=
  propLogic37 _ _ _ Shared03.fact1751 fact669 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1458 : ¬(SecondCountableTopology (sp8)) :=
  propLogic36 _ _ _ fact671 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1459 : BaireSpace (sp8) :=
  propLogic37 _ _ _ Shared02.fact1360 fact1381 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1460 : T0Space (sp8) :=
  propLogic37 _ _ _ Shared03.fact1765 fact674 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp31)))
private theorem fact1461 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic19 _ _ _ Shared02.fact1373 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1462 : ¬(T1Space (sp32)) :=
  propLogic12 _ _ _ Shared00.fact618 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1463 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic12 _ _ _ Shared00.fact612 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1464 : ¬(T2Space (sp32)) :=
  propLogic12 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1465 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic12 _ _ _ Shared02.fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1466 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic12 _ _ _ Shared00.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1467 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic12 _ _ _ Shared00.fact616 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1468 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic19 _ _ _ Shared02.fact1350 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1469 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic66 _ _ _ Shared02.fact1380 Shared02.fact1568 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1470 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic19 _ _ _ Shared02.fact1353 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1471 : TopologyByExample.CSpace (sp32) :=
  propLogic66 _ _ _ Shared03.fact1736 Shared00.fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1472 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic66 _ _ _ Shared02.fact1367 Shared00.fact605 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1473 : CompactSpace (sp32) :=
  propLogic66 _ _ _ Shared02.fact1508 Shared00.fact602 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1474 : LocallyCompactSpace (sp32) :=
  propLogic66 _ _ _ Shared03.fact1737 Shared00.fact604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1475 : ¬(PrespectralSpace (sp32)) :=
  propLogic19 _ _ _ Shared02.fact1352 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1476 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic66 _ _ _ Shared02.fact1363 Shared02.fact1556 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1477 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic19 _ _ _ Shared01.fact1679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1478 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic12 _ _ _ Shared00.fact620 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1479 : ¬(Finite (sp32)) :=
  propLogic12 _ _ _ Shared00.fact610 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1480 : ¬(Countable (sp32)) :=
  propLogic12 _ _ _ Shared02.fact1560 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1481 : FirstCountableTopology (sp32) :=
  propLogic66 _ _ _ Shared03.fact1751 Shared00.fact611 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1482 : ¬(SecondCountableTopology (sp32)) :=
  propLogic12 _ _ _ Shared00.fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1483 : BaireSpace (sp32) :=
  propLogic66 _ _ _ Shared02.fact1360 Shared02.fact1552 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1484 : T0Space (sp32) :=
  propLogic66 _ _ _ Shared03.fact1765 Shared02.fact1573 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1485 : TopologyByExample.ScatteredSpace (sp60) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1486 : T0Space (sp60) :=
  propLogic0 _ _ fact1485 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (sp60)))
private theorem fact1487 : AlexandrovDiscrete (sp60) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1488 : TopologyByExample.TDSpace (sp60) :=
  propLogic47 _ _ _ fact1486 fact1487 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (sp60)))
private theorem fact1489 : PreirreducibleSpace (sp60) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1490 : ∀ S : Set (Set (sp60)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact1489 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (sp60)))
private theorem fact1491 : ¬(Countable (sp60)) :=
  have h3093 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3093
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3093
    exact (not_countable))
private theorem fact1492 : ¬(DiscreteTopology (sp60)) :=
  propLogic50 _ _ _ fact1490 fact1491 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (sp60)) (h1 := h1))
private theorem fact1493 : ¬(T1Space (sp60)) :=
  propLogic43 _ _ _ fact1487 fact1492 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp60)))
private theorem fact1494 : FirstCountableTopology (sp60) :=
  propLogic0 _ _ fact1487 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp60)))
private theorem fact1495 : ¬(Finite (sp60)) :=
  have h3103 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3103
  have h3104 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3103
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3104
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3103
    let h_infinite := h3104
    exact (Infinite.not_finite))
private theorem fact1496 : ¬(Subsingleton (sp60)) :=
  propLogic23 _ _ fact1495 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp60)))
private theorem fact1497 : ¬(T2Space (sp60)) :=
  propLogic43 _ _ _ fact1489 fact1496 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (sp60)))
private theorem fact1498 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp60)) :=
  propLogic43 _ _ _ fact1494 fact1497 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp60)))
private theorem fact1499 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic2 _ _ fact1498 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp60)))
private theorem fact1500 : TopologyByExample.DSpace (sp60) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_dSpace
private theorem fact1501 : TopologyByExample.SoberSpace (sp60) :=
  propLogic10 _ _ _ fact1485 fact1486 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (sp60)))
private theorem fact1502 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic0 _ _ fact1501 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp60)))
private theorem fact1503 : TopologyByExample.BSpace (sp60) :=
  propLogic0 _ _ fact1487 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (sp60)))
private theorem fact1504 : TopologyByExample.CSpace (sp60) :=
  propLogic0 _ _ fact1503 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp60)))
private theorem fact1505 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic46 _ _ _ fact1504 fact1500 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp60)))
private theorem fact1506 : LocallyCompactSpace (sp60) :=
  propLogic0 _ _ fact1487 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (sp60)))
private theorem fact1507 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic1 _ _ fact1506 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp60)))
private theorem fact1508 : ¬(LindelofSpace (sp60)) :=
  have h3126 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3126
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3126
    exact (TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology))
private theorem fact1509 : ¬(SigmaCompactSpace (sp60)) :=
  propLogic23 _ _ fact1508 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (sp60)))
private theorem fact1510 : ¬(CompactSpace (sp60)) :=
  propLogic2 _ _ fact1509 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp60)))
private theorem fact1511 : PrespectralSpace (sp60) :=
  propLogic0 _ _ fact1503 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp60)))
private theorem fact1512 : TopologyByExample.CoherentSpace (sp60) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_coherentSpace
private theorem fact1513 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic151 _ _ _ _ fact1487 fact1500 fact1495 (fun _ _ _ ↦ «conditional_rule.noetherian-alexandrov-d-space-implies-finite» (X := (sp60)))
private theorem fact1514 : LocallyConnectedSpace (sp60) :=
  propLogic0 _ _ fact1489 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp60)))
private theorem fact1515 : ¬(TopologyByExample.CountablyMetacompactSpace (sp60)) :=
  have h3139 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3139
  have h3140 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3139
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3140
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3139
    let h_infinite := h3140
    exact (TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite))
private theorem fact1516 : ¬(TopologyByExample.CountablyParacompactSpace (sp60)) :=
  propLogic23 _ _ fact1515 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (sp60)))
private theorem fact1517 : ¬(PerfectlyNormalSpace (sp60)) :=
  propLogic23 _ _ fact1516 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (sp60)))
private theorem fact1518 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic43 _ _ _ fact1514 fact1517 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp60)))
private theorem fact1519 : ¬(SecondCountableTopology (sp60)) :=
  propLogic23 _ _ fact1508 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (sp60)))
private theorem fact1520 : BaireSpace (sp60) :=
  propLogic1 _ _ fact1485 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (sp60)))
private theorem fact1521 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic19 _ _ _ Shared02.fact1463 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1522 : ¬(T1Space (sp39)) :=
  propLogic12 _ _ _ Shared00.fact618 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1523 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic12 _ _ _ Shared00.fact612 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1524 : ¬(T2Space (sp39)) :=
  propLogic12 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1525 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic12 _ _ _ Shared02.fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1526 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic12 _ _ _ Shared00.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1527 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic12 _ _ _ Shared00.fact616 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1528 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic19 _ _ _ Shared02.fact1441 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1529 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic66 _ _ _ Shared01.fact849 Shared02.fact1568 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1530 : TopologyByExample.BSpace (sp39) :=
  propLogic66 _ _ _ Shared02.fact1443 Shared00.fact597 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1531 : TopologyByExample.CSpace (sp39) :=
  propLogic66 _ _ _ Shared02.fact1445 Shared00.fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1532 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic66 _ _ _ Shared02.fact1453 Shared00.fact605 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1533 : CompactSpace (sp39) :=
  propLogic66 _ _ _ Shared01.fact839 Shared00.fact602 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1534 : LocallyCompactSpace (sp39) :=
  propLogic66 _ _ _ Shared02.fact1452 Shared00.fact604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1535 : PrespectralSpace (sp39) :=
  propLogic66 _ _ _ Shared02.fact1450 Shared00.fact603 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1536 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic66 _ _ _ Shared02.fact1447 Shared02.fact1556 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1537 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic19 _ _ _ Shared01.fact848 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1538 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic12 _ _ _ Shared00.fact620 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1539 : ¬(Finite (sp39)) :=
  propLogic12 _ _ _ Shared00.fact610 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1540 : ¬(Countable (sp39)) :=
  propLogic12 _ _ _ Shared02.fact1560 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1541 : FirstCountableTopology (sp39) :=
  propLogic66 _ _ _ Shared02.fact1457 Shared00.fact611 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1542 : ¬(SecondCountableTopology (sp39)) :=
  propLogic12 _ _ _ Shared00.fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1543 : BaireSpace (sp39) :=
  propLogic66 _ _ _ Shared01.fact837 Shared02.fact1552 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1544 : T0Space (sp39) :=
  propLogic66 _ _ _ Shared02.fact1438 Shared02.fact1573 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1545 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic35 _ _ _ Shared03.fact249 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1546 : ¬(T1Space (sp42)) :=
  propLogic35 _ _ _ Shared03.fact1092 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1547 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic35 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1548 : ¬(T2Space (sp42)) :=
  propLogic35 _ _ _ Shared03.fact1094 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1549 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic38 _ _ _ Shared02.fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1550 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic38 _ _ _ Shared00.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1551 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic38 _ _ _ Shared00.fact616 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1552 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic35 _ _ _ Shared03.fact1052 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1553 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic83 _ _ _ Shared03.fact1434 Shared02.fact1568 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1554 : TopologyByExample.BSpace (sp42) :=
  propLogic83 _ _ _ Shared03.fact207 Shared00.fact597 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1555 : TopologyByExample.CSpace (sp42) :=
  propLogic83 _ _ _ Shared03.fact208 Shared00.fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1556 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic83 _ _ _ Shared03.fact210 Shared00.fact605 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1557 : CompactSpace (sp42) :=
  propLogic83 _ _ _ Shared03.fact286 Shared00.fact602 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1558 : LocallyCompactSpace (sp42) :=
  propLogic83 _ _ _ Shared03.fact209 Shared00.fact604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1559 : PrespectralSpace (sp42) :=
  propLogic83 _ _ _ Shared03.fact1426 Shared00.fact603 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1560 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic83 _ _ _ Shared03.fact1423 Shared02.fact1556 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1561 : TopologicalSpace.NoetherianSpace (sp42) :=
  propLogic83 _ _ _ Shared03.fact285 Shared02.fact1555 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1562 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic35 _ _ _ Shared03.fact1099 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1563 : ¬(Finite (sp42)) :=
  propLogic35 _ _ _ Shared03.fact1077 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1564 : ¬(Countable (sp42)) :=
  propLogic38 _ _ _ Shared02.fact1560 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1565 : FirstCountableTopology (sp42) :=
  propLogic83 _ _ _ Shared03.fact229 Shared00.fact611 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1566 : ¬(SecondCountableTopology (sp42)) :=
  propLogic38 _ _ _ Shared00.fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1567 : BaireSpace (sp42) :=
  propLogic83 _ _ _ Shared02.fact1487 Shared02.fact1552 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1568 : T0Space (sp42) :=
  propLogic83 _ _ _ Shared03.fact254 Shared02.fact1573 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1569 : TopologyByExample.TDSpace (sp71) :=
  propLogic29 _ _ Shared03.fact1608 («conditional_rule.closed-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1570 : ¬(T1Space (sp71)) :=
  have _h3247 : Nonempty (ℝ × ℝ) := condition287
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1571 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h3250 : Nonempty (ℝ × ℝ) := condition287
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1572 : ¬(T2Space (sp71)) :=
  have _h3253 : Nonempty (ℝ × ℝ) := condition287
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1573 : TopologyByExample.DSpace (sp71) :=
  propLogic29 _ _ Shared03.fact1605 («conditional_rule.closed-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1574 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic29 _ _ Shared02.fact931 («conditional_rule.closed-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1575 : TopologyByExample.SoberSpace (sp71) :=
  propLogic29 _ _ Shared02.fact929 («conditional_rule.closed-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1576 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic21 _ _ Shared02.fact329 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℝ × ℝ)))
private theorem fact1577 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic122 _ _ _ Shared02.fact403 («conditional_rule.closed-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1578 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic27 _ _ Shared02.fact338 («conditional_rule.closed-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1579 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic27 _ _ Shared02.fact344 («conditional_rule.closed-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1580 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic29 _ _ Shared03.fact1602 («conditional_rule.closed-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1581 : ¬(CompactSpace (sp71)) :=
  propLogic27 _ _ Shared02.fact353 («conditional_rule.closed-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1582 : LocallyCompactSpace (sp71) :=
  propLogic29 _ _ Shared02.fact926 («conditional_rule.closed-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1583 : ¬(PrespectralSpace (sp71)) :=
  propLogic27 _ _ Shared02.fact356 («conditional_rule.closed-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1584 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic29 _ _ Shared02.fact922 («conditional_rule.closed-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1585 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic27 _ _ Shared02.fact399 («conditional_rule.closed-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1586 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h3282 : Nonempty (ℝ × ℝ) := condition287
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1587 : ¬(Finite (sp71)) :=
  propLogic27 _ _ Shared02.fact388 («conditional_rule.closed-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1588 : ¬(Countable (sp71)) :=
  propLogic27 _ _ Shared02.fact375 («conditional_rule.closed-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1589 : FirstCountableTopology (sp71) :=
  propLogic29 _ _ Shared02.fact925 («conditional_rule.closed-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1590 : SecondCountableTopology (sp71) :=
  propLogic29 _ _ Shared02.fact927 («conditional_rule.closed-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1591 : BaireSpace (sp71) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1592 : T0Space (sp71) :=
  propLogic29 _ _ Shared03.fact1612 («conditional_rule.closed-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1593 : TopologyByExample.TDSpace (sp73) :=
  propLogic29 _ _ Shared03.fact1608 («conditional_rule.open-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1594 : ¬(T1Space (sp73)) :=
  have _h3299 : Nonempty (ℝ × ℝ) := condition287
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1595 : ¬(TopologyByExample.KCSpace (sp73)) :=
  have _h3302 : Nonempty (ℝ × ℝ) := condition287
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1596 : ¬(T2Space (sp73)) :=
  have _h3305 : Nonempty (ℝ × ℝ) := condition287
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1597 : TopologyByExample.DSpace (sp73) :=
  propLogic29 _ _ Shared03.fact1605 («conditional_rule.open-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1598 : TopologyByExample.WellFilteredSpace (sp73) :=
  propLogic29 _ _ Shared02.fact931 («conditional_rule.open-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1599 : TopologyByExample.SoberSpace (sp73) :=
  propLogic29 _ _ Shared02.fact929 («conditional_rule.open-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1600 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic27 _ _ Shared02.fact329 («conditional_rule.open-extension-alexandrov» (X := (ℝ × ℝ)))
private theorem fact1601 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic27 _ _ Shared02.fact403 («conditional_rule.open-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1602 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic27 _ _ Shared02.fact338 («conditional_rule.open-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1603 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic27 _ _ Shared02.fact344 («conditional_rule.open-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1604 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic29 _ _ Shared03.fact1602 («conditional_rule.open-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1605 : CompactSpace (sp73) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1606 : LocallyCompactSpace (sp73) :=
  propLogic29 _ _ Shared02.fact926 («conditional_rule.open-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1607 : ¬(PrespectralSpace (sp73)) :=
  propLogic27 _ _ Shared02.fact356 («conditional_rule.open-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1608 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic29 _ _ Shared02.fact922 («conditional_rule.open-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1609 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic27 _ _ Shared02.fact399 («conditional_rule.open-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1610 : ¬(ZeroDimensionalSpace (sp73)) :=
  have _h3334 : Nonempty (ℝ × ℝ) := condition287
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1611 : ¬(Finite (sp73)) :=
  propLogic27 _ _ Shared02.fact388 («conditional_rule.open-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1612 : ¬(Countable (sp73)) :=
  propLogic27 _ _ Shared02.fact375 («conditional_rule.open-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1613 : FirstCountableTopology (sp73) :=
  propLogic29 _ _ Shared02.fact925 («conditional_rule.open-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1614 : SecondCountableTopology (sp73) :=
  propLogic29 _ _ Shared02.fact927 («conditional_rule.open-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1615 : BaireSpace (sp73) :=
  propLogic29 _ _ Shared02.fact919 («conditional_rule.open-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1616 : T0Space (sp73) :=
  propLogic29 _ _ Shared03.fact1612 («conditional_rule.open-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1617 : ¬(T1Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic38 _ _ _ Shared03.fact1180 («conditional_rule.sum-t1» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1618 : ¬(T1Space (sp23)) :=
  propLogic35 _ _ _ fact1617 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1619 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic38 _ _ _ Shared03.fact808 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1620 : ¬(T2Space (sp23)) :=
  propLogic38 _ _ _ Shared03.fact816 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1621 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic38 _ _ _ Shared03.fact340 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1622 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic38 _ _ _ Shared03.fact341 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1623 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic38 _ _ _ Shared03.fact265 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1624 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic38 _ _ _ Shared03.fact332 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1625 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic38 _ _ _ Shared03.fact271 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1626 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic38 _ _ _ Shared03.fact270 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1627 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic152 _ _ _ Shared03.fact474 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1628 : ¬(CompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic35 _ _ _ fact1627 («conditional_rule.sum-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1629 : ¬(CompactSpace (sp23)) :=
  propLogic35 _ _ _ fact1628 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1630 : TopologyByExample.SoberSpace (OnePoint ℕ) :=
  propLogic105 _ _ _ _ _ _ _ _ _ _ Shared03.fact470 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1631 : LocallyCompactSpace (OnePoint ℕ) :=
  propLogic47 _ _ _ fact1630 Shared02.fact1584 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint ℕ)))
private theorem fact1632 : LocallyCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic106 _ _ _ fact1631 Shared03.fact476 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1633 : LocallyCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic83 _ _ _ fact1632 Shared03.fact825 («conditional_rule.sum-locally-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1634 : LocallyCompactSpace (sp23) :=
  propLogic83 _ _ _ fact1633 Shared03.fact300 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1635 : ¬(PrespectralSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic38 _ _ _ Shared03.fact830 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1636 : ¬(PrespectralSpace (sp23)) :=
  propLogic35 _ _ _ fact1635 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1637 : TopologyByExample.CoherentSpace (OnePoint ℕ) :=
  propLogic56 _ _ _ _ _ _ _ _ _ _ Shared03.fact470 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
private theorem fact1638 : TopologyByExample.CoherentSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic106 _ _ _ fact1637 Shared03.fact472 («conditional_rule.sum-coherent» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1639 : TopologyByExample.CoherentSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic83 _ _ _ fact1638 Shared03.fact1168 («conditional_rule.sum-coherent» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1640 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic83 _ _ _ fact1639 Shared02.fact700 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1641 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic152 _ _ _ Shared03.fact486 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1642 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic35 _ _ _ fact1641 («conditional_rule.sum-noetherian» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1643 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic35 _ _ _ fact1642 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1644 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic38 _ _ _ Shared03.fact820 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1645 : ¬(Finite (sp23)) :=
  propLogic38 _ _ _ Shared03.fact314 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1646 : ¬(FirstCountableTopology (sp23)) :=
  propLogic38 _ _ _ Shared03.fact264 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1647 : ¬(SecondCountableTopology (sp23)) :=
  propLogic38 _ _ _ Shared03.fact336 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1648 : ¬(BaireSpace (sp23)) :=
  propLogic38 _ _ _ Shared03.fact799 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1649 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic35 _ _ _ Shared02.fact1601 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1650 : ¬(T1Space (sp48)) :=
  propLogic35 _ _ _ fact1617 («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1651 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact941 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1652 : ¬(T2Space (sp48)) :=
  propLogic38 _ _ _ Shared03.fact952 («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1653 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic35 _ _ _ Shared02.fact1598 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1654 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact242 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1655 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact243 («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1656 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic38 _ _ _ Shared03.fact716 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1657 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact740 («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1658 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact719 («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1659 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact718 («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1660 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic83 _ _ _ Shared02.fact1589 Shared03.fact206 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1661 : ¬(CompactSpace (sp48)) :=
  propLogic35 _ _ _ fact1628 («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1662 : LocallyCompactSpace (sp48) :=
  propLogic83 _ _ _ fact1633 Shared03.fact205 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1663 : ¬(PrespectralSpace (sp48)) :=
  propLogic35 _ _ _ fact1635 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1664 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic83 _ _ _ fact1639 Shared03.fact727 («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1665 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic35 _ _ _ fact1642 («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1666 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact956 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1667 : ¬(Finite (sp48)) :=
  propLogic38 _ _ _ Shared03.fact735 («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1668 : Countable (sp48) :=
  propLogic83 _ _ _ Shared02.fact1594 Shared03.fact721 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1669 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3457 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder)))
    have h3456 : ∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder := propLogic132 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) Shared03.fact479 Shared03.fact463 h3457
    exact h3456
private theorem fact1670 : ∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic29 _ _ Shared03.fact481 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1671 : FirstCountableTopology (OnePoint ℕ) := by
  first
  | infer_instance
  |
    have h3460 : (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) → (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint ℕ)) := by
      clear * -
      let X : Type _ := OnePoint ℕ
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint ℕ))
    have h3455 : FirstCountableTopology (OnePoint ℕ) := propLogic47 (∀ S : Set (Set (OnePoint ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint ℕ)) (∃ o : LinearOrder (OnePoint ℕ), @OrderTopology (OnePoint ℕ) _ o.toPreorder) fact1669 fact1670 h3460
    exact h3455
private theorem fact1672 : FirstCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic106 _ _ _ fact1671 Shared03.fact485 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1673 : FirstCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic83 _ _ _ fact1672 Shared03.fact1173 («conditional_rule.sum-first-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1674 : FirstCountableTopology (sp48) :=
  propLogic83 _ _ _ fact1673 Shared03.fact226 («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1675 : TopologyByExample.EmbeddableInRealLine (OnePoint ℕ) :=
  propLogic133 _ _ _ _ _ _ _ _ Shared03.fact463 Shared03.fact479 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact1676 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic0 _ _ fact1675 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact1677 : SecondCountableTopology (OnePoint ℕ ⊕ ℕ) :=
  propLogic106 _ _ _ fact1676 Shared03.fact484 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1678 : SecondCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic83 _ _ _ fact1677 Shared03.fact1172 («conditional_rule.sum-second-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1679 : SecondCountableTopology (sp48) :=
  propLogic83 _ _ _ fact1678 Shared03.fact225 («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1680 : ¬(BaireSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact724 («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1681 : T0Space (sp48) :=
  propLogic83 _ _ _ Shared02.fact1607 Shared03.fact253 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact1682 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact252 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1683 : ¬(T1Space (sp30)) :=
  propLogic19 _ _ _ Shared01.fact254 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1684 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact243 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1685 : ¬(T2Space (sp30)) :=
  propLogic19 _ _ _ Shared01.fact255 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1686 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact234 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1687 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact256 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1688 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact250 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1689 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic19 _ _ _ Shared01.fact219 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1690 : T1Space (OnePoint ℕ) :=
  propLogic29 _ _ Shared03.fact482 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact1691 : TopologyByExample.TDSpace (OnePoint ℕ) :=
  propLogic1 _ _ fact1690 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℕ)))
private theorem fact1692 : ¬(DiscreteTopology (OnePoint ℕ)) :=
  propLogic13 _ _ Shared03.fact474 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact1693 : ¬(AlexandrovDiscrete (OnePoint ℕ)) :=
  propLogic3 _ _ _ fact1690 fact1692 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact1694 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ)) :=
  propLogic7 _ _ _ fact1691 fact1693 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1695 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic153 _ _ _ fact1694 («conditional_rule.sum-scott» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1696 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic12 _ _ _ fact1695 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1697 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact220 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1698 : ¬(TopologyByExample.CSpace (OnePoint ℕ)) :=
  propLogic7 _ _ _ fact1691 fact1693 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint ℕ)))
private theorem fact1699 : ¬(TopologyByExample.CSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic153 _ _ _ fact1698 («conditional_rule.sum-c-space» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1700 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic12 _ _ _ fact1699 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1701 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic66 _ _ _ Shared01.fact230 Shared02.fact1585 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1702 : ¬(CompactSpace (sp30)) :=
  propLogic12 _ _ _ fact1627 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1703 : LocallyCompactSpace (sp30) :=
  propLogic66 _ _ _ Shared01.fact244 fact1632 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1704 : ¬(PrespectralSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact226 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1705 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic66 _ _ _ Shared01.fact223 fact1638 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1706 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact246 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1707 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic19 _ _ _ Shared01.fact257 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1708 : ¬(Finite (sp30)) :=
  propLogic19 _ _ _ Shared01.fact238 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1709 : Countable (sp30) :=
  propLogic66 _ _ _ Shared01.fact232 Shared02.fact1592 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1710 : FirstCountableTopology (sp30) :=
  propLogic66 _ _ _ Shared01.fact241 fact1672 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1711 : SecondCountableTopology (sp30) :=
  propLogic66 _ _ _ Shared01.fact247 fact1677 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1712 : BaireSpace (OnePoint ℕ) :=
  propLogic81 _ _ Shared03.fact468 («conditional_rule.one-point-compactification-baire» (X := (ℕ)))
private theorem fact1713 : BaireSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic106 _ _ _ fact1712 Shared03.fact468 («conditional_rule.sum-baire» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact1714 : BaireSpace (sp30) :=
  propLogic66 _ _ _ Shared01.fact221 fact1713 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1715 : T0Space (sp30) :=
  propLogic66 _ _ _ Shared01.fact253 Shared02.fact1605 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ ⊕ ℕ)))
private theorem fact1716 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic19 _ _ _ Shared01.fact252 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1717 : ¬(T1Space (sp37)) :=
  propLogic19 _ _ _ Shared01.fact254 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1718 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic19 _ _ _ Shared01.fact243 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1719 : ¬(T2Space (sp37)) :=
  propLogic19 _ _ _ Shared01.fact255 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1720 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic19 _ _ _ Shared01.fact234 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1721 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic19 _ _ _ Shared01.fact256 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1722 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic19 _ _ _ Shared01.fact250 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1723 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic19 _ _ _ Shared01.fact219 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1724 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic12 _ _ _ fact1694 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1725 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic19 _ _ _ Shared01.fact220 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1726 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic12 _ _ _ fact1698 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1727 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic66 _ _ _ Shared01.fact230 Shared02.fact1584 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1728 : CompactSpace (OnePoint ℕ) :=
  propLogic15 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact1729 : CompactSpace (sp37) :=
  propLogic66 _ _ _ Shared01.fact225 fact1728 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1730 : LocallyCompactSpace (sp37) :=
  propLogic66 _ _ _ Shared01.fact244 fact1631 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1731 : ¬(PrespectralSpace (sp37)) :=
  propLogic19 _ _ _ Shared01.fact226 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1732 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic66 _ _ _ Shared01.fact223 fact1637 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1733 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic19 _ _ _ Shared01.fact246 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1734 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic19 _ _ _ Shared01.fact257 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1735 : ¬(Finite (sp37)) :=
  propLogic19 _ _ _ Shared01.fact238 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1736 : Countable (sp37) :=
  propLogic66 _ _ _ Shared01.fact232 Shared02.fact1591 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1737 : FirstCountableTopology (sp37) :=
  propLogic66 _ _ _ Shared01.fact241 fact1671 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1738 : SecondCountableTopology (sp37) :=
  propLogic66 _ _ _ Shared01.fact247 fact1676 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1739 : BaireSpace (sp37) :=
  propLogic66 _ _ _ Shared01.fact221 fact1712 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1740 : T0Space (sp37) :=
  propLogic66 _ _ _ Shared01.fact253 Shared02.fact1604 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (OnePoint ℕ)))
private theorem fact1741 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic38 _ _ _ Shared03.fact183 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1742 : ¬(T1Space (sp38)) :=
  propLogic35 _ _ _ Shared00.fact618 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1743 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic35 _ _ _ Shared00.fact612 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1744 : ¬(T2Space (sp38)) :=
  propLogic35 _ _ _ Shared00.fact619 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1745 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic35 _ _ _ Shared02.fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1746 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic35 _ _ _ Shared00.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1747 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic35 _ _ _ Shared00.fact616 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1748 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic38 _ _ _ Shared03.fact151 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1749 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic83 _ _ _ Shared02.fact1568 Shared03.fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1750 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic38 _ _ _ Shared03.fact154 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1751 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic38 _ _ _ Shared03.fact153 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1752 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic38 _ _ _ Shared03.fact149 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1753 : ¬(CompactSpace (sp38)) :=
  propLogic38 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1754 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic38 _ _ _ Shared03.fact150 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1755 : ¬(PrespectralSpace (sp38)) :=
  propLogic38 _ _ _ Shared03.fact160 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1756 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic83 _ _ _ Shared02.fact1556 Shared01.fact83 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1757 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic38 _ _ _ Shared03.fact178 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1758 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic35 _ _ _ Shared00.fact620 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1759 : ¬(Finite (sp38)) :=
  propLogic35 _ _ _ Shared00.fact610 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1760 : ¬(Countable (sp38)) :=
  propLogic35 _ _ _ Shared02.fact1560 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1761 : FirstCountableTopology (sp38) :=
  propLogic83 _ _ _ Shared00.fact611 Shared01.fact113 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1762 : ¬(SecondCountableTopology (sp38)) :=
  propLogic35 _ _ _ Shared00.fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1763 : ¬(BaireSpace (sp38)) :=
  propLogic38 _ _ _ Shared01.fact791 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1764 : T0Space (sp38) :=
  propLogic83 _ _ _ Shared02.fact1573 Shared03.fact165 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
private theorem fact1765 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic38 _ _ _ Shared02.fact1195 («conditional_rule.sum-kc-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1766 : ¬(T2Space (sp7)) :=
  propLogic38 _ _ _ Shared02.fact1202 («conditional_rule.sum-t2» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1767 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic35 _ _ _ fact1621 («conditional_rule.sum-well-filtered» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1768 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic35 _ _ _ fact1622 («conditional_rule.sum-sober» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1769 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic35 _ _ _ fact1623 («conditional_rule.sum-alexandrov» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1770 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic35 _ _ _ fact1624 («conditional_rule.sum-scott» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1771 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic35 _ _ _ fact1625 («conditional_rule.sum-b-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1772 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic35 _ _ _ fact1626 («conditional_rule.sum-c-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1773 : ¬(CompactSpace (sp7)) :=
  propLogic35 _ _ _ fact1629 («conditional_rule.sum-compact» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1774 : LocallyCompactSpace (sp7) :=
  propLogic83 _ _ _ fact1634 Shared03.fact296 («conditional_rule.sum-locally-compact» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1775 : ¬(PrespectralSpace (sp7)) :=
  propLogic35 _ _ _ fact1636 («conditional_rule.sum-compact-open-basis» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1776 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic38 _ _ _ Shared03.fact279 («conditional_rule.sum-coherent» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1777 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic38 _ _ _ Shared03.fact328 («conditional_rule.sum-noetherian» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1778 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic38 _ _ _ Shared02.fact1207 («conditional_rule.sum-zero-dimensional» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1779 : ¬(Finite (sp7)) :=
  propLogic38 _ _ _ Shared03.fact1653 («conditional_rule.sum-finite» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1780 : ¬(FirstCountableTopology (sp7)) :=
  propLogic35 _ _ _ fact1646 («conditional_rule.sum-first-countable» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1781 : ¬(SecondCountableTopology (sp7)) :=
  propLogic35 _ _ _ fact1647 («conditional_rule.sum-second-countable» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1782 : ¬(BaireSpace (sp7)) :=
  propLogic35 _ _ _ fact1648 («conditional_rule.sum-baire» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1783 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic19 _ _ _ Shared00.fact240 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1784 : ¬(T1Space (sp0)) :=
  propLogic19 _ _ _ Shared00.fact248 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1785 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic19 _ _ _ Shared00.fact218 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1786 : ¬(T2Space (sp0)) :=
  propLogic19 _ _ _ Shared00.fact249 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1787 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic19 _ _ _ Shared00.fact208 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1788 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic19 _ _ _ Shared00.fact253 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1789 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic19 _ _ _ Shared00.fact238 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1790 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic19 _ _ _ Shared00.fact156 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1791 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic19 _ _ _ Shared00.fact230 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1792 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic19 _ _ _ Shared00.fact161 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1793 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic19 _ _ _ Shared00.fact166 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1794 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact195 fact1701 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1795 : ¬(CompactSpace (sp0)) :=
  propLogic19 _ _ _ Shared00.fact181 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1796 : LocallyCompactSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact222 fact1703 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1797 : ¬(PrespectralSpace (sp0)) :=
  propLogic12 _ _ _ fact1704 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1798 : TopologyByExample.CoherentSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact175 fact1705 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1799 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic19 _ _ _ Shared00.fact226 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1800 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic19 _ _ _ Shared00.fact254 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1801 : ¬(Finite (sp0)) :=
  propLogic19 _ _ _ Shared00.fact211 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1802 : Countable (sp0) :=
  propLogic66 _ _ _ Shared00.fact203 fact1709 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1803 : ¬(FirstCountableTopology (sp0)) :=
  propLogic19 _ _ _ Shared00.fact215 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1804 : ¬(SecondCountableTopology (sp0)) :=
  propLogic19 _ _ _ Shared00.fact234 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1805 : BaireSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact162 fact1714 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1806 : T0Space (sp0) :=
  propLogic66 _ _ _ Shared00.fact247 fact1715 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp30)))
private theorem fact1807 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic19 _ _ _ Shared02.fact309 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1808 : ¬(T1Space (sp2)) :=
  propLogic19 _ _ _ Shared02.fact314 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1809 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic19 _ _ _ Shared02.fact288 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1810 : ¬(T2Space (sp2)) :=
  propLogic19 _ _ _ Shared02.fact315 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1811 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic19 _ _ _ Shared02.fact278 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1812 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic19 _ _ _ Shared02.fact317 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1813 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic19 _ _ _ Shared02.fact305 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1814 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic19 _ _ _ Shared02.fact236 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1815 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic19 _ _ _ Shared02.fact297 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1816 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic19 _ _ _ Shared02.fact241 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1817 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic19 _ _ _ Shared02.fact245 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1818 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic66 _ _ _ Shared02.fact268 fact1727 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1819 : CompactSpace (sp2) :=
  propLogic66 _ _ _ Shared02.fact258 fact1729 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1820 : LocallyCompactSpace (sp2) :=
  propLogic66 _ _ _ Shared02.fact291 fact1730 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1821 : ¬(PrespectralSpace (sp2)) :=
  propLogic12 _ _ _ fact1731 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1822 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic66 _ _ _ Shared02.fact252 fact1732 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1823 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic19 _ _ _ Shared02.fact294 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1824 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic19 _ _ _ Shared02.fact318 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1825 : ¬(Finite (sp2)) :=
  propLogic19 _ _ _ Shared02.fact282 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1826 : Countable (sp2) :=
  propLogic66 _ _ _ Shared02.fact275 fact1736 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1827 : ¬(FirstCountableTopology (sp2)) :=
  propLogic19 _ _ _ Shared02.fact285 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1828 : ¬(SecondCountableTopology (sp2)) :=
  propLogic19 _ _ _ Shared02.fact301 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1829 : BaireSpace (sp2) :=
  propLogic66 _ _ _ Shared02.fact242 fact1739 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1830 : T0Space (sp2) :=
  propLogic66 _ _ _ Shared02.fact313 fact1740 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) (Y := (sp37)))
private theorem fact1831 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic35 _ _ _ fact1741 («conditional_rule.sum-t-d» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1832 : ¬(T1Space (sp15)) :=
  propLogic38 _ _ _ Shared03.fact1618 («conditional_rule.sum-t1» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1833 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic38 _ _ _ Shared02.fact1195 («conditional_rule.sum-kc-space» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1834 : ¬(T2Space (sp15)) :=
  propLogic38 _ _ _ Shared02.fact1202 («conditional_rule.sum-t2» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1835 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic35 _ _ _ fact1745 («conditional_rule.sum-d-space» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1836 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic35 _ _ _ fact1746 («conditional_rule.sum-well-filtered» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1837 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic35 _ _ _ fact1747 («conditional_rule.sum-sober» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1838 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic35 _ _ _ fact1748 («conditional_rule.sum-alexandrov» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1839 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic83 _ _ _ fact1749 Shared03.fact770 («conditional_rule.sum-scott» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1840 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic35 _ _ _ fact1750 («conditional_rule.sum-b-space» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1841 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic35 _ _ _ fact1751 («conditional_rule.sum-c-space» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1842 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic35 _ _ _ fact1752 («conditional_rule.sum-core-compact» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1843 : ¬(CompactSpace (sp15)) :=
  propLogic35 _ _ _ fact1753 («conditional_rule.sum-compact» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1844 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic35 _ _ _ fact1754 («conditional_rule.sum-locally-compact» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1845 : ¬(PrespectralSpace (sp15)) :=
  propLogic35 _ _ _ fact1755 («conditional_rule.sum-compact-open-basis» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1846 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic38 _ _ _ Shared03.fact279 («conditional_rule.sum-coherent» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1847 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic38 _ _ _ Shared03.fact328 («conditional_rule.sum-noetherian» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1848 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic38 _ _ _ Shared02.fact1207 («conditional_rule.sum-zero-dimensional» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1849 : ¬(Finite (sp15)) :=
  propLogic38 _ _ _ Shared03.fact1653 («conditional_rule.sum-finite» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1850 : ¬(Countable (sp15)) :=
  propLogic35 _ _ _ fact1760 («conditional_rule.sum-countable» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1851 : FirstCountableTopology (sp15) :=
  propLogic83 _ _ _ fact1761 Shared03.fact760 («conditional_rule.sum-first-countable» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1852 : ¬(SecondCountableTopology (sp15)) :=
  propLogic35 _ _ _ fact1762 («conditional_rule.sum-second-countable» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1853 : ¬(BaireSpace (sp15)) :=
  propLogic35 _ _ _ fact1763 («conditional_rule.sum-baire» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1854 : T0Space (sp15) :=
  propLogic83 _ _ _ fact1764 Shared03.fact349 («conditional_rule.sum-t0» (X := (sp38)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1855 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact123 («conditional_rule.sum-t-d» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1856 : ¬(T1Space (sp1)) :=
  propLogic38 _ _ _ Shared01.fact124 («conditional_rule.sum-t1» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1857 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact126 («conditional_rule.sum-kc-space» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1858 : ¬(T2Space (sp1)) :=
  propLogic38 _ _ _ Shared01.fact135 («conditional_rule.sum-t2» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1859 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic35 _ _ _ fact1317 («conditional_rule.sum-d-space» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1860 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic35 _ _ _ fact1319 («conditional_rule.sum-well-filtered» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1861 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic35 _ _ _ fact1321 («conditional_rule.sum-sober» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1862 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic38 _ _ _ Shared01.fact70 («conditional_rule.sum-alexandrov» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1863 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic83 _ _ _ fact1325 Shared01.fact130 («conditional_rule.sum-scott» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1864 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact77 («conditional_rule.sum-b-space» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1865 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact80 («conditional_rule.sum-c-space» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1866 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact94 («conditional_rule.sum-core-compact» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1867 : CompactSpace (sp1) :=
  propLogic83 _ _ _ fact1332 Shared01.fact87 («conditional_rule.sum-compact» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1868 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact128 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1869 : ¬(PrespectralSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact90 («conditional_rule.sum-compact-open-basis» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1870 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic35 _ _ _ fact1338 («conditional_rule.sum-coherent» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1871 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact118 («conditional_rule.sum-noetherian» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1872 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic38 _ _ _ Shared01.fact138 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1873 : ¬(Finite (sp1)) :=
  propLogic38 _ _ _ Shared01.fact108 («conditional_rule.sum-finite» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1874 : ¬(Countable (sp1)) :=
  propLogic38 _ _ _ Shared01.fact97 («conditional_rule.sum-countable» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1875 : FirstCountableTopology (sp1) :=
  propLogic83 _ _ _ fact1348 Shared01.fact115 («conditional_rule.sum-first-countable» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1876 : ¬(SecondCountableTopology (sp1)) :=
  propLogic35 _ _ _ fact1350 («conditional_rule.sum-second-countable» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1877 : BaireSpace (sp1) :=
  propLogic83 _ _ _ fact1352 Shared01.fact78 («conditional_rule.sum-baire» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1878 : T0Space (sp1) :=
  propLogic83 _ _ _ fact1354 Shared01.fact134 («conditional_rule.sum-t0» (X := (sp5)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1879 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic38 _ _ _ Shared01.fact123 («conditional_rule.sum-t-d» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1880 : ¬(T1Space (sp3)) :=
  propLogic38 _ _ _ Shared01.fact124 («conditional_rule.sum-t1» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1881 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic38 _ _ _ Shared01.fact126 («conditional_rule.sum-kc-space» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1882 : ¬(T2Space (sp3)) :=
  propLogic38 _ _ _ Shared01.fact135 («conditional_rule.sum-t2» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1883 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic35 _ _ _ fact1439 («conditional_rule.sum-d-space» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1884 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic35 _ _ _ fact1440 («conditional_rule.sum-well-filtered» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1885 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic35 _ _ _ fact1441 («conditional_rule.sum-sober» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1886 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic38 _ _ _ Shared01.fact70 («conditional_rule.sum-alexandrov» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1887 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic83 _ _ _ fact1443 Shared01.fact130 («conditional_rule.sum-scott» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1888 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic38 _ _ _ Shared01.fact77 («conditional_rule.sum-b-space» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1889 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic38 _ _ _ Shared01.fact80 («conditional_rule.sum-c-space» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1890 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic38 _ _ _ Shared01.fact94 («conditional_rule.sum-core-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1891 : CompactSpace (sp3) :=
  propLogic83 _ _ _ fact1447 Shared01.fact87 («conditional_rule.sum-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1892 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic38 _ _ _ Shared01.fact128 («conditional_rule.sum-locally-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1893 : ¬(PrespectralSpace (sp3)) :=
  propLogic38 _ _ _ Shared01.fact90 («conditional_rule.sum-compact-open-basis» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1894 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic83 _ _ _ fact1450 Shared01.fact85 («conditional_rule.sum-coherent» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1895 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic38 _ _ _ Shared01.fact118 («conditional_rule.sum-noetherian» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1896 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic38 _ _ _ Shared01.fact138 («conditional_rule.sum-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1897 : ¬(Finite (sp3)) :=
  propLogic38 _ _ _ Shared01.fact108 («conditional_rule.sum-finite» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1898 : ¬(Countable (sp3)) :=
  propLogic38 _ _ _ Shared01.fact97 («conditional_rule.sum-countable» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1899 : FirstCountableTopology (sp3) :=
  propLogic83 _ _ _ fact1457 Shared01.fact115 («conditional_rule.sum-first-countable» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1900 : ¬(SecondCountableTopology (sp3)) :=
  propLogic35 _ _ _ fact1458 («conditional_rule.sum-second-countable» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1901 : BaireSpace (sp3) :=
  propLogic83 _ _ _ fact1459 Shared01.fact78 («conditional_rule.sum-baire» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1902 : T0Space (sp3) :=
  propLogic83 _ _ _ fact1460 Shared01.fact134 («conditional_rule.sum-t0» (X := (sp8)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
-- 10000000000010000000000: sum(opc-rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4097 : Nat).testBit i.val) :=
  Core.mk_realises 4097 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_true fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4097 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact23, realises15⟩
-- 10001000000010000000000: sum(opc-rationals, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4113 : Nat).testBit i.val) :=
  Core.mk_realises 4113 (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4113 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact47, realises17⟩
-- 11001000000010000000000: sum(opc-rationals, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4115 : Nat).testBit i.val) :=
  Core.mk_realises 4115 (dec_true fact48) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4115 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact71, realises18⟩
-- 00001110000010000000000: sum(spec-reals, product(opc-rationals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact72, fact73, fact74, fact75, fact76, fact77, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4208 : Nat).testBit i.val) :=
  Core.mk_realises 4208 (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_true fact77) (dec_true fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact97, realises21⟩
-- 10001110000010000000000: open-extension(product(opc-rationals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact98, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4209 : Nat).testBit i.val) :=
  Core.mk_realises 4209 (dec_true fact98) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_true fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact124, realises22⟩
-- 11001110000010000000000: product(opc-rationals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared01.fact1172, Shared01.fact1175, Shared01.fact1164, Shared01.fact1177, Shared01.fact1159, Shared01.fact1180, fact79, Shared01.fact1144, Shared01.fact1169, Shared01.fact1147, Shared01.fact1149, Shared01.fact1155, Shared01.fact1153, Shared01.fact1165, Shared01.fact1154, Shared01.fact1151, Shared01.fact1167, Shared01.fact1181, Shared01.fact1161, Shared01.fact1157, Shared01.fact1162, Shared01.fact1170, Shared01.fact1148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4211 : Nat).testBit i.val) :=
  Core.mk_realises 4211 (dec_true Shared01.fact1172) (dec_true Shared01.fact1175) (dec_false Shared01.fact1164) (dec_false Shared01.fact1177) (dec_true Shared01.fact1159) (dec_true Shared01.fact1180) (dec_true fact79) (dec_false Shared01.fact1144) (dec_false Shared01.fact1169) (dec_false Shared01.fact1147) (dec_false Shared01.fact1149) (dec_false Shared01.fact1155) (dec_true Shared01.fact1153) (dec_false Shared01.fact1165) (dec_false Shared01.fact1154) (dec_false Shared01.fact1151) (dec_false Shared01.fact1167) (dec_false Shared01.fact1181) (dec_false Shared01.fact1161) (dec_false Shared01.fact1157) (dec_false Shared01.fact1162) (dec_false Shared01.fact1170) (dec_false Shared01.fact1148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4211 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact1174, realises23⟩
-- 11001100000000010000000: sum(plane, sum(opc-arens-fort, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact126, fact128, fact130, fact132, fact134, fact136, fact138, fact139, fact140, fact141, fact142, fact144, fact145, fact147, fact148, fact150, fact151, fact152, fact153, fact154, fact156, fact158, fact160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32819 : Nat).testBit i.val) :=
  Core.mk_realises 32819 (dec_true fact126) (dec_true fact128) (dec_false fact130) (dec_false fact132) (dec_true fact134) (dec_true fact136) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact144) (dec_false fact145) (dec_false fact147) (dec_false fact148) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32819 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact162, realises66⟩
-- 11101110000000010000000: sum(plane, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) := ⟨fact163, fact164, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint ℚ)) = (fun i ↦ (32887 : Nat).testBit i.val) :=
  Core.mk_realises 32887 (dec_true fact163) (dec_true fact164) (dec_true fact166) (dec_false fact167) (dec_true fact168) (dec_true fact169) (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32887 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint ℚ)), inferInstance, fact188, realises71⟩
-- 10000000000010010000000: sum(opc-rationals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (36865 : Nat).testBit i.val) :=
  Core.mk_realises 36865 (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36865 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact212, realises77⟩
-- 11001000000010010000000: sum(opc-rationals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (36883 : Nat).testBit i.val) :=
  Core.mk_realises 36883 (dec_true fact213) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_true fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36883 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact236, realises80⟩
-- 00001110000010010000000: sum(spec-reals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) := ⟨fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (36976 : Nat).testBit i.val) :=
  Core.mk_realises 36976 (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_true fact241) (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)), inferInstance, fact260, realises83⟩
-- 11001000000101010000000: sum(plane, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (43027 : Nat).testBit i.val) :=
  Core.mk_realises 43027 (dec_true fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_true fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43027 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact284, realises94⟩
-- 10001000000111010000000: open-extension(sum(plane, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact285, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (47121 : Nat).testBit i.val) :=
  Core.mk_realises 47121 (dec_true fact285) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_true fact300) (dec_true fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact311, realises101⟩
-- 10000000000010000001000: sum(opc-rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (528385 : Nat).testBit i.val) :=
  Core.mk_realises 528385 (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528385 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact335, realises145⟩
-- 10001000000010000001000: sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528401 : Nat).testBit i.val) :=
  Core.mk_realises 528401 (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528401 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact359, realises147⟩
-- 11001000000010000001000: sum(opc-rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (528403 : Nat).testBit i.val) :=
  Core.mk_realises 528403 (dec_true fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528403 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact383, realises148⟩
-- 00001110000010000001000: sum(nat-top-scott, product(opc-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact384, fact385, fact386, fact387, fact389, fact391, fact393, fact394, fact397, fact399, fact401, fact403, fact405, fact407, fact409, fact411, fact413, fact414, fact415, fact417, fact419, fact421, fact423⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528496 : Nat).testBit i.val) :=
  Core.mk_realises 528496 (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact389) (dec_true fact391) (dec_true fact393) (dec_false fact394) (dec_false fact397) (dec_false fact399) (dec_false fact401) (dec_false fact403) (dec_true fact405) (dec_false fact407) (dec_false fact409) (dec_false fact411) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact417) (dec_false fact419) (dec_false fact421) (dec_false fact423)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact425, realises151⟩
-- 10001110000010000001000: product(opc-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact426, fact427, fact428, fact429, fact388, fact390, fact392, fact430, fact396, fact398, fact400, fact402, fact404, fact406, fact408, fact410, fact412, fact431, fact432, fact416, fact418, fact420, fact422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (528497 : Nat).testBit i.val) :=
  Core.mk_realises 528497 (dec_true fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact388) (dec_true fact390) (dec_true fact392) (dec_false fact430) (dec_false fact396) (dec_false fact398) (dec_false fact400) (dec_false fact402) (dec_true fact404) (dec_false fact406) (dec_false fact408) (dec_false fact410) (dec_false fact412) (dec_false fact431) (dec_false fact432) (dec_true fact416) (dec_false fact418) (dec_false fact420) (dec_false fact422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528497 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact424, realises152⟩
-- 11001110000010000001000: sum(opc-rationals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨Shared00.fact1640, Shared00.fact1643, Shared00.fact1629, Shared00.fact1645, Shared00.fact1623, Shared00.fact1647, fact433, Shared00.fact1602, Shared00.fact1637, Shared00.fact1606, Shared00.fact1609, Shared00.fact1618, Shared00.fact1613, Shared00.fact1630, Shared00.fact1615, Shared00.fact1610, Shared00.fact1634, Shared00.fact1650, Shared00.fact1627, Shared00.fact1620, Shared00.fact1628, Shared00.fact1639, Shared00.fact1608⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (528499 : Nat).testBit i.val) :=
  Core.mk_realises 528499 (dec_true Shared00.fact1640) (dec_true Shared00.fact1643) (dec_false Shared00.fact1629) (dec_false Shared00.fact1645) (dec_true Shared00.fact1623) (dec_true Shared00.fact1647) (dec_true fact433) (dec_false Shared00.fact1602) (dec_false Shared00.fact1637) (dec_false Shared00.fact1606) (dec_false Shared00.fact1609) (dec_false Shared00.fact1618) (dec_true Shared00.fact1613) (dec_false Shared00.fact1630) (dec_false Shared00.fact1615) (dec_false Shared00.fact1610) (dec_false Shared00.fact1634) (dec_false Shared00.fact1650) (dec_false Shared00.fact1627) (dec_true Shared00.fact1620) (dec_false Shared00.fact1628) (dec_false Shared00.fact1639) (dec_false Shared00.fact1608)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528499 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, Shared00.fact1642, realises153⟩
-- 11001100000000010001000: sum(opc-arens-fort, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact125, fact127, fact129, fact131, fact133, fact135, fact137, fact434, fact435, fact436, fact437, fact143, fact438, fact146, fact439, fact149, fact440, fact441, fact442, fact443, fact155, fact157, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557107 : Nat).testBit i.val) :=
  Core.mk_realises 557107 (dec_true fact125) (dec_true fact127) (dec_false fact129) (dec_false fact131) (dec_true fact133) (dec_true fact135) (dec_false fact137) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact143) (dec_false fact438) (dec_false fact146) (dec_false fact439) (dec_true fact149) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_false fact155) (dec_false fact157) (dec_false fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557107 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact161, realises173⟩
-- 11001110000000010001000: sum(rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (557171 : Nat).testBit i.val) :=
  Core.mk_realises 557171 (dec_true fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_true fact449) (dec_true fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_true fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557171 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact467, realises177⟩
-- 11101110000000010001000: sum(rationals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (Countable ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ)))) := ⟨fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℚ) ⊕ (OnePoint ℚ)) = (fun i ↦ (557175 : Nat).testBit i.val) :=
  Core.mk_realises 557175 (dec_true fact468) (dec_true fact469) (dec_true fact470) (dec_false fact471) (dec_true fact472) (dec_true fact473) (dec_true fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_true fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557175 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint ℚ)), inferInstance, fact491, realises178⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_true fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact515, realises183⟩
-- 10001000000010010001000: open-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact517, fact519, fact520, fact521, fact523, fact525, fact527, fact529, fact531, fact533, fact535, fact537, fact538, fact540, fact542, fact544, fact546, fact547, fact549, fact551, fact553, fact555, fact557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow (TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (561169 : Nat).testBit i.val) :=
  Core.mk_realises 561169 (dec_true fact517) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_true fact523) (dec_false fact525) (dec_false fact527) (dec_false fact529) (dec_false fact531) (dec_false fact533) (dec_false fact535) (dec_false fact537) (dec_true fact538) (dec_false fact540) (dec_false fact542) (dec_true fact544) (dec_false fact546) (dec_false fact547) (dec_false fact549) (dec_true fact551) (dec_false fact553) (dec_false fact555) (dec_false fact557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561169 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact559, realises185⟩
-- 11001000000010010001000: sum(opc-rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact516, fact560, fact561, fact562, fact522, fact524, fact526, fact528, fact530, fact532, fact534, fact536, fact563, fact539, fact541, fact543, fact545, fact564, fact548, fact550, fact552, fact554, fact556⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (561171 : Nat).testBit i.val) :=
  Core.mk_realises 561171 (dec_true fact516) (dec_true fact560) (dec_false fact561) (dec_false fact562) (dec_true fact522) (dec_false fact524) (dec_false fact526) (dec_false fact528) (dec_false fact530) (dec_false fact532) (dec_false fact534) (dec_false fact536) (dec_true fact563) (dec_false fact539) (dec_false fact541) (dec_true fact543) (dec_false fact545) (dec_false fact564) (dec_false fact548) (dec_true fact550) (dec_false fact552) (dec_false fact554) (dec_false fact556)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561171 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact558, realises186⟩
-- 00001110000010010001000: sum(nat-top-scott, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)))) := ⟨fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (561264 : Nat).testBit i.val) :=
  Core.mk_realises 561264 (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_true fact569) (dec_true fact570) (dec_true fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_true fact577) (dec_false fact578) (dec_false fact579) (dec_true fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint ℚ)), inferInstance, fact588, realises189⟩
-- 10001110000010010001000: open-extension(opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (Countable (TopologyByExample.OpenExtension (OnePoint ℚ))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (OnePoint ℚ)))) := ⟨fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint ℚ)) = (fun i ↦ (561265 : Nat).testBit i.val) :=
  Core.mk_realises 561265 (dec_true fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_true fact593) (dec_true fact594) (dec_true fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_true fact601) (dec_false fact602) (dec_false fact603) (dec_true fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint ℚ)), inferInstance, fact612, realises190⟩
-- 11001110000010010001000: sum(opc-rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (561267 : Nat).testBit i.val) :=
  Core.mk_realises 561267 (dec_true fact613) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_true fact617) (dec_true fact618) (dec_true fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_true fact625) (dec_false fact626) (dec_false fact627) (dec_true fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_true fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561267 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact636, realises191⟩
-- 11101110000010010001000: opc-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (TopologyByExample.TDSpace (OnePoint ℚ)) ∧ (T1Space (OnePoint ℚ)) ∧ (TopologyByExample.KCSpace (OnePoint ℚ)) ∧ (¬(T2Space (OnePoint ℚ))) ∧ (TopologyByExample.DSpace (OnePoint ℚ)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint ℚ)) ∧ (TopologyByExample.SoberSpace (OnePoint ℚ)) ∧ (¬(AlexandrovDiscrete (OnePoint ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.BSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CSpace (OnePoint ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ))) ∧ (CompactSpace (OnePoint ℚ)) ∧ (¬(LocallyCompactSpace (OnePoint ℚ))) ∧ (¬(PrespectralSpace (OnePoint ℚ))) ∧ (TopologyByExample.CoherentSpace (OnePoint ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ))) ∧ (¬(ZeroDimensionalSpace (OnePoint ℚ))) ∧ (¬(Finite (OnePoint ℚ))) ∧ (Countable (OnePoint ℚ)) ∧ (¬(FirstCountableTopology (OnePoint ℚ))) ∧ (¬(SecondCountableTopology (OnePoint ℚ))) ∧ (¬(BaireSpace (OnePoint ℚ))) := ⟨Shared01.fact735, Shared01.fact727, fact165, Shared01.fact740, Shared01.fact728, Shared01.fact741, fact78, Shared01.fact707, Shared01.fact736, Shared01.fact712, Shared01.fact711, Shared01.fact725, Shared01.fact719, Shared01.fact710, Shared01.fact720, fact179, Shared01.fact734, Shared01.fact742, Shared01.fact731, Shared01.fact726, Shared01.fact706, Shared01.fact737, Shared01.fact718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow (OnePoint ℚ) = (fun i ↦ (561271 : Nat).testBit i.val) :=
  Core.mk_realises 561271 (dec_true Shared01.fact735) (dec_true Shared01.fact727) (dec_true fact165) (dec_false Shared01.fact740) (dec_true Shared01.fact728) (dec_true Shared01.fact741) (dec_true fact78) (dec_false Shared01.fact707) (dec_false Shared01.fact736) (dec_false Shared01.fact712) (dec_false Shared01.fact711) (dec_false Shared01.fact725) (dec_true Shared01.fact719) (dec_false Shared01.fact710) (dec_false Shared01.fact720) (dec_true fact179) (dec_false Shared01.fact734) (dec_false Shared01.fact742) (dec_false Shared01.fact731) (dec_true Shared01.fact726) (dec_false Shared01.fact706) (dec_false Shared01.fact737) (dec_false Shared01.fact718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561271 : Nat).testBit i.val) :=
  ⟨(OnePoint ℚ), inferInstance, Shared01.fact739, realises192⟩
-- 00000000100111111000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness317 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact646, fact648, fact650, fact652, fact654, fact656, fact658, fact660, fact662, fact664, fact665, fact666, fact668, fact670, fact672, fact673⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises317 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  Core.mk_realises 1177856 (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact646) (dec_true fact648) (dec_false fact650) (dec_false fact652) (dec_true fact654) (dec_true fact656) (dec_true fact658) (dec_true fact660) (dec_true fact662) (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_false fact668) (dec_true fact670) (dec_false fact672) (dec_false fact673)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow317 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact675, realises317⟩
-- 00000000111111111000100: sum(nat-top-scott, sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness320 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact676, fact677, fact678, fact679, fact681, fact683, fact685, fact686, fact688, fact690, fact692, fact694, fact696, fact698, fact700, fact702, fact704, fact705, fact706, fact708, fact710, fact712, fact714⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises320 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  Core.mk_realises 1179392 (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact681) (dec_false fact683) (dec_false fact685) (dec_false fact686) (dec_true fact688) (dec_true fact690) (dec_true fact692) (dec_true fact694) (dec_true fact696) (dec_true fact698) (dec_true fact700) (dec_true fact702) (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_false fact708) (dec_true fact710) (dec_false fact712) (dec_false fact714)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow320 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact716, realises320⟩
-- 10000001111111111000100: sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness321 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact717, fact718, fact719, fact720, fact680, fact682, fact684, fact721, fact687, fact689, fact691, fact693, fact695, fact697, fact699, fact701, fact703, fact722, fact723, fact707, fact709, fact711, fact713⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises321 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  Core.mk_realises 1179521 (dec_true fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact680) (dec_false fact682) (dec_false fact684) (dec_true fact721) (dec_true fact687) (dec_true fact689) (dec_true fact691) (dec_true fact693) (dec_true fact695) (dec_true fact697) (dec_true fact699) (dec_true fact701) (dec_true fact703) (dec_false fact722) (dec_false fact723) (dec_false fact707) (dec_true fact709) (dec_false fact711) (dec_false fact713)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow321 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact715, realises321⟩
-- 00000000100000000000001: sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness510 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises510 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  Core.mk_realises 4194560 (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow510 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact748, realises510⟩
-- 10000000000010000000001: sum(opc-arens-fort, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness514 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises514 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  Core.mk_realises 4198401 (dec_true fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow514 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198401 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact772, realises514⟩
-- 10001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness516 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact774, fact777, fact778, fact779, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact789, fact791, fact793, fact795, fact797, fact799, fact800, fact801, fact802, fact803, fact804, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises516 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  Core.mk_realises 4198417 (dec_true fact774) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact789) (dec_true fact791) (dec_false fact793) (dec_false fact795) (dec_false fact797) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow516 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198417 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact808, realises516⟩
-- 11001000000010000000001: sum(cofinite-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness517 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact810, fact812, fact813, fact814, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact824, fact826, fact828, fact830, fact832, fact834, fact835, fact836, fact837, fact838, fact839, fact841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises517 : Core.studyRow ((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  Core.mk_realises 4198419 (dec_true fact810) (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact824) (dec_true fact826) (dec_false fact828) (dec_false fact830) (dec_false fact832) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_true fact841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow517 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198419 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact843, realises517⟩
-- 00001110000010000000001: sum(spec-reals, product(opc-arens-fort, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness520 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact844, fact845, fact847, fact849, fact850, fact852, fact854, fact856, fact858, fact860, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact870, fact872, fact874, fact876, fact878, fact879⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises520 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  Core.mk_realises 4198512 (dec_false fact844) (dec_false fact845) (dec_false fact847) (dec_false fact849) (dec_true fact850) (dec_true fact852) (dec_true fact854) (dec_false fact856) (dec_false fact858) (dec_false fact860) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact870) (dec_false fact872) (dec_false fact874) (dec_false fact876) (dec_false fact878) (dec_true fact879)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow520 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact880, realises520⟩
-- 11001110000010000000001: product(opc-arens-fort, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness522 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact809, fact811, fact846, fact848, fact815, fact851, fact853, fact855, fact857, fact859, fact861, fact823, fact825, fact827, fact829, fact831, fact833, fact869, fact871, fact873, fact875, fact877, fact840⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises522 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  Core.mk_realises 4198515 (dec_true fact809) (dec_true fact811) (dec_false fact846) (dec_false fact848) (dec_true fact815) (dec_true fact851) (dec_true fact853) (dec_false fact855) (dec_false fact857) (dec_false fact859) (dec_false fact861) (dec_false fact823) (dec_true fact825) (dec_false fact827) (dec_false fact829) (dec_false fact831) (dec_false fact833) (dec_false fact869) (dec_false fact871) (dec_false fact873) (dec_false fact875) (dec_false fact877) (dec_true fact840)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow522 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198515 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact842, realises522⟩
-- 00000000100010000000001: open-extension(sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness523 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact881, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises523 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  Core.mk_realises 4198656 (dec_false fact881) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_true fact905)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow523 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact906, realises523⟩
-- 11001110000000010000001: sum(plane, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness589 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises589 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  Core.mk_realises 4227187 (dec_true fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_true fact911) (dec_true fact912) (dec_true fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow589 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227187 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact930, realises589⟩
-- 11101110000000010000001: sum(plane, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness590 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact941, fact942, fact944, fact951, fact953, fact957, fact959, fact962, fact964, fact969, fact970, fact974, fact975, fact976, fact978, fact980, fact986, fact989, fact991, fact992, fact993, fact995, fact997⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises590 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  Core.mk_realises 4227191 (dec_true fact941) (dec_true fact942) (dec_true fact944) (dec_false fact951) (dec_true fact953) (dec_true fact957) (dec_true fact959) (dec_false fact962) (dec_false fact964) (dec_false fact969) (dec_false fact970) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact978) (dec_true fact980) (dec_false fact986) (dec_false fact989) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact995) (dec_true fact997)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow590 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact999, realises590⟩
-- 00000000100000010000001: sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness592 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨Shared02.fact1572, fact1000, fact1001, fact1002, Shared02.fact1563, Shared02.fact1575, Shared02.fact1571, Shared02.fact1550, Shared02.fact1569, Shared02.fact1551, Shared02.fact1554, Shared02.fact1559, fact736, Shared02.fact1566, Shared02.fact1558, Shared02.fact1557, Shared02.fact1567, fact1003, Shared02.fact1564, Shared02.fact1561, Shared02.fact1565, Shared02.fact1570, Shared02.fact1553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises592 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  Core.mk_realises 4227328 (dec_false Shared02.fact1572) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false Shared02.fact1563) (dec_false Shared02.fact1575) (dec_false Shared02.fact1571) (dec_false Shared02.fact1550) (dec_true Shared02.fact1569) (dec_false Shared02.fact1551) (dec_false Shared02.fact1554) (dec_false Shared02.fact1559) (dec_false fact736) (dec_false Shared02.fact1566) (dec_false Shared02.fact1558) (dec_true Shared02.fact1557) (dec_false Shared02.fact1567) (dec_false fact1003) (dec_false Shared02.fact1564) (dec_false Shared02.fact1561) (dec_false Shared02.fact1565) (dec_false Shared02.fact1570) (dec_true Shared02.fact1553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow592 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, Shared02.fact1574, realises592⟩
-- 10000000000010010000001: sum(opc-arens-fort, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness596 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises596 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  Core.mk_realises 4231169 (dec_true fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow596 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231169 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1027, realises596⟩
-- 11001000000010010000001: sum(cofinite-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness599 : (TopologyByExample.TDSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises599 : Core.studyRow ((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  Core.mk_realises 4231187 (dec_true fact1028) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_true fact1050)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow599 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231187 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℝ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1051, realises599⟩
-- 00001110000010010000001: sum(spec-reals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness602 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises602 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  Core.mk_realises 4231280 (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_true fact1057) (dec_true fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_true fact1074)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow602 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1075, realises602⟩
-- 11101110000010010000001: sum(torus, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness605 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises605 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  Core.mk_realises 4231287 (dec_true fact1076) (dec_true fact1077) (dec_true fact1078) (dec_false fact1079) (dec_true fact1080) (dec_true fact1081) (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_true fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_true fact1099)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow605 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1100, realises605⟩
-- 10000000000010000001001: sum(opc-arens-fort, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness685 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises685 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  Core.mk_realises 4722689 (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow685 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722689 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1124, realises685⟩
-- 10001000000010000001001: closed-extension(sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness687 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1125, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises687 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  Core.mk_realises 4722705 (dec_true fact1125) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_true fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow687 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1149, realises687⟩
-- 00001110000010000001001: sum(nat-top-scott, product(opc-arens-fort, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness690 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1150, fact1151, fact1152, fact1153, fact1154, fact1156, fact1158, fact1159, fact1161, fact1163, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1175, fact1177, fact1179, fact1180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises690 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  Core.mk_realises 4722800 (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_true fact1154) (dec_true fact1156) (dec_true fact1158) (dec_false fact1159) (dec_false fact1161) (dec_false fact1163) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1175) (dec_false fact1177) (dec_false fact1179) (dec_true fact1180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow690 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1181, realises690⟩
-- 10001110000010000001001: product(opc-arens-fort, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness691 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact773, fact776, fact1182, fact1183, fact780, fact1155, fact1157, fact1184, fact1160, fact1162, fact1164, fact788, fact790, fact792, fact794, fact796, fact798, fact1185, fact1186, fact1174, fact1176, fact1178, fact805⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises691 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  Core.mk_realises 4722801 (dec_true fact773) (dec_false fact776) (dec_false fact1182) (dec_false fact1183) (dec_true fact780) (dec_true fact1155) (dec_true fact1157) (dec_false fact1184) (dec_false fact1160) (dec_false fact1162) (dec_false fact1164) (dec_false fact788) (dec_true fact790) (dec_false fact792) (dec_false fact794) (dec_false fact796) (dec_false fact798) (dec_false fact1185) (dec_false fact1186) (dec_true fact1174) (dec_false fact1176) (dec_false fact1178) (dec_true fact805)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow691 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722801 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact807, realises691⟩
-- 11001110000010000001001: sum(opc-arens-fort, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness692 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises692 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  Core.mk_realises 4722803 (dec_true fact1187) (dec_true fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191) (dec_true fact1192) (dec_true fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow692 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722803 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1210, realises692⟩
-- 11101110000000010001001: sum(metric-fan, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness712 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1231, fact1232, fact1233, fact1234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises712 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  Core.mk_realises 4751479 (dec_true fact1211) (dec_true fact1212) (dec_true fact1213) (dec_false fact1214) (dec_true fact1215) (dec_true fact1216) (dec_true fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow712 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1235, realises712⟩
-- 10000000000010010001001: sum(opc-arens-fort, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness717 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises717 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  Core.mk_realises 4755457 (dec_true fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_false fact1256) (dec_false fact1257) (dec_true fact1258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow717 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755457 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1259, realises717⟩
-- 10001000000010010001001: closed-extension(sum(opc-rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness719 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises719 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  Core.mk_realises 4755473 (dec_true fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272) (dec_false fact1273) (dec_false fact1274) (dec_true fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_true fact1279) (dec_false fact1280) (dec_false fact1281) (dec_true fact1282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow719 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755473 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1283, realises719⟩
-- 00001110000010010001001: sum(nat-top-scott, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness722 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises722 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  Core.mk_realises 4755568 (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_true fact1289) (dec_true fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_false fact1297) (dec_false fact1298) (dec_true fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_true fact1303) (dec_false fact1304) (dec_false fact1305) (dec_true fact1306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow722 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1307, realises722⟩
-- 11001110000010010001001: opc-arens-fort
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness724 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort)) ∧ (T1Space (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(T2Space (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (CompactSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort))) ∧ (¬(Finite (OnePoint TopologyByExample.ArensFort))) ∧ (Countable (OnePoint TopologyByExample.ArensFort)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort))) ∧ (BaireSpace (OnePoint TopologyByExample.ArensFort)) := ⟨Shared03.fact1587, Shared03.fact1561, Shared03.fact1576, Shared01.fact686, Shared03.fact1562, Shared03.fact1597, Shared01.fact683, Shared01.fact647, Shared01.fact680, Shared01.fact657, Shared01.fact656, Shared01.fact667, Shared03.fact1548, Shared01.fact655, Shared01.fact663, Shared03.fact1543, Shared01.fact678, Shared01.fact688, Shared01.fact674, Shared01.fact669, Shared01.fact646, Shared01.fact682, Shared01.fact660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises724 : Core.studyRow (OnePoint TopologyByExample.ArensFort) = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  Core.mk_realises 4755571 (dec_true Shared03.fact1587) (dec_true Shared03.fact1561) (dec_false Shared03.fact1576) (dec_false Shared01.fact686) (dec_true Shared03.fact1562) (dec_true Shared03.fact1597) (dec_true Shared01.fact683) (dec_false Shared01.fact647) (dec_false Shared01.fact680) (dec_false Shared01.fact657) (dec_false Shared01.fact656) (dec_false Shared01.fact667) (dec_true Shared03.fact1548) (dec_false Shared01.fact655) (dec_false Shared01.fact663) (dec_true Shared03.fact1543) (dec_false Shared01.fact678) (dec_false Shared01.fact688) (dec_false Shared01.fact674) (dec_true Shared01.fact669) (dec_false Shared01.fact646) (dec_false Shared01.fact682) (dec_true Shared01.fact660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow724 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755571 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.ArensFort), inferInstance, Shared03.fact1591, realises724⟩
-- 11101110000010010001001: opc-sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness725 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (T1Space (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(T2Space (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (CompactSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(Finite (OnePoint TopologyByExample.SequentialFan))) ∧ (Countable (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (BaireSpace (OnePoint TopologyByExample.SequentialFan)) := ⟨fact940, fact939, fact943, fact950, fact952, fact956, fact958, fact961, fact963, fact968, fact967, fact973, fact1088, fact966, fact977, fact979, fact985, fact988, fact990, fact1230, fact960, fact994, fact996⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises725 : Core.studyRow (OnePoint TopologyByExample.SequentialFan) = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  Core.mk_realises 4755575 (dec_true fact940) (dec_true fact939) (dec_true fact943) (dec_false fact950) (dec_true fact952) (dec_true fact956) (dec_true fact958) (dec_false fact961) (dec_false fact963) (dec_false fact968) (dec_false fact967) (dec_false fact973) (dec_true fact1088) (dec_false fact966) (dec_false fact977) (dec_true fact979) (dec_false fact985) (dec_false fact988) (dec_false fact990) (dec_true fact1230) (dec_false fact960) (dec_false fact994) (dec_true fact996)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow725 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.SequentialFan), inferInstance, fact998, realises725⟩
-- 00000000100111000000101: sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness775 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1309, fact1311, fact1313, fact1315, fact1317, fact1319, fact1321, fact1323, fact1325, fact1327, fact1328, fact1330, fact1332, fact1334, fact1336, fact1338, fact1340, fact1342, fact1344, fact1346, fact1348, fact1350, fact1352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises775 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  Core.mk_realises 5257472 (dec_false fact1309) (dec_false fact1311) (dec_false fact1313) (dec_false fact1315) (dec_false fact1317) (dec_false fact1319) (dec_false fact1321) (dec_false fact1323) (dec_true fact1325) (dec_false fact1327) (dec_false fact1328) (dec_true fact1330) (dec_true fact1332) (dec_true fact1334) (dec_false fact1336) (dec_false fact1338) (dec_false fact1340) (dec_false fact1342) (dec_false fact1344) (dec_false fact1346) (dec_true fact1348) (dec_false fact1350) (dec_true fact1352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow775 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1354, realises775⟩
-- 00000000101111000000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness778 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1308, fact1310, fact1312, fact1314, fact1316, fact1318, fact1320, fact1322, fact1324, fact1326, fact1355, fact1329, fact1331, fact1333, fact1335, fact1337, fact1339, fact1341, fact1343, fact1345, fact1347, fact1349, fact1351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises778 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  Core.mk_realises 5258496 (dec_false fact1308) (dec_false fact1310) (dec_false fact1312) (dec_false fact1314) (dec_false fact1316) (dec_false fact1318) (dec_false fact1320) (dec_false fact1322) (dec_true fact1324) (dec_false fact1326) (dec_true fact1355) (dec_true fact1329) (dec_true fact1331) (dec_true fact1333) (dec_false fact1335) (dec_false fact1337) (dec_false fact1339) (dec_false fact1341) (dec_false fact1343) (dec_false fact1345) (dec_true fact1347) (dec_false fact1349) (dec_true fact1351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow778 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1353, realises778⟩
-- 00000000100111100000101: sum(poset-two-zeros, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness802 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1356, fact1357, fact1358, fact1359, fact1361, fact1363, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises802 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  Core.mk_realises 5273856 (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1361) (dec_false fact1363) (dec_false fact1365) (dec_false fact1366) (dec_true fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_true fact1371) (dec_true fact1372) (dec_true fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_true fact1379) (dec_false fact1380) (dec_true fact1382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow802 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1383, realises802⟩
-- 00000000111111100000101: sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness806 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises806 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  Core.mk_realises 5275392 (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_true fact1393) (dec_true fact1394) (dec_true fact1395) (dec_true fact1396) (dec_true fact1397) (dec_true fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_true fact1404) (dec_false fact1405) (dec_true fact1406)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow806 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1407, realises806⟩
-- 10000001111111100000101: sum(poset-two-zeros, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness808 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises808 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  Core.mk_realises 5275521 (dec_true fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_true fact1415) (dec_true fact1416) (dec_true fact1417) (dec_true fact1418) (dec_true fact1419) (dec_true fact1420) (dec_true fact1421) (dec_true fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428) (dec_false fact1429) (dec_true fact1430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow808 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1431, realises808⟩
-- 00000000100111010000101: sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness844 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1432, fact1434, fact1436, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1453, fact1455, fact1456, fact1457, fact1458, fact1459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises844 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  Core.mk_realises 5290240 (dec_false fact1432) (dec_false fact1434) (dec_false fact1436) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_true fact1447) (dec_true fact1448) (dec_false fact1449) (dec_true fact1450) (dec_false fact1451) (dec_false fact1453) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_true fact1459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow844 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1460, realises844⟩
-- 00000000101111010000101: sum(unit-interval-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness847 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises847 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  Core.mk_realises 5291264 (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_false fact1470) (dec_true fact1471) (dec_true fact1472) (dec_true fact1473) (dec_true fact1474) (dec_false fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_false fact1482) (dec_true fact1483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow847 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1484, realises847⟩
-- 10001111111101110000101: particular-point-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness862 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) := ⟨fact1488, fact1493, fact1499, fact1497, fact1500, fact1502, fact1501, fact1487, fact1505, fact1503, fact1504, fact1507, fact1510, fact1506, fact1511, fact1512, fact1513, fact1518, fact1495, fact1491, fact1494, fact1519, fact1520⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises862 : Core.studyRow (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  Core.mk_realises 5304305 (dec_true fact1488) (dec_false fact1493) (dec_false fact1499) (dec_false fact1497) (dec_true fact1500) (dec_true fact1502) (dec_true fact1501) (dec_true fact1487) (dec_true fact1505) (dec_true fact1503) (dec_true fact1504) (dec_true fact1507) (dec_false fact1510) (dec_true fact1506) (dec_true fact1511) (dec_true fact1512) (dec_false fact1513) (dec_false fact1518) (dec_false fact1495) (dec_false fact1491) (dec_true fact1494) (dec_false fact1519) (dec_true fact1520)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow862 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), inferInstance, fact1486, realises862⟩
-- 00000000111111110000101: sum(power-nat-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness873 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises873 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  Core.mk_realises 5308160 (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_true fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_true fact1534) (dec_true fact1535) (dec_true fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_true fact1541) (dec_false fact1542) (dec_true fact1543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow873 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1544, realises873⟩
-- 00000000100111111000101: sum(two-chains-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness879 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact637, fact1433, fact1435, fact1437, fact1360, fact1362, fact1364, fact645, fact647, fact649, fact651, fact653, fact655, fact657, fact659, fact661, fact663, fact1452, fact1454, fact667, fact669, fact671, fact1381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises879 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  Core.mk_realises 5372160 (dec_false fact637) (dec_false fact1433) (dec_false fact1435) (dec_false fact1437) (dec_false fact1360) (dec_false fact1362) (dec_false fact1364) (dec_false fact645) (dec_true fact647) (dec_false fact649) (dec_false fact651) (dec_true fact653) (dec_true fact655) (dec_true fact657) (dec_true fact659) (dec_true fact661) (dec_true fact663) (dec_false fact1452) (dec_false fact1454) (dec_false fact667) (dec_true fact669) (dec_false fact671) (dec_true fact1381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow879 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5372160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact674, realises879⟩
-- 00000000111111111000101: sum(nat-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness882 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises882 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  Core.mk_realises 5373696 (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1553) (dec_true fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_true fact1560) (dec_true fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_true fact1565) (dec_false fact1566) (dec_true fact1567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow882 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1568, realises882⟩
-- 10001110000101010000111: closed-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness971 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) := ⟨fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises971 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ × ℝ)) = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  Core.mk_realises 7383153 (dec_true fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_true fact1574) (dec_true fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true fact1580) (dec_false fact1581) (dec_true fact1582) (dec_false fact1583) (dec_true fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_true fact1589) (dec_true fact1590) (dec_true fact1591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow971 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ × ℝ)), inferInstance, fact1592, realises971⟩
-- 11111110000101010000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness972 : (TopologyByExample.TDSpace (ℝ × ℝ)) ∧ (T1Space (ℝ × ℝ)) ∧ (TopologyByExample.KCSpace (ℝ × ℝ)) ∧ (T2Space (ℝ × ℝ)) ∧ (TopologyByExample.DSpace (ℝ × ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℝ × ℝ)) ∧ (TopologyByExample.SoberSpace (ℝ × ℝ)) ∧ (¬(AlexandrovDiscrete (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.BSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.CSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoreCompactSpace (ℝ × ℝ)) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (¬(PrespectralSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoherentSpace (ℝ × ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(Finite (ℝ × ℝ))) ∧ (¬(Countable (ℝ × ℝ))) ∧ (FirstCountableTopology (ℝ × ℝ)) ∧ (SecondCountableTopology (ℝ × ℝ)) ∧ (BaireSpace (ℝ × ℝ)) := ⟨Shared03.fact1608, Shared02.fact930, Shared02.fact921, Shared02.fact920, Shared03.fact1605, Shared02.fact931, Shared02.fact929, Shared02.fact329, Shared02.fact403, Shared02.fact338, Shared02.fact344, Shared03.fact1602, Shared02.fact353, Shared02.fact926, Shared02.fact356, Shared02.fact922, Shared02.fact399, Shared02.fact932, Shared02.fact388, Shared02.fact375, Shared02.fact925, Shared02.fact927, Shared02.fact919⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises972 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  Core.mk_realises 7383167 (dec_true Shared03.fact1608) (dec_true Shared02.fact930) (dec_true Shared02.fact921) (dec_true Shared02.fact920) (dec_true Shared03.fact1605) (dec_true Shared02.fact931) (dec_true Shared02.fact929) (dec_false Shared02.fact329) (dec_false Shared02.fact403) (dec_false Shared02.fact338) (dec_false Shared02.fact344) (dec_true Shared03.fact1602) (dec_false Shared02.fact353) (dec_true Shared02.fact926) (dec_false Shared02.fact356) (dec_true Shared02.fact922) (dec_false Shared02.fact399) (dec_false Shared02.fact932) (dec_false Shared02.fact388) (dec_false Shared02.fact375) (dec_true Shared02.fact925) (dec_true Shared02.fact927) (dec_true Shared02.fact919)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow972 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, Shared03.fact1612, realises972⟩
-- 10001110000111010000111: open-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness983 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) := ⟨fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises983 : Core.studyRow (TopologyByExample.OpenExtension (ℝ × ℝ)) = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  Core.mk_realises 7387249 (dec_true fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true fact1604) (dec_true fact1605) (dec_true fact1606) (dec_false fact1607) (dec_true fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow983 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ × ℝ)), inferInstance, fact1616, realises983⟩
-- 00000000000101010001000: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1124 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared02.fact1676, fact1618, fact1619, fact1620, Shared02.fact1675, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, Shared02.fact1673, fact1629, fact1634, fact1636, fact1640, fact1643, fact1644, fact1645, Shared02.fact1674, fact1646, fact1647, fact1648⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1124 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (567296 : Nat).testBit i.val) :=
  Core.mk_realises 567296 (dec_false Shared02.fact1676) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false Shared02.fact1675) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_true Shared02.fact1673) (dec_false fact1629) (dec_true fact1634) (dec_false fact1636) (dec_true fact1640) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_true Shared02.fact1674) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (567296 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared02.fact1677, realises1124⟩
-- 00000000000101010001110: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1125 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1674, fact1679, fact1680⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1125 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  Core.mk_realises 3713024 (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_true fact1660) (dec_false fact1661) (dec_true fact1662) (dec_false fact1663) (dec_true fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_true fact1668) (dec_true fact1674) (dec_true fact1679) (dec_false fact1680)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1681, realises1125⟩
-- 00000000000101010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1126 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) := ⟨fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1696, fact1697, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1714⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1126 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)) = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  Core.mk_realises 7907328 (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1696) (dec_false fact1697) (dec_false fact1700) (dec_true fact1701) (dec_false fact1702) (dec_true fact1703) (dec_false fact1704) (dec_true fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_true fact1709) (dec_true fact1710) (dec_true fact1711) (dec_true fact1714)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7907328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)), inferInstance, fact1715, realises1126⟩
-- 00000000000111010001111: sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1132 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) := ⟨fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1132 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)) = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  Core.mk_realises 7911424 (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_true fact1727) (dec_true fact1729) (dec_true fact1730) (dec_false fact1731) (dec_true fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_true fact1736) (dec_true fact1737) (dec_true fact1738) (dec_true fact1739)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7911424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)), inferInstance, fact1740, realises1132⟩
-- 00000000100000010000100: sum(omega-one-two-copies-alexandrov, smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1135 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1135 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (1081600 : Nat).testBit i.val) :=
  Core.mk_realises 1081600 (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_true fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_true fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_true fact1761) (dec_false fact1762) (dec_false fact1763)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1764, realises1135⟩
-- 00000000000101000001000: sum(sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), almost-disjoint-noetherian-nat), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1142 : (¬(TopologyByExample.TDSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨Shared01.fact1611, Shared01.fact1615, fact1765, fact1766, Shared01.fact1608, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, Shared01.fact1602, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, Shared01.fact1605, fact1780, fact1781, fact1782⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1142 : Core.studyRow ((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (534528 : Nat).testBit i.val) :=
  Core.mk_realises 534528 (dec_false Shared01.fact1611) (dec_false Shared01.fact1615) (dec_false fact1765) (dec_false fact1766) (dec_false Shared01.fact1608) (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_true Shared01.fact1602) (dec_false fact1773) (dec_true fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_true Shared01.fact1605) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (534528 : Nat).testBit i.val) :=
  ⟨((((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, Shared01.fact1614, realises1142⟩
-- 00000000000101010001001: sum(closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals-plus-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1145 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ)))) := ⟨fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1145 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))) = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  Core.mk_realises 4761600 (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_true fact1794) (dec_false fact1795) (dec_true fact1796) (dec_false fact1797) (dec_true fact1798) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_true fact1802) (dec_false fact1803) (dec_false fact1804) (dec_true fact1805)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4761600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ ⊕ ℕ))), inferInstance, fact1806, realises1145⟩
-- 00000000000111010001001: sum(closed-extension(sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott))), sum(closed-extension(right-order-rational-unit-interval), opc-discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1147 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ)))) := ⟨fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1147 : Core.studyRow ((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))) = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  Core.mk_realises 4765696 (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_false fact1811) (dec_false fact1812) (dec_false fact1813) (dec_false fact1814) (dec_false fact1815) (dec_false fact1816) (dec_false fact1817) (dec_true fact1818) (dec_true fact1819) (dec_true fact1820) (dec_false fact1821) (dec_true fact1822) (dec_false fact1823) (dec_false fact1824) (dec_false fact1825) (dec_true fact1826) (dec_false fact1827) (dec_false fact1828) (dec_true fact1829)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4765696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (OnePoint ℕ))), inferInstance, fact1830, realises1147⟩
-- 00000000100000000000100: sum(sum(omega-one-two-copies-alexandrov, smyth-powerdomain-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1154 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1849, fact1850, fact1851, fact1852, fact1853⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1154 : Core.studyRow (((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (1048832 : Nat).testBit i.val) :=
  Core.mk_realises 1048832 (dec_false fact1831) (dec_false fact1832) (dec_false fact1833) (dec_false fact1834) (dec_false fact1835) (dec_false fact1836) (dec_false fact1837) (dec_false fact1838) (dec_true fact1839) (dec_false fact1840) (dec_false fact1841) (dec_false fact1842) (dec_false fact1843) (dec_false fact1844) (dec_false fact1845) (dec_false fact1846) (dec_false fact1847) (dec_false fact1848) (dec_false fact1849) (dec_false fact1850) (dec_true fact1851) (dec_false fact1852) (dec_false fact1853)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1854, realises1154⟩
-- 00000000100010000000101: sum(sum(two-chains-top-scott, sum(omega-one-two-copies-alexandrov, product(poset-two-zeros, unit-interval-scott))), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1161 : (¬(TopologyByExample.TDSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (BaireSpace (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1161 : Core.studyRow (((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (5247232 : Nat).testBit i.val) :=
  Core.mk_realises 5247232 (dec_false fact1855) (dec_false fact1856) (dec_false fact1857) (dec_false fact1858) (dec_false fact1859) (dec_false fact1860) (dec_false fact1861) (dec_false fact1862) (dec_true fact1863) (dec_false fact1864) (dec_false fact1865) (dec_false fact1866) (dec_true fact1867) (dec_false fact1868) (dec_false fact1869) (dec_false fact1870) (dec_false fact1871) (dec_false fact1872) (dec_false fact1873) (dec_false fact1874) (dec_true fact1875) (dec_false fact1876) (dec_true fact1877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247232 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1878, realises1161⟩
-- 00000000100010010000101: sum(sum(unit-interval-scott, sum(two-chains-top-scott, omega-one-two-copies-alexandrov)), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1165 : (¬(TopologyByExample.TDSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (FirstCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (BaireSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885, fact1886, fact1887, fact1888, fact1889, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1165 : Core.studyRow (((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (5280000 : Nat).testBit i.val) :=
  Core.mk_realises 5280000 (dec_false fact1879) (dec_false fact1880) (dec_false fact1881) (dec_false fact1882) (dec_false fact1883) (dec_false fact1884) (dec_false fact1885) (dec_false fact1886) (dec_true fact1887) (dec_false fact1888) (dec_false fact1889) (dec_false fact1890) (dec_true fact1891) (dec_false fact1892) (dec_false fact1893) (dec_true fact1894) (dec_false fact1895) (dec_false fact1896) (dec_false fact1897) (dec_false fact1898) (dec_true fact1899) (dec_false fact1900) (dec_true fact1901)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5280000 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1902, realises1165⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
